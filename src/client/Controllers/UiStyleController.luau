--!strict
-- The "UI style" window: a card for every look (Config.UiStyles). A choice shows
-- at once and the server saves it.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local ButtonFx = require(script.Parent.Parent.UI.ButtonFx)
local Config = require(ReplicatedStorage.Shared.Config)
local Kit = require(script.Parent.Parent.UI.Kit)
local Menu = require(script.Parent.Parent.UI.Menu)
local Net = require(ReplicatedStorage.Shared.Net)
local Panel = require(script.Parent.Parent.UI.Components.Panel)
local Types = require(ReplicatedStorage.Shared.Types)
local UiSound = require(script.Parent.Parent.UI.UiSound)
local UiStyle = require(script.Parent.Parent.UI.UiStyle)

local STYLES = Config.UiStyles
local LOOK = STYLES.Window
local THEME = Config.UiTheme
local WHITE = Color3.new(1, 1, 1)

-- Classic has no look of its own: its card uses the theme.
local CLASSIC = {
	panel = THEME.Colors.Panel,
	soft = Config.Hud.Colors.Soft,
	accents = THEME.Accents,
	light = THEME.Colors.Text,
	ink = THEME.Colors.Text,
	titleFont = THEME.Fonts.Title,
	bodyFont = THEME.Fonts.Body,
	corner = 1,
	borderColor = THEME.Skin.Border,
	windowBorder = 3,
}

local UiStyleController = {}

local panel: Panel.Panel
local marks: { [string]: TextLabel } = {}
local rings: { [string]: UIStroke } = {}
local lastPick = 0

local function refresh()
	local now = UiStyle.current()
	for id, mark in marks do
		local on = id == now
		mark.Text = if on then LOOK.OnText else LOOK.UseText
		mark.BackgroundColor3 = if on then THEME.Colors.Green else THEME.Colors.Blue
		rings[id].Enabled = on
	end
end

local function pick(id: string)
	local now = os.clock()
	if now - lastPick < LOOK.PickSeconds or id == UiStyle.current() then
		return
	end
	lastPick = now
	UiSound.play(THEME.Sounds.Click)
	UiStyle.set(id)
	Net.send("SetSetting", { key = STYLES.Key, value = id })
end

local function line(
	parent: Instance,
	y: number,
	height: number,
	text: string,
	size: number
): TextLabel
	local made = Kit.label(parent, UDim2.fromScale(0.06, y), UDim2.fromScale(0.88, height), size)
	made.Text = text
	return made
end

-- A small window in the style itself, on what is behind it.
local function preview(card: GuiObject, style: typeof(STYLES.List[1]))
	local look: any = style.look or CLASSIC
	local window =
		Kit.frame(card, UDim2.fromScale(0.8, 0.4), look.panel, UDim.new(0, 14 * look.corner))
	window.AnchorPoint = Vector2.new(0.5, 0)
	window.Position = UDim2.fromScale(0.5, 0.09)
	if look.windowBorder > 0 then
		local border = Instance.new("UIStroke")
		border.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		border.Thickness = math.clamp(look.windowBorder * 0.7, 2, 6)
		border.Color = if look.borderGradient then WHITE else look.borderColor
		if look.borderGradient then
			local gradient = Instance.new("UIGradient")
			gradient.Rotation = if look.decor == "God" then 20 else 90
			gradient.Color = if look.decor == "God" then STYLES.Rainbow else look.borderGradient
			gradient.Parent = border
		end
		border.Parent = window
	end
	local header =
		Kit.frame(window, UDim2.fromScale(1, 0.36), look.accents.Red, UDim.new(0, 14 * look.corner))
	local title = line(header, 0.12, 0.76, "SHOP", 24)
	title.Font = look.titleFont
	title.TextXAlignment = Enum.TextXAlignment.Center
	title.TextColor3 = look.light
	if look.titleGradient then
		local gradient = Instance.new("UIGradient")
		gradient.Rotation = 90
		gradient.Color = look.titleGradient
		gradient.Parent = title
	end
	for index, name in { "Green", "Blue", "Gold", "Pink" } do
		local tile = Kit.frame(
			window,
			UDim2.fromScale(0.19, 0.42),
			look.accents[name],
			UDim.new(0, 10 * look.corner)
		)
		tile.Position = UDim2.fromScale(0.06 + (index - 1) * 0.23, 0.47)
	end
end

local function buildCard(grid: Instance, order: number, style: typeof(STYLES.List[1]))
	local card = Kit.button(grid, UDim2.new(), style.scene, LOOK.CardCorner)
	card.Name = style.id
	card.LayoutOrder = order
	card:SetAttribute(STYLES.FixedAttribute, true)
	local ring = Instance.new("UIStroke")
	ring.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	ring.Color = THEME.Colors.Green
	ring.Thickness = 5
	ring.Parent = card
	rings[style.id] = ring
	preview(card, style)

	local plate =
		Kit.frame(card, UDim2.fromScale(1, 0.42), Color3.fromRGB(24, 18, 40), LOOK.CardCorner)
	plate.AnchorPoint = Vector2.new(0, 1)
	plate.Position = UDim2.fromScale(0, 1)
	local name = line(plate, 0.08, 0.34, style.name, 24)
	name.Size = UDim2.fromScale(0.64, 0.34)
	local look = style.look
	if look then
		name.Font = look.titleFont
	end
	line(plate, 0.48, 0.44, style.blurb, 16)
	local mark = Kit.label(plate, UDim2.fromScale(0.96, 0.08), UDim2.fromScale(0.24, 0.34), 18)
	mark.AnchorPoint = Vector2.new(1, 0)
	mark.TextXAlignment = Enum.TextXAlignment.Center
	mark.BackgroundTransparency = 0
	Kit.corner(mark, UDim.new(0, 10))
	marks[style.id] = mark
	ButtonFx.bind(card, {
		OnTap = function()
			pick(style.id)
		end,
	})
end

function UiStyleController.start()
	panel = Panel.new({ Name = "UiStyle", Title = LOOK.Title, Size = LOOK.Size })
	local grid = Kit.frame(panel.Content, UDim2.fromScale(1, 1))
	grid.Name = "Cards"
	local columns = LOOK.Columns
	local rows = math.ceil(#STYLES.List / columns)
	local layout = Instance.new("UIGridLayout")
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.CellPadding = UDim2.fromOffset(LOOK.Gap, LOOK.Gap)
	layout.CellSize = UDim2.new(1 / columns, -LOOK.Gap, 1 / rows, -LOOK.Gap)
	layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout.VerticalAlignment = Enum.VerticalAlignment.Center
	layout.Parent = grid
	for order, style in STYLES.List do
		buildCard(grid, order, style)
	end
	Menu.button(STYLES.Menu, function()
		panel:Toggle()
	end)
	UiStyle.Changed:Connect(refresh)
	refresh()

	-- Only the first state counts: later ones may be older than the last pick.
	local loaded = false
	Net.listen("StateDelta", function(delta: Types.StateDelta)
		if delta.settings and not loaded then
			loaded = true
			UiStyle.set(delta.settings.uiStyle or STYLES.Default)
		end
	end)
end

return UiStyleController
