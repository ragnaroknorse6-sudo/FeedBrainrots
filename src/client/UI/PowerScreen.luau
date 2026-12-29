--!strict
-- A creature's powers, shown mutation and recipe book on one page, opened from
-- its card. Sends intents only (CreatureActionService).

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Arena = require(ReplicatedStorage.Shared.Math.Arena)
local Duel = require(ReplicatedStorage.Shared.Math.Duel)
local MutationMath = require(ReplicatedStorage.Shared.Math.Mutation)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local Button = require(script.Parent.Components.Button)
local Panel = require(script.Parent.Components.Panel)
local CreaturePicture = require(script.Parent.CreaturePicture)

local SCREEN = Config.PowerScreen
local THEME = Config.UiTheme

local PowerScreen = {}

local panel: Panel.Panel
local picture: CreaturePicture.CreaturePicture
local levelLabel: TextLabel
local page: Frame
local book: ScrollingFrame
local slotRow: ScrollingFrame
local powerList: ScrollingFrame
local mutationList: ScrollingFrame
local pickHeading: TextLabel
local mutationHeading: TextLabel
local bookButton: Button.Button

local records: { Types.CreatureRecord } = {}
local shownUid: string? = nil
local made: { Button.Button } = {}

local function recordOf(uid: string?): Types.CreatureRecord?
	for _, record in records do
		if record.uid == uid then
			return record
		end
	end
	return nil
end

local function label(parent: Instance, position: UDim2, size: UDim2): TextLabel
	local text = Instance.new("TextLabel")
	text.BackgroundTransparency = 1
	text.Position = position
	text.Size = size
	text.Font = THEME.Fonts.Title
	text.TextColor3 = THEME.Colors.TextDark
	text.TextScaled = true
	local limit = Instance.new("UITextSizeConstraint")
	limit.MaxTextSize = SCREEN.TextSize
	limit.Parent = text
	text.Parent = parent
	return text
end

local function grid(parent: Instance, position: UDim2, size: UDim2): ScrollingFrame
	local frame = Instance.new("ScrollingFrame")
	frame.BackgroundTransparency = 1
	frame.BorderSizePixel = 0
	frame.Position = position
	frame.Size = size
	frame.CanvasSize = UDim2.new()
	frame.AutomaticCanvasSize = Enum.AutomaticSize.Y
	frame.ScrollBarThickness = 6
	local layout = Instance.new("UIGridLayout")
	layout.CellSize = SCREEN.Cell
	layout.CellPadding = UDim2.fromOffset(SCREEN.CellGap, SCREEN.CellGap)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Parent = frame
	local padding = Instance.new("UIPadding")
	padding.PaddingTop = UDim.new(0, SCREEN.CellGap)
	padding.PaddingLeft = UDim.new(0, SCREEN.CellGap)
	padding.PaddingRight = UDim.new(0, SCREEN.CellGap)
	padding.Parent = frame
	frame.Parent = parent
	return frame
end

local function cell(
	parent: Instance,
	order: number,
	text: string,
	color: string,
	onClick: (() -> ())?,
	tint: Color3?
)
	local button = Button.new({
		Text = text,
		Color = color,
		LayoutOrder = order,
		OnClick = onClick,
		Parent = parent,
	})
	table.insert(made, button)
	if tint then
		local stripe = Instance.new("Frame")
		stripe.Name = "Element"
		stripe.BorderSizePixel = 0
		stripe.BackgroundColor3 = tint
		stripe.AnchorPoint = Vector2.new(0.5, 1)
		stripe.Position = UDim2.new(0.5, 0, 1, -2)
		stripe.Size = UDim2.new(0.84, 0, 0, SCREEN.ElementStripe)
		stripe.Parent = button.Instance
	end
end

-- The colour of the element this creature hits with using `id`.
local function tintOf(record: Types.CreatureRecord, id: string): Color3?
	local element = Duel.elementOf(Config.Powers[id], Config.Creatures[record.id].element)
	return if element then Config.Duel.ElementColors[element] else nil
end

local function powerName(record: Types.CreatureRecord, id: string): string
	local name = Config.Powers[id].name
	return if Duel.empowered(record)[id] then string.format(SCREEN.EmpoweredText, name) else name
end

-- Puts a combo in the first combo slot; the one there moves to the second.
local function equip(uid: string, id: string)
	local record = recordOf(uid)
	if record then
		local kept = Duel.loadout(record)[1]
		local powers = if kept == id then { id } else { id, kept }
		Net.send("CreatureAction", { action = "Equip", uid = uid, powers = powers })
	end
end

