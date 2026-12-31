--!strict
-- Animation clips, state sequences and orb effects for rigged creature models.
-- A model opts in with the CollectionService tag below and an AnimationSet
-- attribute naming one of the Sets. Played by client CreatureAnimator.

local Types = require(script.Parent.Parent.Types)

type AnimationSet = Types.AnimationSet

-- One stage of a painted creature: five base clips, and the arena's from its ids.
local function painted(ids: { [string]: string }): AnimationSet
	local clips: { [string]: Types.AnimationClip } = {}
	local function clip(name: string, looped: boolean, priority: Enum.AnimationPriority)
		if ids[name] then
			clips[name] =
				{ animationId = ids[name], looped = looped, priority = priority, speed = 1 }
		end
	end
	clip("Idle", true, Enum.AnimationPriority.Idle)
	clip("Walk", true, Enum.AnimationPriority.Movement)
	clip("Run", true, Enum.AnimationPriority.Movement)
	clip("Eat", false, Enum.AnimationPriority.Action)
	clip("Happy", false, Enum.AnimationPriority.Action)
	for _, name in { "Free", "Melee", "Ranged", "AoE", "Ultimate" } do
		clip(`Ability_{name}`, false, Enum.AnimationPriority.Action2)
	end
	return {
		clips = clips,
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
	-- assets/creatures/<Name>/roblox/<Name>.ids.json.
	LunarDrakino_Baby = painted({
		Idle = "rbxassetid://100547800905940",
		Walk = "rbxassetid://116241297272956",
		Run = "rbxassetid://89733893346659",
		Eat = "rbxassetid://125997913109059",
		Happy = "rbxassetid://121807412410239",
		Ability_Free = "rbxassetid://130175858684468",
		Ability_Melee = "rbxassetid://105150822145905",
		Ability_Ranged = "rbxassetid://120064387549343",
		Ability_AoE = "rbxassetid://80361679169437",
		Ability_Ultimate = "rbxassetid://118690615337507",
	}),
	LunarDrakino_Grown = painted({
		Idle = "rbxassetid://138947619717549",
		Walk = "rbxassetid://102370217940359",
		Run = "rbxassetid://118925724735788",
		Eat = "rbxassetid://112563904232870",
		Happy = "rbxassetid://94055439203891",
		Ability_Free = "rbxassetid://110429451744187",
		Ability_Melee = "rbxassetid://76389726163848",
		Ability_Ranged = "rbxassetid://104322813623365",
		Ability_AoE = "rbxassetid://89733376448777",
		Ability_Ultimate = "rbxassetid://112444361110243",
	}),
	LunarDrakino_Apex = painted({
		Idle = "rbxassetid://131698294726380",
		Walk = "rbxassetid://110647237886717",
		Run = "rbxassetid://136371525136922",
		Eat = "rbxassetid://77059417677125",
		Happy = "rbxassetid://103307143521309",
		Ability_Free = "rbxassetid://87593155247175",
		Ability_Melee = "rbxassetid://127530069317489",
		Ability_Ranged = "rbxassetid://120743724015292",
		Ability_AoE = "rbxassetid://138245953460844",
		Ability_Ultimate = "rbxassetid://129451890544717",
	}),
	Cometclaw_Baby = painted({
		Idle = "rbxassetid://120876855345980",
		Walk = "rbxassetid://85951526418867",
		Run = "rbxassetid://113236815566316",
		Eat = "rbxassetid://137813871457856",
		Happy = "rbxassetid://108193534096851",
		Ability_Free = "rbxassetid://101392632596233",
		Ability_Melee = "rbxassetid://99322511742221",
		Ability_Ranged = "rbxassetid://85362241969080",
		Ability_AoE = "rbxassetid://118760475421204",
		Ability_Ultimate = "rbxassetid://83198122764845",
	}),
	Cometclaw_Grown = painted({
		Idle = "rbxassetid://90408210821236",
		Walk = "rbxassetid://70388202157386",
		Run = "rbxassetid://138683024944168",
		Eat = "rbxassetid://89126305369010",
		Happy = "rbxassetid://115626323786375",
		Ability_Free = "rbxassetid://130669312207247",
		Ability_Melee = "rbxassetid://111452265543781",
		Ability_Ranged = "rbxassetid://84776537588748",
		Ability_AoE = "rbxassetid://85411886481458",
		Ability_Ultimate = "rbxassetid://129057053813617",
	}),
	Cometclaw_Apex = painted({
		Idle = "rbxassetid://72089933559525",
		Walk = "rbxassetid://73457753696711",
		Run = "rbxassetid://134869735074590",
		Eat = "rbxassetid://94812054377883",
		Happy = "rbxassetid://121602979979945",
		Ability_Free = "rbxassetid://96423565138921",
		Ability_Melee = "rbxassetid://83034012874936",
		Ability_Ranged = "rbxassetid://114020005180823",
		Ability_AoE = "rbxassetid://139840484104227",
		Ability_Ultimate = "rbxassetid://80877223673720",
	}),
	OrreryForgemaster_Baby = painted({
		Idle = "rbxassetid://90607224312394",
		Walk = "rbxassetid://111322628158323",
		Run = "rbxassetid://101811042899498",
		Eat = "rbxassetid://96420231172357",
		Happy = "rbxassetid://120465781060009",
		Ability_Free = "rbxassetid://126858679008646",
		Ability_Melee = "rbxassetid://114854982606653",
		Ability_Ranged = "rbxassetid://77110618321151",
		Ability_AoE = "rbxassetid://139223059174479",
		Ability_Ultimate = "rbxassetid://124409492237808",
	}),
	OrreryForgemaster_Grown = painted({
		Idle = "rbxassetid://127912076082480",
		Walk = "rbxassetid://112884628436795",
		Run = "rbxassetid://107224848492879",
		Eat = "rbxassetid://80603688028703",
		Happy = "rbxassetid://125210056339283",
		Ability_Free = "rbxassetid://123665300358134",
		Ability_Melee = "rbxassetid://89532057833833",
		Ability_Ranged = "rbxassetid://94815267217448",
		Ability_AoE = "rbxassetid://107523694390623",
		Ability_Ultimate = "rbxassetid://85791632079504",
	}),
	OrreryForgemaster_Apex = painted({
		Idle = "rbxassetid://100573778204109",
		Walk = "rbxassetid://93403941130542",
		Run = "rbxassetid://80850876601043",
		Eat = "rbxassetid://109481049746064",
		Happy = "rbxassetid://95043984182705",
		Ability_Free = "rbxassetid://120159324326546",
		Ability_Melee = "rbxassetid://74613244861814",
		Ability_Ranged = "rbxassetid://105822327658310",
		Ability_AoE = "rbxassetid://128557452514121",
		Ability_Ultimate = "rbxassetid://126368287097747",
	}),
}

return {
	Tag = "AnimatedCreature",
	SetAttribute = "AnimationSet",
	StateAttribute = "AnimState",
	StampAttribute = "AnimStamp",
	DefaultState = "idle",
	FightPrefix = "Ability_", -- clips only the arena uses, loaded there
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
