--!strict
-- The Food button in the item bar. Point at it (tap on a phone) to see every
-- food and how many you hold; pick one to hold it. The button then keeps that
-- food, so clicking it takes it out and puts it away until you pick another.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local Config = require(ReplicatedStorage.Shared.Config)
local FoodModels = require(ReplicatedStorage.Shared.FoodModels)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local ButtonFx = require(script.Parent.ButtonFx)
local Kit = require(script.Parent.Kit)
local Skin = require(script.Parent.Skin)
local WeatherBadge = require(script.Parent.WeatherBadge)

local HUD = Config.Hud
local LOOK = HUD.Hotbar
local FOOD = LOOK.Food
local COLORS = HUD.Colors
local FEED = Config.Feed

local player = Players.LocalPlayer

type Cell = {
	button: TextButton,
	count: TextLabel,
	ring: UIStroke,
	picture: ViewportFrame,
}

local FoodDock = {}

local holder: Frame
local button: TextButton
local ring: UIStroke
local picture: ViewportFrame
local label: TextLabel
local list: Frame
local cells: { [string]: Cell } = {}
local tools: { [string]: Tool } = {}
local chosen: string? = nil
local pictured: string? = nil
local overButton, overList = false, false

local function humanoidOf(): Humanoid?
	local character = player.Character
	local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
	return if humanoid and humanoid.Health > 0 then humanoid else nil
end

local function isHeld(tool: Tool?): boolean
	return tool ~= nil and tool.Parent == player.Character
end

local function countOf(foodId: string): number
	local tool = tools[foodId]
	local count = if tool then tool:GetAttribute(FEED.ToolCountAttribute) else nil
	return if typeof(count) == "number" then count else 0
end

-- The food's own model, turned to the camera.
local function show(frame: ViewportFrame, foodId: string)
	frame:ClearAllChildren()
	local model = FoodModels.make(foodId, 1, CFrame.Angles(0, math.rad(FOOD.Turn), 0))
	model.Anchored = true
	local camera = Instance.new("Camera")
	camera.FieldOfView = FOOD.FieldOfView
	local reach = model.Size.Magnitude / 2 / math.sin(math.rad(FOOD.FieldOfView) / 2)
	camera.CFrame = CFrame.lookAt(FOOD.Look.Unit * reach, Vector3.zero)
	camera.Parent = frame
	frame.CurrentCamera = camera
	model.Parent = frame
end

local function makePicture(parent: Instance, size: UDim2, position: UDim2): ViewportFrame
	local frame = Instance.new("ViewportFrame")
	frame.BackgroundTransparency = 1
	frame.AnchorPoint = Vector2.new(0.5, 0.5)
	frame.Size = size
	frame.Position = position
	frame.Ambient = FOOD.Ambient
	frame.LightColor = Color3.new(1, 1, 1)
	frame.Parent = parent
	return frame
end

function FoodDock.refresh()
	if chosen == nil then
		for id in tools do
			chosen = id
			break
		end
	end
	for id, cell in cells do
		local count = countOf(id)
		cell.count.Text = `x{Format.abbreviate(count)}`
		cell.button.BackgroundColor3 = if count > 0 then LOOK.FoodColor else FOOD.EmptyColor
		cell.picture.ImageTransparency = if count > 0 then 0 else FOOD.EmptyFade
		cell.ring.Color = if isHeld(tools[id]) then COLORS.SlotHeldBorder else COLORS.SlotBorder
		-- LuckyTaco comes only from a pack: no empty card for it.
		cell.button.Visible = count > 0 or Config.Foods[id :: any].power ~= nil
	end
	local id = chosen
	if id and id ~= pictured then
		pictured = id
		show(picture, id)
	end
	label.Text = if id then `x{Format.abbreviate(countOf(id))}` else FOOD.Text
	local tool = if id then tools[id] else nil
	ring.Color = if isHeld(tool) then COLORS.SlotHeldBorder else COLORS.SlotBorder
end

function FoodDock.toggle()
	local humanoid = humanoidOf()
	local tool = if chosen then tools[chosen] else nil
	if humanoid == nil or tool == nil then
		list.Visible = not list.Visible
	elseif isHeld(tool) then
		humanoid:UnequipTools()
	else
		humanoid:EquipTool(tool)
	end
end

local function pick(foodId: string)
	local tool = tools[foodId]
	local humanoid = humanoidOf()
	if tool == nil or humanoid == nil then
		return -- none held: the card says x0
	end
	chosen = foodId
	list.Visible = false
	humanoid:EquipTool(tool)
	FoodDock.refresh()
end

