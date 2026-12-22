--!nocheck
-- Builds the draft world. In Edit mode, in the command bar:
-- require(game.ServerStorage.BuildWorld:Clone())
-- Running it again rebuilds everything.

local CollectionService = game:GetService("CollectionService")
local Lighting = game:GetService("Lighting")
local WaterMap = require(game:GetService("ReplicatedStorage").WaterMap:Clone())
local terrain = workspace.Terrain

local HALF, BOTTOM, TOP, CELL = 160, -32, 64, 4
local SEA_FLOOR, SEA_HALF = -20, 700

local function smooth(from, to, value)
	local t = math.clamp((value - from) / (to - from), 0, 1)
	return t * t * (3 - 2 * t)
end

-- Level lawns without grass blades, round the things to look at: x, z, radius.
local LAWNS = { { -52, 26, 26 }, { 58, 20, 28 }, { -44, 58, 20 }, { 50, 60, 18 }, { -34, 44, 12 } }
local LAWN_HEIGHT = 8

local function ground(x, z)
	local lake, stream, river = WaterMap.Lake, WaterMap.Stream, WaterMap.River
	local low = 8 + 4 * math.noise(x / 45, z / 45, 3) + math.noise(x / 14, z / 14, 8)
	for _, spot in LAWNS do
		local away = (Vector2.new(x, z) - Vector2.new(spot[1], spot[2])).Magnitude
		low += (LAWN_HEIGHT - low) * (1 - smooth(spot[3] * 0.7, spot[3], away))
	end
	local high = 39 + 5 * math.noise(x / 30, z / 30, 5)
	local calm = smooth(10, 24, math.abs(x)) -- the cliff is straight at the falls
	local edge = -48 + calm * (7 * math.noise(x / 18, 1, 2) - 3)
	local onTop = z < edge
	local height = if onTop then high else low
	if not onTop then
		local d = (Vector2.new(x, z) - lake.center).Magnitude / lake.radius
		height = math.min(height, -lake.depth + (lake.depth + 2) * d * d)
		local plunge = Vector2.new(x, z + 38).Magnitude / 14
		height = math.min(height, -12 + 12 * plunge * plunge)
		if z > river.from - 18 then -- cut back into the lake, so nothing grounds at the outlet
			local across = (x - WaterMap.riverX(z)) / river.half
			height = math.min(height, -river.depth + (river.depth + 1) * across * across)
		end
	end
	local shore = 1 - smooth(110, 150, Vector2.new(x, z).Magnitude)
	height = SEA_FLOOR + (height - SEA_FLOOR) * shore
	if onTop then
		local across = WaterMap.streamDistance(x, z) / stream.half
		height = math.min(height, stream.floor + 6 * across ^ 4)
	end
	return height, onTop
end

terrain:Clear()
terrain:FillBlock(CFrame.new(0, SEA_FLOOR - 4, 0), Vector3.new(SEA_HALF * 2, 8, SEA_HALF * 2), Enum.Material.Sand)
terrain:FillBlock(
	CFrame.new(0, SEA_FLOOR / 2, 0),
	Vector3.new(SEA_HALF * 2, -SEA_FLOOR, SEA_HALF * 2),
	Enum.Material.Water
)
task.wait()

local function lawn(x, z)
	for _, spot in LAWNS do
		if (Vector2.new(x, z) - Vector2.new(spot[1], spot[2])).Magnitude < spot[3] then
			return true
		end
	end
	return false
end

