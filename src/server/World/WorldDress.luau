--!strict
-- Grass on every island, real water in the ponds and white water at their falls,
-- laid over the built map from Config.PondWater.Build. Edit mode, command bar:
--   require(game.ServerScriptService.Server.World.WorldDress:Clone()).apply()
--   require(game.ServerScriptService.Server.World.WorldDress:Clone()).undo()
-- addLedges() alone puts the ledges' ground on a map dressed before it existed.
-- Nothing old is deleted: each value changed is kept on its instance as an
-- attribute, and undo() puts it back and clears what was added. Not run by the game.

local AssetService = game:GetService("AssetService")
local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

-- A copy, so a rerun sees the current numbers and not Studio's require cache.
local fresh = ReplicatedStorage.Shared.Config:Clone()
fresh.Name = "ConfigForWorldDress"
fresh.Parent = ReplicatedStorage.Shared
local Config = (require :: any)(fresh)
fresh:Destroy()

local LOOK = Config.PondWater.Build
local FISH = Config.World.Ponds.Fish
local Scenery = Config.Scenery
local terrain = workspace.Terrain :: any

local M, RGB, FLAT = Enum.Material, Color3.fromRGB, Vector3.new(1, 0, 1)
local CELL, SLAB = 4, 16
local NAME = "WorldDress"
local WAS, WAS_ATTRIBUTE, WAS_COLOR = "Was_", "WasAttr_", "WasColor_"
local PAINTED = { M.Grass, M.LeafyGrass, M.Rock }

type Pond = {
	pool: Instance,
	centre: Vector3,
	outward: Vector3,
	lip: number,
	radius: number,
	depth: number,
	spill: number,
	sink: number,
}

local function folder(): Instance
	local found = workspace:FindFirstChild(NAME)
	if found == nil then
		found = Instance.new("Folder")
		found.Name = NAME
		found.Parent = workspace
	end
	return found
end

local function change(item: any, property: string, value: any)
	if item:GetAttribute(WAS .. property) == nil then
		item:SetAttribute(WAS .. property, item[property])
	end
	item[property] = value
end

local function changeAttribute(item: Instance, name: string, value: any)
	if item:GetAttribute(WAS_ATTRIBUTE .. name) == nil then
		item:SetAttribute(WAS_ATTRIBUTE .. name, item:GetAttribute(name))
	end
	item:SetAttribute(name, value)
end

-- Ponds: the islands' own pools, lowered into the ground.
local function pondsOf(centre: Vector3, reach: number): { Pond }
	local found: { Pond } = {}
	for _, pool in (workspace :: any).Scenery.Pools:GetChildren() do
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

-- Moves an arena's ponds, with their falls, bridges and planting, in from the edge.
local function tuck(model: any)
	local paths = model:FindFirstChild("Paths")
	if paths == nil then
		return
	end
	local scenery = (workspace :: any).Scenery
	for _, pond in pondsOf(model.Island:GetPivot().Position, model.Island:GetScale() * 600) do
		local by = pond.outward * -LOOK.PondInset
		local moving: { Instance } = { pond.pool }
		for _, set in paths:GetChildren() do
			local fish = set:FindFirstChild("Fish")
			local centre = fish and fish:GetAttribute(FISH.CentreAttribute)
			if centre and ((centre - pond.centre) * FLAT).Magnitude < 5 then
				table.insert(moving, set)
			end
		end
		local lip = pond.centre + pond.outward * pond.lip
		for _, fall in scenery.Waterfalls:GetChildren() do
			if
				fall:IsA("BasePart")
				and ((fall.Position - lip) * FLAT).Magnitude < pond.radius / 2
			then
				table.insert(moving, fall)
			end
		end
		for _, set in moving do
			if set:IsA("BasePart") then
				change(set, "CFrame", set.CFrame + by)
			end
			for _, part in set:GetDescendants() do
				if part:IsA("BasePart") then
					change(part, "CFrame", part.CFrame + by)
				end
				local centre = part:GetAttribute(FISH.CentreAttribute)
				if centre then
					changeAttribute(part, FISH.CentreAttribute, centre + by)
				end
			end
		end
	end