local function fillBook(record: Types.CreatureRecord)
	local hints = ReplicatedStorage:GetAttribute(SCREEN.HintAttribute)
	if typeof(hints) ~= "string" then
		return
	end
	for order, entry in string.split(hints, ";") do
		local id, food = table.unpack(string.split(entry, ":"))
		local power = Config.Powers[id]
		local def = Config.Foods[food :: Types.FoodId]
		if power == nil or def == nil then
			continue
		end
		if record.combos and record.combos[id] ~= nil then
			local text = string.format(SCREEN.KnownRecipeText, power.name)
			cell(book, order, text, SCREEN.KnownColor)
		else
			local text = string.format(SCREEN.HiddenRecipeText, def.displayName)
			cell(book, order, text, SCREEN.HiddenColor)
		end
	end
end

local function refresh()
	for _, button in made do
		button:Destroy()
	end
	table.clear(made)
	local record = recordOf(shownUid)
	if record == nil then
		panel:Close()
		return
	end
	local uid = record.uid
	panel.Title.Text = Config.Creatures[record.id].displayName
	picture:Set(record.id, record.level)
	levelLabel.Text = string.format(SCREEN.LevelText, record.level)

	local loadout = Duel.loadout(record)
	for index, id in Duel.powersFor(record) do
		if index == Config.Arena.Slots.Basic then
			continue
		end
		local locked = Arena.lockedAt(index, record.level, id)
		local isCombo = Config.Powers[id].combo == true
		cell(
			slotRow,
			index,
			if locked then `{Config.Powers[id].name} ({locked})` else powerName(record, id),
			if locked
				then SCREEN.HiddenColor
				elseif isCombo then SCREEN.SlotColor
				else SCREEN.ElementColor,
			nil,
			tintOf(record, id)
		)
	end
	pickHeading.Text = SCREEN.PickHeading
	for order, id in Duel.available(record) do
		local color = if table.find(loadout, id) then SCREEN.EquippedColor else SCREEN.OwnedColor
		cell(powerList, order, powerName(record, id), color, function()
			equip(uid, id)
		end, tintOf(record, id))
	end

	local owned: { string } = {}
	for id in MutationMath.owned(record, Config.Foods :: any) do
		table.insert(owned, id)
	end
	table.sort(owned)
	mutationHeading.Text = if #owned > 0 then SCREEN.MutationHeading else SCREEN.NoMutationText
	for order, id in owned do
		local color = if record.mutation == id then SCREEN.EquippedColor else SCREEN.OwnedColor
		cell(mutationList, order, id, color, function()
			Net.send("CreatureAction", { action = "Mutation", uid = uid, mutation = id })
		end)
	end
	fillBook(record)
end

local function showBook(open: boolean)
	book.Visible = open
	page.Visible = not open
	bookButton:SetText(if open then SCREEN.BackText else SCREEN.RecipesText)
end

function PowerScreen.open(uid: string)
	shownUid = uid
	showBook(false)
	refresh()
	if recordOf(uid) then
		panel:Open()
	end
end

function PowerScreen.start()
	panel = Panel.new({ Name = "Powers", Title = SCREEN.Title, Size = SCREEN.Size })

	local left = Instance.new("Frame")
	left.BackgroundTransparency = 1
	left.Size = UDim2.fromScale(0.24, 0.6)
	left.Parent = panel.Content
	picture = CreaturePicture.new(left)
	levelLabel = label(panel.Content, UDim2.fromScale(0, 0.62), UDim2.fromScale(0.24, 0.08))

	page = Instance.new("Frame")
	page.BackgroundTransparency = 1
	page.Position = UDim2.fromScale(0.26, 0)
	page.Size = UDim2.fromScale(0.74, 0.86)
	page.Parent = panel.Content
	slotRow = grid(page, UDim2.new(), UDim2.fromScale(1, 0.18))
	for _, child in slotRow:GetChildren() do
		if child:IsA("UIGridLayout") then
			child.CellSize = UDim2.new(1 / 4, -8, 1, -14)
		end
	end
	pickHeading = label(page, UDim2.fromScale(0, 0.2), UDim2.fromScale(1, 0.07))
	powerList = grid(page, UDim2.fromScale(0, 0.28), UDim2.fromScale(1, 0.4))
	mutationHeading = label(page, UDim2.fromScale(0, 0.71), UDim2.fromScale(1, 0.07))
	mutationList = grid(page, UDim2.fromScale(0, 0.79), UDim2.fromScale(1, 0.21))

	book = grid(panel.Content, UDim2.fromScale(0.26, 0), UDim2.fromScale(0.74, 0.86))
	bookButton = Button.new({
		Text = SCREEN.RecipesText,
		Color = SCREEN.OpenColor,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.63, 0.94),
		Size = UDim2.fromScale(0.4, 0.11),
		OnClick = function()
			showBook(not book.Visible)
		end,
		Parent = panel.Content,
	})
	showBook(false)

	Net.listen("StateDelta", function(delta: Types.StateDelta)
		if delta.creatures then
			records = delta.creatures
			if panel:IsOpen() then
				refresh()
			end
		end
	end)
end

PowerScreen.recordOf = recordOf

return PowerScreen
