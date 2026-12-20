--!strict
-- One-time setup for the imported Cathedral Dragon (CathedralDragon_Game.glb).
-- Run in Studio's Command Bar after File > Import 3D.

local ServerStorage = game:GetService("ServerStorage")

local HEIGHT = 10.25 -- studs, as modelled
local PREVIEW_AT = Vector3.new(-26, 0, -6) -- clear of the spawn and the other previews

local found: Model? = nil
for _, item in workspace:GetDescendants() do
	if item:IsA("MeshPart") and string.match(item.Name, "^CD_Body_Ivory") then
		found = item:FindFirstAncestorOfClass("Model")
	end
end
assert(found, "Import CathedralDragon_Game.glb first")
local source = found :: Model
while source.Parent and source.Parent:IsA("Model") do
	source = source.Parent :: Model
end

-- A fresh Model leaves the importer's reserved attributes behind.
local model = Instance.new("Model")
model.Name = "CathedralDragon"
for _, part in source:GetDescendants() do
	if part:IsA("MeshPart") then
		part.Parent = model
	end
end
source:Destroy()
model.Parent = workspace

-- name suffix -> colour, material, reflectance
local LOOK: { [string]: { any } } = {
	Ivory = { "E6D9C0", Enum.Material.SmoothPlastic, 0 },
	Stone = { "DCCBAA", Enum.Material.SmoothPlastic, 0 },
	Gold = { "EBB448", Enum.Material.SmoothPlastic, 0.22 },
	Membrane = { "4C6488", Enum.Material.SmoothPlastic, 0 },
	Terracotta = { "B65C3C", Enum.Material.SmoothPlastic, 0 },
	SlateRoof = { "6C7C95", Enum.Material.SmoothPlastic, 0 },
	WindowGlass = { "2A2E3C", Enum.Material.SmoothPlastic, 0.1 },
	GlassBlue = { "4A6FB4", Enum.Material.SmoothPlastic, 0.2 },
	GlassViolet = { "7866A8", Enum.Material.SmoothPlastic, 0.2 },
	EyeGold = { "E3A52A", Enum.Material.SmoothPlastic, 0.15 },
	Pupil = { "170D06", Enum.Material.SmoothPlastic, 0.1 },
	Glint = { "FFFFFF", Enum.Material.Neon, 0 },
	Line = { "7A5A40", Enum.Material.SmoothPlastic, 0 },
}

local painted, total = 0, 0
local parts: { [string]: MeshPart } = {}
for _, part in model:GetChildren() do
	if not part:IsA("MeshPart") then
		continue
	end
	total += 1
	part.Anchored = true
	part.CanCollide = false
	part.CanTouch = false
	part.TextureID = ""
	local appearance = part:FindFirstChildWhichIsA("SurfaceAppearance")
	if appearance then
		appearance:Destroy()
	end
	local group, key = string.match(part.Name, "^CD_(%w+)_(%a+)")
	local look = if key then LOOK[key] else nil
	if look then
		part.Color = Color3.fromHex(look[1])
		part.Material = look[2]
		part.Reflectance = look[3]
		painted += 1
	end
	if group and key then
		parts[`{group}_{key}`] = part
	end
end

local head, tail = parts.Head_Ivory, parts.Tail_Ivory
local leg = parts.LegFL_Ivory
assert(head and tail and leg, "Imported model is missing expected parts")
assert(head.Position.Y > leg.Position.Y, "Model imported lying down: re-import with Y up")

local function extents(): (Vector3, Vector3)
	local low = Vector3.one * math.huge
	local high = -low
	for _, part in model:GetChildren() do
		if part:IsA("BasePart") then
			local cf, half = part.CFrame, part.Size / 2
			local reach = Vector3.new(
				math.abs(cf.RightVector.X) * half.X + math.abs(cf.UpVector.X) * half.Y + math.abs(cf.LookVector.X) * half.Z,
				math.abs(cf.RightVector.Y) * half.X + math.abs(cf.UpVector.Y) * half.Y + math.abs(cf.LookVector.Y) * half.Z,
				math.abs(cf.RightVector.Z) * half.X + math.abs(cf.UpVector.Z) * half.Y + math.abs(cf.LookVector.Z) * half.Z
			)
			low = low:Min(cf.Position - reach)
			high = high:Max(cf.Position + reach)
		end
	end
	return low, high
end

local low, high = extents()
model.WorldPivot = CFrame.new((low + high) / 2)
model:ScaleTo(HEIGHT / (high.Y - low.Y))

-- face -Z (Roblox forward)
local facing = head.Position - tail.Position
local yaw = math.atan2(facing.X, facing.Z) -- 0 when facing +Z
model:PivotTo(CFrame.new(model:GetPivot().Position) * CFrame.Angles(0, math.pi - yaw, 0) * model:GetPivot().Rotation)

low, high = extents()
local centre = (low + high) / 2
model:TranslateBy(Vector3.new(PREVIEW_AT.X - centre.X, PREVIEW_AT.Y - low.Y, PREVIEW_AT.Z - centre.Z))
model.PrimaryPart = parts.Body_Ivory
model.ModelStreamingMode = Enum.ModelStreamingMode.Atomic

local folder = ServerStorage:FindFirstChild("Creatures")
if folder then
	local old = folder:FindFirstChild("CathedralDragon")
	if old then
		old:Destroy()
	end
	model:Clone().Parent = folder
end
local oldPreview = workspace:FindFirstChild("CathedralDragon_Preview")
if oldPreview then
	oldPreview:Destroy()
end
model.Name = "CathedralDragon_Preview"
game:GetService("ChangeHistoryService"):SetWaypoint("Set up Cathedral Dragon")

low, high = extents()
return `painted {painted}/{total} parts, size {high - low}, head z {head.Position.Z} tail z {tail.Position.Z}`
