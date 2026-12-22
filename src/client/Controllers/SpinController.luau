--!strict
-- The spin wheel panel (step 6.3b): the wheel, the chance of every slice, the
-- Spin button, time to the next free spin, and a Robux Extra Spin where the
-- player's policy allows it. The server picks and pays the slice (SpinService);
-- this only turns the wheel to it.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local ButtonFx = require(script.Parent.Parent.UI.ButtonFx)
local Button = require(script.Parent.Parent.UI.Components.Button)
local Panel = require(script.Parent.Parent.UI.Components.Panel)
local Style = require(script.Parent.Parent.UI.Components.Style)
local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Receipts = require(ReplicatedStorage.Shared.Math.Receipts)
local Spin = require(ReplicatedStorage.Shared.Math.Spin)
local Types = require(ReplicatedStorage.Shared.Types)

local SPIN = Config.Spin
local SLICES = SPIN.Slices
local LOOK = SPIN.Panel
local THEME = Config.UiTheme
local MONEY = Config.Monetization
local EXTRA_ID = "ExtraSpin"
local SLICE_DEGREES = 360 / #SLICES

local SpinController = {}

local random = Random.new()
local panel: Panel.Panel
local wheel: Frame
local spinButton: Button.Button
local buyButton: Button.Button
local hudButton: Button.Button
local status: TextLabel -- time to the next free spin, or what was won
local count = 0
local bankSeconds = 0
local bankAt = 0 -- os.clock() when bankSeconds arrived
local spinning = false
local wonUntilSpin = false -- keep showing the win until the panel is reopened

local function text(parent: Instance, position: UDim2, size: UDim2, color: Color3): TextLabel
	local made = Instance.new("TextLabel")
	made.BackgroundTransparency = 1
	made.Position = position
	made.Size = size
	made.Font = THEME.Fonts.Title
	made.TextColor3 = color
	made.TextScaled = true
	made.Parent = parent
	-- Shrinks on small screens, never grows past the set size.
	local limit = Instance.new("UITextSizeConstraint")
	limit.MaxTextSize = LOOK.TextSize
	limit.Parent = made
	return made
end

local function percent(index: number): string
	return string.format("%.4g%%", Spin.chance(SLICES, index) * 100)
end

