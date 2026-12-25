--!strict
-- Which growth stage a level is in (Config.Stages). Pure.

local Stages = require(script.Parent.Parent.Config.Stages)

local Stage = {}

-- 1, 2 or 3.
function Stage.of(level: number): number
	local stage = 1
	for index, def in Stages do
		if level >= def.fromLevel then
			stage = index
		end
	end
	return stage
end

function Stage.def(level: number): Stages.StageDef
	return Stages[Stage.of(level)]
end

-- The stages reached going from one level to another, in order. One feed can
-- pass several.
function Stage.crossed(oldLevel: number, newLevel: number): { number }
	local reached: { number } = {}
	for index = Stage.of(oldLevel) + 1, Stage.of(newLevel) do
		table.insert(reached, index)
	end
	return reached
end

return Stage
