--!strict
-- The "UI style" window: a page for every look (Config.UiStyles) with a real
-- screenshot of the game in it, taken on a laptop or on a phone to match the
-- player's screen. A choice shows at once and the server saves it.

local ContentProvider = game:GetService("ContentProvider")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local Button = require(script.Parent.Parent.UI.Components.Button)
local Config = require(ReplicatedStorage.Shared.Config)
local HudScale = require(script.Parent.Parent.UI.HudScale)
local Icon = require(script.Parent.Parent.UI.Icon)
local Kit = require(script.Parent.Parent.UI.Kit)
local Menu = require(script.Parent.Parent.UI.Menu)
local Motion = require(script.Parent.Parent.UI.Motion)
local Net = require(ReplicatedStorage.Shared.Net)
local Panel = require(script.Parent.Parent.UI.Components.Panel)
local Types = require(ReplicatedStorage.Shared.Types)
local UiStyle = require(script.Parent.Parent.UI.UiStyle)

local STYLES = Config.UiStyles
local LIST = STYLES.List
local LOOK = STYLES.Window
local THEME = Config.UiTheme
local MIDDLE = Vector2.new(0.5, 0.5)
local SLIDE = TweenInfo.new(LOOK.SlideSeconds, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

local UiStyleController = {}

local pages: { ImageLabel } = {}
local dots: { Frame } = {}
local running: { Tween } = {}
local page = 1
local lastPick = 0

local ring: UIStroke
local name: TextLabel
local blurb: TextLabel
local count: TextLabel
local use: Button.Button

-- Everything that says which page this is, and whether it is the one in use.
local function refresh()
	local style = LIST[page]
	local on = style.id == UiStyle.current()
	name.Text = style.name
	blurb.Text = style.blurb
	count.Text = `{page} / {#LIST}`
	use:SetText(if on then LOOK.OnText else LOOK.UseText)
	use:SetColor(if on then "Green" else "Blue")
	ring.Color = if on then THEME.Colors.Green else LOOK.RingColor
	for index, dot in dots do
		dot.BackgroundTransparency = if index == page then 0 else LOOK.DotFade
	end
end

local function settle()
	for _, tween in running do
		tween:Cancel()
	end
	table.clear(running)
	for index, picture in pages do
		picture.Visible = index == page
		picture.Position = UDim2.new()
	end
end

-- Slides to page `index`; it comes in from the right when `side` is 1, from the
-- left when it is -1.
local function show(index: number, side: number?)
	settle()
	local old = pages[page]
	local new = pages[index]
	page = index
	if side == nil or old == new or not Motion.on() then
		settle()
	else
		new.Position = UDim2.fromScale(side, 0)
		new.Visible = true
		local leave = TweenService:Create(old, SLIDE, { Position = UDim2.fromScale(-side, 0) })
		local enter = TweenService:Create(new, SLIDE, { Position = UDim2.new() })
		running = { leave, enter }
		leave.Completed:Once(function(state: Enum.PlaybackState)
			if state == Enum.PlaybackState.Completed then
				old.Visible = false
			end
		end)
		leave:Play()
		enter:Play()
	end
	refresh()
end

local function turn(side: number)
	show((page - 1 + side) % #LIST + 1, side)
end

local function pick()
	local id = LIST[page].id
	local now = os.clock()
	if now - lastPick < LOOK.PickSeconds or id == UiStyle.current() then
		return
	end
	lastPick = now
	UiStyle.set(id)
	Net.send("SetSetting", { key = STYLES.Key, value = id })
end

local function buildPictures(parent: Instance): Frame
	local frame = Kit.frame(parent, UDim2.fromScale(1, 1), Color3.new(), LOOK.Corner)
	frame.Name = "Pictures"
	frame.AnchorPoint = MIDDLE
	frame.Position = UDim2.fromScale(0.5, 0.5)
	frame.ClipsDescendants = true
	frame.Active = true
	frame:SetAttribute(STYLES.FixedAttribute, true)
	ring = Instance.new("UIStroke")
	ring.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	ring.Thickness = LOOK.Ring
	ring.Parent = frame
	for index, style in LIST do
		local picture = Instance.new("ImageLabel")
		picture.Name = style.id
		picture.Size = UDim2.fromScale(1, 1)
		picture.BackgroundColor3 = style.scene -- until the picture has loaded
		picture.BorderSizePixel = 0
		picture.ScaleType = Enum.ScaleType.Crop
		picture.Visible = false
		Kit.corner(picture, LOOK.Corner)
		picture.Parent = frame
		pages[index] = picture
	end
	frame.TouchSwipe:Connect(function(direction: Enum.SwipeDirection)
		if direction == Enum.SwipeDirection.Left then
			turn(1)
		elseif direction == Enum.SwipeDirection.Right then
			turn(-1)
		end
	end)
	return frame
end

-- A two-finger trackpad swipe over the window (a finger on a touch screen is
-- TouchSwipe, above). One swipe turns one page, however long it coasts.
local function listenTrackpad(area: GuiObject, shown: () -> boolean)
	local over = false
	local travel, last, turned = 0, 0, false
	area.MouseEnter:Connect(function()
		over = true
	end)
	area.MouseLeave:Connect(function()
		over = false
	end)
	UserInputService.PointerAction:Connect(function(_wheel: number, pan: Vector2)
		if not over or pan.X == 0 or not shown() then
			return
		end
		local now = os.clock()
		if now - last > LOOK.PanRest then
			travel, turned = 0, false
		end
		last = now
		travel += pan.X
		if not turned and math.abs(travel) >= LOOK.PanDistance then
			turned = true
			turn(if travel < 0 then 1 else -1)
		end
	end)
end

local function buildArrow(parent: Instance, side: number): ImageButton
	local made = Button.new({
		Color = "Blue",
		AnchorPoint = Vector2.new(if side == 1 then 1 else 0, 0.5),
		OnClick = function()
			turn(side)
		end,
		Parent = parent,
	})
	made.Instance.Name = if side == 1 then "Next" else "Previous"
	local icon = Icon.new("back", UDim2.fromScale(0.6, 0.6), made.Instance)
	icon.AnchorPoint = MIDDLE
	icon.Position = UDim2.fromScale(0.5, 0.5)
	icon.Rotation = if side == 1 then 180 else 0
	return made.Instance
end

local function buildFooter(parent: Instance): Frame
	local footer = Kit.frame(parent, UDim2.new())
	footer.Name = "Footer"
	footer.AnchorPoint = Vector2.new(0, 1)
	footer.Position = UDim2.fromScale(0, 1)
	name = Kit.label(footer, UDim2.fromScale(0.01, 0.04), UDim2.fromScale(0.38, 0.5), 28)
	blurb = Kit.label(footer, UDim2.fromScale(0.01, 0.56), UDim2.fromScale(0.38, 0.4), 17)

	count = Kit.label(footer, UDim2.fromScale(0.4, 0.08), UDim2.fromScale(0.2, 0.46), 22)
	count.Name = "Count"
	count.TextXAlignment = Enum.TextXAlignment.Center
	local row = Kit.frame(footer, UDim2.fromScale(0.2, 0.3))
	row.Position = UDim2.fromScale(0.4, 0.6)
	local layout = Instance.new("UIListLayout")
	layout.FillDirection = Enum.FillDirection.Horizontal
	layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout.VerticalAlignment = Enum.VerticalAlignment.Center
	layout.Padding = UDim.new(0, LOOK.DotGap)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Parent = row
	for index in LIST do
		local dot = Kit.frame(row, UDim2.fromOffset(LOOK.Dot, LOOK.Dot), THEME.Colors.Blue)
		dot.LayoutOrder = index
		dots[index] = dot
	end

	use = Button.new({
		Color = "Blue",
		Text = LOOK.UseText,
		Size = UDim2.fromScale(0.3, 0.84),
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.fromScale(0.99, 0.5),
		OnClick = pick,
		Parent = footer,
	})
	use.Instance.Name = "Use"
	return footer
end

function UiStyleController.start()
	local panel = Panel.new({ Name = "UiStyle", Title = LOOK.Title, Size = LOOK.Size })
	local limit = panel.Frame:FindFirstChildOfClass("UISizeConstraint")
	if limit then
		limit.MaxSize = LOOK.MaxSize -- bigger than other windows: the picture must be clear
	end
	local stage = Kit.frame(panel.Content, UDim2.new())
	stage.Name = "Stage"
	local pictures = buildPictures(stage)
	local shape = Instance.new("UIAspectRatioConstraint")
	shape.Parent = pictures
	local previous = buildArrow(panel.Content, -1)
	local next = buildArrow(panel.Content, 1)
	local footer = buildFooter(panel.Content)
	listenTrackpad(panel.Content, function()
		return panel.Frame.Visible
	end)

	HudScale.observe(function(compact: boolean)
		local arrow = if compact then LOOK.PhoneArrow else LOOK.Arrow
		local foot = if compact then LOOK.PhoneFooter else LOOK.Footer
		local side = arrow + LOOK.Gap
		stage.Position = UDim2.fromOffset(side, 0)
		stage.Size = UDim2.new(1, -side * 2, 1, -foot - LOOK.Gap)
		footer.Size = UDim2.new(1, 0, 0, foot)
		local middle = UDim.new(0.5, -(foot + LOOK.Gap) / 2)
		previous.Size = UDim2.fromOffset(arrow, arrow)
		previous.Position = UDim2.new(UDim.new(0, 0), middle)
		next.Size = previous.Size
		next.Position = UDim2.new(UDim.new(1, 0), middle)
		shape.AspectRatio = if compact then LOOK.PhoneShape else LOOK.LaptopShape
		for index, style in LIST do
			local shot = if compact then style.shots.phone else style.shots.laptop
			pages[index].Image = `rbxassetid://{shot}`
		end
	end)

	local loaded = false
	panel.Opened:Connect(function()
		for index, style in LIST do
			if style.id == UiStyle.current() then
				show(index)
			end
		end
		if not loaded then
			loaded = true
			task.spawn(function()
				ContentProvider:PreloadAsync(pages) -- so no page turns up empty
			end)
		end
	end)
	Menu.button(STYLES.Menu, function()
		panel:Toggle()
	end)
	UiStyle.Changed:Connect(refresh)
	show(1)

	-- Only the first state counts: later ones may be older than the last pick.
	local first = true
	Net.listen("StateDelta", function(delta: Types.StateDelta)
		if delta.settings and first then
			first = false
			UiStyle.set(delta.settings.uiStyle or STYLES.Default)
		end
	end)
end

return UiStyleController
