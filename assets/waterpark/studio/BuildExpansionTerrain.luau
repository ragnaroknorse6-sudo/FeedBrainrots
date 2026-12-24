--!strict
-- Bigger waterpark, part 2: the main islands' terrain grass on every lawn and real terrain water in the lake and rivers.
-- Reads the shape from the imported land itself. Clears and refills only the box around the waterpark. Safe to run again.
assert(game.PlaceId == 0, "test place only")
local AssetService = game:GetService("AssetService")
local T = workspace.Terrain
local land = workspace:FindFirstChild("WP_EXPANSION_LAND") :: Model
local M = Enum.Material
local CELL, LIFT = 4, 0.12
local RX, RY = 300, 279
local X0, X1, Z0, Z1, Y0, Y1 = -332, 332, -312, 312, -24, 48
local EDGE = 3.2 -- grass stops this far from a cliff edge
local ROAD = 2.3 -- and this far from a road's edge
local WATER = 0 -- height of the surface
local CAVE = { 41, 77, 95, 146 } -- no grass inside the cave: x from, to, z from, to
local POOL = { 60, 146, 19, 15 } -- the pond on the falls hill: middle x, z, half sizes
local CHANNEL = { 50, 70, 140 } -- its outlet: x from, to, up to this z
local GREEN = Color3.fromRGB(112, 172, 58) -- the main islands' grass
local EDGE_GREEN = Color3.fromRGB(176, 224, 72) -- the same, as a mesh shows it

local tops, stairs, built = {}, {}, {}
for _, p in land:GetDescendants() do
	if p:IsA("BasePart") then
		if
			string.find(p.Name, "ISLAND_BASE_V02_.*_COL$")
			or string.find(p.Name, "CLIFF_TIER_V02_.*_COL$")
		then
			table.insert(tops, p)
		elseif string.find(p.Name, "STAIRS_COL$") then
			table.insert(stairs, p)
		elseif string.find(p.Name, "_GRASS$") then
			p.Color = EDGE_GREEN
		end
	end
end
for _, p in workspace:GetDescendants() do
	if
		p:IsA("BasePart")
		and string.find(p.Name, "_V01")
		and string.find(p.Name, "_COL")
		and not string.find(p.Name, "ENV_FLOWERS")
		and not string.find(p.Name, "SLIDE_S")
		and not string.find(p.Name, "MINI")
		and not string.find(p.Name, "BRIDGE_MAIN")
	then
		table.insert(built, p)
	end
end
-- road points, sorted into 4-stud squares
local tiles = land:FindFirstChild("WATERPARK_ENV_ROAD_V02_TILES", true) :: MeshPart
local mesh = AssetService:CreateEditableMeshAsync(tiles.MeshContent)
local grow = tiles.Size / mesh:GetSize()
local squares: { [number]: { Vector3 } } = {}
local function key(x: number, z: number): number
	return math.floor(x / CELL) * 4096 + math.floor(z / CELL)
end
for _, v in mesh:GetVertices() do
	local p = tiles.CFrame * (mesh:GetPosition(v) * grow)
	local k = key(p.X, p.Z)
	squares[k] = squares[k] or {}
	table.insert(squares[k], p)
end
mesh:Destroy()
local function nearRoad(x: number, y: number, z: number): boolean
	local gap = if y > 6 then ROAD + 1.2 else ROAD -- high lawns fill whole cells, which bulge more
	for i = -1, 1 do
		for k = -1, 1 do
			for _, p in squares[key(x + i * CELL, z + k * CELL)] or {} do
				if math.abs(p.Y - y) < 2 and (p.X - x) ^ 2 + (p.Z - z) ^ 2 < gap * gap then
					return true
				end
			end
		end
	end
	return false
end

local topRay = RaycastParams.new()
topRay.FilterType, topRay.FilterDescendantsInstances = Enum.RaycastFilterType.Include, tops
local down = Vector3.new(0, -80, 0)
local function level(x: number, z: number): number
	local h = workspace:Raycast(Vector3.new(x, 50, z), down, topRay)
	return h and math.round(h.Position.Y) or -99
