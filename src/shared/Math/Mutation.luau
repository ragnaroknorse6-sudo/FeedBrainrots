--!strict
-- Mutation rules for level-ups (step 2.11a). Pure. The roll itself is
-- BubbleRoll.mutation, the same one a pop uses.

local Types = require(script.Parent.Parent.Types)

type MutationDef = Types.MutationDef
type Table = { [string]: MutationDef }

local Mutation = {}

-- `mutations` with the food's own mutation made likelier by its chance, and
-- all of them by its mutationMult or the creature's meal (`mealMult`),
-- whichever is higher: a Lucky Taco gives both, and they don't multiply.
function Mutation.withFood(mutations: Table, food: Types.FoodDef?, mealMult: number?): Table
	local mult = math.max(if food then food.mutationMult or 1 else 1, mealMult or 1)
	if mult ~= 1 then
		local lucky = {}
		for key, row in mutations do
			lucky[key] = { chance = row.chance * mult, incomeMult = row.incomeMult }
		end
		mutations = lucky
	end
	local id = if food then food.mutation else nil
	local def = if id then mutations[id] else nil
	if food == nil or id == nil or def == nil or food.mutationChance <= 0 then
		return mutations
	end
	local boosted = table.clone(mutations)
	boosted[id] = { chance = def.chance + food.mutationChance, incomeMult = def.incomeMult }
	return boosted
end

-- Whether `rolled` should replace `current`: only if it earns more.
function Mutation.isBetter(current: string?, rolled: string, mutations: Table): boolean
	local new = mutations[rolled]
	local old = if current then mutations[current] else nil
	return new ~= nil and (old == nil or new.incomeMult > old.incomeMult)
end

local function fromFood(record: Types.CreatureRecord, id: string, foods: { [string]: any }): boolean
	for foodId in record.eaten or {} do
		local food = foods[foodId]
		if food and food.mutation == id then
			return true
		end
	end
	return false
end

-- Every mutation a creature has: true = won by luck (earns in full), false =
-- only from food (capped). A shown mutation no food explains was won by luck.
function Mutation.owned(
	record: Types.CreatureRecord,
	foods: { [string]: any }
): { [string]: boolean }
	local owned: { [string]: boolean } = {}
	for foodId in record.eaten or {} do
		local food = foods[foodId]
		if food and food.mutation then
			owned[food.mutation] = false
		end
	end
	for id in record.rolled or {} do
		owned[id] = true
	end
	if record.mutation and not fromFood(record, record.mutation, foods) then
		owned[record.mutation] = true
	end
	return owned
end

-- Whether the shown mutation is the glowing (empowered) version.
function Mutation.glows(record: Types.CreatureRecord, foods: { [string]: any }): boolean
	for foodId, glow in record.eaten or {} do
		local food = foods[foodId]
		if glow and food and food.mutation == record.mutation then
			return true
		end
	end
	return false
end

-- The income multiplier: the best one owned counts, whichever is shown.
function Mutation.mult(
	record: Types.CreatureRecord,
	mutations: { [string]: any },
	foods: { [string]: any },
	cap: number
): number
	local best = 1
	for id, lucky in Mutation.owned(record, foods) do
		local row = mutations[id]
		if row then
			best = math.max(best, if lucky then row.incomeMult else math.min(row.incomeMult, cap))
		end
	end
	return best
end

return Mutation
