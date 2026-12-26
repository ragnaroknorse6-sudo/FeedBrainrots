--!strict
-- The hype bar over the item bar and the look of God Mode (Config.Hype): a gold
-- edge round the screen and one big title. Reads the player's attributes, which
-- only the server writes. The edge fades in and out once; nothing flashes.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Burst = require(script.Parent.Parent.UI.Burst)
local ButtonFx = require(script.Parent.Parent.UI.ButtonFx)
local HudScale = require(script.Parent.Parent.UI.HudScale)
local Kit = require(script.Parent.Parent.UI.Kit)
local Motion = require(script.Parent.Parent.UI.Motion)
local UiSound = require(script.Parent.Parent.UI.UiSound)

local HYPE = Config.Hype
local GOD = HYPE.God
local LOOK = HYPE.Hud
local GLOW = HYPE.Glow
local SPLASH = HYPE.Splash
local COLORS = Config.Hud.Colors

local HypeController = {}

local player = Players.LocalPlayer
local bar: Frame
local fill: Frame
local colors: UIGradient
local border: UIStroke
local name: TextLabel
local value: TextLabel
local glow: CanvasGroup
local splash: CanvasGroup
local splashScale: UIScale
local shown = false
local wasGod = false
local splashes = 0

local function attribute(key: string): number
	local found = player:GetAttribute(key)
	return if typeof(found) == "number" then found else 0
end

local function setFill(share: number, seconds: number)
	TweenService:Create(fill, TweenInfo.new(seconds, Enum.EasingStyle.Linear), {
		Size = UDim2.fromScale(math.clamp(share, 0, 1), 1),
	}):Play()
end

