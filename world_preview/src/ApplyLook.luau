--!nocheck
-- Puts the draft world's look and water on a COPY of the main world. Edit mode,
-- command bar: require(game.ServerStorage.ApplyLook:Clone())
-- Refuses to run in the real place. Running it again redoes the ground, colours
-- and light, and leaves the ponds' pieces where they are.

assert(game.PlaceId == 0, "This is for a local copy only, not the real place")

local CollectionService = game:GetService("CollectionService")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local PondWater = require(ReplicatedStorage.PondWater:Clone())
local Scenery = require(ReplicatedStorage.Shared.Config).Scenery
local terrain = workspace.Terrain
local again = workspace:FindFirstChild("PreviewLook") ~= nil

local M, RGB, FLAT = Enum.Material, Color3.fromRGB, Vector3.new(1, 0, 1)
local CELL, SLAB = 4, 16
local LOOK = {
	GrassColor = RGB(112, 172, 58), -- blades and the ground under them
	TurfColor = RGB(96, 158, 52), -- the mesh turf, as in the real world
	RockColor = RGB(163, 158, 150), -- terrain rock under the ponds and rims
	-- The world's own stone. (Custom materials from uploaded images do not build in
	-- a local place, so nothing here depends on them.)
	Stone = "rbxassetid://103188175697721",
	StoneColor = RGB(163, 162, 165),
	-- Plain parts of the paths and ponds given a surface, keeping their colour.
	Wear = {
		Log = M.Wood,
		Post = M.Wood,
		Plank = M.WoodPlanks,
		Rock = M.Rock,
		StepStone = M.Rock,
	},
	Lift = 0.12, -- terrain over the old flat ground
	Thickness = 14,
	RimSlope = 0.7, -- thinner towards the rim, so it stays inside the cliffs
	RimThickness = 3,
	PlotHalf = 33, -- a base and a margin
	Clear = 1.5, -- no blades this close to anything built
	PathClear = 3, -- nor this close to a path's floor: its kerbs stand there
	BladeLength = 0.55, -- 0.1 to 1
	WaterDrop = 0.5, -- water under the grass
	PondDepth = 12,
	SillDepth = 2.5, -- of the water at the lip
	FallLength = 52, -- of solid water, before it is all spray
	FallDepth = 8, -- front to back
}

local out = workspace:FindFirstChild("PreviewLook") or Instance.new("Folder")
for _, item in out:GetChildren() do
	if string.sub(item.Name, 1, 5) == "Falls" then
		item:Destroy()
	end
end
out.Name = "PreviewLook"
local data = Instance.new("Folder")
data.Name = PondWater.Folder

-- Ponds: the islands' own pools, lowered into the ground.
local function pondsOf(centre, reach)
	local found = {}
	for _, pool in workspace.Scenery.Pools:GetChildren() do
		local foam, ripples = pool:FindFirstChild("Foam"), pool:FindFirstChild("Ripples")
		if foam and ripples and math.abs(foam.Position.Y - centre.Y) < 6 then
			if ((foam.Position - centre) * FLAT).Magnitude < reach then
				local middle =
					Vector3.new(ripples.Position.X, centre.Y - LOOK.WaterDrop, ripples.Position.Z)
				local offset = (foam.Position - middle) * FLAT
				local radius = ripples.Size.X
				table.insert(found, {
					pool = pool,
					centre = middle,
					outward = offset.Unit,
					lip = offset.Magnitude,
					radius = radius,
					depth = math.min(LOOK.PondDepth, radius * 0.5),
					spill = foam.Size.X / 2,
					sink = ripples.Position.Y - middle.Y,
				})
			end
		end
	end
	return found
end

-- Height of the pond's bed over its water at x, z; nil outside it.
local function bed(pond, x, z)
	local dx, dz = x - pond.centre.X, z - pond.centre.Z
	local d = math.sqrt(dx * dx + dz * dz) / (pond.radius + 1)
	local along = dx * pond.outward.X + dz * pond.outward.Z
	if d > 1.15 then
		return nil
	end
	local height = -pond.depth + (pond.depth + LOOK.WaterDrop) * d ^ 4
	local across = math.abs(dx * pond.outward.Z - dz * pond.outward.X)
	if across < pond.spill and along > 0 then -- the way out over the lip
		height = math.min(height, -LOOK.SillDepth)
	end
	local near = math.clamp((along - pond.lip + 14) / 10, 0, 1)
	return height + math.max(-LOOK.SillDepth - height, 0) * near, along < pond.lip - 1
end

