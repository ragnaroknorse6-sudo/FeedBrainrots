--!strict
-- Wanted stars (Config.Wanted). Pure.

local Config = require(script.Parent.Parent.Config)

local WANTED = Config.Wanted

local Wanted = {}

-- After one more creature delivered.
function Wanted.add(stars: number): number
	return math.min(stars + 1, WANTED.MaxStars)
end

-- Stars left `quiet` seconds after the last one was added or lost.
function Wanted.decayed(stars: number, quiet: number): number
	return math.max(0, stars - math.max(0, quiet) // WANTED.DecaySeconds)
end

local function pay(stars: number, income: number, seconds: number): number
	return math.floor(stars * math.max(WANTED.MinCash, income * seconds))
end

function Wanted.loot(stars: number, income: number): number
	return pay(stars, income, WANTED.LootSeconds)
end

function Wanted.bounty(stars: number, income: number): number
	return pay(stars, income, WANTED.BountySeconds)
end

return Wanted
