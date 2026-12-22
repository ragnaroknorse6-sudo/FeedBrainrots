--!strict
-- Takes trees, bushes, stones, flowers and loose path pieces out of every base's
-- footprint. Edit mode, command bar (undo this before WorldDress.undo()):
--   require(game.ServerScriptService.Server.World.BaseClear:Clone()).apply()
--   require(game.ServerScriptService.Server.World.BaseClear:Clone()).undo()
-- The islands' plants are one mesh per kind, so a trimmed copy is published for
-- each. What is taken off waits in ServerStorage. Not run by the game.

local AssetService = game:GetService("AssetService")
local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local ServerStorage = game:GetService("ServerStorage")

local fresh = ReplicatedStorage.Shared.Config:Clone()
fresh.Name = "ConfigForBaseClear"
fresh.Parent = ReplicatedStorage.Shared
local Config = (require :: any)(fresh)
fresh:Destroy()

local LOOK = Config.PondWater.Build
local HALF = Config.World.SocketSize.X / 2 + LOOK.BaseMargin
local KEPT = "BaseOriginals"
local NEW = "Trimmed"
local ISLAND = "Main_World_Base_Island_"
local LOOSE = { "Bushes", "Stones", "Tufts" }
local TREES = { "Trunks", "Leavesa", "Leavesb" }

type Piece = { faces: { number }, low: Vector3, high: Vector3, hit: boolean }
type Cut = { part: MeshPart, mesh: any, scale: Vector3, pieces: { Piece } }

local BaseClear = {}

local function inBase(at: Vector3, sockets: { BasePart }): boolean
	for _, socket in sockets do
		local spot = socket.CFrame:PointToObjectSpace(at)
		if
			math.abs(spot.X) < HALF
			and math.abs(spot.Z) < HALF
			and math.abs(spot.Y) < LOOK.BaseHeight
		then
			return true
		end
	end
	return false
end

