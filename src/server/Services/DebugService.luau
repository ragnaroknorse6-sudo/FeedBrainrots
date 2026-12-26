--!strict
-- Studio-only debug commands (minimal 7.4a, docs/PLAN.md M1). Lets testers
-- skip the grind: give cash, force the next bubble rarity, pop a bubble.
--
-- Outside Studio this service does nothing: it never handles DebugCommand
-- and never tells a client it may see the debug panel. The full debug and
-- admin panel (admin list, more commands, logging) comes in 7.4a/7.2d.
--
-- Commands (DebugCommand payload { cmd: string, args: { any } }):
--   GiveCash    { amount: number }   adds cash through DataService
--   GiveTrophies { amount: number }  adds trophies through DataService
--   ForceRarity { rarity: RarityId } next bubble (BubbleService) uses this rarity
--   UpgradeSlots {}                  buys the next slot upgrade (real price)
--   GiveCreature { creatureId }      adds a level-1 creature to a free slot, or the stash
--   BubbleWaveNow {}                 the coming bubble wave fires after its windup
--   BubbleStorm {}                   toggles the Bubble Storm event (through EventService)
--   Merchant { visit }               the travelling merchant comes now, with that visit's offers
--   ForceEvent { eventId }           starts that event now (3.4e)
--   EndEvent {}                      ends the running event
--   FeedBoss {}                      fills Config.Boss.DebugFillShare of the boss bar
--   LevelAll    {}                   every base creature gains one level
--   GivePass    { passId }           turns a game pass on or off until the rejoin
--   UseBoost    { consumableId }     applies a one-use purchase for free
--   ShowOffer   { moment }           shows that smart offer now
--   FillPlots   { "ridge" | "all" }  dummy plots on the free sockets of your arena or all
--   ClearPlots  {}                   empties the dummy plots
--   GiveCapsule { creatureId, mutation? }  adds a capsule with that creature to the bag
--   PopNearest  {}                   pops the bubble nearest the player
--   GiveWeapon  { weaponId }         gives a catalog weapon for free
--   ForceMutation { mutationId }     the next level-up rolls this mutation
--   SkipDays    { days: 1 | 2 }        as if the last login was that many days earlier
--   EarnSpin    {}                   an hour of play time towards a free spin
--   NextGift    {}                   play time jumps to the next playtime gift
--   FinishChapter {}                 finishes the open chapter of rebirth jobs
--   FillHype    {}                   fills the hype bar: God Mode starts
--   FinishQuests {}                  fills every quest's bar
--   SkipQuests  { days: 1 | 7 }      as if the quests were rolled that many days earlier
--   FindAll     {}                   every creature is found in the Index
--   SkipAway    {}                   offline cash for Config.Offline.DebugAwayHours
--   StartDuel   { mode }             practice duel: "fight", "idle" (it stands still) or "short" (idle, 20 s)
--   StopDuel    {}                   stops it
--   GiveFood    { foodId }           gives Config.Feed.DebugGiveCount of a food

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Signal = require(ReplicatedStorage.Shared.Util.Signal)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)
local BossService = require(ServerScriptService.Server.Services.BossService)
local DuelService = require(ServerScriptService.Server.Services.DuelService)
local EventService = require(ServerScriptService.Server.Services.EventService)
local FeedService = require(ServerScriptService.Server.Services.FeedService)
local GiftService = require(ServerScriptService.Server.Services.GiftService)
local GrowthService = require(ServerScriptService.Server.Services.GrowthService)
local HypeService = require(ServerScriptService.Server.Services.HypeService)
local HatchService = require(ServerScriptService.Server.Services.HatchService)
local LoginService = require(ServerScriptService.Server.Services.LoginService)
local MerchantService = require(ServerScriptService.Server.Services.MerchantService)
local OfflineService = require(ServerScriptService.Server.Services.OfflineService)
local QuestService = require(ServerScriptService.Server.Services.QuestService)
local RebirthService = require(ServerScriptService.Server.Services.RebirthService)
local SpinService = require(ServerScriptService.Server.Services.SpinService)
local StateService = require(ServerScriptService.Server.Services.StateService)
local OfferService = require(ServerScriptService.Server.Services.OfferService)
local PassService = require(ServerScriptService.Server.Services.PassService)
local PurchaseService = require(ServerScriptService.Server.Services.PurchaseService)
local PlotService = require(ServerScriptService.Server.Services.PlotService)