end

-- How much of the ground at x, z stays, given `side` of it does by the island's
-- outline: beside a pond it reaches the lip, and past the lip there is none.
local function shore(pond: Pond, x: number, z: number, side: number): number
	local dx, dz = x - pond.centre.X, z - pond.centre.Z
	local along = dx * pond.outward.X + dz * pond.outward.Z
	local across = math.abs(dx * pond.outward.Z - dz * pond.outward.X)
	if along < 0 or along > pond.lip * 2 or across > pond.spill + LOOK.BankWidth then
		return side
	end
	local kept = math.clamp((pond.lip - along) / CELL + 0.5, 0, 1)
	return if across < pond.spill then kept else math.max(side, kept)
end

-- Height of the pond's bed over its water at x, z; nil outside it.
local function bed(pond: Pond, x: number, z: number): (number?, boolean?)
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
	-- No water in the banks' corners, where it would show at the cliff.
	local wet = along < pond.lip - 1 and (across < pond.spill or along < pond.lip - LOOK.DryCorner)
	return height + math.max(-LOOK.SillDepth - height, 0) * near, wet
end

local PLANTS = { "GrassTuft", "LeafClump", "Flower", "Mushroom", "Fish", "LilyPad", "Rope" }
local function isPlant(name: string): boolean
	for _, start in PLANTS do
		if string.sub(name, 1, #start) == start then
			return true
		end
	end
	return false
end

local function island(model: any): { Pond }
	local at = model.Island:GetPivot()
	local scale = model.Island:GetScale()
	local radii = Scenery.Layout[Scenery.BaseIsland].Radii
	local widest = 0
	for _, radius in radii do
		widest = math.max(widest, radius * scale)
	end
	local function rim(x: number, z: number): (number, number)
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
	local function stamp(ax: number, az: number, bx: number, bz: number)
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
	local function stampPart(part: any)
		if isPlant(part.Name) then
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
	local built: { any } =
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
		local solid: any, amount: any, liquid: any = {}, {}, {}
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
				if model:FindFirstChild("Paths") then -- the hub's small ones stay as they are
					for _, pond in ponds do
						side = shore(pond, x, z, side)
					end
				end
				if side <= 0 then
					continue
				end
				local height: number, water: number?, basin = at.Y + LOOK.Lift, nil, false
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
			change(part, "Transparency", 1)
		end
	end
	change(model.Ground.Disc, "CanCollide", false)
	change(model.Ground.Disc, "CanQuery", false)
	for _, strip in model.Ground:GetChildren() do
		if strip.Name == "Rim" then
			for _, pond in ponds do
				local offset = strip.CFrame:PointToObjectSpace(pond.centre)
				local near = Vector2.new(
					math.max(math.abs(offset.X) - strip.Size.X / 2, 0),
					math.max(math.abs(offset.Z) - strip.Size.Z / 2, 0)
				)
				if near.Magnitude < pond.radius then
					change(strip, "CanCollide", false)
					change(strip, "CanQuery", false)
				end
			end
		end
	end
	return ponds
end

local function emitter(source: Instance, properties: { [string]: any })
	local item: any = Instance.new("ParticleEmitter")
	item.Texture = Scenery.Mist.Texture
	item.Color = ColorSequence.new(LOOK.FallColor)
	item.LightInfluence = 1
	for key, value in properties do
		item[key] = value
	end
	item.Parent = source
end
local function fade(alpha: number): NumberSequence
	return NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.15, alpha),
		NumberSequenceKeypoint.new(1, 1),
	})
end
local function source(name: string, size: Vector3, at: CFrame): Part
	local item = Instance.new("Part")
	item.Name, item.Size, item.CFrame = name, size, at
	item.Anchored, item.Transparency = true, 1
	item.CanCollide, item.CanQuery, item.CanTouch, item.CastShadow = false, false, false, false
	item.Parent = folder()
	return item
