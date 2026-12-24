--!strict
-- Bigger waterpark, part 3: trees, bushes and flowers on the new land, clear of plots, roads and buildings. Moves clouds off the new rim.
-- Run after BuildExpansionTerrain. Safe to run again: it rebuilds only its own model.
assert(game.PlaceId == 0, "test place only")
local AssetService = game:GetService("AssetService")
local land = workspace:FindFirstChild("WP_EXPANSION_LAND") :: Model
local planting = workspace:FindFirstChild("WP_EXPANSION_PLANTING") :: Model
local RX, RY = 300, 279
local PLOTS = { -- x, z, radius: kept empty for later
	{ 240, 52, 29 },
	{ 208, 152, 30 },
	{ 64, 234, 28 },
	{ 158, -192, 29 },
	{ 62, -232, 28 },
	{ -178, -178, 29 },
	{ -252, 22, 28 },
	{ -212, 144, 29 },
	{ -100, 228, 26 },
}
local WANT = { tree = 34, bush = 34, flower = 40 }
local rng = Random.new(31)

local old = workspace:FindFirstChild("WP_EXPANSION_PLANTING_NEW")
if old then
	old:Destroy()
end
local model = Instance.new("Model")
model.Name = "WP_EXPANSION_PLANTING_NEW"

local tiles = land:FindFirstChild("WATERPARK_ENV_ROAD_V02_TILES", true) :: MeshPart
local mesh = AssetService:CreateEditableMeshAsync(tiles.MeshContent)
local grow = tiles.Size / mesh:GetSize()
local road: { Vector3 } = {}
for _, v in mesh:GetVertices() do
	table.insert(road, tiles.CFrame * (mesh:GetPosition(v) * grow))
end
mesh:Destroy()

local tops: { Instance } = {}
local kinds: { [string]: { { BasePart } } } = { tree = {}, bush = {}, flower = {} }
for _, p in land:GetDescendants() do
	if
		p:IsA("BasePart")
		and string.find(p.Name, "_COL$")
		and not string.find(p.Name, "BED")
		and not string.find(p.Name, "STAIRS")
	then
		table.insert(tops, p)
	end
end
for _, p in planting:GetChildren() do
	local trunk = string.match(p.Name, "^(.*)_TRUNK(_%d+)$")
	if trunk then
		local number = string.match(p.Name, "_%d+$") :: string
		table.insert(
			kinds.tree,
			{ p :: BasePart, planting:FindFirstChild(trunk .. "_CROWN" .. number) :: BasePart }
		)
	elseif string.find(p.Name, "BUSH_V02") then
		table.insert(kinds.bush, { p :: BasePart })
	end
end
for _, p in workspace:GetDescendants() do
	if p:IsA("MeshPart") and string.find(p.Name, "ENV_FLOWERS_V01.*__Palette") then
		table.insert(kinds.flower, { p })
	end
end
local ray = RaycastParams.new()
ray.FilterType, ray.FilterDescendantsInstances = Enum.RaycastFilterType.Include, tops
local function ground(x: number, z: number): number?
	local hit = workspace:Raycast(Vector3.new(x, 60, z), Vector3.new(0, -62, 0), ray)
	return hit and hit.Position.Y
end
local taken: { { p: Vector3, r: number } } = {}
local function free(x: number, z: number, r: number, plotGap: number): number?
	local y = ground(x, z)
	if not y or y < 3 then
		return nil
	end
	for a = 0, 5 do
		local other = ground(x + (r + 2) * math.cos(a * 1.047), z + (r + 2) * math.sin(a * 1.047))
		if not other or math.abs(other - y) > 0.5 then
			return nil
		end
	end
	for _, plot in PLOTS do
		if (x - plot[1]) ^ 2 + (z - plot[2]) ^ 2 < (plot[3] + plotGap) ^ 2 then
			return nil
		end
	end
	for _, q in road do
		if (q.X - x) ^ 2 + (q.Z - z) ^ 2 < (r + 2) ^ 2 then
			return nil
		end
	end
	for _, t in taken do
		if (t.p.X - x) ^ 2 + (t.p.Z - z) ^ 2 < (t.r + r) ^ 2 then
			return nil
		end
	end
	local near =
		workspace:GetPartBoundsInBox(CFrame.new(x, y + 5, z), Vector3.new(r * 2 + 2, 8, r * 2 + 2))
	for _, p in near do
		if p ~= workspace.Terrain and p.Size.X < 150 then -- island-wide meshes cover everything
			return nil
		end
	end
	return y
end
local made = {}
local function put(kind: string, r: number, plotGap: number, inner: number)
	local done = 0
	for _ = 1, 4000 do
		if done >= WANT[kind] then
			break
		end
		local a, d = rng:NextNumber(0, 6.283), math.sqrt(rng:NextNumber(inner ^ 2, 0.93))
		local x, z = RX * d * math.cos(a), RY * d * math.sin(a)
		local y = free(x, z, r, plotGap)
		if not y then
			continue
		end
		done += 1
		local source = kinds[kind][rng:NextInteger(1, #kinds[kind])]
		local foot = CFrame.new(source[1]:GetPivot().Position)
		local at = CFrame.new(x, y, z) * CFrame.Angles(0, rng:NextNumber(0, 6.283), 0)
		for _, part in source do
			local copy = part:Clone()
			copy.Name = string.gsub(part.Name, "_%d+", "_N" .. done, 1)
			copy:PivotTo(at * foot:ToObjectSpace(part:GetPivot()))
			copy.Parent = model
		end
		table.insert(taken, { p = Vector3.new(x, y, z), r = r })
	end
	made[kind] = done
end
put("tree", 6, 9, 0.6)
put("bush", 3, 4, 0.55)
put("flower", 1.5, 2, 0.55)
model.Parent = workspace

-- clouds: outside the rim
local moved = 0
for _, p in workspace:GetDescendants() do
	if p:IsA("BasePart") and string.find(p.Name, "ENV_CLOUD_V01") then
		local at = p.Position
		local d = math.sqrt((at.X / RX) ^ 2 + (at.Z / RY) ^ 2)
		if d < 1.35 then
			p.Position = Vector3.new(at.X * 1.4 / d, at.Y, at.Z * 1.4 / d)
			moved += 1
		end
	end
end
print(`Planted {made.tree} trees, {made.bush} bushes, {made.flower} flowers; moved {moved} clouds`)