local rows, levels = HALF * 2 / CELL, (TOP - BOTTOM) / CELL
local SLAB = 16
for first = 1, rows, SLAB do
	local solid, amount, liquid = {}, {}, {}
	for i = 1, SLAB do
		solid[i], amount[i], liquid[i] = {}, {}, {}
		for j = 1, levels do
			solid[i][j], amount[i][j], liquid[i][j] = {}, {}, {}
		end
		local x = -HALF + (first + i - 1.5) * CELL
		for k = 1, rows do
			local z = -HALF + (k - 0.5) * CELL
			local height, onTop = ground(x, z)
			local steep = math.max(
				math.abs(ground(x + CELL, z) - height),
				math.abs(ground(x - CELL, z) - height),
				math.abs(ground(x, z + CELL) - height),
				math.abs(ground(x, z - CELL) - height)
			)
			local inStream = onTop and WaterMap.streamDistance(x, z) < WaterMap.Stream.half + 2
			local falls = WaterMap.Falls
			local inFalls = math.abs(x) < falls.half and z > falls.from and z < falls.to
			for j = 1, levels do
				local y = BOTTOM + (j - 0.5) * CELL
				local fill = math.clamp((height - y) / CELL + 0.5, 0, 1)
				local material = Enum.Material.Air
				if fill > 0 then
					material = if steep > 7 or (onTop and height - y > 5)
						then Enum.Material.Rock
						elseif height < 3.5 then (if inStream then Enum.Material.Slate else Enum.Material.Sand)
						elseif inStream and height < WaterMap.High + 1 then Enum.Material.Slate
						elseif height - y > 5 then Enum.Material.Ground
						else (if lawn(x, z) then Enum.Material.LeafyGrass else Enum.Material.Grass)
				end
				local level = if inStream or inFalls then WaterMap.High else WaterMap.Low
				solid[i][j][k] = material
				amount[i][j][k] = fill
				liquid[i][j][k] = if y < level then 1 else 0
			end
		end
	end
	local x0 = -HALF + (first - 1) * CELL
	terrain:WriteVoxelChannels(
		Region3.new(Vector3.new(x0, BOTTOM, -HALF), Vector3.new(x0 + SLAB * CELL, TOP, HALF)),
		CELL,
		{ SolidMaterial = solid, SolidOccupancy = amount, LiquidOccupancy = liquid }
	)
	task.wait()
end

-- Water and light.
terrain.WaterColor = Color3.fromRGB(38, 110, 125)
terrain.WaterReflectance = 1
terrain.WaterTransparency = 0.6
terrain.WaterWaveSize = 0.18
terrain.WaterWaveSpeed = 12
terrain.Decoration = true -- grass blades; LeafyGrass has none
for _, item in Lighting:GetChildren() do
	item:Destroy()
end
local function effect(class, properties)
	local item = Instance.new(class)
	for key, value in properties do
		item[key] = value
	end
	item.Parent = Lighting
end
effect("Sky", {})
effect("Atmosphere", {
	Density = 0.32,
	Offset = 0.15,
	Haze = 1.4,
	Glare = 0.35,
	Color = Color3.fromRGB(205, 214, 224),
	Decay = Color3.fromRGB(150, 125, 105),
})
effect("SunRaysEffect", { Intensity = 0.09, Spread = 0.7 })
effect("BloomEffect", { Intensity = 0.35, Size = 24, Threshold = 1.6 })
effect("DepthOfFieldEffect", { FocusDistance = 40, InFocusRadius = 90, NearIntensity = 0, FarIntensity = 0.12 })
effect("ColorCorrectionEffect", { Contrast = 0.08, Saturation = 0.06, TintColor = Color3.fromRGB(255, 247, 234) })

-- Things to try the physics with.
local old = workspace:FindFirstChild("DraftWorld")
if old then
	old:Destroy()
end
local world = Instance.new("Folder")
world.Name = "DraftWorld"

local function part(name, size, at, material, color, loose)
	local item = Instance.new("Part")
	item.Name = name
	item.Size = size
	item.CFrame = if typeof(at) == "Vector3" then CFrame.new(at) else at
	item.Material = material
	item.Color = color
	item.TopSurface, item.BottomSurface = Enum.SurfaceType.Smooth, Enum.SurfaceType.Smooth
	item.Anchored = not loose
	item.Parent = world
	return item
