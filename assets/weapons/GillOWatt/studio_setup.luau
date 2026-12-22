--!strict
-- Turns the imported GillOWatt_rigged.fbx (a Model in Workspace) into the Tool
-- template ServerStorage.Weapons.GillOWatt. Run in Studio's edit mode after the
-- 3D Importer (with "Set Pivot to Scene Origin" on).
--
-- The barrel faces -Z. The invisible Handle sits where the hand holds the grip
-- and its "Muzzle" attachment is where shots leave. Every part hangs from the
-- Handle by a Weld named "Joint", which client/Weapons/GillRig turns. Body and
-- Tail are skinned: they keep their Motor6D from RootPart, which holds the
-- bones, and RootPart has the Joint.

local ServerStorage = game:GetService("ServerStorage")

local NAME = "GillOWatt"
local SOURCE = "GillOWatt_rigged"
-- Offsets from the model's origin, from work/build.py.
local GRIP = Vector3.new(0, -0.856, 0.716)
local MUZZLE = Vector3.new(0, 0.145, -1.632)

-- Size in the hand, and where the hand sits on the pistol grip.
local SCALE = 0.5
local SKIN = "rbxassetid://84589513180069" -- GillOWatt_Color.png
-- The back, from build_meshes: a closed hide (hide()) and six scales with
-- their spines (scale(i)), each turning about its hinge in GillRig. They
-- replace the import's DorsalPlates, which was one lump. Offsets as GRIP.
type Plate = { mesh: string, at: Vector3, hinge: Vector3? }
local PLATES: { [string]: Plate } = {
	DorsalPlates = { mesh = "rbxassetid://86743314549785", at = Vector3.new(0, 0.7032, 0.19) },
	Spine1 = {
		mesh = "rbxassetid://81789893721948",
		at = Vector3.new(0, 0.9578, -0.3846),
		hinge = Vector3.new(0, 0.93, -0.66),
	},
	Spine2 = {
		mesh = "rbxassetid://128756813601333",
		at = Vector3.new(0, 1.0943, 0.0139),
		hinge = Vector3.new(0, 1.0552, -0.22),
	},
	Spine3 = {
		mesh = "rbxassetid://94983587187730",
		at = Vector3.new(0, 1.1424, 0.3838),
		hinge = Vector3.new(0, 1.1126, 0.13),
	},
	Spine4 = {
		mesh = "rbxassetid://105782394447665",
		at = Vector3.new(0, 1.0802, 0.6489),
		hinge = Vector3.new(0, 1.0995, 0.42),
	},
	Spine5 = {
		mesh = "rbxassetid://98405796994543",
		at = Vector3.new(0, 1.0255, 0.822),
		hinge = Vector3.new(0, 1.059, 0.66),
	},
	Spine6 = {
		mesh = "rbxassetid://110238297304856",
		at = Vector3.new(0, 0.9342, 0.9767),
		hinge = Vector3.new(0, 1.0133, 0.84),
	},
}
local TOOL_GRIP = CFrame.new(0, 0.08, -0.1)

local SMOOTH, NEON, GLASS = Enum.Material.SmoothPlastic, Enum.Material.Neon, Enum.Material.Glass
local WHITE = Color3.new(1, 1, 1)
local GLOW = Color3.fromRGB(80, 245, 100)
local NOZZLE = Color3.fromRGB(52, 120, 100)

-- name prefix = colour, material, transparency. Textured parts are not listed.
local LOOKS: { [string]: { any } } = {
	OrganShell = { Color3.fromRGB(150, 255, 170), GLASS, 0.75 },
	Barrel = { Color3.fromRGB(45, 200, 85), NEON, 0.15 },
	Collar = { NOZZLE, SMOOTH, 0 },
	Nozzle = { NOZZLE, SMOOTH, 0 },
	GlowCore = { Color3.fromRGB(190, 255, 170), NEON, 0 },
	EnergyRing = { GLOW, NEON, 0.1 },
	AntennaTip = { GLOW, NEON, 0 },
	Eye = { Color3.fromRGB(245, 240, 205), SMOOTH, 0 },
	Pupil = { Color3.fromRGB(14, 12, 20), SMOOTH, 0 },
	Glint = { WHITE, NEON, 0 },
	Trigger = { Color3.fromRGB(235, 105, 45), SMOOTH, 0 },
	Teeth = { Color3.fromRGB(240, 228, 188), SMOOTH, 0 },
	Lid = { Color3.fromRGB(62, 125, 196), SMOOTH, 1 }, -- shown by a blink
	Drain = { Color3.fromRGB(8, 34, 20), SMOOTH, 1 }, -- shown as the tank empties
}

local source = workspace:FindFirstChild(SOURCE)
assert(source and source:IsA("Model"), "import GillOWatt_rigged.fbx into Workspace first")
local model = source:Clone()
local root = model:FindFirstChild("RootPart")
assert(root and root:IsA("BasePart"), "the import has no RootPart")
local origin = root.Position

