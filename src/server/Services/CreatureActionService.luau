--!strict
-- What a player may do to one of their own creatures from its card (4.5b) or
-- the creature list (C4): the CreatureAction remote. The client names only the
-- action, the creature and the food to feed; PlotService and FeedService check everything else.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local FeedService = require(ServerScriptService.Server.Services.FeedService)
local PlotService = require(ServerScriptService.Server.Services.PlotService)
local ShowcaseService = require(ServerScriptService.Server.Services.ShowcaseService)

local MAX_UID_LENGTH = 64

local ACTIONS: { [string]: (Player, string, string?) -> boolean } = {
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
}

local CreatureActionService = {}

local function isCreatureAction(value: unknown): boolean
	if typeof(value) ~= "table" then
		return false
	end
	local payload = value :: { [any]: any }
	return typeof(payload.action) == "string"
		and ACTIONS[payload.action] ~= nil
		and typeof(payload.uid) == "string"
		and #payload.uid <= MAX_UID_LENGTH
		and (
			payload.foodId == nil
			or (typeof(payload.foodId) == "string" and Config.Foods[payload.foodId :: any] ~= nil)
		)
end

function CreatureActionService.init()
	Net.on("CreatureAction", {
		rate = Config.Collection.ActionRate,
		burst = Config.Collection.ActionBurst,
		validate = isCreatureAction,
	}, function(player: Player, payload: Types.CreatureActionPayload)
		ACTIONS[payload.action](player, payload.uid, payload.foodId)
	end)
end

return CreatureActionService
