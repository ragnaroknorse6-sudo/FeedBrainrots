--!strict
-- Server events (step 3.4c, client). Reads the EventId, EventEndsAt and
-- NextEventAt attributes on ReplicatedStorage, keeps a countdown label on
-- screen, and plays each event's local visual: Golden Hour gold tint,
-- Rainstorm rain and grey air, Snowstorm snow around the camera and a cold tint, Heatwave warm tint and
-- haze, Rainbow Night midnight with a cycling tint, Bubble Party confetti. Lighting changes are local
-- and undone when the event ends.

local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Goal = require(script.Parent.Parent.UI.Goal)

local EVENTS = Config.Events
local VIS = EVENTS.Visuals
local HUD = EVENTS.Hud
local LABEL_REFRESH = HUD.RefreshSeconds

local EventController = {}

local tint: ColorCorrectionEffect
local snowPart: Part
local snow: ParticleEmitter
local rain: ParticleEmitter
local confetti: { ParticleEmitter } = {}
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
	if (visual == "Snowstorm" or visual == "BubbleParty" or visual == "Rainstorm") and camera then
		local height = if visual == "BubbleParty" then VIS.PartyHeight else VIS.SnowHeight
		snowPart.CFrame = CFrame.new(camera.CFrame.Position + Vector3.yAxis * height)
	end
	if visual == "BubbleParty" then
		local hue = (os.clock() / VIS.PartyCycleSeconds) % 1
		tint.TintColor = Color3.fromHSV(hue, VIS.PartySaturation, 1)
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
	rain.Enabled = false
	for _, emitter in confetti do
		emitter.Enabled = false
	end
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

local function setHaze(haze: number)
	local air = atmosphere()
	if air then
		savedHaze = air.Haze
		TweenService:Create(air, tweenInfo, { Haze = haze }):Play()
	end
end

local function startVisual(key: string)
	visual = key
	if key == "GoldenHour" then
		setTint(VIS.GoldenTint, VIS.GoldenBrightness)
	elseif key == "Snowstorm" then
		setTint(VIS.SnowTint, 0)
		snow.Enabled = true
		frameConnection = RunService.RenderStepped:Connect(onFrame)
	elseif key == "BubbleParty" then
		for _, emitter in confetti do
			emitter.Enabled = true
		end
		frameConnection = RunService.RenderStepped:Connect(onFrame)
	elseif key == "Heatwave" then
		setTint(VIS.HeatTint, 0)
		setHaze(VIS.HeatHaze)
	elseif key == "Rainstorm" then
		setTint(VIS.RainTint, VIS.RainBrightness)
		setHaze(VIS.RainHaze)
		rain.Enabled = true
		frameConnection = RunService.RenderStepped:Connect(onFrame)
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

-- A running event shows in the goal pill; the next one is in the menu.
local function refreshGoal()
	local id = ReplicatedStorage:GetAttribute(EVENTS.IdAttribute)
	local def = if typeof(id) == "string" then EVENTS.Events[id] else nil
	local endsAt = ReplicatedStorage:GetAttribute(EVENTS.EndsAtAttribute)
	if def and typeof(endsAt) == "number" then
		local left = clockText(endsAt - Workspace:GetServerTimeNow())
		Goal.set(
			"Event",
			{ icon = "star", text = string.format(HUD.LiveText, def.displayName, left) }
		)
	else
		Goal.set("Event", nil)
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
	rain = Instance.new("ParticleEmitter")
	rain.Name = "Rain"
	rain.Rate = VIS.RainRate
	rain.Color = ColorSequence.new(VIS.RainColor)
	rain.Speed = VIS.RainSpeed
	rain.Lifetime = VIS.RainLifetime
	rain.EmissionDirection = Enum.NormalId.Bottom
	rain.Orientation = Enum.ParticleOrientation.VelocityParallel
	rain.Size = NumberSequence.new(VIS.RainSize)
	rain.Squash = NumberSequence.new(VIS.RainSquash)
	rain.LightEmission = 0.4
	rain.Enabled = false
	rain.Parent = snowPart
	for _, color in VIS.PartyColors do
		local emitter = Instance.new("ParticleEmitter")
		emitter.Name = "Confetti"
		emitter.Rate = VIS.PartyRate / #VIS.PartyColors
		emitter.Color = ColorSequence.new(color)
		emitter.Speed = VIS.PartySpeed
		emitter.Lifetime = VIS.PartyLifetime
		emitter.EmissionDirection = Enum.NormalId.Bottom
		emitter.Size = NumberSequence.new(VIS.PartySize)
		emitter.Rotation = NumberRange.new(0, 360)
		emitter.RotSpeed = NumberRange.new(-180, 180)
		emitter.Enabled = false
		emitter.Parent = snowPart
		table.insert(confetti, emitter)
	end
	snowPart.Parent = Workspace
end

function EventController.start()
	build()
	ReplicatedStorage:GetAttributeChangedSignal(EVENTS.IdAttribute):Connect(onEventChanged)
	onEventChanged()
	task.spawn(function()
		while true do
			refreshGoal()
			task.wait(LABEL_REFRESH)
		end
	end)
end

return EventController