-- The pointer may cross the gap between the button and the list.
local function leave()
	task.delay(FOOD.CloseSeconds, function()
		if not overButton and not overList then
			list.Visible = false
		end
	end)
end

local function makeCell(parent: Instance, foodId: string, order: number): Cell
	local def = Config.Foods[foodId :: any]
	local card = Kit.button(parent, UDim2.new(), LOOK.FoodColor, LOOK.Corner)
	card.Name = foodId
	card.LayoutOrder = order
	local stroke = Skin.border(card, COLORS.SlotBorder)
	local art = makePicture(card, FOOD.PictureSize, UDim2.fromScale(0.5, 0.36))
	show(art, foodId)
	WeatherBadge.make(card, foodId)
	local name = Kit.label(card, UDim2.new(0, 3, 0.66, 0), UDim2.new(1, -6, 0.32, 0), FOOD.NameSize)
	name.TextXAlignment = Enum.TextXAlignment.Center
	name.TextWrapped = true
	name.Text = def.displayName
	local count = Kit.label(card, UDim2.fromOffset(0, 2), UDim2.new(1, -5, 0, 16), FOOD.CountSize)
	count.TextXAlignment = Enum.TextXAlignment.Right
	card.Activated:Connect(function()
		pick(foodId)
	end)
	return { button = card, count = count, ring = stroke, picture = art }
end

-- Builds the button as the item bar's child number `order`.
function FoodDock.build(bar: Frame, order: number)
	holder = Kit.frame(bar, UDim2.fromOffset(LOOK.Slot, LOOK.Slot))
	holder.LayoutOrder = order
	button = Kit.button(holder, UDim2.fromScale(1, 1), LOOK.FoodColor, LOOK.Corner)
	button.Name = "Food"
	ring = Skin.border(button, COLORS.SlotBorder)
	Skin.shade(button)
	ButtonFx.raise(button, HUD.PillDepth)
	picture = makePicture(button, UDim2.fromScale(0.85, 0.85), UDim2.fromScale(0.5, 0.45))
	label = Kit.label(button, UDim2.fromScale(0, 0.62), UDim2.fromScale(0.96, 0.38), 16)
	label.TextXAlignment = Enum.TextXAlignment.Right

	list = Kit.frame(holder, UDim2.new(), COLORS.Tray, LOOK.TrayCorner)
	list.Name = "Foods"
	list.AnchorPoint = Vector2.new(0.5, 1)
	list.Position = UDim2.new(0.5, 0, 0, -FOOD.Lift)
	list.AutomaticSize = Enum.AutomaticSize.Y
	list.Size = UDim2.fromOffset(FOOD.Columns * (FOOD.Cell.X + FOOD.Gap) + FOOD.Gap, 0)
	list.Visible = false
	list.Active = true
	list.ZIndex = 10
	Skin.border(list, COLORS.SlotBorder)
	local pad = UDim.new(0, FOOD.Gap)
	local room = Instance.new("UIPadding")
	room.PaddingTop, room.PaddingBottom = pad, pad
	room.PaddingLeft, room.PaddingRight = pad, pad
	room.Parent = list
	local grid = Instance.new("UIGridLayout")
	grid.CellSize = UDim2.fromOffset(FOOD.Cell.X, FOOD.Cell.Y)
	grid.CellPadding = UDim2.fromOffset(FOOD.Gap, FOOD.Gap)
	grid.SortOrder = Enum.SortOrder.LayoutOrder
	grid.Parent = list
	local ids: { string } = {}
	for id in Config.Foods do
		table.insert(ids, id)
	end
	table.sort(ids, function(a: string, b: string): boolean
		return Config.Foods[a :: any].cost < Config.Foods[b :: any].cost
	end)
	for index, id in ids do
		cells[id] = makeCell(list, id, index)
	end

	button.MouseEnter:Connect(function()
		overButton = true
		list.Visible = true
	end)
	button.MouseLeave:Connect(function()
		overButton = false
		leave()
	end)
	list.MouseEnter:Connect(function()
		overList = true
	end)
	list.MouseLeave:Connect(function()
		overList = false
		leave()
	end)
	button.Activated:Connect(function()
		-- No hover on a touch screen: the tap opens the list.
		if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
			list.Visible = not list.Visible
		else
			FoodDock.toggle()
		end
	end)
end

-- The food Tools the player carries now.
function FoodDock.set(found: { [string]: Tool })
	tools = found
	for id, tool in found do
		if isHeld(tool) then
			chosen = id
		end
	end
	if chosen and found[chosen] == nil then
		chosen = nil
	end
	FoodDock.refresh()
end

return FoodDock
