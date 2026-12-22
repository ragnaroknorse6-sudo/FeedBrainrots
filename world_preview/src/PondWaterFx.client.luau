--!strict
-- Your own character in the current, and splashes where things hit the water.

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local PondWater = require(ReplicatedStorage:WaitForChild("PondWater"))
PondWater.load()
local TUNING = PondWater.Tuning

type Splash = { part: Part, drops: ParticleEmitter, sound: Sound }

local pool: { Splash } = {}
local nextSplash = 1
for index = 1, TUNING.SplashPool do
	local part = Instance.new("Part")
	part.Name = "Splash"
	part.Anchored = true
	part.CanCollide, part.CanTouch, part.CanQuery = false, false, false
	part.Transparency = 1
	part.Size = Vector3.new(3, 0.2, 3)
	local drops = Instance.new("ParticleEmitter")
	drops.Enabled = false
	drops.Texture = "rbxasset://textures/particles/smoke_main.dds"
	drops.Color = ColorSequence.new(Color3.fromRGB(225, 243, 250))
	drops.LightInfluence = 1
	drops.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.5),
		NumberSequenceKeypoint.new(1, 1.4),
	})
	drops.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.25),
		NumberSequenceKeypoint.new(1, 1),
	})
	drops.Lifetime = NumberRange.new(0.5, 1)
	drops.SpreadAngle = Vector2.new(35, 35)
	drops.Acceleration = Vector3.new(0, -45, 0)
	drops.Parent = part
	local sound = Instance.new("Sound")
	sound.SoundId = "rbxasset://sounds/impact_water.mp3"
	sound.RollOffMaxDistance = 150
	sound.Parent = part
	part.Parent = Workspace
	pool[index] = { part = part, drops = drops, sound = sound }
end

local function splash(at: Vector3, speed: number)
	local item = pool[nextSplash]
	nextSplash = nextSplash % #pool + 1
	local power = math.clamp(speed / TUNING.SplashFull, 0.15, 1)
	item.part.Position = at
	item.drops.Speed = NumberRange.new(10 * power + 4, 30 * power + 6)
	item.drops:Emit(math.ceil(TUNING.SplashDrops * power))
	item.sound.Volume = power
	item.sound.PlaybackSpeed = 1.3 - 0.5 * power
	item.sound:Play()
end

local lastY: { [BasePart]: number } = {}

local function watch(part: BasePart)
	local at = part.Position
	local before = lastY[part]
	lastY[part] = at.Y
	local pond = PondWater.find(at)
	if pond == nil then
		return
	end
	local level = pond.centre.Y
	local fall = -part.AssemblyLinearVelocity.Y
	if before and before > level and at.Y <= level and fall > TUNING.SplashSpeed then
		splash(Vector3.new(at.X, level, at.Z), fall)
	end
end

local function track(item: Instance)
	if item:IsA("BasePart") then
		lastY[item] = item.Position.Y
	end
end
CollectionService:GetInstanceAddedSignal(PondWater.Tag):Connect(track)
CollectionService:GetInstanceRemovedSignal(PondWater.Tag):Connect(function(item: Instance)
	lastY[item :: BasePart] = nil
end)
for _, item in CollectionService:GetTagged(PondWater.Tag) do
	track(item)
end

local player = Players.LocalPlayer
player.CharacterRemoving:Connect(function(character: Model)
	local root = character:FindFirstChild("HumanoidRootPart")
	if root then
		lastY[root :: BasePart] = nil
	end
end)

RunService.PreSimulation:Connect(function(dt: number)
	local character = player.Character
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
	if root and root:IsA("BasePart") and humanoid then
		if lastY[root] == nil then
			lastY[root] = root.Position.Y
		end
		if humanoid:GetState() == Enum.HumanoidStateType.Swimming then
			local flow = PondWater.flow(root.Position)
			root:ApplyImpulse(flow * root.AssemblyMass * TUNING.SwimmerPush * dt)
		end
	end
	for part in lastY do
		watch(part)
	end
end)
