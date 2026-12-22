--!strict
-- Mutation rules for level-ups (step 2.11a). Pure. The roll itself is
-- BubbleRoll.mutation, the same one a pop uses.

local Types = require(script.Parent.Parent.Types)

type MutationDef = Types.MutationDef
type Table = { [string]: MutationDef }

local Mutation = {}

-- `mutations` with the food's own mutation made likelier by its chance.
function Mutation.withFood(mutations: Table, food: Types.FoodDef?): Table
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

return Mutation
