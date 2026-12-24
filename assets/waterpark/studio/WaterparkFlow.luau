--!strict
-- Where the waterpark's water goes and how high its waves are. Shared by the server (tubes) and each player's own screen.
local Config = require(script.Parent:WaitForChild("WaterparkVfxConfig"))
local Flow = {}

type Leg = {
	from: Vector2,
	along: Vector2,
	length: number,
	wide: number,
	speed: number,
	last: boolean,
}
local legs: { Leg } = {}
for _, current in Config.Currents do
	local points = current.points
	for i = 1, #points - 1 do
		local gap = points[i + 1] - points[i]
		table.insert(legs, {
			from = points[i],
			along = gap.Unit,
			length = gap.Magnitude,
			wide = current.wide,
			speed = current.speed,
			last = i == #points - 1 and current.brim,
		})
	end
end

-- Studs per second at a place. It dies out before the island's edge, so nobody drifts off by standing still.
function Flow.at(place: Vector3): Vector3
	local x, z, total = 0, 0, 0
	for _, leg in legs do
		local dx, dz = place.X - leg.from.X, place.Z - leg.from.Y
		local t = dx * leg.along.X + dz * leg.along.Y
		local near = math.clamp(t, 0, leg.length)
		local ox, oz = dx - leg.along.X * near, dz - leg.along.Y * near
		local share = 1 - math.sqrt(ox * ox + oz * oz) / leg.wide
		if share > 0 then
			local speed = leg.speed * share
			if leg.last then
				speed *= math.clamp((leg.length - t) / Config.BrimFade, 0, 1)
			end
			x += leg.along.X * speed * share
			z += leg.along.Y * speed * share
			total += share
		end
	end
	if total == 0 then
		return Vector3.zero
	end
	return Vector3.new(x / total, 0, z / total)
end

-- Height of the waves and how steeply they lean along X and Z
function Flow.wave(x: number, z: number, clock: number): (number, number, number)
	local height, leanX, leanZ = 0, 0, 0
	for _, w in Config.Waves do
		local turn = 2 * math.pi / w.length
		local angle = (x * w.x + z * w.z) * turn - clock * 2 * math.pi / w.seconds
		height += w.height * math.sin(angle)
		local slope = w.height * turn * math.cos(angle)
		leanX += slope * w.x
		leanZ += slope * w.z
	end
	return height, leanX, leanZ
end

return Flow