type RarityId = Types.RarityId

local GAMEPLAY = Config.Gameplay
local ENABLED = RunService:IsStudio()

local DebugService = {}

-- Fires for the PopNearest command (BubbleService).
DebugService.PopRequested = Signal.new() :: Signal.Signal<Player>

local forcedRarity: RarityId? = nil
local waveNow = false

-- For BubbleService: returns the forced rarity once, then clears
-- it. nil means roll normally.
function DebugService.takeForcedRarity(): RarityId?
	local rarity = forcedRarity
	forcedRarity = nil
	return rarity
end

-- For BubbleService: true once after the BubbleWaveNow command.
function DebugService.takeWaveNow(): boolean
	local requested = waveNow
	waveNow = false
	return requested
end

local function isFiniteNumber(value: unknown): boolean
	return typeof(value) == "number" and value == value and value > -math.huge and value < math.huge
end

-- One checker per command. Each gets the args array and returns true only
-- if the args are exactly right.
local ARG_CHECKS: { [string]: (args: { any }) -> boolean } = {
	LevelAll = function(args)
		return #args == 0
	end,
	GivePass = function(args)
		return typeof(args[1]) == "string" and Config.Passes.Passes[args[1]] ~= nil
	end,
	UseBoost = function(args)
		return typeof(args[1]) == "string" and Config.Monetization.Consumables[args[1]] ~= nil
	end,
	ShowOffer = function(args)
		return typeof(args[1]) == "string" and Config.Offers.Moments[args[1]] ~= nil
	end,
	GiveCash = function(args)
		local amount = args[1]
		return #args == 1
			and isFiniteNumber(amount)
			and amount > 0
			and amount <= GAMEPLAY.DebugMaxGiveCash
	end,
	GiveTrophies = function(args)
		local amount = args[1]
		return #args == 1
			and isFiniteNumber(amount)
			and amount > 0
			and amount <= Config.Trophies.DebugMaxGive
	end,
	ForceRarity = function(args)
		local rarity = args[1]
		return #args == 1 and typeof(rarity) == "string" and Config.Rarities[rarity :: any] ~= nil
	end,
	UpgradeSlots = function(args)
		return next(args) == nil
	end,
	BubbleWaveNow = function(args)
		return next(args) == nil
	end,
	BubbleStorm = function(args)
		return next(args) == nil
	end,
	ForceEvent = function(args)
		local id = args[1]
		return #args == 1 and typeof(id) == "string" and Config.Events.Events[id :: string] ~= nil
	end,
	EndEvent = function(args)
		return next(args) == nil
	end,
	FeedBoss = function(args)
		return next(args) == nil
	end,
	FillPlots = function(args)
		return #args == 1 and (args[1] == "ridge" or args[1] == "all")
	end,
	ClearPlots = function(args)
		return next(args) == nil
	end,
	GiveWeapon = function(args)
		local id = args[1]
		return #args == 1 and typeof(id) == "string" and Config.Catalog[id] ~= nil
	end,
	GiveCapsule = function(args)
		local id = args[1]
		local mutation = args[2]
		return #args <= 2
			and typeof(id) == "string"
			and Config.Creatures[id] ~= nil
			and (
				mutation == nil
				or (typeof(mutation) == "string" and Config.Mutations[mutation] ~= nil)
			)
	end,
	PopNearest = function(args)
		return next(args) == nil
	end,
	ForceMutation = function(args)
		local id = args[1]
		return #args == 1 and typeof(id) == "string" and Config.Mutations[id] ~= nil
	end,
	GiveFood = function(args)
		local foodId = args[1]
		return #args == 1 and typeof(foodId) == "string" and Config.Foods[foodId :: any] ~= nil
	end,
	SkipDays = function(args)
		return #args == 1 and (args[1] == 1 or args[1] == 2)
	end,
	StartDuel = function(args)
		return #args == 1 and (args[1] == "fight" or args[1] == "idle" or args[1] == "short")
	end,
	StopDuel = function(args)
		return next(args) == nil
	end,
	EarnSpin = function(args)
		return next(args) == nil
	end,
	NextGift = function(args)
		return next(args) == nil
	end,
	FinishChapter = function(args)
		return next(args) == nil
	end,
	FillHype = function(args)
		return next(args) == nil
	end,
	FinishQuests = function(args)
		return next(args) == nil
	end,
	SkipQuests = function(args)
		return #args == 1 and (args[1] == 1 or args[1] == 7)
	end,
	FindAll = function(args)
		return next(args) == nil
	end,
	EndTrips = function(args)
		return next(args) == nil
	end,
	Merchant = function(args)
		return #args == 1 and isFiniteNumber(args[1]) and args[1] % 1 == 0 and args[1] >= 0
	end,
	SkipAway = function(args)
		return next(args) == nil
	end,
	GiveCreature = function(args)
		local creatureId = args[1]
		return #args == 1 and typeof(creatureId) == "string" and Config.Creatures[creatureId] ~= nil
	end,
}