end

-- The pool's own pieces follow the water down, and its falls get white water.
local function dress(pond: Pond, pathPond: Instance?)
	local down = Vector3.yAxis * -pond.sink
	local holder = (pond.pool :: any).Water
	for _, beam in holder:GetChildren() do
		if beam:IsA("Beam") then
			change(beam, "Enabled", false)
		end
	end
	for _, name in { "Water", "Foam", "Ripples" } do
		local part = (pond.pool :: any)[name]
		change(part, "CFrame", part.CFrame + down)
	end
	if pathPond then
		for _, part in pathPond:GetDescendants() do
			if not part:IsA("BasePart") then
				continue
			end
			local d = ((part.Position - pond.centre) * FLAT).Magnitude / pond.radius
			if part.Name == "Fish" then
				local centre = part:GetAttribute(FISH.CentreAttribute) :: Vector3
				local surface = part:GetAttribute(FISH.SurfaceAttribute) :: number
				changeAttribute(part, FISH.CentreAttribute, centre + down)
				changeAttribute(part, FISH.SurfaceAttribute, surface - pond.sink)
				change(part, "CFrame", part.CFrame + down)
			elseif part.Name == "LilyPad" or (part.Name == "FlowerPetals" and d < 0.75) then
				change(part, "CFrame", part.CFrame + down)
			elseif part.Name == "Rock" and d < 0.8 then
				local rise = bed(pond, part.Position.X, part.Position.Z) or 0
				local spot =
					Vector3.new(part.Position.X, pond.centre.Y + rise + 0.2, part.Position.Z)
				change(part, "CFrame", part.CFrame.Rotation + spot)
			end
		end
	end
end

