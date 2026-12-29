--!strict
-- Ranked duels: tiers, Elo, who may enter, who may be matched and which
-- creatures a rank allows (Config.Arena.Ranked, Tiers, Queue).

local Config = require(script.Parent.Parent.Config)
local Types = require(script.Parent.Parent.Types)

local ARENA = Config.Arena
local RANKED = ARENA.Ranked
local QUEUE = ARENA.Queue
local ELO_SPREAD = 400 -- a player this much higher wins ten times as often

local Rank = {}

-- The Config.Arena.Tiers row of a rating.
function Rank.tier(rating: number): number
	local found = 1
	for i, tier in ARENA.Tiers do
		if rating >= tier.from then
			found = i
		end
	end
	return found
end

-- The new rating after a result: score 1 win, 0.5 draw, 0 loss.
function Rank.elo(own: number, other: number, score: number, matches: number): number
	local expected = 1 / (1 + 10 ^ ((other - own) / ELO_SPREAD))
	local k = if matches < RANKED.NewMatches then RANKED.KNew else RANKED.K
	return math.max(math.round(own + k * (score - expected)), 0)
end

-- Why these creatures cannot enter ranked, or nil.
function Rank.locked(creatures: { Types.CreatureRecord }): string?
	local atMax = 0
	for _, record in creatures do
		if record.level >= #Config.Growth then
			atMax += 1
		end
	end
	if #creatures < RANKED.NeedOwned or atMax < RANKED.NeedMaxLevel then
		return `Needs {RANKED.NeedOwned} creatures, {RANKED.NeedMaxLevel} of them level {#Config.Growth}`
	end
	return nil
end

-- Whether two waiting ranked players may meet, each `waited` seconds in.
function Rank.canMeet(a: number, waitedA: number, b: number, waitedB: number): boolean
	local steps = math.min(waitedA, waitedB) // QUEUE.RangeEvery
	local range = math.min(QUEUE.Range * (1 + steps), QUEUE.RangeMax)
	return math.abs(a - b) <= range
end

return Rank
