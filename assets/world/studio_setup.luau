-- Builds Workspace.World from the world kit (step W2). Run in Studio in Edit
-- mode (command bar or the MCP execute_luau tool), with Rojo connected. Safe to
-- run again: it rebuilds Workspace.World from the templates.
--
-- Needs WorldKit_bundle.fbx imported with the 3D Importer (in Workspace or
-- ServerStorage), and a bubble generator model tagged in Workspace or saved as
-- ServerStorage.GeneratorTemplate. All positions come from Config.World.
-- Player plots are not built here: PlotService puts one on a socket when a
-- player joins.

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")

-- A clone, so a rerun sees the current Config and not Studio's require cache.
-- It sits in Shared while required: Config modules require their siblings.
local configCopy = ReplicatedStorage.Shared.Config:Clone()
configCopy.Name = "ConfigForWorldBuild"
configCopy.Parent = ReplicatedStorage.Shared
local Config = require(configCopy)
local World = Config.World
local GeneratorTag = Config.Bubbles.Generator.Tag

local bundle = workspace:FindFirstChild("WorldKit_bundle")
	or ServerStorage:FindFirstChild("WorldKit")
assert(bundle, "import assets/world/WorldKit_bundle.fbx first")
bundle.Name = "WorldKit"
bundle.Parent = ServerStorage

-- Studio imports the kit turned 180 degrees about the scene origin, which is
-- the bundle's pivot and every piece's own origin.
local origin = bundle:GetPivot()
local UNTURN = CFrame.Angles(0, math.pi, 0)

local pieces: { [string]: { MeshPart } } = {}
for _, part in bundle:GetDescendants() do
	if part:IsA("MeshPart") then
		local piece = assert(part.Name:match("^(.*)_%a+$"), part.Name)
		pieces[piece] = pieces[piece] or {}
		table.insert(pieces[piece], part)
	end
end

-- Meshes players walk through: thin accents on the ground, and sky scenery.
local ACCENTS = { Path = true, Pink = true, Purple = true, White = true }
local ISLANDS = { Hub_Base = true, Arena_Base = true }

local function place(name: string, target: CFrame, parent: Instance, solid: boolean): Model
	local model = Instance.new("Model")
	model.Name = name
	for _, source in assert(pieces[name], `no piece "{name}" in the kit`) do
		local color = source.Name:match("_(%a+)$")
		local part = source:Clone()
		part.CFrame = target * UNTURN * origin:ToObjectSpace(source.CFrame)
		part.Color = assert(World.KitColors[color], `no colour "{color}"`)
		part.Material = Enum.Material.SmoothPlastic
		part.Anchored = true
		part.CanCollide = solid and not (ISLANDS[name] and ACCENTS[color])
		part.CanTouch = false
		part.CastShadow = solid
		if color == "Grass" and solid then
			part.CollisionFidelity = Enum.CollisionFidelity.PreciseConvexDecomposition
		end
		part.Parent = model
	end
	model.WorldPivot = target
	model.Parent = parent
	return model
end

-- Spreads a position away from the hub's centre, keeping its height.
local function spread(position: Vector3): Vector3
	return position * Vector3.new(World.HubScale, 1, World.HubScale)
end

local function at(position: Vector3, yawDegrees: number): CFrame
	return CFrame.new(position) * CFrame.Angles(0, math.rad(yawDegrees), 0)
end

local function marker(
	name: string,
	size: Vector3,
	cframe: CFrame,
	tag: string,
	parent: Instance
): Part
	local part = Instance.new("Part")
	part.Name = name
	part.Size = size
	part.CFrame = cframe
	part.Transparency = World.MarkerTransparency
	part.Anchored = true
	part.CanCollide = false
	part.CanTouch = false
	part.CanQuery = false
	part.CastShadow = false
	CollectionService:AddTag(part, tag)
	part.Parent = parent
	return part
end

local function folder(name: string, parent: Instance): Folder
	local result = Instance.new("Folder")
	result.Name = name
	result.Parent = parent
	return result
end

-- One generator model is the template for every arena's.
local generator = ServerStorage:FindFirstChild("GeneratorTemplate")
if generator == nil then
	for _, tagged in CollectionService:GetTagged(GeneratorTag) do
		if tagged:IsA("Model") and tagged:IsDescendantOf(workspace) then
			generator = tagged
			break
		end
	end
	assert(generator, "no bubble generator model tagged in Workspace")
	generator.Name = "GeneratorTemplate"
	generator.Parent = ServerStorage
end

local old = workspace:FindFirstChild("World")
if old then
	old:Destroy()
end
local world = folder("World", workspace)

-- Built by assets/world/launchpad/studio_setup.luau.
local padModel = ServerStorage:FindFirstChild("LaunchPadModel") :: Model
assert(padModel, "run assets/world/launchpad/studio_setup.luau first")

-- Hub
local hub = Instance.new("Model")
hub.Name = "Hub"
hub.Parent = world
local island = place("Hub_Base", at(Vector3.zero, 0), hub, true)
for _, part in island:GetChildren() do
	-- Wider, not taller. The kit's meshes stand upright, so Y is the height.
	part.Size = spread(part.Size)
	part.CFrame = part.CFrame.Rotation + spread(part.Position)
