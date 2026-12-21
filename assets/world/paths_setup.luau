--!strict
-- Lays each arena's brick paths, generator plaza, ponds and bridges from
-- Config.World. Run in Studio in Edit mode (command bar), with Rojo connected,
-- after studio_setup.luau and scenery_setup.luau, with
-- assets/world/paths/PathKit.fbx imported (in Workspace or ServerStorage). Safe
-- to run again: it rebuilds each arena's Paths folder.

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")

-- A clone, so a rerun sees the current Config and not Studio's require cache.
local configCopy = ReplicatedStorage.Shared.Config:Clone()
configCopy.Name = "ConfigForPathBuild"
configCopy.Parent = ReplicatedStorage.Shared
local Config = require(configCopy)
local World = Config.World
local Paths, Ponds = World.Paths, World.Ponds

local kit = assert(
	workspace:FindFirstChild(Paths.KitName) or ServerStorage:FindFirstChild(Paths.KitName),
	"import assets/world/paths/PathKit.fbx first"
)
kit.Parent = ServerStorage

local random = Random.new(Paths.Seed)
local UP = Vector3.yAxis

local function pick(colors: { Color3 }): Color3
	return colors[random:NextInteger(1, #colors)]
end

local function finish(part: BasePart, parent: Instance, color: Color3)
	part.Color = color
	part.Material = Enum.Material.SmoothPlastic
	part.Anchored = true
	part.CanCollide = false
	part.CanTouch = false
	part.CanQuery = false
	part.CastShadow = false
	part.Parent = parent
end

-- A kit piece `size` studs along the axes of `at`, however the importer turned
-- the mesh.
local function piece(
	parent: Instance,
	name: string,
	size: Vector3,
	at: CFrame,
	color: Color3
): MeshPart
	local source = assert(kit:FindFirstChild(name, true), `PathKit has no {name}`) :: MeshPart
	local turn = source.CFrame.Rotation
	local own = turn:Inverse():VectorToWorldSpace(size)
	local part = source:Clone()
	part.Size = Vector3.new(math.abs(own.X), math.abs(own.Y), math.abs(own.Z))
	part.CFrame = at * turn
	part.TextureID = ""
	finish(part, parent, color)
	return part
end

local function block(parent: Instance, size: Vector3, at: CFrame, color: Color3): Part
	local part = Instance.new("Part")
	part.Size = size
	part.CFrame = at
	finish(part, parent, color)
	return part
end

local function disc(
	parent: Instance,
	centre: Vector3,
	radius: number,
	height: number,
	color: Color3
): Part
	local part = block(
		parent,
		Vector3.new(height, radius * 2, radius * 2),
		CFrame.new(centre) * CFrame.Angles(0, 0, math.pi / 2),
		color
	)
	part.Shape = Enum.PartType.Cylinder
	return part
end

local function model(name: string, parent: Instance): Model
	local result = Instance.new("Model")
	result.Name = name
	result.Parent = parent
	return result
end

local function spin(): CFrame
	return CFrame.Angles(0, random:NextNumber(0, 2 * math.pi), 0)
end

-- A leaf node: grass or leaves, sometimes with flowers or a pebble.
local function plant(parent: Instance, at: Vector3)
	local size = random:NextNumber(3.5, 6)
	local name = if random:NextNumber() < 0.5 then "GrassTuft" else "LeafClump"
	local tall = if name == "GrassTuft" then size * 0.8 else size * 0.45
	piece(
		parent,
		name,
		Vector3.new(size, tall, size),
		CFrame.new(at + UP * tall / 2) * spin(),
		pick(Paths.LeafColors)
	)
	if random:NextNumber() < Paths.BloomChance then
		local color = pick(Paths.FlowerColors)
		for _ = 1, random:NextInteger(2, 3) do
			local spot = at
				+ Vector3.new(random:NextNumber(-2.5, 2.5), tall, random:NextNumber(-2.5, 2.5))
			local head = CFrame.new(spot) * spin()
			piece(parent, "FlowerPetals", Vector3.new(2.2, 0.5, 2.2), head, color)
			piece(
				parent,
				"FlowerHeart",
				Vector3.new(0.8, 0.6, 0.8),
				head + UP * 0.2,
				Paths.FlowerColors[4]
			)
		end
	end
end

local function mushroom(parent: Instance, at: Vector3)
	local size = random:NextNumber(2.5, 4.5)
	piece(
		parent,
		"MushroomStem",
		Vector3.new(size * 0.4, size * 0.7, size * 0.4),
		CFrame.new(at + UP * size * 0.35),
		Paths.FlowerColors[1]
	)
	piece(
		parent,
		"MushroomCap",
		Vector3.new(size, size * 0.6, size),
		CFrame.new(at + UP * size * 0.85),
		Color3.fromRGB(232, 72, 64)
	)
end

local function brick(parent: Instance, at: CFrame, width: number, length: number)
	local sink = random:NextNumber(0, 0.18)
	-- Each a shade and a touch of turn apart, so they read as laid by hand.
	local shade = random:NextNumber(0.9, 1.07)
	local color = pick(Paths.BrickColors)
	local part = piece(
		parent,
		"Brick",
		Vector3.new(width, Paths.BrickHeight, length),
		(at + UP * (Paths.BrickTop - Paths.BrickHeight / 2 - sink))
			* CFrame.Angles(0, math.rad(random:NextNumber(-2.5, 2.5)), 0),
		Color3.new(
			math.min(color.R * shade, 1),
			math.min(color.G * shade, 1),
			math.min(color.B * shade, 1)
		)
	)
	part.Material = Paths.BrickMaterial
end

-- One straight stretch: a mortar bed, rows of bricks (every other row starting
-- half a brick along) and leaf nodes down the sides named in `edges` (-1, 1).
local function stretch(parent: Instance, from: Vector3, to: Vector3, edges: { number })
	local length = (to - from).Magnitude
	local face = CFrame.lookAt(from, to)
	local along, across = face.LookVector, face.RightVector
	block(parent, Vector3.new(Paths.Width, 0.3, length), face + along * length / 2, Paths.BedColor)

	local rowWidth = Paths.Width / Paths.Rows
	local step = length / math.max(1, math.round(length / Paths.BrickLength))
	for row = 1, Paths.Rows do
		local side = across * ((row - 0.5) * rowWidth - Paths.Width / 2)
		local start = 0
		while start < length - 0.01 do
			local first = if start == 0 and row % 2 == 0 then step / 2 else step
			local stop = math.min(length, start + first)
			brick(
				parent,
				face + side + along * (start + stop) / 2,
				rowWidth - Paths.Gap,
				stop - start - Paths.Gap
			)
			start = stop
		end
	end
	for _, side in edges do
		for distance = Paths.EdgeSpacing / 2, length, Paths.EdgeSpacing do
			local out = Paths.Width / 2 + random:NextNumber(0.5, 2)
			plant(parent, from + along * distance + across * side * out)
		end
	end
end

for arena in World.ArenaBearingsDegrees do
	local folder =
		assert(workspace.World:FindFirstChild(`Arena{arena}`), "run studio_setup.luau first")
	local old = folder:FindFirstChild("Paths")
	if old then
		old:Destroy()
	end
	local paths = Instance.new("Folder")
	paths.Name = "Paths"

	local point = (folder :: any).GeneratorPoints.GeneratorPoint :: BasePart
	local centre = point.Position - UP * World.GeneratorPointHeight
	local sockets = (folder :: any).PlotSockets:GetChildren() :: { BasePart }
	local bearings: { number } = {}
	local radius = 0
	for _, socket in sockets do
		local offset = socket.Position - centre
		table.insert(bearings, math.atan2(-offset.Z, offset.X))
		radius = Vector2.new(offset.X, offset.Z).Magnitude
	end
	table.sort(bearings)

	local function around(r: number, angle: number): Vector3
		return centre + Vector3.new(math.cos(angle), 0, -math.sin(angle)) * r
	end
	local road = radius - World.SocketSize.Z / 2 - Paths.GateGap - Paths.Width / 2

	-- The road is laid as true circles, one per row of bricks, so it never
	-- breaks at a bend.
	local ringModel = model("Road", paths)
	local segments = 128
	for index = 1, segments do
		local a = (index - 1) / segments * 2 * math.pi
		local b = index / segments * 2 * math.pi
		local from, to = around(road, a), around(road, b)
		-- Long enough for the outer corners of neighbours to meet.
		local length = (to - from).Magnitude + Paths.Width * math.tan(math.pi / segments) + 0.2
		block(
			ringModel,
			Vector3.new(Paths.Width, 0.3, length),
			CFrame.lookAt((from + to) / 2, to),
			Paths.BedColor
		)
	end
	local rowWidth = Paths.Width / Paths.Rows
	for row = 1, Paths.Rows do
		local r = road - Paths.Width / 2 + (row - 0.5) * rowWidth
		local count = math.floor(2 * math.pi * r / Paths.BrickLength)
		for index = 1, count do
			local angle = (index + (row % 2) / 2) / count * 2 * math.pi
			local at = CFrame.lookAt(around(r, angle), around(r, angle + 0.01))
			brick(ringModel, at, rowWidth - Paths.Gap, 2 * math.pi * r / count - Paths.Gap)
		end
	end
	for _, side in { -1, 1 } do
		local count = math.floor(2 * math.pi * road / Paths.EdgeSpacing)
		for index = 1, count do
			local angle = index / count * 2 * math.pi
			local clear = true
			for _, bearing in bearings do
				local gap = math.abs((angle - bearing + math.pi) % (2 * math.pi) - math.pi) * road
				-- Gates open on the outside; spokes join on the inside.
				clear = clear and gap > Paths.Width / 2 + 4
			end
			if clear then
				plant(
					ringModel,
					around(road + side * (Paths.Width / 2 + random:NextNumber(0.5, 2)), angle)
				)
			end
		end
	end
	for index, bearing in bearings do
		stretch(
			model(`Spoke{index}`, paths),
			around(Paths.PlazaOuter - 0.5, bearing),
			around(road - Paths.Width / 2 + 0.3, bearing),
			{ -1, 1 }
		)
	end

	-- The plaza: rings of bricks, a compass star and a leafy rim.
	local plaza = model("Plaza", paths)
	disc(plaza, centre, Paths.PlazaOuter, 0.3, Paths.BedColor)
	local depth = Paths.Width / Paths.Rows
	local r = Paths.PlazaInner + depth / 2
	while r < Paths.PlazaOuter do
		local count = math.floor(2 * math.pi * r / Paths.BrickLength)
		for index = 1, count do
			local angle = index / count * 2 * math.pi
			local at = CFrame.lookAt(around(r, angle), around(r, angle + 0.01))
			brick(plaza, at, depth - Paths.Gap, 2 * math.pi * r / count - Paths.Gap)
		end
		r += depth
	end
	for index = 0, 7 do
		local angle = bearings[1] + (index + 0.5) * math.pi / 4
		local middle = around(Paths.PlazaInner + Paths.StarLength / 2, angle) + UP * Paths.BrickTop
		-- A ray's long axis is its X, pointing outwards.
		local out = (middle - centre - UP * Paths.BrickTop).Unit
		local at = CFrame.fromMatrix(middle, out, UP)
		piece(
			plaza,
			"StarRay",
			Vector3.new(Paths.StarLength, 0.4, Paths.StarWidth),
			at,
			Paths.StarColor
		)
	end
	for index = 1, 72 do
		local angle = index / 72 * 2 * math.pi
		local clear = true
		for _, bearing in bearings do
			local gap = math.abs((angle - bearing + math.pi) % (2 * math.pi) - math.pi)
			clear = clear and gap * Paths.PlazaOuter > Paths.Width / 2 + 3
		end
		if clear then
			plant(plaza, around(Paths.PlazaOuter + 2, angle))
		end
	end

	-- The island's own edge ponds (Workspace.Scenery.Pools, built by
	-- scenery_setup.luau) get a bridge and planting. Nothing goes between the paths.
	local number = 0
	for _, pool in (workspace :: any).Scenery.Pools:GetChildren() do
		local foam = pool:FindFirstChild("Foam") :: BasePart?
		local ripples = pool:FindFirstChild("Ripples") :: BasePart?
		if not foam or not ripples then
			continue
		end
		local flat = Vector3.new(1, 0, 1)
		if
			math.abs(foam.Position.Y - centre.Y) > 6
			or ((foam.Position - centre) * flat).Magnitude > 900
		then
			continue
		end
		number += 1
		local pond = model(`Pond{number}`, paths)
		local middle = Vector3.new(ripples.Position.X, centre.Y, ripples.Position.Z)
		local surface = ripples.Position.Y
		local R = ripples.Size.X
		local outward = ((foam.Position - middle) * flat).Unit
		-- The bridge crosses from side to side, clear of the spill.
		local along = outward:Cross(UP)
		local across = outward
		local reach = R + Ponds.BridgeOverhang

		-- Rocks where the bridge lands make way for it.
		for _, rock in pool:GetChildren() do
			if rock:IsA("MeshPart") then
				local offset = (rock.Position - middle) * flat
				if
					math.abs(offset:Dot(across)) < Ponds.BridgeWidth / 2 + rock.Size.X / 2
					and math.abs(offset:Dot(along)) > R * 0.6
				then
					rock:Destroy()
				end
			end
		end

		local FishConfig = Ponds.Fish
		for _ = 1, Ponds.Pebbles do
			local a, out =
				random:NextNumber(0, 2 * math.pi), math.sqrt(random:NextNumber()) * R * 0.75
			local size = random:NextNumber(1.5, 3.5)
			local spot = middle + Vector3.new(math.cos(a), 0, math.sin(a)) * out + UP * 0.6
			piece(
				pond,
				"Rock",
				Vector3.new(size, size * 0.25, size * 0.8),
				CFrame.new(spot) * spin(),
				Ponds.PebbleColor
			)
		end
		local template =
			assert(ServerStorage:FindFirstChild(FishConfig.TemplateName), "import Fish.fbx first")
		local source = assert(template:FindFirstChildWhichIsA("MeshPart", true), "Fish has no mesh")
		for _ = 1, FishConfig.PerPond do
			local length = random:NextNumber(FishConfig.Length.X, FishConfig.Length.Y)
			local fish = source:Clone()
			fish.Size = Vector3.new(length, length * 0.24, length * 0.55)
			local a = random:NextNumber(0, 2 * math.pi)
			local swim = UP * (surface - centre.Y - 0.75)
			local spot = middle + swim + Vector3.new(math.cos(a), 0, math.sin(a)) * R * 0.4
			fish.CFrame = CFrame.new(spot) * spin()
			fish.TextureID = ""
			finish(fish, pond, pick(FishConfig.Colors))
			fish:SetAttribute(FishConfig.CentreAttribute, middle + swim)
			fish:SetAttribute(FishConfig.RadiusAttribute, R)
			fish:SetAttribute(FishConfig.SurfaceAttribute, surface)
			CollectionService:AddTag(fish, FishConfig.Tag)
		end

		for _ = 1, Ponds.LilyPads do
			local a, out = random:NextNumber(0, 2 * math.pi), random:NextNumber(0.3, 0.7) * R
			local spot = middle + Vector3.new(math.cos(a), 0, math.sin(a)) * out
			spot += UP * (surface - centre.Y + 0.1)
			local size = random:NextNumber(5, 8)
			piece(
				pond,
				"LilyPad",
				Vector3.new(size, 0.3, size),
				CFrame.new(spot) * spin(),
				pick(Paths.LeafColors)
			)
			if random:NextNumber() < 0.4 then
				piece(
					pond,
					"FlowerPetals",
					Vector3.new(3.5, 1, 3.5),
					CFrame.new(spot + UP * 0.6),
					Paths.FlowerColors[2]
				)
			end
		end
		for bank = 1, Ponds.Plants do
			local a = bank / Ponds.Plants * 2 * math.pi
			local out = Vector3.new(math.cos(a), 0, math.sin(a))
			-- Not over the cliff, nor where the bridge lands.
			local onBridge = math.abs(out:Dot(across)) * R < Ponds.BridgeWidth
			if out:Dot(outward) < 0.35 and not onBridge then
				local spot = middle + out * (R + random:NextNumber(9, 18))
				if bank % 6 == 0 then
					mushroom(pond, spot)
				elseif bank % 11 == 0 then
					piece(
						pond,
						"Log",
						Vector3.new(14, 4, 4),
						CFrame.new(spot + UP * 1.8) * spin(),
						Ponds.WoodColor
					)
				else
					plant(pond, spot)
				end
			end
		end

		local function deck(t: number): Vector3 -- t from -1 to 1 along the bridge
			return middle + along * t * reach + UP * (0.7 + Ponds.BridgeRise * (1 - t * t))
		end
		for plank = 1, Ponds.Planks do
			local a, b = (plank - 1) / Ponds.Planks * 2 - 1, plank / Ponds.Planks * 2 - 1
			local from, to = deck(a), deck(b)
			local at = CFrame.lookAt((from + to) / 2, to)
			local length = (to - from).Magnitude
			local color = if plank % 3 == 0 then Ponds.PaintColor else Ponds.WoodColor
			piece(pond, "Plank", Vector3.new(Ponds.BridgeWidth, 0.8, length - 0.25), at, color)
			local walk = block(pond, Vector3.new(Ponds.BridgeWidth, 0.8, length + 0.1), at, color)
			walk.Name = "Walk"
			walk.Transparency = 1
			walk.CanCollide = true
		end
		for _, side in { -1, 1 } do
			local shift = across * side * Ponds.BridgeWidth / 2
			local tops: { Vector3 } = {}
			for stop = 0, 4 do
				local foot = deck(stop / 2 - 1) + shift
				local corner = stop == 0 or stop == 4
				local top = foot + UP * (if corner then 8 else 5)
				local bottom = Vector3.new(foot.X, centre.Y, foot.Z)
				piece(
					pond,
					"Post",
					Vector3.new(2, top.Y - bottom.Y, 2),
					CFrame.new((top + bottom) / 2),
					Ponds.WoodColor
				)
				tops[stop + 1] = foot + UP * 4.4
				if corner then
					local lamp = top + UP * 1.2 + across * side * 0.4
					piece(
						pond,
						"LanternFrame",
						Vector3.new(2.2, 2.8, 2.2),
						CFrame.new(lamp),
						Color3.fromRGB(62, 52, 52)
					)
					local glass = piece(
						pond,
						"LanternGlass",
						Vector3.new(1.4, 1.7, 1.4),
						CFrame.new(lamp),
						Color3.fromRGB(255, 208, 104)
					)
					glass.Material = Enum.Material.Neon
				end
			end
			for index2 = 1, 4 do
				local a, b = tops[index2], tops[index2 + 1]
				local sag = (a + b) / 2 - UP * 0.9
				for _, pair in { { a, sag }, { sag, b } } do
					local rope = block(
						pond,
						Vector3.new(0.6, 0.6, (pair[2] - pair[1]).Magnitude),
						CFrame.lookAt((pair[1] + pair[2]) / 2, pair[2]),
						Ponds.RopeColor
					)
					rope.Name = "Rope"
				end
			end
		end
		task.wait()
	end
	paths.Parent = folder
	task.wait()
end

configCopy:Destroy()
game:GetService("ChangeHistoryService"):SetWaypoint("Build arena paths")
local total = 0
for arena in World.ArenaBearingsDegrees do
	total += #(workspace.World :: any)[`Arena{arena}`].Paths:GetDescendants()
end
return `built {total} path instances`
