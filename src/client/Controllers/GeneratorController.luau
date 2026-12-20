--!strict
-- Bubble Generator animation, client only (Bubble Catch part 1). Driven by
-- the server's wave events (via WaveFeed); the server sends only times.
--
--   Idle      Dome and Lid bob gently, the dome glow pulses.
--   Windup    WindupTime before fireAt: the machine shakes harder, the glow
--             ramps up, the Gauge fills, steam bursts from the Nozzle.
--   Fire      per bubble: the Lid (or Dome) kicks up, a light flash, a pop
--             sound (if Config has a sound id).
--   Cooldown  CooldownTime after the last bubble: everything settles back.
--
-- Works on any model that follows the generator contract in
-- Config.Bubbles.Generator. A missing Dome, Lid or Gauge skips that step.
-- Parts are moved locally with BulkMoveTo from their rest CFrames.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Types = require(ReplicatedStorage.Shared.Types)
local Generators = require(script.Parent.Parent.Bubbles.Generators)
local WaveFeed = require(script.Parent.Parent.Bubbles.WaveFeed)

type WaveIncomingPayload = Types.WaveIncomingPayload
type BubbleSpawnedPayload = Types.BubbleSpawnedPayload

type Rig = {
	model: Model,
	parts: { BasePart },
	rest: { CFrame },
	domes: { [number]: boolean }, -- indexes into parts named Dome
	lids: { [number]: boolean }, -- a Lid made of several meshes moves as one
	gauge: BasePart?,
	light: PointLight,
	steam: ParticleEmitter?,
	sound: Sound?,
	wave: WaveIncomingPayload?, -- this generator's coming or firing wave
	steamedFor: number, -- fireAt of the wave whose steam burst has played
	lastFire: number, -- server time of the last bubble fired
}

local CONTRACT = Config.Bubbles.Generator
local FX = Config.Bubbles.GeneratorFx
local TAU = 2 * math.pi

local GeneratorController = {}

local rigs: { [number]: Rig } = {}
local rng = Random.new()

-- Reused every frame for BulkMoveTo.
local moveParts: { BasePart } = {}
local moveCFrames: { CFrame } = {}

