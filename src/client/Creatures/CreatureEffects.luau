--!strict
-- Orb glow, sparkles and clip sounds for one animated creature.
--
-- Attachments under a Bone stay at the bind pose, so the glow lives on
-- attachments of the root part that update() moves to the animated bone.
-- Everything made here goes in the trove passed to new().

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Trove = require(ReplicatedStorage.Shared.Util.Trove)
local Types = require(ReplicatedStorage.Shared.Types)

local ANIMATIONS = Config.CreatureAnimations
local TAU = 2 * math.pi

type Follower = {
	bone: Bone,
	attachment: Attachment,
	light: PointLight,
	sparkle: ParticleEmitter,
	def: Types.OrbEffect,
}

export type Effects = {
	root: BasePart,
	followers: { Follower },
	sounds: { [string]: AudioPlayer }, -- clip name -> player
	playing: AudioPlayer?,
}

local CreatureEffects = {}

local function makeFollower(
	trove: Trove.Trove,
	root: BasePart,
	bone: Bone,
	def: Types.OrbEffect
): Follower
	local attachment = Instance.new("Attachment")
	attachment.Name = `{def.bone}Effect`
	attachment.Parent = root
	attachment.WorldCFrame = bone.TransformedWorldCFrame
	trove:Add(attachment)

	local light = Instance.new("PointLight")
	light.Color = def.color
	light.Brightness = def.brightness
	light.Range = def.range
	light.Shadows = false
	light.Parent = attachment

	local sparkle = Instance.new("ParticleEmitter")
	sparkle.Texture = ANIMATIONS.SparkleTexture
	sparkle.Color = ColorSequence.new(def.color)
	sparkle.LightEmission = 1
	sparkle.Lifetime = ANIMATIONS.SparkleLifetime
	sparkle.Speed = ANIMATIONS.SparkleSpeed
	sparkle.Size = ANIMATIONS.SparkleSize
	sparkle.SpreadAngle = Vector2.new(180, 180)
	sparkle.Rate = def.sparkleRate
	sparkle.Parent = attachment

	return { bone = bone, attachment = attachment, light = light, sparkle = sparkle, def = def }
end

local function makeSounds(
	trove: Trove.Trove,
	root: BasePart,
	set: Types.AnimationSet
): { [string]: AudioPlayer }
	local sounds: { [string]: AudioPlayer } = {}
	local emitter: AudioEmitter? = nil
	for clipName, clip in set.clips do
		local assetId = if clip.sound then Config.Sounds[clip.sound] else nil
		if assetId == nil or assetId == ANIMATIONS.MissingId then
			continue
		end
		if emitter == nil then
			local created = Instance.new("AudioEmitter")
			created.Parent = root
			trove:Add(created)
			emitter = created
		end

		local player = Instance.new("AudioPlayer")
		player.Asset = assetId
		player.Looping = clip.looped
		player.Volume = ANIMATIONS.SoundVolume
		player.Parent = root
		trove:Add(player)

		local wire = Instance.new("Wire")
		wire.SourceInstance = player
		wire.TargetInstance = emitter
		wire.Parent = player
		sounds[clipName] = player
	end
	return sounds
end

function CreatureEffects.new(
	trove: Trove.Trove,
	model: Model,
	root: BasePart,
	set: Types.AnimationSet
): Effects
	local followers: { Follower } = {}
	for _, def in set.orbs do
		local bone = model:FindFirstChild(def.bone, true)
		if bone and bone:IsA("Bone") then
			table.insert(followers, makeFollower(trove, root, bone, def))
		else
			warn(`[CreatureEffects] {model:GetFullName()} has no bone "{def.bone}"`)
		end
	end
	return { root = root, followers = followers, sounds = makeSounds(trove, root, set) }
end

-- Call when a clip starts: swaps the sound and fires the burst if it has one.
function CreatureEffects.onClip(effects: Effects, set: Types.AnimationSet, clipName: string)
	if effects.playing then
		effects.playing:Stop()
	end
	local sound = effects.sounds[clipName]
	effects.playing = sound
	if sound then
		sound.TimePosition = 0
		sound:Play()
	end
	if set.burstClips[clipName] then
		for _, follower in effects.followers do
			follower.sparkle:Emit(follower.def.burst)
		end
	end
end

-- Per frame. Allocates no tables or closures.
function CreatureEffects.update(effects: Effects, clock: number)
	for _, follower in effects.followers do
		local def = follower.def
		follower.attachment.WorldCFrame = follower.bone.TransformedWorldCFrame
		follower.light.Brightness = def.brightness
			+ def.pulse * math.sin(TAU * clock / def.pulsePeriod)
	end
end

return CreatureEffects
