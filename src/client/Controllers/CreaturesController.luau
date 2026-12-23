--!strict
-- Your creatures (step C4): a button opens the list of those on your base and
-- in the stash, each with a Sell button (tap twice to confirm); those in the
-- stash also have a Place button that puts them on the base. Placeholder
-- UI until the UI kit (4.1).

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Collection = require(ReplicatedStorage.Shared.Math.Collection)
local Config = require(ReplicatedStorage.Shared.Config)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)

type CreatureRecord = Types.CreatureRecord

local Hotbar = require(script.Parent.Parent.UI.Hotbar)
local Panel = require(script.Parent.Parent.UI.Components.Panel)

local LOOK = Config.Collection
local ROW_HEIGHT = 44

local CreaturesController = {}

local creatures: { CreatureRecord } = {}
local stash: { CreatureRecord } = {}
local openButton: TextButton
local panel: Frame
local list: ScrollingFrame

local function style(object: TextLabel | TextButton, color: Color3)
	object.BackgroundColor3 = color
	object.BorderSizePixel = 0
	object.TextColor3 = Color3.new(1, 1, 1)
	object.Font = Enum.Font.FredokaOne
	object.TextScaled = true
	local corner = Instance.new("UICorner")
	corner.CornerRadius = LOOK.Corner
	corner.Parent = object
end

local function addRow(record: CreatureRecord, stashed: boolean, order: number)
	local def = Config.Creatures[record.id]
	if def == nil then
		return
	end
	local rarity = Config.Rarities[def.rarity]
	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, -10, 0, ROW_HEIGHT)
	row.BackgroundTransparency = 1
	row.LayoutOrder = order

	local name = Instance.new("TextLabel")
	name.Size = UDim2.new(if stashed then 0.48 else 0.68, -6, 1, 0)
	style(name, LOOK.PanelColor)
	name.TextColor3 = rarity.color
	name.TextXAlignment = Enum.TextXAlignment.Left
	local mutation = if record.mutation then `{record.mutation} ` else ""
	local where = if stashed then "  (stash)" else ""
	name.Text = `  {mutation}{def.displayName}{where}`
	name.Parent = row

	if stashed then
		local place = Instance.new("TextButton")
		place.Position = UDim2.fromScale(0.48, 0)
		place.Size = UDim2.new(0.2, -6, 1, 0)
		style(place, LOOK.PlaceColor)
		place.Text = LOOK.PlaceText
		place.Parent = row
		place.Activated:Connect(function()
			Net.send("CreatureAction", { action = "Place", uid = record.uid })
		end)
	end

	local value = Collection.sellValue(def.price, LOOK.SellRatio)
	local sell = Instance.new("TextButton")
	sell.Position = UDim2.fromScale(0.68, 0)
	sell.Size = UDim2.fromScale(0.32, 1)
	style(sell, if value then LOOK.SellColor else LOOK.NotSoldColor)
	sell.Text = if value then `Sell ${Format.abbreviate(value)}` else "Not sold"
	sell.AutoButtonColor = value ~= nil
	sell.Parent = row
	local confirming = false
	sell.Activated:Connect(function()
		if value == nil then
			return
		end
		if not confirming then
			confirming = true
			sell.Text = "Sure?"
			sell.BackgroundColor3 = LOOK.ConfirmColor
			return
		end
		sell.Active = false
		sell.Text = "..."
		Net.send("CreatureAction", { action = "Sell", uid = record.uid })
	end)
	row.Parent = list
end

local function refresh()
	openButton.Text = if #stash > 0
		then `Creatures\nStash {#stash}/{LOOK.StashSize}`
		else "Creatures"
	if not panel.Visible then
		return
	end
	-- Rows are rebuilt only when the data changes or the panel opens.
	for _, child in list:GetChildren() do
		if child:IsA("Frame") then
			child:Destroy()
		end
	end
	for index, record in stash do
		addRow(record, true, index)
	end
	for index, record in creatures do
		addRow(record, false, #stash + index)
	end
end

-- Lets the other windows close this one (Panel.claim).
local window = {}

local function setOpen(open: boolean)
	panel.Visible = open
	if open then
		Panel.claim(window)
	else
		Panel.release(window)
	end
	refresh()
end

function window.Close(_self: any)
	setOpen(false)
end

local function onState(delta: Types.StateDelta)
	if delta.creatures then
		creatures = delta.creatures
	end
	if delta.stash then
		stash = delta.stash
	end
	if delta.creatures or delta.stash then
		refresh()
	end
end

local function build()
	local gui = Instance.new("ScreenGui")
	gui.Name = "Creatures"
	gui.ResetOnSpawn = false
	gui.DisplayOrder = LOOK.DisplayOrder

	openButton = Instance.new("TextButton")
	openButton.AnchorPoint = Vector2.new(0, 0.5)
	openButton.Position = UDim2.new(0, 12, 0.4, 0)
	openButton.Size = UDim2.fromOffset(120, 52)
	style(openButton, LOOK.PanelColor)
	openButton.Parent = gui

	panel = Instance.new("Frame")
	panel.AnchorPoint = Vector2.new(0.5, 0.5)
	panel.Position = UDim2.fromScale(0.5, 0.5)
	panel.Size = UDim2.fromScale(0.5, 0.65)
	panel.BackgroundColor3 = LOOK.PanelColor
	panel.BackgroundTransparency = 0.15
	panel.Active = true -- clicks on it don't fire the weapon
	panel.Visible = false
	panel.Parent = gui
	Hotbar.coveredBy(panel)
	local corner = Instance.new("UICorner")
	corner.CornerRadius = LOOK.Corner
	corner.Parent = panel

	local close = Instance.new("TextButton")
	close.AnchorPoint = Vector2.new(1, 0)
	close.Position = UDim2.new(1, -8, 0, 8)
	close.Size = UDim2.fromOffset(LOOK.CloseSize, LOOK.CloseSize)
	style(close, LOOK.ConfirmColor)
	close.Text = "X"
	close.Parent = panel
	close.Activated:Connect(function()
		setOpen(false)
	end)

	list = Instance.new("ScrollingFrame")
	list.Position = UDim2.fromOffset(8, LOOK.CloseSize + 16)
	list.Size = UDim2.new(1, -16, 1, -(LOOK.CloseSize + 24))
	list.BackgroundTransparency = 1
	list.BorderSizePixel = 0
	list.ScrollBarThickness = 6
	list.CanvasSize = UDim2.new()
	list.AutomaticCanvasSize = Enum.AutomaticSize.Y
	list.Parent = panel
	local layout = Instance.new("UIListLayout")
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = UDim.new(0, 6)
	layout.Parent = list

	openButton.Activated:Connect(function()
		setOpen(not panel.Visible)
	end)
	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

function CreaturesController.start()
	build()
	refresh()
	Net.listen("StateDelta", onState)
end

return CreaturesController
