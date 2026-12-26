--!strict
-- The main menu: a button at the left opens a window with a tile for everything
-- (Config.Hud.Menu.Items) and the switches for what is on the screen. The windows
-- themselves register with UI/Menu.

local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local Config = require(ReplicatedStorage.Shared.Config)
local Accent = require(script.Parent.Parent.UI.Accent)
local Panel = require(script.Parent.Parent.UI.Components.Panel)
local ButtonFx = require(script.Parent.Parent.UI.ButtonFx)
local Hotbar = require(script.Parent.Parent.UI.Hotbar)
local HudScale = require(script.Parent.Parent.UI.HudScale)
local HudSwitch = require(script.Parent.Parent.UI.HudSwitch)
local Icon = require(script.Parent.Parent.UI.Icon)
local Keys = require(script.Parent.Parent.UI.Keys)
local Kit = require(script.Parent.Parent.UI.Kit)
local Menu = require(script.Parent.Parent.UI.Menu)
local Skin = require(script.Parent.Parent.UI.Skin)
local UiSound = require(script.Parent.Parent.UI.UiSound)

local HUD = Config.Hud
local LOOK = HUD.Menu
local COLORS = HUD.Colors
local PROFILE = Config.HudPanels.Profile
local SOUNDS = Config.UiTheme.Sounds
local SKIN = Config.UiTheme.Skin
local MIDDLE = Vector2.new(0.5, 0.5)

type Tile =
	{ id: string, button: TextButton, badge: TextLabel, note: TextLabel, picture: ImageLabel }
local MenuController = {}

local player = Players.LocalPlayer
local opener: TextButton
local openerBadge: TextLabel
local backdrop: TextButton
local holder: Frame -- scaled to the screen; the window inside it pops
local window: Frame
local tiles: { Tile } = {}
local isOpen = false
local claimed = {} :: { Close: (any) -> () }

local function centred(icon: string, parent: Instance, share: number): ImageLabel
	local image = Icon.new(icon, UDim2.fromScale(share, share), parent)
	image.SizeConstraint = Enum.SizeConstraint.RelativeYY
	image.AnchorPoint = MIDDLE
	image.Position = UDim2.fromScale(0.5, 0.5)
	return image
end

local function setBadge(label: TextLabel, count: number)
	label.Visible = count > 0
	label.Text = if count > 9 then "9+" else tostring(count)
end

local function refresh()
	local total = 0
	for _, tile in tiles do
		local entry = Menu.get(tile.id)
		local badge = if entry and entry.visible then entry.badge else 0
		tile.button.Visible = entry ~= nil and entry.visible
		setBadge(tile.badge, badge)
		local note = if entry then entry.note else ""
		tile.note.Text = note
		tile.note.Visible = note ~= "" and badge == 0
		total += badge
	end
	if total > 0 and not openerBadge.Visible then
		ButtonFx.pop(openerBadge)
	end
	setBadge(openerBadge, total)
end

local function setOpen(open: boolean)
	if open == isOpen then
		return
	end
	isOpen = open
	UiSound.play(if open then SOUNDS.Open else SOUNDS.Close)
	backdrop.Visible = open
	if open then
		Panel.claim(claimed)
		refresh()
		ButtonFx.openPanel(window)
		local pictures: { GuiObject } = {}
		for _, tile in tiles do
			if tile.button.Visible then
				table.insert(pictures, tile.picture)
			end
		end
		ButtonFx.cascade(pictures)
		if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
			GuiService.SelectedObject = tiles[1].button
		end
	else
		Panel.release(claimed)
		ButtonFx.closePanel(window)
	end
end

function claimed.Close(_: any)
	setOpen(false)
end

local function choose(id: string)
	UiSound.play(SOUNDS.Click)
	setOpen(false)
	Menu.open(id)
end

