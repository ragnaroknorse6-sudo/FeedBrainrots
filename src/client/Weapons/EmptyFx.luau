--!strict
-- The GILL-O-WATT running dry: it chokes, shudders, sags, its glow goes dark
-- and its sacs deflate, then swell back while it recharges. Seen by the holder
-- only; nothing here is replicated.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")

local Config = require(ReplicatedStorage.Shared.Config)

local FX = Config.Weapons.EmptyFx

local EmptyFx = {}

local player: AudioPlayer? = nil
local tweens: { Tween } = {}
local timers: { thread } = {}
local restores: { () -> () } = {}

local function choke()
	if Config.Sounds.Choke == "rbxassetid://0" then
		return
	end
	local audio = player
	if audio == nil then
		local output = Instance.new("AudioDeviceOutput")
		output.Parent = SoundService
		local made = Instance.new("AudioPlayer")
		made.Asset = Config.Sounds.Choke
		made.Volume = FX.ChokeVolume
		made.Parent = SoundService
		local wire = Instance.new("Wire")
		wire.SourceInstance = made
		wire.TargetInstance = output
		wire.Parent = made
		player = made
		audio = made
	end
	assert(audio, "no choke player")
	audio.TimePosition = 0
	audio:Play()
end

local function tween(object: Instance, info: TweenInfo, goal: { [string]: any })
	local made = TweenService:Create(object, info, goal)
	table.insert(tweens, made)
	made:Play()
end

local function later(delay: number, object: Instance, info: TweenInfo, goal: { [string]: any })
	table.insert(
		timers,
		task.delay(delay, function()
			tween(object, info, goal)
		end)
	)
end

-- Puts the weapon back as it was, at once.
function EmptyFx.stop()
	for _, timer in timers do
		if coroutine.status(timer) == "suspended" then
			task.cancel(timer)
		end
	end
	table.clear(timers)
	for _, running in tweens do
		running:Cancel()
	end
	table.clear(tweens)
	for _, restore in restores do
		restore()
	end
	table.clear(restores)
end

-- Plays the choke and drains `tool`, which fills again over `seconds`.
function EmptyFx.play(tool: Tool, hand: Instance?, seconds: number)
	EmptyFx.stop()
	choke()

	local drain = TweenInfo.new(FX.DeflateTime, Enum.EasingStyle.Quad)
	local fillTime = math.max(seconds - FX.DeflateTime, FX.DeflateTime)
	local swell = TweenInfo.new(fillTime, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
	-- Drains now and swells back before the tank is full.
	local function cycle(object: Instance, property: string, drained: any)
		local full = (object :: any)[property]
		tween(object, drain, { [property] = drained })
		later(FX.DeflateTime, object, swell, { [property] = full })
		table.insert(restores, function()
			(object :: any)[property] = full
		end)
	end

	for _, name in FX.GlowParts do
		local part = tool:FindFirstChild(name)
		if part and part:IsA("BasePart") then
			cycle(part, "Color", FX.DimColor)
		end
	end
	for _, name in FX.SacParts do
		local part = tool:FindFirstChild(name)
		if part and part:IsA("BasePart") then
			cycle(part, "Size", part.Size * FX.SacScale)
		end
	end

	local grip = if hand then hand:FindFirstChild("RightGrip") else nil
	if grip and grip:IsA("Weld") then
		local held = tool.Grip
		local shake = TweenInfo.new(
			FX.ShakeTime,
			Enum.EasingStyle.Sine,
			Enum.EasingDirection.InOut,
			FX.Shakes,
			true
		)
		local sag = held * CFrame.Angles(math.rad(FX.Droop), 0, 0) -- muzzle down
		-- The swings end where they began, so both ends are sagged.
		grip.C1 = sag * CFrame.Angles(0, 0, math.rad(-FX.ShakeDegrees))
		tween(grip, shake, { C1 = sag * CFrame.Angles(0, 0, math.rad(FX.ShakeDegrees)) })
		local lift = TweenInfo.new(FX.DeflateTime, Enum.EasingStyle.Back)
		later(math.max(seconds - FX.DeflateTime, 0), grip, lift, { C1 = held })
		table.insert(restores, function()
			grip.C1 = held
		end)
	end
end

return EmptyFx
