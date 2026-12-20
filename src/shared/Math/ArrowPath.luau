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

return ArrowPath
