--!strict
-- The shape of a locked base's shield, as a wall (Config.LockShield). Points
-- are offsets from the middle of the dome's floor. Under the floor, down to
-- `depth`, the wall goes straight down from the rim.

local Dome = {}

-- How far out a point is: under 1 inside, 1 on the surface.
local function reach(offset: Vector3, radius: number, height: number): number
	return Vector3.new(offset.X / radius, math.max(offset.Y, 0) / height, offset.Z / radius).Magnitude
end

function Dome.contains(offset: Vector3, radius: number, height: number, depth: number): boolean
	return offset.Y >= -depth and reach(offset, radius, height) < 1
end

-- The place on the surface to move a point inside to: level outwards on the
-- sides (below `side` of the height), so pressing on them never lifts anyone;
-- straight out from the middle on the cap.
function Dome.push(offset: Vector3, radius: number, height: number, side: number): Vector3
	local flat = Vector3.new(offset.X, 0, offset.Z)
	local up = math.max(offset.Y, 0) / height
	if up < side and flat.Magnitude > 1e-3 then
		return flat.Unit * (radius * math.sqrt(1 - up * up)) + Vector3.yAxis * offset.Y
	end
	local far = reach(offset, radius, height)
	if far < 1e-3 then
		return Vector3.yAxis * height
	end
	return offset / far
end

-- Which way the surface faces at a point on it.
function Dome.normal(offset: Vector3, radius: number, height: number): Vector3
	local flat = radius * radius
	return Vector3.new(offset.X / flat, math.max(offset.Y, 0) / (height * height), offset.Z / flat).Unit
end

return Dome
