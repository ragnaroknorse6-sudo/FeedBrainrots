--!strict
-- One-time setup for the imported Pizza Chef (PizzaChef_Parts.fbx).
-- Select the imported model in Studio (Edit mode), paste this into the Command Bar, press Enter.

local Selection = game:GetService("Selection")
local ServerStorage = game:GetService("ServerStorage")

local HEIGHT = 5 -- studs

local model = Selection:Get()[1]
assert(model and model:IsA("Model"), "Select the imported Pizza Chef model first")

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

local function look(hex: string, material: Enum.Material?, reflectance: number?): { any }
	return { Color3.fromHex(hex), material or Enum.Material.SmoothPlastic, reflectance or 0 }
end

-- part name -> colour, material, reflectance
local LOOK: { [string]: { any } } = {
	Cheese = look("FFD550"),
	CheeseSpots = look("EC8A1F"),
	Dough = look("F5C266"),
	Sauce = look("D2491C"),
	Crust = look("CF7F27"),
	CrustToast = look("A8561A"),
	CrustEnds = look("F0C46E"),
	Pepperoni = look("CC3420", nil, 0.05),
	PepperoniRims = look("A32318", nil, 0.05),
	PepperoniSpots = look("E8603F"),
	Basil = look("4F9A22"),
	BasilVeins = look("8CC63F"),
	EyeWhites = look("F4F0EA"),
	Irises = look("5A3016", nil, 0.1),
	Pupils = look("150A06", nil, 0.1),
	EyeShine = look("FFFFFF", Enum.Material.Neon),
	Brows = look("4A2612"),
	Moustache = look("4A2612"),
	Nose = look("F2AE55"),
	Lips = look("F2AE55"),
	Mouth = look("4C0F0B"),
	Teeth = look("F4F0EA"),
	Tongue = look("DE5A55"),
	Scarf = look("D72A1E", Enum.Material.Fabric),
	ScarfStitch = look("F0685A"),
	HatBand = look("F2EFEA"),
	HatPleats = look("F2EFEA"),
	HatPuff = look("F2EFEA"),
	HatStitch = look("DCD8D2"),
	PeelHandle = look("E3AC66", Enum.Material.Wood),
	PeelHead = look("E3AC66", Enum.Material.Wood),
	PeelGrain = look("B87F43"),
	ArmL = look("F3B766"),
	ArmR = look("F3B766"),
	LegL = look("F3B766"),
	LegR = look("F3B766"),
	Shoes = look("F1EFEC"),
	ShoeCollars = look("F1EFEC"),
	ShoeSoles = look("DCD8D2"),
	ShoeStitch = look("DCD8D2"),
}

-- Thin open surfaces need both sides drawn, or Roblox culls them.
local OPEN = { "CrustToast", "PepperoniRims" }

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

model.Name = "PizzaChef"
local body = model:FindFirstChild("Cheese", true) :: BasePart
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

print(`PizzaChef: painted {painted} parts, saved to ServerStorage.Creatures`)
