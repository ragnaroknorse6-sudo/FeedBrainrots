--!strict
-- Speed tier maths (step S2). Pure: the ladder and boost tables are passed in.

export type Ladder = {
	Count: number,
	BaseSpeed: number,
	PerTier: number,
	Cap: number,
	PointsBase: number,
	PointsGrowth: number,
	CashBase: number,
	CashGrowth: number,
	RebirthKeep: number,
}

export type Boost = { bonus: number, seconds: number }

local SpeedTiers = {}

-- Walk speed at `tier` with no boost, capped.
function SpeedTiers.baseSpeed(tier: number, ladder: Ladder): number
	return math.min(
		ladder.Cap,
		ladder.BaseSpeed + math.clamp(tier, 0, ladder.Count) * ladder.PerTier
	)
end

-- Speed Points and Cash for tier `tier` (1 .. Count); nil past the top.
function SpeedTiers.cost(tier: number, ladder: Ladder): (number?, number?)
	if tier < 1 or tier > ladder.Count then
		return nil, nil
	end
	local points = math.floor(ladder.PointsBase * ladder.PointsGrowth ^ (tier - 1) + 0.5)
	local cash = math.floor(ladder.CashBase * ladder.CashGrowth ^ (tier - 1) + 0.5)
	return points, cash
end

-- The walk speed for `tier` plus the active boosts, never above the cap.
-- `boosts` maps a key to its expiry (unix seconds); `now` is unix seconds.
function SpeedTiers.walkSpeed(
	tier: number,
	boosts: { [string]: number },
	now: number,
	defs: { [string]: Boost },
	ladder: Ladder
): number
	local bonus = 0
	for key, expiry in boosts do
		local def = defs[key]
		if def and expiry > now then
			bonus += def.bonus
		end
	end
	local speed = SpeedTiers.baseSpeed(tier, ladder) * (1 + bonus)
	return math.min(ladder.Cap, speed)
end

-- The tier kept after a rebirth.
function SpeedTiers.afterRebirth(tier: number, ladder: Ladder): number
	return math.floor(tier * ladder.RebirthKeep)
end

-- Most ground (studs) a player at `walkSpeed` may cover in `dt` seconds.
function SpeedTiers.allowedDistance(
	walkSpeed: number,
	dt: number,
	slack: number,
	minSpeed: number
): number
	return math.max(walkSpeed * slack, minSpeed) * dt
end

-- Studs covered beyond `limit` (studs per second), after moving `moved` in
-- `dt` seconds. Time spent under the limit works it off; never below 0.
function SpeedTiers.excess(excess: number, moved: number, limit: number, dt: number): number
	return math.max(0, excess + moved - limit * dt)
end

-- The tier a catalog id sells ("SpeedTier3" = 3), or nil for any other item.
function SpeedTiers.itemTier(id: string, prefix: string): number?
	return if id:sub(1, #prefix) == prefix then tonumber(id:sub(#prefix + 1)) else nil
end

-- Whether `id` sells a tier the player is already at or past.
function SpeedTiers.reached(id: string, prefix: string, tier: number): boolean
	local sold = SpeedTiers.itemTier(id, prefix)
	return sold ~= nil and tier >= sold
end

return SpeedTiers
