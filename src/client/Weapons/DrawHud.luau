--!strict
-- The Sky Bow's crosshair: a frame round the middle with an arrow either side.
-- The arrows slide in over the draw time, gathering speed, and lock with a snap
-- when the draw is full. Shown while aiming, in place of the usual scope ring.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local Config = require(ReplicatedStorage.Shared.Config)
local Crosshair = require(script.Parent.Crosshair)
local HudScale = require(script.Parent.Parent.UI.HudScale)

local HUD = Config.Weapons.DrawHud
local FULL = TweenInfo.new(Config.Weapons.Bow.DrawTime, Enum.EasingStyle.Linear)
local SNAP = TweenInfo.new(HUD.SnapSeconds, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local BURST = TweenInfo.new(HUD.BurstSeconds, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

export type DrawHud = {
	setVisible: (self: DrawHud, visible: boolean) -> (),
	start: (self: DrawHud) -> (),
	stop: (self: DrawHud) -> (),
}

local DrawHud = {}

function DrawHud.new(): DrawHud
	local gui = Instance.new("ScreenGui")
	gui.Name = "DrawHud"
	gui.ResetOnSpawn = false
	gui.ScreenInsets = Enum.ScreenInsets.None -- the true middle, like the crosshair
	gui.Enabled = false

	local holder = Instance.new("Frame")
	holder.Name = "Draw"
	holder.BackgroundTransparency = 1
	holder.AnchorPoint = Vector2.new(0.5, 0.5)
	holder.Position = UDim2.fromScale(0.5, 0.5)
	holder.Size = UDim2.fromOffset(0, 0)
	HudScale.attach(holder, Config.Weapons.ChargeHud.PhoneScale)
	holder.Visible = false
	holder.Parent = gui
	Crosshair.Shown:Connect(function(visible: boolean)
		holder.Visible = visible
	end)

	local function picture(name: string, image: string, size: Vector2): ImageLabel
		local label = Instance.new("ImageLabel")
		label.Name = name
		label.BackgroundTransparency = 1
		label.AnchorPoint = Vector2.new(0.5, 0.5)
		label.Size = UDim2.fromOffset(size.X, size.Y)
		label.Image = image
		label.Parent = holder
		return label
	end
	local function scaleOf(label: ImageLabel): UIScale
		local scale = Instance.new("UIScale")
		scale.Parent = label
		return scale
	end
	local frame = picture("Frame", HUD.Frame, HUD.FrameSize)
	local burst = picture("Burst", HUD.Frame, HUD.FrameSize)
	burst.ImageColor3 = HUD.LockColor
	burst.ImageTransparency = 1
	local arrows: { ImageLabel } = {}
	for index, name in { "Left", "Right" } do
		arrows[index] = picture(name, HUD.Arrow, HUD.ArrowSize)
		arrows[index].Rotation = if index == 1 then 0 else 180
	end
	local frameScale = scaleOf(frame)
	local burstScale = scaleOf(burst)
	local arrowScales = { scaleOf(arrows[1]), scaleOf(arrows[2]) }

	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")

	local power = Instance.new("NumberValue")
	local tween = TweenService:Create(power, FULL, { Value = 1 })
	-- How far the arrows are pushed past their resting place.
	local bite = Instance.new("NumberValue")
	local snaps = {
		TweenService:Create(bite, SNAP, { Value = 0 }),
		TweenService:Create(frameScale, SNAP, { Scale = 1 }),
		TweenService:Create(arrowScales[1], SNAP, { Scale = 1 }),
		TweenService:Create(arrowScales[2], SNAP, { Scale = 1 }),
		TweenService:Create(burstScale, BURST, { Scale = HUD.BurstScale }),
		TweenService:Create(burst, BURST, { ImageTransparency = 1 }),
	}
	local locked = false
	local function draw()
		local out = HUD.ArrowAt + (1 - power.Value ^ 2) * HUD.Travel - bite.Value
		arrows[1].Position = UDim2.fromOffset(-out, 0)
		arrows[2].Position = UDim2.fromOffset(out, 0)
		local full = power.Value >= 1
		if full == locked then
			return
		end
		locked = full
		local color = if full then HUD.LockColor else HUD.Color
		frame.ImageColor3 = color
		for _, arrow in arrows do
			arrow.ImageColor3 = color
		end
		if full then
			bite.Value = HUD.Bite
			frameScale.Scale = HUD.Squeeze
			for _, scale in arrowScales do
				scale.Scale = HUD.ArrowPop
			end
			burstScale.Scale = 1
			burst.ImageTransparency = 0
			for _, snap in snaps do
				snap:Play()
			end
		end
	end
	power.Changed:Connect(draw)
	bite.Changed:Connect(draw)
	draw()

	local function stop()
		tween:Cancel()
		for _, snap in snaps do
			snap:Cancel()
		end
		bite.Value = 0
		frameScale.Scale = 1
		for _, scale in arrowScales do
			scale.Scale = 1
		end
		burst.ImageTransparency = 1
		power.Value = 0
		draw()
	end

	return {
		setVisible = function(_self: DrawHud, visible: boolean)
			gui.Enabled = visible
		end,
		start = function(_self: DrawHud)
			stop()
			tween:Play()
		end,
		stop = function(_self: DrawHud)
			stop()
		end,
	}
end

return DrawHud
