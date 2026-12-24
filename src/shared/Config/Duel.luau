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
		Count = { PerSide = 3, Spectators = 9, Pads = 10, Cannons = 4 },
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
		Burn = { PerSecond = 0.02, Seconds = 4 }, -- of max HP
		Stun = { Seconds = 1.5, ImmuneSeconds = 6 }, -- immune from the stun's end
		Shield = { Share = 0.15, Seconds = 5 }, -- of max HP
		Boost = { Mult = 1.25, Seconds = 6 },
		Heal = { Share = 0.2, MaxUses = 2 }, -- of max HP; uses per creature per battle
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
