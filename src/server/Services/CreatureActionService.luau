--!strict
-- What a player may do to one of their own creatures from its card (4.5b) or
-- the creature list (C4): the CreatureAction remote. The client names only the
-- action, the creature and what it picked; the services check everything else.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local Collection = require(ReplicatedStorage.Shared.Math.Collection)
local CreatureVisuals = require(ReplicatedStorage.Shared.CreatureVisuals)
local Duel = require(ReplicatedStorage.Shared.Math.Duel)
local MutationMath = require(ReplicatedStorage.Shared.Math.Mutation)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)
local FeedService = require(ServerScriptService.Server.Services.FeedService)
local PlotService = require(ServerScriptService.Server.Services.PlotService)
local ShowcaseService = require(ServerScriptService.Server.Services.ShowcaseService)
local StateService = require(ServerScriptService.Server.Services.StateService)

local MAX_UID_LENGTH = 64

local function recordOf(player: Player, uid: string): Types.CreatureRecord?
	local data = DataService.getData(player)
	local index = if data then Collection.find(data.creatures, uid) else nil
	return if data and index then data.creatures[index] else nil
end

-- Its two food combos for the arena: only ones it has, none twice.
local function equip(player: Player, uid: string, powers: { string }): boolean
	local record = recordOf(player, uid)
	if record == nil then
		return false
	end
	local available = Duel.available(record)
	for i, id in powers do
		if not table.find(available, id) or table.find(powers, id) ~= i then
			return false
		end
	end
	if not DataService.setEquipped(player, uid, powers) then
		return false
	end
	StateService.markDirty(player, "creatures")
	return true
end

local function showMutation(player: Player, uid: string, mutation: string): boolean
	if not DataService.showMutation(player, uid, mutation) then
		return false
	end
	local record = recordOf(player, uid)
	local model = PlotService.getCreatureModel(player, uid)
	if record and model then
		CreatureVisuals.setMutation(
			model,
			record.mutation,
			MutationMath.glows(record, Config.Foods :: any)
		)
	end
	StateService.markDirty(player, "creatures")
	return true
end

local ACTIONS: { [string]: (Player, string, any) -> boolean } = {
	Sell = function(player: Player, uid: string): boolean
		return PlotService.sellCreature(player, uid)
	end,
	Feed = FeedService.feedByHand,
	Place = function(player: Player, uid: string): boolean
		return PlotService.placeFromStash(player, uid)
	end,
	Fuse = function(player: Player, uid: string): boolean
		return PlotService.fuseCreatures(player, uid)
	end,
	Show = ShowcaseService.show,
	Equip = equip,
	Mutation = showMutation,
}

local CreatureActionService = {}

local function isPowerList(value: unknown): boolean
	if typeof(value) ~= "table" then
		return false
	end
	local count = 0
	for key, id in value :: { [any]: any } do
		count += 1
		if
			typeof(key) ~= "number"
			or typeof(id) ~= "string"
			or Config.Powers[id] == nil
			or count > Config.Duel.ComboSlots
		then
			return false
		end
	end
	return count == #(value :: { any })
end

local function isCreatureAction(value: unknown): boolean
	if typeof(value) ~= "table" then
		return false
	end
	local payload = value :: { [any]: any }
	return typeof(payload.action) == "string"
		and ACTIONS[payload.action] ~= nil
		and typeof(payload.uid) == "string"
		and #payload.uid <= MAX_UID_LENGTH
		and (payload.foodId == nil or (typeof(payload.foodId) == "string" and Config.Foods[payload.foodId :: any] ~= nil))
		and (payload.action ~= "Equip" or isPowerList(payload.powers))
		and (
			payload.action ~= "Mutation"
			or (typeof(payload.mutation) == "string" and Config.Mutations[payload.mutation] ~= nil)
		)
end

function CreatureActionService.init()
	Net.on("CreatureAction", {
		rate = Config.Collection.ActionRate,
		burst = Config.Collection.ActionBurst,
		validate = isCreatureAction,
	}, function(player: Player, payload: Types.CreatureActionPayload)
		local extra: any = payload.foodId
		if payload.action == "Equip" then
			extra = payload.powers
		elseif payload.action == "Mutation" then
			extra = payload.mutation
		end
		ACTIONS[payload.action](player, payload.uid, extra)
	end)
end

return CreatureActionService
