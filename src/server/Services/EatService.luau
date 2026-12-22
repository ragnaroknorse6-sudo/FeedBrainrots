--!strict
-- Eating a held food (Config.Eat). The client only asks; the server checks the
-- player holds that food, waits out the bite, checks again, then uses it up
-- and pays the effects.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local FeedService = require(ServerScriptService.Server.Services.FeedService)
local JetpackService = require(ServerScriptService.Server.Services.JetpackService)

local EAT = Config.Eat

local EatService = {}

local eating: { [Player]: thread } = {}

local function finish(player: Player, character: Model, foodId: Types.FoodId)
	eating[player] = nil
	character:SetAttribute(EAT.Attribute, nil)
	if player.Character ~= character or not FeedService.eat(player, foodId) then
		return
	end
	local energy = EAT.Foods[foodId].energy
	if energy > 0 then
		JetpackService.addFuel(player, energy)
	end
end

local function onEat(player: Player, payload: any)
	local foodId = payload.foodId :: Types.FoodId
	local character = player.Character
	if character == nil or eating[player] or not FeedService.canUse(player, foodId) then
		return
	end
	character:SetAttribute(EAT.Attribute, Workspace:GetServerTimeNow())
	eating[player] = task.delay(EAT.Seconds, finish, player, character, foodId)
end

function EatService.init()
	Net.on("EatFood", {
		rate = EAT.Rate,
		burst = EAT.Burst,
		validate = function(payload: unknown): boolean
			if typeof(payload) ~= "table" then
				return false
			end
			local foodId = (payload :: { [string]: unknown }).foodId
			return typeof(foodId) == "string" and EAT.Foods[foodId :: string] ~= nil
		end,
	}, onEat)
	Players.PlayerRemoving:Connect(function(player: Player)
		local thread = eating[player]
		if thread then
			task.cancel(thread)
			eating[player] = nil
		end
	end)
end

return EatService
