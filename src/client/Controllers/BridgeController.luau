--!strict
-- The arched bridges' lanterns light up at night and their bunting sways
-- (client only). Nothing that holds the bridge up moves.

local CollectionService = game:GetService("CollectionService")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local TUNING = require(ReplicatedStorage.Shared.Config).ArchedBridge

local GLOW = TweenInfo.new(TUNING.GlowSeconds, Enum.EasingStyle.Sine)

local BridgeController = {}

local swaying: { [BasePart]: { tween: Tween, rest: CFrame } } = {}
local night = false
local strings = 0

local function isNight(): boolean
	local hour = Lighting.ClockTime
	return hour >= TUNING.NightFrom or hour < TUNING.NightTo
end

local function light(glass: Instance, info: TweenInfo)
	TweenService
		:Create(glass, info, { Color = if night then TUNING.GlassNight else TUNING.GlassDay })
		:Play()
	local lamp = glass:FindFirstChildOfClass("PointLight")
	if lamp then
		TweenService
			:Create(lamp, info, { Brightness = if night then TUNING.LightBrightness else 0 })
			:Play()
	end
end

local function sway(item: Instance)
	local hinge = item:GetAttribute(TUNING.HingeAttribute)
	if not item:IsA("BasePart") or typeof(hinge) ~= "Vector3" or swaying[item] then
		return
	end
	local rest = item.CFrame
	local function leaning(degrees: number): CFrame
		return rest
			* CFrame.new(hinge)
			* CFrame.Angles(math.rad(degrees), 0, 0)
			* CFrame.new(-hinge)
	end
	item.CFrame = leaning(-TUNING.SwayDegrees)
	local tween = TweenService:Create(
		item,
		TweenInfo.new(
			TUNING.SwaySeconds,
			Enum.EasingStyle.Sine,
			Enum.EasingDirection.InOut,
			-1,
			true,
			strings % 2 * TUNING.SwayStagger
		),
		{ CFrame = leaning(TUNING.SwayDegrees) }
	)
	strings += 1
	swaying[item] = { tween = tween, rest = rest }
	tween:Play()
end

local function still(item: Instance)
	local one = swaying[item :: BasePart]
	if one then
		one.tween:Cancel()
		one.tween:Destroy()
		swaying[item :: BasePart] = nil
	end
end

function BridgeController.start()
	night = isNight()
	local instant = TweenInfo.new(0)
	CollectionService:GetInstanceAddedSignal(TUNING.LanternTag):Connect(function(glass)
		light(glass, instant)
	end)
	for _, glass in CollectionService:GetTagged(TUNING.LanternTag) do
		light(glass, instant)
	end
	Lighting:GetPropertyChangedSignal("ClockTime"):Connect(function()
		local now = isNight()
		if now ~= night then
			night = now
			for _, glass in CollectionService:GetTagged(TUNING.LanternTag) do
				light(glass, GLOW)
			end
		end
	end)

	CollectionService:GetInstanceAddedSignal(TUNING.BuntingTag):Connect(sway)
	CollectionService:GetInstanceRemovedSignal(TUNING.BuntingTag):Connect(still)
	for _, item in CollectionService:GetTagged(TUNING.BuntingTag) do
		sway(item)
	end
end

return BridgeController
