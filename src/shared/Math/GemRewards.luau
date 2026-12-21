--!strict
-- How many free Gems a source pays (step E1). Pure: the curve is passed in.

export type Curve = {
	HookHours: number,
	HookMult: number,
	FadeHours: number,
	MidMult: number,
	FloorHours: number,
	FloorMult: number,
	SurpriseChance: number,
	SurpriseMin: number,
	SurpriseMax: number,
}

local GemRewards = {}

local function lerp(a: number, b: number, t: number): number
	return a + (b - a) * t
end

-- The time multiplier after `hours` of play (see Config.Gems).
function GemRewards.multiplier(hours: number, curve: Curve): number
	if hours <= curve.HookHours then
		return curve.HookMult
	elseif hours <= curve.FadeHours then
		local t = (hours - curve.HookHours) / (curve.FadeHours - curve.HookHours)
		return lerp(curve.HookMult, curve.MidMult, t)
	elseif hours <= curve.FloorHours then
		local t = (hours - curve.FadeHours) / (curve.FloorHours - curve.FadeHours)
		return lerp(curve.MidMult, curve.FloorMult, t)
	end
	return curve.FloorMult
end

-- The cap on a capped source after `hours` of play: `hookCap` during the hook
-- phase, shrinking with the same curve as the pay (at least 1).
function GemRewards.capFor(hookCap: number, hours: number, curve: Curve): number
	return math.max(
		1,
		math.floor(hookCap * GemRewards.multiplier(hours, curve) / curve.HookMult + 0.5)
	)
end

-- Gems paid for `base` after `hours` of play. `roll` and `size` are two
-- random numbers in [0, 1] from the caller: a surprise happens when roll is
-- under SurpriseChance, and size picks the bonus in [SurpriseMin, SurpriseMax].
-- Returns the Gems (at least 1 for a positive base) and the surprise
-- multiplier used (1 if none).
function GemRewards.amount(
	base: number,
	hours: number,
	roll: number,
	size: number,
	curve: Curve
): (number, number)
	if base <= 0 then
		return 0, 1
	end
	local surprise = 1
	if hours <= curve.HookHours and roll < curve.SurpriseChance then
		surprise = lerp(curve.SurpriseMin, curve.SurpriseMax, size)
	end
	local gems = base * GemRewards.multiplier(hours, curve) * surprise
	return math.max(1, math.floor(gems + 0.5)), surprise
end

return GemRewards
