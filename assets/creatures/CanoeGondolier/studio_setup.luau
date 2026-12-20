--!strict
-- One-time setup for the imported Canoe Gondolier.
-- Select the imported model in Studio (Edit mode), paste this into the Command Bar, press Enter.

local Selection = game:GetService("Selection")
local ServerStorage = game:GetService("ServerStorage")

local model = Selection:Get()[1]
assert(model and model:IsA("Model"), "Select the imported Canoe Gondolier model first")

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

-- part name -> colour, material, reflectance
local LOOK: { [string]: { any } } = {
	Hull = { Color3.fromRGB(43, 38, 36), Enum.Material.WoodPlanks },
	HullInner = { Color3.fromRGB(58, 48, 43), Enum.Material.WoodPlanks },
	Rim = { Color3.fromRGB(74, 64, 58), Enum.Material.Wood },
	Seam = { Color3.fromRGB(20, 17, 16), Enum.Material.SmoothPlastic },
	Face = { Color3.fromRGB(51, 44, 41), Enum.Material.SmoothPlastic },
	Eye = { Color3.fromRGB(241, 227, 194), Enum.Material.SmoothPlastic },
	Brow = { Color3.fromRGB(241, 227, 194), Enum.Material.SmoothPlastic },
	Moustache = { Color3.fromRGB(241, 227, 194), Enum.Material.SmoothPlastic },
	Pupil = { Color3.fromRGB(18, 13, 11), Enum.Material.SmoothPlastic },
	Shine = { Color3.fromRGB(255, 255, 255), Enum.Material.Neon },
	Mouth = { Color3.fromRGB(20, 8, 7), Enum.Material.SmoothPlastic },
	Tongue = { Color3.fromRGB(184, 57, 59), Enum.Material.SmoothPlastic },
	Ornament = { Color3.fromRGB(232, 168, 30), Enum.Material.Metal, 0.2 },
	Joint = { Color3.fromRGB(232, 168, 30), Enum.Material.Metal, 0.2 },
	Hand = { Color3.fromRGB(232, 168, 30), Enum.Material.Metal, 0.2 },
	Arm = { Color3.fromRGB(185, 132, 74), Enum.Material.Wood },
	Paddle = { Color3.fromRGB(185, 132, 74), Enum.Material.Wood },
	Scarf = { Color3.fromRGB(200, 20, 28), Enum.Material.Fabric },
	Seat = { Color3.fromRGB(212, 21, 29), Enum.Material.Leather, 0.05 },
	SeatSeam = { Color3.fromRGB(110, 8, 13), Enum.Material.Leather },
	Deck = { Color3.fromRGB(58, 48, 43), Enum.Material.Wood },
	Foot = { Color3.fromRGB(30, 28, 28), Enum.Material.SmoothPlastic },
}

local painted = 0
for _, part in model:GetDescendants() do
	if not part:IsA("BasePart") then
		continue
	end
	part.Anchored = true
	part.CanCollide = false
	local look = LOOK[part.Name]
	if look then
		part.Color = look[1]
		part.Material = look[2]
		part.Reflectance = look[3] or 0
		if part:IsA("MeshPart") then
			part.TextureID = ""
		end
		painted += 1
	else
		warn("No colour for part " .. part.Name)
	end
end

model.Name = "CanoeGondolier"
local hull = model:FindFirstChild("Hull", true) :: BasePart
model.PrimaryPart = hull

-- The hull pivot imports rotated; align it to the world so the bounding box
-- measures real height.
hull.PivotOffset = hull.CFrame:ToObjectSpace(CFrame.new(hull.Position))

-- Thin open surfaces need both sides drawn, or Roblox culls them.
local OPEN = { "Hull", "HullInner", "Face", "Deck", "Mouth", "Tongue", "Seam", "Rim", "Foot", "Scarf" }
for _, part in model:GetDescendants() do
	if part:IsA("MeshPart") then
		(part :: any).DoubleSided = table.find(OPEN, part.Name) ~= nil
	end
end

-- 3 studs tall (design doc 2.2f)
local _, size = model:GetBoundingBox()
model:ScaleTo(model:GetScale() * 3 / size.Y)

local folder = ServerStorage:FindFirstChild("Creatures")
assert(folder, "ServerStorage.Creatures is missing")
local old = folder:FindFirstChild(model.Name)
if old then
	old:Destroy()
end
model.Parent = folder

print(`CanoeGondolier: painted {painted} parts, saved to ServerStorage.Creatures`)