local function buildRig(model: Model, id: number)
	local parts: { BasePart } = {}
	local rest: { CFrame } = {}
	local rig: Rig = {
		model = model,
		parts = parts,
		rest = rest,
		domes = {},
		lids = {},
		gauge = nil,
		light = Instance.new("PointLight"),
		steam = nil,
		sound = nil,
		wave = nil,
		steamedFor = -math.huge,
		lastFire = -math.huge,
	}
	for _, item in model:GetDescendants() do
		if item:IsA("BasePart") then
			table.insert(parts, item)
			table.insert(rest, item.CFrame)
			if item.Name == CONTRACT.DomeName then
				rig.domes[#parts] = true
			elseif item.Name == CONTRACT.LidName then
				rig.lids[#parts] = true
			elseif item.Name == CONTRACT.GaugeName then
				rig.gauge = item
			end
		end
	end

	local domeIndex = next(rig.domes)
	local glowHost = if domeIndex then parts[domeIndex] else model.PrimaryPart
	rig.light.Color = FX.GlowColor
	rig.light.Range = FX.GlowRange
	rig.light.Brightness = FX.GlowIdleMin
	rig.light.Shadows = false
	rig.light.Parent = glowHost or model

	local nozzle = model:FindFirstChild(CONTRACT.NozzleName, true)
	if nozzle and nozzle:IsA("Attachment") then
		local steam = Instance.new("ParticleEmitter")
		steam.Name = "Steam"
		steam.Rate = 0
		steam.Color = ColorSequence.new(FX.SteamColor)
		steam.Lifetime = NumberRange.new(FX.SteamLifetime * 0.6, FX.SteamLifetime)
		steam.Speed = NumberRange.new(FX.SteamSpeed * 0.5, FX.SteamSpeed)
		steam.SpreadAngle = Vector2.new(25, 25)
		steam.Transparency = NumberSequence.new(0.2, 1)
		steam.Size = NumberSequence.new(FX.SteamSize * 0.5, FX.SteamSize * 2)
		steam.Parent = nozzle
		rig.steam = steam
	end

	if FX.FireSoundId ~= "" and model.PrimaryPart then
		local sound = Instance.new("Sound")
		sound.Name = "Pop"
		sound.SoundId = FX.FireSoundId
		sound.Volume = FX.FireSoundVolume
		sound.Parent = model.PrimaryPart
		rig.sound = sound
	end

	rigs[id] = rig
	local current = WaveFeed.current()
	if current and current.generatorId == id then
		rig.wave = current
	end
end

local function onWaveIncoming(payload: WaveIncomingPayload)
	for id, rig in rigs do
		if id == payload.generatorId then
			rig.wave = payload
		end
	end
end

local function onBubbleSpawned(payload: BubbleSpawnedPayload)
	local rig = rigs[payload.generatorId]
	if rig == nil then
		return
	end
	-- Only animate shots that are happening now, not a join snapshot.
	if Workspace:GetServerTimeNow() - payload.spawnTime > FX.RecoilTime then
		return
	end
	rig.lastFire = payload.spawnTime
	if rig.sound then
		rig.sound:Play()
	end
end

-- 0..1 levels for the current phase: charge (glow, gauge), shake.
local function phaseLevels(rig: Rig, now: number): (number, number, boolean)
	local wave = rig.wave
	if wave == nil then
		return 0, 0, false
	end
	local windupStart = wave.fireAt - FX.WindupTime
	local lastShot = wave.fireAt + (wave.count - 1) * wave.spacing
	if now < windupStart then
		return 0, 0, false
	elseif now < wave.fireAt then
		local k = (now - windupStart) / FX.WindupTime
		return k, k, true
	elseif now <= lastShot then
		return 1, 0.5, false
	elseif now < lastShot + FX.CooldownTime then
		local c = 1 - (now - lastShot) / FX.CooldownTime
		return c, 0.3 * c * c, false
	end
	return 0, 0, false
end

local function step()
	local now = Workspace:GetServerTimeNow()
	table.clear(moveParts)
	table.clear(moveCFrames)
	local n = 0

	for _, rig in rigs do
		if rig.model.Parent == nil then
			continue
		end
		local charge, shake, windingUp = phaseLevels(rig, now)

		-- Glow: idle pulse, raised by the charge, plus a flash per shot.
		local pulse = 0.5 + 0.5 * math.sin(TAU * now / FX.GlowIdlePeriod)
		local idleGlow = FX.GlowIdleMin + (FX.GlowIdleMax - FX.GlowIdleMin) * pulse
		local sinceFire = now - rig.lastFire
		local flash = if sinceFire >= 0 then math.max(0, 1 - sinceFire / FX.FlashTime) else 0
		rig.light.Brightness = idleGlow
			+ (FX.GlowWindupMax - idleGlow) * charge
			+ FX.FlashBrightness * flash

		if rig.gauge then
			rig.gauge.Color = FX.GaugeEmptyColor:Lerp(FX.GaugeFullColor, charge)
		end

		local steam = rig.steam
		if steam then
			steam.Rate = if windingUp then FX.SteamRate else 0
			local wave = rig.wave
			if windingUp and wave and rig.steamedFor ~= wave.fireAt then
				rig.steamedFor = wave.fireAt
				steam:Emit(FX.SteamBurst)
			end
		end

		-- Pose: shake moves the whole machine; Dome and Lid also bob, and
		-- the Lid (or the Dome, without a Lid) kicks up on each shot.
		local jitter = if shake > 0
			then rng:NextUnitVector() * (FX.ShakeAmplitude * shake)
			else Vector3.zero
		local bob = FX.IdleBobAmplitude * math.sin(TAU * now / FX.IdleBobPeriod)
		local recoil = if sinceFire >= 0 then math.max(0, 1 - sinceFire / FX.RecoilTime) else 0
		local kick = FX.RecoilDistance * math.sin(math.pi * recoil)
		local kicked = if next(rig.lids) ~= nil then rig.lids else rig.domes
		for i, part in rig.parts do
			local lift = 0
			if rig.domes[i] or rig.lids[i] then
				lift = bob
			end
			if kicked[i] then
				lift += kick
			end
			n += 1
			moveParts[n] = part
			moveCFrames[n] = rig.rest[i] + jitter + Vector3.new(0, lift, 0)
		end
	end

	if n > 0 then
		Workspace:BulkMoveTo(moveParts, moveCFrames, Enum.BulkMoveMode.FireCFrameChanged)
	end
end

function GeneratorController.init()
	WaveFeed.WaveIncoming:Connect(onWaveIncoming)
	WaveFeed.BubbleSpawned:Connect(onBubbleSpawned)
end

function GeneratorController.start()
	Generators.observe(buildRig)
	RunService.PreRender:Connect(step)
end

return GeneratorController
