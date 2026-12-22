--!strict
-- Turns the imported FantasyBow.fbx (a Model in Workspace) into the Tool
-- template ServerStorage.Weapons.FantasyBow, the Sky Bow. Run in Studio's edit
-- mode after the 3D Importer (with "Set Pivot to Scene Origin" on).
--
-- Model space is the import's RootPart frame: the arrow points +X, up is +Y,
-- and the string is on the -X side. The invisible Handle sits on the grip,
-- turned so its -Z is the arrow's way and its +Y is up. Every part hangs from
-- the Handle by a Weld named "Joint", which client/Weapons/BowRig turns. The
-- string is skinned: it keeps its Motor6D from RootPart, which holds the
-- bones, and RootPart has the Joint. Colours come from one palette texture.

local ServerStorage = game:GetService("ServerStorage")

local NAME = "FantasyBow"
local SKY = require(game:GetService("ReplicatedStorage").Shared.Config.SkyBow)
local PIVOTS = SKY.Pivots
local TOLERANCE = 0.05 -- studs the string bone may be off its pivot

local source = workspace:FindFirstChild(NAME)
assert(source and source:IsA("Model"), "import FantasyBow.fbx into Workspace first")
local model = source:Clone()
local root = model:FindFirstChild("RootPart")
assert(root and root:IsA("BasePart"), "the import has no RootPart")

-- Check the pivots in Config match this import before trusting them.
local nock = root:FindFirstChild("String_Nock", true)
assert(nock and nock:IsA("Bone"), "the import has no String_Nock bone")
local drift = (nock.WorldPosition - root.CFrame:PointToWorldSpace(PIVOTS.Nock)).Magnitude
assert(drift < TOLERANCE, `Config.SkyBow.Pivots.Nock is {drift} studs off this import`)

local tool = Instance.new("Tool")
tool.Name = NAME
tool.CanBeDropped = false
tool.Grip = SKY.ToolGrip

local handle = Instance.new("Part")
handle.Name = "Handle"
handle.Size = Vector3.new(0.3, 0.3, 0.3)
-- -Z along the arrow (model +X), +Y up.
handle.CFrame = root.CFrame * CFrame.new(PIVOTS.Grip) * CFrame.Angles(0, -math.pi / 2, 0)
handle.Transparency = 1
handle.CanCollide, handle.CanTouch, handle.CanQuery = false, false, false
handle.Massless = true
handle:SetAttribute("NoSkin", true)
handle.Parent = tool

-- Where arrows leave: the arrow rest, just ahead of the grip.
local muzzle = Instance.new("Attachment")
muzzle.Name = "Muzzle"
muzzle.CFrame = handle.CFrame:ToObjectSpace(root.CFrame * CFrame.new(PIVOTS.Rest))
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
	part.CanCollide, part.CanTouch, part.CanQuery = false, false, false
	part.Massless = true
	if part == root then
		part.Transparency = 1
		part:SetAttribute("NoSkin", true)
	elseif part:IsA("MeshPart") then
		part.Color = Color3.new(1, 1, 1) -- the palette texture carries the colour
		part.TextureID = SKY.PaletteTexture
		part.Material = Enum.Material.SmoothPlastic
		part.CastShadow = not string.find(part.Name, "^Arrow_") and part.Name ~= "Bow_Bowstring"
		count += 1
	end
	part.Parent = tool
end

-- Stretch the shaft from its string end, and put the head on the front.
local shaft, head = tool:FindFirstChild(SKY.Arrow.Shaft), tool:FindFirstChild(SKY.Arrow.Head)
assert(shaft and shaft:IsA("BasePart"), "the import has no arrow shaft")
assert(head and head:IsA("BasePart"), "the import has no arrowhead")
local longer = SKY.Arrow.Length - shaft.Size.X
shaft.Size = Vector3.new(SKY.Arrow.Length, shaft.Size.Y, shaft.Size.Z)
shaft.CFrame *= CFrame.new(longer / 2, 0, 0)
head.Size = SKY.Arrow.HeadSize
head.CFrame = shaft.CFrame
	* CFrame.new((shaft.Size.X + head.Size.X) / 2, 0, 0)
	* CFrame.Angles(math.rad(SKY.Arrow.HeadRoll), 0, 0)

for _, part in parts do
	if skinned[part] then
		weld(root, part, "Motor6D", part.Name .. "Motor6D")
	else
		weld(handle, part, "Weld", "Joint")
	end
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
	old:Destroy()
end
tool.Parent = folder
source:Destroy()
game:GetService("ChangeHistoryService"):SetWaypoint("Build FantasyBow tool")
return `built ServerStorage.Weapons.{NAME} with {count} meshes`
