--!strict
-- Animation clips, state sequences and orb effects for rigged creature models.
-- A model opts in with the CollectionService tag below and an AnimationSet
-- attribute naming one of the Sets. Played by client CreatureAnimator.

local Types = require(script.Parent.Parent.Types)

type AnimationSet = Types.AnimationSet

local Sets: { [string]: AnimationSet } = {
	SunMoonKing = {
		-- Published from assets/creatures/SunMoonKing/anim; paste a new id to replace one.
		clips = {
			Idle = {
				animationId = "rbxassetid://136866021061570",
				looped = true,
				priority = Enum.AnimationPriority.Idle,
				speed = 1,
				sound = "SunMoonKingIdle",
			},
			Walk = {
				animationId = "rbxassetid://137471239510836",
				looped = true,
				priority = Enum.AnimationPriority.Movement,
				speed = 1,
				sound = "SunMoonKingWalk",
			},
			Run = {
				animationId = "rbxassetid://107579963202363",
				looped = true,
				priority = Enum.AnimationPriority.Movement,
				speed = 1,
				sound = "SunMoonKingRun",
			},
			Eat = {
				animationId = "rbxassetid://139943463777582",
				looped = false,
				priority = Enum.AnimationPriority.Action,
				speed = 1,
				sound = "SunMoonKingEat",
			},
			Happy = {
				animationId = "rbxassetid://95876761150291",
				looped = false,
				priority = Enum.AnimationPriority.Action,
				speed = 1,
				sound = "SunMoonKingHappy",
			},
			Jump = {
				animationId = "rbxassetid://116938480060269",
				looped = false,
				priority = Enum.AnimationPriority.Action,
				speed = 1,
				sound = "SunMoonKingJump",
			},
		},
		states = {
			idle = { "Idle" },
			walk = { "Walk" },
			spawned = { "Jump" },
			bought = { "Happy", "Walk" },
			fed = { "Eat", "Happy" },
			stolen = { "Run" },
		},
		orbs = {
			{
				bone = "SunOrb",
				color = Color3.fromRGB(255, 178, 46),
				brightness = 1.4,
				range = 9,
				pulse = 0.4,
				pulsePeriod = 4,
				sparkleRate = 5,
				burst = 35,
			},
			{
				bone = "MoonOrb",
				color = Color3.fromRGB(220, 225, 255),
				brightness = 0.9,
				range = 7,
				pulse = 0.3,
				pulsePeriod = 5,
				sparkleRate = 3,
				burst = 25,
			},
		},
		burstClips = { Happy = true },
	},
}

return {
	Tag = "AnimatedCreature",
	SetAttribute = "AnimationSet",
	StateAttribute = "AnimState",
	StampAttribute = "AnimStamp",
	DefaultState = "idle",
	MissingId = "rbxassetid://0",
	FadeTime = 0.3, -- seconds to blend between clips
	EffectRange = 150, -- studs from the camera; further orbs aren't followed
	-- Built-in texture, so sparkles work without an upload.
	SparkleTexture = "rbxasset://textures/particles/sparkles_main.dds",
	SparkleLifetime = NumberRange.new(0.6, 1.2),
	SparkleSpeed = NumberRange.new(0.3, 1.1),
	SparkleSize = NumberSequence.new(0.35, 0),
	SoundVolume = 0.6,
	Sets = Sets,
}
