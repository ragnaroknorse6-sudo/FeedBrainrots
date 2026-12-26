--!strict
-- Growth (step 2.7b). Feeding adds XP to a creature's saved record
-- (FeedService); this turns that total into a level. On a level-up the server
-- saves the new level (income reads it), writes it on the model and tells the
-- owner (an Fx the client draws). Some levels start a new growth stage
-- (Config.Stages). Only the server decides XP and levels; no
-- remote can set either.
--
-- The size change is each client's (RoamController), from the Level attribute.
-- Clients move creatures themselves, so a Model:ScaleTo here would replicate
-- only the parts it moved, to where the server has them, and pull the model apart.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local BubbleRoll = require(ReplicatedStorage.Shared.Math.BubbleRoll)
local CreatureVisuals = require(ReplicatedStorage.Shared.CreatureVisuals)
local EventModifiers = require(ReplicatedStorage.Shared.Math.EventModifiers)
local GrowthMath = require(ReplicatedStorage.Shared.Math.Growth)
local Meal = require(ReplicatedStorage.Shared.Math.Meal)
local Mutation = require(ReplicatedStorage.Shared.Math.Mutation)
local Net = require(ReplicatedStorage.Shared.Net)
local Stage = require(ReplicatedStorage.Shared.Math.Stage)
local Signal = require(ReplicatedStorage.Shared.Util.Signal)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)
local PlotService = require(ServerScriptService.Server.Services.PlotService)
local StateService = require(ServerScriptService.Server.Services.StateService)

local LEVELS = Config.Growth
local FX = Config.LevelUp

local GrowthService = {}

-- Fires (owner, record, oldLevel, newLevel) after a level-up is saved.
GrowthService.LeveledUp =
	Signal.new() :: Signal.Signal<Player, Types.CreatureRecord, number, number>

local rng = Random.new()
local forcedMutation: string? = nil -- Studio debug: the next level-up rolls this

-- Mutations (step 2.11a) -----------------------------------------------------

-- One roll per level gained: the base chances, raised by the running event and
-- by the food that caused the level-up or the creature's meal. A creature has one mutation; only a
-- better one replaces it.
local function rollMutation(
	owner: Player,
	record: Types.CreatureRecord,
	model: Model,
	foodId: Types.FoodId?,
	rolls: number
)
	local chances = Mutation.withFood(
		EventModifiers.mutations(Config.Mutations, EventModifiers.current()),
		if foodId then Config.Foods[foodId] else nil,
		1 + Meal.bonus(record, "luck")
	)
	local best: string? = nil
	for _ = 1, rolls do
		local rolled = forcedMutation or BubbleRoll.mutation(rng, chances)
		forcedMutation = nil
		if rolled and Mutation.isBetter(best or record.mutation, rolled, Config.Mutations) then
			best = rolled
		end
	end
	if best == nil or not DataService.setCreatureMutation(owner, record.uid, best) then
		return
	end
	CreatureVisuals.setMutation(model, best)
	local def = Config.Creatures[record.id]
	local name = if def then def.displayName else record.id
	Net.fire(owner, "Toast", {
		text = `{name} turned {best}! {Config.Mutations[best].incomeMult}x income`,
	})
	Net.fire(owner, "Fx", {
		kind = Config.MutationFx.Reveal.FxKind,
		creatureId = record.id,
		level = record.level,
		mutation = best,
	})
	if Config.MutationFx.Announce[best] then
		Net.fireAll("Announcement", {
			playerName = owner.DisplayName,
			userId = owner.UserId,
			creatureId = record.id,
			mutation = best,
			how = "Mutated",
		})
	end
end

-- Studio debug only (DebugService): makes the next level-up roll `id`.
function GrowthService.forceNextMutation(id: string)
	forcedMutation = id
end

-- Levelling --------------------------------------------------------------------

-- Call after adding XP to `record`. Raises its level if the XP total has
-- passed a threshold (several levels at once are fine). `model` is its model,
-- `foodId` the food that gave the XP.
function GrowthService.check(
	owner: Player,
	record: Types.CreatureRecord,
	model: Model,
	foodId: Types.FoodId?
)
	local oldLevel = record.level
	local newLevel = GrowthMath.levelFor(record.xp, LEVELS)
	if newLevel <= oldLevel or not DataService.setCreatureLevel(owner, record.uid, newLevel) then
		return
	end
	model:SetAttribute(FX.Attribute, newLevel)
	rollMutation(owner, record, model, foodId, newLevel - oldLevel)
	StateService.markDirty(owner, "creatures")
	local newStage = #Stage.crossed(oldLevel, newLevel) > 0
	local stageName = Stage.def(newLevel).name
	if newStage then
		PlotService.showNewStage(owner, record, oldLevel)
		local def = Config.Creatures[record.id]
		Net.fire(owner, "Toast", {
			text = string.format(
				Config.StageFx.ToastText,
				if def then def.displayName else record.id,
				stageName
			),
		})
	end
	Net.fire(owner, "Fx", {
		kind = FX.FxKind,
		stage = if newStage then stageName else nil,
		uid = record.uid,
		level = newLevel,
		max = newLevel >= #LEVELS,
	})
	GrowthService.LeveledUp:Fire(owner, record, oldLevel, newLevel)
end

return GrowthService
