--!strict
-- Server events (step 3.4c, client). Reads the EventId, EventEndsAt and
-- NextEventAt attributes on ReplicatedStorage, keeps a countdown label on
-- screen, and plays each event's local visual: Golden Hour gold tint,
-- Snowstorm snow around the camera and a cold tint, Heatwave warm tint and
-- haze, Rainbow Night midnight with a cycling tint. Lighting changes are local
-- and undone when the event ends. (Taco Rain's tacos are real server parts.)

local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)

local EVENTS = Config.Events
local VIS = EVENTS.Visuals
local HUD = EVENTS.Hud
local LABEL_REFRESH = HUD.RefreshSeconds

local EventController = {}

local tint: ColorCorrectionEffect
local snowPart: Part
local snow: ParticleEmitter
local label: TextLabel
local frameConnection: RBXScriptConnection? = nil
local visual: string? = nil
local savedClock: number? = nil
local savedHaze: number? = nil
local tweenInfo = TweenInfo.new(VIS.TweenSeconds)

local function clockText(seconds: number): string
	local s = math.max(0, math.floor(seconds))
	return string.format("%d:%02d", s // 60, s % 60)
end

local function setTint(color: Color3, brightness: number)
	TweenService:Create(tint, tweenInfo, { TintColor = color, Brightness = brightness }):Play()
end

local function atmosphere(): Atmosphere?
	return Lighting:FindFirstChildOfClass("Atmosphere")
end

local function onFrame()
	local camera = Workspace.CurrentCamera
	if visual == "Snowstorm" and camera then
		snowPart.CFrame = CFrame.new(camera.CFrame.Position + Vector3.new(0, VIS.SnowHeight, 0))
	elseif visual == "RainbowNight" then
		local hue = (os.clock() / VIS.RainbowCycleSeconds) % 1
		tint.TintColor = Color3.fromHSV(hue, VIS.RainbowSaturation, 1)
	end
end

local function stopVisual()
	if frameConnection then
		frameConnection:Disconnect()
		frameConnection = nil
	end
	snow.Enabled = false
	setTint(Color3.new(1, 1, 1), 0)
	local air = atmosphere()
	if air and savedHaze then
		TweenService:Create(air, tweenInfo, { Haze = savedHaze }):Play()
	end
	if savedClock then
		Lighting.ClockTime = savedClock
	end
	savedHaze, savedClock = nil, nil
	visual = nil
end

local function startVisual(key: string)
	visual = key
	if key == "GoldenHour" then
		setTint(VIS.GoldenTint, VIS.GoldenBrightness)
	elseif key == "Snowstorm" then
		setTint(VIS.SnowTint, 0)
		snow.Enabled = true
		frameConnection = RunService.RenderStepped:Connect(onFrame)
	elseif key == "Heatwave" then
		setTint(VIS.HeatTint, 0)
		local air = atmosphere()
		if air then
			savedHaze = air.Haze
			TweenService:Create(air, tweenInfo, { Haze = VIS.HeatHaze }):Play()
		end
	elseif key == "RainbowNight" then
		savedClock = Lighting.ClockTime
		Lighting.ClockTime = VIS.RainbowClockTime
		frameConnection = RunService.RenderStepped:Connect(onFrame)
	end
end

local function onEventChanged()
	stopVisual()
	local id = ReplicatedStorage:GetAttribute(EVENTS.IdAttribute)
	local def = if typeof(id) == "string" then EVENTS.Events[id] else nil
	if def and def.visual then
		startVisual(def.visual)
	end
end

local function refreshLabel()
	local t = Workspace:GetServerTimeNow()
	local id = ReplicatedStorage:GetAttribute(EVENTS.IdAttribute)
	local def = if typeof(id) == "string" then EVENTS.Events[id] else nil
	local endsAt = ReplicatedStorage:GetAttribute(EVENTS.EndsAtAttribute)
	local nextAt = ReplicatedStorage:GetAttribute(EVENTS.NextAtAttribute)
	if def and typeof(endsAt) == "number" then
		label.Text = string.format(HUD.LiveText, def.displayName, clockText(endsAt - t))
	elseif typeof(nextAt) == "number" then
		label.Text = string.format(HUD.NextText, clockText(nextAt - t))
	else
		label.Text = ""
	end
end

local function build()
	tint = Instance.new("ColorCorrectionEffect")
	tint.Name = "EventTint"
	tint.Parent = Lighting

	snowPart = Instance.new("Part")
	snowPart.Name = "EventSnow"
	snowPart.Size = VIS.SnowArea
	snowPart.Transparency = 1
	snowPart.Anchored = true
	snowPart.CanCollide, snowPart.CanTouch, snowPart.CanQuery = false, false, false
	snow = Instance.new("ParticleEmitter")
	snow.Rate = VIS.SnowRate
	snow.Color = ColorSequence.new(VIS.SnowColor)
	snow.Speed = VIS.SnowSpeed
	snow.Lifetime = VIS.SnowLifetime
	snow.EmissionDirection = Enum.NormalId.Bottom
	snow.Size = NumberSequence.new(VIS.SnowParticleSize)
	snow.LightEmission = 0.3
	snow.Enabled = false
	snow.Parent = snowPart
	snowPart.Parent = Workspace

	local gui = Instance.new("ScreenGui")
	gui.Name = "EventCountdown"
	gui.ResetOnSpawn = false
	gui.DisplayOrder = HUD.DisplayOrder
	label = Instance.new("TextLabel")
	label.AnchorPoint = Vector2.new(0.5, 0)
	label.Position = HUD.Position
	label.Size = HUD.Size
	label.BackgroundTransparency = 1
	label.TextColor3 = HUD.TextColor
	label.TextStrokeTransparency = 0.3
	label.Font = Enum.Font.FredokaOne
	label.TextScaled = true
	label.Parent = gui
	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

function EventController.start()
	build()
	ReplicatedStorage:GetAttributeChangedSignal(EVENTS.IdAttribute):Connect(onEventChanged)
	onEventChanged()
	task.spawn(function()
		while true do
			refreshLabel()
			task.wait(LABEL_REFRESH)
		end
	end)
end

return EventController
