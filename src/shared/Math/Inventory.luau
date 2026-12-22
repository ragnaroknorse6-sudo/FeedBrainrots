--!strict
-- What a player owns and has equipped. Pure; used by the server and the
-- Inventory panel.

local Inventory = {}

type Owns = (id: string) -> boolean

-- The jetpack in use, as an index into `items` (rows with an id, worst to best), or 0.
-- `choice`: a jetpack id, "" = none, nil = never chosen, so the best owned.
function Inventory.jetpackTier(items: { any }, owns: Owns, choice: string?): number
	if choice == "" then
		return 0
	end
	local best = 0
	for index, item in items do
		if owns(item.id) then
			if item.id == choice then
				return index
			end
			best = index
		end
	end
	return best
end

-- The highest owned tier of a track of items `prefix`2..`prefix``count`; 1
-- (free) if none.
function Inventory.trackTier(prefix: string, count: number, owns: Owns): number
	for tier = count, 2, -1 do
		if owns(`{prefix}{tier}`) then
			return tier
		end
	end
	return 1
end

return Inventory
