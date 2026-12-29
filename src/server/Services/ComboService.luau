--!strict
-- Food combos. When a creature has eaten every food of a recipe
-- (server/Data/ComboRecipes) it learns that combo power: a toast for the owner
-- and the "COMBO!" effect for everyone. FeedService calls this after a first
-- serving only, so a client can't fake one.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Combo = require(ReplicatedStorage.Shared.Math.Combo)
local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local ComboRecipes = require(ServerScriptService.Server.Data.ComboRecipes)
local DataService = require(ServerScriptService.Server.Services.DataService)

local ComboService = {}

local function announce(owner: Player, id: string, position: Vector3)
	local text = string.format(Config.Feed.ComboToast, Config.Powers[id].name)
	Net.fire(owner, "Toast", { text = text })
	Net.fireAll("Fx", { kind = Config.Combos.FxKind, position = position })
end

function ComboService.check(owner: Player, record: Types.CreatureRecord, position: Vector3)
	local found = Combo.unlocked(record.eaten or {}, ComboRecipes, record.combos or {})
	for _, combo in found do
		if DataService.addCreatureCombo(owner, record.uid, combo.id, combo.empowered) then
			announce(owner, combo.id, position)
		end
	end
end

function ComboService.init()
	-- The recipe book's hints: one ingredient each, never the whole recipe.
	local hints = {}
	for _, recipe in ComboRecipes do
		assert(Config.Powers[recipe.id], `[ComboService] no power for {recipe.id}`)
		for _, food in recipe.foods do
			assert(Config.Foods[food :: Types.FoodId], `[ComboService] bad food in {recipe.id}`)
		end
		table.insert(hints, `{recipe.id}:{recipe.foods[1]}`)
	end
	ReplicatedStorage:SetAttribute(Config.PowerScreen.HintAttribute, table.concat(hints, ";"))
end

return ComboService
