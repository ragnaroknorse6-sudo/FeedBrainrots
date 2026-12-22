--!strict
-- Meals: the timed passive a creature gets from food (docs/FEEDING_DESIGN.md).
-- Pure. One meal per creature; the numbers are in Config.Foods and
-- Config.Feed.Meal.

local Config = require(script.Parent.Parent.Config)
local Types = require(script.Parent.Parent.Types)

type CreatureRecord = Types.CreatureRecord

export type Kind = "income" | "steal" | "xp" | "luck"

local MEAL = Config.Feed.Meal

local Meal = {}

local function defOf(foodId: string): Types.MealDef?
	local food = Config.Foods[foodId :: Types.FoodId]
	return if food then food.meal else nil
end

-- How much the creature's running meal adds, as a fraction: 0.25 = +25% (or
-- 25% slower, for "steal"). 0 without a meal. Stronger for a favourite food.
function Meal.bonus(record: CreatureRecord, kind: Kind): number
	local meal = record.meal
	local def = if meal then defOf(meal.foodId) else nil
	if meal == nil or def == nil then
		return 0
	end
	local creature = Config.Creatures[record.id]
	local favourite = creature ~= nil and creature.favouriteFood == meal.foodId
	return ((def :: any)[kind] or 0) * if favourite then MEAL.FavouriteMult else 1
end

function Meal.incomeMult(record: CreatureRecord): number
	return 1 + Meal.bonus(record, "income")
end

-- The meal after eating `foodId`: the same food adds its time up to the cap,
-- another replaces it, and a food with no passive changes nothing.
function Meal.eat(current: Types.Meal?, foodId: string): Types.Meal?
	local def = defOf(foodId)
	if def == nil then
		return current
	end
	local left = if current and current.foodId == foodId then current.secondsLeft else 0
	return {
		foodId = foodId,
		secondsLeft = math.min(left + def.seconds, def.seconds * MEAL.MaxStacks),
	}
end

-- Whether eating `foodId` would do anything. A growing creature always gains
-- XP; a fully grown one needs more income or protection time from it.
function Meal.helps(record: CreatureRecord, foodId: string): boolean
	if record.level < #Config.Growth then
		return true
	end
	local def = defOf(foodId)
	if def == nil or ((def.income or 0) <= 0 and (def.steal or 0) <= 0) then
		return false
	end
	local meal = record.meal
	return meal == nil or meal.foodId ~= foodId or meal.secondsLeft < def.seconds * MEAL.MaxStacks
end

-- Takes `seconds` off the running meal and removes it at 0. True if it ended.
function Meal.tick(record: CreatureRecord, seconds: number): boolean
	local meal = record.meal
	if meal == nil then
		return false
	end
	meal.secondsLeft -= seconds
	if meal.secondsLeft > 0 then
		return false
	end
	record.meal = nil
	return true
end

-- "Hustle 4:59".
function Meal.describe(meal: Types.Meal): string
	local def = defOf(meal.foodId)
	local left = math.max(math.ceil(meal.secondsLeft), 0)
	return string.format(MEAL.Text, if def then def.name else "", left // 60, left % 60)
end

return Meal
