--!strict
-- The three growth stages (docs/STAGES_DESIGN.md), in order. A creature's
-- stage comes from its level (Math/Stage), so it is never saved.
--   fromLevel        first level of the stage
--   modelScale       size the stage's own model was built at, in Config.Growth
--                    scales; the level's size is divided by it. Only used
--                    once that model exists (CreatureVisuals.findModel)
--   powerMult        duel power; 1 until the user picks numbers
--   mutationStrength row of Config.MutationFx.Strengths; an egg uses row 1

export type StageDef = {
	id: string, -- suffix of the stage's model name
	name: string,
	fromLevel: number,
	modelScale: number,
	powerMult: number,
	mutationStrength: number,
}

local Stages: { StageDef } = {
	{
		id = "Stage1",
		name = "Baby",
		fromLevel = 1,
		modelScale = 1,
		powerMult = 1,
		mutationStrength = 2,
	},
	{
		id = "Stage2",
		name = "Grown",
		fromLevel = 5,
		modelScale = 1.5,
		powerMult = 1,
		mutationStrength = 3,
	},
	{
		id = "Stage3",
		name = "Apex",
		fromLevel = 9,
		modelScale = 2,
		powerMult = 1,
		mutationStrength = 4,
	},
}

return Stages
