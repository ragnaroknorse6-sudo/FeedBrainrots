--!strict
-- The round minimap, top right, and the big map it opens (key M). On the big
-- map: drag to move, wheel or pinch to zoom, tap a place for its card, tap
-- anywhere else to drop a pin. "Guide me" starts GuideController.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local MapView = require(ReplicatedStorage.Shared.Math.MapView)
local Merchant = require(ReplicatedStorage.Shared.Math.Merchant)
local GuideController = require(script.Parent.GuideController)
local Generators = require(script.Parent.Parent.Bubbles.Generators)
local WaveFeed = require(script.Parent.Parent.Bubbles.WaveFeed)
local Panel = require(script.Parent.Parent.UI.Components.Panel)
local ButtonFx = require(script.Parent.Parent.UI.ButtonFx)
local Hotbar = require(script.Parent.Parent.UI.Hotbar)
local HudScale = require(script.Parent.Parent.UI.HudScale)
local HudSwitch = require(script.Parent.Parent.UI.HudSwitch)
local Icon = require(script.Parent.Parent.UI.Icon)
local Keys = require(script.Parent.Parent.UI.Keys)
local Kit = require(script.Parent.Parent.UI.Kit)
local Meters = require(script.Parent.Parent.UI.Meters)
local Skin = require(script.Parent.Parent.UI.Skin)
local UiSound = require(script.Parent.Parent.UI.UiSound)

local MAP = Config.Map
local MINI = MAP.Mini
local BIG = MAP.Big
local HUD = Config.Hud
local MERCHANT = Config.Merchant
local MERCHANT_ID = "Merchant"
local COLORS = HUD.Colors
local SOUNDS = Config.UiTheme.Sounds
local WINDOW_BORDER = Config.UiTheme.Skin.WindowThickness
local MIDDLE = Vector2.new(0.5, 0.5)

type Marker = {
	id: string,
	name: string,
	text: string?,
	ridge: number?,
	zoom: number?,
	position: Vector2?,
	image: ImageLabel,
	timer: TextLabel?,
}

local MapController = {}

local player = Players.LocalPlayer

local mini: CanvasGroup
local miniPicture: Frame
local miniArrow: ImageLabel
local miniZoom = 1
local miniTarget: ImageLabel
local miniMerchant: ImageLabel
local miniCaption: TextLabel
local nextCaption = 0
local miniMarkers: { Marker } = {}

local window: Frame
local view: CanvasGroup
local picture: Frame
local arrow: ImageLabel
local pin: ImageLabel
local markers: { Marker } = {}
local card: Frame
local cardIcon: ImageLabel
local cardName: TextLabel
local cardText: TextLabel
local chosen: { name: string, position: Vector2, marker: Marker? }? = nil

local isOpen = false
local centre = MAP.Centre
local zoom = BIG.StartScale -- pixels per stud
local pixelScale = 1
local machineOf: { [number]: number } = {} -- arena -> GeneratorId
local claimed = {} :: { Close: (any) -> () }

local function place(object: GuiObject, position: Vector2)
	local share = MapView.toPicture(position, MAP.Centre, MAP.Span)
	object.Position = UDim2.fromScale(share.X, share.Y)
end

