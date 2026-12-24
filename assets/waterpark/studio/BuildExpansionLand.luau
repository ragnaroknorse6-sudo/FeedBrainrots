--!strict
-- Bigger waterpark, part 1: puts the old land in ServerStorage, dresses the new meshes and plants trees, bushes, flowers and vines.
-- Run once in Studio's command bar (Edit) after importing WP_EXPANSION_LAND.fbx and WP_EXPANSION_PLANTS.fbx.
assert(game.PlaceId == 0, "test place only")
local ServerStorage = game:GetService("ServerStorage")
local land = workspace:FindFirstChild("WP_EXPANSION_LAND") :: Model
local kit = workspace:FindFirstChild("WP_EXPANSION_PLANTS") :: Model
local id = function(n: number): string
	return "rbxassetid://" .. n
end
local GRASS = Color3.fromRGB(112, 172, 58) -- the main islands' grass
local LOOK: { [string]: { any } } = { -- colour, normal, roughness
	CliffMoss = { id(118931228447153), id(128632618525144) },
	Cliff = { id(107049090237571), id(72002953249959) },
	RoadTiles = { id(136789323038213), id(123468216930891), id(104102417439094) },
	Leaves = { id(116712827148593), id(131363489319965) },
	BushLeaves = { id(135035313218407), id(131363489319965) },
}
local function dress(part: MeshPart, look: string)
	local maps = LOOK[look]
	local s = part:FindFirstChildOfClass("SurfaceAppearance") or Instance.new("SurfaceAppearance")
	s.ColorMap, s.NormalMap, s.RoughnessMap = maps[1], maps[2], maps[3] or ""
	s.Parent = part
end

-- 1. The old land goes to storage, whole, so it can come back
local OLD = {
	"ENV_CLIFF_TIER_V01",
	"ENV_ISLAND_BASE_V01",
	"ENV_PATH_STONE_V01",
	"ENV_ROCK_V01_CLUSTERS",
	"ENV_WATERFALL_MODULE_V01_ROCKS",
	"ENV_WATERFALL_MODULE_V01_SPLASH",
	"ENV_WATERFALL_MODULE_V01_MIST",
	"ENV_WATERFALL_MODULE_V01_DROPS",
	"WATER_RIVER_SURFACE_V01",
	"WATER_EDGE_FALL_V01",
	"WATER_RAPIDS_V01",
	"ENV_TREE_V01",
	"ENV_BUSH_V01",
	"ENV_MINI_ISLAND_V01_STUDS",
}
local store = ServerStorage:FindFirstChild("WATERPARK_OLD_LAND") or Instance.new("Folder")
store.Name, store.Parent = "WATERPARK_OLD_LAND", ServerStorage
local trees: { { big: boolean, at: CFrame, k: number } } = {}
local bushes: { { at: CFrame, k: number } } = {}
local moved = 0
for _, p in workspace:GetDescendants() do
	if not p:IsA("BasePart") then
		continue
	end
	for _, name in OLD do
		if string.find(p.Name, "WATERPARK_" .. name, 1, true) == 1 then
			local where = CFrame.new(p:GetPivot().Position)
			if string.find(p.Name, "TREE_V01_%u.*__Palette") then
				local big = string.find(p.Name, "V01_A") ~= nil
				table.insert(trees, { big = big, at = where, k = p.Size.Y / (big and 21 or 13.6) })
			elseif string.find(p.Name, "BUSH_V01.*__Palette") then
				table.insert(bushes, { at = where, k = p.Size.Y / 3.7 })
			end
			p.Parent = store
			moved += 1
			break
		end
	end
end