end
-- Always streamed in, so the islands show from high in a flight.
island.ModelStreamingMode = Enum.ModelStreamingMode.Persistent
for _, entry in World.HubProps do
	place(entry.piece, at(spread(entry.position), entry.yawDegrees), hub, true)
end
for index, bearing in World.ArenaBearingsDegrees do
	local direction = at(Vector3.zero, bearing).LookVector
	local pad = padModel:Clone()
	pad:PivotTo(
		at(
			direction * World.LaunchPadRadius * World.HubScale - Vector3.yAxis * World.LaunchPadSink,
			bearing
		)
	)
	pad.Parent = hub
	pad.Name = `LaunchPad{index}`
	CollectionService:AddTag(pad, Config.Drop.Launch.PadTag)
end

-- Arenas
for arena, bearing in World.ArenaBearingsDegrees do
	local centre = at(Vector3.zero, bearing).LookVector * World.ArenaDistance
	local model = Instance.new("Model")
	model.Name = `Arena{arena}`
	model.Parent = world
	local ground = place("Arena_Base", at(centre, 0), model, true)
	ground.ModelStreamingMode = Enum.ModelStreamingMode.Persistent

	local sockets = folder("PlotSockets", model)
	for index = 1, World.PlotsPerArena do
		local angle = (index - 1) / World.PlotsPerArena * 2 * math.pi
		local position = centre
			+ Vector3.new(math.cos(angle), 0, -math.sin(angle)) * World.PlotRadius
			+ Vector3.yAxis * World.PlotHeight
		-- A socket's front faces the arena's generator.
		local cframe = CFrame.lookAt(position, Vector3.new(centre.X, position.Y, centre.Z))
		local socket =
			marker(`PlotSocket{index}`, World.SocketSize, cframe, World.PlotSocketTag, sockets)
		socket:SetAttribute(World.RidgeIdAttribute, arena)
	end

	-- One fixed generator per arena: its spawn point is the centre.
	local point = marker(
		"GeneratorPoint",
		World.GeneratorPointSize,
		CFrame.new(centre + Vector3.yAxis * World.GeneratorPointHeight),
		World.GeneratorPointTag,
		folder("GeneratorPoints", model)
	)
	point:SetAttribute(World.RidgeIdAttribute, arena)

	-- The generator stands in the middle, on the ground.
	local copy = generator:Clone()
	copy.Name = "BubbleGenerator"
	copy:ScaleTo(copy:GetScale() * World.GeneratorScale)
	local box, size = copy:GetBoundingBox()
	local bottom = box.Position
		- Vector3.yAxis
			* (math.abs(box.RightVector.Y) * size.X + math.abs(box.UpVector.Y) * size.Y + math.abs(
				box.LookVector.Y
			) * size.Z)
			/ 2
	copy:PivotTo(copy:GetPivot() + (centre - bottom))
	copy.Parent = model

	place("Void_Swirl", at(centre + Vector3.yAxis * World.VoidSwirlHeight, 0), model, false)
end

-- PlotService copies this into every player plot.
local oldPad = ServerStorage:FindFirstChild(World.PadTemplateName)
if oldPad then
	oldPad:Destroy()
end
local basePad = padModel:Clone()
basePad.Parent = ServerStorage
basePad.Name = World.PadTemplateName
basePad.ModelStreamingMode = Enum.ModelStreamingMode.Atomic

-- Sky
local sky = Instance.new("Model")
sky.Name = "Sky"
sky.Parent = world
for _, entry in World.SkyProps do
	place(entry.piece, at(spread(entry.position), entry.yawDegrees), sky, false)
end
local steps = math.floor(World.CloudSeaRadius / World.CloudSeaSpacing)
for x = -steps, steps do
	for z = -steps, steps do
		local offset = Vector3.new(x, 0, z) * World.CloudSeaSpacing
		if offset.Magnitude <= World.CloudSeaRadius then
			place("Void_CloudSea", at(offset + Vector3.yAxis * World.CloudSeaHeight, 0), sky, false)
		end
	end
end

-- The flat Baseplate would fill the void. Kept, not deleted.
local baseplate = workspace:FindFirstChild("Baseplate")
if baseplate then
	baseplate.Parent = ServerStorage
end
-- Players spawn here, facing the first launch pad.
local spawnLocation = workspace:FindFirstChildOfClass("SpawnLocation")
	or ServerStorage:FindFirstChildOfClass("SpawnLocation")
	or Instance.new("SpawnLocation")
spawnLocation.Anchored = true
spawnLocation.CFrame = CFrame.new(spread(World.HubSpawnPosition))
spawnLocation.Parent = workspace
workspace.StreamingEnabled = true

configCopy:Destroy()
game:GetService("ChangeHistoryService"):SetWaypoint("Build Sky Islands world")
return `built {#world:GetDescendants()} instances under Workspace.World`
