--!strict
-- Turns the imported Leaderboard.fbx into the hub leaderboard: scales, turns
-- and places it, colours the meshes, sorts them into the hierarchy and adds the
-- display surfaces that scripts fill. Run in Studio in Edit mode after
-- importing with the 3D Importer (File Geometry > Scale Factor 0.01). To
-- rebuild, delete the old Leaderboard model and import again.
--
-- Filling a row (later, from game data):
--   Leaderboard.DisplayPanel.Entry_01.Surface.Gui -> Rank, Avatar, PlayerName, Score

local CollectionService = game:GetService("CollectionService")
local ChangeHistoryService = game:GetService("ChangeHistoryService")

local POSITION = Vector3.new(-52, 0, 118) -- beside the spin stage
local FACE_TOWARDS = Vector3.new(0, 0, -81) -- the hub spawn
local BACKING_HEIGHT = 12.7
local BACKING_LOCAL = Vector3.new(0, 15.15, 0.1)
local ROW_Z = { 18.65, 16.65, 14.65, 12.65, 10.65 } -- as in build_leaderboard.py
local HEADER_Z = 20.3
local SURFACE_DEPTH = -1.25
local ROW_WIDTH = 15.1
local PIXELS = 50

local COLORS: { [string]: Color3 } = {
	Wood = Color3.fromRGB(122, 70, 40),
	WoodDark = Color3.fromRGB(82, 45, 30),
	Gold = Color3.fromRGB(250, 184, 40),
	GoldDark = Color3.fromRGB(190, 120, 24),
	GoldLight = Color3.fromRGB(255, 218, 82),
	Cream = Color3.fromRGB(255, 246, 214),
	Silver = Color3.fromRGB(158, 176, 208),
	SilverDark = Color3.fromRGB(96, 112, 148),
	Bronze = Color3.fromRGB(208, 116, 52),
	BronzeDark = Color3.fromRGB(138, 72, 36),
	Navy = Color3.fromRGB(30, 34, 54),
	Slate = Color3.fromRGB(60, 68, 96),
	SlateTrim = Color3.fromRGB(112, 124, 156),
	Neon = Color3.fromRGB(70, 222, 255),
	Cyan = Color3.fromRGB(52, 160, 205),
	Red = Color3.fromRGB(216, 40, 44),
	Stone = Color3.fromRGB(136, 134, 152),
	StoneDark = Color3.fromRGB(100, 98, 118),
	Leaf = Color3.fromRGB(92, 190, 52),
	LeafDark = Color3.fromRGB(52, 140, 44),
	Avatar = Color3.fromRGB(206, 212, 224),
}

local function materialFor(group: string, key: string): Enum.Material
	if key == "Neon" then
		return Enum.Material.Neon
	elseif key:find("^Wood") then
		return Enum.Material.Wood
	elseif key:find("^Stone") then
		return Enum.Material.Slate
	elseif group == "Banners" then
		return Enum.Material.Fabric
	elseif group:find("^Entry") or group == "Backing" or key:find("^Leaf") then
		return Enum.Material.SmoothPlastic
	elseif key:find("^Gold") or key:find("^Silver") or key:find("^Bronze") then
		return Enum.Material.Metal
	end
	return Enum.Material.SmoothPlastic
end

-- Where each mesh group goes, as a path under the model.
local function pathFor(group: string): { string }
	local index = group:match("_(%d%d)$")
	if index then
		return { "DisplayPanel", "Entry_" .. index }
	elseif group == "Backing" then
		return { "DisplayPanel" }
	elseif group == "TitlePlaque" or group == "TitleText" then
		return { "Title", "TitlePlaque" }
	elseif group == "Crown" then
		return { "Title", "Crown" }
	elseif group == "LeftWing" or group == "RightWing" or group == "Stars" then
		return { "Decorations", group }
	elseif group == "Banners" or group == "BannerRods" then
		return { "Decorations", "Banners" }
	elseif group == "Rocks" then
		return { "Decorations", "Rocks" }
	elseif group == "NeonAccents" then
		return { "Lighting", "NeonAccents" }
	elseif group == "StoneBase" or group == "GoldTrim" or group == "Plants" then
		return { "Podium", group }
	end
	return { "MainFrame" }
end

local SOLID = { StoneBase = true, GoldTrim = true, MainFrame = true, Backing = true, Supports = true }

local function folder(root: Instance, path: { string }): Instance
	local parent = root
	for _, name in path do
		local child = parent:FindFirstChild(name)
		if not child then
			local model = Instance.new("Model")
			model.Name = name
			model.Parent = parent
			child = model
		end
		parent = child :: Instance
	end
	return parent
end

local function label(parent: Instance, name: string, x: number, width: number, align: Enum.TextXAlignment): TextLabel
	local text = Instance.new("TextLabel")
	text.Name = name
	text.BackgroundTransparency = 1
	text.Position = UDim2.fromScale(x, 0.1)
	text.Size = UDim2.fromScale(width, 0.8)
	text.Font = Enum.Font.FredokaOne
	text.TextScaled = true
	text.TextColor3 = Color3.new(1, 1, 1)
	text.TextStrokeTransparency = 0.4
	text.TextXAlignment = align
	text.Text = ""
	text.Parent = parent
	return text
