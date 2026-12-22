--!strict
-- What a player may do to one of their own creatures from its card (4.5b) or
-- the creature list (C4): the CreatureAction remote. The client names only the
-- action and the creature; PlotService and FeedService check everything else.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local FeedService = require(ServerScriptService.Server.Services.FeedService)
local PlotService = require(ServerScriptService.Server.Services.PlotService)

local MAX_UID_LENGTH = 64

local ACTIONS: { [string]: (Player, string) -> boolean } = {
	Sell = PlotService.sellCreature,
	Feed = FeedService.feedBest,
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
end

function CreatureActionService.init()
	Net.on("CreatureAction", {
		rate = Config.Collection.ActionRate,
		burst = Config.Collection.ActionBurst,
		validate = isCreatureAction,
	}, function(player: Player, payload: Types.CreatureActionPayload)
		ACTIONS[payload.action](player, payload.uid)
	end)
end

return CreatureActionService
