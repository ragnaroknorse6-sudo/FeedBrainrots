--!strict
-- Where the ponds are and how their water moves. server/World/WorldDress writes
-- one Configuration per pond into ReplicatedStorage; the server and the clients
-- read them through here.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local TUNING = require(ReplicatedStorage.Shared.Config).PondWater

export type Pond = {
	centre: Vector3, -- on the water's surface
	outward: Vector3, -- from the centre to the lip it spills over
	radius: number,
	lip: number, -- how far along `outward` the lip is
	open: boolean, -- a hole in an island's mesh, which the mesh's collision partly covers
}

local PondWater = {}

local ponds: { Pond } = {}

-- False when this map has no such ponds.
function PondWater.load(): boolean
	table.clear(ponds)
	local folder = ReplicatedStorage:FindFirstChild(TUNING.Folder)
	if folder == nil then
		return false
	end
	for _, item in folder:GetChildren() do
		table.insert(ponds, {
			centre = item:GetAttribute("Centre") :: Vector3,
			outward = item:GetAttribute("Outward") :: Vector3,
			radius = item:GetAttribute("Radius") :: number,
			lip = item:GetAttribute("Lip") :: number,
			open = item:GetAttribute("Open") == true,
		})
	end
	return #ponds > 0
end

-- The pond `at` is over or in, if any.
function PondWater.find(at: Vector3): Pond?
	for _, pond in ponds do
		local dx, dz = at.X - pond.centre.X, at.Z - pond.centre.Z
		if dx * dx + dz * dz < (pond.radius + TUNING.FallReach) ^ 2 then
			if math.abs(at.Y - pond.centre.Y) < TUNING.RecycleDrop then
				return pond
			end
		end
	end
	return nil
end

-- The current at `at`: towards the lip, faster as it nears it. Zero out of water.
function PondWater.flow(at: Vector3): Vector3
	local pond = PondWater.find(at)
	if pond == nil or at.Y > pond.centre.Y + TUNING.RideHigh then
		return Vector3.zero
	end
	local along = (at - pond.centre):Dot(pond.outward)
	if along > pond.lip then
		-- falling water gains speed all the way down
		local drop = math.max(pond.centre.Y - at.Y, 0)
		local speed = math.sqrt(TUNING.FallSpeed ^ 2 + 2 * TUNING.FallPull * drop)
		return pond.outward * TUNING.Flow - Vector3.yAxis * math.min(speed, TUNING.FallTop)
	end
	local share = math.clamp((along + pond.radius) / (pond.lip + pond.radius), 0, 1)
	local still = TUNING.StillShare
	return pond.outward * TUNING.Flow * (still + (1 - still) * share)
end

-- True when `at` is under the surface of a pond, not in its falls.
function PondWater.under(at: Vector3): boolean
	local pond = PondWater.find(at)
	if pond == nil or at.Y > pond.centre.Y or at.Y < pond.centre.Y - TUNING.UnderDepth then
		return false
	end
	local off = Vector3.new(at.X - pond.centre.X, 0, at.Z - pond.centre.Z)
	return off.Magnitude < pond.radius and off:Dot(pond.outward) < pond.lip
end

-- True when `at` is in, or just over, a pool dug through an island's mesh.
function PondWater.inOpen(at: Vector3): boolean
	local pond = PondWater.find(at)
	if pond == nil or not pond.open or at.Y > pond.centre.Y + TUNING.OpenHigh then
		return false
	end
	local dx, dz = at.X - pond.centre.X, at.Z - pond.centre.Z
	return dx * dx + dz * dz < (pond.radius - TUNING.OpenBank) ^ 2
end

return PondWater
