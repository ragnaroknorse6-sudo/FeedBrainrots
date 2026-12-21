--!strict
-- The 10 size levels (design doc 2.7, step 2.7a), indexed by level.
--   xpNeeded   XP to go from this level to the next (the last level has none: 0)
--   scale      size of the model at this level, 1 = the level-1 model
--   incomeMult income multiplier at this level
-- A creature's saved xp is a running total, so Math/Growth turns it into a
-- level by adding these up. The levels the design doc names (1, 3, 5, 7, 10)
-- are exact; the ones between are evenly stepped (scale) or geometric
-- (income). Tune the two lists below.

local Types = require(script.Parent.Parent.Types)

local BASE_XP = 10 -- XP from level 1 to level 2
local XP_RATIO = 1.6 -- each further level needs this many times more

local SCALES = { 1.0, 1.15, 1.3, 1.5, 1.7, 1.95, 2.2, 2.47, 2.73, 3.0 }
local INCOME_MULTS = { 1, 1.4, 2, 2.8, 4, 5.7, 8, 10.9, 14.7, 20 }

local Growth: { [number]: Types.GrowthLevel } = {}

for level = 1, #SCALES do
	Growth[level] = {
		xpNeeded = if level < #SCALES
			then math.floor(BASE_XP * XP_RATIO ^ (level - 1) + 0.5)
			else 0,
		scale = SCALES[level],
		incomeMult = INCOME_MULTS[level],
	}
end

return Growth
