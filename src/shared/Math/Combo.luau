--!strict
-- Food combo matching (step 2.12a). Pure: recipes, clock and limits are passed in.

export type Bite = { food: string, at: number }
export type Recipe = { foods: { string }, creatureId: string }

local Combo = {}

-- Adds a bite, keeping only the newest `keep`.
function Combo.push(history: { Bite }, food: string, now: number, keep: number)
	table.insert(history, { food = food, at = now })
	while #history > keep do
		table.remove(history, 1)
	end
end

-- The recipe the latest bites complete, or nil. Its foods must be the last
-- ones eaten, in order, all within `window` seconds.
function Combo.match(history: { Bite }, recipes: { Recipe }, now: number, window: number): Recipe?
	for _, recipe in recipes do
		local start = #history - #recipe.foods
		if #recipe.foods == 0 or start < 0 or now - history[start + 1].at > window then
			continue
		end
		local same = true
		for index, food in recipe.foods do
			if history[start + index].food ~= food then
				same = false
				break
			end
		end
		if same then
			return recipe
		end
	end
	return nil
end

return Combo