local function buildOpener(gui: ScreenGui)
	local size = LOOK.ButtonSize
	local place = Kit.frame(gui, UDim2.fromOffset(size, size))
	HudScale.attach(place, LOOK.PhoneButtonScale)
	opener = Kit.button(place, UDim2.fromScale(1, 1), HUD.MenuColor, LOOK.ButtonCorner)
	Skin.border(opener)
	Skin.shade(opener)
	ButtonFx.raise(opener)
	opener.Name = "MenuButton"
	centred("menu", opener, 0.62).Position = UDim2.fromScale(0.5, 0.4)
	local name = Kit.label(opener, UDim2.fromScale(0, 0.69), UDim2.fromScale(1, 0.24), 14)
	name.TextXAlignment = Enum.TextXAlignment.Center
	name.Text = LOOK.ButtonText
	openerBadge = Kit.badge(opener)
	openerBadge.Position = UDim2.new(1, -3, 0, 3)
	opener.Activated:Connect(function()
		setOpen(true)
	end)
	-- Under the bars.
	HudScale.observe(function(compact: boolean, scale: number)
		local top = if compact
			then PROFILE.PhoneOffset.Y + PROFILE.Size.Y * PROFILE.PhoneScale + LOOK.PhoneButtonGap
			else PROFILE.Offset.Y + PROFILE.Size.Y + LOOK.ButtonGap
		place.Position = UDim2.fromOffset(HUD.Margin * scale, top * scale)
	end)
end

local function buildTile(grid: Instance, order: number, item: typeof(LOOK.Items[1]))
	local tile = Kit.button(grid, UDim2.new(), Accent.of(item.color), LOOK.TileCorner)
	tile.Name = item.id
	tile.LayoutOrder = order
	Skin.border(tile, nil, SKIN.ButtonThickness)
	Skin.shade(tile)
	local picture = Icon.new(item.icon, UDim2.fromScale(0.82, 0.82), tile)
	picture.AnchorPoint = MIDDLE
	picture.Position = UDim2.fromScale(0.5, 0.39)
	local label = Kit.label(tile, UDim2.new(0, 4, 1, -32), UDim2.new(1, -8, 0, 22), 18)
	label.TextXAlignment = Enum.TextXAlignment.Center
	label.Text = item.name
	local badge = Kit.badge(tile)
	badge.Position = UDim2.new(1, -12, 0, 12)
	local note = Kit.key(tile, "")
	note.Name = "Note"
	note.AnchorPoint = Vector2.new(1, 0)
	note.Position = UDim2.new(1, -5, 0, 5)
	note.Size = UDim2.fromOffset(42, 18)
	note.Visible = false
	ButtonFx.raise(tile, nil, true)
	ButtonFx.lively(tile, picture)
	ButtonFx.bind(tile, {
		OnTap = function()
			choose(item.id)
		end,
	})
	table.insert(
		tiles,
		{ id = item.id, button = tile, badge = badge, note = note, picture = picture }
	)
end

local function buildSwitch(list: Instance, order: number, def: typeof(LOOK.Switches[1])): TextButton
	local row = Kit.button(list, UDim2.new(1, 0, 0, LOOK.SwitchRow), COLORS.Soft, LOOK.TileCorner)
	row.Name = def.key
	row.LayoutOrder = order
	local picture = Icon.new(def.icon, UDim2.fromOffset(28, 28), row)
	picture.AnchorPoint = Vector2.new(0, 0.5)
	picture.Position = UDim2.new(0, 8, 0.5, 0)
	local label = Kit.label(row, UDim2.new(0, 44, 0.5, -10), UDim2.new(1, -110, 0, 20), 17)
	label.Text = def.name
	local track = Kit.frame(row, LOOK.SwitchSize, LOOK.SwitchOff)
	track.AnchorPoint = Vector2.new(1, 0.5)
	track.Position = UDim2.new(1, -10, 0.5, 0)
	Skin.border(track, COLORS.Dark, SKIN.ButtonThickness)
	local knob =
		Kit.frame(track, UDim2.fromOffset(LOOK.SwitchKnob, LOOK.SwitchKnob), Color3.new(1, 1, 1))
	knob.AnchorPoint = Vector2.new(0.5, 0.5)
	HudSwitch.observe(def.key, function(on: boolean)
		track.BackgroundColor3 = if on then LOOK.SwitchOn else LOOK.SwitchOff
		knob.Position = UDim2.fromScale(if on then 0.72 else 0.28, 0.5)
	end)
	row.Activated:Connect(function()
		UiSound.play(SOUNDS.Click)
		HudSwitch.set(def.key, not HudSwitch.on(def.key))
	end)
	return row
