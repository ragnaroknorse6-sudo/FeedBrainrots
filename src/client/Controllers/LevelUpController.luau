--!strict
-- The level-up effect (step 2.7b): a label that floats up from the creature
-- that grew, confetti and a small camera shake (4.6b). The server sends a LevelUp Fx to the owner only; the size change
-- itself is RoamController's, on every client.

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local ButtonFx = require(script.Parent.Parent.UI.ButtonFx)
local CameraShake = require(script.Parent.Parent.Effects.CameraShake)
local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)

local FX = Config.LevelUp
local ROAM = Config.Plot.Roam

local LevelUpController = {}

local function creatureModel(uid: string): Model?
	for _, instance in CollectionService:GetTagged(ROAM.Tag) do
		if instance:IsA("Model") and instance:GetAttribute("Uid") == uid then
			return instance
		end
	end
	return nil
end

-- One burst per colour.
local function confetti(anchor: BasePart)
	for _, color in FX.Confetti.Colors do
		local emitter = Instance.new("ParticleEmitter")
		emitter.Texture = FX.Confetti.Texture
		emitter.Color = ColorSequence.new(color)
		emitter.Size = NumberSequence.new(FX.Confetti.Size)
		emitter.Speed = FX.Confetti.Speed
		emitter.SpreadAngle = FX.Confetti.Spread
		emitter.Acceleration = Vector3.yAxis * -FX.Confetti.Gravity
		emitter.Drag = FX.Confetti.Drag
		emitter.Rotation = NumberRange.new(0, 360)
		emitter.RotSpeed = FX.Confetti.RotSpeed
		emitter.Lifetime = FX.Confetti.Lifetime
		emitter.LightInfluence = 0
		emitter.Rate = 0
		emitter.Parent = anchor
		emitter:Emit(FX.Confetti.CountPerColor)
	end
end

-- `stage` is the name of the stage this level reached, if it is a new one.
local function show(model: Model, level: number, isMax: boolean, stage: string?)
	local box, size = model:GetBoundingBox()
	local anchor = Instance.new("Part")
	anchor.Anchored = true
	anchor.CanCollide = false
	anchor.CanQuery = false
	anchor.CanTouch = false
	anchor.Transparency = 1
	anchor.Size = Vector3.one
	anchor.Position = box.Position + Vector3.yAxis * (size.Y / 2 + FX.LabelHeightStuds)
	anchor.Parent = workspace

	local gui = Instance.new("BillboardGui")
	gui.Size = FX.LabelSize
	gui.AlwaysOnTop = true
	gui.MaxDistance = FX.LabelMaxDistance
	gui.Parent = anchor

	local text = Instance.new("TextLabel")
	text.Size = UDim2.fromScale(1, 1)
	text.BackgroundTransparency = 1
	text.Font = Enum.Font.FredokaOne
	text.TextScaled = true
	text.TextColor3 = FX.LabelColor
	text.TextStrokeColor3 = FX.LabelStroke
	text.TextStrokeTransparency = 0
	text.Text = if stage
		then string.format(Config.StageFx.LabelText, stage:upper())
		elseif isMax then FX.MaxLabelText
		else string.format(FX.LabelText, level)
	text.Parent = gui

	confetti(anchor)
	CameraShake.at(anchor.Position, FX.ShakeRange, FX.ShakeSeconds, FX.ShakeStuds)

	local info = TweenInfo.new(FX.LabelSeconds, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	TweenService
		:Create(anchor, info, { Position = anchor.Position + Vector3.yAxis * FX.LabelRiseStuds })
		:Play()
	-- Stays readable, then fades.
	local fade = TweenInfo.new(FX.LabelSeconds, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
	TweenService:Create(text, fade, { TextTransparency = 1, TextStrokeTransparency = 1 }):Play()
	ButtonFx.pop(text)
	task.delay(FX.LabelSeconds, anchor.Destroy, anchor)
end

local function onFx(payload: any)
	if payload.kind ~= FX.FxKind or typeof(payload.uid) ~= "string" then
		return
	end
	local model = creatureModel(payload.uid)
	if model and typeof(payload.level) == "number" then
		local stage = if typeof(payload.stage) == "string" then payload.stage else nil
		show(model, payload.level, payload.max == true, stage)
	end
end

function LevelUpController.start()
	Net.listen("Fx", onFx)
end

return LevelUpController
