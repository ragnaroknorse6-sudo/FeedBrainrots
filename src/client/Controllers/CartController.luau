--!strict
-- Draws the cart a player pushes, with the capsules in it and how full it is.
-- The server says what is in it with one character attribute (CapsuleService).
-- Everything is welded to the pusher, so nothing runs per frame.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Cart = require(ReplicatedStorage.Shared.Math.Cart)
local Config = require(ReplicatedStorage.Shared.Config)

local CART = Config.Cart
local CAPSULE = Config.Capsule
local TRACK = Config.Upgrades.Cart

type Visual = {
	tier: number,
	model: Model,
	bed: CFrame, -- the middle of the bed's floor, from the pusher's root
	root: BasePart,
	capsules: { Model },
	label: TextLabel,
}

local CartController = {}

local visuals: { [Model]: Visual } = {}
local folder: Folder

local function piece(parent: Instance, size: Vector3, color: Color3, at: CFrame): Part
	local part = Instance.new("Part")
	part.Size = size
	part.Color = color
	part.CFrame = at
	part.Material = Enum.Material.SmoothPlastic
	part.CastShadow = false
	part.Parent = parent
	return part
end

local function sphere(part: Part)
	local mesh = Instance.new("SpecialMesh")
	mesh.MeshType = Enum.MeshType.Sphere
	mesh.Parent = part
end

-- Makes every part of `model` follow `root` where it is now, weightless.
local function attach(model: Model, root: BasePart)
	for _, part in model:GetDescendants() do
		if part:IsA("BasePart") then
			part.CanCollide, part.CanQuery, part.CanTouch = false, false, false
			part.Massless = true
			part.Anchored = false
			local weld = Instance.new("WeldConstraint")
			weld.Part0 = root
			weld.Part1 = part
			weld.Parent = part
		end
	end
end

-- A plain cart on the origin's ground, front to -Z.
local function placeholder(tier: number): Model
	local model = Instance.new("Model")
	local width = CART.Columns * CART.Spacing + CART.WallThickness * 2
	local depth = CART.Rows[tier] * CART.Spacing + CART.WallThickness * 2
	local rarity = Config.Rarities[TRACK.rarities[tier] :: any]
	local color = rarity.color
	local thick, wall = CART.WallThickness, CART.WallHeight
	piece(
		model,
		Vector3.new(width, thick, depth),
		color,
		CFrame.new(0, CART.BedHeight - thick / 2, 0)
	)
	for _, side in { -1, 1 } do
		piece(
			model,
			Vector3.new(thick, wall, depth),
			color,
			CFrame.new(side * (width - thick) / 2, CART.BedHeight + wall / 2, 0)
		)
		piece(
			model,
			Vector3.new(width, wall, thick),
			color,
			CFrame.new(0, CART.BedHeight + wall / 2, side * (depth - thick) / 2)
		)
		piece(
			model,
			Vector3.new(thick, CART.HandleHeight, thick),
			CART.HandleColor,
			CFrame.new(
				side * (width - thick) / 2,
				CART.BedHeight + CART.HandleHeight / 2,
				depth / 2
			)
		)
		for _, along in { -1, 1 } do
			local wheel = piece(
				model,
				Vector3.new(CART.WheelWidth, CART.WheelSize, CART.WheelSize),
				CART.WheelColor,
				CFrame.new(
					side * width / 2,
					CART.WheelSize / 2,
					along * (depth - CART.WheelSize) / 2
				)
			)
			wheel.Shape = Enum.PartType.Cylinder
		end
	end
	piece(
		model,
		Vector3.new(width, thick, thick),
		CART.HandleColor,
		CFrame.new(0, CART.BedHeight + CART.HandleHeight, depth / 2)
	)
	return model
end

local function findBed(model: Model): Vector3?
	local bed = model:FindFirstChild(CART.BedName, true)
	if bed and bed:IsA("Attachment") then
		return bed.WorldPosition
	elseif bed and bed:IsA("BasePart") then
		return bed.Position
	end
	return nil
end

-- How far the root is above the ground its character stands on.
local function rootHeight(character: Model, root: BasePart): number
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	return root.Size.Y / 2 + if humanoid then humanoid.HipHeight else 0
end

