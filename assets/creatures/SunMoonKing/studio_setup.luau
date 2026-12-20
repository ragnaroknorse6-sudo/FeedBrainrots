--!strict
-- One-time setup for the imported Sun & Moon King.
-- Select the imported model in Studio, paste this whole file into the Command Bar, press Enter.

local CollectionService = game:GetService("CollectionService")
local Selection = game:GetService("Selection")
local ServerStorage = game:GetService("ServerStorage")

local model = Selection:Get()[1]
assert(model and model:IsA("Model"), "Select the imported Sun & Moon King model first")

-- The 3D Importer stamps a reserved RBX_ReimportId attribute on the model. Scripts
-- can't clear it, so BubbleService errors when it strips creature attributes.
-- Moving the parts into a fresh Model leaves the stamp behind.
if model:GetAttribute("RBX_ReimportId") ~= nil then
	local clean = Instance.new("Model")
	local primary = model.PrimaryPart
	for _, child in model:GetChildren() do
		child.Parent = clean
	end
	clean.PrimaryPart = primary
	clean.Parent = model.Parent
	model:Destroy()
	model = clean
	Selection:Set({ clean })
end

-- part name suffix -> colour, material
local LOOK: { [string]: { any } } = {
	Gold = { Color3.fromRGB(232, 178, 62), Enum.Material.SmoothPlastic, 0.25 },
	SunFabric = { Color3.fromRGB(229, 138, 18), Enum.Material.Fabric },
	MoonFabric = { Color3.fromRGB(38, 43, 99), Enum.Material.Fabric },
	CreamFabric = { Color3.fromRGB(235, 214, 168), Enum.Material.Fabric },
	SunSkin = { Color3.fromRGB(239, 154, 31), Enum.Material.SmoothPlastic },
	SunFace = { Color3.fromRGB(251, 181, 60), Enum.Material.SmoothPlastic },
	IvorySkin = { Color3.fromRGB(244, 230, 203), Enum.Material.SmoothPlastic },
	MoonHood = { Color3.fromRGB(44, 49, 107), Enum.Material.SmoothPlastic },
	IvoryTrim = { Color3.fromRGB(242, 223, 174), Enum.Material.SmoothPlastic, 0.1 },
	EyeWhite = { Color3.fromRGB(255, 253, 246), Enum.Material.SmoothPlastic },
	Iris = { Color3.fromRGB(165, 95, 14), Enum.Material.SmoothPlastic },
	Dark = { Color3.fromRGB(45, 22, 9), Enum.Material.SmoothPlastic },
	BrowSun = { Color3.fromRGB(168, 86, 12), Enum.Material.SmoothPlastic },
	BrowMoon = { Color3.fromRGB(58, 42, 85), Enum.Material.SmoothPlastic },
	BlushSun = { Color3.fromRGB(244, 130, 42), Enum.Material.SmoothPlastic },
	BlushMoon = { Color3.fromRGB(242, 199, 168), Enum.Material.SmoothPlastic },
	Mouth = { Color3.fromRGB(92, 24, 15), Enum.Material.SmoothPlastic },
	Tongue = { Color3.fromRGB(229, 104, 90), Enum.Material.SmoothPlastic },
	SunCore = { Color3.fromRGB(255, 208, 74), Enum.Material.Neon },
	SunRays = { Color3.fromRGB(255, 170, 24), Enum.Material.Neon },
	MoonOrb = { Color3.fromRGB(247, 227, 168), Enum.Material.SmoothPlastic, 0.15 },
}

local painted = 0
local largest: BasePart? = nil
for _, part in model:GetDescendants() do
	if not part:IsA("BasePart") then
		continue
	end
	part.Anchored = true
	part.CanCollide = false
	local key = string.match(part.Name, "^SunMoonKing_(%a+)")
	local look = if key then LOOK[key] else nil
	if look then
		part.Color = look[1]
		part.Material = look[2]
		part.Reflectance = look[3] or 0
		if part:IsA("MeshPart") then
			part.TextureID = ""
		end
		painted += 1
	end
	if largest == nil or part.Size.Magnitude > largest.Size.Magnitude then
		largest = part
	end
end

model.Name = "SunMoonKing"

-- The importer's hidden RootPart is a 2 stud block centred on the feet. BaseService
-- sits the bounding box on the pad, so flatten it or the king floats 1 stud up.
local rootPart = model:FindFirstChild("RootPart", true)
if rootPart and rootPart:IsA("BasePart") then
	rootPart.Size = Vector3.new(rootPart.Size.X, 0.05, rootPart.Size.Z)
end
if model.PrimaryPart == nil then
	model.PrimaryPart = if rootPart and rootPart:IsA("BasePart") then rootPart else largest
end

local controller = model:FindFirstChildOfClass("Humanoid")
	or model:FindFirstChildOfClass("AnimationController")
if controller == nil then
	controller = Instance.new("AnimationController")
	controller.Parent = model
end
if controller and controller:FindFirstChildOfClass("Animator") == nil then
	Instance.new("Animator").Parent = controller
end

model:SetAttribute("AnimationSet", "SunMoonKing")
model:SetAttribute("AnimState", "idle")
model.ModelStreamingMode = Enum.ModelStreamingMode.Atomic
CollectionService:AddTag(model, "AnimatedCreature")

-- the game clones creatures from ServerStorage.Creatures
local folder = ServerStorage:FindFirstChild("Creatures")
if folder == nil then
	folder = Instance.new("Folder")
	folder.Name = "Creatures"
	folder.Parent = ServerStorage
end
local old = (folder :: Instance):FindFirstChild("SunMoonKing")
if old then
	old:Destroy()
end
model:Clone().Parent = folder

local bones = 0
for _, item in model:GetDescendants() do
	if item:IsA("Bone") then
		bones += 1
	end
end
local size = model:GetExtentsSize()
print(
	`SunMoonKing ready: {painted}/21 parts painted, {bones} bones, `
		.. `{math.floor(size.Y * 10 + 0.5) / 10} studs tall (expect about 6.2)`
)
