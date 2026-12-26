--!strict
-- Puts the duel arena's blue looping slide and tube (ServerStorage.DuelKitImport) on the waterpark in place of its
-- straight and spiral slides. Run in Studio (Edit); safe to run again. Returns the ride paths for Config.Waterpark.Slides.
-- To undo: move the models in ServerStorage.WaterparkOldSlides back to WATERPARK_ISLAND_WATER_ACTIVITIES, delete
-- Waterpark.WATERPARK_ARENA_SLIDES, and put back the old Config.Waterpark.Slides (git).
local ORIGIN = require(game.ReplicatedStorage.Shared.Config).Waterpark.Origin :: Vector3
local SCALE = 0.8 -- the arena's chute then has the park's own width
local BLUE, DEEP, DARK =
	Color3.fromHex("#2B9BF5"), Color3.fromHex("#1A70D8"), Color3.fromHex("#0A2350")
local WOOD, WOOD_DARK, STONE =
	Color3.fromHex("#AD7140"), Color3.fromHex("#8B5E3C"), Color3.fromHex("#878E9B")
local COLORS: { [string]: Color3 } = {
	SlideBlue = BLUE,
	DeepBlue = DEEP,
	DarkBlue = DARK,
	Metal = Color3.fromHex("#737E90"),
	Wood = WOOD,
	WoodDark = WOOD_DARK,
	StoneDark = STONE,
	TEAM = STONE,
}
local TEX_FLOW = "rbxassetid://138598687635285"
local BEAT = 0.5

-- The chute floors as measured in the arena (assets/duel_arena/manifest.json), in Roblox axes
local function path(list: { { number } }): { Vector3 }
	local out = {}
	for i, q in list do
		out[i] = Vector3.new(-q[1], q[3], q[2])
	end
	return out
end
-- stylua: ignore
local LOOP = path({ {-114.47,63.2,43.4},{-106.89,61.17,42.79},{-99.54,58.51,42},{-92.73,54.71,40.91},{-86.38,50.26,39.63},{-84.86,43.78,37.68},{-91.33,41.16,35.82},{-98.58,43.94,34.59},{-106.15,44.97,33.24},{-112.13,40.59,31.64},{-111.32,33.47,29.83},{-104.91,29.68,28.09},{-97.5,31.12,26.65},{-90.79,35.04,25.42},{-84.02,38.86,24.23},{-79.28,44.86,22.97},{-79.45,52.36,21.59},{-84.85,57.59,20.18},{-92.37,57.78,18.75},{-97.81,52.65,17.16},{-97.06,45.52,14.98},{-91,42.44,11.57},{-84.43,41.25,7.42},{-78.34,39.23,2.88},{-72.9,36,-1.8} })
-- stylua: ignore
local TUBE = path({ {-139.53,46.74,24},{-133.79,45.63,23.26},{-128.12,44.37,22.31},{-122.8,42.5,20.61},{-117.79,40.3,18.41},{-112.93,38.26,15.79},{-108.3,36.37,12.67},{-103.59,34.74,9.52},{-98.77,33.68,6.3},{-93.44,32.53,4.18},{-87.69,31.3,4.17},{-83.44,27.62,3.91},{-81.98,21.96,3.2} })

local FRONT = Vector3.new(-0.882, 0, -0.472).Unit -- the way the tower's front gate faces
local SIDE = Vector3.new(FRONT.Z, 0, -FRONT.X) -- and the gate the old spiral left from
local TOWER = Vector3.new(140, 36.25, 70) -- middle of its top deck

local park = workspace:FindFirstChild("Waterpark") :: any
local effects = park:FindFirstChild("WATERPARK_EFFECTS", true)
local kit = (game:GetService("ServerStorage") :: any).DuelKitImport
local store = game:GetService("ServerStorage"):FindFirstChild("WaterparkOldSlides")
if not store then
	store = Instance.new("Folder")
	store.Name = "WaterparkOldSlides"
	store.Parent = game:GetService("ServerStorage")
end
for _, item in park:GetDescendants() do
	if
		item:IsA("Model")
		and (
			item.Name:find("^WATERPARK_SLIDE_STRAIGHT_V01")
			or item.Name:find("^WATERPARK_SLIDE_SPIRAL_OPEN_V01")
		)
	then
		item.Parent = store
	end