local tool = Instance.new("Tool")
tool.Name = NAME
tool.CanBeDropped = false
tool.Grip = TOOL_GRIP
tool:SetAttribute("Scale", SCALE)

local handle = Instance.new("Part")
handle.Name = "Handle"
handle.Size = Vector3.new(0.3, 0.3, 0.3)
handle.CFrame = CFrame.new(origin + GRIP)
handle.Transparency = 1
handle.CanCollide, handle.CanTouch, handle.CanQuery = false, false, false
handle.Massless = true
handle.Parent = tool

local muzzle = Instance.new("Attachment")
muzzle.Name = "Muzzle"
muzzle.Position = (MUZZLE - GRIP) * SCALE
muzzle.Parent = handle

local parts: { BasePart } = {}
local skinned: { [BasePart]: boolean } = {}
for _, child in model:GetChildren() do
	if child:IsA("BasePart") then
		table.insert(parts, child)
		skinned[child] = child:IsA("MeshPart") and child.HasSkinnedMesh
	end
end
for _, item in model:GetDescendants() do
	if item:IsA("JointInstance") or item:IsA("WeldConstraint") then
		item:Destroy()
	elseif item:IsA("Bone") then
		item.Position *= SCALE
	end
end

local function weld(to: BasePart, part: BasePart, class: string, name: string)
	local joint = Instance.new(class) :: JointInstance
	joint.Name = name
	joint.Part0 = to
	joint.Part1 = part
	joint.C0 = to.CFrame:ToObjectSpace(part.CFrame)
	joint.Parent = part
end

local count = 0
for _, part in parts do
	part.Anchored = false
	part.PivotOffset = CFrame.new()
	-- Shrunk about the handle.
	local offset = handle.CFrame:ToObjectSpace(part.CFrame)
	part.Size *= SCALE
	part.CFrame = handle.CFrame * (offset.Rotation + offset.Position * SCALE)
	part.CanCollide, part.CanTouch, part.CanQuery = false, false, false
	part.Massless = true
	if part == root then
		part.Transparency = 1
	elseif part:IsA("MeshPart") then
		part.RenderFidelity = Enum.RenderFidelity.Precise -- keeps its edges far off
		part.Color, part.Material = WHITE, SMOOTH
		for prefix, look in LOOKS do
			if string.sub(part.Name, 1, #prefix) == prefix then
				part.Color, part.Material, part.Transparency = look[1], look[2], look[3]
				part.TextureID = ""
			end
		end
		part.CastShadow = part.Material == SMOOTH and part.Transparency == 0
		-- The import's SurfaceAppearance shows grey; a plain TextureID does not.
		local appearance = part:FindFirstChildOfClass("SurfaceAppearance")
		if appearance then
			part.TextureID = SKIN
			appearance:Destroy()
		end
		count += 1
	end
	part.Parent = tool
end
for _, part in parts do
	if skinned[part] then
		weld(root, part, "Motor6D", part.Name .. "Motor6D")
	else
		weld(handle, part, "Weld", "Joint")
	end
end
local lump = tool:FindFirstChild("DorsalPlates")
assert(lump, "the import has no DorsalPlates")
lump:Destroy()
for name, plate in PLATES do
	local part = game:GetService("AssetService"):CreateMeshPartAsync(
		Content.fromUri(plate.mesh),
		{ RenderFidelity = Enum.RenderFidelity.Precise }
	)
	part.Name = name
	part.Size *= SCALE
	part.CFrame = handle.CFrame * CFrame.new((plate.at - GRIP) * SCALE)
	part.TextureID = SKIN
	part.Color, part.Material = WHITE, SMOOTH
	part.CanCollide, part.CanTouch, part.CanQuery = false, false, false
	part.Massless = true
	if plate.hinge then
		part:SetAttribute("Hinge", (plate.hinge - GRIP) * SCALE)
	end
	part.Parent = tool
	weld(handle, part, "Weld", "Joint")
end
model:Destroy()

local folder = ServerStorage:FindFirstChild("Weapons")
if folder == nil then
	folder = Instance.new("Folder")
	folder.Name = "Weapons"
	folder.Parent = ServerStorage
end
local old = folder:FindFirstChild(NAME)
if old then
	-- The first unrigged build is kept aside; later rebuilds are replaced.
	if old:FindFirstChild("RootPart") then
		old:Destroy()
	else
		old.Name = NAME .. "_unrigged"
		old.Parent = ServerStorage
	end
end
tool.Parent = folder
source:Destroy()
game:GetService("ChangeHistoryService"):SetWaypoint("Build GillOWatt tool")
return `built ServerStorage.Weapons.{NAME} with {count} meshes`
