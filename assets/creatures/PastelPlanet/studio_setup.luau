--!strict
-- One-time setup for the imported Pastel Planet (PastelPlanet_Game.fbx).
-- Import it with the 3D Importer, select the model, paste this file into the Command Bar, press Enter.

local Selection = game:GetService("Selection")
local ChangeHistoryService = game:GetService("ChangeHistoryService")

local found = workspace:FindFirstChild("PastelPlanet_Game") or Selection:Get()[1]
assert(found and found:IsA("Model"), "Select the imported Pastel Planet model first")
local imported = found :: Model

-- The 3D Importer stamps a reserved RBX_ReimportId attribute that scripts can't clear,
-- so the parts move into a fresh Model.
local model = Instance.new("Model")
for _, child in imported:GetChildren() do
	child.Parent = model
end
model.Name = "PastelPlanet_Preview"
model.Parent = imported.Parent
imported:Destroy()

-- Parts keep their imported textures (the body stripes are baked into PlanetBody_BaseColor).
local count = 0
for _, item in model:GetDescendants() do
	if not item:IsA("MeshPart") then
		continue
	end
	item.Anchored = true
	item.CanCollide = false
	item.CanTouch = false
	item.Material = Enum.Material.SmoothPlastic
	count += 1
end

local body = model:FindFirstChild("TurquoiseSurface", true)
assert(body and body:IsA("BasePart"), "planet body (TurquoiseSurface) is missing")
model.PrimaryPart = body
model.ModelStreamingMode = Enum.ModelStreamingMode.Atomic
Selection:Set({ model })
ChangeHistoryService:SetWaypoint("Set up Pastel Planet")
print(`PastelPlanet ready: {count} parts, {math.floor(model:GetExtentsSize().Y * 10 + 0.5) / 10} studs tall`)