local function playSplash()
	splashes += 1
	local mine = splashes
	splash.GroupTransparency = 0
	splash.Visible = true
	if Motion.on() then
		splashScale.Scale = SPLASH.From
		TweenService:Create(
			splashScale,
			TweenInfo.new(SPLASH.SlamSeconds, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
			{ Scale = 1 }
		):Play()
	else
		splashScale.Scale = 1
	end
	task.delay(SPLASH.HoldSeconds, function()
		if splashes ~= mine then
			return
		end
		TweenService:Create(splash, TweenInfo.new(SPLASH.FadeSeconds), { GroupTransparency = 1 })
			:Play()
		task.wait(SPLASH.FadeSeconds)
		if splashes == mine then
			splash.Visible = false
		end
	end)
end

local function setGod(on: boolean, left: number)
	colors.Color = if on then LOOK.Rainbow else LOOK.Fill
	border.Color = if on then LOOK.GodBorder else LOOK.Border
	name.Text = if on then LOOK.GodText else LOOK.Text
	TweenService:Create(glow, TweenInfo.new(GLOW.FadeSeconds), {
		GroupTransparency = if on then 0 else 1,
	}):Play()
	if on then
		fill.Size = UDim2.fromScale(math.clamp(left / GOD.Seconds, 0, 1), 1)
		setFill(0, left)
		UiSound.play(HYPE.Sounds.Start)
		Burst.over(bar)
		playSplash()
	end
end

local function refresh()
	local left = attribute(HYPE.UntilAttribute) - Workspace:GetServerTimeNow()
	local god = left > 0
	local hype = attribute(HYPE.HypeAttribute)
	local show = god or hype > 0
	if show ~= shown then
		shown = show
		if show then
			ButtonFx.pop(bar)
		else
			ButtonFx.unpop(bar)
		end
	end
	if god ~= wasGod then
		wasGod = god
		setGod(god, left)
		if not god then
			setFill(hype / HYPE.Max, LOOK.FillSeconds)
		end
	end
	value.Text = if god
		then string.format(LOOK.LeftText, GOD.IncomeMult, math.ceil(left))
		else string.format(LOOK.PercentText, hype / HYPE.Max * 100)
end

local function buildBar(parent: Instance)
	local gui = Kit.gui("HypeHud", LOOK.Order)
	local holder = Kit.frame(gui, LOOK.Size)
	HudScale.dock(holder, LOOK.Above)
	bar = Kit.frame(holder, UDim2.fromScale(1, 1), COLORS.Track)
	bar.Name = "Hype"
	bar.Visible = false
	bar.AnchorPoint = Vector2.new(0.5, 0.5)
	bar.Position = UDim2.fromScale(0.5, 0.5)
	border = Instance.new("UIStroke")
	border.Color = LOOK.Border
	border.Thickness = 2
	border.Parent = bar
	fill = Kit.frame(bar, UDim2.fromScale(0, 1), Color3.new(1, 1, 1))
	colors = Instance.new("UIGradient")
	colors.Color = LOOK.Fill
	colors.Parent = fill
	local size = UDim2.new(0.5, -LOOK.TextInset, 1, 0)
	name = Kit.label(bar, UDim2.fromOffset(LOOK.TextInset, 0), size, LOOK.TextSize)
	name.Text = LOOK.Text
	value = Kit.label(bar, UDim2.fromScale(0.5, 0), size, LOOK.TextSize)
	value.TextXAlignment = Enum.TextXAlignment.Right
	name.ZIndex, value.ZIndex = 2, 2
	gui.Parent = parent
end

local function buildGlow(parent: Instance)
	local gui = Kit.gui("HypeGlow", GLOW.Order, Enum.ScreenInsets.None)
	glow = Instance.new("CanvasGroup")
	glow.Size = UDim2.fromScale(1, 1)
	glow.BackgroundTransparency = 1
	glow.GroupTransparency = 1
	glow.Interactable = false
	glow.Parent = gui
	local fade = NumberSequence.new(GLOW.Transparency, 1)
	-- Each edge fades towards the middle of the screen.
	for _, edge in
		{
			{ anchor = Vector2.new(0, 0), wide = true, turn = 90 },
			{ anchor = Vector2.new(0, 1), wide = true, turn = -90 },
			{ anchor = Vector2.new(0, 0), wide = false, turn = 0 },
			{ anchor = Vector2.new(1, 0), wide = false, turn = 180 },
		}
	do
		local side = Instance.new("Frame")
		side.BorderSizePixel = 0
		side.BackgroundColor3 = GLOW.Color
		side.AnchorPoint = edge.anchor
		side.Position = UDim2.fromScale(edge.anchor.X, edge.anchor.Y)
		side.Size = if edge.wide
			then UDim2.fromScale(1, GLOW.Depth)
			else UDim2.fromScale(GLOW.Depth, 1)
		if not edge.wide then
			side.SizeConstraint = Enum.SizeConstraint.RelativeYY
		end
		local gradient = Instance.new("UIGradient")
		gradient.Rotation = edge.turn
		gradient.Transparency = fade
		gradient.Parent = side
		side.Parent = glow
	end
	gui.Parent = parent
end

local function splashLine(y: number, height: number, size: number, color: Color3): TextLabel
	local made = Kit.label(splash, UDim2.fromScale(0, y), UDim2.fromScale(1, height), size, color)
	made.TextXAlignment = Enum.TextXAlignment.Center
	local edge = made:FindFirstChildOfClass("UIStroke")
	if edge then
		edge.Color = SPLASH.EdgeColor
		edge.Thickness = SPLASH.EdgeThickness
	end
	return made
end

local function buildSplash(parent: Instance)
	local gui = Kit.gui("HypeSplash", SPLASH.Order)
	local holder = Kit.frame(gui, SPLASH.Size)
	holder.AnchorPoint = Vector2.new(0.5, 0.5)
	holder.Position = UDim2.fromScale(0.5, SPLASH.Y)
	HudScale.attach(holder)
	splash = Instance.new("CanvasGroup")
	splash.AnchorPoint = Vector2.new(0.5, 0.5)
	splash.Position = UDim2.fromScale(0.5, 0.5)
	splash.Size = UDim2.fromScale(1, 1)
	splash.BackgroundTransparency = 1
	splash.Visible = false
	splash.Interactable = false
	splash.Parent = holder
	splashScale = Instance.new("UIScale")
	splashScale.Parent = splash
	splashLine(0.04, 0.6, SPLASH.TitleSize, SPLASH.TitleColor).Text = SPLASH.Title
	splashLine(0.68, 0.26, SPLASH.SubSize, COLORS.Ink).Text =
		string.format(SPLASH.Sub, GOD.IncomeMult, GOD.Seconds)
	gui.Parent = parent
end

function HypeController.start()
	local gui = player:WaitForChild("PlayerGui")
	buildBar(gui)
	buildGlow(gui)
	buildSplash(gui)
	player:GetAttributeChangedSignal(HYPE.HypeAttribute):Connect(function()
		refresh()
		if not wasGod then
			setFill(attribute(HYPE.HypeAttribute) / HYPE.Max, LOOK.FillSeconds)
		end
	end)
	player:GetAttributeChangedSignal(HYPE.UntilAttribute):Connect(refresh)
	while true do
		refresh()
		task.wait(LOOK.RefreshSeconds)
	end
end

return HypeController
