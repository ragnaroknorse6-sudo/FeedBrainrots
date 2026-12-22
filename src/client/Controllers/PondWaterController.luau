--!strict
-- Your own character in the ponds' current, and splashes where you or loose
-- things hit the water (client only).

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local PondWater = require(ReplicatedStorage.Shared.Util.PondWater)

local TUNING = require(ReplicatedStorage.Shared.Config).PondWater
local SPLASH = TUNING.Splash

type Splash = { part: Part, drops: ParticleEmitter, sound: Sound }

local PondWaterController = {}

local player = Players.LocalPlayer
local pool: { Splash } = {}
local nextSplash = 0
local lastY: { [BasePart]: number } = {}
local rootNow: BasePart? = nil

local function makeSplash(): Splash
	local part = Instance.new("Part")
	part.Name = "PondSplash"
	part.Anchored = true
	part.CanCollide, part.CanTouch, part.CanQuery = false, false, false
	part.Transparency = 1
	part.Size = Vector3.new(3, 0.2, 3)

	local drops = Instance.new("ParticleEmitter")
	drops.Enabled = false
	drops.Texture = SPLASH.Texture
	drops.Color = ColorSequence.new(SPLASH.Color)
	drops.LightInfluence = 1
	drops.Size = NumberSequence.new(0.5, 1.4)
	drops.Transparency = NumberSequence.new(0.25, 1)
	drops.Lifetime = NumberRange.new(0.5, 1)
	drops.SpreadAngle = Vector2.new(35, 35)
	drops.Acceleration = Vector3.new(0, -SPLASH.Gravity, 0)
	drops.Parent = part

	local sound = Instance.new("Sound")
	sound.SoundId = SPLASH.Sound
	sound.RollOffMaxDistance = SPLASH.Range
	sound.Parent = part

	part.Parent = Workspace
	return { part = part, drops = drops, sound = sound }
end

local function splash(at: Vector3, speed: number)
	nextSplash = nextSplash % #pool + 1
	local one = pool[nextSplash]
	local power = math.clamp(speed / SPLASH.Full, SPLASH.LeastPower, 1)
	one.part.Position = at
	one.drops.Speed = NumberRange.new(
		SPLASH.SpeedLow.Min + SPLASH.SpeedAdd.Min * power,
		SPLASH.SpeedLow.Max + SPLASH.SpeedAdd.Max * power
	)
	one.drops:Emit(math.ceil(SPLASH.Drops * power))
	one.sound.Volume = power
	one.sound.PlaybackSpeed = 1.3 - 0.5 * power
	one.sound:Play()
end

local function watch(part: BasePart, before: number)
	local at = part.Position
	lastY[part] = at.Y
	local fall = -part.AssemblyLinearVelocity.Y
	if fall < SPLASH.Speed then
		return
	end
	local pond = PondWater.find(at)
	if pond and before > pond.centre.Y and at.Y <= pond.centre.Y then
		splash(Vector3.new(at.X, pond.centre.Y, at.Z), fall)
	end
end

local function step(dt: number)
	local character = player.Character
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	if root ~= rootNow then
		if rootNow then
			lastY[rootNow] = nil
		end
		rootNow = root :: BasePart?
		if rootNow then
			lastY[rootNow] = rootNow.Position.Y
		end
	end
	local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
	if rootNow and humanoid and humanoid:GetState() == Enum.HumanoidStateType.Swimming then
		local flow = PondWater.flow(rootNow.Position)
		rootNow:ApplyImpulse(flow * rootNow.AssemblyMass * TUNING.SwimmerPush * dt)
	end
	for part, before in lastY do
		watch(part, before)
	end
end

local function track(item: Instance)
	if item:IsA("BasePart") then
		lastY[item] = item.Position.Y
	end
end

function PondWaterController.start()
	-- The folder may still be on its way in.
	if not game:IsLoaded() then
		game.Loaded:Wait()
	end
	if not PondWater.load() then
		return
	end
	for index = 1, SPLASH.Pool do
		pool[index] = makeSplash()
	end
	CollectionService:GetInstanceAddedSignal(TUNING.Tag):Connect(track)
	CollectionService:GetInstanceRemovedSignal(TUNING.Tag):Connect(function(item: Instance)
		lastY[item :: BasePart] = nil
	end)
	for _, item in CollectionService:GetTagged(TUNING.Tag) do
		track(item)
	end
	RunService.PreSimulation:Connect(step)
end

return PondWaterController
