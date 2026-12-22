--!strict
-- The food combo transform effect (step 2.12a), played for everyone when the
-- server says a creature became a Secret: an expanding ball, a burst of
-- sparkles, rainbow text and a short camera shake for those close by.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)

local FX = Config.Combos

local ComboController = {}

local function shake(position: Vector3)
	local character = Players.LocalPlayer.Character
	local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
	if
		character == nil
		or humanoid == nil
		or (character:GetPivot().Position - position).Magnitude > FX.CameraRange
	then
		return
	end
	local started = os.clock()
	local last = Vector3.zero
	local connection: RBXScriptConnection
	-- Adds only the change since last frame, so other camera offsets survive.
	connection = RunService.PreRender:Connect(function()
		local left = 1 - (os.clock() - started) / FX.ShakeSeconds
		local offset = if left > 0
			then Vector3.new(math.random() - 0.5, math.random() - 0.5, 0) * 2 * FX.ShakeStuds * left
			else Vector3.zero
		humanoid.CameraOffset += offset - last
		last = offset
		if left <= 0 or humanoid.Parent == nil then
			connection:Disconnect()
		end
	end)
end

local function play(position: Vector3)
	local wave = Instance.new("Part")
	wave.Shape = Enum.PartType.Ball
	wave.Anchored = true
	wave.CanCollide, wave.CanQuery, wave.CanTouch = false, false, false
	wave.CastShadow = false
	wave.Material = Enum.Material.Neon
	wave.Color = Config.Rarities.Secret.color
	wave.Transparency = 0.2
	wave.Size = Vector3.one
	wave.Position = position

	local emitter = Instance.new("ParticleEmitter")
	emitter.Texture = Config.CreatureAnimations.SparkleTexture
	emitter.LightEmission = 1
	emitter.Speed = FX.ParticleSpeed
	emitter.SpreadAngle = Vector2.new(180, 180)
	emitter.Rate = 0
	emitter.Parent = wave

	local gui = Instance.new("BillboardGui")
	gui.Size = FX.TextSize
	gui.AlwaysOnTop = true
	gui.MaxDistance = FX.MaxDistance
	gui.StudsOffsetWorldSpace = Vector3.yAxis * FX.TextHeight
	local text = Instance.new("TextLabel")
	text.Size = UDim2.fromScale(1, 1)
	text.BackgroundTransparency = 1
	text.Font = Enum.Font.FredokaOne
	text.TextScaled = true
	text.TextStrokeTransparency = 0
	text.Text = FX.Text
	text.Parent = gui
	gui.Parent = wave
	wave.Parent = Workspace
	emitter:Emit(FX.Particles)

	local quad = TweenInfo.new(FX.WaveSeconds, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	TweenService:Create(wave, quad, { Size = Vector3.one * FX.WaveSize, Transparency = 1 }):Play()
	TweenService:Create(gui, TweenInfo.new(FX.TextSeconds), {
		StudsOffsetWorldSpace = Vector3.yAxis * (FX.TextHeight + FX.TextRise),
	}):Play()
	local hue = RunService.Heartbeat:Connect(function()
		text.TextColor3 = Color3.fromHSV(os.clock() / FX.HueSeconds % 1, 0.7, 1)
	end)
	task.delay(FX.TextSeconds, function()
		hue:Disconnect()
		wave:Destroy()
	end)
	shake(position)
end

function ComboController.start()
	Net.listen("Fx", function(payload: any)
		if payload.kind == FX.FxKind and typeof(payload.position) == "Vector3" then
			play(payload.position)
		end
	end)
end

return ComboController
