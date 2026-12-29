--!strict
-- Every battle power (build spec section 5). Data only: a new power needs a row
-- here, and no code unless it brings a new kind of effect. What each effect
-- does is in Config.Duel.Effects.
--
--   element   nil: a food or combo power uses the attacker's element
--   neutral   never has an element (Bonk)
--   power     strength of the hit; 0 = no hit
--   cooldown  seconds; 0 = no timer
--   effect    Burn and Stun go on the target, the others on the user
--   share     Shield and Heal: of max HP (else Config.Duel.Effects)
--   seconds   Stun length
--   cleanse   ends the user's burn
--   once      usable once a battle
--   starter   a weak combo everyone has
--   clip      the Ability_ animation; Config.Arena.Attack.Windup says when it hits
--
-- Stone Skin, Tailwind, Gravity Up, Sugar Rush and Party Night have no effect yet:
-- boosts are gone and the owner still picks what replaces them. They cannot be used.

local Types = require(script.Parent.Parent.Types)

local Powers: { [string]: Types.PowerDef } = {
	Basic = { name = "Bonk", power = 30, cooldown = 0, neutral = true, clip = "Free" },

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
		clip = "AoE",
	},

	-- From a food's first serving (Config.Foods power).
	CrumbToss = { name = "Crumb Toss", power = 60, cooldown = 6, clip = "Ranged" },
	ShellUp = {
		name = "Shell Up",
		power = 0,
		cooldown = 12,
		effect = "Shield",
		share = 0.08,
		clip = "AoE",
	},
	SlipKick = { name = "Slip Kick", power = 80, cooldown = 8, clip = "Melee" },
	Slurp = {
		name = "Slurp",
		power = 0,
		cooldown = 14,
		effect = "Heal",
		share = 0.07,
		clip = "AoE",
	},
	FrostJab = {
		name = "Frost Jab",
		power = 70,
		cooldown = 10,
		effect = "Stun",
		seconds = 0.5,
		clip = "Melee",
	},
	PepperBurst = {
		name = "Pepper Burst",
		power = 95,
		cooldown = 9,
		effect = "Burn",
		clip = "Ranged",
	},
	BladeRoll = { name = "Blade Roll", power = 110, cooldown = 9, clip = "Melee" },
	CheeseWall = {
		name = "Cheese Wall",
		power = 0,
		cooldown = 15,
		effect = "Shield",
		share = 0.14,
		clip = "AoE",
	},
	SugarRush = {
		name = "Sugar Rush",
		power = 0,
		cooldown = 15,
		clip = "AoE",
	},
	DragonBreath = { name = "Dragon Breath", power = 115, cooldown = 12, clip = "AoE" },
	GoldenAge = {
		name = "Golden Age",
		power = 0,
		cooldown = 20,
		effect = "Heal",
		share = 0.15,
		clip = "AoE",
	},
	SupernovaBurst = { name = "Supernova", power = 150, cooldown = 18, clip = "AoE" },
	EclipseStrike = {
		name = "Eclipse",
		power = 100,
		cooldown = 18,
		effect = "Stun",
		seconds = 1.5,
		clip = "Ranged",
	},
	NebulaVeil = {
		name = "Nebula Veil",
		power = 0,
		cooldown = 20,
		effect = "Shield",
		share = 0.2,
		cleanse = true,
		clip = "AoE",
	},
	EventHorizon = { name = "Event Horizon", power = 170, cooldown = 20, clip = "Ranged" },

	-- Food combos (server/Data/ComboRecipes); two can be equipped.
	SnackToss = {
		name = "Snack Toss",
		power = 60,
		cooldown = 8,
		combo = true,
		starter = true,
		clip = "Ranged",
	},
	LunchSlam = {
		name = "Lunch Slam",
		power = 70,
		cooldown = 10,
		combo = true,
		starter = true,
		clip = "Melee",
	},
	StreetFeast = { name = "Street Feast", power = 100, cooldown = 14, combo = true, clip = "AoE" },
	SweetSlip = {
		name = "Sweet Slip",
		power = 90,
		cooldown = 14,
		effect = "Stun",
		seconds = 1,
		combo = true,
		clip = "Melee",
	},
	SnackBox = {
		name = "Snack Box",
		power = 0,
		cooldown = 20,
		effect = "Heal",
		share = 0.12,
		combo = true,
		clip = "AoE",
	},
	SpicyTaco = { name = "Spicy Taco", power = 125, cooldown = 13, combo = true, clip = "Ranged" },
	FireRoll = {
		name = "Fire Roll",
		power = 130,
		cooldown = 15,
		effect = "Burn",
		combo = true,
		clip = "Ranged",
	},
	PartyNight = {
		name = "Party Night",
		power = 0,
		cooldown = 18,
		combo = true,
		clip = "AoE",
	},
	TropicalInferno = {
		name = "Tropical Inferno",
		power = 140,
		cooldown = 16,
		combo = true,
		clip = "AoE",
	},
	CosmicDiner = {
		name = "Cosmic Diner",
		power = 160,
		cooldown = 20,
		combo = true,
		clip = "Ranged",
	},
	Starfall = { name = "Starfall", power = 180, cooldown = 22, combo = true, clip = "AoE" },
	BigBang = {
		name = "Big Bang",
		power = 200,
		cooldown = 0,
		once = true,
		combo = true,
		clip = "AoE",
	},
}

return Powers
