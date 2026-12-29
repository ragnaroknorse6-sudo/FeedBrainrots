--!strict
-- The warning before a first serving while the food's weather is off (build
-- spec 7.3), for the card's Feed button and for throws.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local FeedMath = require(ReplicatedStorage.Shared.Math.Feed)
local Types = require(ReplicatedStorage.Shared.Types)
local Popup = require(script.Parent.Components.Popup)

local WARNING = Config.PowerScreen.Warning

local ServingWarning = {}

local function weatherName(event: unknown): string
	local def = if typeof(event) == "string" then Config.Events.Events[event] else nil
	return if def then def.displayName else WARNING.CalmText
end

-- Whether feeding `foodId` to this creature now should ask first: it would
-- learn the food, the creature can eat it, and its weather is not on.
function ServingWarning.needed(record: Types.CreatureRecord, foodId: string): boolean
	local food = Config.Foods[foodId :: Types.FoodId]
	local creature = Config.Creatures[record.id]
	return food.weather ~= nil
		and creature ~= nil
		and food.weather ~= ReplicatedStorage:GetAttribute(Config.Events.IdAttribute)
		and FeedMath.isFirst(food.power, foodId, record.eaten)
		and FeedMath.allowed(food.tier, creature.rarity, Config.Feed.LegendaryRarities)
end

-- Returns a function that dismisses it (as "Wait").
function ServingWarning.show(
	foodId: string,
	confirm: string,
	onConfirm: () -> (),
	onCancel: (() -> ())?
): () -> ()
	local food = Config.Foods[foodId :: Types.FoodId]
	local now = ReplicatedStorage:GetAttribute(Config.Events.IdAttribute)
	return Popup.show({
		Title = string.format(WARNING.Title, food.displayName),
		Body = string.format(WARNING.Body, weatherName(now), weatherName(food.weather)),
		Confirm = confirm,
		Cancel = WARNING.Cancel,
		OnConfirm = onConfirm,
		OnCancel = onCancel,
	})
end

return ServingWarning
