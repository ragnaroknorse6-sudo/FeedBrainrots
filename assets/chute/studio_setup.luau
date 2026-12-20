--!strict
-- Turns the imported ParachuteBackpack.fbx (a Model in Workspace) into the
-- template ServerStorage.ParachuteBackpack. Run in Studio's edit mode after the
-- 3D Importer (with "Set Pivot to Scene Origin" on).
--
-- The import has a RootPart at the model's origin (the centre of the torso)
-- holding the bones, and a Motor6D from it to every mesh. The importer turns
-- the model half round, so this turns it back: the pack ends up at +Z, behind a
-- character facing -Z.

local ServerStorage = game:GetService("ServerStorage")

local NAME = "ParachuteBackpack"

local SMOOTH, FABRIC, METAL = Enum.Material.SmoothPlastic, Enum.Material.Fabric, Enum.Material.Metal

local LOOKS: { [string]: { any } } = {
	CanopyRed = { Color3.fromRGB(228, 42, 58), SMOOTH },
	CanopyBlue = { Color3.fromRGB(28, 146, 232), SMOOTH },
	CanopyYellow = { Color3.fromRGB(255, 202, 36), SMOOTH },
	CanopyWhite = { Color3.fromRGB(238, 238, 234), SMOOTH },
	CanopySeams = { Color3.fromRGB(205, 208, 214), SMOOTH },
	Cords = { Color3.fromRGB(232, 233, 236), SMOOTH },
	PackNavy = { Color3.fromRGB(34, 53, 90), FABRIC },
	PackDark = { Color3.fromRGB(20, 31, 54), FABRIC },
	PackOrange = { Color3.fromRGB(245, 148, 34), SMOOTH },
	PackMetal = { Color3.fromRGB(172, 178, 188), METAL },
	PackClip = { Color3.fromRGB(214, 36, 46), SMOOTH },
}

local source = workspace:FindFirstChild(NAME)
assert(source and source:IsA("Model"), "import ParachuteBackpack.fbx into Workspace first")
local model = source:Clone()

local root = model:FindFirstChild("RootPart")
assert(root and root:IsA("BasePart"), "the import has no RootPart")
local origin = root.Position
-- From where the importer left it to the world origin, turned half round.
local turn = CFrame.Angles(0, math.pi, 0) * CFrame.new(-origin)

local parts: { MeshPart } = {}
for name in LOOKS do
	local part = model:FindFirstChild(name)
	assert(part and part:IsA("MeshPart"), `the import has no MeshPart named {name}`)
	table.insert(parts, part)
end

local placed: { [Instance]: CFrame } = {}
for _, part in parts do
	placed[part] = turn * part.CFrame
end
local bones: { [Bone]: CFrame } = {}
for _, child in root:GetChildren() do
	if child:IsA("Bone") then
		bones[child] = turn * child.WorldCFrame
	end
end

for _, item in model:GetDescendants() do
	if item:IsA("JointInstance") or item:IsA("WeldConstraint") or item:IsA("SurfaceAppearance") then
		item:Destroy()
	end
end
for _, child in model:GetChildren() do
	if child.Name == "InitialPoses" or child:IsA("AnimationController") then
		child:Destroy()
	end
end

local function still(part: BasePart)
	part.PivotOffset = CFrame.new()
	part.Massless = true
	part.CanCollide, part.CanTouch, part.CanQuery = false, false, false
	part.CastShadow = false
end

still(root)
root.Anchored = true
root.Transparency = 1
root.CFrame = CFrame.new()
for bone, cframe in bones do
	bone.WorldCFrame = cframe
end
model.PrimaryPart = root

for _, part in parts do
	local look = LOOKS[part.Name]
	still(part)
	part.Anchored = false
	part.CFrame = placed[part]
	part.Color = look[1]
	part.Material = look[2]
	part.TextureID = ""
	local joint = Instance.new("Motor6D")
	joint.Name = `{part.Name}Motor6D`
	joint.Part0 = root
	joint.Part1 = part
	joint.C0 = placed[part]
	joint.Parent = part
end

local old = ServerStorage:FindFirstChild(NAME)
if old then
	old:Destroy()
end
model.Name = NAME
model.Parent = ServerStorage
source:Destroy()
return `built ServerStorage.{NAME}`
