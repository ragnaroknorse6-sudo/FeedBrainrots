--!strict
-- Mutations: the chance of each on a pop (design doc 2.11; at most one). Step
-- 2.11a adds rolls on level-up and 2.11b the visuals.

local Types = require(script.Parent.Parent.Types)

local Mutations: { [string]: Types.MutationDef } = {
	Golden = { chance = 0.01, incomeMult = 2 },
	Frozen = { chance = 0.005, incomeMult = 3 },
	Blazing = { chance = 0.003, incomeMult = 4 },
	Rainbow = { chance = 0.002, incomeMult = 8 }, -- 1 in 500
}

return Mutations