end

local function surface(parent: Instance, frame: CFrame, z: number): SurfaceGui
	local part = Instance.new("Part")
	part.Name = "Surface"
	part.Size = Vector3.new(ROW_WIDTH, 1.38, 0.05)
	part.CFrame = frame * CFrame.new(0, z, SURFACE_DEPTH)
	part.Transparency = 1
	part.Anchored = true
	part.CanCollide = false
	part.CanQuery = false
	part.CanTouch = false
	part.CastShadow = false
	part.Parent = parent
	local gui = Instance.new("SurfaceGui")
	gui.Name = "Gui"
	gui.Face = Enum.NormalId.Front
	gui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
	gui.PixelsPerStud = PIXELS
	gui.LightInfluence = 0
	gui.MaxDistance = 400
	gui.Parent = part
	return gui
end

local imported = workspace:FindFirstChild("LeaderboardImport") or workspace:FindFirstChild("Leaderboard")
assert(imported and imported:IsA("Model"), "import assets/world/leaderboard/Leaderboard.fbx first")
assert(not imported:GetAttribute("Built"), "already built: delete it and import again")

local meshes: { MeshPart } = {}
for _, item in imported:GetDescendants() do
	if item:IsA("MeshPart") then
		table.insert(meshes, item)
	end
end
local function find(name: string): MeshPart
	for _, mesh in meshes do
		if mesh.Name:find(name, 1, true) then
			return mesh
		end
	end
	error("mesh missing: " .. name)
end

local backing = find("Backing__Navy")
imported:ScaleTo(imported:GetScale() * BACKING_HEIGHT / backing.Size.Y)

local ground = workspace:Raycast(
	POSITION + Vector3.new(0, 100, 0),
	Vector3.new(0, -200, 0),
	(function()
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		params.FilterDescendantsInstances = { imported }
		return params
	end)()
)
local at = Vector3.new(POSITION.X, if ground then ground.Position.Y else 0, POSITION.Z)
local frame = CFrame.lookAt(at, Vector3.new(FACE_TOWARDS.X, at.Y, FACE_TOWARDS.Z))

-- The rows stand in front of the backing: that direction is the model's front.
local front = (find("Entry_01__Gold").Position - backing.Position) * Vector3.new(1, 0, 1)
local turn = math.atan2(front.Unit:Cross(frame.LookVector).Y, front.Unit:Dot(frame.LookVector))
local pivot = imported:GetPivot()
local centre = backing.Position
imported:PivotTo(CFrame.new(centre) * CFrame.Angles(0, turn, 0) * CFrame.new(-centre) * pivot)
imported:PivotTo(imported:GetPivot() + (frame:PointToWorldSpace(BACKING_LOCAL) - backing.Position))

local board = Instance.new("Model")
board.Name = "Leaderboard"
board.WorldPivot = frame
board:SetAttribute("Built", true)
for _, mesh in meshes do
	local group, key = mesh.Name:match("^(.-)__(%a+)")
	assert(group and key and COLORS[key], "unexpected mesh name: " .. mesh.Name)
	mesh.Color = COLORS[key]
	mesh.Material = materialFor(group, key)
	mesh.TextureID = ""
	mesh.Anchored = true
	mesh.CanCollide = SOLID[group] == true
	mesh.CanTouch = false
	mesh.CastShadow = key ~= "Neon"
	mesh.Parent = folder(board, pathFor(group))
end

for rank, z in ROW_Z do
	local entry = folder(board, { "DisplayPanel", string.format("Entry_%02d", rank) })
	entry:SetAttribute("Rank", rank)
	CollectionService:AddTag(entry, "LeaderboardEntry")
	local gui = surface(entry, frame, z)
	label(gui, "Rank", 0.047, 0.072, Enum.TextXAlignment.Center)
	local avatar = Instance.new("ImageLabel")
	avatar.Name = "Avatar"
	avatar.BackgroundTransparency = 1
	avatar.AnchorPoint = Vector2.new(0.5, 0.5)
	avatar.Position = UDim2.fromScale(0.238, 0.5)
	avatar.Size = UDim2.fromOffset(56, 56)
	local round = Instance.new("UICorner")
	round.CornerRadius = UDim.new(1, 0)
	round.Parent = avatar
	avatar.Parent = gui
	label(gui, "PlayerName", 0.31, 0.38, Enum.TextXAlignment.Left)
	label(gui, "Score", 0.71, 0.27, Enum.TextXAlignment.Right)
end

local header = surface(folder(board, { "DisplayPanel", "Header" }), frame, HEADER_Z)
label(header, "Rank", 0.047, 0.072, Enum.TextXAlignment.Center).Text = "#"
label(header, "Player", 0.31, 0.38, Enum.TextXAlignment.Left).Text = "Player"
label(header, "Score", 0.71, 0.27, Enum.TextXAlignment.Right).Text = "Score"

imported:Destroy()
CollectionService:AddTag(board, "Leaderboard")
board.Parent = workspace
ChangeHistoryService:SetWaypoint("Build the hub leaderboard")
return `built {#meshes} meshes at {at}`
