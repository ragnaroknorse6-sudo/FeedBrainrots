--!strict
-- Animation clips, state sequences and orb effects for rigged creature models.
-- A model opts in with the CollectionService tag below and an AnimationSet
-- attribute naming one of the Sets. Played by client CreatureAnimator.

local Types = require(script.Parent.Parent.Types)

type AnimationSet = Types.AnimationSet

-- The five base clips of a Lunar Drakino stage.
local function drakino(ids: { [string]: string }): AnimationSet
	local function clip(name: string, looped: boolean, priority: Enum.AnimationPriority)
		return { animationId = ids[name], looped = looped, priority = priority, speed = 1 }
	end
	return {
		clips = {
			Idle = clip("Idle", true, Enum.AnimationPriority.Idle),
			Walk = clip("Walk", true, Enum.AnimationPriority.Movement),
			Run = clip("Run", true, Enum.AnimationPriority.Movement),
			Eat = clip("Eat", false, Enum.AnimationPriority.Action),
			Happy = clip("Happy", false, Enum.AnimationPriority.Action),
		},
		states = {
			idle = { "Idle" },
			walk = { "Walk" },
			spawned = { "Happy" },
			bought = { "Happy", "Walk" },
			fed = { "Eat", "Happy" },
			stolen = { "Run" },
		},
		orbs = {},
		burstClips = {},
	}
end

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
	-- One set per growth stage: each stage has its own skeleton size. Ids from
	-- assets/creatures/LunarDrakino/roblox/LunarDrakino.ids.json.
	LunarDrakino_Baby = drakino({
		Idle = "rbxassetid://126846150079130",
		Walk = "rbxassetid://98619307211478",
		Run = "rbxassetid://118582901781144",
		Eat = "rbxassetid://97104620653308",
		Happy = "rbxassetid://125639016777438",
	}),
	LunarDrakino_Grown = drakino({
		Idle = "rbxassetid://70616367388208",
		Walk = "rbxassetid://95196897431509",
		Run = "rbxassetid://83307158690228",
		Eat = "rbxassetid://85163820308240",
		Happy = "rbxassetid://119718638055250",
	}),
	LunarDrakino_Apex = drakino({
		Idle = "rbxassetid://88773733181352",
		Walk = "rbxassetid://88815826655437",
		Run = "rbxassetid://81745070678734",
		Eat = "rbxassetid://89287746553774",
		Happy = "rbxassetid://106672947405788",
	}),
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
