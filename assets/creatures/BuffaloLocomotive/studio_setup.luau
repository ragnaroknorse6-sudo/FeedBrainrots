--!strict
-- One-time setup for the imported Buffalo Locomotive (BuffaloLocomotive_Game.fbx).
-- Import it with the 3D Importer, select the model, paste this file into the Command Bar, press Enter.
-- Spinning later: each wheel turns about the X axis through its own centre. With wheel angle a, both rods
-- move (without turning) by Vector3.new(0, r * (math.cos(a) - 1), r * math.sin(a)) from rest, where r is
-- the CrankRadius attribute; flip the sign of the Z term if the rod runs the opposite way to the wheels.

local Selection = game:GetService("Selection")
local ChangeHistoryService = game:GetService("ChangeHistoryService")

local HEIGHT = 7.84 -- studs, wheels to top of the steam
local CRANK_RADIUS = 0.34 -- studs, at HEIGHT

local found = workspace:FindFirstChild("BuffaloLocomotive_Game") or Selection:Get()[1]
assert(found and found:IsA("Model"), "Select the imported locomotive model first")
local model = found :: Model

local function part(name: string): MeshPart
	local item = model:FindFirstChild(`BuffaloLocomotive_{name}`, true)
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

model:ScaleTo(model:GetScale() * HEIGHT / model:GetExtentsSize().Y)
-- the importer tips each part's pivot on its side
for _, item in model:GetDescendants() do
	if item:IsA("BasePart") then
		item.PivotOffset = CFrame.identity
	end
end
model.PrimaryPart = part("Body")
model.Name = "BuffaloLocomotive"
model:SetAttribute("CrankRadius", CRANK_RADIUS)
model.ModelStreamingMode = Enum.ModelStreamingMode.Atomic
Selection:Set({ model })
ChangeHistoryService:SetWaypoint("Set up Buffalo Locomotive")
print("BuffaloLocomotive ready")
