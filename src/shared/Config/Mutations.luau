--!strict
-- Mutations: the chance of each on a pop (design doc 2.11; at most one). Step
-- 2.11a adds the income multiplier and visuals.

local Types = require(script.Parent.Parent.Types)

local Mutations: { [string]: Types.MutationDef } = {
	Golden = { chance = 0.01 },
	Frozen = { chance = 0.005 },
	Blazing = { chance = 0.003 },
	Rainbow = { chance = 0.002 }, -- 1 in 500
}

return Mutations
