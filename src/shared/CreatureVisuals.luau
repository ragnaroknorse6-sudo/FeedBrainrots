--!strict
-- Look of creature models, shared by server and client.
--
-- applyColours(model, creatureId) paints a freshly cloned creature model
-- from Config.Creatures[creatureId].colours. Call it every time a creature
-- model is cloned: base spawn (PlotService), bubble creatures, and any
-- later clone such as a steal or transform.
--
-- Each part is matched by name prefix, case-sensitive, trying the longest
-- prefix first, so "Body_Crust" beats "Body" and "Eye_Pupil" would beat
-- "Eye". A match sets Color and Material and, on a MeshPart, clears
-- TextureID so the colour shows. Parts that match nothing are untouched.

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Config = require(script.Parent.Config)
local Stage = require(script.Parent.Math.Stage)
local Types = require(script.Parent.Types)

type CreatureColour = Types.CreatureColour

local DEFAULT_MATERIAL = Config.Gameplay.DefaultCreatureMaterial

local CreatureVisuals = {}

-- creatureId -> its prefixes, longest first. Built once per creature.
local sortedPrefixes: { [string]: { string } } = {}

local function prefixesFor(creatureId: string, colours: { [string]: CreatureColour }): { string }
	local cached = sortedPrefixes[creatureId]
	if cached then
		return cached
	end
	local list: { string } = {}
	for prefix in colours do
		table.insert(list, prefix)
	end
	table.sort(list, function(a, b)
		if #a ~= #b then
			return #a > #b
		end
		return a < b -- stable order for equal lengths
	end)
	sortedPrefixes[creatureId] = list
	return list
end

function CreatureVisuals.applyColours(model: Model, creatureId: string)
	local def = Config.Creatures[creatureId]
	local colours = def and def.colours
	if colours == nil then
		return
	end
	local prefixes = prefixesFor(creatureId, colours)

	for _, descendant in model:GetDescendants() do
		if not descendant:IsA("BasePart") then
			continue
		end
		local name = descendant.Name
		for _, prefix in prefixes do
			if string.sub(name, 1, #prefix) == prefix then
				local colour = colours[prefix]
				descendant.Color = colour.color
				descendant.Material = colour.material or DEFAULT_MATERIAL
				if descendant:IsA("MeshPart") then
					descendant.TextureID = ""
				end
				break
			end
		end
	end
end

-- The source model of a creature at a level, in `folder`: its growth stage's
-- own model (Config.StageFx.ModelFormat) or, until that is made, the
-- creature's one model. The second result is true for a stage's own.
function CreatureVisuals.findModel(
	folder: Instance?,
	creatureId: string,
	level: number
): (Model?, boolean)
	local def = Config.Creatures[creatureId]
	if folder == nil or def == nil then
		return nil, false
	end
	local staged = folder:FindFirstChild(
		string.format(Config.StageFx.ModelFormat, def.modelName, Stage.def(level).id)
	)
	if staged and staged:IsA("Model") then
		return staged, true
	end
	local source = folder:FindFirstChild(def.modelName)
	return if source and source:IsA("Model") then source else nil, false
end

-- A painted copy of that model for a picture, in the clients' shared folder.
-- nil if the creature has no model. With `stagedOnly`, nil also if its stage has
-- no model of its own.
function CreatureVisuals.clonePicture(
	creatureId: string,
	level: number,
	stagedOnly: boolean?
): Model?
	local folder = ReplicatedStorage:FindFirstChild(Config.Bubbles.CreatureModelsFolder)
	local source, staged = CreatureVisuals.findModel(folder, creatureId, level)
	if source == nil or (stagedOnly and not staged) then
		return nil
	end
	local model = source:Clone()
	if not staged then -- a stage's own model is made in its own colours
		CreatureVisuals.applyColours(model, creatureId)
	end
	return model
end

-- The ScaleTo size of a creature model at a level, or nil for an unknown level.
function CreatureVisuals.scaleFor(model: Model, level: number): number?
	local growth = Config.Growth[level]
	local builtAt = model:GetAttribute(Config.StageFx.ScaleAttribute)
	return if growth
		then growth.scale / (if typeof(builtAt) == "number" then builtAt else 1)
		else nil
end

-- Server: records a creature model's mutation (nil = none). Clients draw the
-- look from the tag and attribute (MutationController).
function CreatureVisuals.setMutation(model: Model, mutation: string?, glow: boolean?)
	model:SetAttribute(Config.MutationFx.GlowAttribute, glow or nil)
	model:SetAttribute(Config.MutationFx.Attribute, mutation)
	if mutation then
		CollectionService:AddTag(model, Config.MutationFx.Tag)
	else
		CollectionService:RemoveTag(model, Config.MutationFx.Tag)
	end
end

-- Server: shows clients a creature's running meal (nil = none).
function CreatureVisuals.setMeal(model: Model, meal: Types.Meal?)
	local names = Config.Feed.Meal
	model:SetAttribute(
		names.EndsAtAttribute,
		if meal then Workspace:GetServerTimeNow() + meal.secondsLeft else nil
	)
	model:SetAttribute(names.FoodAttribute, if meal then meal.foodId else nil)
end

return CreatureVisuals
