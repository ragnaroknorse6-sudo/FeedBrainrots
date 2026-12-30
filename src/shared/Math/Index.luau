--!strict
-- Creature Index rules (step 4.4). Pure: the caller passes the creatures and
-- what the player has found.

local Availability = require(script.Parent.Availability)
local Types = require(script.Parent.Parent.Types)

type Creatures = { [string]: Types.CreatureDef }
type Discovered = { [string]: { [string]: boolean } }

local Index = {}

-- The creature ids of a rarity, weakest income first, without the admin ones.
function Index.idsOf(creatures: Creatures, rarity: string): { string }
	local ids: { string } = {}
	for id, def in creatures do
		if def.rarity == rarity and not def.adminOnly then
			table.insert(ids, id)
		end
	end
	table.sort(ids, function(a, b)
		local incomeA, incomeB = creatures[a].baseIncome, creatures[b].baseIncome
		if incomeA ~= incomeB then
			return incomeA < incomeB
		end
		return a < b
	end)
	return ids
end

-- Records a find. True if it is new. Changes `discovered`.
function Index.discover(discovered: Discovered, id: string, key: string): boolean
	local found = discovered[id]
	if found == nil then
		found = {}
		discovered[id] = found
	end
	if found[key] then
		return false
	end
	found[key] = true
	return true
end

-- How many of a rarity are found (with any mutation or none), and how many
-- there are.
function Index.progress(
	creatures: Creatures,
	discovered: Discovered,
	rarity: string
): (number, number)
	local found, total = 0, 0
	for id, def in creatures do
		-- A limited-time creature is a bonus: it must not block the row.
		if def.rarity == rarity and not Availability.isLimited(def) then
			total += 1
			if discovered[id] then
				found += 1
			end
		end
	end
	return found, total
end

function Index.canClaim(
	creatures: Creatures,
	discovered: Discovered,
	rewards: { [string]: boolean },
	rarity: string
): boolean
	local found, total = Index.progress(creatures, discovered, rarity)
	return total > 0 and found == total and not rewards[rarity]
end

return Index
