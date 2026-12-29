--!strict
-- An arrow's flight. Pure, so the server's hit test and every client's drawing
-- follow the same arc.

local ArrowPath = {}

-- Speed for a draw of `power` (0 to 1), between minDraw and full.
function ArrowPath.speed(power: number, minDraw: number, minSpeed: number, maxSpeed: number): number
	local alpha = math.clamp((power - minDraw) / (1 - minDraw), 0, 1)
	return minSpeed + (maxSpeed - minSpeed) * alpha
end

function ArrowPath.position(origin: Vector3, velocity: Vector3, gravity: number, t: number): Vector3
	return origin + velocity * t - Vector3.yAxis * (0.5 * gravity * t * t)
end

-- The unit direction to loose an arrow at `speed` so its arc passes through
-- `target`: the flatter of the two solutions of
--   tan(a) = (v^2 - sqrt(v^4 - g(g x^2 + 2 y v^2))) / (g x)
-- with x the level distance and y the height. A target further than `range`,
-- or than speed^2 / (2 g) (reachable at every angle), is pulled in along the
-- line of sight, so there is always a solution.
function ArrowPath.aim(
	origin: Vector3,
	target: Vector3,
	speed: number,
	gravity: number,
	range: number
): Vector3
	local delta = target - origin
	local far = delta.Magnitude
	local reach = math.min(range, speed * speed / (2 * gravity))
	if far > reach then
		delta *= reach / far
	end
	local flat = Vector3.new(delta.X, 0, delta.Z)
	local x = flat.Magnitude
	if x < 1e-3 then
		return delta.Unit
	end
	local speed2 = speed * speed
	local root = speed2 * speed2 - gravity * (gravity * x * x + 2 * delta.Y * speed2)
	local angle = math.atan2(speed2 - math.sqrt(math.max(root, 0)), gravity * x)
	return flat.Unit * math.cos(angle) + Vector3.yAxis * math.sin(angle)
end

return ArrowPath
