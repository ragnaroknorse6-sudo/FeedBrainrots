--!strict
-- One 2D AudioPlayer per UI sound name (Config.Sounds). Names whose id is
-- still the "rbxassetid://0" placeholder play nothing.

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")

local Config = require(ReplicatedStorage.Shared.Config)

local PLACEHOLDER = "rbxassetid://0"

local UiSound = {}

local output: AudioDeviceOutput? = nil
local players: { [string]: AudioPlayer } = {}

local function getPlayer(name: string): AudioPlayer?
	local cached = players[name]
	if cached then
		return cached
	end
	local id = Config.Sounds[name]
	if id == nil or id == PLACEHOLDER then
		return nil
	end
	if output == nil then
		local made = Instance.new("AudioDeviceOutput")
		made.Name = "UiAudioOutput"
		made.Parent = SoundService
		output = made
	end
	local player = Instance.new("AudioPlayer")
	player.Name = "Ui_" .. name
	player.AssetId = id
	player.Volume = Config.SoundVolumes[name] or Config.SoundVolumes.Default
	player.Parent = SoundService
	local wire = Instance.new("Wire")
	wire.SourceInstance = player
	wire.TargetInstance = output
	wire.Parent = player
	players[name] = player
	return player
end

-- `speed` above 1 also raises the pitch.
function UiSound.play(name: string?, speed: number?)
	if name == nil then
		return
	end
	local player = getPlayer(name)
	if player then
		player.PlaybackSpeed = speed or 1
		player.TimePosition = 0
		player:Play()
	end
end

-- Plays until stop(name). `tag`: which volume setting it follows, if not SFX.
function UiSound.loop(name: string, tag: string?)
	local player = getPlayer(name)
	if player then
		if tag then
			CollectionService:AddTag(player, tag)
		end
		player.Looping = true
		player.TimePosition = 0
		player:Play()
	end
end

function UiSound.stop(name: string)
	local player = players[name]
	if player then
		player:Stop()
	end
end

return UiSound