local function build(character: Model, root: BasePart, tier: number): Visual
	local models = ReplicatedStorage:FindFirstChild(CART.ModelsFolder)
	local template = if models
		then models:FindFirstChild(`{CART.ModelPrefix}{TRACK.counts[tier]}`)
		else nil
	local model = if template and template:IsA("Model") then template:Clone() else placeholder(tier)
	model.Name = "Cart"

	-- Its box stands on the ground, its back edge Gap in front of the root.
	local box, size = model:GetBoundingBox()
	local pivot = model:GetPivot()
	local front = CFrame.new(box.Position) * pivot.Rotation
	local target = root.CFrame
		* CFrame.new(0, size.Y / 2 - rootHeight(character, root), -(CART.Gap + size.Z / 2))
	model:PivotTo(target * front:ToObjectSpace(pivot))

	local bedAt = findBed(model)
	local middle = root.CFrame:ToObjectSpace(target).Position
	local bed = if bedAt
		then root.CFrame:PointToObjectSpace(bedAt)
		else Vector3.new(middle.X, CART.BedHeight - rootHeight(character, root), middle.Z)
	-- The label hangs over the capsules, not over the pusher.
	local anchor = piece(
		model,
		Vector3.one * CART.WallThickness,
		CART.WheelColor,
		root.CFrame * CFrame.new(bed)
	)
	anchor.Name = "LabelAnchor"
	anchor.Transparency = 1
	attach(model, root)

	local gui = Instance.new("BillboardGui")
	gui.Size = CART.LabelSize
	gui.MaxDistance = CART.LabelDistance
	gui.AlwaysOnTop = true
	gui.Adornee = anchor
	local layers = math.ceil(TRACK.counts[tier] / (CART.Columns * CART.Rows[tier]))
	gui.StudsOffsetWorldSpace = Vector3.yAxis * (layers * CART.LayerHeight + CART.LabelHeight)
	gui.Parent = model
	local label = Instance.new("TextLabel")
	label.Size = UDim2.fromScale(1, 1)
	label.BackgroundTransparency = 1
	label.TextStrokeTransparency = 0.3
	label.Font = Config.UiTheme.Fonts.Title
	label.TextScaled = true
	label.Parent = gui

	model.Parent = folder
	return {
		tier = tier,
		model = model,
		bed = CFrame.new(bed),
		root = root,
		capsules = {},
		label = label,
	}
end

-- A light version of CapsuleController's capsule: there may be 24.
local function addCapsule(visual: Visual, index: number, aura: string)
	local size = CART.CapsuleSize
	local offset =
		Cart.slot(index, CART.Columns, CART.Rows[visual.tier], CART.Spacing, CART.LayerHeight)
	local at = visual.root.CFrame * visual.bed * CFrame.new(offset + Vector3.yAxis * (size / 2))
	local model = Instance.new("Model")
	model.Name = "CartCapsule"
	model:SetAttribute("Aura", aura)
	local style = (Config.Bubbles.Auras :: any)[aura]
	local body = piece(
		model,
		Vector3.new(size * 0.8, size, size * 0.8),
		if style then style.color else CAPSULE.Color,
		at
	)
	sphere(body)
	if style then
		body.Material = Enum.Material.Neon
	end
	sphere(
		piece(
			model,
			Vector3.new(size * 0.84, size * 0.18, size * 0.84),
			CAPSULE.GoldColor,
			at * CFrame.new(0, -size * 0.1, 0)
		)
	)
	attach(model, visual.root)
	model.Parent = visual.model
	visual.capsules[index] = model
end

local function remove(character: Model)
	local visual = visuals[character]
	if visual then
		visuals[character] = nil
		visual.model:Destroy()
	end
end

local function refresh(character: Model)
	local text = character:GetAttribute(CART.LoadAttribute)
	local load = if typeof(text) == "string" then Cart.decode(text) else nil
	local root = character:FindFirstChild("HumanoidRootPart")
	if
		load == nil
		or TRACK.counts[load.tier] == nil
		or root == nil
		or not root:IsA("BasePart")
		or not character:IsDescendantOf(Workspace)
	then
		remove(character)
		return
	end
	local visual = visuals[character]
	if visual == nil or visual.tier ~= load.tier or visual.root ~= root then
		remove(character)
		visual = build(character, root, load.tier)
		visuals[character] = visual
	end
	for index = 1, math.max(#visual.capsules, #load.auras) do
		local shown, aura = visual.capsules[index], load.auras[index]
		if shown and shown:GetAttribute("Aura") ~= aura then
			shown:Destroy()
			visual.capsules[index] = nil :: any
			shown = nil :: any
		end
		if shown == nil and aura then
			addCapsule(visual, index, aura)
		end
	end
	local capacity = TRACK.counts[load.tier]
	visual.label.Text = `{#load.auras}/{capacity}`
	visual.label.TextColor3 = if #load.auras >= capacity
		then CART.LabelFullColor
		else Color3.new(1, 1, 1)
end

-- The connections go with the character when it is destroyed.
local function addCharacter(character: Model)
	character:GetAttributeChangedSignal(CART.LoadAttribute):Connect(function()
		refresh(character)
	end)
	character.AncestryChanged:Connect(function()
		if not character:IsDescendantOf(Workspace) then
			remove(character)
		end
	end)
	-- A character that streams in, or out and back, gets its root late.
	character.ChildAdded:Connect(function(child: Instance)
		if child.Name == "HumanoidRootPart" then
			refresh(character)
		end
	end)
	character.ChildRemoved:Connect(function(child: Instance)
		if child.Name == "HumanoidRootPart" then
			remove(character)
		end
	end)
	refresh(character)
end

local function addPlayer(player: Player)
	player.CharacterAdded:Connect(addCharacter)
	if player.Character then
		addCharacter(player.Character)
	end
end

function CartController.init()
	folder = Instance.new("Folder")
	folder.Name = "CartVisuals"
	folder.Parent = Workspace
end

function CartController.start()
	Players.PlayerAdded:Connect(addPlayer)
	for _, player in Players:GetPlayers() do
		addPlayer(player)
	end
end

return CartController
