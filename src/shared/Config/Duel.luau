--!strict
-- Duels, the creature battles (docs/DUEL_PLAN.md, step DU1). Placeholder
-- numbers to tune. Powers are in Config.Powers, each creature's element in
-- Config.Creatures. The rules that use this are in Shared.Math.Duel.

local Types = require(script.Parent.Parent.Types)

type ElementId = Types.ElementId

export type Element = {
	beats: { ElementId },
	powers: { string }, -- Config.Powers keys: the first, then the SecondPowerLevel one
}

-- Each element beats two and loses to two, never both ways, so none is best
-- overall. Duel.spec checks it.
local Elements: { [ElementId]: Element } = {
	Fire = { beats = { "Nature", "Ice" }, powers = { "FlameBurst", "Scorch" } },
	Water = { beats = { "Fire", "Magma" }, powers = { "SplashShot", "TidalRest" } },
	Nature = { beats = { "Water", "Earth" }, powers = { "LeafWhip", "Regrow" } },
	Earth = { beats = { "Fire", "Electric" }, powers = { "RockToss", "StoneSkin" } },
	Electric = { beats = { "Water", "Metal" }, powers = { "Zap", "Shock" } },
	Ice = { beats = { "Nature", "Wind" }, powers = { "IcicleToss", "DeepFreeze" } },
	Wind = { beats = { "Magma", "Poison" }, powers = { "Gust", "Tailwind" } },
	Metal = { beats = { "Ice", "Poison" }, powers = { "IronBash", "SteelPlate" } },
	Magma = { beats = { "Metal", "Earth" }, powers = { "LavaLob", "Melt" } },
	Poison = { beats = { "Mind", "Light" }, powers = { "StinkCloud", "ToxicSock" } },
	Light = { beats = { "Shadow", "Cosmic" }, powers = { "BrightBeam", "GlowGuard" } },
	Shadow = { beats = { "Sound", "Cosmic" }, powers = { "NightSwipe", "DarkVeil" } },
	Sound = { beats = { "Mind", "Wind" }, powers = { "LoudNote", "BigBlast" } },
	Mind = { beats = { "Shadow", "Light" }, powers = { "BrainWave", "CalmSip" } },
	Cosmic = { beats = { "Electric", "Sound" }, powers = { "StarDrop", "GravityUp" } },
}

-- The event running at match start (Config.Events.Events key) is the weather. Events
-- not listed are neutral. Each element is helped once and hurt once.
local Weather: { [string]: { helps: { ElementId }, hurts: { ElementId } } } = {
	Heatwave = { helps = { "Fire", "Magma", "Light" }, hurts = { "Water", "Ice", "Nature" } },
	Snowstorm = { helps = { "Ice", "Water", "Wind" }, hurts = { "Fire", "Magma", "Electric" } },
	TacoRain = { helps = { "Nature", "Earth", "Poison" }, hurts = { "Light", "Metal", "Cosmic" } },
	GoldenHour = {
		helps = { "Metal", "Electric", "Sound" },
		hurts = { "Shadow", "Poison", "Mind" },
	},
	RainbowNight = { helps = { "Cosmic", "Shadow", "Mind" }, hurts = { "Wind", "Sound", "Earth" } },
}

local MealPowers: { [Types.FoodId]: string } = {
	Taco = "Hustle",
	IceCream = "BrainFreeze",
	HotSauce = "SpicyBreath",
	LuckyTaco = "LuckyShell",
	GoldenBurger = "Feast",
}

return {
	-- The arena in the world (Util/DuelIsland, assets/duel_arena). More copies
	-- with the same tag mean more matches at once.
	Island = {
		Tag = "DuelIsland",
		MarkerTag = "DuelMarker",
		Markers = "Markers", -- the child that holds them
		Count = { PerSide = 3, Spectators = 9 },
	},

	-- The arena's falls and fountains push players
	-- (ArenaWaterController; places and speeds: BuildArenaWater).
	Water = {
		Tag = "ArenaWater",
		Grip = 6, -- share of the speed difference made up per second
		HoldReach = 6, -- studs below a fountain's top where its lift starts to fade
	},

	-- 1v1: one creature of each side fights at a time.
	Solo = {
		TeamSize = 3,
		Seconds = 240, -- then the higher HP share wins
		SwapCooldown = 5,
		MoveSeconds = 0.8, -- a move plays this long before the next one
	},
	-- The frame of each Ability_ animation where it strikes (its TriggerVFX
	-- marker). The server takes the HP then, not when the button is pressed.
	Clips = {
		FramesPerSecond = 30,
		HitFrame = { Free = 7, Melee = 8, Ranged = 10, AoE = 11 } :: { [Types.DuelClip]: number },
	},
	StepSeconds = 0.1, -- between looks at burns, fainting and the clock
	SyncSeconds = 0.5, -- the longest a client goes without news
	Command = { Rate = 8, Burst = 8, MaxIndex = 8 }, -- DuelCommand, per player

	-- The dummy opponent and its plain test window (Studio debug panel, DU4).
	Practice = {
		ShortSeconds = 20, -- the quick match, to test the time limit
		ThinkMin = 0.9, -- seconds between the dummy's moves
		ThinkMax = 1.5,
		BasicShare = 0.3, -- how often it holds its powers back
		Loans = { "SneakeroToastini", "SharkoPizzeria", "BananitoBallerino" }, -- fill a small team
		Window = {
			Width = 300,
			Position = UDim2.new(0.5, 0, 1, -110),
			TextSize = 14,
			PowerButtons = 4,
			RefreshSeconds = 0.1,
			ResultSeconds = 6,
			Back = Color3.fromRGB(30, 30, 30),
			Button = Color3.fromRGB(70, 60, 140),
		},
	},

	-- A Common at level 1. All three grow by the same scale:
	-- (1 + PerRarity x (rarity order - 1)) x (1 + PerLevel x (level - 1))
	Stats = { Hp = 600, Atk = 100, Def = 100, PerRarity = 0.08, PerLevel = 0.05 },

	Elements = Elements,
	StrongMult = 1.25,
	WeakMult = 0.8,

	Weather = Weather,
	WeatherHelpMult = 1.15,
	WeatherHurtMult = 0.9,

	BasicPower = "Basic", -- Config.Powers key
	SecondPowerLevel = 5,
	MealPowers = MealPowers,

	Effects = {
		Burn = { PerSecond = 0.015, Seconds = 4 }, -- of max HP
		Stun = { Seconds = 2, ImmuneSeconds = 6 }, -- immune from the stun's end
		Shield = { Share = 0.08, Seconds = 5 }, -- of max HP
		Boost = { Mult = 2.5, Seconds = 6 },
		Heal = { Share = 0.12, MaxUses = 2 }, -- of max HP; uses per creature per battle
	},

	XpMatchesPerDay = 10, -- later matches that UTC day give no XP, against farming

	-- Rest after a fight, in minutes:
	-- (Base + PerLevel x level + PerRarity x order + PerTimedPower x powers) x weather
	Rest = {
		Base = 2,
		PerLevel = 0.2,
		PerRarity = 0.3,
		PerTimedPower = 0.5,
		HelpMult = 0.8, -- the weather helped its element
		HurtMult = 1.2,
		Min = 2,
		Max = 12,
	},
}