end
local old = park:FindFirstChild("WATERPARK_ARENA_SLIDES")
if old then
	old:Destroy()
end
local home = Instance.new("Model")
home.Name = "WATERPARK_ARENA_SLIDES"
home.ModelStreamingMode = Enum.ModelStreamingMode.Persistent

local function block(name: string, size: Vector3, at: CFrame, color: Color3, solid: boolean): Part
	local p = Instance.new("Part")
	p.Name, p.Size, p.CFrame, p.Color = name, size, at, color
	p.Material, p.Anchored, p.CanCollide, p.CanTouch =
		Enum.Material.SmoothPlastic, true, solid, false
	p.TopSurface, p.BottomSurface = Enum.SurfaceType.Smooth, Enum.SurfaceType.Smooth
	p.Parent = home
	return p
end
-- a square bar between two points
local function bar(
	name: string,
	a: Vector3,
	b: Vector3,
	thick: number,
	color: Color3,
	solid: boolean
): Part
	return block(
		name,
		Vector3.new(thick, thick, (b - a).Magnitude),
		CFrame.lookAt((a + b) / 2, b),
		color,
		solid
	)
end

-- One arena module: every mesh whose name starts with it. centres are from the manifest (x, y, z in Blender).
local function module(
	name: string,
	base: CFrame,
	size: Vector3,
	centres: { [string]: { number } },
	label: string
)
	for _, mesh in kit:GetDescendants() do
		local c = mesh:IsA("MeshPart") and centres[mesh.Name]
		if c then
			local p = mesh:Clone()
			p:ClearAllChildren()
			local look = mesh.Name:match("__(.+)$") :: string
			local solid = name:sub(-4) == "_COL"
			p.Size = mesh.Size * size
			p.CFrame = base * CFrame.new(Vector3.new(-c[1], c[3], c[2]) * size)
			p.Anchored, p.CanTouch, p.CanCollide, p.CanQuery = true, false, solid, solid
			p.Material = Enum.Material.SmoothPlastic
			p.Color = COLORS[look] or STONE
			p.Transparency = if solid then 1 else 0
			p.CastShadow = not solid
			p.DoubleSided = name:find("^SLIDE_") ~= nil
			p.Name = if solid then label .. "_COL" else label .. "__" .. look
			p.Parent = home
		end
	end
end

type Ride = { points: { Vector3 }, base: CFrame }
-- Moves a measured path so its point `from` lands on `to`, turned by `yaw`. foot is the module's own zero.
local function fit(
	points: { Vector3 },
	from: Vector3,
	to: Vector3,
	yaw: number,
	foot: Vector3
): Ride
	local turn = CFrame.Angles(0, yaw, 0)
	local out = {}
	for i, q in points do
		out[i] = to + turn * ((q - from) * SCALE)
	end
	return { points = out, base = CFrame.new(ORIGIN + to + turn * ((foot - from) * SCALE)) * turn }
end
local function heading(way: Vector3): number
	return math.atan2(-way.X, -way.Z)
end

local gate = TOWER + FRONT * 7.4 + Vector3.new(0, 0.17, 0)
local loop =
	fit(LOOP, LOOP[1], gate, heading(FRONT) - heading(LOOP[2] - LOOP[1]), Vector3.new(72.9, -3, 36))