end

-- Opens the UI style window (UiStyleController), above the switches.
local function buildStyleButton(column: Frame)
	local look = Config.UiStyles.Window
	local button = Kit.button(
		column,
		UDim2.new(1, -20, 0, LOOK.StyleHeight),
		Accent.of(look.MenuColor),
		LOOK.TileCorner
	)
	button.Name = "UiStyle"
	button.Position = UDim2.fromOffset(10, 10)
	Skin.border(button, nil, SKIN.ButtonThickness)
	Skin.shade(button)
	ButtonFx.raise(button)
	local picture = Icon.new(look.MenuIcon, UDim2.fromOffset(34, 34), button)
	picture.AnchorPoint = Vector2.new(0, 0.5)
	picture.Position = UDim2.new(0, 10, 0.5, 0)
	local label = Kit.label(button, UDim2.new(0, 54, 0.5, -13), UDim2.new(1, -64, 0, 26), 22)
	label.Text = look.MenuText
	button.Activated:Connect(function()
		choose(Config.UiStyles.Menu)
	end)
end

local function buildSwitches(top: number)
	local pad = LOOK.Padding
	local column = Kit.frame(
		window,
		UDim2.new(0, LOOK.SwitchWidth, 1, -top - pad),
		COLORS.Header,
		LOOK.TileCorner
	)
	column.Name = "ShowOnScreen"
	column.AnchorPoint = Vector2.new(1, 0)
	column.Position = UDim2.new(1, -pad, 0, top)
	Skin.border(column, COLORS.Dark, SKIN.ButtonThickness)
	buildStyleButton(column)
	local under = LOOK.StyleHeight + 14
	local title = Kit.label(
		column,
		UDim2.fromOffset(8, under + 6),
		UDim2.new(1, -16, 0, 22),
		17,
		nil,
		HUD.TitleFont
	)
	title.TextXAlignment = Enum.TextXAlignment.Center
	title.Text = LOOK.SwitchTitle
	local list = Instance.new("ScrollingFrame")
	list.Name = "Switches"
	list.BackgroundTransparency = 1
	list.BorderSizePixel = 0
	list.Position = UDim2.fromOffset(10, under + 32)
	list.Size = UDim2.new(1, -20, 1, -under - 40)
	list.CanvasSize = UDim2.new()
	list.AutomaticCanvasSize = Enum.AutomaticSize.Y
	list.ScrollingDirection = Enum.ScrollingDirection.Y
	list.ScrollBarThickness = 4
	list.ScrollBarImageColor3 = COLORS.Muted
	list.VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar
	list.Parent = column
	local layout = Instance.new("UIListLayout")
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = UDim.new(0, LOOK.SwitchGap)
	layout.Parent = list
	local rows: { TextButton } = {}
	for order, def in LOOK.Switches do
		rows[order] = buildSwitch(list, order, def)
	end
	HudScale.observe(function(compact: boolean)
		for _, row in rows do
			row.Size = UDim2.new(1, 0, 0, if compact then LOOK.PhoneSwitchRow else LOOK.SwitchRow)
		end
	end)
end

