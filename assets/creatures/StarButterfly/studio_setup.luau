--!strict
-- One-time setup for the imported Star Butterfly (StarButterfly_Game.fbx).
-- Import it with the 3D Importer, select the model, paste this file into the Command Bar, press Enter.

local Selection = game:GetService("Selection")
local ChangeHistoryService = game:GetService("ChangeHistoryService")

local found = workspace:FindFirstChild("StarButterfly_Game") or Selection:Get()[1]
assert(found and found:IsA("Model"), "Select the imported Star Butterfly model first")
local imported = found :: Model

-- The glow masks arrive as the textures of two throwaway planes: keep the ids, drop the planes.
local masks: { [string]: string } = {}
for _, tag in { "upper", "lower" } do
	local plane = imported:FindFirstChild(`StarButterfly_Mask_{tag}`, true)
	assert(plane and plane:IsA("MeshPart") and plane.TextureID ~= "", `glow mask plane "{tag}" is missing`)
	masks[tag] = plane.TextureID
	plane:Destroy()
end

-- The 3D Importer stamps a reserved RBX_ReimportId attribute that scripts can't clear,
-- so the parts move into a fresh Model.
local model = Instance.new("Model")
for _, child in imported:GetChildren() do
	child.Parent = model
end
model.Name = "StarButterfly_Preview"
model.Parent = imported.Parent
imported:Destroy()

-- flat colour per part kind (textured parts stay white)
local COLOR: { [string]: Color3 } = {
	Thorax = Color3.fromRGB(176, 87, 138),
	Abdomen = Color3.fromRGB(162, 80, 150),
	Antenna = Color3.fromRGB(130, 58, 130),
	Star = Color3.fromRGB(255, 176, 48),
	UpperArm = Color3.fromRGB(160, 78, 135),
	Forearm = Color3.fromRGB(160, 78, 135),
	Thigh = Color3.fromRGB(160, 78, 135),
	Shin = Color3.fromRGB(163, 80, 137),
}
local WING_GLOW_STRENGTH = 0.35

local count = 0
for _, item in model:GetDescendants() do
	if not item:IsA("MeshPart") then
		continue
	end
	local kind = string.match(item.Name, "^StarButterfly_(%a+)") or ""
	item.Anchored = true
	item.CanCollide = false
	item.CanTouch = false
	item.Material = if kind == "Star" then Enum.Material.Neon else Enum.Material.SmoothPlastic
	item.Color = COLOR[kind] or Color3.new(1, 1, 1)
	local tag = string.match(item.Name, "Wing(%a-)_%a$")
	if tag then
		local look = Instance.new("SurfaceAppearance")
		look.ColorMapContent = Content.fromUri(item.TextureID)
		look.EmissiveMaskContent = Content.fromUri(masks[string.lower(tag)])
		look.EmissiveStrength = WING_GLOW_STRENGTH
		look.Parent = item
		item.DoubleSided = true
	end
	count += 1
end

local thorax = model:FindFirstChild("StarButterfly_Thorax")
assert(thorax and thorax:IsA("BasePart"), "thorax is missing")
model.PrimaryPart = thorax
model.ModelStreamingMode = Enum.ModelStreamingMode.Atomic
Selection:Set({ model })
ChangeHistoryService:SetWaypoint("Set up Star Butterfly")
print(`StarButterfly ready: {count} parts, {math.floor(model:GetExtentsSize().Y * 10 + 0.5) / 10} studs tall`)