local PLANTS = { "GrassTuft", "LeafClump", "Flower", "Mushroom", "Fish", "LilyPad", "Rope" }
local function isPlant(name)
	for _, start in PLANTS do
		if string.sub(name, 1, #start) == start then
			return true
		end
	end
	return false
end

terrain:Clear()
terrain:SetMaterialColor(M.Grass, LOOK.GrassColor)
terrain:SetMaterialColor(M.LeafyGrass, LOOK.GrassColor)
terrain:SetMaterialColor(M.Rock, LOOK.RockColor)

local function island(model)
	local at = model.Island:GetPivot()
	local scale = model.Island:GetScale()
	local radii = Scenery.Layout[Scenery.BaseIsland].Radii
	local widest = 0
	for _, radius in radii do
		widest = math.max(widest, radius * scale)
	end
	local function rim(x, z)
		local offset = at:PointToObjectSpace(Vector3.new(x, at.Y, z))
		local turn = (math.atan2(-offset.Z, offset.X) / (2 * math.pi) % 1) * #radii
		local i = math.floor(turn)
		local a, b = radii[i % #radii + 1], radii[(i + 1) % #radii + 1]
		return (a + (b - a) * (turn - i)) * scale, math.sqrt(offset.X ^ 2 + offset.Z ^ 2)
	end
	local half = math.ceil((widest + 8) / CELL) * CELL
	local x0 = math.floor(at.X / CELL) * CELL - half
	local z0 = math.floor(at.Z / CELL) * CELL - half
	local rows = half * 2 / CELL

	-- Cells where blades would poke through something.
	local mask = table.create(rows * rows, false)
	local function stamp(ax, az, bx, bz)
		local i0, i1 =
			math.max(math.floor((ax - x0) / CELL), 0),
			math.min(math.floor((bx - x0) / CELL), rows - 1)
		local k0, k1 =
			math.max(math.floor((az - z0) / CELL), 0),
			math.min(math.floor((bz - z0) / CELL), rows - 1)
		for i = i0, i1 do
			for k = k0, k1 do
				mask[i * rows + k + 1] = true
			end
		end
	end
	local function stampPart(part)
		if isPlant(part.Name) or string.sub(part.Name, 1, 10) == "PathBricks" then
			return
		end
		if part.Name == "Part" and part.Size.Magnitude > 25 then -- the floor under a path
			local round = part.Shape == Enum.PartType.Cylinder
			local size = part.Size / 2
			local sx, sz = if round then size.Y else size.X, size.Z
			local turn = if round then CFrame.new(part.Position) else part.CFrame
			sx, sz = sx + LOOK.PathClear, sz + LOOK.PathClear
			for a = -sx, sx, 2 do
				for b = -sz, sz, 2 do
					if not round or a * a + b * b < sx * sx then
						local p = turn:PointToWorldSpace(Vector3.new(a, 0, b))
						stamp(p.X, p.Z, p.X, p.Z)
					end
				end
			end
			return
		end
		if part.Size.Magnitude > 200 then
			return
		end
		local r, u, l, s =
			part.CFrame.RightVector, part.CFrame.UpVector, part.CFrame.LookVector, part.Size / 2
		local hx = math.abs(r.X) * s.X + math.abs(u.X) * s.Y + math.abs(l.X) * s.Z + LOOK.Clear
		local hy = math.abs(r.Y) * s.X + math.abs(u.Y) * s.Y + math.abs(l.Y) * s.Z
		local hz = math.abs(r.Z) * s.X + math.abs(u.Z) * s.Y + math.abs(l.Z) * s.Z + LOOK.Clear
		local p = part.Position
		if p.Y - hy < at.Y + 3 and p.Y + hy > at.Y - 2 then
			stamp(p.X - hx, p.Z - hz, p.X + hx, p.Z + hz)
		end
	end
	local built =
		{ workspace:FindFirstChild("Leaderboard"), workspace:FindFirstChild("SpawnLocation") }
	for _, child in model:GetChildren() do
		if child.Name ~= "Island" and child.Name ~= "Ground" and child.Name ~= "PlotSockets" then
			table.insert(built, child)
		end
	end
	for _, item in built do
		if item:IsA("BasePart") then
			stampPart(item)
		end
		for _, part in item:GetDescendants() do
			if part:IsA("BasePart") then
				stampPart(part)
			end
		end
	end
	local sockets = model:FindFirstChild("PlotSockets")
	for _, socket in if sockets then sockets:GetChildren() else {} do
		for a = -LOOK.PlotHalf, LOOK.PlotHalf, 3 do
			for b = -LOOK.PlotHalf, LOOK.PlotHalf, 3 do
				local p = socket.CFrame:PointToWorldSpace(Vector3.new(a, 0, b))
				stamp(p.X, p.Z, p.X, p.Z)
			end
		end
	end
	task.wait()

	local ponds = pondsOf(at.Position, widest + 40)
	local bottom = math.floor((at.Y - LOOK.Thickness - 6) / CELL) * CELL
	local top = math.ceil((at.Y + 4) / CELL) * CELL
	local levels = (top - bottom) / CELL
	for first = 0, rows - 1, SLAB do
		local wide = math.min(SLAB, rows - first)
		local solid, amount, liquid = {}, {}, {}
		for i = 1, wide do
			solid[i], amount[i], liquid[i] = {}, {}, {}
			for j = 1, levels do
				solid[i][j] = table.create(rows, M.Air)
				amount[i][j] = table.create(rows, 0)
				liquid[i][j] = table.create(rows, 0)
			end
			local x = x0 + (first + i - 0.5) * CELL
			for k = 1, rows do
				local z = z0 + (k - 0.5) * CELL
				local edge, away = rim(x, z)
				local side = math.clamp((edge - 2 - away) / CELL + 0.5, 0, 1)
				if side <= 0 then
					continue
				end
				local height, water, basin = at.Y + LOOK.Lift, nil, false
				for _, pond in ponds do
					local rise, inside = bed(pond, x, z)
					if rise and pond.centre.Y + rise < height then
						height = pond.centre.Y + rise
						water = if inside then pond.centre.Y else nil
						basin = rise < LOOK.WaterDrop * 0.5
					end
				end
				local deep =
					math.clamp(LOOK.RimThickness + (edge - away) * LOOK.RimSlope, 0, LOOK.Thickness)
				local base = math.min(at.Y - deep, height - 5)
				local bare = mask[(first + i - 1) * rows + k]
				local grown = if bare then M.LeafyGrass else M.Grass
				for j = 1, levels do
					local y = bottom + (j - 0.5) * CELL
					local fill = math.clamp((height - y) / CELL, 0, 1) -- a cell is solid up from its middle
						* math.clamp((y - base) / CELL + 0.5, 0, 1)
						* side
					if fill > 0.01 then
						amount[i][j][k] = fill
						solid[i][j][k] = if basin
							then M.Sand
							elseif height - y > 5 then M.Rock
							else grown
					end
					if water and y > base then
						liquid[i][j][k] = math.clamp((water - y) / CELL + 0.5, 0, 1) * side
					end
				end
			end
		end
		terrain:WriteVoxelChannels(
			Region3.new(
				Vector3.new(x0 + first * CELL, bottom, z0),
				Vector3.new(x0 + (first + wide) * CELL, top, z0 + rows * CELL)
			),
			CELL,
			{ SolidMaterial = solid, SolidOccupancy = amount, LiquidOccupancy = liquid }
		)
		task.wait()
	end

	-- The flat mesh ground gives way to the terrain.
	for _, part in model.Island:GetDescendants() do
		if
			part:IsA("MeshPart")
			and (string.find(part.Name, "_Grass$") or string.find(part.Name, "_Dirt$"))
		then
			part.Transparency = 1
		end
	end
	model.Ground.Disc.CanCollide = false
	model.Ground.Disc.CanQuery = false
	for _, strip in model.Ground:GetChildren() do
		if strip.Name == "Rim" then
			for _, pond in ponds do
				local offset = strip.CFrame:PointToObjectSpace(pond.centre)
				local near = Vector2.new(
					math.max(math.abs(offset.X) - strip.Size.X / 2, 0),
					math.max(math.abs(offset.Z) - strip.Size.Z / 2, 0)
				)
				if near.Magnitude < pond.radius then
					strip.CanCollide, strip.CanQuery = false, false
				end
			end
		end
	end
	return ponds
end

local function emitter(source, properties)
	local item = Instance.new("ParticleEmitter")
	item.Texture = Scenery.Mist.Texture
	item.Color = ColorSequence.new(RGB(232, 245, 250))
	item.LightInfluence = 1
	for key, value in properties do
		item[key] = value
	end
	item.Parent = source
end
local function fade(alpha)
	return NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.15, alpha),
		NumberSequenceKeypoint.new(1, 1),
	})
