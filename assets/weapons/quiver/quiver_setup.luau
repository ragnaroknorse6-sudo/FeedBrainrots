--!strict
-- Turns the imported ArcherQuiver_Split.fbx (Workspace.ArcherQuiverSplit,
-- asset 96653887700913, one MeshPart per mesh and material, named
-- "<Mesh>__<Material>") into the template ServerStorage.ArcherQuiver.
-- Run in Studio's edit mode.
--
-- The template has an invisible RootPart at the centre of an R15 UpperTorso;
-- the quiver sits behind it (+Z, behind a character facing -Z) and every
-- mesh is welded to the root. Colours come from the material names, because
-- the source textures were not saved with the .blend.

local ServerStorage = game:GetService("ServerStorage")

local SOURCE, NAME = "ArcherQuiverSplit", "ArcherQuiver"
local TORSO_BACK = 0.5 -- studs from the UpperTorso centre to its back
local BODY_HEIGHT = -0.15 -- where the quiver body's centre sits on the torso
local TILT = math.rad(12) -- leans the top toward the bow hand's shoulder

local P, F, L, M = Enum.Material.SmoothPlastic, Enum.Material.Fabric, Enum.Material.Leather, Enum.Material.Metal
local LOOKS: { [string]: { any } } = {
	Fabric_Purple = { Color3.fromRGB(120, 66, 186), F },
	Fabric_Turquoise = { Color3.fromRGB(38, 196, 196), F },
	Leather_Pink = { Color3.fromRGB(240, 118, 176), L },
	Leather_Turquoise = { Color3.fromRGB(30, 170, 175), L },
	Metal_Gold = { Color3.fromRGB(255, 196, 64), M },
	Plastic_Lavender = { Color3.fromRGB(186, 158, 236), P },
	Plastic_Pink = { Color3.fromRGB(255, 128, 186), P },
	Plastic_Purple = { Color3.fromRGB(132, 72, 200), P },
	Plastic_Teal = { Color3.fromRGB(20, 148, 150), P },
	Plastic_Turquoise = { Color3.fromRGB(48, 208, 204), P },
	Plastic_White = { Color3.fromRGB(246, 246, 250), P },
	Plastic_Yellow = { Color3.fromRGB(255, 218, 60), P },
}

local source = workspace:FindFirstChild(SOURCE)
assert(source and source:IsA("Model"), `insert {SOURCE} into Workspace first`)

local parts: { MeshPart } = {}
for _, item in source:GetDescendants() do
	if item:IsA("MeshPart") then
		table.insert(parts, item)
	end
end
local function centreOf(prefix: string): Vector3
	local sum, count = Vector3.zero, 0
	for _, part in parts do
		if part.Name:sub(1, #prefix) == prefix then
			sum += part.Position
			count += 1
		end
	end
	assert(count > 0, `no part named {prefix}*`)
	return sum / count
end

-- The emblem faces away from the body; the straps lie against it.
local body = centreOf("Quiver_MainBody")
local out = centreOf("Quiver_StarEmblem") - centreOf("Quiver_BackPadding")
out = Vector3.new(out.X, 0, out.Z).Unit
local frame = CFrame.lookAt(body, body - out) -- local +Z is out

local model = Instance.new("Model")
model.Name = NAME
local root = Instance.new("Part")
root.Name = "RootPart"
root.Size = Vector3.one * 0.2
root.Transparency = 1
root.CFrame = CFrame.new()
model.PrimaryPart = root
root.Parent = model

local placed: { [MeshPart]: CFrame } = {}
local backZ = math.huge
for _, part in parts do
	local local_ = frame:ToObjectSpace(part.CFrame)
	placed[part] = local_
	if part.Name:sub(1, #"Quiver_BackPadding") == "Quiver_BackPadding" then
		backZ = math.min(backZ, local_.Position.Z - part.Size.Z / 2)
	end
end
local shift = CFrame.new(0, BODY_HEIGHT, TORSO_BACK - backZ)
local lean = CFrame.new(0, 0, TORSO_BACK) * CFrame.Angles(0, 0, -TILT) * CFrame.new(0, 0, -TORSO_BACK)

for _, part in parts do
	local copy = part:Clone()
	copy:ClearAllChildren()
	local material = part.Name:match("__(.+)$")
	local look = if material then LOOKS[material] else nil
	if look then
		copy.Color = look[1]
		copy.Material = look[2]
	else
		warn(`[quiver_setup] no look for {part.Name}`)
	end
	copy.CFrame = lean * shift * placed[part]
	copy.Anchored = false
	copy.Massless = true
	copy.CanCollide, copy.CanTouch, copy.CanQuery = false, false, false
	copy.CastShadow = false
	pcall(function()
		copy.DoubleSided = true
	end)
	local weld = Instance.new("WeldConstraint")
	weld.Part0 = root
	weld.Part1 = copy
	weld.Parent = copy
	copy.Parent = model
end
root.Anchored = false
root.Massless = true
root.CanCollide, root.CanTouch, root.CanQuery = false, false, false

local old = ServerStorage:FindFirstChild(NAME)
if old then
	old:Destroy()
end
model.Parent = ServerStorage
game:GetService("ChangeHistoryService"):SetWaypoint("Build ArcherQuiver template")
return #parts
