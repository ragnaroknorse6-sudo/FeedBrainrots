--!strict
-- The mutations: the chance of each per roll (a pop, and each level gained;
-- at most one) and its income. The chances add up to 2%. Rules in
-- docs/STAGES_DESIGN.md section 3; looks in Config.MutationFx.
-- Renaming or removing one needs a save migration (PlayerSchema).

local Types = require(script.Parent.Parent.Types)

local Mutations: { [string]: Types.MutationDef } = {
	Overgrown = { chance = 0.0045, incomeMult = 1.5 },
	Gilded = { chance = 0.004, incomeMult = 2 },
	Toxic = { chance = 0.003, incomeMult = 2.5 },
	Frozen = { chance = 0.0025, incomeMult = 3 },
	Ancient = { chance = 0.002, incomeMult = 3.5 },
	Mecha = { chance = 0.0015, incomeMult = 4 },
	Voidtouched = { chance = 0.001, incomeMult = 5 },
	Cosmic = { chance = 0.0007, incomeMult = 6 },
	Prismatic = { chance = 0.0005, incomeMult = 8 }, -- 1 in 2,000
	Celestial = { chance = 0.0003, incomeMult = 10 },
	-- From legendary foods only: never rolled.
	Genesis = { chance = 0, incomeMult = 3 },
	Supernova = { chance = 0, incomeMult = 3 },
	Eclipse = { chance = 0, incomeMult = 3 },
	Nebula = { chance = 0, incomeMult = 3 },
	Singularity = { chance = 0, incomeMult = 3 },
}

return Mutations