local function buildWindow(gui: ScreenGui)
	backdrop = Kit.button(gui, UDim2.fromScale(1, 1))
	backdrop.Name = "Backdrop"
	backdrop.BackgroundColor3 = COLORS.Dark
	backdrop.BackgroundTransparency = LOOK.Dim
	backdrop.Visible = false
	backdrop.Selectable = false
	backdrop.Modal = true -- frees the mouse in first person
	backdrop.Activated:Connect(function()
		setOpen(false)
	end)

	holder = Kit.frame(gui, UDim2.fromOffset(LOOK.Size.X, LOOK.Size.Y))
	holder.Name = "Holder"
	holder.AnchorPoint = MIDDLE
	holder.Position = UDim2.fromScale(0.5, 0.5)
	holder.ZIndex = 2
	local size = Instance.new("UIScale")
	size.Parent = holder
	local function fit()
		local screen = gui.AbsoluteSize
		if screen.Y > 1 then
			local compact = screen.Y <= Config.CompactHud.MaxHeight
			local reference = if compact then LOOK.PhoneReference else LOOK.Reference
			size.Scale =
				math.min(screen.Y / reference, (screen.X - LOOK.SideMargin * 2) / LOOK.Size.X)
		end
	end
	gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
	fit()

	window = Kit.frame(holder, UDim2.fromScale(1, 1), COLORS.Card, LOOK.Corner)
	window.Name = "Window"
	window.AnchorPoint = MIDDLE
	window.Position = UDim2.fromScale(0.5, 0.5)
	window.Active = true
	window.Visible = false
	Skin.border(window, nil, SKIN.WindowThickness)
	Skin.depth(window, SKIN.WindowDepth)
	Skin.texture(window, LOOK.Corner)
	Hotbar.coveredBy(window)

	local pad = LOOK.Padding
	local picture = Icon.new("menu", UDim2.fromOffset(44, 44), window)
	picture.Position = UDim2.fromOffset(pad + 4, 10)
	local title = Kit.label(
		window,
		UDim2.fromOffset(pad + 58, 14),
		UDim2.new(1, -160, 0, 36),
		32,
		COLORS.Butter,
		HUD.TitleFont
	)
	title.Text = LOOK.Title
	local close = Kit.button(
		window,
		UDim2.fromOffset(LOOK.CloseSize, LOOK.CloseSize),
		COLORS.Coral,
		Skin.inside(LOOK.Corner, LOOK.CloseGap)
	)
	close.Name = "Close"
	Skin.border(close, COLORS.Dark, SKIN.ButtonThickness)
	Skin.shade(close)
	close.AnchorPoint = Vector2.new(1, 0)
	close.Position = UDim2.new(1, -LOOK.CloseGap, 0, LOOK.CloseGap)
	ButtonFx.raise(close)
	centred("close", close, 0.62)
	close.Activated:Connect(function()
		setOpen(false)
	end)

	local top = LOOK.HeaderHeight + 4
	local grid = Kit.frame(window, UDim2.new(1, -LOOK.SwitchWidth - pad * 3, 1, -top - pad))
	grid.Name = "Tiles"
	grid.Position = UDim2.fromOffset(pad, top)
	local columns, rows, gap = LOOK.Columns, LOOK.Rows, LOOK.Gap
	local layout = Instance.new("UIGridLayout")
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.CellPadding = UDim2.fromOffset(gap, gap)
	layout.CellSize = UDim2.new(
		1 / columns,
		-gap * (columns - 1) / columns - 1,
		1 / rows,
		-gap * (rows - 1) / rows
	)
	layout.Parent = grid
	for order, item in LOOK.Items do
		buildTile(grid, order, item)
	end
	buildSwitches(top)
end

function MenuController.start()
	local gui = Kit.gui("MenuHud", LOOK.Order)
	buildOpener(gui)
	buildWindow(gui)
	gui.Parent = player:WaitForChild("PlayerGui")
	refresh()
	Menu.Changed:Connect(refresh)
	Menu.Requested:Connect(function()
		setOpen(true)
	end)
	Keys.bind(Keys.context("Menu"), "Toggle", { LOOK.Key, LOOK.GamepadKey }, function()
		setOpen(not isOpen)
	end)
end

return MenuController
