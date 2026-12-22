--!strict
-- Applies the sound and graphics settings (step 4.7a) to everything on this
-- client, including what is created later. With default settings it does no work.
--
-- Particles: a Lifetime of 0 stops both steady emitters and :Emit bursts, so no
-- effect needs its own check. Sounds: a muted SoundGroup for old Sounds, because
-- some set their Volume as they play; AudioPlayers get a Volume of 0.
-- What an instance had before is kept in an attribute on it.

local CollectionService = game:GetService("CollectionService")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Types = require(ReplicatedStorage.Shared.Types)

local MUSIC_TAG = Config.Settings.MusicTag
local LIFETIME = "SettingsLifetime"
local VOLUME = "SettingsVolume"
local NO_LIFETIME = NumberRange.new(0)
local ROOTS: { Instance } = { Workspace, SoundService }

local SettingsEffects = {}

local muted: SoundGroup
local current: Types.Settings? = nil
local connections: { RBXScriptConnection } = {}
local shadowsBefore: boolean? = nil -- while low graphics is on

local function applyParticles(emitter: ParticleEmitter, off: boolean)
	local before = emitter:GetAttribute(LIFETIME)
	if off and before == nil then
		emitter:SetAttribute(LIFETIME, emitter.Lifetime)
		emitter.Lifetime = NO_LIFETIME
		emitter:Clear()
	elseif not off and typeof(before) == "NumberRange" then
		emitter.Lifetime = before
		emitter:SetAttribute(LIFETIME, nil)
	end
end

local function applySound(sound: Sound, off: boolean)
	if off and sound.SoundGroup == nil then
		sound.SoundGroup = muted
	elseif not off and sound.SoundGroup == muted then
		sound.SoundGroup = nil
	end
end

local function applyPlayer(player: AudioPlayer, off: boolean)
	local before = player:GetAttribute(VOLUME)
	if off and before == nil then
		player:SetAttribute(VOLUME, player.Volume)
		player.Volume = 0
	elseif not off and typeof(before) == "number" then
		player.Volume = before
		player:SetAttribute(VOLUME, nil)
	end
end

local function applyTo(item: Instance)
	local settings = current
	if settings == nil then
		return
	end
	if item:IsA("ParticleEmitter") then
		applyParticles(item, settings.lowGraphics)
	elseif item:IsA("Sound") or item:IsA("AudioPlayer") then
		local on = if CollectionService:HasTag(item, MUSIC_TAG)
			then settings.music
			else settings.sfx
		if item:IsA("Sound") then
			applySound(item, not on)
		else
			applyPlayer(item :: AudioPlayer, not on)
		end
	end
end

local function isDefault(settings: Types.Settings): boolean
	return settings.music and settings.sfx and not settings.lowGraphics
end

function SettingsEffects.apply(settings: Types.Settings)
	local before = current
	if
		before
		and before.music == settings.music
		and before.sfx == settings.sfx
		and before.lowGraphics == settings.lowGraphics
	then
		return
	end
	current = settings
	if isDefault(settings) and (before == nil or isDefault(before)) then
		return
	end
	-- Watch for new instances only while something is turned off.
	if isDefault(settings) then
		for _, connection in connections do
			connection:Disconnect()
		end
		table.clear(connections)
	elseif #connections == 0 then
		for _, root in ROOTS do
			table.insert(connections, root.DescendantAdded:Connect(applyTo))
		end
	end
	-- Low graphics: no shadows either (7.3d).
	if settings.lowGraphics and shadowsBefore == nil then
		shadowsBefore = Lighting.GlobalShadows
		Lighting.GlobalShadows = false
	elseif not settings.lowGraphics and shadowsBefore ~= nil then
		Lighting.GlobalShadows = shadowsBefore
		shadowsBefore = nil
	end
	for _, root in ROOTS do
		for _, item in root:GetDescendants() do
			applyTo(item)
		end
	end
end

function SettingsEffects.init()
	muted = Instance.new("SoundGroup")
	muted.Name = "MutedBySettings"
	muted.Volume = 0
	muted.Parent = SoundService
end

return SettingsEffects
