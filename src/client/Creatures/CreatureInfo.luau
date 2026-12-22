--!strict
-- Reads a base creature from its model's attributes, which only the server
-- writes, and works out its income as the server does.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Income = require(ReplicatedStorage.Shared.Math.Income)
local Types = require(ReplicatedStorage.Shared.Types)

local TABLES: Income.Tables = {
	creatures = Config.Creatures :: any,
	growth = Config.Growth :: any,
	mutations = Config.Mutations :: any,
	rebirths = Config.Rebirths :: any,
	passMult = Config.Income.PassMult,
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
	}
end

-- Cash per second of one of the local player's creatures, without boosts.
function CreatureInfo.incomeOf(record: Types.CreatureRecord): number
	return Income.creature(record, numberOf(Players.LocalPlayer, "Rebirths"), TABLES)
end

return CreatureInfo