local function refreshStatus()
	if spinning or wonUntilSpin then
		return
	end
	local left = math.max(SPIN.SecondsPerFreeSpin - bankSeconds - (os.clock() - bankAt), 0)
	status.TextColor3 = THEME.Colors.TextDark
	status.Text =
		string.format(LOOK.NextText, string.format("%d:%02d", left // 60, math.floor(left % 60)))
end

local function refresh()
	hudButton:SetText(if count > 0 then `{LOOK.ButtonText} ({count})` else LOOK.ButtonText)
	hudButton:SetDot(count > 0)
	hudButton:SetColor(if count > 0 then LOOK.ReadyColor else LOOK.ButtonColor)
	spinButton:SetEnabled(count > 0 and not spinning)
	spinButton:SetText(
		if spinning
			then LOOK.SpinningText
			elseif count > 0 then string.format(LOOK.SpinText, count)
			else LOOK.NoSpinText
	)
	buyButton.Instance.Visible = Players.LocalPlayer:GetAttribute(SPIN.PaidAttribute) == true
	refreshStatus()
end

local function onResult(result: Types.SpinResultPayload)
	spinning = true
	wonUntilSpin = false
	status.Text = ""
	refresh()
	local offset = (random:NextNumber() - 0.5) * LOOK.LandSpread
	local tween = TweenService:Create(
		wheel,
		TweenInfo.new(SPIN.SpinSeconds, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
		{ Rotation = Spin.landing(wheel.Rotation, result.index, #SLICES, LOOK.Turns, offset) }
	)
	tween.Completed:Once(function()
		wheel.Rotation %= 360
		spinning = false
		wonUntilSpin = true
		status.TextColor3 = LOOK.WonColor
		status.Text = string.format(LOOK.WonText, result.text)
		ButtonFx.pop(status)
		refresh()
	end)
	tween:Play()
end

-- Where a point `radius` (share of the wheel's width) from the centre is, at
-- `degrees` clockwise from the top.
local function polar(degrees: number, radius: number): UDim2
	local angle = math.rad(degrees)
	return UDim2.fromScale(0.5 + math.sin(angle) * radius, 0.5 - math.cos(angle) * radius)
end

-- Stand-in for the wheel art: each slice is a fan of thin bars.
local function drawSlices()
	local bars = LOOK.BarsPerSlice
	local step = SLICE_DEGREES / bars
	local width = math.tan(math.rad(step / 2)) * LOOK.BarOverlap
	for index, slice in SLICES do
		for bar = 1, bars do
			local degrees = (index - 1.5) * SLICE_DEGREES + (bar - 0.5) * step
			local frame = Instance.new("Frame")
			frame.Name = "Bar"
			frame.BorderSizePixel = 0
			frame.BackgroundColor3 = slice.color
			frame.AnchorPoint = Vector2.new(0.5, 0.5)
			frame.Position = polar(degrees, 0.25)
			frame.Size = UDim2.fromScale(width, 0.5)
			frame.Rotation = degrees
			frame.Parent = wheel
		end
	end
	local rim = Instance.new("Frame")
	rim.Name = "Rim"
	rim.BackgroundTransparency = 1
	rim.Size = UDim2.fromScale(1, 1)
	rim.ZIndex = 2
	Style.corner(rim, UDim.new(0.5, 0))
	local stroke = Instance.new("UIStroke")
	stroke.Color = THEME.Colors.Outline
	stroke.Thickness = LOOK.RimThickness
	stroke.Parent = rim
	rim.Parent = wheel
end

local function buildWheel(area: Frame)
	local square = Instance.new("Frame")
	square.Name = "Square"
	square.BackgroundTransparency = 1
	square.AnchorPoint = Vector2.new(0.5, 0.5)
	square.Position = UDim2.fromScale(0.5, 0.5)
	square.Size = UDim2.fromScale(1, 1)
	Instance.new("UIAspectRatioConstraint").Parent = square
	square.Parent = area

	wheel = Instance.new("Frame")
	wheel.Name = "Wheel"
	wheel.BackgroundTransparency = 1
	wheel.AnchorPoint = Vector2.new(0.5, 0.5)
	wheel.Position = UDim2.fromScale(0.5, 0.5)
	wheel.Size = UDim2.fromScale(LOOK.WheelInset, LOOK.WheelInset)
	wheel.Parent = square
	if LOOK.WheelImage ~= 0 then
		local image = Instance.new("ImageLabel")
		image.BackgroundTransparency = 1
		image.Size = UDim2.fromScale(1, 1)
		image.Image = Style.image(LOOK.WheelImage)
		image.Parent = wheel
	else
		drawSlices()
	end

	for index, slice in SLICES do
		local degrees = (index - 1) * SLICE_DEGREES
		local label = Instance.new("TextLabel")
		label.Name = `Slice{index}`
		label.BackgroundTransparency = 1
		label.AnchorPoint = Vector2.new(0.5, 0.5)
		label.Position = polar(degrees, LOOK.LabelRadius)
		label.Size = LOOK.LabelSize
		label.Rotation = degrees
		label.TextWrapped = true
		label.ZIndex = 3
		label.Text = `{slice.label}\n{percent(index)}`
		Style.text(label, THEME.Fonts.Title, THEME.Colors.Text)
		label.Parent = wheel
	end

	local hub = Instance.new("Frame")
	hub.Name = "Hub"
	hub.AnchorPoint = Vector2.new(0.5, 0.5)
	hub.Position = UDim2.fromScale(0.5, 0.5)
	hub.Size = UDim2.fromScale(LOOK.HubSize, LOOK.HubSize)
	hub.BackgroundColor3 = THEME.Colors.PanelHeader
	hub.ZIndex = 4
	Style.corner(hub, UDim.new(0.5, 0))
	Style.outline(hub)
	hub.Parent = square

	-- A square on its corner, half over the rim, points down at the slice.
	local pointer = Instance.new("Frame")
	pointer.Name = "Pointer"
	pointer.AnchorPoint = Vector2.new(0.5, 0.5)
	pointer.Position = UDim2.fromScale(0.5, (1 - LOOK.WheelInset) / 2)
	pointer.Size = UDim2.fromScale(LOOK.PointerSize, LOOK.PointerSize)
	pointer.Rotation = 45
	pointer.BackgroundColor3 = LOOK.PointerColor
	pointer.ZIndex = 5
	Style.outline(pointer)
	pointer.Parent = square
end

local function buildSide(side: Frame)
	local rows = #SLICES + 1
	local height = 0.58 / rows
	local title = text(side, UDim2.new(), UDim2.fromScale(1, height), THEME.Colors.TextDark)
	title.Text = LOOK.OddsTitle
	for index, slice in SLICES do
		local y = height * index
		local dot = Instance.new("Frame")
		dot.BackgroundColor3 = slice.color
		dot.AnchorPoint = Vector2.new(0, 0.5)
		dot.Position = UDim2.fromScale(0, y + height / 2)
		dot.Size = UDim2.fromScale(height * 0.7, height * 0.7)
		dot.SizeConstraint = Enum.SizeConstraint.RelativeYY
		Style.corner(dot, UDim.new(0.5, 0))
		dot.Parent = side
		local name = text(
			side,
			UDim2.fromScale(0.12, y),
			UDim2.fromScale(0.63, height),
			THEME.Colors.TextDark
		)
		name.Text = slice.reward.text
		name.TextXAlignment = Enum.TextXAlignment.Left
		local chance = text(
			side,
			UDim2.fromScale(0.77, y),
			UDim2.fromScale(0.23, height),
			THEME.Colors.TextDark
		)
		chance.Text = percent(index)
		chance.TextXAlignment = Enum.TextXAlignment.Right
	end

	status = text(side, UDim2.fromScale(0, 0.6), UDim2.fromScale(1, 0.1), THEME.Colors.TextDark)
	spinButton = Button.new({
		Text = LOOK.NoSpinText,
		Color = LOOK.ReadyColor,
		-- Centred and narrower than the column: a button grows when hovered.
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.785),
		Size = UDim2.fromScale(0.92, 0.14),
		OnClick = function()
			if not spinning then
				Net.send("Spin", {})
			end
		end,
		Parent = side,
	})
	local price = MONEY.Consumables[EXTRA_ID].robux
	local available = Receipts.productFor(MONEY.ItemTiers, price) ~= nil
	buyButton = Button.new({
		Text = if available then string.format(LOOK.BuyText, price) else LOOK.SoonText,
		Color = "Yellow",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.935),
		Size = UDim2.fromScale(0.92, 0.11),
		OnClick = function()
			Net.send("BuyShopItem", { id = EXTRA_ID, currency = "Robux" })
		end,
		Parent = side,
	})
	buyButton:SetEnabled(available)
end

local function build()
	panel = Panel.new({ Name = "Spin", Title = LOOK.Title, Size = LOOK.Size })
	local area = Instance.new("Frame")
	area.Name = "WheelArea"
	area.BackgroundTransparency = 1
	area.Size = UDim2.fromScale(LOOK.WheelShare, 1)
	area.Parent = panel.Content
	buildWheel(area)

	local side = Instance.new("Frame")
	side.Name = "Side"
	side.BackgroundTransparency = 1
	side.AnchorPoint = Vector2.new(1, 0)
	side.Position = UDim2.fromScale(1, 0)
	side.Size = UDim2.fromScale(1 - LOOK.WheelShare - 0.03, 1)
	side.Parent = panel.Content
	buildSide(side)

	local hud = Instance.new("ScreenGui")
	hud.Name = "SpinHud"
	hud.ResetOnSpawn = false
	hud.DisplayOrder = LOOK.HudOrder
	hudButton = Button.new({
		Text = LOOK.ButtonText,
		Color = LOOK.ButtonColor,
		Size = LOOK.ButtonSize,
		AnchorPoint = Vector2.new(0, 0.5),
		Position = LOOK.ButtonPosition,
		OnClick = function()
			panel:Toggle()
		end,
		Parent = hud,
	})
	hud.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

-- The countdown runs only while the panel is open.
local function countDown()
	while panel:IsOpen() do
		refreshStatus()
		task.wait(1)
	end
end

function SpinController.start()
	build()
	refresh()
	panel.Opened:Connect(function()
		wonUntilSpin = false
		refresh()
		countDown()
	end)
	Players.LocalPlayer:GetAttributeChangedSignal(SPIN.PaidAttribute):Connect(refresh)
	Net.listen("SpinResult", onResult)
	Net.listen("StateDelta", function(delta: Types.StateDelta)
		if delta.spins then
			count = delta.spins.count
			bankSeconds = delta.spins.bankSeconds
			bankAt = os.clock()
			refresh()
		end
	end)
end

return SpinController