end
local function source(name, size, at)
	local item = Instance.new("Part")
	item.Name, item.Size, item.CFrame = name, size, at
	item.Anchored, item.Transparency = true, 1
	item.CanCollide, item.CanQuery, item.CanTouch, item.CastShadow = false, false, false, false
	item.Parent = out
	return item
end

-- The pool's own pieces follow the water down, and its falls get white water.
local function dress(pond, pathPond)
	local down = Vector3.yAxis * -pond.sink
	local holder = pond.pool:FindFirstChild("Water")
	for _, beam in holder:GetChildren() do
		if beam:IsA("Beam") then
			beam.Attachment0:Destroy()
			beam.Attachment1:Destroy()
			beam:Destroy()
		end
	end
	for _, name in { "Water", "Foam", "Ripples" } do
		pond.pool[name].Position += down
	end
	if pathPond then
		for _, part in pathPond:GetDescendants() do
			if not part:IsA("BasePart") then
				continue
			end
			local d = ((part.Position - pond.centre) * FLAT).Magnitude / pond.radius
			if part.Name == "Fish" then
				part:SetAttribute("PondCentre", part:GetAttribute("PondCentre") + down)
				part:SetAttribute("PondSurface", part:GetAttribute("PondSurface") - pond.sink)
				part.Position += down
			elseif part.Name == "LilyPad" or (part.Name == "FlowerPetals" and d < 0.75) then
				part.Position += down
			elseif part.Name == "Rock" and d < 0.8 then
				local rise = bed(pond, part.Position.X, part.Position.Z) or 0
				part.Position =
					Vector3.new(part.Position.X, pond.centre.Y + rise + 0.2, part.Position.Z)
			end
		end
	end