local function makePicture(parent: Instance): Frame
	local made = Kit.frame(parent, UDim2.new())
	made.Name = "Picture"
	made.AnchorPoint = MIDDLE
	for index, id in MAP.Images do
		local tile = Instance.new("ImageLabel")
		tile.BackgroundTransparency = 1
		tile.Image = `rbxassetid://{id}`
		tile.Size = UDim2.fromScale(0.5, 0.5)
		tile.Position = UDim2.fromScale(((index - 1) % 2) / 2, ((index - 1) // 2) / 2)
		tile.Parent = made
	end
	return made
end

local function makeMarker(parent: Instance, icon: string, size: number): ImageLabel
	local made = Icon.new(icon, UDim2.fromOffset(size, size), parent)
	made.AnchorPoint = MIDDLE
	made.ZIndex = 2
	return made
end

-- The merchant's icon on a bright disc, so he stands out.
local function makeMerchant(parent: Instance, size: number): ImageLabel
	local made = makeMarker(parent, MERCHANT.MapIcon, size)
	made.BackgroundTransparency = 0
	made.BackgroundColor3 = COLORS[MERCHANT.MapBadge]
	made.ZIndex = 4
	made.Visible = false
	Kit.corner(made)
	Skin.border(made)
	return made
end

local function makeMarkers(parent: Instance, size: number): { Marker }
	local list: { Marker } = {}
	for _, spot in MAP.Places do
		local image = makeMarker(parent, spot.icon, size)
		place(image, spot.position)
		table.insert(list, {
			id = spot.id,
			name = spot.name,
			text = spot.text,
			ridge = spot.ridge,
			zoom = spot.zoom,
			position = spot.position,
			image = image,
		})
	end
	-- Shown while he is here (refreshBig; the minimap has its own).
	local trader = makeMerchant(parent, size)
	trader.AnchorPoint = MERCHANT.MapAnchor
	table.insert(list, { id = MERCHANT_ID, name = MERCHANT.MapName, image = trader })
	local home = makeMarker(parent, "home", size)
	home.Visible = false
	home.ZIndex = 3
	table.insert(list, { id = "Home", name = MAP.HomeName, text = MAP.HomeText, image = home })
	return list
end

local function here(): (Vector2?, number)
	local character = player.Character
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	if root == nil or not root:IsA("BasePart") then
		return nil, 0
	end
	return Vector2.new(root.Position.X, root.Position.Z), MapView.heading(root.CFrame.LookVector)
end

local function placeHome(list: { Marker })
	local home = GuideController.home()
	local marker = list[#list]
	marker.position = home
	marker.image.Visible = home ~= nil
	if home then
		place(marker.image, home)
	end
end

-- Where the travelling merchant stands, and the seconds until he leaves.
local function merchant(): (Vector2?, number)
	local visit = ReplicatedStorage:GetAttribute(MERCHANT.VisitAttribute)
	local leavesAt = ReplicatedStorage:GetAttribute(MERCHANT.LeavesAttribute)
	if typeof(visit) ~= "number" or typeof(leavesAt) ~= "number" then
		return nil, 0
	end
	local at = Merchant.spot(visit).position
	return Vector2.new(at.X, at.Z), math.max(0, leavesAt - Workspace:GetServerTimeNow())
end

-- Minimap ----------------------------------------------------------------------

-- The nearest place and where you stand.
local function refreshCaption(at: Vector2)
	local now = os.clock()
	if now < nextCaption then
		return
	end
	nextCaption = now + MINI.CaptionSeconds
	local name, best = "", math.huge
	for _, marker in miniMarkers do
		local far = if marker.position then (marker.position - at).Magnitude else math.huge
		if far < best then
			name, best = marker.name, far
		end
	end
	miniCaption.Text =
		string.format(MINI.Caption, string.upper(name), math.round(at.X), math.round(at.Y))
end

local function refreshMini()
	local at, heading = here()
	if at == nil then
		return
	end
	local share = MapView.toPicture(at, MAP.Centre, MAP.Span)
	local size = MAP.Span / MINI.Span * miniZoom
	miniPicture.Size = UDim2.fromScale(size, size)
	miniPicture.Position =
		UDim2.fromScale(0.5 - (share.X - 0.5) * size, 0.5 - (share.Y - 0.5) * size)
	miniArrow.Rotation = heading
	refreshCaption(at)
	local perStud = MINI.Size / MINI.Span * miniZoom
	local trader = merchant()
	miniMerchant.Visible = trader ~= nil
	if trader then
		local edge =
			MapView.clampToCircle((trader - at) * perStud, MINI.Size / 2 - MINI.EdgePadding)
		miniMerchant.Position = UDim2.new(0.5, edge.X, 0.5, edge.Y)
	end
	local stop = GuideController.stop()
	miniTarget.Visible = stop ~= nil
	if stop then
		local edge = MapView.clampToCircle((stop - at) * perStud, MINI.Size / 2 - MINI.EdgePadding)
		miniTarget.Position = UDim2.new(0.5, edge.X, 0.5, edge.Y)
	end
end

-- North, east, south and west on the edge of a map; the map never turns.
local function addCompass(parent: Instance, spots: { { text: string, at: UDim2 } }, size: number)
	for _, spot in spots do
		local main = spot.text == "N"
		local wide = if main then size * MAP.Compass.NorthScale else size
		local plate = Kit.key(parent, spot.text)
		plate.Name = `Compass{spot.text}`
		plate.AnchorPoint = MIDDLE
		plate.Position = spot.at
		plate.Size = UDim2.fromOffset(wide, wide)
		plate.BackgroundColor3 = if main then COLORS.Header else COLORS.Card
	end
end

local toggle: () -> ()

local function buildMini(gui: ScreenGui)
	local size = MINI.Size
	local ring = Kit.button(gui, UDim2.fromOffset(size, size), COLORS.Card)
	ring.Name = "Minimap"
	Skin.border(ring, COLORS.MapRim, WINDOW_BORDER)
	Skin.depth(ring)
	HudScale.place(
		ring,
		Vector2.new(1, 0),
		MINI.Offset,
		MINI.PhoneSize / MINI.Size,
		MINI.PhoneOffset
	)
	ring.Activated:Connect(function()
		toggle()
	end)

	local inner = size - MINI.Border * 2
	mini = Instance.new("CanvasGroup")
	mini.BackgroundColor3 = MAP.SkyColor
	mini.BorderSizePixel = 0
	mini.AnchorPoint = MIDDLE
	mini.Position = UDim2.fromScale(0.5, 0.5)
	mini.Size = UDim2.fromOffset(inner, inner)
	Kit.corner(mini)
	mini.Parent = ring
	miniPicture = makePicture(mini)
	local times = MAP.Span / MINI.Span
	miniPicture.Size = UDim2.fromScale(times, times)
	miniMarkers = makeMarkers(miniPicture, MINI.Marker)
	for _, marker in miniMarkers do
		if marker.zoom then
			marker.image:Destroy()
		end
	end
	miniTarget = makeMarker(mini, "pin", MINI.Marker + 4)
	miniTarget.ZIndex = 4
	miniMerchant = makeMerchant(mini, MERCHANT.MapMarkerSize)
	miniArrow = makeMarker(mini, "you", MINI.Arrow)
	miniArrow.Position = UDim2.fromScale(0.5, 0.5)
	miniArrow.ZIndex = 5

	addCompass(ring, { MAP.Compass.Letters[1] }, MAP.Compass.Size)
	local zooms: { TextButton } = {}
	for icon, spot in { plus = MINI.ZoomIn, minus = MINI.ZoomOut } do
		local made = Kit.button(
			ring,
			UDim2.fromOffset(MINI.ZoomSize, MINI.ZoomSize),
			COLORS.Card,
			MINI.ZoomCorner
		)
		made.Name = icon
		made.AnchorPoint = MIDDLE
		made.Position = spot
		made.ZIndex = 5
		Skin.border(made, nil, Config.UiTheme.Skin.ButtonThickness)
		ButtonFx.raise(made, HUD.PillDepth)
		local image = Icon.new(icon, UDim2.fromScale(0.72, 0.72), made)
		image.AnchorPoint = MIDDLE
		image.Position = UDim2.fromScale(0.5, 0.5)
		made.Activated:Connect(function()
			UiSound.play(SOUNDS.Click)
			local step = if icon == "plus" then MINI.ZoomStep else 1 / MINI.ZoomStep
			miniZoom = math.clamp(miniZoom * step, MINI.ZoomMin, MINI.ZoomMax)
		end)
		table.insert(zooms, made)
	end
	local caption = Meters.label(ring, UDim2.new(1, 0, 0, MINI.CaptionSize * 2.2), MINI.CaptionSize)
	caption.Position = UDim2.new(0, 0, 1, MINI.CaptionGap)
	miniCaption = caption

	local function refreshKey()
		local input = UserInputService.PreferredInput
		caption.Visible = input == Enum.PreferredInput.KeyboardAndMouse
		for _, made in zooms do
			made.Visible = input ~= Enum.PreferredInput.Touch
		end
	end
	UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(refreshKey)
	refreshKey()
end

-- Big map ------------------------------------------------------------------------

local function layout()
	centre = MapView.clampCentre(centre, MAP.Centre, MAP.Span)
	local pixels = MAP.Span * zoom
	local share = MapView.toPicture(centre, MAP.Centre, MAP.Span)
	picture.Size = UDim2.fromOffset(pixels, pixels)
	picture.Position = UDim2.new(0.5, (0.5 - share.X) * pixels, 0.5, (0.5 - share.Y) * pixels)
	for _, marker in markers do
		if marker.zoom then
			marker.image.Visible = zoom >= marker.zoom
		end
	end
end

-- Zooms so the point under `at` (screen pixels) stays put.
local function zoomBy(factor: number, at: Vector2?)
	local before = zoom
	zoom = math.clamp(zoom * factor, BIG.MinScale, BIG.MaxScale)
	if at then
		local offset = at - (view.AbsolutePosition + view.AbsoluteSize / 2)
		centre += offset / before - offset / zoom
	end
	layout()
end

local function clock(seconds: number): string
	local whole = math.ceil(seconds)
	return string.format("%d:%02d", whole // 60, whole % 60)
end

local function bubbleSeconds(ridge: number): number?
	local machine = machineOf[ridge]
	local wave = if machine then WaveFeed.get(machine) else nil
	return if wave then wave.fireAt - Workspace:GetServerTimeNow() else nil
end

local function refreshCard()
	local spot = chosen
	card.Visible = spot ~= nil
	if spot == nil then
		return
	end
	local marker = spot.marker
	cardName.Text = spot.name
	if marker and marker.id == MERCHANT_ID then
		local _, seconds = merchant()
		cardText.Text = string.format(MERCHANT.MapText, seconds // 60, seconds % 60)
		return
	end
	local left = if marker and marker.ridge then bubbleSeconds(marker.ridge) else nil
	cardText.Text = if left
		then (if left > 0 then string.format(BIG.NextText, clock(left)) else BIG.NowText)
		elseif marker then marker.text or ""
		else MAP.PinText
end

local function choose(marker: Marker?, position: Vector2)
	chosen = {
		name = if marker then marker.name else MAP.PinName,
		position = position,
		marker = marker,
	}
	pin.Visible = marker == nil
	if marker == nil then
		place(pin, position)
		Icon.set(cardIcon, "pin")
	else
		local image = marker.image
		cardIcon.Image = image.Image
		cardIcon.ImageRectSize = image.ImageRectSize
		cardIcon.ImageRectOffset = image.ImageRectOffset
	end
	refreshCard()
	ButtonFx.pop(card)
	UiSound.play(SOUNDS.Click)
end

local function tapped(at: Vector2)
	local best: Marker? = nil
	local bestDistance = BIG.TapRadius * pixelScale
	for _, marker in markers do
		local image = marker.image
		local distance = (image.AbsolutePosition + image.AbsoluteSize / 2 - at).Magnitude
		if image.Visible and distance < bestDistance then
			best, bestDistance = marker, distance
		end
	end
	if best and best.position then
		choose(best, best.position)
		return
	end
	local offset = at - (view.AbsolutePosition + view.AbsoluteSize / 2)
	choose(nil, MapView.clampCentre(centre + offset / zoom, MAP.Centre, MAP.Span))
end

local function refreshBig()
	local at, heading = here()
	arrow.Visible = at ~= nil
	if at then
		place(arrow, at)
		arrow.Rotation = heading
	end
	local trader = merchant()
	if trader == nil and chosen and chosen.marker and chosen.marker.id == MERCHANT_ID then
		chosen = nil -- he left
	end
	for _, marker in markers do
		if marker.id == MERCHANT_ID then
			marker.position = trader
			marker.image.Visible = trader ~= nil
			if trader then
				place(marker.image, trader)
			end
		end
		local timer = marker.timer
		if timer and marker.ridge then
			local left = bubbleSeconds(marker.ridge)
			timer.Visible = left ~= nil
			timer.Text = if left == nil then "" elseif left > 0 then clock(left) else BIG.NowText
		end
	end
	refreshCard()
end

local function setOpen(open: boolean)
	if open == isOpen then
		return
	end
	isOpen = open
	if open then
		Panel.claim(claimed)
		local at = here()
		centre = at or MAP.Centre
		zoom = BIG.StartScale * pixelScale
		chosen = nil
		pin.Visible = false
		placeHome(markers)
		layout()
		refreshBig()
		UiSound.play(SOUNDS.Open)
		ButtonFx.openPanel(window)
	else
		Panel.release(claimed)
		UiSound.play(SOUNDS.Close)
		ButtonFx.closePanel(window)
	end
end

function claimed.Close(_: any)
	setOpen(false)
end

toggle = function()
	setOpen(not isOpen)
end

-- One finger or the mouse drags; two fingers pinch.
local function bindTouch()
	local drag: InputObject? = nil
	local from, centreFrom, moved = Vector2.zero, Vector2.zero, false
	local pinchFrom = 1

	local function pointOf(input: InputObject): Vector2
		return Vector2.new(input.Position.X, input.Position.Y)
	end
	view.InputBegan:Connect(function(input: InputObject)
		local kind = input.UserInputType
		if kind ~= Enum.UserInputType.MouseButton1 and kind ~= Enum.UserInputType.Touch then
			return
		end
		if drag then
			moved = true -- a second finger: not a tap
			return
		end
		drag, from, centreFrom, moved = input, pointOf(input), centre, false
	end)
	view.InputChanged:Connect(function(input: InputObject)
		if input.UserInputType == Enum.UserInputType.MouseWheel then
			local factor = if input.Position.Z > 0 then BIG.WheelStep else 1 / BIG.WheelStep
			zoomBy(factor, pointOf(input))
		end
	end)
	UserInputService.InputChanged:Connect(function(input: InputObject)
		local held = drag
		if held == nil then
			return
		end
		local mouse = held.UserInputType == Enum.UserInputType.MouseButton1
			and input.UserInputType == Enum.UserInputType.MouseMovement
		if not mouse and input ~= held then
			return
		end
		local by = pointOf(input) - from
		if by.Magnitude > BIG.TapPixels then
			moved = true
		end
		if moved then
			centre = centreFrom - by / zoom
			layout()
		end
	end)
	UserInputService.InputEnded:Connect(function(input: InputObject)
		if input ~= drag then
			return
		end
		drag = nil
		if not moved and isOpen then
			tapped(pointOf(input))
		end
	end)
	view.TouchPinch:Connect(
		function(points: { Vector2 }, amount: number, _velocity: number, state: Enum.UserInputState)
			if state == Enum.UserInputState.Begin then
				pinchFrom = zoom
				return
			end
			moved = true
			local middle = Vector2.zero
			for _, point in points do
				middle += point / #points
			end
			zoomBy(pinchFrom * amount / zoom, middle)
			-- Go on from here if one finger stays down.
			centreFrom = centre
			local held = drag
			if held then
				from = pointOf(held)
			end
		end
	)
end

local function roundButton(icon: string, position: UDim2, onClick: () -> ()): TextButton
	local made = Kit.button(window, UDim2.fromOffset(44, 44), COLORS.Card)
	made.AnchorPoint = MIDDLE
	made.Position = position
	made.ZIndex = 4
	Skin.border(made)
	Skin.shade(made)
	HudScale.attach(made)
	ButtonFx.raise(made)
	local image = Icon.new(icon, UDim2.fromScale(0.62, 0.62), made)
	image.AnchorPoint = MIDDLE
	image.Position = UDim2.fromScale(0.5, 0.5)
	made.Activated:Connect(function()
		UiSound.play(SOUNDS.Click)
		onClick()
	end)
	return made
end

local function buildCard()
	card = Kit.frame(window, UDim2.fromOffset(348, 72), COLORS.Card, UDim.new(0, 24))
	card.Name = "Card"
	Skin.border(card)
	Skin.depth(card)
	card.AnchorPoint = Vector2.new(0.5, 1)
	card.Position = UDim2.new(0.5, 0, 1, -20)
	card.ZIndex = 4
	card.Active = true
	card.Visible = false
	cardIcon = Icon.new("pin", UDim2.fromOffset(46, 46), card)
	cardIcon.Position = UDim2.fromOffset(12, 13)
	cardName =
		Kit.label(card, UDim2.fromOffset(66, 12), UDim2.fromOffset(158, 24), 19, nil, HUD.TitleFont)
	cardText =
		Kit.label(card, UDim2.fromOffset(66, 38), UDim2.fromOffset(158, 20), 14, COLORS.Muted)
	local go = Kit.button(card, UDim2.fromOffset(104, 44), COLORS.Mint)
	Skin.border(go, Skin.edge(COLORS.Mint))
	Skin.shade(go)
	ButtonFx.raise(go)
	go.AnchorPoint = Vector2.new(1, 0.5)
	go.Position = UDim2.new(1, -12, 0.5, 0)
	local text = Kit.label(go, UDim2.fromScale(0.08, 0.2), UDim2.fromScale(0.84, 0.6), 18)
	text.TextXAlignment = Enum.TextXAlignment.Center
	text.Font = HUD.TitleFont
	text.Text = BIG.GuideText
	go.Activated:Connect(function()
		local spot = chosen
		if spot then
			setOpen(false)
			GuideController.goTo(spot.name, spot.position)
		end
	end)
end

local function buildBig()
	local gui = Kit.gui("BigMap", BIG.Order)
	window = Kit.frame(gui, BIG.Size, COLORS.Card, BIG.Corner)
	window.Name = "Window"
	Skin.border(window, COLORS.MapRim, WINDOW_BORDER)
	Skin.depth(window, Config.UiTheme.Skin.WindowDepth)
	window.AnchorPoint = MIDDLE
	window.Position = UDim2.fromScale(0.5, 0.5)
	window.Active = true
	window.Visible = false
	Hotbar.coveredBy(window)

	view = Instance.new("CanvasGroup")
	view.Name = "View"
	view.BackgroundColor3 = MAP.SkyColor
	view.BorderSizePixel = 0
	view.Active = true
	view.Position = UDim2.fromOffset(8, 8)
	view.Size = UDim2.new(1, -16, 1, -16)
	Kit.corner(view, UDim.new(0, BIG.Corner.Offset - 8))
	view.Parent = window
	picture = makePicture(view)
	markers = makeMarkers(picture, BIG.Marker)
	for _, marker in markers do
		if marker.ridge then
			local timer =
				Kit.label(marker.image, UDim2.fromScale(0.5, 1), UDim2.fromScale(1.9, 0.5), 14)
			timer.AnchorPoint = Vector2.new(0.5, 0)
			timer.TextXAlignment = Enum.TextXAlignment.Center
			timer.BackgroundTransparency = 0
			timer.BackgroundColor3 = COLORS.Card
			Kit.corner(timer)
			marker.timer = timer
		end
	end
	pin = makeMarker(picture, "pin", BIG.Marker)
	pin.AnchorPoint = Vector2.new(0.5, 0.95)
	pin.ZIndex = 5
	pin.Visible = false
	arrow = makeMarker(picture, "you", BIG.Marker * 0.8)
	arrow.ZIndex = 6

	local title = Kit.label(
		window,
		UDim2.fromOffset(22, 20),
		UDim2.fromOffset(170, 44),
		22,
		nil,
		HUD.TitleFont
	)
	title.ZIndex = 4
	title.BackgroundTransparency = 0
	title.BackgroundColor3 = COLORS.Card
	title.TextXAlignment = Enum.TextXAlignment.Center
	title.Text = BIG.Title
	Kit.corner(title)
	Skin.border(title)
	Skin.depth(title)
	HudScale.attach(title)
	buildCard()
	HudScale.attach(card)

	local close = roundButton("close", UDim2.new(1, -42, 0, 42), function()
		setOpen(false)
	end)
	close.BackgroundColor3 = COLORS.Coral
	close.Modal = true -- frees the mouse in first person

	local across = MAP.Compass.Big
	local rose = Kit.frame(window, UDim2.fromOffset(across, across), COLORS.Card)
	rose.Name = "Compass"
	rose.AnchorPoint = Vector2.new(0, 1)
	rose.Position = MAP.Compass.BigPosition
	rose.ZIndex = 4
	Skin.border(rose, COLORS.MapRim, WINDOW_BORDER)
	Skin.shade(rose)
	HudScale.attach(rose)
	addCompass(rose, MAP.Compass.Letters, MAP.Compass.Size)
	local needle = Icon.new("you", UDim2.fromScale(0.52, 0.52), rose)
	needle.AnchorPoint = MIDDLE
	needle.Position = UDim2.fromScale(0.5, 0.5)
	local out = roundButton("minus", UDim2.new(1, -42, 1, -42), function()
		zoomBy(1 / BIG.ButtonStep)
	end)
	local into = roundButton("plus", UDim2.new(1, -42, 1, -96), function()
		zoomBy(BIG.ButtonStep)
	end)
	local me = roundButton("you", UDim2.new(1, -42, 1, -150), function()
		centre = here() or centre
		layout()
	end)

	HudScale.observe(function(compact: boolean, scale: number)
		pixelScale = scale
		window.Size = if compact then BIG.PhoneSize else BIG.Size
		local inset = BIG.ButtonGap + 22 * scale
		-- Corners that follow the window's own.
		local round = Skin.inside(BIG.Corner, BIG.ButtonGap).Offset / scale
		for _, made in { close, out, into, me } do
			(made:FindFirstChildOfClass("UICorner") :: UICorner).CornerRadius = UDim.new(0, round)
		end
		close.Position = UDim2.new(1, -inset, 0, inset)
		out.Position = UDim2.new(1, -inset, 1, -inset)
		into.Position = UDim2.new(1, -inset, 1, -inset - 58 * scale)
		me.Position = UDim2.new(1, -inset, 1, -inset - 116 * scale)
		for _, marker in markers do
			local size = BIG.Marker * scale
			marker.image.Size = UDim2.fromOffset(size, size)
		end
	end)
	bindTouch()
	gui.Parent = player:WaitForChild("PlayerGui")
end

function MapController.start()
	local gui = Kit.gui("MapHud", MINI.Order)
	buildMini(gui)
	HudSwitch.observe("hudMap", function(on: boolean)
		gui.Enabled = on
	end)
	gui.Parent = player:WaitForChild("PlayerGui")
	buildBig()
	Keys.bind(Keys.context("Map"), "Toggle", { BIG.Key, BIG.GamepadKey }, toggle)

	Generators.observe(function(model, id)
		local ridge = model:GetAttribute(Config.World.RidgeIdAttribute)
		if typeof(ridge) == "number" then
			machineOf[ridge] = id
		end
	end)
	-- The base is given out after joining, and may change.
	task.spawn(function()
		while true do
			placeHome(miniMarkers)
			task.wait(1)
		end
	end)
	while true do
		if isOpen then
			refreshBig()
		else
			refreshMini()
		end
		task.wait(MINI.RefreshSeconds)
	end
end

return MapController
