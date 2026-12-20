--!strict
-- One-time setup for the imported Lighthouse Seahorse (LighthouseSeahorse_Game.fbx).
-- Import it with the 3D Importer, select the model, paste this file into the Command Bar, press Enter.

local Selection = game:GetService("Selection")
local ChangeHistoryService = game:GetService("ChangeHistoryService")

local HEIGHT = 7.85 -- studs

local found = workspace:FindFirstChild("LighthouseSeahorse_Game") or Selection:Get()[1]
assert(found and found:IsA("Model"), "Select the imported seahorse model first")
local model = found :: Model

local function part(name: string): MeshPart
	local item = model:FindFirstChild(`LighthouseSeahorse_{name}`, true)
	assert(item and item:IsA("MeshPart"), `part "{name}" is missing`)
	return item
end

for _, item in model:GetDescendants() do
	if item:IsA("MeshPart") then
		item.Anchored = true
		item.CanCollide = false
		item.CanTouch = false
		item.Material = Enum.Material.SmoothPlastic
		item.Color = Color3.new(1, 1, 1) -- colours come from the palette texture
	end
end

local glass = part("Glass")
glass.TextureID = ""
glass.Color = Color3.fromRGB(255, 214, 110)
glass.Transparency = 0.45

local light = part("Light")
light.TextureID = ""
light.Color = Color3.fromRGB(255, 224, 110)
light.Material = Enum.Material.Neon
if not light:FindFirstChildOfClass("PointLight") then
	local glow = Instance.new("PointLight")
	glow.Color = Color3.fromRGB(255, 196, 90)
	glow.Range = 10
	glow.Brightness = 1.5
	glow.Parent = light
end

model:ScaleTo(model:GetScale() * HEIGHT / model:GetExtentsSize().Y)
-- the importer tips each part's pivot on its side
for _, item in model:GetDescendants() do
	if item:IsA("BasePart") then
		item.PivotOffset = CFrame.identity
	end
end
model.PrimaryPart = part("Body")
model.Name = "LighthouseSeahorse"
model.ModelStreamingMode = Enum.ModelStreamingMode.Atomic
Selection:Set({ model })
ChangeHistoryService:SetWaypoint("Set up Lighthouse Seahorse")
print("LighthouseSeahorse ready")