end

-- A curtain of water over the lip, white water down its face, spray where it ends.
local function pour(pond)
	local bulk = math.clamp(pond.radius / 40, 0.4, 1.3)
	local lip = pond.centre + pond.outward * (pond.lip + 1)
	local facing = CFrame.lookAt(lip, lip + pond.outward)
	local long, deep = LOOK.FallLength * bulk, math.max(LOOK.FallDepth * bulk, 5)
	terrain:FillBlock(
		facing * CFrame.new(0, -long / 2, -deep / 2 + 2),
		Vector3.new(pond.spill * 1.7, long, deep),
		M.Water
	)
	emitter(
		source("FallsFoam", Vector3.new(pond.spill * 1.9, 0.5, 1), facing * CFrame.new(0, 0, -deep)),
		{
			EmissionDirection = Enum.NormalId.Bottom,
			Rate = 60 * bulk,
			Speed = NumberRange.new(14, 20),
			Lifetime = NumberRange.new(1.6, 2.2),
			Acceleration = Vector3.new(0, -14, 0),
			Size = NumberSequence.new(2.5 * bulk, 8 * bulk),
			Transparency = fade(0.45),
			SpreadAngle = Vector2.new(4, 4),
		}
	)
	emitter(source("FallsMist", Vector3.new(pond.spill * 1.9, 1, 6), facing), {
		EmissionDirection = Enum.NormalId.Top,
		Rate = 18 * bulk,
		Speed = NumberRange.new(2, 5),
		Lifetime = NumberRange.new(1.5, 2.6),
		Size = NumberSequence.new(3 * bulk, 9 * bulk),
		Transparency = fade(0.8),
		SpreadAngle = Vector2.new(50, 50),
	})

	emitter(
		source(
			"FallsSpray",
			Vector3.new(pond.spill * 1.9, 6, deep),
			facing * CFrame.new(0, -long, -deep / 2)
		),
		{
			EmissionDirection = Enum.NormalId.Bottom,
			Rate = 45 * bulk,
			Speed = NumberRange.new(6, 14),
			Lifetime = NumberRange.new(1.8, 2.6),
			Acceleration = Vector3.new(0, -8, 0),
			Size = NumberSequence.new(9 * bulk, 20 * bulk),
			Transparency = fade(0.35),
			SpreadAngle = Vector2.new(25, 25),
		}
	)
end

local function record(pond)
	local entry = Instance.new("Configuration")
	entry.Name = "Pond"
	entry:SetAttribute("Centre", pond.centre)
	entry:SetAttribute("Outward", pond.outward)
	entry:SetAttribute("Radius", pond.radius)
	entry:SetAttribute("Lip", pond.lip)
	entry.Parent = data

	if pond.radius < 20 then
		return
	end
	-- Density against water's 1: less floats.
	local function loose(name, shape, size, way, material, color, density, bounce)
		local item = Instance.new("Part")
		item.Name, item.Shape, item.Size = name, shape, size
		item.CFrame = CFrame.new(
			pond.centre
				- pond.outward * pond.radius * way.X
				+ pond.outward:Cross(Vector3.yAxis) * pond.radius * way.Y
				+ Vector3.yAxis * 4
		)
		item.Material, item.Color = material, color
		item.CustomPhysicalProperties = PhysicalProperties.new(density, 0.4, bounce)
		CollectionService:AddTag(item, PondWater.Tag)
		item.Parent = out
	end
	loose(
		"Log",
		Enum.PartType.Cylinder,
		Vector3.new(9, 2.2, 2.2),
		Vector2.new(0.6, 0.2),
		M.Wood,
		RGB(112, 80, 54),
		0.6,
		0.2
	)
	loose(
		"Crate",
		Enum.PartType.Block,
		Vector3.one * 3,
		Vector2.new(0.5, -0.3),
		M.WoodPlanks,
		RGB(150, 108, 68),
		0.4,
		0.2
	)
