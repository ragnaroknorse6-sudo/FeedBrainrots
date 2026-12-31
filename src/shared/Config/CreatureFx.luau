--!strict
-- The painted creatures' own visual effects: which one plays when. Templates and
-- timelines are in ServerStorage.CreatureFx.<creature>; CreatureFxService copies a
-- creature's folder to the clients when it first appears, and CreatureFx (client)
-- plays them. A creature or moment that isn't here keeps the plain effects.

export type CreatureFxDef = {
	powers: { [string]: string }, -- Config.Powers key -> effect
	clips: { [string]: string }, -- any other attack, by its clip
	ultimate: string,
	strikeSeconds: number, -- from the last bar to the ultimate's hit
	happy: string, -- after a meal
	aura: string, -- the Apex stage, always on
	stages: { [number]: string }, -- by StageModelScale: grew into this stage
}

local Creatures: { [string]: CreatureFxDef } = {
	Cometclaw = {
		powers = {
			Basic = "cometclaw_bonk",
			IcicleToss = "cometclaw_icicle_toss",
			DeepFreeze = "cometclaw_deep_freeze",
		},
		clips = {
			Free = "cometclaw_bonk",
			Melee = "cometclaw_big_clap",
			Ranged = "cometclaw_icicle_toss",
			AoE = "cometclaw_deep_freeze",
		},
		ultimate = "cometclaw_ultimate",
		strikeSeconds = 2.4,
		happy = "cometclaw_happy",
		aura = "cometclaw_apex_aura",
		stages = { [1.5] = "cometclaw_evolve_grown", [2] = "cometclaw_evolve_apex" },
	},
	OrreryForgemaster = {
		powers = {
			Basic = "orrery_bonk",
			IronBash = "orrery_iron_bash",
			SteelPlate = "orrery_steel_plate",
		},
		clips = {
			Free = "orrery_bonk",
			Melee = "orrery_iron_bash",
			Ranged = "orrery_forge_throw",
			AoE = "orrery_ground_slam",
		},
		ultimate = "orrery_ultimate",
		strikeSeconds = 2.5,
		happy = "orrery_happy",
		aura = "orrery_apex_aura",
		stages = { [1.5] = "orrery_evolve_grown", [2] = "orrery_evolve_apex" },
	},
	LunarDrakino = {
		powers = {
			Basic = "drakino_bonk",
			StarDrop = "drakino_star_drop",
			GravityUp = "drakino_gravity_up",
		},
		clips = {
			Free = "drakino_bonk",
			Melee = "drakino_bonk",
			Ranged = "drakino_star_drop",
			AoE = "drakino_star_drop",
		},
		ultimate = "drakino_ultimate",
		strikeSeconds = 2.4,
		happy = "drakino_happy_burst",
		aura = "drakino_wing_stars",
		stages = { [1.5] = "drakino_evolve_grown", [2] = "drakino_evolve_apex" },
	},
}

return {
	Folder = "CreatureFx", -- in ServerStorage, and the clients' copy in ReplicatedStorage
	Timeline = "Timeline", -- the ModuleScript in each effect
	BuiltAttribute = "StageModelScale",
	ApexScale = 2, -- StageModelScale of the stage with the aura
	Range = 220, -- studs from the camera; farther effects aren't played
	AuraRange = 90,
	MaxAuras = 4, -- the nearest few
	AuraCheckSeconds = 0.5,
	StageIn = 0.6, -- seconds from the new stage's model to the big flash
	ClearSeconds = 1, -- after the last event, for particles to die

	-- Longer effects reach past the kit's own distance: what is nearer the caster
	-- than Near (share of the way) stays by it, what is past Far moves with the foe.
	Near = 0.15,
	Far = 0.75,

	Gravity = 196.2, -- for thrown debris, at size 1
	Bounce = { Slide = 0.55, Up = 0.3, Spin = 0.5, LieBelow = 6, LieSeconds = 0.22 },
	MaxStep = 0.05,

	-- A creature that jumps to its foe for an effect.
	Leap = {
		Travel = 0.6, -- share of the windup spent on the way
		Hold = 0.6, -- seconds it stays after the hit
		CarrySeconds = 0.25, -- gliding back when the next move starts early
	},
	HitWindow = 0.4, -- a hit this close to an effect's own needs no plain burst

	Creatures = Creatures,
}
