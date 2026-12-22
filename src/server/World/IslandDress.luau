--!strict
-- Swaps a floating island's models for the textured set made by
-- assets/world/islands/refine_island.py, piece for piece in the same places.
-- Edit mode, command bar:
--   require(game.ServerScriptService.Server.World.IslandDress:Clone()).applyAll("A")
--   require(game.ServerScriptService.Server.World.IslandDress:Clone()).undoAll()
-- or one island with apply("IslandA1") and undo("IslandA1"). applyAll("Arena") does the
-- arenas' islands, which keep their plants out of the bases by themselves, and
-- apply("Hub") the hub's. For the floating ones, undo WorldDress first and
-- apply it again after, so its grass follows the new ground.
-- After an arena or the hub, either way, run WorldDress.addLedges() so the slabs
-- under the grass edge follow it.
-- The old pieces wait in ServerStorage and undo() puts them back. Not run by the game.

local AssetService = game:GetService("AssetService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local ServerStorage = game:GetService("ServerStorage")

-- A copy, since require() keeps the first version it saw.
local fresh = ReplicatedStorage.Shared.Config:Clone()
fresh.Name = "ConfigForIslandDress"
fresh.Parent = ReplicatedStorage.Shared
local POOLS = (require :: any)(fresh).PondWater.Build.IslandPools
fresh:Destroy()

local KITS = "IslandKits" -- ServerStorage: one Model per kind of island, at 1:1
local KEPT = "IslandOriginals" -- ServerStorage: the pieces taken off, by island
local NEW = "Dressed" -- attribute on a new piece
-- Pieces with no old counterpart copy how this one behaves.
local LIKE = {
	LeafCards = "Leaves",
	LeafCardsa = "Leavesa",
	LeafCardsb = "Leavesb",
	Fringe = "Lip",
	Soil = "Lip",
}
-- Two shared pieces far apart fix where the kit goes and which way it faces.
local FROM, TO = "FloatRock1", "FloatRock3"

local IslandDress = {}

local function storage(name: string): Instance
	local found = ServerStorage:FindFirstChild(name)
	if found == nil then
		found = Instance.new("Folder")
		found.Name = name
		found.Parent = ServerStorage
	end
	return found
end

-- An island's model, and what its pieces' names start with.
local function find(islandName: string): (Instance, string)
	if islandName == "Hub" or string.match(islandName, "^Arena") then
		return (workspace :: any).World[islandName].Island, "Main_World_Base_Island_"
	end
	local kind = string.match(islandName, "^Island(%a)")
	return (workspace :: any).Scenery.Islands[islandName], `Floating_Island_{kind}_`
end

local function piece(model: Instance, prefix: string, name: string): MeshPart
	return (model :: any)[prefix .. name]
end

-- Kit space to the world: a move and a turn about Y, after a scale.
local function frameOf(kit: Instance, island: Instance, prefix: string): (CFrame, number)
	local kitFrom = piece(kit, prefix, FROM).Position
	local kitWay = piece(kit, prefix, TO).Position - kitFrom
	local from = piece(island, prefix, FROM).Position
	local way = piece(island, prefix, TO).Position - from
	local scale = way.Magnitude / kitWay.Magnitude
	local turn = CFrame.Angles(0, math.atan2(way.X, way.Z) - math.atan2(kitWay.X, kitWay.Z), 0)
	return CFrame.new(from) * turn * CFrame.new(-kitFrom * scale), scale
end

-- How high the ground may be at a spot of the model: a bowl under each pool.
local function ceiling(kind: string, at: Vector3): number
	local top = math.huge
	local radius = POOLS[kind].Radius
	for _, fall in POOLS[kind].Falls do
		local out = Vector3.new(-math.cos(fall[1]), 0, math.sin(fall[1]))
		local across = math.abs(at.X * out.Z - at.Z * out.X)
		local along = at:Dot(out)
		local middle = fall[2] + POOLS.Overhang - radius * math.sqrt(1 - POOLS.Spill ^ 2)
		-- Round behind the middle, and straight out over the lip in front of it.
		local past = math.sqrt(across ^ 2 + (along - middle) ^ 2) - radius
		if along > middle then
			past = math.min(past, across - radius * POOLS.Spill)
		end
		top = math.min(top, POOLS.Bed + math.max(0, past - POOLS.Margin) * POOLS.Bank)
	end
	return top
end

-- Adds ground with the pools dug out of it, and no blades in them, to a kit.
-- `islandName` is an island of that kind still wearing its first ground.
function IslandDress.digPools(islandName: string)
	assert(RunService:IsEdit(), "Edit mode only")
	local kind = string.match(islandName, "^Island(%a)") :: string
	local island, prefix = find(islandName)
	local kit = (storage(KITS) :: any)[prefix .. "Kit"]
	local frame, scale = frameOf(kit, island, prefix)
	for _, name in { "Grass", "Tufts" } do
		assert(not kit:FindFirstChild(prefix .. name), "Already dug")
		local old = piece(island, prefix, name)
		local mesh = AssetService:CreateEditableMeshAsync(
			(old :: any).MeshContent,
			{ FixedSize = false } :: any
		) :: any
		local spots: { [number]: Vector3 } = {}
		for _, vertex in mesh:GetVertices() do
			local at = mesh:GetPosition(vertex) * (old.Size / old.MeshSize)
			spots[vertex] = frame:PointToObjectSpace(old.CFrame * at) / scale
		end
		if name == "Tufts" then
			for _, face in mesh:GetFaces() do
				for _, vertex in mesh:GetFaceVertices(face) do
					if ceiling(kind, spots[vertex]) <= POOLS.Bed then
						mesh:RemoveFace(face)
						break
					end
				end
			end
			mesh:RemoveUnused()
		end
		local low, high = Vector3.one * math.huge, -Vector3.one * math.huge
		for _, vertex in mesh:GetVertices() do
			local at = spots[vertex]
			local top = ceiling(kind, at)
			if name == "Grass" and at.Y > top then
				at = Vector3.new(at.X, top, at.Z)
				spots[vertex] = at
			end
			low, high = low:Min(at), high:Max(at)
		end
		local centre = (low + high) / 2
		for _, vertex in mesh:GetVertices() do
			mesh:SetPosition(vertex, spots[vertex] - centre)
		end
		local result, id = AssetService:CreateAssetAsync(
			mesh,
			Enum.AssetType.Mesh,
			{ Name = prefix .. name .. "_Pools" } :: any
		)
		assert(result == Enum.CreateAssetResult.Success, `{name}: {result}`)
		local made = AssetService:CreateMeshPartAsync(
			Content.fromAssetId(id),
			{
				CollisionFidelity = old.CollisionFidelity,
				RenderFidelity = old.RenderFidelity,
			} :: any
		)
		local new = old:Clone()
		new:ApplyMesh(made)
		new.TextureID = old.TextureID
		new.Size = high - low
		new.CFrame = CFrame.new(centre)
		new.Parent = kit
		made:Destroy()
		mesh:Destroy()
	end
end

function IslandDress.apply(islandName: string)
	assert(RunService:IsEdit(), "Edit mode only")
	local island, prefix = find(islandName)
	local originals = storage(KEPT)
	assert(not originals:FindFirstChild(islandName), "Already applied: undo() first")

	local kit = (storage(KITS) :: any)[prefix .. "Kit"]
	local own = kit:FindFirstChild(islandName) -- pieces only this island gets
	local templates = if own then own:GetChildren() else {}
	for _, template in kit:GetChildren() do
		if own == nil or not own:FindFirstChild(template.Name) then
			table.insert(templates, template)
		end
	end

	local frame, scale = frameOf(kit, island, prefix)

	local aside = Instance.new("Folder")
	aside.Name = islandName
	aside.Parent = originals
	for _, template in templates do
		if not template:IsA("MeshPart") then
			continue
		end
		local name = string.sub(template.Name, #prefix + 1)
		local old = island:FindFirstChild(template.Name)
		if old == nil and LIKE[name] == nil then
			continue -- far islands never had this piece
		end
		local like = old or piece(island, prefix, LIKE[name])
		local new = template:Clone()
		new.Size = template.Size * scale
		new.CFrame = frame * CFrame.new(template.Position * scale) * template.CFrame.Rotation
		new.Anchored = true
		new.CanCollide = like.CanCollide
		new.CanQuery = like.CanQuery
		new.CanTouch = like.CanTouch
		new.CastShadow = like.CastShadow
		new:SetAttribute(NEW, true)
		new.Parent = island
		if old then
			old.Parent = aside
		end
	end
end

function IslandDress.undo(islandName: string)
	assert(RunService:IsEdit(), "Edit mode only")
	local island = find(islandName)
	local aside = (storage(KEPT) :: any)[islandName]
	for _, part in island:GetChildren() do
		if part:GetAttribute(NEW) then
			part:Destroy()
		end
	end
	for _, part in aside:GetChildren() do
		part.Parent = island
	end
	aside:Destroy()
end

-- Every island of a kind ("A", "B" or "Arena") that isn't dressed yet; returns how many.
function IslandDress.applyAll(kind: string): number
	local done = 0
	local from = if kind == "Arena" then workspace.World else workspace.Scenery.Islands
	local start = if kind == "Arena" then "^Arena" else `^Island{kind}`
	for _, island in (from :: any):GetChildren() do
		if string.match(island.Name, start) and not storage(KEPT):FindFirstChild(island.Name) then
			IslandDress.apply(island.Name)
			done += 1
		end
	end
	return done
end

function IslandDress.undoAll(): number
	local names = storage(KEPT):GetChildren()
	for _, aside in names do
		IslandDress.undo(aside.Name)
	end
	return #names
end

return IslandDress
