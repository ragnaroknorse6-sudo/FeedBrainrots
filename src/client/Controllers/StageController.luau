--!strict
-- The glow when a creature reaches a new stage, for everyone near. The server
-- stamps the model with the time (GrowthService); the stamp also covers a model
-- that was just swapped for its new stage's one.

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)

local FX = Config.StageFx
local ROAM = Config.Plot.Roam

local StageController = {}

local watches: { [Instance]: RBXScriptConnection } = {}

local function glow(model: Model)
	local at = model:GetAttribute(FX.TimeAttribute)
	local camera = Workspace.CurrentCamera
	if typeof(at) ~= "number" or camera == nil then
		return
	end
	local left = FX.GlowSeconds - (Workspace:GetServerTimeNow() - at)
	local distance = (model:GetPivot().Position - camera.CFrame.Position).Magnitude
	if left <= 0 or distance > FX.Range then
		return
	end
	local highlight = Instance.new("Highlight")
	highlight.FillColor = FX.GlowColor
	highlight.OutlineColor = FX.GlowColor
	highlight.FillTransparency = FX.GlowTransparency
	highlight.OutlineTransparency = FX.GlowTransparency
	highlight.DepthMode = Enum.HighlightDepthMode.Occluded
	highlight.Parent = model
	local info = TweenInfo.new(left, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
	TweenService:Create(highlight, info, { FillTransparency = 1, OutlineTransparency = 1 }):Play()
	task.delay(left, highlight.Destroy, highlight)
end

local function add(instance: Instance)
	if not instance:IsA("Model") or watches[instance] then
		return
	end
	watches[instance] = instance:GetAttributeChangedSignal(FX.TimeAttribute):Connect(function()
		glow(instance)
	end)
	glow(instance)
end

local function remove(instance: Instance)
	local watch = watches[instance]
	if watch then
		watch:Disconnect()
		watches[instance] = nil
	end
end

function StageController.start()
	CollectionService:GetInstanceAddedSignal(ROAM.Tag):Connect(add)
	CollectionService:GetInstanceRemovedSignal(ROAM.Tag):Connect(remove)
	for _, instance in CollectionService:GetTagged(ROAM.Tag) do
		add(instance)
	end
end

return StageController