end

for _, model in workspace.World:GetChildren() do
	for _, pond in island(model) do
		pour(pond)
		if again then
			continue
		end
		local match = nil
		local paths = model:FindFirstChild("Paths")
		for _, candidate in if paths then paths:GetChildren() else {} do
			if string.sub(candidate.Name, 1, 4) == "Pond" then
				local fish = candidate:FindFirstChild("Fish")
				if
					fish
					and ((fish:GetAttribute("PondCentre") - pond.centre) * FLAT).Magnitude < 5
				then
					match = candidate
				end
			end
		end
		dress(pond, match)
		record(pond)
	end
	print("done", model.Name)
end

-- Low-poly rock in the world's own cracked stone. Grass meshes match
-- the blades.
local MaterialService = game:GetService("MaterialService")
for _, base in { M.Rock, M.Grass, M.LeafyGrass } do
	MaterialService:SetBaseMaterialOverride(base, "")
end
for _, variant in MaterialService:GetChildren() do
	if string.sub(variant.Name, 1, 7) == "Preview" then
		variant:Destroy()
	end
end
local ROCKS = { "_Cliff%d*$", "_FloatRock%d*$", "_Stones$", "_Spikes$" }
for _, root in { workspace.World, workspace.Scenery } do
	for _, part in root:GetDescendants() do
		if part:IsA("MeshPart") then
			for _, name in ROCKS do
				if string.find(part.Name, name) then
					part.TextureID, part.Material, part.Color =
						LOOK.Stone, M.Plastic, LOOK.StoneColor
					part.MaterialVariant = ""
				end
			end
			for _, name in Scenery.Grass.Parts do
				if string.find(part.Name, `{name}$`) then
					part.Material, part.Color = M.Grass, LOOK.TurfColor
				end
			end
			local wear = LOOK.Wear[part.Name]
			if wear then
				part.Material, part.MaterialVariant = wear, ""
			end
		end
	end
	task.wait()
end

-- Water and light, as in the draft world. The sky stays yours.
terrain.WaterColor = RGB(38, 110, 125)
terrain.WaterReflectance = 1
terrain.WaterTransparency = 0.6
terrain.WaterWaveSize = 0.18
terrain.WaterWaveSpeed = 12
terrain.Decoration = true
terrain.GrassLength = LOOK.BladeLength
for key, value in
	{
		ClockTime = 16.6,
		Brightness = 2.6,
		ExposureCompensation = 0.1,
		ShadowSoftness = 0.15,
		EnvironmentDiffuseScale = 0.5,
		EnvironmentSpecularScale = 1,
		Ambient = Color3.new(0.16, 0.15, 0.15),
		OutdoorAmbient = Color3.new(0.42, 0.4, 0.38),
	}
do
	Lighting[key] = value
end
local function effect(class, properties)
	local item = Lighting:FindFirstChildOfClass(class) or Instance.new(class)
	for key, value in properties do
		item[key] = value
	end
	item.Parent = Lighting
end
effect("Atmosphere", {
	Density = 0.27,
	Offset = 0,
	Haze = 0,
	Glare = 0,
	Color = RGB(205, 214, 224),
	Decay = RGB(150, 125, 105),
})
effect("SunRaysEffect", { Intensity = 0.09, Spread = 0.7 })
effect("BloomEffect", { Intensity = 0.35, Size = 24, Threshold = 1.6 })
effect(
	"DepthOfFieldEffect",
	{ FocusDistance = 40, InFocusRadius = 90, NearIntensity = 0, FarIntensity = 0.12 }
)
effect(
	"ColorCorrectionEffect",
	{ Contrast = 0.08, Saturation = 0.06, TintColor = RGB(255, 247, 234) }
)

Lighting.LightingStyle = Enum.LightingStyle.Realistic
if not again then
	data.Parent = ReplicatedStorage
	out.Parent = workspace
end
return "applied"
