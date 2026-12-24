--!strict
-- The luck rules (Config.Luck). Pure.

export type Tier = { pops: number, mult: number }

local Luck = {}

-- Luck from `streak` pops in a row. `tiers` go up.
function Luck.streakMult(streak: number, tiers: { Tier }): number
	local mult = 1
	for _, tier in tiers do
		if streak >= tier.pops then
			mult = tier.mult
		end
	end
	return mult
end

-- Pops left until the lucky one, counting it: 1 = the next pop is lucky.
function Luck.untilLucky(pops: number, every: number): number
	return every - pops % every
end

-- Pops that fill the server's meter.
function Luck.meterGoal(players: number, perPlayer: number, min: number, max: number): number
	return math.clamp(players * perPlayer, min, max)
end

-- The keys with the most pops, best first: at most `count`, each with `min` or more.
function Luck.top<K>(pops: { [K]: number }, count: number, min: number): { K }
	local keys: { K } = {}
	for key, amount in pops do
		if amount >= min then
			table.insert(keys, key)
		end
	end
	table.sort(keys, function(a: K, b: K): boolean
		return pops[a] > pops[b]
	end)
	return table.move(keys, 1, math.min(count, #keys), 1, {})
end

-- "1 in N" for one creature at the base odds: its rarity's share of `total`,
-- shared by the `creatures` of that rarity, times a mutation's chance.
function Luck.oneIn(
	weight: number,
	total: number,
	creatures: number,
	mutationChance: number?
): number?
	local chance = weight / total / math.max(creatures, 1) * (mutationChance or 1)
	return if chance > 0 then math.max(1, math.round(1 / chance)) else nil
end

return Luck
