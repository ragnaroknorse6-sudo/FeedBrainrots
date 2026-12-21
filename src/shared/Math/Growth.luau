--!strict
-- Growth maths (step 2.7a). Pure: the level table (Config.Growth) is passed in.
-- A creature saves its total XP; this turns that into a level and a progress bar.

local Types = require(script.Parent.Parent.Types)

export type Progress = {
	level: number,
	into: number, -- XP earned inside this level
	needed: number, -- XP this level takes; 0 at the last level
}

local Growth = {}

-- The level a total of `xp` reaches, 1 up to the last level.
function Growth.levelFor(xp: number, levels: { [number]: Types.GrowthLevel }): number
	local last = #levels
	local level = 1
	local spent = 0
	while level < last do
		local cost = levels[level].xpNeeded
		if xp < spent + cost then
			break
		end
		spent += cost
		level += 1
	end
	return level
end

-- Level plus how far through it: what the XP bar shows.
function Growth.progress(xp: number, levels: { [number]: Types.GrowthLevel }): Progress
	local level = Growth.levelFor(xp, levels)
	local spent = 0
	for index = 1, level - 1 do
		spent += levels[index].xpNeeded
	end
	local needed = levels[level].xpNeeded
	local into = math.max(xp - spent, 0)
	if needed > 0 then
		into = math.min(into, needed)
	end
	return { level = level, into = into, needed = needed }
end

return Growth
