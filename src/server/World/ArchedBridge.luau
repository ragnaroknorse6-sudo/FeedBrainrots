--!strict
-- Puts the arched gazebo bridge over a pond that PondUpgrade has made ready.
-- Edit mode, command bar. Once, after importing WATERPARK_BRIDGE.fbx (docs in
-- assets/waterpark/bridge/README.md), with the import selected:
--   require(game.ServerScriptService.Server.World.ArchedBridge:Clone()).install(game.Selection:Get()[1])
-- then for each pond:
--   require(game.ServerScriptService.Server.World.ArchedBridge:Clone()).place("Arena1", "Pond1")

local ChangeHistoryService = game:GetService("ChangeHistoryService")
local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local ServerStorage = game:GetService("ServerStorage")
local Workspace = game:GetService("Workspace")

local fresh = ReplicatedStorage.Shared.Config:Clone()
fresh.Parent = ReplicatedStorage.Shared
local Config = (require :: any)(fresh)
fresh:Destroy()

local TUNING = Config.ArchedBridge
local DATA =
	require((game:GetService("ServerScriptService") :: any).Server.World.ArchedBridgeData) :: any

local ArchedBridge = {}

-- Builds the template in ServerStorage from the imported meshes, then takes the
-- import away.
function ArchedBridge.install(source: Instance): string
	assert(RunService:IsEdit(), "Edit mode only")
	local model = Instance.new("Model")
	model.Name = TUNING.TemplateName
	local root = Instance.new("Part")
	root.Name = "Root"
	root.Size = Vector3.one
	root.Transparency = 1
	root.Anchored, root.CanCollide, root.CanQuery, root.CanTouch = true, false, false, false
	root.Parent = model
	model.PrimaryPart = root

	local found: { [string]: MeshPart } = {}
	for _, part in source:GetDescendants() do
		if part:IsA("MeshPart") then
			found[part.Name] = part
		end
	end
	for name, piece in DATA.Meshes do
		local mesh = found[name]
		assert(mesh, `the import has no {name}`)
		local part = mesh:Clone()
		part.Size = piece.Size
		part.CFrame = CFrame.new(piece.At)
		part.PivotOffset = CFrame.identity
		part.Anchored = true
		part.CanCollide, part.CanTouch, part.CanQuery = false, false, false
		part.CollisionFidelity = Enum.CollisionFidelity.Box
		if string.find(name, "LANTERN_GLASS") then
			for _, child in part:GetChildren() do
				child:Destroy()
			end
			part.TextureID = ""
			part.Material, part.Color = Enum.Material.Neon, TUNING.GlassDay
			part.CastShadow = false
			local light = Instance.new("PointLight")
			light.Color, light.Range = TUNING.LightColor, TUNING.LightRange
			light.Brightness = 0
			light.Parent = part
			CollectionService:AddTag(part, TUNING.LanternTag)
		else
			part.Color = Color3.new(1, 1, 1)
			part.Material = Enum.Material.SmoothPlastic
		end
		if string.find(name, "BUNTING") then
			part:SetAttribute(TUNING.HingeAttribute, Vector3.yAxis * piece.Size.Y / 2)
			CollectionService:AddTag(part, TUNING.BuntingTag)
		end
		part.Parent = model
	end
	local solid = Instance.new("Folder")
	solid.Name = "Collision"
	solid.Parent = model
	for _, box in DATA.Boxes do
		local part = Instance.new("Part")
		part.Name = box.Kind
		part.Size, part.CFrame = box.Size, box.At
		part.Transparency = 1
		part.Anchored, part.CanTouch, part.CastShadow = true, false, false
		part.Material = Enum.Material.WoodPlanks
		part.Parent = solid
	end
	local old = ServerStorage:FindFirstChild(TUNING.TemplateName)
	if old then
		old:Destroy()
	end
	model.Parent = ServerStorage
	source:Destroy()
	ChangeHistoryService:SetWaypoint("Arched bridge template")
	return `{#model:GetChildren() - 2} meshes, {#solid:GetChildren()} collision boxes`
end

function ArchedBridge.place(arenaName: string, pondName: string): Model
	assert(RunService:IsEdit(), "Edit mode only")
	local set = (Workspace :: any).World[arenaName].Paths[pondName]
	local at, along = set:GetAttribute("BridgeAt"), set:GetAttribute("BridgeAlong")
	assert(at and along, "PondUpgrade first")
	local old = set:FindFirstChild(TUNING.TemplateName)
	if old then
		old:Destroy()
	end
	local bridge = (ServerStorage :: any)[TUNING.TemplateName]:Clone()
	bridge:PivotTo(CFrame.fromMatrix(at, along, Vector3.yAxis))
	bridge.Parent = set
	ChangeHistoryService:SetWaypoint(`Arched bridge {arenaName} {pondName}`)
	return bridge
end

return ArchedBridge