local function validate(payload: unknown): boolean
	if typeof(payload) ~= "table" then
		return false
	end
	local p = payload :: { [any]: any }
	local cmd, args = p.cmd, p.args
	if typeof(cmd) ~= "string" or typeof(args) ~= "table" then
		return false
	end
	local check = ARG_CHECKS[cmd]
	return check ~= nil and check(args)
end

local function handle(player: Player, payload: { cmd: string, args: { any } })
	local cmd, args = payload.cmd, payload.args
	if cmd == "GiveCash" then
		local amount = args[1] :: number
		if DataService.addCash(player, amount) then
			print(`[DebugService] {player.Name} +{amount} cash`)
		end
	elseif cmd == "GiveTrophies" then
		DataService.addTrophies(player, args[1] :: number)
		print(`[DebugService] {player.Name} +{args[1]} trophies`)
	elseif cmd == "ForceRarity" then
		forcedRarity = args[1] :: RarityId
		print(`[DebugService] {player.Name} forced next bubble rarity: {forcedRarity}`)
	elseif cmd == "UpgradeSlots" then
		local ok, reason = PlotService.tryUpgradeSlots(player)
		if ok then
			print(`[DebugService] {player.Name} slots now {PlotService.getSlotCount(player)}`)
		else
			print(`[DebugService] {player.Name} slot upgrade refused: {reason}`)
		end
	elseif cmd == "GiveCreature" then
		local record = PlotService.receiveCreature(player, args[1] :: string)
		if record then
			print(`[DebugService] {player.Name} got {record.id} on slot {record.slot}`)
		else
			print(`[DebugService] {player.Name} GiveCreature refused (stash full or not loaded)`)
		end
	elseif cmd == "GiveFood" then
		local added =
			FeedService.giveFood(player, args[1] :: Types.FoodId, Config.Feed.DebugGiveCount)
		print(`[DebugService] {player.Name} got {added} {args[1]}`)
	elseif cmd == "ForceMutation" then
		GrowthService.forceNextMutation(args[1] :: string)
		print(`[DebugService] {player.Name} forced next mutation: {args[1]}`)
	elseif cmd == "SkipDays" then
		LoginService.debugSkip(player, args[1] :: number)
		print(`[DebugService] {player.Name} skipped {args[1]} login day(s)`)
	elseif cmd == "EarnSpin" then
		SpinService.debugEarn(player)
		print(`[DebugService] {player.Name} earned a spin`)
	elseif cmd == "NextGift" then
		GiftService.debugSkip(player)
		print(`[DebugService] {player.Name} skipped to the next gift`)
	elseif cmd == "FinishChapter" then
		RebirthService.debugFinishChapter(player)
		print(`[DebugService] {player.Name} finished a rebirth chapter`)
	elseif cmd == "FillHype" then
		HypeService.debugFill(player)
		print(`[DebugService] {player.Name} filled the hype bar`)
	elseif cmd == "FinishQuests" then
		QuestService.debugFinish(player)
		print(`[DebugService] {player.Name} finished all quests`)
	elseif cmd == "SkipQuests" then
		QuestService.debugAge(player, args[1] :: number)
		print(`[DebugService] {player.Name} aged the quests {args[1]} day(s)`)
	elseif cmd == "FindAll" then
		DataService.debugDiscoverAll(player)
		print(`[DebugService] {player.Name} found every creature`)
	elseif cmd == "EndTrips" then
		DataService.debugEndTrips(player)
		StateService.markDirty(player, "expeditions")
		print(`[DebugService] {player.Name} ended every trip`)
	elseif cmd == "Merchant" then
		MerchantService.debugVisit(args[1] :: number)
		print(`[DebugService] {player.Name} called the merchant for visit {args[1]}`)
	elseif cmd == "SkipAway" then
		OfflineService.debugAway(player, Config.Offline.DebugAwayHours)
		print(`[DebugService] {player.Name} away for {Config.Offline.DebugAwayHours} h`)
	elseif cmd == "FillPlots" then
		local ridge = if args[1] == "ridge" then PlotService.getRidge(player) else nil
		if args[1] == "ridge" and ridge == nil then
			return
		end
		local built = PlotService.fillWithDummies(ridge)
		print(`[DebugService] {player.Name} added {built} dummy plot(s)`)
	elseif cmd == "ClearPlots" then
		print(`[DebugService] {player.Name} cleared {PlotService.clearDummies()} dummy plot(s)`)
	elseif cmd == "GiveWeapon" then
		local id = args[1] :: string
		local ok = DataService.grantItem(player, id)
		print(`[DebugService] {player.Name} {if ok then "got" else "already has"} {id}`)
	elseif cmd == "GiveCapsule" then
		local id = args[1] :: string
		HatchService.addCapsule(player, {
			creatureId = id,
			rarity = Config.Creatures[id].rarity,
			mutation = args[2] :: string?,
		})
		print(`[DebugService] {player.Name} got a capsule with {id}`)
	elseif cmd == "PopNearest" then
		DebugService.PopRequested:Fire(player)
	elseif cmd == "BubbleWaveNow" then
		waveNow = true
		print(`[DebugService] {player.Name} asked for a bubble wave now`)
	elseif cmd == "BubbleStorm" then
		local storm = Config.Bubbles.DebugStormEventId
		local on = EventService.current() ~= storm
		if on then
			EventService.force(storm)
		else
			EventService.stop()
		end
		print(
			`[DebugService] {player.Name} turned {storm} {if on then "on" else "off"} (from the next wave)`
		)
	elseif cmd == "ForceEvent" then
		EventService.force(args[1] :: string)
		print(`[DebugService] {player.Name} forced event {args[1]}`)
	elseif cmd == "EndEvent" then
		EventService.stop()
		print(`[DebugService] {player.Name} ended the event`)
	elseif cmd == "LevelAll" then
		FeedService.debugLevelAll(player)
		print(`[DebugService] {player.Name} levelled every creature up`)
	elseif cmd == "GivePass" then
		local id = args[1] :: string
		local owned = not DataService.hasPass(player, id)
		PassService.set(player, id, owned)
		print(`[DebugService] {player.Name} pass {id}: {owned}`)
	elseif cmd == "UseBoost" then
		local used = PurchaseService.debugApply(player, args[1] :: string)
		print(`[DebugService] {player.Name} boost {args[1]}: {used}`)
	elseif cmd == "ShowOffer" then
		OfferService.show(player, args[1] :: string, true)
	elseif cmd == "StartDuel" then
		local seconds = if args[1] == "short" then Config.Duel.Practice.ShortSeconds else nil
		local ok = DuelService.startPractice(player, args[1] == "fight", seconds)
		print(
			`[DebugService] {player.Name} duel ({args[1]}): {if ok then "started" else "refused"}`
		)
	elseif cmd == "StopDuel" then
		DuelService.stopPractice(player)
		print(`[DebugService] {player.Name} stopped the duel`)
	elseif cmd == "FeedBoss" then
		BossService.debugFeed(player)
		print(`[DebugService] {player.Name} fed the boss`)
	end
end

function DebugService.init()
	if not ENABLED then
		return
	end
	Net.on("DebugCommand", {
		rate = GAMEPLAY.DebugRate,
		burst = GAMEPLAY.DebugBurst,
		validate = validate,
	}, handle)
end

function DebugService.start()
	if not ENABLED then
		return
	end
	-- Tell each client it may show the debug panel.
	local function grant(player: Player)
		Net.fire(player, "AdminAccess", { admin = false, debug = true })
	end
	Players.PlayerAdded:Connect(grant)
	for _, player in Players:GetPlayers() do
		grant(player)
	end
end

return DebugService
