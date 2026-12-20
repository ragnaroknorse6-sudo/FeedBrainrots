--!strict
-- One-time setup for the imported Pagoda Panda (PagodaPanda_Parts.fbx).
-- Select the imported model in Studio (Edit mode), paste this into the Command Bar, press Enter.

local Selection = game:GetService("Selection")
local ServerStorage = game:GetService("ServerStorage")

local HEIGHT = 4 -- studs

local model = Selection:Get()[1]
assert(model and model:IsA("Model"), "Select the imported Pagoda Panda model first")

-- The 3D Importer stamps a reserved RBX_ReimportId attribute that scripts cannot
-- clear; BubbleService errors on it, so move the parts into a fresh Model.
if model:GetAttribute("RBX_ReimportId") ~= nil then
	local clean = Instance.new("Model")
	for _, child in model:GetChildren() do
		child.Parent = clean
	end
	clean.Parent = model.Parent
	model:Destroy()
	model = clean
end

local function look(hex: string, material: Enum.Material, reflectance: number?): { any }
	return { Color3.fromHex(hex), material, reflectance or 0 }
end

local black = look("272424", Enum.Material.Cardboard) -- the most matte look for fur
local white = look("F2ECE1", Enum.Material.Cardboard)
local gold = look("EDB133", Enum.Material.Metal, 0.2)

-- part name -> colour, material, reflectance
local LOOK: { [string]: { any } } = {
	Head = white,
	BodyWhite = white,
	Tail = white,
	BodyBlack = black,
	Ears = black,
	ArmL = black,
	ArmR = black,
	LegL = black,
	LegR = black,
	EyePatches = look("211E1E", Enum.Material.Cardboard),
	EyeLids = look("35302F", Enum.Material.SmoothPlastic),
	EyeWhites = look("E9E2D8", Enum.Material.SmoothPlastic),
	Irises = look("3B2317", Enum.Material.SmoothPlastic, 0.1),
	Pupils = look("0E0C0C", Enum.Material.SmoothPlastic, 0.1),
	EyeShine = look("FFFFFF", Enum.Material.Neon),
	Nose = look("0E0C0C", Enum.Material.SmoothPlastic, 0.1),
	Mouth = look("0E0C0C", Enum.Material.SmoothPlastic),
	PawPads = look("4B352D", Enum.Material.SmoothPlastic),
	Bamboo = look("72A62B", Enum.Material.SmoothPlastic),
	BambooNodes = look("BDB33A", Enum.Material.SmoothPlastic),
	Leaves = look("528C24", Enum.Material.SmoothPlastic),
	LeafVeins = look("8DBA48", Enum.Material.SmoothPlastic),
	RoofTiles = look("C22A1D", Enum.Material.SmoothPlastic),
	RoofUnder = look("7A1F18", Enum.Material.SmoothPlastic),
	RoofWalls = look("C22A1D", Enum.Material.SmoothPlastic),
	RoofTrim = look("49606E", Enum.Material.SmoothPlastic),
	RoofBeams = look("43261F", Enum.Material.Wood),
	Windows = look("F1CBA6", Enum.Material.SmoothPlastic),
	Bells = gold,
	Finial = gold,
}

-- Thin open surfaces need both sides drawn, or Roblox culls them.
local OPEN = { "BodyWhite", "BodyBlack", "Leaves", "RoofTiles", "RoofUnder", "RoofWalls", "Windows", "EyePatches" }

local painted = 0
for _, part in model:GetDescendants() do
	if not part:IsA("BasePart") then
		continue
	end
	part.Anchored = true
	part.CanCollide = false
	local style = LOOK[part.Name]
	if style then
		part.Color = style[1]
		part.Material = style[2]
		part.Reflectance = style[3]
		if part:IsA("MeshPart") then
			part.TextureID = "";
			(part :: any).DoubleSided = table.find(OPEN, part.Name) ~= nil
		end
		painted += 1
	else
		warn("No colour for part " .. part.Name)
	end
end

model.Name = "PagodaPanda"
local body = model:FindFirstChild("BodyWhite", true) :: BasePart
model.PrimaryPart = body
body.PivotOffset = body.CFrame:ToObjectSpace(CFrame.new(body.Position))

local _, size = model:GetBoundingBox()
model:ScaleTo(model:GetScale() * HEIGHT / size.Y)

local folder = ServerStorage:FindFirstChild("Creatures")
assert(folder, "ServerStorage.Creatures is missing")
local old = folder:FindFirstChild(model.Name)
if old then
	old:Destroy()
end
model.Parent = folder

print(`PagodaPanda: painted {painted} parts, saved to ServerStorage.Creatures`)
