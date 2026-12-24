--!strict
-- Where an aim ray points among the bubbles. Pure and client-only in use: it
-- only changes the direction the client sends, never what counts as a hit.
--
-- The camera sits behind the player, so a ray from the chest towards "far
-- along the camera ray" would miss a bubble under the crosshair. Aiming at
-- the point on the bubble itself avoids that.

local Aim = {}

-- Distance along the ray (unit direction) to the sphere, or nil on a miss.
function Aim.raySphere(
	origin: Vector3,
	direction: Vector3,
	center: Vector3,
	radius: number
): number?
	local to = center - origin
	local along = to:Dot(direction)
	local offSquared = to:Dot(to) - along * along
	local radiusSquared = radius * radius
	if offSquared > radiusSquared then
		return nil
	end
	local half = math.sqrt(radiusSquared - offSquared)
	if along + half < 0 then
		return nil -- entirely behind
	end
	return math.max(along - half, 0)
end

-- Where on the camera's ray (unit direction) to start looking: level with the
-- player at `body`, so nothing between the camera and their back counts.
function Aim.start(origin: Vector3, direction: Vector3, body: Vector3): Vector3
	return origin + direction * math.max((body - origin):Dot(direction), 0)
end

-- The point to aim at: on the nearest bubble the ray hits within `reach`;
-- else, with assist, the centre of the bubble closest in angle within
-- `assistRadians`; else nil.
function Aim.pick(
	origin: Vector3,
	direction: Vector3,
	centers: { Vector3 },
	radii: { number },
	reach: number,
	assistRadians: number
): Vector3?
	local best: Vector3? = nil
	local bestDistance = reach
	for i, center in centers do
		local distance = Aim.raySphere(origin, direction, center, radii[i])
		if distance and distance <= bestDistance then
			best, bestDistance = origin + direction * distance, distance
		end
	end
	if best or assistRadians <= 0 then
		return best
	end
	local bestAngle = assistRadians
	for _, center in centers do
		local to = center - origin
		if to.Magnitude > 0 and to.Magnitude <= reach then
			local angle = math.acos(math.clamp(to.Unit:Dot(direction), -1, 1))
			if angle <= bestAngle then
				best, bestAngle = center, angle
			end
		end
	end
	return best
end

return Aim
