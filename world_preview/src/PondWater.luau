--!strict
-- Where the preview's ponds are and how their water moves. ApplyLook writes one
-- Configuration per pond into ReplicatedStorage.PondData; the builder, the server
-- and the clients read them through here. Studs and seconds.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

export type Pond = {
	centre: Vector3, -- on the water's surface
	outward: Vector3, -- from the centre to the lip it spills over
	radius: number,
	lip: number, -- how far along `outward` the lip is
}

local PondWater = {}

PondWater.Tag = "WaterBody" -- loose parts the water carries
PondWater.Folder = "PondData"

PondWater.Tuning = {
	Flow = 4, -- current at the lip
	StillShare = 0.25, -- share of it at the far bank
	Drag = 3.5, -- how hard moving water pulls a loose part along (per second)
	SwimmerPush = 9, -- the same for a swimming player, against their own swimming
	RideHigh = 2.5, -- a light thing's middle can be this far over the water
	FallSpeed = 30, -- down the curtain past the lip
	FallReach = 10, -- how far past the bank the falls stand
	RecycleDrop = 90, -- loose parts this far under their pond go back
	SplashSpeed = 9, -- slowest fall that splashes
	SplashFull = 60, -- fall speed of the biggest splash
	SplashPool = 8,
	SplashDrops = 70, -- drops in the biggest splash
}

local ponds: { Pond } = {}

function PondWater.load()
	table.clear(ponds)
	for _, item in ReplicatedStorage:WaitForChild(PondWater.Folder):GetChildren() do
		table.insert(ponds, {
			centre = item:GetAttribute("Centre") :: Vector3,
			outward = item:GetAttribute("Outward") :: Vector3,
			radius = item:GetAttribute("Radius") :: number,
			lip = item:GetAttribute("Lip") :: number,
		})
	end
end

-- The pond `at` is over or in, if any.
function PondWater.find(at: Vector3): Pond?
	for _, pond in ponds do
		local dx, dz = at.X - pond.centre.X, at.Z - pond.centre.Z
		if dx * dx + dz * dz < (pond.radius + PondWater.Tuning.FallReach) ^ 2 then
			if math.abs(at.Y - pond.centre.Y) < PondWater.Tuning.RecycleDrop then
				return pond
			end
		end
	end
	return nil
end

-- The current at `at`: towards the lip, faster as it nears it. Zero out of water.
function PondWater.flow(at: Vector3): Vector3
	local pond = PondWater.find(at)
	if pond == nil or at.Y > pond.centre.Y + PondWater.Tuning.RideHigh then
		return Vector3.zero
	end
	local along = (at - pond.centre):Dot(pond.outward)
	if along > pond.lip then
		return pond.outward * PondWater.Tuning.Flow - Vector3.yAxis * PondWater.Tuning.FallSpeed
	end
	local share = math.clamp((along + pond.radius) / (pond.lip + pond.radius), 0, 1)
	local still = PondWater.Tuning.StillShare
	return pond.outward * PondWater.Tuning.Flow * (still + (1 - still) * share)
end

return PondWater