local tube = fit(TUBE, TUBE[#TUBE], Vector3.new(90, 2.3, 77), 0, Vector3.new(81.976, -3, 21.959))
local EVEN = Vector3.one * SCALE
module("SLIDE_OPEN_BLUE", loop.base, EVEN, {
	SLIDE_OPEN_BLUE__SlideBlue = { -19.003, 10.284, 25.717 },
	SLIDE_OPEN_BLUE__DeepBlue = { 2.376, -1.621, 3.395 },
}, "WATERPARK_SLIDE_LOOP_V01")
module("SLIDE_OPEN_BLUE_COL", loop.base, EVEN, {
	SLIDE_OPEN_BLUE_COL__Stone = { -18.673, 10.238, 25.908 },
}, "WATERPARK_SLIDE_LOOP_V01")
module("SLIDE_TUBE_BLUE", tube.base, EVEN, {
	SLIDE_TUBE_BLUE__SlideBlue = { -25.072, 12.727, 20.29 },
	SLIDE_TUBE_BLUE__DeepBlue = { -25.826, 13.827, 21.554 },
	SLIDE_TUBE_BLUE__DarkBlue = { -1.295, 5.993, 11.713 },
	SLIDE_TUBE_BLUE__Metal = { -0.116, 0.386, 18.164 },
}, "WATERPARK_SLIDE_TUBE_V01")
module("SLIDE_TUBE_BLUE_COL", tube.base, EVEN, {
	SLIDE_TUBE_BLUE_COL__Stone = { -26.456, 13.771, 21.549 },
}, "WATERPARK_SLIDE_TUBE_V01")

-- Ground under a place, measured from the origin
local ground = RaycastParams.new()
ground.FilterType = Enum.RaycastFilterType.Include
ground.IgnoreWater = true
local land = {}
for _, p in park:GetDescendants() do
	if p:IsA("BasePart") and p.Name:find("^WATERPARK_ENV_ISLAND_BASE") then
		table.insert(land, p)
	end
end
ground.FilterDescendantsInstances = land
local function floorAt(at: Vector3): number
	local hit =
		workspace:Raycast(ORIGIN + Vector3.new(at.X, 20, at.Z), Vector3.new(0, -60, 0), ground)
	return if hit then hit.Position.Y - ORIGIN.Y else -11
end

-- A rail: posts, a top bar and a middle bar, and one thin wall to stop people
local function rail(a: Vector3, b: Vector3)
	a, b = ORIGIN + a, ORIGIN + b
	local count = math.max(math.round((b - a).Magnitude / 3), 1)
	for i = 0, count do
		local at = a:Lerp(b, i / count)
		bar("Rail", at, at + Vector3.yAxis * 4.2, 0.5, WOOD, false)
	end
	for _, y in { 2.1, 4.1 } do
		bar("Rail", a + Vector3.yAxis * y, b + Vector3.yAxis * y, 0.5, WOOD_DARK, false)
	end
	local wall = block(
		"RailWall",
		Vector3.new(0.6, 4.4, (b - a).Magnitude),
		CFrame.lookAt((a + b) / 2, b) + Vector3.yAxis * 2.2,
		WOOD,
		true
	)
	wall.Transparency, wall.CastShadow = 1, false
end
-- the spiral's gate is closed now
rail(TOWER + SIDE * 8 + FRONT * 1.1, TOWER + SIDE * 8 - FRONT * 7.4)

-- The tube's landing, then stairs down to the lawn, in line with its mouth
local start = tube.points[1]
local back = ((start - tube.points[2]) * Vector3.new(1, 0, 1)).Unit
local across = Vector3.new(-back.Z, 0, back.X)
local deckTop = start.Y - 0.1
local deck = Vector3.new(start.X, deckTop, start.Z) + back * 3.6
block(
	"Landing",
	Vector3.new(9, 1, 8),
	CFrame.lookAlong(ORIGIN + deck - Vector3.yAxis * 0.5, back),
	WOOD,
	true
)
for _, s in { -1, 1 } do
	rail(deck + across * s * 4.2 - back * 3.6, deck + across * s * 4.2 + back * 3.8)
end
local function post(at: Vector3, top: number, thick: number)
	local low = floorAt(at)
	bar(
		"Post",
		ORIGIN + Vector3.new(at.X, low - 1, at.Z),
		ORIGIN + Vector3.new(at.X, top, at.Z),
		thick,
		WOOD,
		true
	)
	block(
		"PostFoot",
		Vector3.new(thick * 2, 1.6, thick * 2),
		CFrame.new(ORIGIN + Vector3.new(at.X, low + 0.4, at.Z)),
		STONE,
		true
	)
end
for _, s in { -1, 1 } do
	for _, t in { -3, 3 } do
		post(deck + across * s * 3.6 + back * t, deckTop - 1, 1.2)
	end
end
local high = deck + back * 4
local lawn = floorAt(high + back * 20)
local rise = deckTop - lawn
local run = rise / math.tan(math.rad(36))
local low = Vector3.new(high.X, lawn, high.Z) + back * run
local stairAt = CFrame.lookAlong(ORIGIN + low, back) -- its way up is +Z
local stairSize = Vector3.new(1, rise / 6, run / 10)
module("STAIR", stairAt, stairSize, {
	STAIR__TEAM = { 0, 5, 2.4 },
	STAIR__Wood = { 0, 4.9, 4.962 },
	STAIR__StoneDark = { 0, 4.9, 2.75 },
	STAIR__WoodDark = { 0, 5, 5.1 },
}, "WATERPARK_TUBE_STAIR_V01")
module(
	"STAIR_COL",
	stairAt,
	stairSize,
	{ STAIR_COL__Stone = { 0, 5, 2.5 } },
	"WATERPARK_TUBE_STAIR_V01"
)

-- Posts beside the chutes with an arm under them, where no other stretch of slide, stair or deck is in the way
local everything = {}
for _, ride in { loop, tube } do
	for _, q in ride.points do
		table.insert(everything, q)
	end
end
local tower = OverlapParams.new()
tower.FilterType = Enum.RaycastFilterType.Include
tower.FilterDescendantsInstances =
	{ park:FindFirstChild("WATERPARK_SLIDE_TOWER_DUAL_V01_COL", true) }
local posts = 0
for _, ride in { { loop.points, 5.2 }, { tube.points, 5.9 } } :: { { any } } do
	local points, off = ride[1] :: { Vector3 }, ride[2] :: number
	local last = 0
	for i = 3, #points - 1 do
		if i - last < 3 then
			continue
		end
		local way = ((points[i + 1] - points[i - 1]) * Vector3.new(1, 0, 1)).Unit
		local right = Vector3.new(-way.Z, 0, way.X)
		for _, s in { 1, -1 } do
			local at = points[i] + right * s * off
			local top = points[i].Y - 1.1
			local free = floorAt(at) > -8 and top - floorAt(at) > 3
			for _, q in everything do
				local flat = ((q - at) * Vector3.new(1, 0, 1)).Magnitude
				if q ~= points[i] and flat < off - 0.4 and q.Y < top + 6 then
					free = false
				end
			end
			if
				free
				and #workspace:GetPartBoundsInBox(
						CFrame.new(ORIGIN + Vector3.new(at.X, 5, at.Z)),
						Vector3.one * 0.1,
						tower
					)
					> 0
			then
				local ray = RaycastParams.new()
				ray.FilterType, ray.FilterDescendantsInstances =
					Enum.RaycastFilterType.Include, tower.FilterDescendantsInstances
				free = workspace:Spherecast(
					ORIGIN + Vector3.new(at.X, top, at.Z),
					1.5,
					Vector3.new(0, 3 - top, 0),
					ray
				) == nil
			end
			if free then
				post(at, top + 0.6, 1.4)
				bar(
					"Arm",
					ORIGIN + Vector3.new(at.X, top, at.Z),
					ORIGIN + Vector3.new(points[i].X, top, points[i].Z),
					1,
					WOOD_DARK,
					false
				)
				posts += 1
				last = i
				break
			end
		end
	end
end
home.Parent = park
for _, p in home:GetChildren() do
	if p:IsA("MeshPart") and p.Name:find("^WATERPARK_SLIDE_.*_COL$") then
		-- only sticks once the part is in the place; the default shape puts a lid on the chute
		p.CollisionFidelity = Enum.CollisionFidelity.PreciseConvexDecomposition
		p.CustomPhysicalProperties = PhysicalProperties.new(1, 0, 0, 100, 1) -- slippery, so seams do not catch riders
	end
end

-- Water on the slides: the same speeds the riders get, one picture per beat
local Water = require(game.ReplicatedStorage.Shared.Config).Waterpark
local function flow(anchor: BasePart, line: { Vector3 }, wide: number)
	for _, child in anchor:GetChildren() do
		if child:IsA("Beam") or child:IsA("Attachment") then
			child:Destroy()
		end
	end
	anchor.Position = ORIGIN + line[1]
	local when, pace = { 0 }, {}
	for i = 1, #line do
		pace[i] = math.min(
			math.sqrt(
				Water.SlideStart ^ 2 + 2 * Water.SlidePull * math.max(line[1].Y - line[i].Y, 0)
			),
			Water.SlideTop
		)
		if i > 1 then
			when[i] = when[i - 1] + (line[i] - line[i - 1]).Magnitude * 2 / (pace[i] + pace[i - 1])
		end
	end
	local beats = math.max(math.round(when[#line] / BEAT), 1)
	local beat = when[#line] / beats
	for _, look in
		{
			{
				tex = "",
				speed = 0,
				color = Color3.fromRGB(40, 158, 196),
				lift = 0.35,
				clear = 0.35,
				first = 0.35,
			},
			{
				tex = TEX_FLOW,
				speed = 1,
				color = Color3.new(1, 1, 1),
				lift = 0.5,
				clear = 0.1,
				first = 0.5,
			},
		}
	do
		local i, before, beforeGo = 1, nil :: Attachment?, 0
		for n = 0, beats do
			while i < #line - 1 and when[i + 1] < n * beat do
				i += 1
			end
			local t = math.clamp((n * beat - when[i]) / (when[i + 1] - when[i]), 0, 1)
			local along = (line[math.min(i + 2, #line)] - line[math.max(i - 1, 1)]).Unit
			local speed = pace[i] + (pace[i + 1] - pace[i]) * t
			local side = Vector3.new(-along.Z, 0, along.X).Unit
			local up = side:Cross(along).Unit
			up = if up.Y < 0 then -up else up
			local pin = Instance.new("Attachment")
			pin.Parent = anchor
			pin.WorldCFrame = CFrame.fromMatrix(
				ORIGIN + line[i]:Lerp(line[i + 1], t) + up * look.lift,
				along,
				up
			) * CFrame.Angles(math.pi / 2, 0, 0)
			if before then
				local b = Instance.new("Beam")
				b.Attachment0, b.Attachment1 = before, pin
				b.CurveSize0, b.CurveSize1 = beforeGo * beat / 3, speed * beat / 3
				b.Width0, b.Width1, b.FaceCamera, b.Segments = wide, wide, false, 16
				b.Texture, b.TextureMode, b.TextureLength = look.tex, Enum.TextureMode.Stretch, 1
				b.TextureSpeed, b.Color = look.speed / beat, ColorSequence.new(look.color)
				b.LightInfluence, b.LightEmission, b.ZOffset = 1, 0.2, look.lift / 4
				b.Transparency =
					NumberSequence.new(if n == 1 then look.first else look.clear, look.clear)
				b.Parent = anchor
			end
			before, beforeGo = pin, speed
		end
	end
end
flow(effects:FindFirstChild("SLIDE_SPIRAL", true), loop.points, 4)
flow(effects:FindFirstChild("SLIDE_STRAIGHT", true), tube.points, 3.2)
local bends = { 6, 11, 17, 21 }
for name, ride in { SLIDE_SPIRAL = loop, SLIDE_STRAIGHT = tube } :: { [string]: Ride } do
	local line = ride.points
	local out = ((line[#line] - line[#line - 1]) * Vector3.new(1, 0, 1)).Unit
	for _, p in effects:GetDescendants() do
		if p.Name == name .. "_EXIT" then
			p.Position = ORIGIN + Vector3.new(line[#line].X, 0.2, line[#line].Z) + out * 4
		elseif p.Name == name .. "_BEND" then
			local at = if ride == loop then line[table.remove(bends) :: number] else line[#line] -- the tube hides its bends
			p.Position = ORIGIN + at + Vector3.yAxis * 0.8
		end
	end
end

local text = {}
for _, ride in { loop, tube } do
	local rows = {}
	for _, q in ride.points do
		table.insert(rows, ("Vector3.new(%.1f, %.1f, %.1f),"):format(q.X, q.Y + 0.1, q.Z))
	end
	table.insert(text, "{\n" .. table.concat(rows, "\n") .. "\n},")
end
return `{posts} posts, stairs {rise // 1} up over {run // 1}, foot {low}\n`
	.. table.concat(text, "\n")
