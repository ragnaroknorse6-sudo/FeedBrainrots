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
local Signal = require(ReplicatedStorage.Shared.Util.Signal)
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
-- Fires when the player gains a catalog item, with its id.
DataService.ItemGranted = Signal.new() :: Signal.Signal<Player, string>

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

	-- Yields until the lock is ours, or gives up if the player leaves.
	local profile = store:StartSessionAsync(`{GAMEPLAY.DataKeyPrefix}{player.UserId}`, {
		Cancel = function()
			return not isInGame(player)
		end,
	})
	loading[player] = nil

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

	-- Uncollected income joins the cash in every final save (leave, shutdown).
	profile.OnLastSave:Connect(function()
		data.cash += pending[player] or 0
		pending[player] = nil
	end)

	-- Fires on our own release and when another server takes the lock.
	profile.OnSessionEnd:Connect(function()
		profiles[player] = nil
		if isInGame(player) then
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
function DataService.trySpend(player: Player, amount: number): boolean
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
	return true
end

-- Gives `amount`. Returns false, changing nothing, if the player isn't
-- loaded or `amount` isn't a finite number >= 0.
function DataService.addCash(player: Player, amount: number): boolean
	local profile = activeProfile(player)
	if profile == nil or not isValidAmount(amount) then
		return false
	end
	local data = profile.Data :: PlayerData
	data.cash += amount
	DataService.CashChanged:Fire(player, data.cash)
	return true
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
	if amount <= 0 or not DataService.addCash(player, amount) then
		return 0
	end
	pending[player] = nil
	return amount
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

-- Moves stashed creatures into free slots. Returns those moved.
function DataService.refillFromStash(player: Player, slotCount: number): { Types.CreatureRecord }
	local profile = activeProfile(player)
	if profile == nil then
		return {}
	end
	local data = profile.Data :: PlayerData
	return Collection.refill(data.creatures, data.stash, slotCount)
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
	return item.price == 0 or data.owned[id] == true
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

-- Saves the weapon in hand. Ignores anything the player doesn't own.
function DataService.setWeapon(player: Player, id: string): boolean
	local data = DataService.getData(player)
	if data == nil or not DataService.owns(player, id) then
		return false
	end
	data.weapon = id
	return true
end

-- Lifecycle -------------------------------------------------------------------

function DataService.init()
	ProfileStore.SetConstant("AUTO_SAVE_PERIOD", GAMEPLAY.AutosaveSeconds)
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
