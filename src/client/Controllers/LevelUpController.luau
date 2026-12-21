--!strict
-- The level-up effect (step 2.7b): a label that floats up from the creature
-- that grew. The server sends a LevelUp Fx to the owner only; the size change
-- itself is the server's Model:ScaleTo, seen by everyone.

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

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

local function show(model: Model, level: number, isMax: boolean)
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
	text.Text = if isMax then FX.MaxLabelText else string.format(FX.LabelText, level)
	text.Parent = gui

	local info = TweenInfo.new(FX.LabelSeconds, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	TweenService
		:Create(anchor, info, { Position = anchor.Position + Vector3.yAxis * FX.LabelRiseStuds })
		:Play()
	TweenService:Create(text, info, { TextTransparency = 1, TextStrokeTransparency = 1 }):Play()
	task.delay(FX.LabelSeconds, anchor.Destroy, anchor)
end

local function onFx(payload: any)
	if payload.kind ~= FX.FxKind or typeof(payload.uid) ~= "string" then
		return
	end
	local model = creatureModel(payload.uid)
	if model and typeof(payload.level) == "number" then
		show(model, payload.level, payload.max == true)
	end
end

function LevelUpController.start()
	Net.listen("Fx", onFx)
end

return LevelUpController
