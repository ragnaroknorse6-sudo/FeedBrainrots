--!strict
-- Food combos (build spec 5.2 and 7.2). Pure. A creature unlocks a combo once
-- it has eaten every food in the recipe; order and timing don't matter. It is
-- empowered if every one of them was first eaten in its own weather.

export type Recipe = { id: string, foods: { string } } -- id: a Config.Powers key
export type Unlock = { id: string, empowered: boolean }

local Combo = {}

-- The combos `eaten` completes that `have` doesn't hold yet. In `eaten`,
-- true = first eaten in its weather; in `have`, false is a plain combo.
function Combo.unlocked(
	eaten: { [string]: boolean },
	recipes: { Recipe },
	have: { [string]: boolean }
): { Unlock }
	local found: { Unlock } = {}
	for _, recipe in recipes do
		if have[recipe.id] ~= nil or #recipe.foods == 0 then
			continue
		end
		local complete, empowered = true, true
		for _, food in recipe.foods do
			local glow = eaten[food]
			complete = complete and glow ~= nil
			empowered = empowered and glow == true
		end
		if complete then
			table.insert(found, { id = recipe.id, empowered = empowered })
		end
	end
	return found
end

return Combo