end
-- Density against water's 1: less floats, more sinks.
local function body(name, shape, size, at, material, color, density, friction, bounce)
	local item = part(name, size, at, material, color, true)
	item.Shape = shape
	item.CustomPhysicalProperties = PhysicalProperties.new(density, friction or 0.4, bounce or 0.2)
	CollectionService:AddTag(item, WaterMap.Tag)
	return item
end
local BLOCK, BALL = Enum.PartType.Block, Enum.PartType.Ball
local M, RGB = Enum.Material, Color3.fromRGB

-- Down the stream, over the falls, through the lake and out to sea.
for i = 1, 3 do
	body("Crate", BLOCK, Vector3.one * 3, Vector3.new(i - 2, 36, -100 + i * 6), M.WoodPlanks, RGB(150, 108, 68), 0.4)
end
-- Dropped in the lake.
body("Log", Enum.PartType.Cylinder, Vector3.new(9, 2.2, 2.2), Vector3.new(-16, 14, -6), M.Wood, RGB(112, 80, 54), 0.6)
body("BeachBall", BALL, Vector3.one * 4, Vector3.new(14, 18, -4), M.SmoothPlastic, RGB(235, 90, 70), 0.1, 0.3, 0.8)
body("Ice", BLOCK, Vector3.new(5, 3, 5), Vector3.new(-6, 16, 6), M.Ice, RGB(190, 225, 240), 0.7, 0.05)
body("SteelBall", BALL, Vector3.one * 3, Vector3.new(6, 20, 8), M.Metal, RGB(170, 175, 182), 7.8)
body("Boulder", BALL, Vector3.one * 4, Vector3.new(-18, 22, -18), M.Slate, RGB(110, 112, 116), 2.6, 0.7)

local function top(x, z)
	return (ground(x, z))
end

-- Reflections: polished metal, glass, and wet ground around them.
local rx, rz = -52, 26
local base = top(rx, rz) + 1.8
part("WetSlab", Vector3.new(26, 2, 16), Vector3.new(rx, base, rz), M.Slate, RGB(70, 74, 80)).Reflectance = 0.12
part(
	"Puddle",
	Vector3.new(0.1, 9, 9),
	CFrame.new(rx + 7, base + 1.02, rz + 2) * CFrame.Angles(0, 0, math.rad(90)),
	M.Glass,
	RGB(45, 55, 62)
).Shape =
	Enum.PartType.Cylinder
world.Puddle.Reflectance = 0.55
part("Chrome", Vector3.one * 6, Vector3.new(rx - 7, base + 4, rz), M.Metal, RGB(235, 238, 242)).Shape = BALL
world.Chrome.Reflectance = 0.75
local glass = part("Glass", Vector3.one * 5, Vector3.new(rx, base + 3.5, rz + 2), M.Glass, RGB(205, 235, 240))
glass.Shape = BALL
glass.Transparency = 0.6
glass.Reflectance = 0.15

-- Friction: the same block on ice, wood and rubber.
local fx, fz = 58, 20
local slope = CFrame.new(fx, top(fx, fz) + 7, fz) * CFrame.Angles(math.rad(-24), 0, 0)
for i, lane in
	{
		{ M.Ice, RGB(190, 225, 240), 0.02 },
		{ M.WoodPlanks, RGB(150, 108, 68), 0.35 },
		{ M.Rubber, RGB(48, 48, 52), 1.2 },
	}
do
	local at = slope * CFrame.new((i - 2) * 8, 0, 0)
	local ramp = part("Ramp", Vector3.new(7.5, 1, 34), at, lane[1], lane[2])
	ramp.CustomPhysicalProperties = PhysicalProperties.new(1, lane[3], 0, 100, 1)
	body("Slider", BLOCK, Vector3.one * 3, at * CFrame.new(0, 2.1, 14), M.Concrete, RGB(190, 186, 178), 1, 0.3, 0)
