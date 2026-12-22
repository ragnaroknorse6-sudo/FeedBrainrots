--!strict
-- The draft world's shape and how its water moves. The builder, the server and
-- the clients all read this. Studs and seconds; low water is at y = 0.

local WaterMap = {}

WaterMap.Tag = "WaterBody" -- loose parts the water carries

WaterMap.Tuning = {
	Drag = 3.5, -- how hard moving water pulls a loose part along (per second)
	SwimmerPush = 9, -- the same for a swimming player, against their own swimming
	RecycleZ = 155, -- parts washed this far out go back to where they began
	RecycleY = -60,
	SplashSpeed = 9, -- slowest fall that splashes
	SplashFull = 60, -- fall speed of the biggest splash
	SplashPool = 8,
	SplashDrops = 70, -- drops in the biggest splash
}

WaterMap.Low = 0 -- lake, river and sea
WaterMap.High = 32 -- the stream on the plateau

WaterMap.Lake = { center = Vector2.new(0, -10), radius = 40, depth = 16, flow = 4 }
WaterMap.Stream = { from = -100, to = -48, half = 7, floor = 27, flow = 9 } -- along Z at X = 0
WaterMap.Falls = { half = 8, from = -48, to = -44, flow = Vector3.new(0, -30, 7) }
WaterMap.River = { from = 20, to = 165, half = 9, depth = 8, bend = 10, period = 25, flow = 9 }

function WaterMap.riverX(z: number): number
	local river = WaterMap.River
	return river.bend * math.sin((z - river.from) / river.period)
end

-- Distance from the middle line of the plateau stream.
function WaterMap.streamDistance(x: number, z: number): number
	local stream = WaterMap.Stream
	return Vector2.new(x, z - math.clamp(z, stream.from, stream.to)).Magnitude
end

-- Height of the water's surface at or below `at`.
function WaterMap.level(at: Vector3): number
	local onPlateau = at.Y > WaterMap.Stream.floor - 2
		and WaterMap.streamDistance(at.X, at.Z) < WaterMap.Stream.half + 3
	return if onPlateau then WaterMap.High else WaterMap.Low
end

-- How the water at `at` moves; zero outside it.
function WaterMap.flow(at: Vector3): Vector3
	local falls, stream, river, lake = WaterMap.Falls, WaterMap.Stream, WaterMap.River, WaterMap.Lake
	if
		math.abs(at.X) < falls.half + 1
		and at.Z > falls.from - 1
		and at.Z < falls.to + 2
		and at.Y > 2
		and at.Y < WaterMap.High + 2
	then
		return falls.flow
	end
	if at.Y > WaterMap.level(at) + 2.5 then -- a light thing rides high
		return Vector3.zero
	end
	if at.Y > stream.floor - 2 then
		return Vector3.new(0, 0, stream.flow)
	end
	local offset = at.X - WaterMap.riverX(at.Z)
	if at.Z > river.from + 6 and at.Z < river.to and math.abs(offset) < river.half + 3 then
		local slope = river.bend / river.period * math.cos((at.Z - river.from) / river.period)
		-- Slower at the banks, and drawn to the middle.
		local share = 1 - 0.6 * math.min(math.abs(offset) / river.half, 1)
		return Vector3.new(slope, 0, 1).Unit * river.flow * share - Vector3.xAxis * offset * 0.15
	end
	local toLake = Vector2.new(at.X, at.Z) - lake.center
	if toLake.Magnitude < lake.radius + 4 then
		local outlet = Vector3.new(WaterMap.riverX(river.from + 8), 0, river.from + 8)
		local way = (outlet - at) * Vector3.new(1, 0, 1)
		return if way.Magnitude > 0.1 then way.Unit * lake.flow else Vector3.zero
	end
	return Vector3.zero
end

return WaterMap
