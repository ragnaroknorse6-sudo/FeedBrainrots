--!strict
-- Every battle power (docs/DUEL_PLAN.md, step DU1). Data only: a new power
-- needs a row here and its id in Config.Duel, and no code unless it brings a
-- new kind of effect. What each effect does is in Config.Duel.Effects.
--
--   power     strength of the hit; 0 = no hit
--   cooldown  seconds; 0 = no timer
--   effect    Burn and Stun go on the target, the others on the user
--   stat      for Boost: which stat goes up
--   clip      the Ability_ animation; Config.Duel.Clips says when it hits

local Types = require(script.Parent.Parent.Types)

local Powers: { [string]: Types.PowerDef } = {
	Basic = { name = "Bonk", power = 30, cooldown = 0, clip = "Free" }, -- every creature has it

	-- By element: a plain hit, then one with an effect.
	FlameBurst = {
		name = "Flame Burst",
		element = "Fire",
		power = 100,
		cooldown = 8,
		clip = "Ranged",
	},
	Scorch = {
		name = "Scorch",
		element = "Fire",
		power = 80,
		cooldown = 13,
		effect = "Burn",
		clip = "Ranged",
	},
	SplashShot = {
		name = "Splash Shot",
		element = "Water",
		power = 100,
		cooldown = 8,
		clip = "Ranged",
	},
	TidalRest = {
		name = "Tidal Rest",
		element = "Water",
		power = 0,
		cooldown = 15,
		effect = "Heal",
		clip = "AoE",
	},
	LeafWhip = { name = "Leaf Whip", element = "Nature", power = 100, cooldown = 8, clip = "Melee" },
	Regrow = {
		name = "Regrow",
		element = "Nature",
		power = 0,
		cooldown = 15,
		effect = "Heal",
		clip = "AoE",
	},
	RockToss = { name = "Rock Toss", element = "Earth", power = 110, cooldown = 9, clip = "Ranged" },
	StoneSkin = {
		name = "Stone Skin",
		element = "Earth",
		power = 0,
		cooldown = 13,
		effect = "Boost",
		stat = "def",
		clip = "AoE",
	},
	Zap = { name = "Zap", element = "Electric", power = 90, cooldown = 7, clip = "Ranged" },
	Shock = {
		name = "Shock",
		element = "Electric",
		power = 80,
		cooldown = 15,
		effect = "Stun",
		clip = "AoE",
	},
	IcicleToss = {
		name = "Icicle Toss",
		element = "Ice",
		power = 100,
		cooldown = 8,
		clip = "Ranged",
	},
	DeepFreeze = {
		name = "Deep Freeze",
		element = "Ice",
		power = 80,
		cooldown = 15,
		effect = "Stun",
		clip = "AoE",
	},
	Gust = { name = "Gust", element = "Wind", power = 90, cooldown = 7, clip = "Ranged" },
	Tailwind = {
		name = "Tailwind",
		element = "Wind",
		power = 0,
		cooldown = 13,
		effect = "Boost",
		stat = "atk",
		clip = "AoE",
	},
	IronBash = { name = "Iron Bash", element = "Metal", power = 110, cooldown = 9, clip = "Melee" },
	SteelPlate = {
		name = "Steel Plate",
		element = "Metal",
		power = 0,
		cooldown = 14,
		effect = "Shield",
		clip = "AoE",
	},
	LavaLob = { name = "Lava Lob", element = "Magma", power = 120, cooldown = 10, clip = "Ranged" },
	Melt = {
		name = "Melt",
		element = "Magma",
		power = 80,
		cooldown = 13,
		effect = "Burn",
		clip = "AoE",
	},
	StinkCloud = {
		name = "Stink Cloud",
		element = "Poison",
		power = 90,
		cooldown = 7,
		clip = "Ranged",
	},
	ToxicSock = {
		name = "Toxic Sock",
		element = "Poison",
		power = 80,
		cooldown = 13,
		effect = "Burn",
		clip = "Ranged",
	},
	BrightBeam = {
		name = "Bright Beam",
		element = "Light",
		power = 100,
		cooldown = 8,
		clip = "Ranged",
	},
	GlowGuard = {
		name = "Glow Guard",
		element = "Light",
		power = 0,
		cooldown = 14,
		effect = "Shield",
		clip = "AoE",
	},
	NightSwipe = {
		name = "Night Swipe",
		element = "Shadow",
		power = 110,
		cooldown = 9,
		clip = "Melee",
	},
	DarkVeil = {
		name = "Dark Veil",
		element = "Shadow",
		power = 0,
		cooldown = 14,
		effect = "Shield",
		clip = "AoE",
	},
	LoudNote = { name = "Loud Note", element = "Sound", power = 90, cooldown = 7, clip = "Ranged" },
	BigBlast = {
		name = "Big Blast",
		element = "Sound",
		power = 80,
		cooldown = 15,
		effect = "Stun",
		clip = "AoE",
	},
	BrainWave = {
		name = "Brain Wave",
		element = "Mind",
		power = 100,
		cooldown = 8,
		clip = "Ranged",
	},
	CalmSip = {
		name = "Calm Sip",
		element = "Mind",
		power = 0,
		cooldown = 15,
		effect = "Heal",
		clip = "AoE",
	},
	StarDrop = { name = "Star Drop", element = "Cosmic", power = 120, cooldown = 10, clip = "AoE" },
	GravityUp = {
		name = "Gravity Up",
		element = "Cosmic",
		power = 0,
		cooldown = 13,
		effect = "Boost",
		stat = "atk",
		clip = "AoE",
	},

	-- From the meal running at match start (Config.Duel.MealPowers).
	Hustle = {
		name = "Hustle",
		power = 0,
		cooldown = 15,
		effect = "Boost",
		stat = "atk",
		clip = "AoE",
	},
	BrainFreeze = { name = "Brain Freeze", power = 0, cooldown = 15, effect = "Stun", clip = "AoE" },
	SpicyBreath = {
		name = "Spicy Breath",
		power = 0,
		cooldown = 15,
		effect = "Burn",
		clip = "Ranged",
	},
	LuckyShell = { name = "Lucky Shell", power = 0, cooldown = 15, effect = "Shield", clip = "AoE" },
	Feast = { name = "Feast", power = 0, cooldown = 15, effect = "Heal", clip = "AoE" },
}

return Powers
