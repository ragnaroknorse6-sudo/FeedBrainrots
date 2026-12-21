--!strict
-- Treadmill pay rules (step S1). Pure.

local Treadmill = {}

-- Speed Points for one tick on a treadmill. `moved` is the ground distance
-- travelled since the last tick, `dt` the seconds it took.
function Treadmill.points(
	pointsPerSecond: number,
	moved: number,
	dt: number,
	minRunSpeed: number,
	idleFraction: number
): number
	if dt <= 0 then
		return 0
	end
	local running = moved / dt >= minRunSpeed
	return pointsPerSecond * dt * (if running then 1 else idleFraction)
end

-- Can a player at `tier` use a treadmill that needs `minTier`?
function Treadmill.allowed(tier: number, minTier: number): boolean
	return tier >= minTier
end

return Treadmill
