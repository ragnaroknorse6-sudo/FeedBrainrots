-- Turns the imported LaunchPad.fbx into the spring launch pad and swaps it in
-- for every pad in the place. Run in Studio in Edit mode (command bar or the
-- MCP execute_luau tool) after importing with the 3D Importer. Safe to rerun.

local CollectionService = game:GetService("CollectionService")
local ServerStorage = game:GetService("ServerStorage")

local TAG = "LaunchPad" -- Config.Drop.Launch.PadTag
local TEMPLATE = "LaunchPadTemplate" -- Config.World.PadTemplateName
local MASTER = "LaunchPadModel"
local VERSION = "SpringPad"
local IMPORT_SCALE = 0.01 -- the importer reads the FBX's centimetres as studs
local OLD_SINK = 3 -- how far the previous pad was set into the ground
local SINK = 0.8 -- Config.World.LaunchPadSink

local HINGE = CFrame.new(0, 3, 5.4)
local TILT = math.rad(25)

local COLORS = {
	Navy = Color3.fromRGB(52, 74, 122),
	Dark = Color3.fromRGB(44, 50, 68),
	Gold = Color3.fromRGB(248, 184, 52),
	Steel = Color3.fromRGB(158, 168, 184),
	Cyan = Color3.fromRGB(64, 214, 255),
	Glow = Color3.fromRGB(205, 250, 255),
	Blue = Color3.fromRGB(58, 176, 238),
	Purple = Color3.fromRGB(146, 108, 226),
	Pink = Color3.fromRGB(240, 134, 214),
}
local MATERIALS = {
	Cyan = Enum.Material.Neon,
	Glow = Enum.Material.Neon,
	Steel = Enum.Material.Metal,
}

local function invisible(name: string, size: Vector3, cframe: CFrame, solid: boolean, parent: Instance)
	local part = Instance.new("Part")
	part.Name = name
	part.Size = size
	part.CFrame = cframe
	part.Transparency = 1
	part.Anchored = true
	part.CanCollide = solid
	part.CanQuery = solid
	part.CanTouch = false
	part.CastShadow = false
	part.Parent = parent
	return part
end

local function build(): Model
	local imported = workspace:FindFirstChild("LaunchPad")
	assert(imported and imported:IsA("Model"), "import assets/world/launchpad/LaunchPad.fbx first")
	imported:ScaleTo(IMPORT_SCALE)
	-- The importer turns the model 180 degrees; this puts the raised end forward.
	imported:PivotTo(CFrame.Angles(0, math.pi, 0))

	local master = Instance.new("Model")
	master.Name = MASTER
	master:SetAttribute(VERSION, true)
	for _, source in imported:GetDescendants() do
		if source:IsA("MeshPart") then
			local color = source.Name:match("_(%a+)$")
			local part = source:Clone()
			part.Color = assert(COLORS[color], `no colour "{color}"`)
			part.Material = MATERIALS[color] or Enum.Material.SmoothPlastic
			part.TextureID = ""
			part.Anchored = true
			part.CanCollide = false
			part.CanQuery = false
			part.CanTouch = false
			part.DoubleSided = true
			part.Parent = master
		end
	end

	-- Simple colliders: a drum for the base and a slab for the platform.
	local drum = invisible(
		"BaseCollider",
		Vector3.new(2.55, 17.4, 17.4),
		CFrame.new(0, 1.275, 0) * CFrame.Angles(0, 0, math.pi / 2),
		true,
		master
	)
	drum.Shape = Enum.PartType.Cylinder
	invisible(
		"DeckCollider",
		Vector3.new(9.8, 1.3, 12.4),
		HINGE * CFrame.Angles(TILT, 0, 0) * CFrame.new(0, 0.1, -5.9),
		true,
		master
	)
	invisible("Hinge", Vector3.one * 0.2, HINGE, false, master)

	master.WorldPivot = CFrame.identity
	imported:Destroy()
	local old = ServerStorage:FindFirstChild(MASTER)
	if old then
		old:Destroy()
	end
	master.Parent = ServerStorage
	return master
end

local existing = ServerStorage:FindFirstChild(MASTER)
local master: Model = if workspace:FindFirstChild("LaunchPad") then build() else existing :: Model
assert(master, "no launch pad: import LaunchPad.fbx first")

local function swap(old: Model)
	local scale = old:GetScale()
	local pivot = old:GetPivot()
	-- Pads standing in the world were set deeper for the taller old model.
	if not old:GetAttribute(VERSION) and old.Name ~= TEMPLATE then
		if old.Parent and old.Parent.Parent ~= ServerStorage then
			pivot += Vector3.yAxis * (OLD_SINK - SINK) * scale
		end
	end
	local pad = master:Clone()
	pad.Name = old.Name
	pad:ScaleTo(scale)
	pad:PivotTo(pivot)
	pad.ModelStreamingMode = old.ModelStreamingMode
	for name, value in old:GetAttributes() do
		pad:SetAttribute(name, value)
	end
	for _, tag in CollectionService:GetTags(old) do
		CollectionService:AddTag(pad, tag)
	end
	pad.Parent = old.Parent
	old:Destroy()
end

local count = 0
for _, pad in CollectionService:GetTagged(TAG) do
	if pad:IsA("Model") and pad:IsDescendantOf(workspace) then
		swap(pad)
		count += 1
	end
end
local template = ServerStorage:FindFirstChild(TEMPLATE)
if template and template:IsA("Model") then
	swap(template)
end

game:GetService("ChangeHistoryService"):SetWaypoint("Swap in the spring launch pad")
return `swapped {count} pads and the plot template`
