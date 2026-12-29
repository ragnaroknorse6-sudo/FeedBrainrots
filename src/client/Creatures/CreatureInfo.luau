--!strict
-- Reads a base creature from its model's attributes, which only the server
-- writes, and works out its income as the server does.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Income = require(ReplicatedStorage.Shared.Math.Income)
local Meal = require(ReplicatedStorage.Shared.Math.Meal)
local Star = require(ReplicatedStorage.Shared.Math.Star)
local Types = require(ReplicatedStorage.Shared.Types)

local TABLES: Income.Tables = {
	creatures = Config.Creatures :: any,
	growth = Config.Growth :: any,
	mutations = Config.Mutations :: any,
	foods = Config.Foods :: any,
	foodCap = Config.Feed.FoodMutationCap,
	rebirths = Config.Rebirths :: any,
	passMult = 1, -- the server sends passes and friends as one attribute
	mealMult = function(record: Types.CreatureRecord): number
		return Meal.incomeMult(record) * Star.mult(record.id, Workspace:GetServerTimeNow())
	end,
}

local CreatureInfo = {}

local function numberOf(instance: Instance, name: string): number
	local value = instance:GetAttribute(name)
	return if typeof(value) == "number" then value else 0
end

function CreatureInfo.isMine(instance: Instance): boolean
	return instance:IsA("Model")
		and instance:GetAttribute("OwnerUserId") == Players.LocalPlayer.UserId
end

-- The creature's running meal, or nil.
function CreatureInfo.mealOf(model: Model): Types.Meal?
	local foodId = model:GetAttribute(Config.Feed.Meal.FoodAttribute)
	local left = numberOf(model, Config.Feed.Meal.EndsAtAttribute) - Workspace:GetServerTimeNow()
	return if typeof(foodId) == "string" and left > 0
		then { foodId = foodId, secondsLeft = left }
		else nil
end

-- The creature as its model describes it, or nil if it isn't one.
function CreatureInfo.recordOf(model: Model): Types.CreatureRecord?
	local uid, id = model:GetAttribute("Uid"), model:GetAttribute("CreatureId")
	if typeof(uid) ~= "string" or typeof(id) ~= "string" or Config.Creatures[id] == nil then
		return nil
	end
	local mutation = model:GetAttribute(Config.MutationFx.Attribute)
	return {
		uid = uid,
		id = id,
		level = numberOf(model, Config.LevelUp.Attribute),
		xp = numberOf(model, Config.XpBar.XpAttribute),
		mutation = if typeof(mutation) == "string" and Config.Mutations[mutation]
			then mutation
			else nil,
		slot = 0,
		meal = CreatureInfo.mealOf(model),
	}
end

-- Cash per second of one of the local player's creatures, with their passes,
-- Premium and friends but without the 2x boost.
function CreatureInfo.incomeOf(record: Types.CreatureRecord): number
	local bonus = numberOf(Players.LocalPlayer, Config.Passes.BonusAttribute)
	return Income.creature(record, numberOf(Players.LocalPlayer, "Rebirths"), TABLES)
		* if bonus > 0 then bonus else 1
end

return CreatureInfo