end
-- Bounce: from dead to lively.
for i, bounce in { 0.1, 0.55, 0.95 } do
	local x, z = -58 + i * 7, 58
	part("Pad", Vector3.new(6, 4, 6), Vector3.new(x, top(x, z), z), M.Concrete, RGB(175, 172, 166))
	local ball = body(
		"BounceBall",
		BALL,
		Vector3.one * 3,
		Vector3.new(x, top(x, z) + 22, z),
		M.Rubber,
		RGB(220, 90 + i * 45, 60),
		0.5,
		0.4,
		bounce
	)
	ball.CustomPhysicalProperties = PhysicalProperties.new(0.5, 0.4, bounce, 1, 100)
end
-- A seesaw on a hinge.
local sx, sz = 50, 60
local sy = top(sx, sz)
local stand = part("SeesawStand", Vector3.new(1.5, 6, 5), Vector3.new(sx, sy + 1.5, sz), M.Metal, RGB(120, 125, 132))
local plank = body(
	"SeesawPlank",
	BLOCK,
	Vector3.new(24, 0.8, 4.5),
	Vector3.new(sx, sy + 5.2, sz),
	M.WoodPlanks,
	RGB(150, 108, 68),
	0.5
)
local hinge = Instance.new("HingeConstraint")
local a, b = Instance.new("Attachment"), Instance.new("Attachment")
a.CFrame = CFrame.new(0, 3.7, 0) * CFrame.Angles(0, math.rad(90), 0)
b.CFrame = CFrame.Angles(0, math.rad(90), 0)
a.Parent, b.Parent = stand, plank
hinge.Attachment0, hinge.Attachment1 = a, b
hinge.LimitsEnabled, hinge.LowerAngle, hinge.UpperAngle = true, -20, 20
hinge.Parent = plank

-- White water down the falls, and mist where it lands.
local function spray(name, size, at, properties)
	local source = part(name, size, at, M.SmoothPlastic, RGB(255, 255, 255))
	source.Transparency = 1
	source.CanCollide, source.CanQuery, source.CanTouch = false, false, false
	local emitter = Instance.new("ParticleEmitter")
	emitter.Texture = "rbxasset://textures/particles/smoke_main.dds"
	emitter.Color = ColorSequence.new(RGB(232, 245, 250))
	emitter.LightInfluence = 1
	for key, value in properties do
		emitter[key] = value
	end
	emitter.Parent = source
end
local function fade(alpha)
	return NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.15, alpha),
		NumberSequenceKeypoint.new(1, 1),
	})
end
spray("FallsFoam", Vector3.new(15, 0.5, 1), Vector3.new(0, 32, -43), {
	EmissionDirection = Enum.NormalId.Bottom,
	Rate = 90,
	Speed = NumberRange.new(14, 20),
	Lifetime = NumberRange.new(1.1, 1.3),
	Acceleration = Vector3.new(0, -14, 0),
	Size = NumberSequence.new(1.8, 4),
	Transparency = fade(0.45),
	SpreadAngle = Vector2.new(4, 4),
})
spray("FallsMist", Vector3.new(18, 1, 6), Vector3.new(0, 0.5, -40), {
	EmissionDirection = Enum.NormalId.Top,
	Rate = 45,
	Speed = NumberRange.new(4, 9),
	Lifetime = NumberRange.new(1.5, 2.6),
	Acceleration = Vector3.new(0, -2, 1),
	Size = NumberSequence.new(3, 9),
	Transparency = fade(0.72),
	SpreadAngle = Vector2.new(50, 50),
})

local spawnAt = Instance.new("SpawnLocation")
spawnAt.Anchored = true
spawnAt.Size = Vector3.new(8, 1, 8)
spawnAt.Material = M.Slate
spawnAt.Color = RGB(120, 122, 126)
spawnAt.CFrame = CFrame.lookAt(Vector3.new(-34, top(-34, 44) + 0.4, 44), Vector3.new(0, top(-34, 44) + 0.4, -40))
spawnAt.Parent = world
world.Parent = workspace
return `built; ground at spawn {top(-34, 44)}, ramp {top(fx, fz)}, seesaw {sy}`