-- A curtain of water over the lip, white water down its face, spray where it ends.
local function pour(pond: Pond)
	local bulk = math.clamp(pond.radius / 40, 0.4, 1.3)
	local lip = pond.centre + pond.outward * (pond.lip + 1)
	local facing = CFrame.lookAt(lip, lip + pond.outward)
	local long, deep = LOOK.FallLength * bulk, math.max(LOOK.FallDepth * bulk, 5)
	-- In strands of uneven length, so the sheet has no straight bottom edge.
	local strand = pond.spill * 1.7 / #LOOK.FallEnds
	for index, share in LOOK.FallEnds do
		local across = (index - (#LOOK.FallEnds + 1) / 2) * strand
		terrain:FillBlock(
			facing * CFrame.new(across, -long * share / 2, -deep / 2 + 2),
			Vector3.new(strand + 1, long * share, deep),
			M.Water
		)
	end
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
			facing * CFrame.new(0, -long + LOOK.FallSprayRise * bulk, -deep)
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

local function record(pond: Pond, data: Instance)
	local entry = Instance.new("Configuration")
	entry.Name = "Pond"
	entry:SetAttribute("Centre", pond.centre)
	entry:SetAttribute("Outward", pond.outward)
	entry:SetAttribute("Radius", pond.radius)
	entry:SetAttribute("Lip", pond.lip)
	entry.Parent = data

	if pond.radius < LOOK.LoosePondRadius then
		return
	end
	-- Density against water's 1: less floats.
	local function loose(
		name: string,
		shape: Enum.PartType,
		size: Vector3,
		way: Vector2,
		material: Enum.Material,
		color: Color3,
		density: number,
		bounce: number
	)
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
		CollectionService:AddTag(item, Config.PondWater.Tag)
		item.Parent = folder()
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

-- A skin of grass following a floating island's hills.
local function hill(turf: BasePart, pools: { any }, blocked: { any })
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Include
	params.FilterDescendantsInstances = { turf }
	local r, u, l, s =
		turf.CFrame.RightVector, turf.CFrame.UpVector, turf.CFrame.LookVector, turf.Size / 2
	local reach = Vector3.new(
		math.abs(r.X) * s.X + math.abs(u.X) * s.Y + math.abs(l.X) * s.Z,
		math.abs(r.Y) * s.X + math.abs(u.Y) * s.Y + math.abs(l.Y) * s.Z,
		math.abs(r.Z) * s.X + math.abs(u.Z) * s.Y + math.abs(l.Z) * s.Z
	)
	local low, high = turf.Position - reach, turf.Position + reach
	local x0, z0 = math.floor(low.X / CELL) * CELL, math.floor(low.Z / CELL) * CELL
	local wide, long = math.ceil((high.X - x0) / CELL), math.ceil((high.Z - z0) / CELL)
	local function near(items: { any }, x: number, z: number): boolean
		for _, item in items do
			if math.abs(item.y - turf.Position.Y) < reach.Y + 12 then
				if (item.x - x) ^ 2 + (item.z - z) ^ 2 < item.r * item.r then
					return true
				end
			end
		end
		return false
	end
	local heights: { { number } } = {}
	local least, most = math.huge, -math.huge
	for i = 0, wide + 1 do
		heights[i] = {}
		for k = 0, long + 1 do
			local x, z = x0 + (i - 0.5) * CELL, z0 + (k - 0.5) * CELL
			local hit = workspace:Raycast(
				Vector3.new(x, high.Y + 5, z),
				Vector3.yAxis * -(reach.Y * 2 + 10),
				params
			)
			if hit and hit.Normal.Y > LOOK.HillSteepest and not near(pools, x, z) then
				heights[i][k] = hit.Position.Y
				least, most = math.min(least, hit.Position.Y), math.max(most, hit.Position.Y)
			end
		end
	end
	if least > most then
		return
	end
	local function inside(i: number, k: number, height: number): boolean
		for _, way in { { 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 } } do
			local other = heights[i + way[1]][k + way[2]]
			if other == nil or math.abs(other - height) > LOOK.HillStep then
				return false
			end
		end
		return true
	end
	local bottom = math.floor((least - LOOK.HillSkin - CELL) / CELL) * CELL
	local top = math.ceil((most + CELL) / CELL) * CELL
	for first = 1, wide, SLAB do
		local count = math.min(SLAB, wide - first + 1)
		local region = Region3.new(
			Vector3.new(x0 + (first - 1) * CELL, bottom, z0),
			Vector3.new(x0 + (first - 1 + count) * CELL, top, z0 + long * CELL)
		)
		-- Read first, so a neighbour's grass or a fall in this box stays.
		local cells = terrain:ReadVoxelChannels(
			region,
			CELL,
			{ "SolidMaterial", "SolidOccupancy", "LiquidOccupancy" }
		)
		for i = 1, count do
			for k = 1, long do
				local column = first + i - 1
				local height = heights[column][k]
				if height == nil or not inside(column, k, height) then
					continue
				end
				local x, z = x0 + (column - 0.5) * CELL, z0 + (k - 0.5) * CELL
				local grown = if near(blocked, x, z) then M.LeafyGrass else M.Grass
				local surface = height + LOOK.HillLift
				for j = 1, (top - bottom) / CELL do
					local y = bottom + (j - 0.5) * CELL
					local fill = math.clamp((surface - y) / CELL, 0, 1)
						* math.clamp((y - height + LOOK.HillSkin) / CELL + 0.5, 0, 1)
					if fill > 0.01 then
						cells.SolidMaterial[i][j][k] = grown
						cells.SolidOccupancy[i][j][k] = fill
					end
				end
			end
		end
		terrain:WriteVoxelChannels(region, CELL, {
			SolidMaterial = cells.SolidMaterial,
			SolidOccupancy = cells.SolidOccupancy,
			LiquidOccupancy = cells.LiquidOccupancy,
		})
	end
end

local function hills()
	local scenery = (workspace :: any).Scenery
	local pools, blocked = {}, {}
	for _, pool in scenery.Pools:GetChildren() do
		local ripples = pool:FindFirstChild("Ripples")
		if ripples then
			local p = ripples.Position
			table.insert(pools, { x = p.X, y = p.Y, z = p.Z, r = ripples.Size.X + CELL })
		end
	end
	for _, name in { "Pads" } do
		for _, item in scenery[name]:GetChildren() do
			local at, size
			if item:IsA("Model") then
				at, size = item:GetBoundingBox()
			elseif item:IsA("BasePart") then
				at, size = item.CFrame, item.Size
			else
				continue
			end
			table.insert(blocked, {
				x = at.X,
				y = at.Y,
				z = at.Z,
				r = math.max(size.X, size.Z) / 2 + LOOK.PathClear,
			})
		end
	end
	for _, part in scenery.Islands:GetDescendants() do
		if part:IsA("MeshPart") and string.find(part.Name, "_Grass$") then
			hill(part, pools, blocked)
			task.wait()
		end
	end
end

local WorldDress = {}

-- The grass lip hangs past the terrain, and beside the ponds the old floor is
-- off, so there the edge was only a picture. Slabs fill it, from where the
-- terrain (or the pond) ends to where the grass does.
local function ledge(model: any, home: Instance): number
	local lip: MeshPart? = nil
	for _, part in model.Island:GetChildren() do
		if part:IsA("MeshPart") and string.find(part.Name, "_Lip$") then
			lip = part
		end
	end
	if lip == nil then
		return 0
	end
	local rule = LOOK.Ledge
	local at = model.Island:GetPivot()
	local mesh = AssetService:CreateEditableMeshAsync((lip :: any).MeshContent) :: any
	local stretch = lip.Size / lip.MeshSize
	local ground = RaycastParams.new()
	ground.FilterType = Enum.RaycastFilterType.Include
	ground.FilterDescendantsInstances = { terrain }
	local farthest = math.max(lip.Size.X, lip.Size.Z) / 2 + 30

	local function spot(turn: number, away: number, height: number): Vector3
		return at * Vector3.new(math.cos(turn) * away, height, -math.sin(turn) * away)
	end
	-- The grass's height at a spot, from the island's floor; nil past its edge.
	local function grass(turn: number, away: number): number?
		local from = lip.CFrame:PointToObjectSpace(spot(turn, away, 6)) / stretch
		local way = lip.CFrame:VectorToObjectSpace(Vector3.yAxis * -(6 + rule.Droop)) / stretch
		local _, point = mesh:RaycastLocal(from, way)
		return if point then at:PointToObjectSpace(lip.CFrame * (point * stretch)).Y else nil
	end

	local function edgeAt(turn: number): (number?, number?)
		for away = farthest, farthest - rule.Reach, -rule.Probe do
			local rise = grass(turn, away)
			if rise then
				return away, rise
			end
		end
		return nil, nil
	end

	local count = 0
	local degrees = 0
	while degrees < 360 do
		local half = math.rad(rule.Step) / 2
		local turn = math.rad(degrees) + half
		degrees += rule.Step

		-- The grass's edge. Where it slants across the slab, halfway between its
		-- middle and its nearer side, so little is bare and little sticks out.
		local outer, height = edgeAt(turn)
		if outer == nil or height == nil then
			continue -- the pond's way out
		end
		local nearer = math.min(edgeAt(turn - half) or outer, edgeAt(turn + half) or outer, outer)
		outer = (outer + nearer) / 2

		-- Where the terrain or the water ends.
		local inner = outer
		while inner > farthest - rule.Reach - rule.Probe do
			local hit = workspace:Raycast(spot(turn, inner, 6), Vector3.yAxis * -12, ground)
			if hit and hit.Position.Y > at.Y - rule.Shallowest then
				break
			end
			inner -= rule.Probe
		end
		if outer - inner < rule.Least then
			continue
		end
		local from = spot(turn, inner, -rule.Under)
		local to = spot(turn, outer, height - rule.Under)
		local slab = Instance.new("Part")
		slab.Name = "Ledge"
		slab.Size =
			Vector3.new(2 * outer * math.tan(half) + 0.2, rule.Thickness, (to - from).Magnitude)
		slab.CFrame = CFrame.lookAt((from + to) / 2, to) * CFrame.new(0, -rule.Thickness / 2, 0)
		slab.Anchored, slab.CastShadow = true, false
		slab.Material, slab.Color = M.Grass, LOOK.GrassColor
		slab.Parent = home
		count += 1
		if count % 40 == 0 then
			task.wait()
		end
	end
	mesh:Destroy()
	return count
end

-- Returns how many slabs it made. Running it again replaces them.
function WorldDress.addLedges(): number
	assert(RunService:IsEdit(), "Edit mode only")
	assert(workspace:FindFirstChild(NAME), "apply() first")
	local old = folder():FindFirstChild("Ledges")
	if old then
		old:Destroy()
	end
	local home = Instance.new("Folder")
	home.Name = "Ledges"
	home.Parent = folder()
	local count = 0
	for _, model in (workspace :: any).World:GetChildren() do
		if model:FindFirstChild("Island") then
			count += ledge(model, home)
		end
	end
	return count
end

function WorldDress.undo(): number
	assert(RunService:IsEdit(), "Edit mode only")
	local restored = 0
	local function restore(item: any)
		for name, value in item:GetAttributes() do
			if string.sub(name, 1, #WAS) == WAS then
				item[string.sub(name, #WAS + 1)] = value
			elseif string.sub(name, 1, #WAS_ATTRIBUTE) == WAS_ATTRIBUTE then
				item:SetAttribute(string.sub(name, #WAS_ATTRIBUTE + 1), value)
			elseif string.sub(name, 1, #WAS_COLOR) == WAS_COLOR then
				terrain:SetMaterialColor((M :: any)[string.sub(name, #WAS_COLOR + 1)], value)
			else
				continue
			end
			item:SetAttribute(name, nil)
			restored += 1
		end
	end
	for _, name in { "World", "Scenery" } do
		for _, item in (workspace :: any)[name]:GetDescendants() do
			restore(item)
		end
	end
	-- The map had no terrain before this.
	if workspace:FindFirstChild(NAME) then
		terrain:Clear()
	end
	restore(terrain)
	for _, item in
		{
			workspace:FindFirstChild(NAME),
			ReplicatedStorage:FindFirstChild(Config.PondWater.Folder),
		}
	do
		item:Destroy()
	end
	return restored
end

function WorldDress.apply()
	assert(RunService:IsEdit(), "Edit mode only")
	assert(not workspace:FindFirstChild(NAME), "Already applied: undo() first")
	assert(terrain:CountCells() == 0, "The map has other terrain, which undo() would clear")
	folder()

	for _, material in PAINTED do
		terrain:SetAttribute(WAS_COLOR .. material.Name, terrain:GetMaterialColor(material))
		terrain:SetMaterialColor(
			material,
			if material == M.Rock then LOOK.RockColor else LOOK.GrassColor
		)
	end
	for _, name in
		{ "WaterColor", "WaterReflectance", "WaterTransparency", "WaterWaveSize", "WaterWaveSpeed" }
	do
		change(terrain, name, (LOOK :: any)[name])
	end
	change(terrain, "GrassLength", LOOK.BladeLength)

	local data = Instance.new("Folder")
	data.Name = Config.PondWater.Folder
	for _, model in (workspace :: any).World:GetChildren() do
		tuck(model)
		for _, pond in island(model) do
			pour(pond)
			local match: Instance? = nil
			local paths = model:FindFirstChild("Paths")
			for _, candidate in if paths then paths:GetChildren() else {} do
				local fish = candidate:FindFirstChild("Fish")
				local centre = fish and fish:GetAttribute(FISH.CentreAttribute)
				if centre and ((centre - pond.centre) * FLAT).Magnitude < 5 then
					match = candidate
				end
			end
			dress(pond, match)
			record(pond, data)
		end
	end
	hills()
	data.Parent = ReplicatedStorage
	WorldDress.addLedges()
end

return WorldDress
