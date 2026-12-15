--!strict
-- Builds a stand-in BaseTemplate until the real one from step 2.5a exists
-- in ServerStorage. It has the same parts BaseService looks for:
--   Floor (PrimaryPart), Slot1..Slot10 (tag "Slot", SlotIndex attribute),
--   CollectPad, FoodStand, Door, NameSign (SurfaceGui + TextLabel).
-- The front (door, sign) faces -Z, which BaseService turns to the plaza.
-- Pads sit in 2 rows of 5; BaseService repeats that pattern for slots 11+.
-- Sizes here are placeholder geometry, not tuning numbers.

local CollectionService = game:GetService("CollectionService")

local FLOOR_SIZE = Vector3.new(64, 1, 72)
local PAD_SIZE = Vector3.new(6, 0.4, 6)
local PAD_SPACING = 8
local PADS_PER_ROW = 5
local PAD_ROWS = 2
local FIRST_ROW_Z = 30 -- back of the base; later rows step toward the front
local FRONT_Z = -FLOOR_SIZE.Z / 2

local PlaceholderBase = {}

local function part(model: Model, name: string, size: Vector3, cframe: CFrame, color: Color3): Part
	local p = Instance.new("Part")
	p.Name = name
	p.Size = size
	p.CFrame = cframe
	p.Color = color
	p.Anchored = true
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	p.Parent = model
	return p
end

function PlaceholderBase.build(): Model
	local model = Instance.new("Model")
	model.Name = "BaseTemplate"

	local floor = part(model, "Floor", FLOOR_SIZE, CFrame.new(), Color3.fromRGB(120, 200, 120))
	model.PrimaryPart = floor
	local top = FLOOR_SIZE.Y / 2

	for row = 1, PAD_ROWS do
		for col = 1, PADS_PER_ROW do
			local index = (row - 1) * PADS_PER_ROW + col
			local x = (col - (PADS_PER_ROW + 1) / 2) * PAD_SPACING
			local z = FIRST_ROW_Z - (row - 1) * PAD_SPACING
			local pad = part(
				model,
				`Slot{index}`,
				PAD_SIZE,
				CFrame.new(x, top + PAD_SIZE.Y / 2, z),
				Color3.fromRGB(240, 240, 240)
			)
			pad:SetAttribute("SlotIndex", index)
			CollectionService:AddTag(pad, "Slot")
		end
	end

	part(
		model,
		"CollectPad",
		Vector3.new(8, 0.4, 8),
		CFrame.new(-16, top + 0.2, -24),
		Color3.fromRGB(255, 210, 60)
	)
	part(
		model,
		"FoodStand",
		Vector3.new(6, 4, 4),
		CFrame.new(16, top + 2, -24),
		Color3.fromRGB(200, 120, 60)
	)

	local door = part(
		model,
		"Door",
		Vector3.new(14, 10, 1),
		CFrame.new(0, top + 5, FRONT_Z),
		Color3.fromRGB(80, 160, 255)
	)
	door.Transparency = 0.7
	door.CanCollide = false

	local sign = part(
		model,
		"NameSign",
		Vector3.new(18, 4, 1),
		CFrame.new(0, top + 13, FRONT_Z),
		Color3.fromRGB(40, 40, 40)
	)
	local gui = Instance.new("SurfaceGui")
	gui.Face = Enum.NormalId.Front
	gui.Parent = sign
	local label = Instance.new("TextLabel")
	label.Size = UDim2.fromScale(1, 1)
	label.BackgroundTransparency = 1
	label.TextScaled = true
	label.Font = Enum.Font.GothamBold
	label.TextColor3 = Color3.new(1, 1, 1)
	label.Text = "Base"
	label.Parent = gui

	return model
end

return PlaceholderBase