-- 2. New land
for _, p in land:GetDescendants() do
	if not p:IsA("MeshPart") then
		continue
	end
	local n = p.Name
	p.Anchored = true
	if string.find(n, "_COL$") then
		p.CollisionFidelity = Enum.CollisionFidelity.PreciseConvexDecomposition
		p.Transparency, p.CastShadow, p.CanCollide = 1, false, true
		continue
	end
	p.CanCollide, p.CanTouch, p.CanQuery = false, false, false
	if string.find(n, "GRASS") then
		p.CollisionFidelity = Enum.CollisionFidelity.PreciseConvexDecomposition
		p.Material, p.Color, p.CanQuery = Enum.Material.Grass, GRASS, true
	elseif
		string.find(n, "CAVE")
		or string.find(n, "MOUTH")
		or string.find(n, "UNDERSIDE")
		or string.find(n, "BOTTOM")
	then
		dress(p, "Cliff")
	elseif string.find(n, "ROCK_V02") then
		dress(p, "Cliff")
		p.CollisionFidelity = Enum.CollisionFidelity.PreciseConvexDecomposition
		p.CanCollide, p.CanQuery = true, true
	elseif string.find(n, "CLIFF") then
		dress(p, "CliffMoss")
	elseif string.find(n, "TILES") then
		dress(p, "RoadTiles")
		p.Position -= Vector3.new(0, 0.08, 0)
		p.CastShadow = false
	elseif string.find(n, "KERB") then
		p.Material, p.Color = Enum.Material.Slate, Color3.fromRGB(150, 153, 163)
	elseif string.find(n, "STAIRS") then
		p.Material, p.Color = Enum.Material.Limestone, Color3.fromRGB(196, 186, 170)
	elseif string.find(n, "TWIGS") then
		p.Material, p.Color = Enum.Material.Wood, Color3.fromRGB(116, 80, 52)
	elseif string.find(n, "ROOTS") then
		p.Material, p.Color = Enum.Material.Wood, Color3.fromRGB(150, 108, 72)
	elseif string.find(n, "CRYSTALS") then
		p.Material = Enum.Material.Glass
		p.Color = if string.find(n, "GOLD")
			then Color3.fromRGB(255, 190, 70)
			else Color3.fromRGB(90, 220, 240)
		p.Reflectance = 0.15
	elseif string.find(n, "RIVER_BED") then
		p.Material, p.Color, p.CastShadow = Enum.Material.Sand, Color3.fromRGB(226, 212, 172), false
	end
end

-- 3. Plants: one mesh of each kind, repeated
local plants = Instance.new("Model")
plants.Name = "WP_EXPANSION_PLANTING"
local ORIGIN = CFrame.new(0, 60, 0)
local rng = Random.new(12)
local count = 0
local function plant(name: string, at: CFrame, k: number, look: string?)
	local source = kit:FindFirstChild(name) :: MeshPart
	local p = source:Clone()
	p.Name = name .. "_" .. count
	if look then
		dress(p, look)
		local s = p:FindFirstChildOfClass("SurfaceAppearance") :: SurfaceAppearance
		s.Color = Color3.fromHSV(
			0.2 + rng:NextNumber() * 0.12,
			rng:NextNumber(0.02, 0.22),
			rng:NextNumber(0.86, 1)
		) -- several greens
	else
		p.Material, p.Color = Enum.Material.Wood, Color3.fromRGB(128, 86, 58)
	end
	p.Size = source.Size * k
	local off = ORIGIN:ToObjectSpace(source.CFrame)
	p.PivotOffset = CFrame.new()
	p.CFrame = at * CFrame.new(off.Position * k) * off.Rotation
	-- turn around the foot of the trunk, not the middle of the leaves
	p.PivotOffset = p.CFrame:ToObjectSpace(CFrame.new(at.Position))
	p.Anchored, p.CanCollide, p.CanTouch, p.CanQuery = true, look == nil, false, look == nil
	p.Parent = plants
end
local function tree(big: boolean, at: CFrame, k: number)
	count += 1
	local n = "WATERPARK_ENV_TREE_V02_" .. (big and "A" or "B")
	local turned = at * CFrame.Angles(0, rng:NextNumber(0, 6.28), 0)
	plant(n .. "_TRUNK", turned, k)
	plant(n .. "_CROWN", turned, k, "Leaves")
end
local function bush(at: CFrame, k: number)
	count += 1
	plant(
		"WATERPARK_ENV_BUSH_V02",
		at * CFrame.Angles(0, rng:NextNumber(0, 6.28), 0),
		k,
		"BushLeaves"
	)
end
for _, t in trees do
	tree(t.big, t.at, t.k)
end
for _, b in bushes do
	bush(b.at, b.k)
end
plants.Parent = workspace
-- the lookout hill sticks out past the terrace, so a second, lower copy closes the gap down to the lawn
for _, kind in { "CLIFF", "COL" } do
	local hill = workspace:FindFirstChild("WATERPARK_ENV_CLIFF_TIER_V02_LOOKOUT_" .. kind, true)
	local name = "WATERPARK_ENV_CLIFF_TIER_V02_LOOKOUT_FOOT_" .. kind
	if hill and hill:IsA("BasePart") and not workspace:FindFirstChild(name, true) then
		local foot = hill:Clone()
		foot.Name = name
		foot.CFrame = hill.CFrame - Vector3.new(0, 5.5, 0)
		foot.Parent = hill.Parent
	end
end
for _, p in kit:GetChildren() do
	(p :: BasePart).Transparency = 1
	(p :: BasePart).CanCollide = false
end
kit.Parent = ServerStorage
return `moved {moved} trees {#trees} bushes {#bushes} pieces {#plants:GetChildren()}`