end
table.move(stairs, 1, #stairs, #built + 1, built)
local builtBox = OverlapParams.new()
builtBox.FilterType, builtBox.FilterDescendantsInstances = Enum.RaycastFilterType.Include, built
local probe = Instance.new("Part")
probe.Size, probe.Anchored, probe.CanCollide, probe.Transparency =
	Vector3.new(4.6, 2, 4.6), true, false, 1
probe.Parent = workspace

local nx, nz, ny = (X1 - X0) / CELL, (Z1 - Z0) / CELL, (Y1 - Y0) / CELL
local grass: { { number } }, wet: { { boolean } } = {}, {}
local lawns, blocked, waters = 0, 0, 0
for i = 1, nx do
	grass[i], wet[i] = {}, {}
	local x = X0 + (i - 0.5) * CELL
	for k = 1, nz do
		local z = Z0 + (k - 0.5) * CELL
		grass[i][k], wet[i][k] = -99, false
		local inside = (x / RX) ^ 2 + (z / RY) ^ 2
		if inside > 1.2 then
			continue
		end
		local here = level(x, z)
		local even = true
		for _, d in { { EDGE, 0 }, { -EDGE, 0 }, { 0, EDGE }, { 0, -EDGE } } do
			if level(x + d[1], z + d[2]) ~= here then
				even = false
			end
		end
		local cave = here < 6 and x > CAVE[1] and x < CAVE[2] and z > CAVE[3] and z < CAVE[4]
		local pond = ((x - POOL[1]) / POOL[3]) ^ 2 + ((z - POOL[2]) / POOL[4]) ^ 2 < 1
		local channel = x > CHANNEL[1] and x < CHANNEL[2] and z < CHANNEL[3]
		local pool = here > 38 and (pond or channel)
		if here > -90 and even and not cave and not pool then
			local clear = not nearRoad(x, here, z)
			if clear then
				local at = CFrame.new(x, here + 1.1, z)
				if #workspace:GetPartBoundsInBox(at, probe.Size, builtBox) > 0 then
					probe.CFrame = at
					clear = #workspace:GetPartsInPart(probe, builtBox) == 0
				end
			end
			if clear then
				grass[i][k] = here
				lawns += 1
			else
				blocked += 1
			end
		end
		if inside < 0.972 ^ 2 and (here < -90 or not even and here <= 5) then
			wet[i][k] = true
			waters += 1
		end
	end
	if i % 12 == 0 then
		task.wait()
	end
end
probe:Destroy()

-- a full cell's surface stands 2 studs above its top, so a height becomes a share of the cell under it
local function share(height: number, bottom: number): number
	return math.clamp((height - 2 - bottom) / CELL, 0, 1)
end
for i0 = 1, nx, 24 do
	local wide = math.min(24, nx - i0 + 1)
	local mats, amount = {}, {}
	for i = 1, wide do
		mats[i], amount[i] = {}, {}
		for j = 1, ny do
			mats[i][j], amount[i][j] = {}, {}
			local bottom = Y0 + (j - 1) * CELL
			for k = 1, nz do
				local g = grass[i0 + i - 1][k]
				local m, v = M.Air, 0
				if g > -90 then
					v = if bottom < g - 8 then 0 else share(g + LIFT, bottom)
					m = if v > 0 then M.Grass else M.Air
				elseif wet[i0 + i - 1][k] and bottom >= -8 then
					v = share(WATER, bottom)
					m = if v > 0 then M.Water else M.Air
				end
				mats[i][j][k], amount[i][j][k] = m, v
			end
		end
	end
	local from = Vector3.new(X0 + (i0 - 1) * CELL, Y0, Z0)
	local to = Vector3.new(X0 + (i0 - 1 + wide) * CELL, Y1, Z1)
	T:WriteVoxels(Region3.new(from, to), CELL, mats, amount)
	task.wait()
end
T.Decoration, T.GrassLength = true, 0.55
T:SetMaterialColor(M.Grass, GREEN)
-- deeper blue and bigger waves than the main islands, still clear enough to see the bed
T.WaterColor, T.WaterReflectance, T.WaterTransparency = Color3.fromRGB(14, 104, 138), 1, 0.72
T.WaterWaveSize, T.WaterWaveSpeed = 0.42, 16
return `lawn cells {lawns} kept clear {blocked} water {waters} tops {#tops} built {#built}`
