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
	Rainstorm = { helps = { "Nature", "Earth", "Poison" }, hurts = { "Light", "Metal", "Cosmic" } },
	GoldenHour = {
		helps = { "Metal", "Electric", "Sound" },
		hurts = { "Shadow", "Poison", "Mind" },
	},
	RainbowNight = { helps = { "Cosmic", "Shadow", "Mind" }, hurts = { "Wind", "Sound", "Earth" } },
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

	-- A Common at level 1. All three grow by the same scale:
	-- (1 + PerRarity x (rarity order - 1)) x (1 + PerLevel x (level - 1))
	Stats = { Hp = 1800, Atk = 100, Def = 100, PerRarity = 0.08, PerLevel = 0.05 },

	Elements = Elements,
	-- Tints an element's power buttons.
	ElementColors = {
		Fire = Color3.fromRGB(225, 80, 45),
		Water = Color3.fromRGB(45, 125, 220),
		Nature = Color3.fromRGB(75, 160, 60),
		Earth = Color3.fromRGB(145, 105, 65),
		Electric = Color3.fromRGB(200, 165, 20),
		Ice = Color3.fromRGB(70, 170, 200),
		Wind = Color3.fromRGB(90, 170, 150),
		Metal = Color3.fromRGB(120, 130, 145),
		Magma = Color3.fromRGB(185, 55, 25),
		Poison = Color3.fromRGB(135, 75, 165),
		Light = Color3.fromRGB(205, 160, 80),
		Shadow = Color3.fromRGB(70, 55, 100),
		Sound = Color3.fromRGB(215, 80, 150),
		Mind = Color3.fromRGB(175, 90, 200),
		Cosmic = Color3.fromRGB(85, 75, 185),
	} :: { [ElementId]: Color3 },
	DamageScale = 2, -- so a hit on an equal-stat target removes the listed power
	StrongMult = 1.25,
	WeakMult = 0.8,

	Weather = Weather,
	WeatherHelpMult = 1.15,
	WeatherHurtMult = 0.9,

	BasicPower = "Basic", -- Config.Powers key
	SecondPowerLevel = 5,
	ComboSlots = 2, -- food combos a creature fights with
	-- Config.Powers keys that fill them until it has learned its own.
	StarterCombos = { "SnackToss", "LunchSlam" },
	EmpowerMult = 1.1, -- damage, shield or heal bonus of an empowered power

	Effects = {
		Burn = { PerSecond = 0.015, Seconds = 4 }, -- of max HP
		Stun = { Seconds = 2, ImmuneSeconds = 6 }, -- immune from the stun's end
		Shield = { Share = 0.08, Seconds = 5 }, -- of max HP
		Heal = { Share = 0.12, MaxUses = 2 }, -- of max HP; uses per creature per battle
	},

	XpMatchesPerDay = 10, -- later matches that UTC day give no XP, against farming
}
