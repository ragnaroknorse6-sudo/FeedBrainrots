--!strict
-- The only owner of saved player data (CLAUDE.md). Wraps ProfileStore, which
-- does the DataStore work: retries, the session lock (one server per profile,
-- so steal-and-rejoin can't duplicate creatures) and the shutdown save.
--
-- Lifecycle per player:
--   join   -> start a locked session, migrate, fill missing fields, publish
--   load fails / lock lost -> kick; the player never plays on a blank
--             profile, because its next save would overwrite real data
--   every Config.Gameplay.AutosaveSeconds -> autosave (ProfileStore)
--   leave / BindToClose -> final save and release the lock
--
-- Other services read data through the getters and change it through
-- DataService functions (trySpend, addCash, and more as steps add them).
-- Connect to DataService.ProfileLoaded from your init() to catch every load.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local ServerScriptService = game:GetService("ServerScriptService")

local Collection = require(ReplicatedStorage.Shared.Math.Collection)
local Config = require(ReplicatedStorage.Shared.Config)
local Duel = require(ReplicatedStorage.Shared.Math.Duel)
local FriendGift = require(ReplicatedStorage.Shared.Math.FriendGift)
local Index = require(ReplicatedStorage.Shared.Math.Index)
local MutationMath = require(ReplicatedStorage.Shared.Math.Mutation)
local Mastery = require(ReplicatedStorage.Shared.Math.Mastery)
local Orders = require(ReplicatedStorage.Shared.Math.Orders)
local OrdersConfig = require(ReplicatedStorage.Shared.Config.Orders)
local Meal = require(ReplicatedStorage.Shared.Math.Meal)
local Login = require(ReplicatedStorage.Shared.Math.Login)
local Pricing = require(ReplicatedStorage.Shared.Math.Pricing)
local Quests = require(ReplicatedStorage.Shared.Math.Quests)
local Rebirth = require(ReplicatedStorage.Shared.Math.Rebirth)
local RebirthJobs = require(ReplicatedStorage.Shared.Math.RebirthJobs)
local Receipts = require(ReplicatedStorage.Shared.Math.Receipts)
local Signal = require(ReplicatedStorage.Shared.Util.Signal)
local Spin = require(ReplicatedStorage.Shared.Math.Spin)
local Types = require(ReplicatedStorage.Shared.Types)
local PlayerSchema = require(ServerScriptService.Server.Data.PlayerSchema)
local ProfileStore = require(ServerScriptService.ServerPackages.ProfileStore)

type PlayerData = Types.PlayerData
type Profile = ProfileStore.Profile<PlayerData>

local GAMEPLAY = Config.Gameplay

local KICK_LOAD_FAILED = "Your data couldn't load. Please rejoin in a moment."
local KICK_SESSION_ENDED = "Your data was opened on another server. Please rejoin."

local DataService = {}

-- Fires once per join, after the profile is loaded and ready to use.
DataService.ProfileLoaded = Signal.new() :: Signal.Signal<Player, PlayerData>
-- Fires after every cash change, with the new balance.
DataService.CashChanged = Signal.new() :: Signal.Signal<Player, number>
-- Fires after every Gems change, with the new balance.
DataService.GemsChanged = Signal.new() :: Signal.Signal<Player, number>
-- Fires when the player gains a catalog item, with its id.
DataService.ItemGranted = Signal.new() :: Signal.Signal<Player, string>
-- Fires when the player gave a catalog item away, with its id.
DataService.ItemRemoved = Signal.new() :: Signal.Signal<Player, string>
-- Fires when a creature or mutation is found for the first time (4.4).
DataService.Discovered = Signal.new() :: Signal.Signal<Player>
-- Fires after a temporary boost is added.
DataService.BoostsChanged = Signal.new() :: Signal.Signal<Player>
-- Fires after every Speed Points or speed tier change.
DataService.SpeedChanged = Signal.new() :: Signal.Signal<Player>
-- Fires after every Tear Token change (X2), with the new balance.
DataService.TearTokensChanged = Signal.new() :: Signal.Signal<Player, number>
-- Fires after every trophy change, with the new balance.
DataService.TrophiesChanged = Signal.new() :: Signal.Signal<Player, number>
-- Fires when an equipped trail or skin changes: the slot ("Trail" or a
-- weapon id) and the new catalog id ("" = none).
DataService.CosmeticChanged = Signal.new() :: Signal.Signal<Player, string, string>
-- Fires (player, "Cash" | "Gems", signed amount, source) for analytics (8.4b).
DataService.CurrencyMoved = Signal.new() :: Signal.Signal<Player, string, number, string>

local function moved(player: Player, currency: string, amount: number, source: string?)
	if amount ~= 0 then
		DataService.CurrencyMoved:Fire(player, currency, amount, source or "Other")
	end
end

local store = ProfileStore.New(GAMEPLAY.DataStoreName, PlayerSchema.DEFAULTS)
if RunService:IsStudio() and GAMEPLAY.DataMockInStudio then
	store = store.Mock :: any
end

local profiles: { [Player]: Profile } = {}
local loading: { [Player]: true } = {}
local pending: { [Player]: number } = {} -- uncollected income; banked on the last save

local function isInGame(player: Player): boolean
	return player.Parent == Players
end

local function isValidAmount(amount: number): boolean
	return typeof(amount) == "number" and amount >= 0 and amount < math.huge
end

-- The live profile, only while its session is held by this server.
local function activeProfile(player: Player): Profile?
	local profile = profiles[player]
	if profile and profile:IsActive() then
		return profile
	end
	return nil
end

local function loadPlayer(player: Player)
	if profiles[player] or loading[player] then
		return
	end
	loading[player] = true
	local startedAt = os.clock()
	task.delay(GAMEPLAY.DataLoadWarnSeconds, function()
		if loading[player] then
			warn(
				`[DataService] still waiting for {player.UserId}'s profile lock after {GAMEPLAY.DataLoadWarnSeconds} s: another session (Studio window, playtest or live server) holds it`
			)
		end
	end)

	-- Yields until the lock is ours, or gives up if the player leaves.
	local profile = store:StartSessionAsync(`{GAMEPLAY.DataKeyPrefix}{player.UserId}`, {
		Cancel = function()
			return not isInGame(player)
		end,
	})
	loading[player] = nil
	if RunService:IsStudio() and GAMEPLAY.DataDebugPrintInStudio then
		print(`[DataService] session start took {string.format("%.1f", os.clock() - startedAt)} s`)
	end

	if profile == nil then
		if isInGame(player) then
			warn(`[DataService] session start failed for {player.UserId}`)
			player:Kick(KICK_LOAD_FAILED)
		end
		return
	end

	local ok, message = pcall(function()
		profile.Data = PlayerSchema.migrate(profile.Data) :: any
	end)
	if not ok then
		-- A profile we can't read is left as it is, never overwritten.
		warn(`[DataService] migrate failed for {player.UserId}: {message}`)
		profile:EndSession()
		if isInGame(player) then
			player:Kick(KICK_LOAD_FAILED)
		end
		return
	end
	profile:Reconcile()
	profile:AddUserId(player.UserId) -- GDPR erasure lookup

	local data = profile.Data :: PlayerData
	if data.firstJoin == 0 then
		data.firstJoin = os.time()
	end

	-- Every save stamps the time, so offline cash is right after a crash too.
	profile.OnSave:Connect(function()
		data.lastOnline = os.time()
	end)

	-- Uncollected income joins the cash in every final save (leave, shutdown).
	profile.OnLastSave:Connect(function()
		data.cash += pending[player] or 0
		pending[player] = nil
	end)

	-- Fires on our own release and when another server takes the lock. Only
	-- the second case is a lost session: release() clears profiles[player]
	-- first, so a still-tracked profile means the lock was taken from us. (The
	-- player is still in Players during PlayerRemoving and BindToClose, so
	-- without this check every leave and shutdown showed the "another server"
	-- kick.)
	profile.OnSessionEnd:Connect(function()
		local lostLock = profiles[player] == profile
		if lostLock then
			profiles[player] = nil
		end
		if lostLock and isInGame(player) then
			warn(`[DataService] session for {player.UserId} was taken by another server`)
			player:Kick(KICK_SESSION_ENDED)
		end
	end)

	if not isInGame(player) then
		profile:EndSession()
		return
	end

	profiles[player] = profile
	if RunService:IsStudio() and GAMEPLAY.DataDebugPrintInStudio then
		print(`[DataService] loaded {player.Name} ({player.UserId}):`, data)
	end
	DataService.ProfileLoaded:Fire(player, data)
end

-- Saves and unlocks the player's profile. Safe to call more than once, so a
-- service that must run after the save (PlotService) can call it first.
function DataService.release(player: Player)
	local profile = profiles[player]
	profiles[player] = nil
	if profile then
		profile:EndSession()
	end
end

-- Getters -------------------------------------------------------------------

function DataService.isLoaded(player: Player): boolean
	return activeProfile(player) ~= nil
end

-- The player's live data, or nil if not loaded. Read freely; change it only
-- inside DataService so every write is checked and announced.
function DataService.getData(player: Player): PlayerData?
	local profile = activeProfile(player)
	return if profile then profile.Data :: PlayerData else nil
end

-- 0 if the player isn't loaded.
function DataService.getCash(player: Player): number
	local data = DataService.getData(player)
	return if data then data.cash else 0
end

-- Cash ------------------------------------------------------------------------

-- Takes `amount` if the player has it. Returns false, changing nothing, if
-- the player isn't loaded, can't afford it, or `amount` isn't a finite
-- number >= 0.
function DataService.trySpend(player: Player, amount: number, source: string?): boolean
	local profile = activeProfile(player)
	if profile == nil or not isValidAmount(amount) then
		return false
	end
	local data = profile.Data :: PlayerData
	if data.cash < amount then
		return false
	end
	data.cash -= amount
	DataService.CashChanged:Fire(player, data.cash)
	moved(player, "Cash", -amount, source)
	return true
end

-- Gives `amount`. Returns false, changing nothing, if the player isn't
-- loaded or `amount` isn't a finite number >= 0.
function DataService.addCash(player: Player, amount: number, source: string?): boolean
	local profile = activeProfile(player)
	if profile == nil or not isValidAmount(amount) then
		return false
	end
	local data = profile.Data :: PlayerData
	data.cash += amount
	DataService.CashChanged:Fire(player, data.cash)
	moved(player, "Cash", amount, source)
	return true
end

-- Moves Cash from one player to another. False, changing nothing, if the giver
-- has too little or FriendGift.mayTakeCash says no.
function DataService.moveCash(from: Player, to: Player, amount: number): boolean
	local data, toData = DataService.getData(from), DataService.getData(to)
	if
		from == to
		or data == nil
		or toData == nil
		or not FriendGift.mayTakeCash(toData.cashGiven, from.UserId)
		or not DataService.trySpend(from, amount, "Gift")
	then
		return false
	end
	data.cashGiven = FriendGift.markCash(data.cashGiven, to.UserId)
	return DataService.addCash(to, amount, "Gift")
end

-- Gems ------------------------------------------------------------------------

-- 0 if the player isn't loaded.
function DataService.getGems(player: Player): number
	local data = DataService.getData(player)
	return if data then data.gems else 0
end

-- Takes `amount` Gems if the player has them (same rules as trySpend).
function DataService.trySpendGems(player: Player, amount: number, source: string?): boolean
	local profile = activeProfile(player)
	if profile == nil or not isValidAmount(amount) then
		return false
	end
	local data = profile.Data :: PlayerData
	if data.gems < amount then
		return false
	end
	data.gems -= amount
	DataService.GemsChanged:Fire(player, data.gems)
	moved(player, "Gems", -amount, source)
	return true
end

-- Gives `amount` Gems (same rules as addCash).
function DataService.addGems(player: Player, amount: number, source: string?): boolean
	local profile = activeProfile(player)
	if profile == nil or not isValidAmount(amount) then
		return false
	end
	local data = profile.Data :: PlayerData
	data.gems += amount
	DataService.GemsChanged:Fire(player, data.gems)
	moved(player, "Gems", amount, source)
	return true
end

-- Tear Tokens (X2) --------------------------------------------------------------

function DataService.addTearTokens(player: Player, amount: number): boolean
	local profile = activeProfile(player)
	if profile == nil or not isValidAmount(amount) then
		return false
	end
	local data = profile.Data :: PlayerData
	data.tearTokens += amount
	DataService.TearTokensChanged:Fire(player, data.tearTokens)
	return true
end

-- Takes `amount` Tear Tokens, or nothing if there are too few.
function DataService.trySpendTearTokens(player: Player, amount: number): boolean
	local profile = activeProfile(player)
	if profile == nil or not isValidAmount(amount) then
		return false
	end
	local data = profile.Data :: PlayerData
	if data.tearTokens < amount then
		return false
	end
	data.tearTokens -= amount
	DataService.TearTokensChanged:Fire(player, data.tearTokens)
	return true
end

-- Trophies (Config.Trophies); only DataService.rebirth spends them.
function DataService.addTrophies(player: Player, amount: number): boolean
	local profile = activeProfile(player)
	if profile == nil or not isValidAmount(amount) then
		return false
	end
	local data = profile.Data :: PlayerData
	data.trophies += amount
	DataService.TrophiesChanged:Fire(player, data.trophies)
	return true
end

-- Robux receipts --------------------------------------------------------------

-- Records a Robux purchase and gives its Gems in one step, so a receipt is
-- never recorded without its Gems or the other way round. "duplicate" means
-- this receipt id was already granted (nothing changes); "unloaded" means the
-- player's profile isn't ready (Roblox will retry the receipt).
function DataService.applyReceipt(
	player: Player,
	purchaseId: string,
	gems: number
): "granted" | "duplicate" | "unloaded"
	local profile = activeProfile(player)
	if profile == nil or not isValidAmount(gems) then
		return "unloaded"
	end
	local data = profile.Data :: PlayerData
	if
		not Receipts.record(data.processedPurchases, purchaseId, Config.Monetization.ReceiptHistory)
	then
		return "duplicate"
	end
	data.gems += gems
	DataService.GemsChanged:Fire(player, data.gems)
	moved(player, "Gems", gems, "Robux")
	return "granted"
end

-- Remembers which item the player chose before a Robux prompt opens.
-- id "" clears it. False if the player isn't loaded.
function DataService.setRobuxIntent(player: Player, id: string, productId: number): boolean
	local data = DataService.getData(player)
	if data == nil then
		return false
	end
	data.robuxIntent = { id = id, productId = productId, at = os.time() }
	return true
end

function DataService.getRobuxIntent(player: Player): Types.RobuxIntent?
	local data = DataService.getData(player)
	return if data then data.robuxIntent else nil
end

-- Records a Robux receipt for catalog item `id` and gives it, in one step
-- (like applyReceipt). If the player already owns it, they get `refundGems`
-- instead, so they never pay for nothing. Clears the saved choice.
-- "refunded" means the Gems were paid instead of the item.
function DataService.applyItemReceipt(
	player: Player,
	purchaseId: string,
	id: string,
	refundGems: number
): "granted" | "refunded" | "duplicate" | "unloaded"
	local profile = activeProfile(player)
	if profile == nil then
		return "unloaded"
	end
	local data = profile.Data :: PlayerData
	if
		not Receipts.record(data.processedPurchases, purchaseId, Config.Monetization.ReceiptHistory)
	then
		return "duplicate"
	end
	data.robuxIntent = { id = "", productId = 0, at = 0 }
	if DataService.grantItem(player, id) then
		return "granted"
	end
	data.gems += refundGems
	DataService.GemsChanged:Fire(player, data.gems)
	return "refunded"
end

-- Records a Robux receipt for a one-use purchase and applies it, in one step.
-- `apply` must not yield; if it returns false (nothing left to use it on) the
-- player gets `refundGems` instead. Clears the saved choice.
function DataService.applyConsumableReceipt(
	player: Player,
	purchaseId: string,
	refundGems: number,
	apply: () -> boolean
): "granted" | "refunded" | "duplicate" | "unloaded"
	local data = DataService.getData(player)
	if data == nil then
		return "unloaded"
	end
	if
		not Receipts.record(data.processedPurchases, purchaseId, Config.Monetization.ReceiptHistory)
	then
		return "duplicate"
	end
	data.robuxIntent = { id = "", productId = 0, at = 0 }
	-- The receipt is recorded, so an error must not escape: Roblox's retry would
	-- count as a duplicate and the player would have paid for nothing.
	local ok, applied = pcall(apply)
	if ok and applied then
		return "granted"
	elseif not ok then
		warn(`[DataService] purchase {purchaseId} failed, paying Gems instead: {applied}`)
	end
	data.gems += refundGems
	DataService.GemsChanged:Fire(player, data.gems)
	return "refunded"
end

-- Saves the profile now (yields). Used right after a Robux grant so the
-- purchase is stored before Roblox is told it was granted. A failed save is
-- retried by the autosave; the grant stays in memory.
function DataService.saveNow(player: Player)
	local profile = activeProfile(player)
	if profile then
		local ok, message = pcall(function()
			profile:Save()
		end)
		if not ok then
			warn(`[DataService] save after purchase failed for {player.UserId}: {message}`)
		end
	end
end

-- Play time -------------------------------------------------------------------

-- Seconds the player has played in total; 0 if not loaded.
function DataService.getPlaytime(player: Player): number
	local data = DataService.getData(player)
	return if data then data.playtime.totalSeconds else 0
end

-- Adds play time. Ignores anything but a finite number >= 0.
function DataService.addPlaytime(player: Player, seconds: number)
	local profile = activeProfile(player)
	if profile and isValidAmount(seconds) then
		(profile.Data :: PlayerData).playtime.totalSeconds += seconds
	end
end

-- Upgrades --------------------------------------------------------------------

-- Raises one upgrade track by a level. Callers check price and max first.
-- Returns the new level, or nil if the player isn't loaded.
function DataService.addUpgradeLevel(player: Player, key: Types.UpgradeKey): number?
	local profile = activeProfile(player)
	if profile == nil then
		return nil
	end
	local upgrades = (profile.Data :: PlayerData).upgrades
	upgrades[key] += 1
	return upgrades[key]
end

-- Income the player hasn't collected yet. Not saved as such: it is added to
-- cash by collectPendingCash or by the final save.
function DataService.addPendingCash(player: Player, amount: number): number
	if activeProfile(player) == nil or not isValidAmount(amount) then
		return 0
	end
	local total = (pending[player] or 0) + amount
	pending[player] = total
	return total
end

-- Moves pending income into cash. Returns how much.
function DataService.collectPendingCash(player: Player): number
	local amount = pending[player] or 0
	if amount <= 0 or not DataService.addCash(player, amount, "Income") then
		return 0
	end
	pending[player] = nil
	return amount
end

-- Login calendar (6.1) ----------------------------------------------------------

-- Moves the streak on to UTC day `today`. True if it changed.
function DataService.advanceLogin(player: Player, today: number): boolean
	local data = DataService.getData(player)
	local state = if data
		then Login.advance(data.login, today, Config.LoginRewards.MinSaveStreak)
		else nil
	if data == nil or state == nil then
		return false
	end
	data.login = state
	return true
end

-- Marks today's reward claimed. False if it already was. Callers check first
-- that the reward can be given.
function DataService.claimLogin(player: Player): boolean
	local data = DataService.getData(player)
	if data == nil or not Login.canClaim(data.login) then
		return false
	end
	data.login.claimedDay = data.login.lastDay
	return true
end

-- Brings back the streak lost today. False if there is none.
function DataService.restoreStreak(player: Player): boolean
	local data = DataService.getData(player)
	local state = if data then Login.restore(data.login) else nil
	if data == nil or state == nil then
		return false
	end
	data.login = state
	return true
end

-- Studio testing only: makes the last login `days` older.
function DataService.debugAgeLogin(player: Player, days: number)
	local data = DataService.getData(player)
	if data and RunService:IsStudio() then
		data.login.lastDay -= days
		data.login.claimedDay -= days
	end
end

-- Offline cash (6.2) ------------------------------------------------------------

-- Adds cash earned while away, to be collected, and stamps the time so the
-- same absence is never paid twice.
function DataService.addOffline(player: Player, cash: number, seconds: number): boolean
	local data = DataService.getData(player)
	if data == nil or not isValidAmount(cash) or not isValidAmount(seconds) then
		return false
	end
	data.lastOnline = os.time()
	data.offline.cash += cash
	data.offline.seconds += seconds
	return true
end

-- Moves offline cash, times `mult`, into the player's cash. Returns how much.
function DataService.collectOffline(player: Player, mult: number): number
	local data = DataService.getData(player)
	local amount = if data then data.offline.cash * mult else 0
	if data == nil or amount <= 0 or not DataService.addCash(player, amount) then
		return 0
	end
	data.offline = { cash = 0, seconds = 0 }
	return amount
end

-- Spin wheel (6.3) --------------------------------------------------------------

-- Banks play time towards free spins. Returns how many were earned.
function DataService.addSpinTime(player: Player, seconds: number): number
	local data = DataService.getData(player)
	if data == nil or not isValidAmount(seconds) then
		return 0
	end
	local playtime = data.playtime
	local earned, bank =
		Spin.bank(playtime.spinBankSeconds, seconds, Config.Spin.SecondsPerFreeSpin)
	playtime.spinBankSeconds = bank
	playtime.spins += earned
	return earned
end

function DataService.addSpins(player: Player, count: number): boolean
	local data = DataService.getData(player)
	if data == nil or not isValidAmount(count) then
		return false
	end
	data.playtime.spins += count
	return true
end

-- Uses one spin. False if the player has none.
function DataService.takeSpin(player: Player): boolean
	local data = DataService.getData(player)
	if data == nil or data.playtime.spins < 1 then
		return false
	end
	data.playtime.spins -= 1
	return true
end

-- Quests (6.5) --------------------------------------------------------------------

local questRandom = Random.new()

local function questRoll(): number
	return questRandom:NextNumber()
end

-- Gives new daily quests on a new UTC day and weekly ones on a new Monday, or
-- when a saved quest no longer exists. True if anything was rolled.
function DataService.rollQuests(player: Player, today: number): boolean
	local data = DataService.getData(player)
	if data == nil then
		return false
	end
	local defs = Config.Quests
	local daily, weekly = data.quests.daily, data.quests.weekly
	local week = Quests.weekOf(today)
	local rolled = false
	if today > daily.rolledDay or not Quests.isValid(defs.Daily, daily.list) then
		daily.rolledDay = math.max(today, daily.rolledDay)
		daily.list = Quests.roll(defs.Daily, defs.DailyCount, questRoll)
		rolled = true
	end
	if week > weekly.rolledWeek or not Quests.isValid(defs.Weekly, weekly.list) then
		weekly.rolledWeek = math.max(week, weekly.rolledWeek)
		weekly.list = Quests.roll(defs.Weekly, defs.WeeklyCount, questRoll)
		rolled = true
	end
	return rolled
end

-- Counts an event. Returns whether a quest moved, and the quests it finished.
function DataService.addQuestProgress(
	player: Player,
	kind: Types.QuestType,
	amount: number,
	tag: string?
): (boolean, { Types.QuestDef })
	local data = DataService.getData(player)
	if data == nil or not isValidAmount(amount) then
		return false, {}
	end
	local defs = Config.Quests
	local dailyMoved, finished = Quests.apply(defs.Daily, data.quests.daily.list, kind, amount, tag)
	local weeklyMoved, more = Quests.apply(defs.Weekly, data.quests.weekly.list, kind, amount, tag)
	table.move(more, 1, #more, #finished + 1, finished)
	return dailyMoved or weeklyMoved, finished
end

local function claimable(player: Player, weekly: boolean, id: string): Types.QuestProgress?
	local data = DataService.getData(player)
	if data == nil then
		return nil
	end
	local pool = if weekly then Config.Quests.Weekly else Config.Quests.Daily
	for _, entry in if weekly then data.quests.weekly.list else data.quests.daily.list do
		if entry.id == id and Quests.canClaim(pool, entry) then
			return entry
		end
	end
	return nil
end

function DataService.canClaimQuest(player: Player, weekly: boolean, id: string): boolean
	return claimable(player, weekly, id) ~= nil
end

-- Marks a finished quest claimed. False if it isn't finished or already was.
function DataService.claimQuest(player: Player, weekly: boolean, id: string): boolean
	local entry = claimable(player, weekly, id)
	if entry == nil then
		return false
	end
	entry.claimed = true
	return true
end

-- Studio testing only: fills every quest's bar.
-- Counts an event towards the open chapter of rebirth jobs. Returns whether
-- anything changed and the jobs it finished.
function DataService.addRebirthJobProgress(
	player: Player,
	kind: Types.QuestType,
	amount: number,
	tag: string?
): (boolean, { Types.RebirthJob })
	local data = DataService.getData(player)
	local chapters = if data then Config.RebirthJobs[data.rebirths + 1] else nil
	if data == nil or chapters == nil or not isValidAmount(amount) then
		return false, {}
	end
	return RebirthJobs.apply(chapters, data.rebirthJobs, kind, amount, tag)
end

function DataService.debugFinishQuests(player: Player)
	local data = DataService.getData(player)
	if data == nil or not RunService:IsStudio() then
		return
	end
	for _, set in
		{
			{ pool = Config.Quests.Daily, list = data.quests.daily.list },
			{ pool = Config.Quests.Weekly, list = data.quests.weekly.list },
		}
	do
		for _, entry in set.list do
			local def = Quests.find(set.pool, entry.id)
			entry.progress = if def then def.target else entry.progress
		end
	end
end

-- Studio testing only: makes the last rolls `days` older.
function DataService.debugAgeQuests(player: Player, days: number)
	local data = DataService.getData(player)
	if data and RunService:IsStudio() then
		data.quests.daily.rolledDay -= days
		data.quests.weekly.rolledWeek -= days // 7
	end
end

-- Creature Index (4.4) ------------------------------------------------------------

-- Records that the player has owned this creature with this mutation.
local function discover(player: Player, data: PlayerData, record: Types.CreatureRecord)
	if Index.discover(data.discovered, record.id, record.mutation or Config.Index.BaseKey) then
		DataService.Discovered:Fire(player)
	end
end

-- Records everything the player owns now.
function DataService.discoverOwned(player: Player)
	local data = DataService.getData(player)
	if data == nil then
		return
	end
	for _, list in { data.creatures, data.stash } do
		for _, record in list do
			discover(player, data, record)
		end
	end
end

function DataService.canClaimIndexRow(player: Player, rarity: string): boolean
	local data = DataService.getData(player)
	return data ~= nil
		and Index.canClaim(Config.Creatures, data.discovered, data.indexRewards, rarity)
end

-- Marks a finished rarity row claimed. False if it isn't finished or already was.
function DataService.claimIndexRow(player: Player, rarity: string): boolean
	local data = DataService.getData(player)
	if data == nil or not DataService.canClaimIndexRow(player, rarity) then
		return false
	end
	data.indexRewards[rarity] = true
	return true
end

-- Studio testing only: finds every creature, without mutations.
function DataService.debugDiscoverAll(player: Player)
	local data = DataService.getData(player)
	if data == nil or not RunService:IsStudio() then
		return
	end
	for id in Config.Creatures do
		Index.discover(data.discovered, id, Config.Index.BaseKey)
	end
	DataService.Discovered:Fire(player)
end

-- Settings and codes (4.7) -----------------------------------------------------

function DataService.setSetting(player: Player, key: string, value: boolean | string): boolean
	local data = DataService.getData(player)
	if data == nil or typeof((data.settings :: any)[key]) ~= typeof(value) then
		return false
	end
	(data.settings :: any)[key] = value
	return true
end

-- False if the player already redeemed it.
function DataService.markCodeRedeemed(player: Player, id: string): boolean
	local data = DataService.getData(player)
	if data == nil or data.redeemedCodes[id] then
		return false
	end
	data.redeemedCodes[id] = true
	return true
end

-- Creatures -------------------------------------------------------------------

-- Adds an owned creature. Returns false, changing nothing, if the player
-- isn't loaded, the creature id is unknown, or the uid or slot is taken.
-- Callers pick a free slot within the player's slot count.
function DataService.addCreature(player: Player, record: Types.CreatureRecord): boolean
	local profile = activeProfile(player)
	if profile == nil or Config.Creatures[record.id] == nil then
		return false
	end
	if record.slot < 1 or record.slot % 1 ~= 0 then
		return false
	end
	local creatures = (profile.Data :: PlayerData).creatures
	for _, owned in creatures do
		if owned.uid == record.uid or owned.slot == record.slot then
			return false
		end
	end
	table.insert(creatures, record)
	discover(player, profile.Data :: PlayerData, record)
	return true
end

-- Adds a creature to the stash. False, changing nothing, if the player isn't
-- loaded, the creature id is unknown or the stash is full.
function DataService.addToStash(player: Player, record: Types.CreatureRecord): boolean
	local profile = activeProfile(player)
	if profile == nil or Config.Creatures[record.id] == nil then
		return false
	end
	local stash = (profile.Data :: PlayerData).stash
	if #stash >= Config.Collection.StashSize or Collection.find(stash, record.uid) then
		return false
	end
	record.slot = 0
	table.insert(stash, record)
	discover(player, profile.Data :: PlayerData, record)
	return true
end

-- Removes an owned creature, from a slot or the stash. Returns it, or nil.
function DataService.removeCreature(player: Player, uid: string): Types.CreatureRecord?
	local profile = activeProfile(player)
	if profile == nil then
		return nil
	end
	local data = profile.Data :: PlayerData
	for _, list in { data.creatures, data.stash } do
		local index = Collection.find(list, uid)
		if index then
			return table.remove(list, index)
		end
	end
	return nil
end

-- Adds growth XP to an owned base creature (step 2.6d). Returns its new total,
-- or nil if the profile isn't active, the creature isn't in a slot, or the
-- amount is invalid.
function DataService.addCreatureXp(player: Player, uid: string, amount: number): number?
	local profile = activeProfile(player)
	if profile == nil or not isValidAmount(amount) then
		return nil
	end
	local data = profile.Data :: PlayerData
	local index = Collection.find(data.creatures, uid)
	if index == nil then
		return nil
	end
	local record = data.creatures[index]
	record.xp += amount
	return record.xp
end

-- Raises a base creature's saved level (step 2.7b). Levels only go up here.
-- Returns false if the profile isn't active, the creature isn't in a slot, or
-- `level` is not a higher whole level the Config.Growth table has.
function DataService.setCreatureLevel(player: Player, uid: string, level: number): boolean
	local profile = activeProfile(player)
	if profile == nil or level ~= level or level % 1 ~= 0 or level > #Config.Growth then
		return false
	end
	local data = profile.Data :: PlayerData
	local index = Collection.find(data.creatures, uid)
	if index == nil then
		return false
	end
	local record = data.creatures[index]
	if level <= record.level then
		return false
	end
	record.level = level
	return true
end

-- A mutation won by luck (step 2.11a): kept, and shown if it earns more than
-- anything the creature has. Returns whether it is now shown. False too if not
-- loaded, unknown, not in a slot or already won.
function DataService.addCreatureMutation(player: Player, uid: string, mutation: string): boolean
	local data = DataService.getData(player)
	local index = if data then Collection.find(data.creatures, uid) else nil
	local row = Config.Mutations[mutation]
	if data == nil or index == nil or row == nil then
		return false
	end
	local record = data.creatures[index]
	local owned = MutationMath.owned(record, Config.Foods :: any)
	if owned[mutation] then
		return false
	end
	local before = MutationMath.mult(
		record,
		Config.Mutations,
		Config.Foods :: any,
		Config.Feed.FoodMutationCap
	)
	local rolled: { [string]: boolean } = record.rolled or {}
	for id, lucky in owned do
		if lucky then
			rolled[id] = true
		end
	end
	rolled[mutation] = true
	record.rolled = rolled
	local shown = row.incomeMult > before
	if shown then
		record.mutation = mutation
	end
	if Index.discover(data.discovered, record.id, mutation) then
		DataService.Discovered:Fire(player)
	end
	return shown
end

-- Fuses Config.Collection.FuseCount unmutated creatures of one kind, from the
-- base and the stash, into one mutated one. `canUse` leaves some out. Returns
-- the one that stays and those used up; nil, changing nothing, if too few.
function DataService.fuseCreatures(
	player: Player,
	id: string,
	canUse: (record: Types.CreatureRecord) -> boolean
): (Types.CreatureRecord?, { Types.CreatureRecord })
	local profile = activeProfile(player)
	if profile == nil then
		return nil, {}
	end
	local data = profile.Data :: PlayerData
	local rules = Config.Collection
	local kept, used = Collection.fusion(data.creatures, data.stash, id, rules.FuseCount, canUse)
	if kept == nil then
		return nil, {}
	end
	for _, record in used do
		DataService.removeCreature(player, record.uid)
	end
	kept.mutation = rules.FuseMutation
	discover(player, data, kept)
	return kept, used
end

-- Food and powers ------------------------------------------------------------

local function baseCreature(player: Player, uid: string): (PlayerData?, Types.CreatureRecord?)
	local data = DataService.getData(player)
	local index = if data then Collection.find(data.creatures, uid) else nil
	if data == nil or index == nil then
		return nil, nil
	end
	return data, data.creatures[index]
end

-- Marks every mutation the creature has that no food explains as won by luck,
-- so a food giving the same one later doesn't cap it.
local function keepLucky(record: Types.CreatureRecord)
	local rolled = record.rolled or {}
	for id, lucky in MutationMath.owned(record, Config.Foods :: any) do
		if lucky then
			rolled[id] = true
		end
	end
	record.rolled = rolled
end

-- A first serving: remembers the food (`glow` = eaten in its weather) and shows
-- its mutation if that earns more than what the creature has. False if it has
-- eaten this food before.
function DataService.learnFood(player: Player, uid: string, foodId: string, glow: boolean): boolean
	local data, record = baseCreature(player, uid)
	local food = Config.Foods[foodId :: Types.FoodId]
	if data == nil or record == nil or food == nil then
		return false
	end
	local eaten = record.eaten or {}
	if eaten[foodId] ~= nil then
		return false
	end
	keepLucky(record)
	local cap = Config.Feed.FoodMutationCap
	local before = MutationMath.mult(record, Config.Mutations, Config.Foods :: any, cap)
	eaten[foodId] = glow
	record.eaten = eaten
	local mutation = food.mutation
	if mutation then
		local mult = math.min(Config.Mutations[mutation].incomeMult, cap)
		if record.mutation == nil or mult > before then
			record.mutation = mutation
		end
		if Index.discover(data.discovered, record.id, mutation) then
			DataService.Discovered:Fire(player)
		end
	end
	return true
end

-- False if it already has the combo, empowered or plain.
function DataService.addCreatureCombo(
	player: Player,
	uid: string,
	id: string,
	empowered: boolean
): boolean
	local _, record = baseCreature(player, uid)
	if record == nil or (record.combos and record.combos[id] ~= nil) then
		return false
	end
	local combos = record.combos or {}
	combos[id] = empowered
	record.combos = combos
	return true
end

-- Picks which owned mutation shows. Income doesn't change.
function DataService.showMutation(player: Player, uid: string, mutation: string): boolean
	local _, record = baseCreature(player, uid)
	if record == nil or record.mutation == mutation then
		return false
	end
	local owned = MutationMath.owned(record, Config.Foods :: any)
	if owned[mutation] == nil then
		return false
	end
	record.rolled = record.rolled or {}
	for id, lucky in owned do
		if lucky then
			(record.rolled :: any)[id] = true
		end
	end
	record.mutation = mutation
	return true
end

-- Saves the powers picked for battle. The caller checks them.
function DataService.setEquipped(player: Player, uid: string, powers: { string }): boolean
	local _, record = baseCreature(player, uid)
	if record == nil then
		return false
	end
	record.equipped = powers
	return true
end

-- Feeds a base creature's meal slot (Math/Meal). Returns its meal now, if any.
function DataService.feedMeal(player: Player, uid: string, foodId: string): Types.Meal?
	local data = DataService.getData(player)
	local index = if data then Collection.find(data.creatures, uid) else nil
	if data == nil or index == nil then
		return nil
	end
	local record = data.creatures[index]
	record.meal = Meal.eat(record.meal, foodId)
	return record.meal
end

-- Runs every base creature's meal down; `ended` gets the uid of each that ran out.
function DataService.tickMeals(player: Player, seconds: number, ended: (uid: string) -> ())
	local data = DataService.getData(player)
	if data == nil or not isValidAmount(seconds) then
		return
	end
	for _, record in data.creatures do
		if Meal.tick(record, seconds) then
			ended(record.uid)
		end
	end
end

-- Moves stashed creatures into free slots. Returns those moved.
function DataService.refillFromStash(player: Player, slotCount: number): { Types.CreatureRecord }
	local profile = activeProfile(player)
	if profile == nil then
		return {}
	end
	local data = profile.Data :: PlayerData
	return Collection.refill(data.creatures, data.stash, slotCount)
end

-- Puts a stashed creature on the base, swapping if it is full: see
-- Collection.place, whose results it returns.
function DataService.placeFromStash(
	player: Player,
	uid: string,
	slotCount: number,
	worth: (record: Types.CreatureRecord) -> number?
): (Types.CreatureRecord?, Types.CreatureRecord?)
	local profile = activeProfile(player)
	if profile == nil then
		return nil, nil
	end
	local data = profile.Data :: PlayerData
	return Collection.place(data.creatures, data.stash, uid, slotCount, worth)
end

-- Food --------------------------------------------------------------------------

-- Adds up to `count` of a food, holding at most Config.Feed.MaxHeld. Returns
-- how many were added. `overCap` ignores the limit: food that was paid for or
-- won must never be lost.
function DataService.addFood(
	player: Player,
	foodId: string,
	count: number,
	overCap: boolean?
): number
	local data = DataService.getData(player)
	if data == nil or Config.Foods[foodId :: any] == nil or not isValidAmount(count) then
		return 0
	end
	local have = data.foods[foodId] or 0
	local room = if overCap then math.huge else math.max(Config.Feed.MaxHeld - have, 0)
	local added = math.clamp(math.floor(count), 0, room)
	if added > 0 then
		data.foods[foodId] = have + added
	end
	return added
end

-- Uses `count` (1 if left out) of a food. False, changing nothing, if the
-- player has fewer.
function DataService.takeFood(player: Player, foodId: string, count: number?): boolean
	local data = DataService.getData(player)
	local have = if data then data.foods[foodId] or 0 else 0
	local taken = count or 1
	if data == nil or not isValidAmount(taken) or have < taken then
		return false
	end
	data.foods[foodId] = have - taken
	return true
end

-- Rebirth ------------------------------------------------------------------------

-- Pays for and does the next rebirth in one step (2.13a): cash, uncollected
-- income, creatures, stash and upgrades are reset, part of the speed tier is
-- kept, and the count goes up. False, changing nothing, if the player isn't
-- loaded, is at the last rebirth or can't afford it.
function DataService.rebirth(player: Player, pay: Types.RebirthPay): boolean
	local data = DataService.getData(player)
	local row = if data then Config.Rebirths[data.rebirths + 1] else nil
	if data == nil or row == nil or not Rebirth.canPay(row, pay, data.cash, data.trophies) then
		return false
	end
	if RebirthJobs.current(Config.RebirthJobs[data.rebirths + 1], data.rebirthJobs) ~= nil then
		return false
	end
	local ladder = Config.Speed.Ladder
	local paidTier = 0
	for tier = 1, ladder.Count do
		if data.owned[`{ladder.ItemPrefix}{tier}`] then
			paidTier = tier
		end
	end
	for tier = 1, #Config.Upgrades.LockTime.seconds do
		data.owned[`{Config.Upgrades.LockTime.itemPrefix}{tier}`] = nil
	end
	for tier = 1, #Config.Upgrades.CarrySpeed.factors do
		data.owned[`{Config.Upgrades.CarrySpeed.itemPrefix}{tier}`] = nil
	end
	if pay == "Trophies" then
		data.trophies -= row.trophies
		DataService.TrophiesChanged:Fire(player, data.trophies)
	end
	data.cash = Config.Gameplay.StartingCash
	data.cashGiven = FriendGift.rebirthCash(data.cashGiven)
	pending[player] = nil
	data.offline = { cash = 0, seconds = 0 }
	table.clear(data.creatures)
	table.clear(data.stash)
	table.clear(data.expeditions)
	for key in data.upgrades :: any do
		(data.upgrades :: any)[key] = 0
	end
	data.speedTier = Rebirth.keptTier(data.speedTier, ladder.RebirthKeep, paidTier)
	data.rebirths += 1
	table.clear(data.rebirthJobs)
	DataService.CashChanged:Fire(player, data.cash)
	DataService.SpeedChanged:Fire(player)
	return true
end

-- Buys one level of a rebirth skill with a token (Config.Mastery).
function DataService.buyMastery(player: Player, id: string): boolean
	local data = DataService.getData(player)
	if data == nil or not Mastery.canBuy(data.rebirths, data.mastery, id) then
		return false
	end
	data.mastery[id] = (data.mastery[id] or 0) + 1
	return true
end

-- Expeditions --------------------------------------------------------------------

-- Moves a creature from the stash onto a trip. Returns it, or nil.
function DataService.sendExpedition(
	player: Player,
	uid: string,
	trip: string,
	endsAt: number
): Types.CreatureRecord?
	local data = DataService.getData(player)
	local index = if data then Collection.find(data.stash, uid) else nil
	if data == nil or index == nil or #data.expeditions >= Config.Expeditions.MaxOut then
		return nil
	end
	local record = table.remove(data.stash, index) :: Types.CreatureRecord
	table.insert(data.expeditions, { creature = record, trip = trip, endsAt = endsAt })
	return record
end

-- Puts a creature whose trip is over back in the stash. Returns the trip; nil,
-- changing nothing, if it isn't over or the stash is full.
function DataService.endExpedition(
	player: Player,
	uid: string,
	now: number
): Types.ExpeditionRecord?
	local data = DataService.getData(player)
	if data == nil then
		return nil
	end
	for index, expedition in data.expeditions do
		if expedition.creature.uid == uid then
			if
				now < expedition.endsAt or not DataService.addToStash(player, expedition.creature)
			then
				return nil
			end
			return table.remove(data.expeditions, index)
		end
	end
	return nil
end

-- Takes the creatures an order wants out of the stash and marks it filled.
-- False, changing nothing, if it already was or there are too few.
function DataService.fillOrder(player: Player, order: OrdersConfig.Order, period: number): boolean
	local data = DataService.getData(player)
	if data == nil then
		return false
	end
	local record = data.orders
	local isNew = record.period ~= period
	if (not isNew and record.done[order.id]) or not Orders.take(order, data.stash) then
		return false
	end
	if isNew then
		record.period = period
		table.clear(record.done)
	end
	record.done[order.id] = true
	return true
end

-- Studio testing only: every trip is over.
function DataService.debugEndTrips(player: Player)
	local data = DataService.getData(player)
	for _, expedition in if data then data.expeditions else {} do
		expedition.endsAt = 0
	end
end

-- Duels ---------------------------------------------------------------------------

-- Rests an owned creature, on the base or in the stash, until `untilTime` (unix
-- seconds). Never shortens a rest. False if not loaded, unknown or invalid.
function DataService.restCreature(player: Player, uid: string, untilTime: number): boolean
	local data = DataService.getData(player)
	if data == nil or not isValidAmount(untilTime) then
		return false
	end
	for _, list in { data.creatures, data.stash } do
		local index = Collection.find(list, uid)
		if index then
			list[index].restUntil = math.max(list[index].restUntil or 0, untilTime)
			return true
		end
	end
	return false
end

-- Counts a duel against today's XP limit. True if it gives XP.
function DataService.claimDuelXp(player: Player): boolean
	local data = DataService.getData(player)
	return data ~= nil and Duel.claimXpMatch(data.duel, Login.dayOf(os.time()))
end

-- Saves a ranked result.
function DataService.recordRanked(player: Player, rating: number, won: boolean)
	local data = DataService.getData(player)
	if data and isValidAmount(rating) then
		data.ranked.rating = rating
		data.ranked.matches += 1
		data.ranked.wins += if won then 1 else 0
	end
end

-- Closes ranked for a player until `untilTime` (unix seconds). Never shortens.
function DataService.banRanked(player: Player, untilTime: number)
	local data = DataService.getData(player)
	if data then
		data.ranked.banUntil = math.max(data.ranked.banUntil, untilTime)
	end
end

-- Capsules and eggs -----------------------------------------------------------

-- Adds an unopened capsule to the bag. False, changing nothing, if the player
-- isn't loaded, the creature is unknown or the bag is full.
function DataService.addCapsule(player: Player, record: Types.CapsuleRecord): boolean
	local profile = activeProfile(player)
	if profile == nil or Config.Creatures[record.creatureId] == nil then
		return false
	end
	local bag = (profile.Data :: PlayerData).capsules
	if #bag >= Config.Hatch.MaxCapsules then
		return false
	end
	table.insert(bag, record)
	return true
end

-- The capsule with this uid, or nil. Does not remove it.
function DataService.findCapsule(player: Player, uid: string): Types.CapsuleRecord?
	local profile = activeProfile(player)
	if profile == nil then
		return nil
	end
	for _, record in (profile.Data :: PlayerData).capsules do
		if record.uid == uid then
			return record
		end
	end
	return nil
end

-- Removes the capsule with this uid and returns it, or nil.
function DataService.removeCapsule(player: Player, uid: string): Types.CapsuleRecord?
	local profile = activeProfile(player)
	if profile == nil then
		return nil
	end
	local bag = (profile.Data :: PlayerData).capsules
	for index, record in bag do
		if record.uid == uid then
			return table.remove(bag, index)
		end
	end
	return nil
end

-- The egg in incubator `index`, or nil.
function DataService.getEgg(player: Player, index: number): Types.EggRecord?
	local profile = activeProfile(player)
	return if profile then (profile.Data :: PlayerData).incubators[tostring(index)] else nil
end

-- Sets the egg of an empty incubator. False if it is taken or not loaded.
function DataService.setEgg(player: Player, index: number, egg: Types.EggRecord): boolean
	local profile = activeProfile(player)
	if profile == nil then
		return false
	end
	local incubators = (profile.Data :: PlayerData).incubators
	local key = tostring(index)
	if incubators[key] ~= nil then
		return false
	end
	incubators[key] = egg
	return true
end

-- Empties incubator `index` and returns its egg, or nil.
function DataService.clearEgg(player: Player, index: number): Types.EggRecord?
	local profile = activeProfile(player)
	if profile == nil then
		return nil
	end
	local incubators = (profile.Data :: PlayerData).incubators
	local key = tostring(index)
	local egg = incubators[key]
	incubators[key] = nil
	return egg
end

-- Brings every egg's hatch time closer. Returns the changed eggs by incubator.
function DataService.hurryEggs(
	player: Player,
	seconds: number,
	now: number
): { [number]: Types.EggRecord }
	local changed: { [number]: Types.EggRecord } = {}
	local profile = activeProfile(player)
	if profile == nil or not isValidAmount(seconds) then
		return changed
	end
	for key, egg in (profile.Data :: PlayerData).incubators do
		local index = tonumber(key)
		if index and egg.hatchAt > now then
			egg.hatchAt = math.max(now, egg.hatchAt - seconds)
			changed[index] = egg
		end
	end
	return changed
end

-- Bubbles ---------------------------------------------------------------------

-- Counts a pop and stores the new pity count.
function DataService.recordPop(player: Player, pity: number): boolean
	local profile = activeProfile(player)
	if profile == nil or not isValidAmount(pity) then
		return false
	end
	local data = profile.Data :: PlayerData
	data.pity = pity
	data.stats.pops += 1
	return true
end

-- Items -----------------------------------------------------------------------

-- Free items are owned by everyone with a loaded profile.
function DataService.owns(player: Player, id: string): boolean
	local data = DataService.getData(player)
	local item = Config.Catalog[id]
	if data == nil or item == nil then
		return false
	end
	return Pricing.isFree(item) or data.owned[id] == true
end

-- Gives a catalog item. False if unknown, not loaded or already owned.
-- Callers take payment first.
function DataService.grantItem(player: Player, id: string): boolean
	local data = DataService.getData(player)
	if data == nil or Config.Catalog[id] == nil or DataService.owns(player, id) then
		return false
	end
	data.owned[id] = true
	DataService.ItemGranted:Fire(player, id)
	return true
end

-- Moves a catalog item to another player and takes it off its old owner. False,
-- changing nothing, if either isn't loaded, `from` doesn't own it, `to` already
-- does, or it is free. The caller checks that this item may be given.
function DataService.moveItem(from: Player, to: Player, id: string): boolean
	local data = DataService.getData(from)
	if from == to or data == nil or data.owned[id] ~= true or not DataService.isLoaded(to) then
		return false
	end
	if DataService.owns(to, id) then
		return false
	end
	data.owned[id] = nil
	local none = Config.Cosmetics.None
	if data.weapon == id then
		data.weapon = Config.Weapons.Default
	end
	if data.cosmetics.trail == id then
		DataService.setCosmetic(from, Config.Cosmetics.TrailSlot, none)
	end
	if data.cosmetics.jetpack == id then
		data.cosmetics.jetpack = nil -- the best one left, not none
		DataService.CosmeticChanged:Fire(from, Config.Jetpack.EquipSlot, none)
	end
	local item = Config.Catalog[id]
	if item.weapon and data.cosmetics.skins[item.weapon] == id then
		DataService.setCosmetic(from, item.weapon, none)
	end
	DataService.ItemRemoved:Fire(from, id)
	return DataService.grantItem(to, id)
end

-- Saves the weapon in hand. Ignores anything the player doesn't own.
function DataService.setWeapon(player: Player, id: string): boolean
	local data = DataService.getData(player)
	if data == nil or not DataService.owns(player, id) then
		return false
	end
	data.weapon = id
	return true
end

-- Speed -----------------------------------------------------------------------

-- Adds Speed Points (S1). Ignores anything but a finite number >= 0.
function DataService.addSpeedPoints(player: Player, amount: number): boolean
	local profile = activeProfile(player)
	if profile == nil or not isValidAmount(amount) then
		return false
	end
	(profile.Data :: PlayerData).speedPoints += amount
	DataService.SpeedChanged:Fire(player)
	return true
end

-- Takes Speed Points if the player has them (same rules as trySpend).
function DataService.trySpendSpeedPoints(player: Player, amount: number): boolean
	local profile = activeProfile(player)
	if profile == nil or not isValidAmount(amount) then
		return false
	end
	local data = profile.Data :: PlayerData
	if data.speedPoints < amount then
		return false
	end
	data.speedPoints -= amount
	DataService.SpeedChanged:Fire(player)
	return true
end

-- Raises the speed tier to `tier`; never lowers it. Returns the new tier.
function DataService.raiseSpeedTier(player: Player, tier: number): number?
	local profile = activeProfile(player)
	if profile == nil then
		return nil
	end
	local data = profile.Data :: PlayerData
	if tier > data.speedTier then
		data.speedTier = tier
		DataService.SpeedChanged:Fire(player)
	end
	return data.speedTier
end

-- Starts a temporary boost that ends `seconds` from now. A boost already
-- running is not stacked: it ends at the later of the two times.
function DataService.addBoost(player: Player, key: string, seconds: number): boolean
	local profile = activeProfile(player)
	if profile == nil or not isValidAmount(seconds) then
		return false
	end
	local boosts = (profile.Data :: PlayerData).boosts
	boosts[key] = math.max(boosts[key] or 0, os.time() + seconds)
	DataService.BoostsChanged:Fire(player)
	return true
end

-- Passes and perks (5.3) --------------------------------------------------------

function DataService.hasPass(player: Player, id: string): boolean
	local data = DataService.getData(player)
	return data ~= nil and data.passes[id] == true
end

-- True if it changed.
function DataService.setPass(player: Player, id: string, owned: boolean): boolean
	local data = DataService.getData(player)
	if data == nil or (data.passes[id] == true) == owned then
		return false
	end
	data.passes[id] = if owned then true else nil
	return true
end

function DataService.setPerk(player: Player, key: string, value: boolean | number): boolean
	local data = DataService.getData(player)
	if data == nil then
		return false
	end
	local perks = data.perks :: { [string]: any }
	assert(typeof(perks[key]) == typeof(value), `[DataService] no perk "{key}"`)
	perks[key] = value
	return true
end

function DataService.setStarterShown(player: Player, at: number)
	local data = DataService.getData(player)
	if data then
		data.flags.starterPackShownAt = at
	end
end

-- Stats and flags (3.1, 6.6, 6.7) -------------------------------------------------

function DataService.addStat(player: Player, key: string, amount: number)
	local data = DataService.getData(player)
	if data and isValidAmount(amount) then
		local stats = data.stats :: { [string]: number }
		assert(stats[key], `[DataService] no stat "{key}"`)
		stats[key] += amount
	end
end

-- Steals this week; a new week starts from 0.
function DataService.weeklySteals(data: PlayerData, week: number): number
	return if data.stats.weekId == week then data.stats.weeklySteals else 0
end

function DataService.recordSteal(player: Player)
	local data = DataService.getData(player)
	if data then
		local week = Quests.weekOf(Login.dayOf(os.time()))
		data.stats.weeklySteals = DataService.weeklySteals(data, week) + 1
		data.stats.weekId = week
		data.stats.steals += 1
	end
end

function DataService.setTutorialStep(player: Player, step: number)
	local data = DataService.getData(player)
	if data then
		data.flags.tutorialStep = step
	end
end

function DataService.setLastSeenVersion(player: Player, version: string)
	local data = DataService.getData(player)
	if data then
		data.flags.lastSeenVersion = version
	end
end

-- False if it was already claimed.
function DataService.markGroupReward(player: Player): boolean
	local data = DataService.getData(player)
	if data == nil or data.flags.groupRewardClaimed then
		return false
	end
	data.flags.groupRewardClaimed = true
	return true
end

-- Cosmetics -------------------------------------------------------------------

-- Equips catalog item `id` in `slot` ("Trail", "Jetpack", or a weapon id for its skin);
-- "" empties the slot. The caller (CosmeticService) has already checked that
-- the player owns the item and that it fits the slot.
function DataService.setCosmetic(player: Player, slot: string, id: string): boolean
	local data = DataService.getData(player)
	if data == nil then
		return false
	end
	if slot == Config.Cosmetics.TrailSlot then
		data.cosmetics.trail = id
	elseif slot == Config.Jetpack.EquipSlot then
		data.cosmetics.jetpack = id
	else
		data.cosmetics.skins[slot] = if id == Config.Cosmetics.None then nil else id
	end
	DataService.CosmeticChanged:Fire(player, slot, id)
	return true
end

-- Lifecycle -------------------------------------------------------------------

function DataService.init()
	ProfileStore.SetConstant("AUTO_SAVE_PERIOD", GAMEPLAY.AutosaveSeconds)
	if RunService:IsStudio() then
		ProfileStore.SetConstant("LOAD_REPEAT_PERIOD", GAMEPLAY.StudioLockRepeatSeconds)
		ProfileStore.SetConstant("SESSION_STEAL", GAMEPLAY.StudioLockStealSeconds)
	end
end

function DataService.start()
	Players.PlayerAdded:Connect(loadPlayer)
	Players.PlayerRemoving:Connect(DataService.release)
	-- Players who joined before start() ran (common in Studio).
	for _, player in Players:GetPlayers() do
		task.spawn(loadPlayer, player)
	end

	-- Release every session on shutdown. ProfileStore's own BindToClose then
	-- holds the server open until each final save has landed.
	game:BindToClose(function()
		for player in profiles do
			DataService.release(player)
		end
	end)
end

return DataService
