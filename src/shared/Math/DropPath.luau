--!strict
-- Where a parachuting player is, `t` of the way (0..1) through the flight.
-- Sideways it eases from start to target. Downwards it falls faster and
-- faster for `freeFall` studs until `openAt`, then sinks evenly to the target.
--
-- Pure, so every client can draw the same flight.

local DropPath = {}

function DropPath.position(
	from: Vector3,
	to: Vector3,
	t: number,
	openAt: number,
	freeFall: number
): Vector3
	local k = math.clamp(t, 0, 1)
	local across = from:Lerp(to, k * k * (3 - 2 * k))
	-- Never fall past the target, however low the start is.
	local fall = math.min(freeFall, math.max(from.Y - to.Y, 0))
	local y
	if k < openAt then
		local u = k / openAt
		y = from.Y - fall * u * u
	else
		local u = (k - openAt) / (1 - openAt)
		y = from.Y - fall + (to.Y - (from.Y - fall)) * u
	end
	return Vector3.new(across.X, y, across.Z)
end

return DropPath
