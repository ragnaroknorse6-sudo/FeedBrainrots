--!strict
-- Waterpark water effects. Paste into the command bar after SetupWaterparkImport. Safe to run again: it rebuilds its own folder.
-- It hides nothing for good: old textures are kept as attributes and hidden foam lumps only have Transparency 1.
local TEX = {
	normal = "rbxassetid://81006890753298",
	caustic = "rbxassetid://72078931150029",
	flow = "rbxassetid://138598687635285",
	foam = "rbxassetid://128989576739110",
	mist = "rbxassetid://108063257133734",
	bubble = "rbxassetid://81290481694323",
	ring = "rbxassetid://118734025539669",
	drop = "rbxassetid://132738044193152",
	bed = "rbxassetid://128328987850944",
}
-- Middle of the water in each chute, top to bottom: x, y, z, then the sideways direction x, z.
local STRAIGHT =
	"133.5,36.4,66.5,.47,-.88 125.5,32.3,62.3,.47,-.88 120.1,23.9,59.4,.47,-.88 115.3,15,56.9,.47,-.88 110.2,6.4,54.1,.47,-.88 102.9,.6,50.3,.47,-.88"
local SPIRAL =
	"139.2,36.4,78,-.88,-.47 134.9,35.3,85.9,-.87,-.48 130.6,32.6,93.4,-.67,-.69 122.8,29.8,96.4,.24,-.87 116,27,91.7,.86,-.3 116,24.1,83.4,.73,.53 122.8,21.3,78.6,-.02,.91 130.6,18.5,81.6,-.76,.5 132.6,15.6,89.6,-.84,-.34 127.1,12.8,95.8,-.2,-.89 118.8,10,94.9,.49,-.86 111.2,7.2,90.9,.48,-.87 103.5,4.4,86.8,.47,-.88 95.8,1.7,82.8,.47,-.88 87.9,.6,78.5,.47,-.88"
local RX, RY = 300, 279
-- angle along the rim (radians) and width, from expansion_layout.json
local EDGE_FALLS = {
	{ -2.763, 58 },
	{ -1.5757, 52 },
	{ -1.2279, 90 },
	{ -0.3065, 81 },
	{ 1.4506, 38 },
}
-- middle in Blender x, y, way the water runs in degrees, width
local RAPIDS = {
	{ 2, -158, -90, 20 },
	{ 66, -150, -68, 34 },
	{ 160, -44, -20, 26 },
	{ -164, -50, 205, 22 },
	{ 4, -238, -90, 34 },
	{ 98, -222, -68, 52 },
	{ 238, -72, -20, 44 },
	{ -240, -76, 205, 36 },
	{ 33, 226, 83, 22 },
}
local LIGHTS = { -- underwater lamps: x, z
	{ 60, 84 },
	{ 20, 60 },
	{ 95, 45 },
	{ 30, 15 },
	{ -20, 40 },
	{ -36, -52 },
	{ -5, -90 },
	{ 75, -5 },
	{ -30, 110 },
	{ -33, 170 },
	{ -33, 230 },
	{ -120, -45 },
	{ -200, -60 },
	{ -265, -80 },
	{ 130, -40 },
	{ 200, -62 },
	{ 265, -88 },
	{ -4, -180 },
	{ -4, -245 },
	{ -75, -175 },
	{ -102, -235 },
}
local WATER_BLUE = Color3.fromRGB(58, 184, 222)

local old = workspace:FindFirstChild("WATERPARK_EFFECTS")
if old then
	old:Destroy()
end
local root = Instance.new("Folder")
root.Name = "WATERPARK_EFFECTS"

local function block(name: string, position: Vector3, size: Vector3): Part
	local p = Instance.new("Part")
	p.Name, p.Size, p.Position = name, size, position
	p.Anchored, p.CanCollide, p.CanQuery, p.CanTouch, p.CastShadow =
		true, false, false, false, false
	p.Transparency = 1
	p.Parent = root
	return p
end