-- A mesh as its loose pieces, each marked if any of it is in a base.
local function open(part: MeshPart, sockets: { BasePart }): Cut
	local mesh = AssetService:CreateEditableMeshAsync(
		(part :: any).MeshContent,
		{ FixedSize = false } :: any
	) :: any
	local scale = part.Size / part.MeshSize
	-- Corners split for shading share a place, so join by place.
	local rootOf: { number } = {}
	local idOf: { [Vector3]: number } = {}
	local placeOf: { [number]: number } = {}
	local spots: { Vector3 } = {}
	local function find(a: number): number
		while rootOf[a] ~= a do
			rootOf[a] = rootOf[rootOf[a]]
			a = rootOf[a]
		end
		return a
	end
	for _, vertex in mesh:GetVertices() do
		local at = mesh:GetPosition(vertex)
		local key =
			Vector3.new(math.round(at.X * 200), math.round(at.Y * 200), math.round(at.Z * 200))
		if idOf[key] == nil then
			table.insert(rootOf, #rootOf + 1)
			table.insert(spots, part.CFrame * (at * scale))
			idOf[key] = #rootOf
		end
		placeOf[vertex] = idOf[key]
	end
	local faces = mesh:GetFaces()
	local first: { number } = {}
	for index, face in faces do
		local corners = mesh:GetFaceVertices(face)
		local a = find(placeOf[corners[1]])
		for k = 2, 3 do
			rootOf[find(placeOf[corners[k]])] = a
		end
		first[index] = placeOf[corners[1]]
	end
	local byRoot: { [number]: Piece } = {}
	local pieces: { Piece } = {}
	for id, spot in spots do
		local root = find(id)
		local piece = byRoot[root]
		if piece == nil then
			piece = { faces = {}, low = spot, high = spot, hit = false }
			byRoot[root] = piece
			table.insert(pieces, piece)
		end
		piece.low, piece.high = piece.low:Min(spot), piece.high:Max(spot)
		piece.hit = piece.hit or inBase(spot, sockets)
	end
	for index, face in faces do
		table.insert(byRoot[find(first[index])].faces, face)
	end
	return { part = part, mesh = mesh, scale = scale, pieces = pieces }
end

local function setAside(item: Instance, kept: Instance)
	local note = Instance.new("ObjectValue")
	note.Name = item.Name
	note.Value = item.Parent
	note.Parent = kept
	item.Parent = note
end

-- Publishes what is left of a mesh and puts it in the old one's place.
local function close(cut: Cut, kept: Instance): number
	local gone = 0
	for _, piece in cut.pieces do
		if piece.hit then
			gone += 1
			for _, face in piece.faces do
				cut.mesh:RemoveFace(face)
			end
		end
	end
	if gone == 0 then
		cut.mesh:Destroy()
		return 0
	end
	cut.mesh:RemoveUnused()
	local low, high = Vector3.one * math.huge, -Vector3.one * math.huge
	for _, vertex in cut.mesh:GetVertices() do
		local at = cut.mesh:GetPosition(vertex)
		low, high = low:Min(at), high:Max(at)
	end
	local centre = (low + high) / 2
	for _, vertex in cut.mesh:GetVertices() do
		cut.mesh:SetPosition(vertex, cut.mesh:GetPosition(vertex) - centre)
	end
	local part = cut.part
	local result, id = AssetService:CreateAssetAsync(
		cut.mesh,
		Enum.AssetType.Mesh,
		{ Name = part.Name .. "_Trimmed" } :: any
	)
	assert(result == Enum.CreateAssetResult.Success, `{part:GetFullName()}: {result}`)
	local made = AssetService:CreateMeshPartAsync(
		Content.fromAssetId(id),
		{
			CollisionFidelity = part.CollisionFidelity,
			RenderFidelity = part.RenderFidelity,
		} :: any
	)
	local new = part:Clone()
	new:ApplyMesh(made)
	new.TextureID = part.TextureID -- ApplyMesh takes the bare mesh's
	new.Size = (high - low) * cut.scale
	new.CFrame = part.CFrame * CFrame.new(centre * cut.scale)
	new:SetAttribute(NEW, true)
	new.Parent = part.Parent
	setAside(part, kept)
	made:Destroy()
	cut.mesh:Destroy()
	return gone
end

-- One arena's planted meshes. A tree goes whole: its trunk and all its crown.
function BaseClear.plants(arena: Model, sockets: { BasePart }, kept: Instance): { [string]: number }
	local island = (arena :: any).Island
	local report = {}
	for _, name in LOOSE do
		local part = island:FindFirstChild(ISLAND .. name)
		if part then
			report[name] = close(open(part, sockets), kept)
		end
	end
	local cuts: { Cut } = {}
	for _, name in TREES do
		table.insert(cuts, open(island[ISLAND .. name], sockets))
		task.wait()
	end
	local trunks = cuts[1].pieces
	local crown: { [Piece]: { Piece } } = {}
	for index = 2, #cuts do
		for _, leaf in cuts[index].pieces do
			local middle = (leaf.low + leaf.high) / 2
			local best, near = nil :: Piece?, math.huge
			for _, trunk in trunks do
				local top = (trunk.low + trunk.high) / 2
				local gap = (Vector3.new(top.X, trunk.high.Y, top.Z) - middle).Magnitude
				if gap < near then
					best, near = trunk, gap
				end
			end
			if best then
				crown[best] = crown[best] or {}
				table.insert(crown[best], leaf)
				best.hit = best.hit or leaf.hit
			end
		end
	end
	for trunk, leaves in crown do
		for _, leaf in leaves do
			leaf.hit = trunk.hit
		end
	end
	for index, name in TREES do
		report[name] = close(cuts[index], kept)
	end
	return report
end

local function halfAcross(part: BasePart, way: Vector3): number
	local size, cf = part.Size / 2, part.CFrame
	return math.abs(cf.RightVector:Dot(way)) * size.X
		+ math.abs(cf.UpVector:Dot(way)) * size.Y
		+ math.abs(cf.LookVector:Dot(way)) * size.Z
end

-- Separate parts. Path bricks may run up to a base, but not through its floor.
local function overlaps(part: BasePart, socket: BasePart): boolean
	local cf = socket.CFrame
	local spot = cf:PointToObjectSpace(part.Position)
	local reach = HALF + part.Size.Magnitude
	if math.abs(spot.X) > reach or math.abs(spot.Z) > reach then
		return false
	end
	local ground = cf.Position.Y - socket.Size.Y / 2
	local up = halfAcross(part, Vector3.yAxis)
	if part.Position.Y - up > ground + LOOK.BaseHeight or part.Position.Y + up < ground - 1 then
		return false
	end
	if part.Name == "Brick" then
		local half = HALF - LOOK.BaseMargin
		return math.abs(spot.X) < half
			and math.abs(spot.Z) < half
			and part.Position.Y + up > ground + LOOK.BaseFloor
	end
	return math.abs(spot.X) < HALF + halfAcross(part, cf.RightVector)
		and math.abs(spot.Z) < HALF + halfAcross(part, cf.LookVector)
end

function BaseClear.overlapping(): { BasePart }
	local sockets = CollectionService:GetTagged(Config.World.PlotSocketTag) :: { any }
	local found = {}
	for _, arena in (workspace :: any).World:GetChildren() do
		local paths = arena:FindFirstChild("Paths")
		for _, part in if paths then paths:GetDescendants() else {} do
			if part:IsA("BasePart") and part.Transparency < 1 then
				for _, socket in sockets do
					if overlaps(part, socket) then
						table.insert(found, part)
						break
					end
				end
			end
		end
	end
	return found
end

function BaseClear.apply()
	assert(RunService:IsEdit(), "Edit mode only")
	assert(not ServerStorage:FindFirstChild(KEPT), "Already applied: undo() first")
	local kept = Instance.new("Folder")
	kept.Name = KEPT
	kept.Parent = ServerStorage
	for _, part in BaseClear.overlapping() do
		setAside(part, kept)
	end
	for _, arena in (workspace :: any).World:GetChildren() do
		local sockets = arena:FindFirstChild("PlotSockets")
		if sockets then
			print(`[BaseClear] {arena.Name}`, BaseClear.plants(arena, sockets:GetChildren(), kept))
		end
	end
end

function BaseClear.undo(): number
	assert(RunService:IsEdit(), "Edit mode only")
	for _, part in (workspace :: any).World:GetDescendants() do
		if part:GetAttribute(NEW) then
			part:Destroy()
		end
	end
	local kept = (ServerStorage :: any)[KEPT]
	local restored = 0
	for _, note in kept:GetChildren() do
		for _, item in note:GetChildren() do
			item.Parent = note.Value
			restored += 1
		end
	end
	kept:Destroy()
	return restored
end

return BaseClear
