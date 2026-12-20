--!strict
-- One-time setup for the imported Queen Bee (QueenBee_Game.fbx).
-- Import it with the 3D Importer, paste this file into the Command Bar, press Enter.

local Selection = game:GetService("Selection")
local ChangeHistoryService = game:GetService("ChangeHistoryService")

local found = workspace:FindFirstChild("QueenBee_Game")
assert(found and found:IsA("Model"), "Import QueenBee_Game.fbx first")
local imported = found :: Model

-- The 3D Importer stamps a reserved RBX_ReimportId attribute that scripts can't clear,
-- so the parts move into a fresh Model.
local model = Instance.new("Model")
for _, child in imported:GetChildren() do
	child.Parent = model
end
model.Name = "QueenBee_Preview"
model.Parent = workspace
imported:Destroy()

local WING_TRANSPARENCY = 0.25

local count = 0
for _, item in model:GetDescendants() do
	if not item:IsA("MeshPart") then
		continue
	end
	item.Anchored = true
	item.CanCollide = false
	item.CanTouch = false
	item.Material = Enum.Material.SmoothPlastic
	item.Color = Color3.new(1, 1, 1)
	if string.find(item.Name, "Wing") then
		item.DoubleSided = true
		item.Transparency = WING_TRANSPARENCY
		item.CastShadow = false
	end
	count += 1
end

local torso = model:FindFirstChild("QueenBee_Torso", true)
assert(torso and torso:IsA("BasePart"), "torso is missing")
model.PrimaryPart = torso
-- the importer leaves this pivot rotated; make it upright so placing and scaling behave
torso.PivotOffset = torso.CFrame:ToObjectSpace(CFrame.new(torso.Position))
model.ModelStreamingMode = Enum.ModelStreamingMode.Atomic
Selection:Set({ model })
ChangeHistoryService:SetWaypoint("Set up Queen Bee")
print(`QueenBee ready: {count} parts, {math.floor(model:GetExtentsSize().Y * 10 + 0.5) / 10} studs tall`)