type Node = { pos: Vector3, side: Vector3 }
type Look = {
	tex: string,
	width: number,
	repeats: { number },
	speed: number,
	color: Color3,
	clear: { number },
	lift: number,
	glow: number,
}

local function ribbon(anchor: BasePart, nodes: { Node }, look: Look)
	local points: { Attachment } = {}
	for i, node in nodes do
		local before, after = nodes[math.max(i - 1, 1)].pos, nodes[math.min(i + 1, #nodes)].pos
		local along = (after - before).Unit
		local up = node.side:Cross(along).Unit
		if up.Y < -0.01 then
			up = -up
		end
		local a = Instance.new("Attachment")
		a.Parent = anchor
		a.WorldCFrame = CFrame.fromMatrix(node.pos + up * look.lift, along, up)
			* CFrame.Angles(math.pi / 2, 0, 0) -- a beam is wide along Y
		points[i] = a
	end
	for i = 1, #points - 1 do
		local length = (nodes[i + 1].pos - nodes[i].pos).Magnitude
		local b = Instance.new("Beam")
		b.Attachment0, b.Attachment1 = points[i], points[i + 1]
		b.CurveSize0, b.CurveSize1 = length / 3, length / 3
		b.Width0, b.Width1 = look.width, look.width
		b.FaceCamera, b.Segments = false, 10
		b.Texture, b.TextureMode = look.tex, Enum.TextureMode.Stretch
		b.TextureLength, b.TextureSpeed = look.repeats[i] or look.repeats[1], look.speed
		b.Color = ColorSequence.new(look.color)
		b.LightInfluence, b.LightEmission = 1, look.glow
		b.Transparency = NumberSequence.new(
			look.clear[i] or look.clear[#look.clear],
			look.clear[i + 1] or look.clear[#look.clear]
		)
		b.Parent = anchor
	end
end

local function emitter(parent: Instance, name: string, texture: string, set: { [string]: any })
	local e = Instance.new("ParticleEmitter")
	e.Name, e.Texture = name, texture
	e.LightInfluence, e.LightEmission = 1, 0.15
	for key, value in set do
		(e :: any)[key] = value
	end
	e.Parent = parent
end
local function fade(from: number): NumberSequence
	return NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.15, from),
		NumberSequenceKeypoint.new(1, 1),
	})
end
local function splash(parent: Instance, rate: number, power: number)
	emitter(parent, "Droplets", TEX.drop, {
		Rate = rate,
		Lifetime = NumberRange.new(0.5, 0.9),
		Speed = NumberRange.new(power * 0.6, power),
		SpreadAngle = Vector2.new(38, 38),
		Acceleration = Vector3.new(0, -34, 0),
		Size = NumberSequence.new(0.34, 0.12),
		Transparency = NumberSequence.new(0.1, 0.7),
		Orientation = Enum.ParticleOrientation.VelocityParallel,
	})
end
local function mist(parent: Instance, rate: number, size: number, rise: number)
	emitter(parent, "Mist", TEX.mist, {
		LightEmission = 0,
		Color = ColorSequence.new(Color3.fromRGB(215, 236, 246)),
		Rate = rate,
		Lifetime = NumberRange.new(1.8, 3.2),
		Speed = NumberRange.new(rise * 0.5, rise),
		SpreadAngle = Vector2.new(35, 35),
		Size = NumberSequence.new(size * 0.5, size),
		Transparency = fade(0.62),
		RotSpeed = NumberRange.new(-20, 20),
		Rotation = NumberRange.new(0, 360),
	})
end
local function bubbles(parent: Instance, rate: number)
	emitter(parent, "Bubbles", TEX.bubble, {
		Rate = rate,
		Lifetime = NumberRange.new(2, 4),
		Speed = NumberRange.new(0.6, 1.6),
		SpreadAngle = Vector2.new(25, 25),
		Size = NumberSequence.new(0.35, 0.75),
		Transparency = fade(0.15),
		Drag = 0.4,
	})
end
local function rings(parent: Instance, rate: number, size: number)
	emitter(parent, "Rings", TEX.ring, {
		Rate = rate,
		Lifetime = NumberRange.new(1.4, 2.2),
		Speed = NumberRange.new(0.02, 0.02),
		Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
		Size = NumberSequence.new(size * 0.2, size),
		Transparency = fade(0.45),
	})
end

local function read(path: string): { Node }
	local nodes: { Node } = {}
	for _, item in string.split(path, " ") do
		local n = string.split(item, ",")
		local v = {}
		for i, text in n do
			v[i] = tonumber(text) or 0
		end
		table.insert(
			nodes,
			{ pos = Vector3.new(v[1], v[2], v[3]), side = Vector3.new(v[4], 0, v[5]).Unit }
		)
	end
	return nodes
end

-- 1. Old still pictures become plain water colour; moving layers go on top.
local function plain(part: MeshPart, color: Color3, clear: number)
	local s = part:FindFirstChildOfClass("SurfaceAppearance")
	if s then
		part:SetAttribute("OldColorMap", s.ColorMap)
		part:SetAttribute("OldRoughnessMap", s.RoughnessMap)
		s:Destroy()
	end
	part.Material, part.Color, part.Transparency = Enum.Material.SmoothPlastic, color, clear
	part.CastShadow = false
end
local function topLayer(
	part: BasePart,
	name: string,
	texture: string,
	tile: number,
	clear: number,
	tint: Color3,
	bumpy: boolean
)
	local t = (part:FindFirstChild(name) or Instance.new("Texture")) :: Texture
	t.Name, t.Face, t.ColorMap, t.Color3 = name, Enum.NormalId.Top, texture, tint
	t.StudsPerTileU, t.StudsPerTileV, t.Transparency = tile, tile, clear
	if bumpy then
		t.NormalMap = TEX.normal
	end
	t.Parent = part
end
for _, part in workspace:GetDescendants() do
	if not part:IsA("MeshPart") or not string.find(part.Name, "^WATERPARK_") then
		continue
	end
	local name = part.Name
	if
		name == "WATERPARK_WATER_RIVER_SURFACE_V01__Water"
		or name == "WATERPARK_ENV_WATERFALL_MODULE_V01_WATER__Water"
	then
		plain(part, Color3.fromRGB(22, 158, 196), 0.22)
		part.Reflectance = 0.12
		topLayer(part, "FlowA", TEX.caustic, 34, 0.35, Color3.fromRGB(190, 250, 255), true)
		topLayer(part, "FlowB", TEX.caustic, 57, 0.6, Color3.fromRGB(120, 225, 245), true)
	elseif string.find(name, "__Fall$") then
		plain(part, WATER_BLUE, 0.1)
		part.Reflectance = 0.08
	elseif string.find(name, "SHORE_FOAM") then
		plain(part, Color3.new(1, 1, 1), 0.62)
		topLayer(part, "Foam", TEX.foam, 11, 0.15, Color3.new(1, 1, 1), false)
	elseif
		string.find(name, "V01_SPLASH")
		or string.find(name, "V01_MIST_")
		or string.find(name, "V01_DROPS_")
		or string.find(name, "RAPIDS_V01_%d+__Palette")
		or string.find(name, "EDGE_FALL_V01_%d+__Palette")
	then
		part.Transparency = 1
		part.CastShadow = false
	end
end

-- 2. Slides
local WHITE, PALE = Color3.new(1, 1, 1), Color3.fromRGB(205, 245, 255)
for name, path in { SLIDE_STRAIGHT = STRAIGHT, SLIDE_SPIRAL = SPIRAL } do
	local nodes = read(path)
	local anchor = block(name, nodes[1].pos, Vector3.one)
	ribbon(anchor, nodes, {
		tex = TEX.flow,
		width = 3.2,
		repeats = { 1 },
		speed = 1.7,
		color = WHITE,
		clear = { 0.05 },
		lift = 0.42,
		glow = 0.25,
	})
	ribbon(anchor, nodes, {
		tex = TEX.foam,
		width = 2.6,
		repeats = { 1 },
		speed = 1.2,
		color = PALE,
		clear = { 0.72 },
		lift = 0.36,
		glow = 0.1,
	})
	local last = nodes[#nodes]
	local out = ((last.pos - nodes[#nodes - 1].pos) * Vector3.new(1, 0, 1)).Unit
	local exit = block(
		name .. "_EXIT",
		last.pos * Vector3.new(1, 0, 1) + out * 2.5 + Vector3.new(0, 0.2, 0),
		Vector3.new(4, 0.2, 4)
	)
	splash(exit, 45, 15)
	mist(exit, 7, 4, 2)
	bubbles(exit, 5)
	rings(exit, 2.5, 9)
	-- droplets thrown up on the bends
	for i = 3, #nodes - 1, 3 do
		splash(
			block(
				name .. "_BEND",
				nodes[i].pos + Vector3.new(0, 0.6, 0),
				Vector3.new(1.5, 0.2, 1.5)
			),
			5,
			6
		)
	end
end

-- 3. Main waterfall
local fallNodes: { Node } = {}
for _, p in { { -14, 40.35 }, { -3, 40.35 }, { 2.6, 36 }, { 3.9, 27 }, { 4.3, 14 }, { 4.6, 0 } } do
	table.insert(fallNodes, { pos = Vector3.new(60, p[2], 102 - p[1]), side = Vector3.xAxis })
end
local fall = block("MAIN_FALL", Vector3.new(60, 20, 97), Vector3.one)
ribbon(fall, fallNodes, {
	tex = TEX.flow,
	width = 17.6,
	repeats = { 1 },
	speed = 1.35,
	color = WHITE,
	clear = { 1, 0.35, 0 },
	lift = 0.25,
	glow = 0.3,
})
ribbon(fall, fallNodes, {
	tex = TEX.flow,
	width = 16.8,
	repeats = { 1 },
	speed = 1.9,
	color = PALE,
	clear = { 1, 0.6, 0.35 },
	lift = 0.6,
	glow = 0.2,
})
local base = block("MAIN_FALL_BASE", Vector3.new(60, 0.5, 95.5), Vector3.new(18, 0.4, 3))
splash(base, 130, 19)
mist(base, 26, 9, 5)
bubbles(base, 14)
rings(block("MAIN_FALL_RINGS", Vector3.new(60, 0.15, 89), Vector3.new(16, 0.1, 8)), 4, 11)
for i, angle in { -35, 0, 35 } do
	local way = Vector3.new(math.sin(math.rad(angle)), 0, -math.cos(math.rad(angle)))
	local from = Vector3.new(60 + (i - 2) * 5, 0.12 + i * 0.02, 97)
	local side = Vector3.new(-way.Z, 0, way.X)
	ribbon(base, { { pos = from, side = side }, { pos = from + way * 15, side = side } }, {
		tex = TEX.foam,
		width = 12,
		repeats = { 1 },
		speed = 0.35,
		color = WHITE,
		clear = { 0, 1 },
		lift = 0,
		glow = 0.15,
	})
end

-- 4. Falls over the island's edge: one curve over the round stone rim, one long curve down, in strips that follow the rim
local key = NumberSequenceKeypoint.new
local varied = Random.new(5)
local function pin(parent: Instance, position: Vector3, along: Vector3, side: Vector3): Attachment
	local up = side:Cross(along).Unit
	if up.Y < -0.01 then
		up = -up
	end
	local a = Instance.new("Attachment")
	a.Parent = parent
	a.WorldCFrame = CFrame.fromMatrix(position, along, up) * CFrame.Angles(math.pi / 2, 0, 0)
	return a
end
type Strand = {
	curve: { number },
	width: number,
	tex: string,
	repeats: number,
	speed: number,
	color: Color3,
	clear: { NumberSequenceKeypoint },
	glow: number,
	front: number,
	segments: number,
}
local function strand(parent: Instance, from: Attachment, to: Attachment, look: Strand)
	local b = Instance.new("Beam")
	b.Attachment0, b.Attachment1 = from, to
	b.CurveSize0, b.CurveSize1 = look.curve[1], look.curve[2]
	b.Width0, b.Width1, b.FaceCamera, b.Segments = look.width, look.width, false, look.segments
	b.Texture, b.TextureMode = look.tex, Enum.TextureMode.Stretch
	b.TextureLength, b.TextureSpeed = look.repeats, look.speed
	b.Color, b.Transparency = ColorSequence.new(look.color), NumberSequence.new(look.clear)
	b.LightInfluence, b.LightEmission, b.ZOffset = 1, look.glow, look.front
	b.Parent = parent
end
local SHEET = Color3.fromRGB(34, 132, 168)
for i, item in EDGE_FALLS do
	local k, width = item[1], item[2]
	local edge = Vector3.new(-RX * math.cos(k), 0, RY * math.sin(k))
	local out = Vector3.new(-math.cos(k) / RX, 0, math.sin(k) / RY).Unit
	local side = Vector3.new(-out.Z, 0, out.X)
	local strips = math.ceil(width / 20)
	local wide = width / strips
	local function sheet(across: number, layer: number, n: number)
		local foot = edge + side * across
		foot *= 1 / math.sqrt((foot.X / RX) ^ 2 + (foot.Z / RY) ^ 2)
		local anchor = block(`EDGE_FALL_{i}_{n}`, foot, Vector3.one)
		local lift = layer * 0.5
		local steep = (out * 0.33 - Vector3.yAxis).Unit
		local a = pin(anchor, foot - out * 18 + Vector3.new(0, 0.16 + lift * 0.1, 0), out, side)
		local b = pin(anchor, foot + out * (12 + lift) + Vector3.new(0, -11 + lift, 0), steep, side)
		local c = pin(
			anchor,
			foot + out * (18 + lift) - Vector3.new(0, 90 + layer * 6, 0),
			-Vector3.yAxis,
			side
		)
		local speed = varied:NextNumber(0.9, 1.12)
		local function pair(
			look: Strand,
			over: { NumberSequenceKeypoint },
			below: { NumberSequenceKeypoint }
		)
			look.curve, look.clear, look.repeats, look.segments = { 23, 8 }, over, 1, 24
			strand(anchor, a, b, look)
			look.curve, look.clear, look.repeats, look.segments = { 22, 22 }, below, 2, 14
			strand(anchor, b, c, look)
		end
		local look: Strand = {
			curve = {},
			width = wide * 1.05,
			tex = "",
			repeats = 1,
			speed = 0,
			color = SHEET,
			clear = {},
			glow = 0,
			front = -0.5,
			segments = 24,
		}
		if layer == 0 then
			pair(
				look,
				{ key(0, 1), key(0.14, 0.1), key(1, 0.08) },
				{ key(0, 0.08), key(0.45, 0.3), key(1, 1) }
			)
			look.tex, look.speed, look.color, look.glow, look.front =
				TEX.flow, 0.9 * speed, WHITE, 0.15, 0
			pair(
				look,
				{ key(0, 1), key(0.2, 0.55), key(0.55, 0.05), key(1, 0.05) },
				{ key(0, 0.05), key(0.5, 0.2), key(1, 1) }
			)
		else
			look.width = wide * 0.92
			look.tex, look.speed, look.color, look.glow, look.front =
				TEX.flow, 1.2 * speed, PALE, 0.15, 0.4
			pair(
				look,
				{ key(0, 1), key(0.5, 0.6), key(1, 0.45) },
				{ key(0, 0.45), key(0.6, 0.5), key(1, 1) }
			)
		end
	end
	for n = 1, strips do
		sheet((n - (strips + 1) / 2) * wide, 0, n)
		local low = edge + side * ((n - (strips + 1) / 2) * wide) + out * 11 - Vector3.new(0, 66, 0)
		mist(block(`EDGE_FALL_{i}_{n}_MIST`, low, Vector3.new(6, 2, 6)), 2, 20, 3)
	end
	-- a second layer over the joins
	for n = 1, strips - 1 do
		sheet((n - strips / 2) * wide, 1, strips + n)
	end
	-- the river quickens on its way to the edge
	local up = Vector3.new(0, 0.12, 0)
	ribbon(block(`CURRENT_{i}`, edge, Vector3.one), {
		{ pos = edge - out * 74 + up, side = side },
		{ pos = edge - out * 40 + up, side = side },
		{ pos = edge - out * 11 + up, side = side },
	}, {
		tex = TEX.flow,
		width = width * 0.72,
		repeats = { 1 },
		speed = 0.45,
		color = PALE,
		clear = { 1, 0.8, 0.5 },
		lift = 0,
		glow = 0.1,
	})
end

-- 5. Rapids: strands of foam of uneven length, so there is no straight edge
for i, item in RAPIDS do
	local yaw, width = math.rad(item[3]), item[4]
	local way = Vector3.new(-math.cos(yaw), 0, math.sin(yaw))
	local side = Vector3.new(-way.Z, 0, way.X)
	local middle = Vector3.new(-item[1], 0.14, item[2])
	local anchor = block(
		`RAPIDS_{i}`,
		middle + Vector3.new(0, 0.2, 0),
		Vector3.new(width * 0.7, 0.2, width * 0.5)
	)
	local count = math.ceil(width / 5)
	for n = 1, count do
		local at = middle
			+ side * ((n - (count + 1) / 2) * width * 0.9 / count)
			+ way * varied:NextNumber(-8, 8)
			+ Vector3.new(0, n % 3 * 0.03, 0)
		local half = varied:NextNumber(7, 17)
		strand(
			anchor,
			pin(anchor, at - way * half, way, side),
			pin(anchor, at + way * half, way, side),
			{
				curve = { 0, 0 },
				width = varied:NextNumber(4, 9),
				tex = TEX.foam,
				repeats = if half > 12 then 2 else 1,
				speed = varied:NextNumber(0.6, 1),
				color = WHITE,
				clear = { key(0, 1), key(0.4, 0.3), key(1, 1) },
				glow = 0.15,
				front = 0,
				segments = 4,
			}
		)
	end
	splash(anchor, 22, 8)
	bubbles(anchor, 3)
end

-- 6. Quiet life in the pool and under the wheel
splash(block("WHEEL_SPLASH", Vector3.new(-36, 0.2, -52), Vector3.new(9, 0.2, 9)), 26, 9)
for i, p in LIGHTS do
	local calm = block(`POOL_{i}`, Vector3.new(p[1], 0.15, p[2]), Vector3.new(20, 0.1, 20))
	rings(calm, 0.5, 5)
	local deep = block(`DEEP_{i}`, Vector3.new(p[1], -4.5, p[2]), Vector3.new(14, 0.2, 14))
	bubbles(deep, 1.6)
	local lamp = Instance.new("PointLight")
	lamp.Color = if i % 3 == 0 then Color3.fromRGB(90, 170, 255) else Color3.fromRGB(80, 245, 235)
	-- the one under the main fall is faint, or it colours the mist
	lamp.Brightness, lamp.Range, lamp.Shadows = if i == 1 then 0.35 else 1.1, 24, false
	lamp.Parent = deep
end

-- 7. The bed: pebbles, and light patterns that slide over them
for _, part in workspace:GetDescendants() do
	if part:IsA("MeshPart") and part.Name == "WATERPARK_WATER_RIVER_BED_V02" then
		topLayer(part, "Pebbles", TEX.bed, 14, 0, Color3.fromRGB(176, 190, 178), false)
		topLayer(part, "CausticA", TEX.caustic, 21, 0.05, Color3.fromRGB(235, 255, 250), false)
		topLayer(part, "CausticB", TEX.caustic, 34, 0.35, Color3.fromRGB(190, 250, 255), false)
		for order, name in { "Pebbles", "CausticA", "CausticB" } do
			(part:FindFirstChild(name) :: Texture).ZIndex = order
		end
	end
end

-- 8. Foam rings where stones and floating things break the surface
local stoneRay = RaycastParams.new()
stoneRay.FilterType = Enum.RaycastFilterType.Include
local stones: { Instance } = {}
local afloat: { BasePart } = {}
for _, part in workspace:GetDescendants() do
	if not part:IsA("BasePart") then
		continue
	end
	if string.find(part.Name, "ROCK_V02_BANKS") then
		table.insert(stones, part)
	end
	for _, name in { "INFLATABLE_TUBE_V01", "LILY_PAD_V01", "FLOATING_LOG_V01", "TARGET_RING_V01" } do
		if string.find(part.Name, name, 1, true) and string.find(part.Name, "_COL$") then
			table.insert(afloat, part)
		end
	end
end
stoneRay.FilterDescendantsInstances = stones
local STEP = 2.5
local wetStone: { [Vector2]: boolean } = {}
for x = -RX, RX, STEP do
	for z = -RY, RY, STEP do
		local hit = workspace:Raycast(Vector3.new(x, 6, z), Vector3.new(0, -5.7, 0), stoneRay)
		if hit then
			wetStone[Vector2.new(x, z)] = true
		end
	end
end
local ringCount = 0
for start in table.clone(wetStone) do
	if not wetStone[start] then
		continue
	end
	local sum, n, queue = Vector2.zero, 0, { start }
	wetStone[start] = nil
	while #queue > 0 do
		local at = table.remove(queue) :: Vector2
		sum += at
		n += 1
		for _, d in { Vector2.xAxis, -Vector2.xAxis, Vector2.yAxis, -Vector2.yAxis } do
			local near = at + d * STEP
			if wetStone[near] then
				wetStone[near] = nil
				table.insert(queue, near)
			end
		end
	end
	if n > 14 then -- part of the bank, not a stone in the river
		continue
	end
	local c = sum / n
	local ground = workspace:Raycast(Vector3.new(c.X, 30, c.Y), Vector3.new(0, -29.5, 0), stoneRay)
	if ground and ringCount < 90 then
		ringCount += 1
		local size = STEP * math.sqrt(n)
		rings(block("STONE_FOAM", Vector3.new(c.X, 0.14, c.Y), Vector3.one), 0.7, size * 1.5 + 4)
	end
end
for _, part in afloat do
	local size = math.max(part.Size.X, part.Size.Z)
	rings(
		block("FLOAT_RIPPLE", Vector3.new(part.Position.X, 0.14, part.Position.Z), Vector3.one),
		0.45,
		size + 5
	)
end

-- Gentle glow on the jetpack pad and the bubble blaster
local function glow(name: string, position: Vector3, color: Color3): BasePart
	local spot = block(name, position, Vector3.new(4, 0.2, 4))
	local light = Instance.new("PointLight")
	light.Color, light.Brightness, light.Range, light.Shadows = color, 0.9, 11, false
	light.Parent = spot
	return spot
end
glow("JETPACK_GLOW", Vector3.new(-167, 12.2, 18), Color3.fromRGB(235, 110, 240))
bubbles(glow("BLASTER_GLOW", Vector3.new(-164, 19.5, 83), Color3.fromRGB(110, 235, 255)), 3)

-- 9. Soft lamps under the island, so the hanging rock is not black
for i = 0, 7 do
	local outer = i % 2 == 0
	local far = if outer then 0.62 else 0.3
	local a = i * math.pi / 4
	local lamp = Instance.new("PointLight")
	lamp.Color = if i % 3 == 0 then Color3.fromRGB(255, 215, 150) else Color3.fromRGB(150, 225, 255)
	lamp.Brightness, lamp.Range, lamp.Shadows = 1.4, 60, false
	lamp.Parent = block(
		`UNDER_GLOW_{i}`,
		Vector3.new(RX * far * math.cos(a), if outer then -95 else -135, RY * far * math.sin(a)),
		Vector3.one
	)
end

root.Parent = workspace
game:GetService("SoundService").DefaultListenerLocation = Enum.ListenerLocation.Camera
print("Waterpark water effects built:", #root:GetChildren(), "pieces")
