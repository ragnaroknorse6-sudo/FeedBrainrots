--!strict
-- What every interaction shows. One row: id = { what the player sees, recipe }.
--
-- A recipe is layers split by "|". A layer is a kind, a shape and numbers:
--   Burst:Star5 s1.2 n14 t.1 cA @Mouth
--   s size in studs   n how many   t starts after, seconds   d lasts, seconds
--   c colour: P primary, S secondary, A accent, W white, or #hex
--   @ where: Chest Ground Mouth LeftHand RightHand Sky Hit HitGround
-- The kinds are in BuildCreatureVfx. Motif, Bit, Print and Sigil are roles (Looks).
-- A line's own row wins (LineRecipes; the first three lines are here), then its
-- element's, then the shared one.
-- In a shared text, {shapes} becomes the line's own word.

type Rows = { [string]: { string } }

local Order: { { group: string, ids: { string } } } = {
	{ group = "Egg", ids = { "EggAura", "EggWobble", "EggTouch", "EggHatch" } },
	{
		group = "Everyday",
		ids = { "Idle", "Walk", "Run", "Jump", "Land", "Happy", "Bored", "EatBite" },
	},
	{
		group = "Growing",
		ids = {
			"GainXp",
			"LevelUp",
			"EvolveBaby",
			"EvolveGrown",
			"EvolveApex",
			"ApexAura",
			"LearnPower",
			"GainMutation",
			"EmpoweredGlow",
			"FavouriteFood",
			"RefuseFood",
		},
	},
	{
		group = "Player and base",
		ids = { "Petted", "Placed", "PickedUp", "GiveMoney", "Stolen", "Saved", "Sold", "Fused" },
	},
	{
		group = "Swallowing a food",
		ids = {
			"FoodBreadCrumb",
			"FoodTaco",
			"FoodBanana",
			"FoodNoodles",
			"FoodIceCream",
			"FoodHotSauce",
			"FoodSushi",
			"FoodPizza",
			"FoodEnergySoda",
			"FoodDragonFruit",
			"FoodLuckyTaco",
			"FoodGoldenBurger",
			"FoodStarCandy",
			"FoodMoonCheese",
			"FoodNebulaSmoothie",
			"FoodBlackHoleDonut",
		},
	},
	{
		group = "Finding a combo",
		ids = {
			"ComboMix",
			"ComboStreetFeast",
			"ComboSweetSlip",
			"ComboSnackBox",
			"ComboSpicyTaco",
			"ComboFireRoll",
			"ComboPartyNight",
			"ComboTropicalInferno",
			"ComboCosmicDiner",
			"ComboStarfall",
			"ComboBigBang",
		},
	},
	{
		group = "Own battle powers",
		ids = { "PowerBasic", "PowerFirst", "PowerSecond", "UltimateCharge", "UltimateStrike" },
	},
	{
		group = "Food powers in battle",
		ids = {
			"PowerCrumbToss",
			"PowerShellUp",
			"PowerSlipKick",
			"PowerSlurp",
			"PowerFrostJab",
			"PowerPepperBurst",
			"PowerBladeRoll",
			"PowerCheeseWall",
			"PowerSugarRush",
			"PowerDragonBreath",
			"PowerGoldenAge",
			"PowerSupernovaBurst",
			"PowerEclipseStrike",
			"PowerNebulaVeil",
			"PowerEventHorizon",
		},
	},
	{
		group = "Combo powers in battle",
		ids = {
			"PowerSnackToss",
			"PowerLunchSlam",
			"PowerStreetFeast",
			"PowerSweetSlip",
			"PowerSnackBox",
			"PowerSpicyTaco",
			"PowerFireRoll",
			"PowerPartyNight",
			"PowerTropicalInferno",
			"PowerCosmicDiner",
			"PowerStarfall",
			"PowerBigBang",
		},
	},
	{
		group = "Battle moments",
		ids = {
			"Enter",
			"Windup",
			"Charging",
			"DashIn",
			"DashAway",
			"DodgeStep",
			"PerfectDodge",
			"Counter",
			"Hurt",
			"StrongHit",
			"WeakHit",
			"Blocked",
			"Clash",
			"SwapOut",
			"SwapIn",
			"KnockedOut",
			"Win",
			"Lose",
		},
	},
	{
		group = "Status effects",
		ids = {
			"StatusBurn",
			"StatusStun",
			"StatusShield",
			"ShieldBreak",
			"StatusHeal",
			"StatusBoost",
			"Cleanse",
		},
	},
	{ group = "Weather in battle", ids = { "WeatherHelps", "WeatherHurts" } },
}

local Shared: Rows = {
	EggTouch = {
		"a soft ring and a few {shapes} answer the hand",
		"Ring s4 | Burst:Motif s.5 n5 | Glow s4",
	},
	Jump = {
		"a ring stays where it left the ground",
		"Wave s9 | Smoke s1.8 n8 @Ground cS | Rise:Bit s.7 n8",
	},
	Land = {
		"dust ring and a small bounce of {shapes}",
		"Wave s9 | Smoke s1.6 n8 @Ground cS | Fount:Bit s.5 n8 @Ground",
	},
	GainXp = {
		"a few {shapes} fly into its chest",
		"Suck:Motif s.9 n14 | Glow s5 t.3 cS | Ring s6 t.4 cA",
	},
	RefuseFood = {
		"a grey puff; the food bounces off",
		"Smoke s2 n9 c#8A8FA0 @Mouth | Ring s5 c#8A8FA0 @Mouth | Pop:Crack s2.6 c#C4C8D4 @Mouth d.4",
	},
	FavouriteFood = {
		"hearts burst out with its {shapes}",
		"Burst:Heart s1 n12 c#FF5A8A | Rise:Motif s.8 n8 t.1 | Glow s6 cA",
	},
	EmpoweredGlow = {
		"a bright outline of light and slow gold sparks that stay on",
		"Aura:Star4 s1.1 n9 cA | Aura:Glow s4 n4 cA | Halo:Motif s.9 n4 cA | Trail:RingThin s8 n1.5 @Ground cA",
	},
	Petted = {
		"hearts float up",
		"Rise:Heart s1.1 n12 c#FF6F9C | Burst:Bit s.5 n10 | Glow s6 c#FF9EC0",
	},
	Placed = {
		"its sign lights up on the floor under it",
		"Floor:Sigil s8 d1.2 | Wave s9 t.1 | Fount:Bit s.5 n10 t.1 @Ground",
	},
	PickedUp = {
		"a short trail of {shapes} from the floor",
		"Rise:Motif s.9 n14 @Ground | Wave s9 | Glow s5 cS",
	},
	GiveMoney = {
		"coins jump out of it",
		"Fount:Coin s1 n16 c#FFD23F | Glow s6 c#FFE27A | Burst:Star4 s.7 n8 cW t.1",
	},
	Stolen = {
		"a red alarm ring and sweat drops",
		"Ring s8 c#FF3B3B | Ring s8 t.3 c#FF3B3B | Burst:Drop s.5 n6 cS | Pop:HitStar s2.4 c#FF3B3B @Mouth",
	},
	Saved = {
		"a shield flashes, then hearts",
		"Pop:ShieldHex s5 cS | Wave s10 | Rise:Heart s.8 n6 t.25 c#FF6F9C",
	},
	Sold = {
		"it turns into light and coins",
		"Pillar s3 d.6 | Fount:Coin s.9 n16 c#FFD23F t.1 | Rise:Motif s.7 n10",
	},
	Fused = {
		"light is drawn in, a pause, then a huge flash",
		"Suck:Motif s.9 n24 | Halo:Glow s1 n4 d.7 | Flash s12 t.7 | Wave s18 t.7 | Burst:Motif s1.1 n26 t.7 cA",
	},
	ComboMix = {
		"the foods circle its head and are crushed together",
		"Halo:Glow s1 n3 d.5 cA | Suck:Bit s.6 n16 t.2 | Flash s7 t.5 | Ring s9 t.5",
	},
	-- Battle moments. Foe effects are on Hit.
	Windup = {
		"light gathers in its chest: the cue to dodge",
		"Suck:Bit s.9 n24 d.45 | Glow s6 d.6 cA | Ring s7 t.45 cA",
	},
	Charging = {
		"rising rings and sparks while it charges",
		"Trail:RingThin s6 n3 @Ground | Aura:Spark s1 n14 cA | Aura:Glow s2 n4",
	},
	DashIn = {
		"speed lines and a ring behind it",
		"Ring s6 | Spray:Spark s2 n14 v30 cS | Trail:Motif s.6 n18 d.3",
	},
	DashAway = {
		"a puff and a line of {shapes} where it was",
		"Smoke s2.4 n12 cS | Trail:Motif s.9 n40 d.3 | Ring s8 cS",
	},
	DodgeStep = { "a quick side streak", "Slash s7 n2 cS | Smoke s1.6 n8 @Ground cS" },
	PerfectDodge = {
		"time seems to stop: a bright ring and a clear flash",
		"Flash s6 cW | Ring s12 cS | Ring s8 t.08 cA | Burst:Star4 s1 n10 cW | Pop:Motif s3 cA",
	},
	Hurt = {
		"a hit star and flying bits",
		"Pop:HitStar s5 cW d.25 | Burst:Bit s.8 n14 | Flash s6 | Ring s8",
	},
	StrongHit = {
		"a big gold hit star, cracks in the floor, flying {shapes}",
		"Pop:HitStar s6 cA d.35 | Flash s8 | Wave s13 | Floor:Crack s8 cA d.6 | Burst:Motif s1 n18 | Burst:Spark s2 n12 cW",
	},
	WeakHit = { "a small dull puff", "Pop:HitStar s3 c#9AA3B5 d.3 | Smoke s1.6 n7 c#9AA3B5" },
	Blocked = {
		"a shield plate lights where it was hit",
		"Pop:ShieldHex s4 cS | Burst:Spark s1.4 n10 cW | Ring s5",
	},
	Clash = {
		"two lights push against each other, sparks everywhere",
		"Glow s10 d1.2 cW | Trail:Spark s2 n40 d1.2 cA | Ring s14 | Ring s14 t.4 | Ring s14 t.8 | Floor:Crack s14 d1.2",
	},
	SwapOut = {
		"it turns into light and shoots up",
		"Pillar s2.4 d.5 | Rise:Motif s.8 n14 v22 | Wave s7",
	},
	SwapIn = {
		"light falls down and it stands in it",
		"Pillar s3.4 d.5 cS | Wave s12 t.15 | Floor:Sigil s9 d1 t.15 | Fount:Motif s.8 n12 t.15 @Ground",
	},
	Lose = {
		"a small grey rain cloud",
		"Smoke s2.8 n12 c#7A8299 @Sky | Fall:Drop s.7 n28 d1 c#9FC4FF",
	},
	-- Status effects. The ones that last run until they are stopped.
	StatusBurn = {
		"flames sit on its back, smoke above",
		"Aura:Flame s2 n16 c#FF7A1F | Aura:Ember s.6 n12 c#FFD23F | Aura:Smoke s1.8 n3 c#4A4248 | Aura:Glow s4 n2 c#FF5A1F",
	},
	StatusBoost = {
		"arrows climb round it and its core burns",
		"Trail:Arrow s1.1 n6 cA @Ground | Aura:Glow s4 n4 cA | Trail:RingThin s7 n2 @Ground cA",
	},
	StatusHeal = {
		"plus signs rise in a ring of light",
		"Wave s8 c#7DFFB0 | Rise:Plus s.8 n10 c#7DFFB0 | Rise:Motif s.6 n8 t.1 | Glow s5 c#C8FFDC",
	},
	WeatherHelps = {
		"the weather flows into it, arrow up",
		"Fall:Bit s1 n26 d.6 | Suck:Glow s1.4 n16 t.4 cS | Pop:Arrow s4.5 t.7 cA d.8 | Ring s9 t.7 cA",
	},
	WeatherHurts = {
		"the weather presses it down, colour drains",
		"Fall:Smoke s2.4 n18 d.6 c#7A8299 | Wave s11 t.7 c#7A8299 | Pop:Crack s4 t.7 c#AAB2C8 d.5",
	},

	-- For lines without their own version. {shapes} and the roles make them differ.
	Walk = {
		"its own print glows and fades under each step, {shapes} jump up",
		"Floor:Print s3 d1.2 | Fount:Motif s.6 n6 @Ground | Wave s5 cS",
	},
	Bored = {
		"it blows out a few {shapes} and watches them",
		"Spray:Motif s.8 n14 v13 @Mouth | Smoke s1.4 n6 cS @Mouth | Pop:Bit s2.4 t.35 cA @Sky d.8",
	},
	EatBite = { "{shapes} chip off at each bite", "Burst:Bit s.7 n8 @Mouth | Flash s3 cS @Mouth" },
	LevelUp = {
		"its sign opens on the floor, {shapes} lift it in a pillar of light",
		"Floor:Sigil s10 d1.3 | Rise:Motif s1 n14 cA | Pillar s2.8 d.6 cS | Pop:Motif s3.8 t.45 cA @Sky | Wave s12 t.45",
	},
	LearnPower = {
		"{shapes} fly into its head and light up",
		"Suck:Motif s.9 n18 | Pop:Sigil s5 cS d.8 | Flash s6 t.4 | Ring s9 t.4 cA",
	},
	GainMutation = {
		"it goes dark, then bursts out in its new colours",
		"Suck:Bit s1 n24 | Glow s8 d.5 c#0A0A18 | Flash s12 t.45 | Wave s17 t.45 cA | Burst:Motif s1.3 n26 t.45 | Pillar s4 t.45 d.8 | Floor:Sigil s12 t.45 d1.4",
	},
	Counter = {
		"it turns the blow round and throws it back as {shapes}",
		"Pop:Sigil s7 d.4 v300 cW | Spray:Motif s1.4 n18 v45 cA | Slash s9 n2 cS | Ring s11 cS | Flash s7 cW",
	},
	StatusStun = {
		"{shapes} circle its head",
		"Halo:Motif s1.3 n4 cA @Sky | Aura:Star5 s.6 n4 c#FFE27A | Trail:RingThin s5 n1.5 @Sky cS",
	},
	ShieldBreak = {
		"the shield cracks and falls as {shapes}",
		"Pop:Crack s9 cW d.3 | Burst:Motif s1.2 n18 | Burst:Spark s2 n12 cS | Ring s12 cS | Fall:Bit s.8 n12 t.25",
	},
	Cleanse = {
		"a clean ring sweeps out and the flames go out",
		"Wave s14 cS | Ring s10 cW | Burst:Motif s.9 n16 | Rise:Star4 s.9 n12 t.2 cW",
	},

	FoodBreadCrumb = {
		"golden crumbs hop round its head",
		"Pop:BreadCrumb s2.4 @Mouth | Fount:BreadCrumb s.8 n12 t.15 @Sky | Rise:Motif s.7 n8 t.25 cA",
	},
	FoodTaco = {
		"a glowing taco shell snaps shut round it and rings",
		"Pop:Taco s2.6 @Mouth | Pop:Taco s6.5 t.2 d.5 | Dome s8 d.7 t.2 c#FFC84A | Ring s10 t.3 c#FFC84A",
	},
	FoodBanana = {
		"it skids, a yellow streak under its feet",
		"Pop:Banana s2.6 @Mouth | Slash s9 n2 t.15 c#FFE23A @Ground | Wave s9 t.2 c#FFE23A | Halo:Star5 s.8 n3 t.3 d1 c#FFE23A @Sky",
	},
	FoodNoodles = {
		"a noodle whirl winds round it",
		"Pop:Noodles s2.6 @Mouth | Floor:Vortex s10 v420 t.1 d1.1 c#FFE08A | Halo:Silk s1.7 n4 t.1 d1.1 c#FFE08A | Wave s10 t.8 c#FFE08A",
	},
	FoodIceCream = {
		"brain freeze: ice snaps shut on its head and pops off",
		"Pop:IceCream s2.6 @Mouth | Pop:Snowflake s5 t.2 c#CFF6FF @Sky | Smoke s1.8 n8 t.2 cW @Sky | Burst:IceSpike s.9 n14 t.65 c#8FE9FF @Sky | Ring s7 t.65 cW @Sky",
	},
	FoodHotSauce = {
		"it turns red and fire shoots from its mouth",
		"Pop:HotSauce s2.6 @Mouth | Glow s7 t.1 d.8 c#FF3B1F | Spray:Flame s1.8 n24 v22 t.25 c#FF7A1F @Mouth | Burst:Smoke s1.8 n10 t.4 cW @Sky",
	},
	FoodSushi = {
		"two clean cuts cross in the air",
		"Pop:Sushi s2.6 @Mouth | Slash s9 n1 t.2 cW | Slash s9 n1 t.32 cS | Flash s6 t.32 cW | Fall:Bit s.9 n8 t.35",
	},
	FoodPizza = {
		"melted cheese drips and sets into a golden plate",
		"Pop:Pizza s2.8 @Mouth | Fall:Beamlet s2.6 n14 t.1 c#FFCF4A v14 | Pop:ShieldHex s6.5 t.55 c#FFCF4A | Wave s11 t.55 c#FFCF4A",
	},
	FoodEnergySoda = {
		"fizz, lightning, and it shakes into a blur",
		"Pop:EnergySoda s2.6 @Mouth | Rise:Bubble s.8 n24 t.1 c#FF8AE0 v14 | Burst:Bolt s1.2 n14 t.2 c#FFF25A | Ring s7 t.2 c#FF4FC4 | Ring s9 t.35 c#4FE8FF",
	},
	FoodDragonFruit = {
		"it burps a curl of pink fire",
		"Pop:DragonFruit s2.6 @Mouth | Spray:Flame s2 n20 v20 t.2 c#FF3E9A @Mouth | Halo:Flame s1.4 n3 t.3 d1 c#FF3E9A | Burst:Ember s.7 n14 t.4 c#FFB8E0 @Mouth",
	},
	FoodLuckyTaco = {
		"four-leaf clovers spin round it",
		"Pop:LuckyTaco s2.8 @Mouth | Halo:LuckyTaco s1.1 n5 d1.4 | Rise:Star4 s1 n14 t.2 c#7DFF8A | Ring s9 t.2 c#7DFF8A",
	},
	FoodGoldenBurger = {
		"a golden sunrise opens behind it",
		"Pop:GoldenBurger s3.2 @Mouth | Pop:Corona s13 t.25 d1.1 c#FFD23F | Pillar s3.4 t.25 d.9 c#FFE27A | Fall:Star4 s1.1 n20 t.4 d.9 c#FFD23F | Wave s15 t.25 c#FFD23F",
	},
	FoodStarCandy = {
		"all the light goes in, silence, and it explodes",
		"Pop:StarCandy s2.8 @Mouth | Suck:Ember s1 n24 t.1 c#FF9A3C | Flash s14 t.55 cW | Wave s19 t.55 c#FF7A1F | Burst:Ember s1.3 n26 t.55 c#FF9A3C | Pop:Corona s11 t.55 c#FFD23F",
	},
	FoodMoonCheese = {
		"night falls round it and a huge crescent rises",
		"Pop:MoonCheese s2.8 @Mouth | Glow s13 t.1 d1.2 c#0A1230 | Pop:Crescent s8 t.25 d1.1 cW | Halo:Crescent s1 n5 t.25 d1.2 c#E8B84A | Floor:MoonSigil s13 t.3 d1.2 cW",
	},
	FoodNebulaSmoothie = {
		"pink and violet clouds pour out, stars light in them",
		"Pop:NebulaSmoothie s2.8 @Mouth | Smoke s3.4 n14 t.15 c#FF6EC7 | Smoke s3.8 n14 t.3 c#A55AF0 | Halo:Silk s2.2 n4 t.3 d1.1 c#FFC4EC | Rise:Star4 s1 n18 t.5 cW",
	},
	FoodBlackHoleDonut = {
		"the hole swallows everything near it and spits it back",
		"Pop:BlackHoleDonut s3 @Mouth | Pop:Vortex s10 t.1 d.7 v600 c#FF9A3C | Suck:Motif s1 n28 t.1 | Ring s16 t.8 c#FF9A3C | Burst:Motif s1.1 n22 t.8 cA | Flash s9 t.8 cW",
	},

	ComboStreetFeast = {
		"a night market lights up, plates land in a ring",
		"Floor:Sigil s15 d1.5 c#FFB347 | Fall:Taco s1.4 n7 | Fall:Noodles s1.4 n7 t.15 | Rise:Glow s1.4 n10 c#FF9A3C v5 | Wave s16 t.4 c#FFB347",
	},
	ComboSweetSlip = {
		"a frozen banana slide carries it round",
		"Slash s13 n1 c#FFF07A @Ground | Floor:Vortex s13 v420 d1.1 c#CFF6FF | Pop:Banana s5 t.15 | Burst:IceCream s1.2 n6 t.5 | Burst:Snowflake s1.1 n20 t.5 cW",
	},
	ComboSnackBox = {
		"a box of light bursts open full of snacks",
		"Pillar s4.6 d.8 cA | Fount:BreadCrumb s1.1 n8 t.1 | Fount:Taco s1.3 n5 t.1 | Fount:Banana s1.3 n5 t.1 | Rise:Plus s1 n12 t.3 c#7DFFB0 | Wave s13 cA",
	},
	ComboSpicyTaco = {
		"a burning taco races round it",
		"Halo:Taco s2.6 n2 d1.2 v420 | Halo:Flame s1.9 n6 d1.2 v420 c#FF7A1F | Wave s15 t.45 c#FF4A1A | Burst:Flame s1.4 n18 t.45 c#FFB01F",
	},
	ComboFireRoll = {
		"it curls into a black and red wheel of fire",
		"Floor:Vortex s13 v650 d1.1 c#FF5A1F | Halo:Flame s2.4 n7 d1.1 v500 c#FF3B1F | Burst:Sushi s1.2 n6 t.55 | Burst:Ember s1.1 n26 t.55 c#FFD23F | Burst:Smoke s2.4 n10 t.6 c#4A3A3A",
	},
	ComboPartyNight = {
		"coloured spots, notes and confetti on the beat",
		"Fall:Prism s1 n16 c#FF4FC4 | Fall:Prism s1 n16 t.2 c#4FE8FF | Fall:Prism s1 n16 t.4 c#FFF25A | Rise:Note s1.3 n12 cA | Wave s12 c#FF4FC4 | Wave s16 t.25 c#4FE8FF | Wave s20 t.5 c#FFF25A",
	},
	ComboTropicalInferno = {
		"a volcano with palms erupts under it",
		"Pillar s4.2 d.9 c#FF7A1F | Pop:Tree s8 t.2 d1 c#5BD66B @Ground | Fount:Flame s2.2 n22 t.1 c#FF5A2E | Fount:DragonFruit s1.5 n6 t.3 | Wave s17 t.2 c#FF3E9A | Floor:Crack s13 d1.2 c#FFB01F",
	},
	ComboCosmicDiner = {
		"a flying diner beams dinner down",
		"Pop:Planet s7 d1.3 c#4FE8FF @Sky | Pillar s4.6 d1.1 c#4FE8FF | Fall:GoldenBurger s2.6 n3 t.2 | Fall:MoonCheese s1.8 n5 t.3 | Wave s17 t.55 c#FFD23F",
	},
	ComboStarfall = {
		"shooting stars rain into a dark pool and leap out again",
		"Fall:Comet s2.8 n14 c#FFF07A | Fall:Comet s2.8 n14 t.25 c#FF9AD8 | Floor:Vortex s16 v300 d1.5 c#8A5CFF | Wave s20 t.55 c#FFF07A | Fount:Star5 s1.4 n24 t.7 c#FFF07A | Flash s10 t.55 cW",
	},
	ComboBigBang = {
		"five lights fall together, white, then a new universe",
		"Halo:Glow s2 n5 d.8 cA | Suck:Star4 s1.5 n40 cW | Flash s28 t.85 cW | Wave s32 t.85 c#FFD23F | Wave s24 t.95 c#FF6EC7 | Wave s17 t1.05 c#4FE8FF | Pop:Galaxy s20 t.9 d1.8 v60 cS | Fall:Star4 s1.5 n34 t1.2 d1.2 cW",
	},

	-- Food powers. {shapes} and colours still come from the line or its mutation.
	PowerCrumbToss = {
		"golden crumbs hop at the foe like hail",
		"Orb:BreadCrumb s2.6 | Spray:BreadCrumb s1.1 n20 v44 | Pop:HitStar s4.5 t.3 c#FFD98A @Hit d.3 | Burst:BreadCrumb s1 n16 t.3 @Hit | Burst:Bit s.8 n12 t.3 @Hit | Wave s9 t.3 @HitGround",
	},
	PowerShellUp = {
		"a giant taco shell closes over it and rings",
		"Pop:Taco s7 d.5 | Dome s8 d1 t.15 c#FFC84A | Wave s10 t.15 c#FFC84A | Burst:Motif s.7 n10 t.2",
	},
	PowerSlipKick = {
		"a yellow kick arc; the foe slips on a peel",
		"Slash s10 n2 c#FFE23A @Hit | Pop:Banana s4.4 @Hit t.1 | Burst:HitStar s1 n8 c#FFE23A @Hit | Wave s11 @HitGround | Burst:Bit s.9 n14 @Hit | Halo:Star5 s.9 n3 t.3 d1 c#FFE23A @Hit",
	},
	PowerSlurp = {
		"noodles spin in from all sides and turn into health",
		"Suck:Noodles s1.2 n5 | Floor:Vortex s8 v240 c#FFE08A d1 | Rise:Plus s.9 n10 t.4 c#7DFFB0 | Glow s5 t.4 cS",
	},
	PowerFrostJab = {
		"a cold punch; ice snaps shut round the fist mark",
		"Pop:IceCream s2.6 @RightHand | Slash s6 n1 c#8FE9FF @Hit | Pop:Snowflake s6 c#CFF6FF @Hit d.6 | Burst:IceSpike s1 n12 c#8FE9FF @Hit | Smoke s2 n6 cW @Hit",
	},
	PowerPepperBurst = {
		"a red hot stream, then fire that stays",
		"Beam s2.4 d.5 c#FF4A1A | Spray:Flame s1.8 n20 v36 c#FF8A1F | Burst:Ember s.8 n16 t.1 c#FFD23F @Hit | Wave s10 t.1 c#FF4A1A @HitGround | Burst:Motif s.8 n8 t.1 @Hit",
	},
	PowerBladeRoll = {
		"it rolls through; three clean white cuts appear late",
		"Trail:Sushi s1 n10 d.3 | Slash s9 n1 cW @Hit | Slash s9 n1 t.09 cS @Hit | Slash s10 n1 t.18 cA @Hit | Flash s5 t.18 @Hit | Burst:Bit s.8 n12 t.18 @Hit",
	},
	PowerCheeseWall = {
		"melted cheese rises, stretches and sets into a wall",
		"Fount:Pizza s1.2 n4 | Rise:Beamlet s4 n12 c#FFC93A v9 | Dome s9 d1.2 t.2 c#FFC93A | Wave s11 t.2 c#FFC93A | Burst:Motif s.7 n8 t.3",
	},
	PowerSugarRush = {
		"fizz, lightning and speed lines all over it",
		"Pop:EnergySoda s3 | Burst:Bolt s1.1 n12 c#FFF25A | Rise:Bubble s.7 n18 c#FF8AE0 | Ring s8 t.1 c#FF4FC4 | Rise:Spark s2 n10 t.1 cW",
	},
	PowerDragonBreath = {
		"a pink fire cone with seeds in it",
		"Spray:Flame s2.6 n30 v34 c#FF3E9A | Spray:Ember s.7 n16 v40 c#FFB8E0 | Burst:DragonFruit s1 n5 t.15 @Hit | Wave s14 t.15 c#FF3E9A @HitGround | Flash s8 t.15 c#FFB8E0 @Hit",
	},
	PowerGoldenAge = {
		"a golden sunrise behind it, everything heals",
		"Pop:Corona s13 d1 c#FFD23F | Pillar s4 d.8 c#FFE27A | Rise:Plus s1 n14 c#FFF3B0 t.1 | Fall:Star4 s1 n20 d.8 c#FFE27A | Wave s14 c#FFD23F",
	},
	PowerSupernovaBurst = {
		"it all goes dark and small, then the biggest ring",
		"Suck:Ember s1 n26 c#FF7A1F | Flash s18 t.35 cW | Wave s26 t.35 c#FF9A3C | Wave s18 t.42 cW | Burst:Ember s1.4 n30 t.35 c#FF7A1F | Pop:Corona s14 t.35 c#FFD23F d.7",
	},
	PowerEclipseStrike = {
		"a black sun covers the foe, one diamond flash strikes",
		"Pop:Corona s10 d1 c#DCE4F2 @Hit | Pop:Glow s7 d.8 c#0A0A18 @Hit | Pop:Star4 s8 t.45 cW @Hit d.35 | Pillar s2 t.45 d.4 cW @HitGround | Burst:Crescent s1 n10 t.45 c#E8B84A @Hit",
	},
	PowerNebulaVeil = {
		"silk and violet cloud wrap round it, flames go out",
		"Smoke s3.4 n14 c#A55AF0 | Halo:Silk s2.2 n4 d1 c#FF6EC7 | Dome s9 d1.2 c#C58AFF | Rise:Star4 s.8 n14 t.2 cW",
	},
	PowerEventHorizon = {
		"a black hole opens on the foe, pulls, and snaps shut",
		"Pop:Vortex s10 d.8 v400 c#FF9A3C @Hit | Pop:Glow s4 d.8 c#000000 @Hit | Suck:Spark s2.4 n34 c#FFF1D6 @Hit | Ring s18 t.8 c#FF9A3C @Hit | Flash s9 t.8 cW @Hit",
	},
	PowerSnackToss = {
		"mixed snacks rain on the foe",
		"Spray:BreadCrumb s1.1 n12 v40 | Spray:Taco s1.6 n6 v40 | Spray:Banana s1.6 n6 v38 | Pop:HitStar s5 t.3 cA @Hit d.3 | Burst:Bit s.9 n14 t.3 @Hit | Burst:BreadCrumb s1 n8 t.3 @Hit",
	},
	PowerLunchSlam = {
		"a giant burger-sized hit mark",
		"Pop:HitStar s6 cA @Hit d.35 | Wave s12 @HitGround | Floor:Crack s8 d.7 @HitGround | Smoke s2 n8 @HitGround cS | Burst:Taco s.9 n4 @Hit",
	},
	PowerStreetFeast = {
		"a table of light lands; plates burst in a ring",
		"Floor:Sigil s14 d1.2 c#FFB347 @HitGround | Fall:Taco s1.5 n6 @Hit | Fall:Noodles s1.5 n6 t.1 @Hit | Wave s16 t.35 c#FFB347 @HitGround | Flash s8 t.35 @Hit | Rise:Smoke s1.8 n8 t.4 cW @HitGround",
	},
	PowerSweetSlip = {
		"a frozen banana slide sweeps the foe off its feet",
		"Beam s3 d.5 c#FFF07A | Spray:Snowflake s.9 n16 v36 c#CFF6FF | Pop:Banana s4 t.2 @Hit | Slash s9 n1 t.2 c#8FE9FF @Hit | Burst:IceCream s1 n5 t.2 @Hit | Halo:Star5 s.8 n3 t.3 d1 c#FFE23A @Hit",
	},
	PowerSnackBox = {
		"a gift box of light opens, snacks heal it",
		"Pillar s4 d.7 c#7DFFB0 | Fount:BreadCrumb s.9 n6 | Fount:Taco s1.1 n4 | Fount:Banana s1.1 n4 | Rise:Plus s1 n12 t.2 c#7DFFB0 | Wave s10 cA",
	},
	PowerSpicyTaco = {
		"a burning taco spins like a blade, comes back",
		"Orb:Taco s3 | Trail:Flame s1.6 n30 d.35 c#FF7A1F | Slash s10 n2 t.25 c#FF4A1A @Hit | Burst:Flame s1.4 n16 t.25 c#FFB01F @Hit | Wave s12 t.25 c#FF7A1F @HitGround",
	},
	PowerFireRoll = {
		"a black and red wheel of fire leaves a burning line",
		"Orb:Sushi s3 | Trail:Flame s2.2 n40 d.4 c#FF4A1A | Floor:Vortex s9 t.25 v500 c#FF7A1F d.7 @HitGround | Burst:Ember s.9 n24 t.25 c#FFD23F @Hit | Smoke s2.4 n8 t.3 c#3A2A2A @Hit",
	},
	PowerPartyNight = {
		"coloured spots, notes and confetti on the beat",
		"Fall:Prism s.8 n10 c#FF4FC4 | Fall:Prism s.8 n10 t.15 c#4FE8FF | Fall:Prism s.8 n10 t.3 c#FFF25A | Rise:Note s1.2 n10 cA | Wave s10 c#FF4FC4 | Wave s14 t.25 c#4FE8FF",
	},
	PowerTropicalInferno = {
		"a volcano of fruit and fire opens under the foe",
		"Pillar s5 d.7 c#FF5A2E @HitGround | Fount:Flame s2.4 n24 c#FF7A1F @HitGround | Fount:DragonFruit s1.4 n5 t.1 @HitGround | Fount:Leaf s1.4 n14 t.1 c#5BD66B @HitGround | Wave s18 c#FF3E9A @HitGround | Floor:Crack s12 d1 c#FFB01F @HitGround",
	},
	PowerCosmicDiner = {
		"a neon beam, and a car-sized burger lands",
		"Pillar s6 d.6 c#4FE8FF @HitGround | Fall:GoldenBurger s6 n1 t.1 @Hit | Wave s18 t.4 c#FFD23F @HitGround | Burst:MoonCheese s1.3 n8 t.4 @Hit | Pop:HitStar s8 t.4 cA d.35 @Hit | Floor:Crack s12 t.4 d.8 @HitGround",
	},
	PowerStarfall = {
		"stars fall in lines into a dark ring and shoot back up",
		"Floor:Vortex s16 d1.4 v300 c#8A5CFF @HitGround | Fall:Comet s2.4 n10 c#FFF07A @Hit | Fall:Comet s2.4 n10 t.25 c#FF9AD8 @Hit | Wave s20 t.6 c#FFF07A @HitGround | Fount:Star5 s1.4 n20 t.7 c#FFF07A @HitGround | Flash s12 t.6 cW @Hit",
	},
	PowerBigBang = {
		"five lights fall together, silence, then a new universe",
		"Suck:Star4 s1.6 n40 cW @Hit | Halo:Glow s1.6 n5 d.7 cA @Hit | Flash s30 t.8 cW @Hit | Wave s34 t.8 c#FFD23F @HitGround | Wave s26 t.9 c#FF6EC7 @HitGround | Wave s18 t1 c#4FE8FF @HitGround | Pop:Galaxy s18 t.85 d1.4 v60 c#C8A8FF @Hit | Burst:Star4 s1.4 n40 t.8 cW @Hit",
	},
}

-- The two powers every creature of an element has, and small things it is made of.
local Elements: { [string]: Rows } = {
	Fire = {
		PowerFirst = {
			"Flame Burst: a rolling fireball blows up on the foe",
			"Suck:Ember s.9 n16 cA @Mouth | Orb:Flame s4 | Trail:Flame s1.8 n36 d.3 | Flash s13 t.27 @Hit | Wave s17 t.27 @HitGround | Burst:Flame s2 n24 t.27 @Hit | Burst:Motif s1.2 n10 t.27 cA @Hit | Smoke s3 n10 t.35 c#4A3A3A @Hit",
		},
		PowerSecond = {
			"Scorch: a long hot beam, then the ground burns under the foe",
			"Beam s4 d.8 | Spray:Flame s2 n26 v36 cS | Floor:SunSigil s13 t.2 d1.6 @HitGround | Fount:Flame s2 n26 t.25 @HitGround | Burst:Ember s1 n22 t.25 cA @Hit | Wave s15 t.25 @HitGround",
		},
	},
	Water = {
		PowerFirst = {
			"Splash Shot: a spinning ball of water bursts in a crown",
			"Suck:Drop s.8 n14 cS @Mouth | Orb:Drop s3.8 cS | Trail:Bubble s1 n34 d.3 cS | Flash s10 t.27 @Hit | Pop:Splash s12 t.27 cS @HitGround | Burst:Drop s1 n26 t.27 cS @Hit | Wave s17 t.27 @HitGround | Burst:Motif s1.2 n12 t.3 cA @Hit",
		},
		PowerSecond = {
			"Tidal Rest: water climbs round it and closes its wounds",
			"Pillar s6 d1 cS | Pop:Splash s11 cS @Ground | Wave s15 | Rise:Bubble s1.1 n24 cS | Rise:Plus s1.1 n14 t.3 c#7DFFB0 | Suck:Motif s1 n14 t.5 cA | Floor:Sigil s14 d1.6 cS",
		},
		ShieldBreak = {
			"the water shield bursts and rains down",
			"Pop:Bubble s11 d.2 cW | Burst:Drop s1 n26 cS | Burst:Motif s1.1 n10 cA | Ring s13 | Fall:Drop s.7 n20 t.25 cS",
		},
		Cleanse = {
			"a wave washes the flames off, they hiss out",
			"Pop:Splash s9 cS @Ground | Wave s15 cS | Burst:Drop s1 n22 cS | Burst:Smoke s1.8 n10 t.2 cW",
		},
	},
	Nature = {
		PowerFirst = {
			"Leaf Whip: green lashes cut from both sides",
			"Fount:Leaf s1.4 n12 @Ground | Slash s12 n1 t.1 @Hit | Slash s12 n1 t.2 cS @Hit | Slash s14 n1 t.32 cA @Hit | Burst:Leaf s1.6 n26 t.32 @Hit | Burst:Motif s1.2 n10 t.32 cA @Hit | Flash s9 t.32 @Hit | Wave s15 t.32 @HitGround",
		},
		PowerSecond = {
			"Regrow: a garden opens under it and life flows back",
			"Floor:LeafSigil s15 d1.6 | Floor:Lotus s11 t.15 d1.4 cA | Fount:Leaf s1.6 n22 @Ground | Rise:Plus s1.1 n16 t.25 c#7DFFB0 | Rise:Petal s1.1 n16 t.3 cA | Pillar s4 d.9 cS | Wave s16",
		},
	},
	Earth = {
		PowerFirst = {
			"Rock Toss: it tears a boulder out of the floor and throws it",
			"Fount:Rock s1.3 n12 @Ground | Floor:Crack s8 d.8 cA | Orb:Rock s4.6 | Flash s10 t.27 @Hit | Burst:Rock s2 n20 t.27 @Hit | Floor:Crack s14 t.27 d1.4 cA @HitGround | Wave s17 t.27 @HitGround | Smoke s3.4 n14 t.3 cS @HitGround",
		},
		PowerSecond = {
			"Stone Skin: slabs fly in and lock on",
			"Floor:RockSigil s14 d1.6 | Suck:Rock s1.6 n20 | Ring s8 t.4 cS | Ring s10 t.55 cS | Ring s13 t.7 cA | Flash s8 t.7 cS | Smoke s2.6 n12 t.7 cS @Ground | Halo:Rock s1.8 n5 t.7 d1",
		},
	},
	Electric = {
		PowerFirst = {
			"Zap: one jagged bolt, straight through",
			"Suck:Bolt s1 n14 d.3 | Beam s3 d.18 | Beam s4.6 d.14 t.24 cS | Pop:Bolt s8 t.05 cA @Hit d.35 | Flash s12 t.05 cW @Hit | Burst:Bolt s1.6 n20 t.05 @Hit | Burst:Spark s2.4 n20 t.24 cS @Hit | Wave s14 t.24 @HitGround",
		},
		PowerSecond = {
			"Shock: lightning falls from the sky and holds the foe",
			"Floor:BoltSigil s15 d1.5 @HitGround | Pillar s4 d.2 t.15 cW @HitGround | Pillar s6 d.35 t.38 @HitGround | Pop:Bolt s11 t.38 cS @Hit d.4 | Flash s16 t.38 cW @Hit | Halo:Bolt s1.6 n6 t.45 d1.2 cA @Hit | Burst:Spark s3 n28 t.38 cS @Hit | Wave s19 t.38 @HitGround",
		},
		Cleanse = {
			"a jolt runs over it and throws the flames off",
			"Burst:Bolt s1.3 n16 | Ring s11 cS | Ring s14 t.12 cA | Burst:Smoke s1.6 n8 cW | Flash s6 cW",
		},
	},
	Ice = {
		PowerFirst = {
			"Icicle Toss: a spear of ice flies, sticks, cracks and bursts",
			"Suck:Snowflake s1 n16 cW @RightHand | Orb:IceSpike s5 | Trail:Snowflake s1 n34 d.3 cW | Pop:Crack s7 t.27 cW @Hit d.3 | Burst:IceSpike s1.9 n26 t.4 @Hit | Flash s11 t.4 cS @Hit | Wave s16 t.4 @HitGround | Burst:Motif s1.1 n10 t.4 cA @Hit",
		},
		PowerSecond = {
			"Deep Freeze: frost runs to the foe and ice closes round it",
			"Beam s1.8 d.4 cS | Floor:SnowSigil s15 t.15 d1.8 @HitGround | Fount:IceSpike s2.8 n16 t.2 cS v14 @HitGround | Dome s10 t.3 d1.5 @Hit | Smoke s3.4 n12 t.3 cW @HitGround | Pop:Snowflake s8 t.35 cW @Hit d1.1",
		},
		ShieldBreak = {
			"the ice shield splits and drops in slabs",
			"Pop:Crack s10 cW d.3 | Burst:ShieldHex s1.5 n12 | Burst:IceSpike s1.4 n20 cS | Ring s13 cW",
		},
		Cleanse = {
			"a ring of snow puts the flames out",
			"Wave s15 cW | Burst:Snowflake s1.1 n22 cS | Burst:Smoke s1.8 n10 cW | Pop:Snowflake s6 t.15",
		},
	},
	Wind = {
		PowerFirst = {
			"Gust: a tumbling whirl of wind lifts the foe",
			"Orb:Vortex s5 cS | Trail:Silk s1.5 n26 d.3 cS | Pop:Vortex s11 t.27 v700 @Hit d.7 | Floor:Vortex s14 t.27 v600 d1 cS @HitGround | Burst:Motif s1.3 n20 t.27 @Hit | Rise:Silk s2 n12 t.35 v16 cS @HitGround | Ring s14 t.27 cS @Hit",
		},
		PowerSecond = {
			"Tailwind: the wind takes its side and streams round it",
			"Floor:Vortex s15 v500 d1.4 | Halo:Silk s2.4 n5 d1.3 v420 cS | Rise:Arrow s1.6 n12 t.2 cA v14 | Rise:Motif s1.1 n18 v15 | Wave s16 cS | Ring s11 t.3 cA",
		},
		Cleanse = {
			"a whirl of clean air blows the flames away",
			"Floor:Vortex s13 v700 d.8 cS | Burst:Motif s1.1 n20 | Ring s12 cW | Burst:Smoke s1.6 n10 cW",
		},
	},
	Metal = {
		PowerFirst = {
			"Iron Bash: one hammer blow, sparks to the sky",
			"Pop:Hammer s6 d.3 cS @RightHand | Pop:HitStar s8 t.2 cA @Hit d.35 | Flash s12 t.2 cW @Hit | Burst:Spark s3.4 n34 t.2 cA @Hit | Floor:Crack s14 t.2 d1.2 cA @HitGround | Wave s18 t.2 @HitGround | Ring s13 t.2 cS @Hit | Burst:Motif s1.4 n10 t.2 @Hit",
		},
		PowerSecond = {
			"Steel Plate: plates slam on, one, two, three",
			"Suck:ShieldHex s1.8 n16 | Pop:ShieldHex s5 t.3 cS d.3 | Pop:ShieldHex s7.5 t.5 cS d.3 | Pop:ShieldHex s10 t.7 d.8 | Ring s8 t.3 cA | Ring s11 t.5 cA | Ring s14 t.7 cA | Burst:Spark s2.4 n24 t.7 cA | Floor:GearSigil s14 d1.7",
		},
		ShieldBreak = {
			"plates fly off and ring on the floor",
			"Pop:Crack s9 cW d.3 | Burst:ShieldHex s1.7 n14 | Burst:Spark s2.6 n24 cA | Ring s13 cS | Fount:Motif s1.2 n10 t.1",
		},
	},
	Magma = {
		PowerFirst = {
			"Lava Lob: a glowing lump lands and splashes fire",
			"Fount:Ember s1 n14 @Mouth | Orb:Rock s4.6 | Trail:Flame s2 n36 d.3 cS | Flash s14 t.27 @Hit | Fount:Flame s2.2 n24 t.27 cS @HitGround | Burst:Rock s1.7 n18 t.27 @Hit | Floor:Crack s15 t.27 d1.6 cS @HitGround | Wave s18 t.27 @HitGround",
		},
		PowerSecond = {
			"Melt: the floor turns to lava under the foe",
			"Floor:Crack s16 d1.8 cS @HitGround | Floor:Glow s15 t.1 d1.7 @HitGround | Pillar s6 t.25 d.7 @HitGround | Fount:Ember s1.4 n30 t.25 cS @HitGround | Fount:Flame s2.6 n24 t.25 @HitGround | Smoke s4 n12 t.4 c#4A3030 @Hit | Wave s18 t.25 @HitGround",
		},
	},
	Poison = {
		PowerFirst = {
			"Stink Cloud: a fat bubbling cloud swallows the foe",
			"Spray:Smoke s2.6 n16 v28 | Spray:Slime s1.2 n14 v36 cS | Smoke s5 n16 t.2 @Hit | Smoke s4 n12 t.3 cA @Hit | Burst:Bubble s1.4 n20 t.2 cS @Hit | Burst:Slime s1.6 n16 t.2 @Hit | Wave s16 t.2 cA @HitGround",
		},
		PowerSecond = {
			"Toxic Sock: a dripping bundle splats and keeps eating",
			"Orb:Slime s4.4 | Trail:Bubble s1.1 n30 d.3 cS | Floor:Slime s13 t.27 d1.6 @HitGround | Burst:Slime s2 n26 t.27 @Hit | Flash s8 t.27 cS @Hit | Rise:Bubble s1.4 n22 t.4 cA @HitGround | Smoke s3.4 n12 t.4 cA @Hit | Wave s15 t.27 @HitGround",
		},
	},
	Light = {
		PowerFirst = {
			"Bright Beam: a clean ray, wide as the creature",
			"Suck:Star4 s1 n20 d.3 cS | Pop:Sigil s6 d.7 v200 cS @Mouth | Beam s5 d.7 t.1 | Beam s2.4 d.7 t.1 cW | Flash s15 t.15 cW @Hit | Pop:Corona s12 t.15 @Hit d.7 | Burst:Star4 s1.6 n24 t.15 cS @Hit | Wave s17 t.15 @HitGround",
		},
		PowerSecond = {
			"Glow Guard: a globe of light with slow turning rings",
			"Dome s10 d1.6 | Floor:SunSigil s15 d1.7 | Halo:Star4 s1.6 n6 d1.5 cS | Pop:Corona s13 d1.1 cS | Wave s16 cS | Rise:Motif s1 n14 t.2 cA",
		},
	},
	Shadow = {
		PowerFirst = {
			"Night Swipe: three claw marks tear the air open",
			"Smoke s3 n12 c#1A0E33 | Pop:Glow s9 d.7 c#0A0616 @Hit | Slash s13 n1 t.12 @Hit | Slash s13 n1 t.2 cS @Hit | Slash s15 n1 t.28 cA @Hit | Pop:ClawPrint s9 t.28 cS @Hit d.5 | Burst:Motif s1.3 n20 t.28 @Hit | Wave s16 t.28 @HitGround",
		},
		PowerSecond = {
			"Dark Veil: night closes round it, only eyes look out",
			"Smoke s4.4 n18 c#1A0E33 | Dome s10 t.15 d1.5 | Floor:MoonSigil s15 d1.7 cS | Pop:Eye s4.6 t.35 cS d1.1 | Halo:Smoke s2.6 n6 d1.5 | Ring s13 t.15 cS",
		},
	},
	Sound = {
		PowerFirst = {
			"Loud Note: rings of sound hit one after another",
			"Pop:Note s5 cS @Mouth d.4 | Orb:Note s4 | Trail:RingThin s4 n30 d.25 cS | Ring s8 t.27 @Hit | Ring s12 t.36 cS @Hit | Ring s16 t.45 cA @Hit | Burst:Note s1.7 n18 t.27 @Hit | Flash s9 t.27 @Hit | Wave s16 t.3 @HitGround",
		},
		PowerSecond = {
			"Big Blast: the speakers of the world go off at once",
			"Suck:Note s1.2 n18 | Floor:NoteSigil s16 d1.6 @HitGround | Beam s6 d.35 t.3 cS | Flash s14 t.35 cW @Hit | Wave s14 t.35 @HitGround | Wave s20 t.47 cS @HitGround | Wave s26 t.59 cA @HitGround | Ring s18 t.4 @Hit | Halo:Bell s1.6 n5 t.5 d1.2 cA @Hit | Burst:Note s1.8 n24 t.35 @Hit",
		},
	},
	Mind = {
		PowerFirst = {
			"Brain Wave: rippling rings run into the foe's head",
			"Pop:Eye s5 cS @Sky d.7 | Beam s3 d.7 | Trail:RingThin s4 n12 d.5 @Mouth cS | Pop:Vortex s10 t.12 v500 @Hit d.8 | Ring s9 t.15 cS @Hit | Ring s13 t.3 @Hit | Ring s17 t.45 cA @Hit | Burst:Motif s1.4 n18 t.15 cS @Hit",
		},
		PowerSecond = {
			"Calm Sip: it breathes out, everything slows, it heals",
			"Floor:EyeSigil s15 d1.8 | Wave s11 cS | Wave s15 t.35 cS | Wave s19 t.7 | Halo:Petal s1.4 n6 d1.6 cS | Rise:Plus s1.1 n16 t.3 c#7DFFB0 | Rise:Motif s1.1 n14 t.2 cA | Glow s8 d1.4 cS",
		},
	},
	Cosmic = {
		PowerFirst = {
			"Star Drop: the sky opens and one great star falls",
			"Floor:Sigil s14 d.5 cA @HitGround | Fall:Comet s7 n1 t.05 @Hit | Fall:Star4 s1.6 n16 t.1 cS @Hit | Flash s16 t.35 cW @Hit | Wave s22 t.35 @HitGround | Floor:Crack s15 t.35 d1.4 cA @HitGround | Burst:Motif s1.6 n26 t.35 cS @Hit | Pop:Galaxy s13 t.4 v90 d1 cA @Hit",
		},
		PowerSecond = {
			"Gravity Up: stones and stars rise and rings sink into it",
			"Floor:Galaxy s15 v200 d1.5 cA | Rise:Rock s1.1 n14 v7 c#8A8FB8 | Suck:Motif s1.1 n22 t.2 | Ring s15 t.2 cS | Ring s11 t.4 cS | Ring s7 t.6 cA | Halo:Planet s1.5 n4 d1.4 cA | Glow s7 t.6 d.6 cS",
		},
	},
}
-- Rows a line adds on top of every food and every combo it shares with the others.
local Twists = { "FoodTwist", "ComboTwist" }

local Lines: { [string]: Rows } = {}

Lines.LunarDrakino = {
	EggAura = {
		"a constellation glows, small stars circle the gem",
		"Aura:Star4 s.8 n7 cS | Halo:Star5 s.8 n4 cA | Trail:Constellation s6 n.4 @Chest cS | Trail:RingThin s6 n.8 @Ground",
	},
	EggWobble = {
		"star light leaks out of the cracks",
		"Burst:Spark s2.4 n18 cS | Glow s7 cS | Fount:Star5 s.7 n10 cA | Wave s8",
	},
	EggHatch = {
		"the cracks draw a dragon constellation, the shell flies off as shooting stars",
		"Pop:Constellation s7 d.7 cS | Flash s9 t.3 | Burst:Comet s1.8 n14 t.3 cA | Wave s12 t.3 | Fall:Star4 s.8 n14 t.45 d.6 cS",
	},
	Idle = { "tiny stars drift out of the wings", "Aura:Star4 s.8 n7 cS | Aura:Star5 s.6 n3 cA" },
	Walk = {
		"a glowing star paw print under each step",
		"Floor:Print s3 d1.2 cS | Fount:Star4 s.6 n7 @Ground cA | Wave s5",
	},
	Run = {
		"a comet tail streams behind it",
		"Trail:Comet s1.6 n12 cS | Trail:Star4 s.7 n16 cA | Trail:Glow s1.8 n14",
	},
	Happy = {
		"a ring of gold stars bursts and rains back",
		"Burst:Star5 s1 n16 cA | Ring s8 cS | Fall:Star4 s.7 n12 t.35 d.5 cW",
	},
	Bored = {
		"it sneezes a puff of stardust",
		"Spray:Star4 s.9 n26 v16 @Mouth cA | Smoke s1.6 n8 @Mouth cS | Pop:HitStar s3 @Mouth cS d.25",
	},
	EatBite = {
		"each bite pops two stars out",
		"Burst:Star5 s.7 n8 @Mouth cA | Flash s3 @Mouth cS",
	},
	LevelUp = {
		"a star rises through it and opens over its head",
		"Floor:Sigil s9 d1.2 | Rise:Star5 s1 n12 cA | Pillar s2.6 d.6 cS | Pop:Star5 s3.4 t.45 cA @Sky",
	},
	EvolveBaby = {
		"it rolls out in a shower of shooting stars",
		"Pillar s4 d.8 cS | Flash s11 | Burst:Comet s2 n16 cA | Floor:Sigil s8 d1.5 | Fall:Star5 s.8 n14 t.3 d.8",
	},
	EvolveGrown = {
		"it chases its tail into a comet ring; blue dust blasts out, gold armour clicks on",
		"Floor:Vortex s12 v500 d1 cS | Halo:Comet s1.8 n3 d.8 cA | Flash s14 t.8 | Wave s18 t.8 | Burst:Star5 s1.2 n22 t.8 cA | Smoke s3 n12 t.8 cS | Ring s7 t1.1 cA | Ring s7 t1.3 cA",
	},
	EvolveApex = {
		"one star falls, it leaps into the flash, a constellation circle fills the floor",
		"Fall:Comet s5 n1 cA | Pillar s7 t.4 d1.2 cS | Flash s20 t.4 cW | Wave s26 t.4 | Floor:Sigil s22 t.5 d2.4 cA | Pop:Constellation s15 t.7 d1.6 cS | Burst:Star5 s1.6 n30 t.4 cA | Fall:Star4 s1.2 n30 t.9 d1.2 cW",
	},
	ApexAura = {
		"a slow star compass turns under it, two comets circle",
		"Trail:StarSigil s10 n.35 @Ground cS | Halo:Comet s1.2 n2 cA | Aura:Star4 s.9 n6 cS | Aura:Glow s3 n2",
	},
	LearnPower = {
		"stars join into a line and sink into its forehead",
		"Suck:Star5 s.8 n16 cA | Pop:Constellation s5 cS | Flash s5 t.35 @Mouth",
	},
	GainMutation = {
		"all its stars go out, then come back in the new colour",
		"Suck:Star4 s1 n24 | Flash s12 t.4 | Wave s16 t.4 cA | Burst:Motif s1.3 n26 t.4 | Pillar s4 t.4 d.8 | Floor:Sigil s12 t.4 d1.4",
	},

	FoodBreadCrumb = {
		"crumbs become stars that it snaps at",
		"Pop:BreadCrumb s2 @Mouth | Burst:BreadCrumb s.5 n6 @Mouth | Rise:Star5 s.6 n10 t.2 cA",
	},
	FoodTaco = {
		"a star shell closes round it and opens",
		"Pop:Taco s2.4 @Mouth | Dome s7 d.6 t.1 cA | Burst:Star5 s.7 n12 t.6 cA",
	},
	FoodBanana = {
		"a yellow skid under it, stars round the head",
		"Pop:Banana s2.4 @Mouth | Slash s6 n1 t.15 c#FFE23A @Ground | Halo:Star5 s.6 n3 t.2 d1 cA | Wave s6 t.2 c#FFE23A",
	},
	FoodNoodles = {
		"one noodle becomes a golden spiral galaxy",
		"Pop:Noodles s2.4 @Mouth | Floor:Galaxy s9 v300 t.1 d1 c#FFE08A | Rise:Star4 s.6 n10 t.2 cA",
	},
	FoodIceCream = {
		"brain freeze: frost on the nose, one cold star",
		"Pop:IceCream s2.4 @Mouth | Smoke s1.2 n6 t.15 cW @Mouth | Pop:Snowflake s3 t.25 c#CFF6FF @Mouth | Burst:Star4 s.6 n8 t.25 c#8FE9FF",
	},
	FoodHotSauce = {
		"blue star fire shoots from the mouth",
		"Pop:HotSauce s2.4 @Mouth | Spray:Flame s1.6 n22 v20 t.2 c#4A8BFF @Mouth | Spray:Ember s.5 n12 v26 t.2 c#FF6A2E @Mouth | Smoke s1 n5 t.4 cW @Mouth",
	},
	FoodSushi = {
		"two silver tail cuts cross in the air",
		"Pop:Sushi s2.4 @Mouth | Slash s7 n1 t.2 cW | Slash s7 n1 t.32 cS | Burst:Star4 s.7 n10 t.32 cA",
	},
	FoodPizza = {
		"cheese stretches out and becomes an orbit ring",
		"Pop:Pizza s2.6 @Mouth | Ring s7 t.15 c#FFCF4A | Halo:Star5 s.6 n4 t.2 d1.2 c#FFCF4A | Glow s4 t.15 c#FFCF4A",
	},
	FoodEnergySoda = {
		"lightning runs over the wings, then it blurs",
		"Pop:EnergySoda s2.4 @Mouth | Burst:Bolt s1 n10 t.15 c#FFF25A | Trail:Star4 s1 n24 t.2 d.6 c#FF4FC4 | Rise:Bubble s.5 n12 t.1 cS",
	},
	FoodDragonFruit = {
		"a burp of pink fire in the shape of a star",
		"Pop:DragonFruit s2.4 @Mouth | Spray:Flame s1.6 n18 v18 t.2 c#FF3E9A @Mouth | Pop:Star5 s4 t.35 c#FF8AC8 @Mouth | Burst:Ember s.5 n12 t.35 c#FFB8E0 @Mouth",
	},
	FoodLuckyTaco = {
		"clovers turn like small green stars",
		"Pop:LuckyTaco s2.6 @Mouth | Halo:LuckyTaco s.8 n4 d1.4 | Rise:Star5 s.6 n10 t.2 c#7DFF8A",
	},
	FoodGoldenBurger = {
		"gold light climbs the belly plates to a crown of rays",
		"Pop:GoldenBurger s3 @Mouth | Pillar s3 t.2 d.9 c#FFE27A | Pop:Corona s10 t.3 d1 c#FFD23F | Fall:Star5 s.9 n18 t.4 d.9 c#FFD23F",
	},
	FoodStarCandy = {
		"it holds the light in, holds it, and pops",
		"Pop:StarCandy s2.6 @Mouth | Suck:Ember s.8 n16 t.1 c#FF9A3C | Flash s12 t.5 cW | Burst:Star5 s1.2 n24 t.5 c#FF9A3C | Wave s14 t.5 c#FF7A1F",
	},
	FoodMoonCheese = {
		"the light dims; a crescent slides over it",
		"Pop:MoonCheese s2.6 @Mouth | Glow s9 t.1 d1 c#10142E | Pop:Crescent s7 t.2 d.9 cW | Halo:Crescent s.7 n4 t.2 d1.2 c#E8B84A",
	},
	FoodNebulaSmoothie = {
		"violet mist from the nostrils fills with new stars",
		"Pop:NebulaSmoothie s2.6 @Mouth | Smoke s2.6 n14 t.15 c#A55AF0 @Mouth | Smoke s2 n8 t.25 c#FF6EC7 @Mouth | Rise:Star4 s.8 n16 t.4 cW",
	},
	FoodBlackHoleDonut = {
		"its cheeks and all the stars are sucked in, then pop out",
		"Pop:BlackHoleDonut s2.8 @Mouth | Pop:Vortex s7 t.1 d.6 v500 c#FF9A3C @Mouth | Suck:Star5 s.8 n24 t.1 @Mouth | Flash s7 t.7 @Mouth | Burst:Star5 s.9 n20 t.7 cA @Mouth",
	},

	ComboStreetFeast = {
		"a night market drawn in stars, plates land round it",
		"Floor:Sigil s14 d1.4 c#FFB347 | Fall:Taco s1.3 n6 | Fall:Noodles s1.3 n6 t.15 | Wave s14 t.35 c#FFB347 | Pop:Constellation s8 t.3 d1.1 cA",
	},
	ComboSweetSlip = {
		"it skids on a frozen banana down a star slide",
		"Slash s11 n1 c#FFF07A @Ground | Trail:Snowflake s.9 n26 d.7 c#CFF6FF | Pop:Banana s4 t.2 | Burst:Star5 s.9 n16 t.5 cA",
	},
	ComboSnackBox = {
		"a gift box drawn in light bursts open",
		"Pillar s4 d.7 cA | Fount:BreadCrumb s.9 n5 t.1 | Fount:Taco s1.1 n4 t.1 | Fount:Banana s1.1 n4 t.1 | Burst:Star5 s.9 n16 t.2 cA | Rise:Plus s.9 n8 t.3 c#7DFFB0",
	},
	ComboSpicyTaco = {
		"a burning taco circles it like a comet",
		"Halo:Taco s2 n1 d1.2 | Halo:Flame s1.6 n5 d1.2 c#FF7A1F | Wave s12 t.4 c#FF4A1A | Burst:Ember s.8 n20 t.4 c#FFD23F",
	},
	ComboFireRoll = {
		"it curls into a wheel of blue and red star fire",
		"Floor:Vortex s11 v600 d1.1 c#FF5A1F | Halo:Flame s2 n6 d1.1 c#4A8BFF | Trail:Sushi s1 n8 d.6 | Burst:Ember s.9 n22 t.6 c#FFD23F",
	},
	ComboPartyNight = {
		"a mirror ball of stars, coloured beams, notes",
		"Pop:Star5 s4 cW d1.2 @Sky | Fall:Star4 s1 n14 c#FF4FC4 | Fall:Star4 s1 n14 t.2 c#4FE8FF | Fall:Star4 s1 n14 t.4 c#FFF25A | Rise:Note s1.1 n8 cA | Wave s14 t.2 c#4FE8FF",
	},
	ComboTropicalInferno = {
		"a palm of fire grows and drops shooting stars",
		"Pillar s3.4 d.9 c#FF7A1F | Fount:Leaf s2 n16 t.2 c#5BD66B | Fount:Flame s1.8 n18 t.2 c#FF5A2E | Fall:Comet s1.8 n8 t.5 c#FF8AC8 | Wave s14 t.5 c#FF3E9A",
	},
	ComboCosmicDiner = {
		"a flying diner beams dinner down on the dragon",
		"Pop:Planet s6 d1.3 c#4FE8FF @Sky | Pillar s4 d1 c#4FE8FF | Fall:GoldenBurger s2 n3 t.2 | Fall:MoonCheese s1.4 n5 t.3 | Wave s14 t.5 c#FFD23F",
	},
	ComboStarfall = {
		"it catches a falling star in its mouth",
		"Fall:Comet s2.6 n12 cA | Fall:Comet s2.6 n12 t.2 cS | Flash s9 t.5 @Mouth | Floor:Vortex s13 v300 d1.4 c#8A5CFF | Fount:Star5 s1.2 n20 t.7 cA",
	},
	ComboBigBang = {
		"five lights fall into its chest, white, then new stars everywhere",
		"Halo:Glow s1.8 n5 d.8 cA | Suck:Star4 s1.4 n40 cW | Flash s28 t.85 cW | Wave s30 t.85 c#FFD23F | Wave s22 t.95 c#FF6EC7 | Pop:Galaxy s18 t.9 d1.8 v60 c#BFA8FF | Fall:Star5 s1.4 n34 t1.2 d1.2 cA",
	},

	PowerBasic = {
		"headbutt: a small star pops off the foe",
		"Pop:Star5 s5 cA @Hit d.35 | Burst:Star4 s1 n14 @Hit cS | Flash s7 @Hit | Ring s9 @Hit | Wave s9 @HitGround",
	},
	PowerFirst = {
		"Star Drop: the sky opens, one great star falls and leaves a glowing crater",
		"Floor:Sigil s12 d.5 cA @HitGround | Fall:Comet s6 n1 t.05 cA @Hit | Fall:Star4 s1.4 n12 t.1 cS @Hit | Flash s14 t.35 @Hit | Wave s20 t.35 @HitGround | Floor:Crack s14 t.35 d1.4 cA @HitGround | Burst:Star5 s1.2 n24 t.35 cA @Hit | Rise:Glow s1 n12 t.5 cS @HitGround",
	},
	PowerSecond = {
		"Gravity Up: stones and stars rise, three rings sink into its chest",
		"Floor:Galaxy s13 v200 d1.4 | Rise:Ember s.8 n14 v7 c#8A8FB8 | Suck:Star5 s.9 n18 t.2 cA | Ring s14 t.2 cS | Ring s10 t.4 cS | Ring s6 t.6 cA | Glow s6 t.6 d.6 cA",
	},
	UltimateCharge = {
		"its halo opens like a camera, every star nearby bends in",
		"Pop:StarSigil s13 d1.4 v90 cA | Suck:Comet s1.4 n24 cS | Suck:Star4 s1 n24 t.4 cW | Glow s8 d1.4 cS | Floor:Sigil s18 d1.6",
	},
	UltimateStrike = {
		"a constellation beam as wide as the dragon; the foe is written into the sky",
		"Beam s7 d1 cS | Beam s3 d1 cW | Flash s22 @Hit t.1 cW | Pop:Constellation s15 t.3 d1.4 cA @Hit | Wave s28 t.1 @HitGround | Wave s20 t.3 cA @HitGround | Burst:Comet s2.4 n24 t.1 cA @Hit | Fall:Star5 s1.4 n28 t.7 d1 cA @Hit",
	},
	Enter = {
		"it lands inside a ring of comets, wings open",
		"Fall:Comet s2 n10 cA | Flash s10 t.3 | Wave s18 t.3 | Floor:Sigil s14 t.3 d1.4 cS | Fount:Star5 s1 n18 t.35 cA",
	},
	Counter = {
		"it catches the blow on a wing and throws it back as stars",
		"Pop:StarSigil s7 d.4 v300 cW | Spray:Comet s1.8 n14 v44 cA | Ring s10 cS | Flash s7 cW",
	},
	KnockedOut = {
		"its stars fall off one by one, the last one winks",
		"Fall:Star5 s.9 n14 d1 cS | Smoke s2 n8 @Ground cS | Halo:Star5 s.8 n3 d1.6 cA | Pop:Star4 s4 t1.1 cW",
	},
	Win = {
		"it draws its own constellation in the sky",
		"Pop:Constellation s12 d2 cA @Sky | Fount:Star5 s1.2 n24 cA | Fount:Comet s1.6 n8 t.4 cS | Fall:Star4 s1 n30 t.6 d1.2 cW | Wave s16",
	},
	StatusStun = {
		"three gold stars circle its horns",
		"Halo:Star5 s1.3 n4 cA @Sky | Aura:Star4 s.6 n5 cW | Trail:RingThin s5 n1.5 @Sky cA",
	},
	StatusShield = {
		"its wings fold into a dome of star sky",
		"Dome s9 | Halo:Star4 s.8 n4 cS | Trail:StarSigil s8 n.5 @Ground cS",
	},
	ShieldBreak = {
		"the dome cracks along star lines and falls",
		"Pop:Crack s9 cW d.3 | Burst:Star4 s1.2 n20 | Ring s11 | Fall:Star5 s.7 n10 t.2",
	},
	Cleanse = {
		"it shakes like a wet dog, flames fly off as sparks",
		"Burst:Flame s.8 n12 c#FF7A1F | Ring s9 t.15 cS | Floor:Vortex s9 v500 d.6 cS | Rise:Star4 s.8 n12 t.2 cW",
	},
}

Lines.NebulaBloom = {
	EggAura = {
		"bubbles rise from the bud, water light runs over it",
		"Trail:Bubble s.9 n3 @Sky cS | Halo:Bubble s1.1 n5 cS | Trail:RingThin s8 n.9 @Ground cS | Aura:Glow s4 n2",
	},
	EggWobble = {
		"a bubble grows out of the bud and pops",
		"Pop:Bubble s4.4 cS @Sky | Burst:Drop s.7 n18 t.3 cS @Sky | Wave s9",
	},
	EggHatch = {
		"the shell swells like a bubble and pops into hanging drops, then rain",
		"Pop:Bubble s8 d.5 cS | Pop:Splash s8 t.35 cS @Ground | Burst:Drop s.8 n22 t.35 cS | Wave s13 t.35 | Rise:Petal s.8 n12 t.4 cA | Fall:Drop s.5 n20 t.7 d.6 cS",
	},
	Idle = {
		"one bubble floats up now and then, a petal falls",
		"Aura:Bubble s.9 n4 cS | Aura:Petal s.8 n2 cA",
	},
	Walk = {
		"a water ring opens on the floor under each pulse",
		"Floor:Print s7 d.8 cS | Rise:Bubble s.6 n7 @Ground cS | Wave s6",
	},
	Run = {
		"a jet of bubbles and one long blue streak",
		"Trail:Bubble s1.2 n26 cS | Trail:Drop s.9 n20 | Trail:Petal s1 n8 cA | Trail:Glow s2.6 n14",
	},
	Happy = {
		"bubbles fly out and each one pops into a petal",
		"Burst:Bubble s1 n14 cS | Burst:Petal s1 n18 t.3 cA | Ring s7 t.3 cS",
	},
	Bored = {
		"it blows one perfect bubble and pokes it",
		"Pop:Bubble s4.4 d1 cS @Mouth | Burst:Drop s.6 n16 t.8 cS @Mouth | Ring s6 t.8 cS @Mouth",
	},
	EatBite = {
		"drops and a petal at each bite",
		"Burst:Drop s.6 n10 @Mouth cS | Burst:Petal s.7 n5 @Mouth cA",
	},
	LevelUp = {
		"a lotus opens under it, petals lift it",
		"Floor:Lotus s10 d1.3 cA | Rise:Petal s1 n14 cA | Pillar s2.6 d.6 cS | Pop:Lotus s4 t.45 cA @Sky",
	},
	EvolveBaby = {
		"it springs out of a crown of water",
		"Pop:Splash s9 cS @Ground | Flash s10 | Fount:Drop s.8 n24 cS | Wave s13 | Rise:Bubble s.9 n14 t.2 cS | Fall:Petal s.8 n12 t.4 d.9 cA",
	},
	EvolveGrown = {
		"a waterspout closes round it, then the frill snaps open and petals ride the wave",
		"Floor:Vortex s13 v520 d1 cS | Pillar s5 d.8 | Halo:Drop s1.2 n6 d.8 cS | Flash s14 t.8 | Wave s20 t.8 cS | Wave s14 t.95 cA | Burst:Petal s1.3 n26 t.8 cA | Pop:Splash s11 t.8 cS @Ground",
	},
	EvolveApex = {
		"a pillar of water freezes in the air; the petals open with three booms on a lotus of light",
		"Pillar s7 d1 cS | Suck:Bubble s1 n24 cS | Flash s18 t.6 cW | Floor:FlowerSigil s24 t.6 d2.6 cA | Pop:Lotus s15 t.7 d1.6 cA | Wave s16 t.6 cS | Wave s22 t.9 cS | Wave s28 t1.2 cA | Fall:Petal s1.5 n34 t1 d1.6 cA",
	},
	ApexAura = {
		"a lotus of light turns under it, petals and bubbles float round",
		"Trail:FlowerSigil s11 n.35 @Ground cA | Halo:Petal s1 n4 cA | Aura:Bubble s.8 n4 cS | Aura:Glow s3 n2",
	},
	LearnPower = {
		"a drop falls, rings spread, the idea blooms on its head",
		"Fall:Drop s1.4 n1 cS | Wave s8 t.3 cS | Wave s12 t.42 cS | Pop:Lotus s4 t.45 cA @Sky | Suck:Bubble s.7 n12 cS",
	},
	GainMutation = {
		"it closes into a bud; it opens and every petal is new",
		"Suck:Petal s1 n22 cA | Pop:Lotus s8 t.4 d1 | Flash s12 t.4 | Wave s16 t.4 cA | Burst:Motif s1.3 n26 t.4 | Pillar s4 t.4 d.8 | Floor:Sigil s12 t.4 d1.4",
	},

	FoodBreadCrumb = {
		"crumbs float up inside the bell and leave as golden bubbles",
		"Pop:BreadCrumb s2 @Mouth | Rise:BreadCrumb s.5 n6 | Rise:Bubble s.9 n12 t.2 c#FFD98A",
	},
	FoodTaco = {
		"a seashell of light in taco colours snaps shut round it",
		"Pop:Taco s2.4 @Mouth | Pop:Shell s7 t.15 c#FFC84A d.6 | Dome s7 t.2 d.6 c#FFC84A | Burst:Bubble s.7 n10 t.7 cS",
	},
	FoodBanana = {
		"it slides through the air, three wobbly yellow rings behind",
		"Pop:Banana s2.4 @Mouth | Ring s5 t.1 c#FFE23A | Ring s5 t.22 c#FFE23A | Ring s5 t.34 c#FFE23A | Burst:Drop s.5 n10 t.2 c#FFF07A",
	},
	FoodNoodles = {
		"a noodle spiral winds round it and lets go",
		"Pop:Noodles s2.4 @Mouth | Floor:Vortex s8 v420 t.1 d1 c#FFE08A | Halo:Drop s.6 n5 t.1 d1 c#FFE08A | Wave s9 t.7 c#FFE08A",
	},
	FoodIceCream = {
		"brain freeze: a bubble freezes and cracks over its head",
		"Pop:IceCream s2.4 @Mouth | Pop:Bubble s4 t.2 c#CFF6FF @Sky | Pop:Snowflake s3 t.35 cW @Sky | Burst:IceSpike s.6 n10 t.6 c#8FE9FF @Sky",
	},
	FoodHotSauce = {
		"it boils: bubbles race up and steam whistles from the frill",
		"Pop:HotSauce s2.4 @Mouth | Glow s6 t.1 d.9 c#FF3B1F | Rise:Bubble s.7 n24 t.15 c#FF8A5A | Burst:Smoke s1.8 n14 t.4 cW v12 | Ring s7 t.4 c#FF5A2E",
	},
	FoodSushi = {
		"two water-thin cuts, a petal falls in half",
		"Pop:Sushi s2.4 @Mouth | Slash s7 n1 t.2 cW | Slash s7 n1 t.32 cS | Fall:Petal s.9 n6 t.35 cA",
	},
	FoodPizza = {
		"melted cheese hangs off the frill like a curtain",
		"Pop:Pizza s2.6 @Mouth | Fall:Beamlet s2.6 n12 t.15 c#FFCF4A v7 | Ring s7 t.15 c#FFCF4A | Burst:Bubble s.7 n8 t.4 c#FFE9A8",
	},
	FoodEnergySoda = {
		"fizz races round inside it and it shakes into blurs",
		"Pop:EnergySoda s2.4 @Mouth | Rise:Bubble s.6 n30 t.1 c#FF8AE0 v14 | Burst:Bolt s.9 n8 t.2 c#FFF25A | Ring s6 t.2 c#FF4FC4 | Ring s6 t.35 c#4FE8FF",
	},
	FoodDragonFruit = {
		"a pink flame flies once round it like a tiny dragon",
		"Pop:DragonFruit s2.4 @Mouth | Halo:Flame s1.4 n1 t.15 d1.1 c#FF3E9A | Halo:Ember s.6 n4 t.15 d1.1 c#FFB8E0 | Burst:Petal s.8 n12 t.5 c#FF3E9A",
	},
	FoodLuckyTaco = {
		"clovers spin out of the bell, one sticks to it",
		"Pop:LuckyTaco s2.6 @Mouth | Burst:LuckyTaco s.9 n8 | Rise:Bubble s.7 n10 t.2 c#A8FFB0",
	},
	FoodGoldenBurger = {
		"golden rays through the skin, golden drops swim out",
		"Pop:GoldenBurger s3 @Mouth | Pop:Corona s10 t.25 d1 c#FFD23F | Burst:Drop s.9 n16 t.3 c#FFE27A | Rise:Bubble s1 n14 t.4 c#FFD23F",
	},
	FoodStarCandy = {
		"the light sinks to its heart; one silent flash shows its shape",
		"Pop:StarCandy s2.6 @Mouth | Suck:Ember s.7 n16 t.1 c#FF9A3C | Pop:Lotus s9 t.5 cW d.4 | Flash s12 t.5 cW | Burst:Ember s.9 n20 t.55 c#FF7A1F",
	},
	FoodMoonCheese = {
		"the bell goes dark and a crescent rises over a still pool",
		"Pop:MoonCheese s2.6 @Mouth | Glow s9 t.1 d1.1 c#0A1230 | Pop:Crescent s5 t.25 d1 cW @Sky | Floor:RingThin s9 t.3 d1 cW | Floor:RingThin s13 t.5 d.9 c#E8B84A",
	},
	FoodNebulaSmoothie = {
		"pink and violet clouds bloom inside and pour from the frill",
		"Pop:NebulaSmoothie s2.6 @Mouth | Smoke s3 n12 t.15 c#FF6EC7 | Smoke s3.4 n12 t.3 c#A55AF0 | Pop:Lotus s7 t.4 c#FFC4EC d.8 | Rise:Star4 s.8 n14 t.5 cW",
	},
	FoodBlackHoleDonut = {
		"it is pulled through the hole and comes out of the other side",
		"Pop:BlackHoleDonut s2.8 @Mouth | Pop:Vortex s8 t.1 d.7 v500 c#FF9A3C | Suck:Bubble s1 n24 t.1 cS | Ring s12 t.75 c#FF9A3C | Pop:Splash s6 t.75 cS @Ground",
	},

	ComboStreetFeast = {
		"lanterns float up on the water, plates land in a ring",
		"Floor:Lotus s13 d1.4 c#FFB347 | Rise:Glow s1.4 n10 c#FF9A3C v5 | Fall:Taco s1.3 n6 t.1 | Fall:Noodles s1.3 n6 t.25 | Wave s14 t.45 c#FFB347",
	},
	ComboSweetSlip = {
		"a curved ice slide ends in a splash of sprinkles",
		"Slash s12 n1 c#8FE9FF @Ground | Pop:Banana s4 t.15 | Pop:Splash s8 t.45 c#CFF6FF @Ground | Burst:Petal s.8 n12 t.45 c#FFE23A | Burst:Snowflake s.7 n12 t.45 cW",
	},
	ComboSnackBox = {
		"a clam opens and throws snacks like pearls",
		"Pop:Shell s7 d.7 cA @Ground | Fount:BreadCrumb s.9 n5 t.2 | Fount:Taco s1.1 n4 t.2 | Fount:Banana s1.1 n4 t.2 | Rise:Plus s.9 n8 t.35 c#7DFFB0 | Rise:Bubble s.9 n10 t.2 cS",
	},
	ComboSpicyTaco = {
		"it wears the burning shell, steam everywhere",
		"Pop:Taco s4.4 d.9 @Sky | Aura:Flame s1.4 n14 d1 c#FF7A1F | Burst:Smoke s2 n14 t.2 cW v14 | Wave s12 t.4 c#FF4A1A",
	},
	ComboFireRoll = {
		"a ring of fire turns over a ring of water",
		"Floor:Vortex s11 v600 d1.1 c#FF5A1F | Halo:Flame s1.8 n5 d1.1 c#FF7A1F | Halo:Drop s1.1 n5 t.1 d1 cS | Burst:Smoke s2 n12 t.6 cW",
	},
	ComboPartyNight = {
		"the bell is a mirror ball full of coloured bubbles",
		"Pop:Bubble s8 d1.2 cW | Burst:Bubble s1 n14 c#FF4FC4 | Burst:Bubble s1 n14 t.2 c#4FE8FF | Burst:Bubble s1 n14 t.4 c#FFF25A | Rise:Note s1.1 n8 cA | Wave s14 t.2 c#FF4FC4",
	},
	ComboTropicalInferno = {
		"a burning flower island rises with palms of petals",
		"Pillar s3.4 d.9 c#FF7A1F | Pop:Lotus s10 t.2 d1 c#FF5A2E @Ground | Fount:Leaf s1.8 n14 t.2 c#5BD66B | Fount:Flame s1.8 n18 t.2 c#FF3E9A | Wave s15 t.4 c#FF7A1F",
	},
	ComboCosmicDiner = {
		"a neon saucer lifts it in a beam full of bubbles",
		"Pop:Planet s6 d1.3 c#4FE8FF @Sky | Pillar s4.6 d1.1 c#4FE8FF | Rise:Bubble s1 n16 c#A8ECFF v9 | Fall:GoldenBurger s2.4 n2 t.4 | Wave s14 t.7 c#FFD23F",
	},
	ComboStarfall = {
		"it opens like a net; stars fall into the pool and leap out",
		"Fall:Comet s2.4 n16 c#FFF07A | Floor:Lotus s14 d1.6 c#8A5CFF | Pop:Splash s10 t.5 c#C8A8FF @Ground | Wave s18 t.5 c#C8A8FF | Fount:Star5 s1.2 n20 t.7 c#FFF07A",
	},
	ComboBigBang = {
		"silence, white, and it opens as a flower of light in a new sky",
		"Suck:Bubble s1.4 n36 cW | Halo:Glow s1.8 n5 d.8 cA | Flash s28 t.85 cW | Pop:Lotus s20 t.9 d1.8 cA | Pop:Galaxy s24 t1 d1.8 v50 c#BFA8FF | Wave s30 t.85 cS | Wave s22 t1 cA | Fall:Petal s1.6 n34 t1.3 d1.2 cA",
	},

	PowerBasic = {
		"a rubbery bonk: round splash, one petal",
		"Pop:Splash s7 cS @Hit d.35 | Burst:Drop s.8 n18 cS @Hit | Burst:Petal s1.1 n6 cA @Hit | Ring s9 @Hit | Wave s9 @HitGround",
	},
	PowerFirst = {
		"Splash Shot: a spinning water ball with a comet tail bursts in a crown",
		"Suck:Drop s.6 n12 cS @Mouth | Orb:Drop s3.4 cS | Trail:Bubble s.8 n30 d.3 cS | Flash s9 t.27 @Hit | Pop:Splash s11 t.27 cS @HitGround | Burst:Drop s.9 n26 t.27 cS @Hit | Wave s15 t.27 @HitGround | Burst:Petal s.9 n10 t.3 cA @Hit | Fall:Drop s.5 n16 t.55 d.5 cS @Hit",
	},
	PowerSecond = {
		"Tidal Rest: water rises round it, a lotus opens and light climbs to its heart",
		"Floor:Lotus s13 d1.6 cA | Pillar s6 d1 cS | Wave s13 cS | Rise:Bubble s.9 n22 cS | Rise:Plus s1 n12 t.3 c#7DFFB0 | Suck:Petal s.8 n14 t.5 cA | Glow s6 t.8 d.6 cS",
	},
	UltimateCharge = {
		"the arena turns blue and still; it closes to a glowing bud",
		"Glow s16 d1.6 | Suck:Drop s1.1 n34 cS | Suck:Petal s1.2 n18 t.4 cA | Floor:FlowerSigil s18 d1.8 cS | Trail:RingThin s10 n4 d1.4 @Ground cS",
	},
	UltimateStrike = {
		"all petals burst open and a giant wave in the shape of a flower rolls out",
		"Flash s16 cW | Pop:Lotus s18 d1.3 cA | Wave s32 cS | Wave s24 t.12 cW | Beam s5 d.7 t.1 cS | Pop:Splash s20 t.3 cS @HitGround | Fount:Drop s1.6 n40 t.3 cS @HitGround | Burst:Petal s1.8 n30 t.3 cA @Hit | Fall:Drop s.7 n34 t.9 d1 cS @Hit",
	},
	Enter = {
		"a big drop falls from the sky and it unfolds out of the splash",
		"Fall:Drop s5 n1 cS | Pop:Splash s12 t.3 cS @Ground | Wave s18 t.3 | Floor:FlowerSigil s14 t.3 d1.4 cA | Fount:Drop s.9 n24 t.3 cS | Rise:Petal s1 n12 t.5 cA",
	},
	Counter = {
		"the bell dips in, stretches and flings the blow back",
		"Pop:Bubble s7 d.35 cW | Spray:Drop s1.2 n24 v44 cS | Spray:Petal s1.2 n10 v40 cA | Ring s10 cS | Flash s6 cW",
	},
	KnockedOut = {
		"it pops, shrinks and a single bubble floats away",
		"Burst:Drop s.7 n22 cS | Floor:RingThin s8 d1.2 cS | Fall:Petal s.8 n10 d1.2 cA | Pop:Bubble s2.6 t.6 d1.4 cS @Sky",
	},
	Win = {
		"a fountain, a rainbow of bubbles and raining petals",
		"Fount:Drop s1 n36 cS @Ground | Rise:Bubble s1.4 n20 cW | Pop:Lotus s9 d1.8 cA @Sky | Fall:Petal s1.3 n34 t.5 d1.5 cA | Wave s16 | Wave s22 t.3 cA",
	},
	StatusStun = {
		"three bubbles circle the bud, a star in each",
		"Halo:Bubble s1.7 n4 cS @Sky | Halo:Star5 s.9 n4 cA @Sky | Trail:RingThin s5 n1.5 @Sky cS",
	},
	StatusShield = {
		"it closes like a tulip inside a pearl of water",
		"Dome s9 cS | Halo:Bubble s.8 n5 cW | Trail:RingThin s9 n.8 @Ground cS",
	},
	ShieldBreak = {
		"the pearl bursts like a soap bubble",
		"Pop:Bubble s10 d.2 cW | Burst:Drop s.9 n26 cS | Ring s12 | Fall:Drop s.4 n16 t.25 cS",
	},
	Cleanse = {
		"a ring of clean water flies off and the flames hiss out",
		"Pop:Splash s8 cS @Ground | Wave s13 cS | Burst:Drop s.8 n20 cS | Burst:Smoke s1.4 n8 t.2 cW",
	},
}

Lines.Cometclaw = {
	EggAura = {
		"a small comet runs round the band, frost breathes off it",
		"Halo:Comet s1.7 n2 cS | Aura:Snowflake s.8 n7 cS | Aura:Smoke s2 n2.5 cW | Trail:SnowSigil s8 n.5 @Ground",
	},
	EggWobble = {
		"knock, knock: snow falls off the top",
		"Ring s7 cS | Fall:Snowflake s.8 n20 cW | Smoke s1.8 n9 @Ground cW",
	},
	EggHatch = {
		"frost climbs to the top, the shell shatters and hangs in the air like glass",
		"Rise:Snowflake s.8 n14 cW | Pop:Crack s7 t.25 cW d.3 | Flash s9 t.45 | Burst:IceSpike s1.3 n20 t.45 cS | Wave s13 t.45 | Smoke s2.4 n10 t.45 cW @Ground | Fall:Star4 s.7 n16 t.8 d.6 cS",
	},
	Idle = {
		"cold breath and a slow snowflake",
		"Aura:Snowflake s.8 n6 cW | Aura:Smoke s1.8 n1.5 cW",
	},
	Walk = {
		"a frost claw print that cracks and melts",
		"Floor:Print s3.4 d1.2 cS | Smoke s1.3 n7 @Ground cW | Fount:IceSpike s.6 n5 @Ground",
	},
	Run = {
		"two trails of ice dust from the claws",
		"Trail:Snowflake s.8 n14 @LeftHand cW | Trail:Snowflake s.8 n14 @RightHand cW | Trail:Smoke s1.8 n12 @Ground cW",
	},
	Happy = {
		"a big clap: snowflakes jump out in a ring",
		"Pop:Snowflake s5 cW @Mouth | Burst:Snowflake s1 n18 | Ring s8 cS | Wave s9",
	},
	Bored = {
		"it breathes on its claw and polishes it to a shine",
		"Smoke s1.6 n10 @RightHand cW | Pop:Star4 s6 t.5 cW @RightHand | Ring s5 t.5 cS @RightHand",
	},
	EatBite = {
		"chips of ice at each crunch",
		"Burst:IceSpike s.7 n10 @Mouth cS | Smoke s1 n4 @Mouth cW",
	},
	LevelUp = {
		"ice crystals shoot up round it like a crown",
		"Floor:SnowSigil s10 d1.3 | Fount:IceSpike s1.4 n14 cS @Ground | Pillar s2.6 d.6 cS | Pop:Snowflake s4 t.45 cW @Sky",
	},
	EvolveBaby = {
		"it slides out right across the floor on a sheet of ice",
		"Flash s10 | Burst:IceSpike s1.3 n22 cS | Floor:SnowSigil s12 d1.6 | Trail:Smoke s2 n24 d.8 @Ground cW | Wave s13 | Fall:Snowflake s.8 n16 t.4 d.9 cW",
	},
	EvolveGrown = {
		"it spins in a ring of snow; three crystals grow in with three clicks",
		"Floor:Vortex s13 v560 d1 cW | Smoke s3 n14 cW @Ground | Flash s13 t.8 | Burst:Snowflake s1.3 n24 t.8 | Ring s8 t1.05 cS | Ring s10 t1.3 cS | Ring s13 t1.55 cW | Rise:IceSpike s2 n3 t1.05 v5 cS",
	},
	EvolveApex = {
		"it catches a falling comet in its claws, holds it, and crushes it",
		"Fall:Comet s7 n1 cS | Flash s16 t.35 cW | Floor:Crack s16 t.35 d2 | Trail:Spark s2.4 n40 t.4 d.8 cS | Flash s22 t1.25 cW | Wave s30 t1.25 cW | Floor:SnowSigil s24 t1.25 d2.2 cS | Burst:IceSpike s2 n30 t1.25 cS | Smoke s4.5 n16 t1.3 cW @Ground | Fall:Snowflake s1.4 n34 t1.6 d1.4 cW",
	},
	ApexAura = {
		"a snow sign turns under it, ice shards circle, mist pours down",
		"Trail:SnowSigil s11 n.35 @Ground cS | Halo:IceSpike s1.1 n4 cS | Aura:Snowflake s.8 n5 cW | Trail:Smoke s2.4 n3 @Ground cW",
	},
	LearnPower = {
		"frost writes on its shell, then it clicks",
		"Suck:Snowflake s.8 n16 cW | Pop:SnowSigil s5 cS | Flash s5 t.35 | Ring s7 t.35 cS",
	},
	GainMutation = {
		"it hides in its shell; the shell shakes, cracks and bursts out new",
		"Smoke s2 n8 @Ground cW | Pop:Crack s7 t.2 cW | Flash s12 t.45 | Wave s17 t.45 cA | Burst:Motif s1.3 n26 t.45 | Burst:Bit s1 n14 t.45 | Pillar s4 t.45 d.8 | Floor:Sigil s12 t.45 d1.4",
	},

	FoodBreadCrumb = {
		"crumbs bounce in the shell like popcorn and shoot out",
		"Pop:BreadCrumb s2 @Mouth | Fount:BreadCrumb s.7 n12 t.2 @Sky | Smoke s1 n4 t.2 cW @Sky",
	},
	FoodTaco = {
		"its shell flashes gold in the shape of a taco and rings",
		"Pop:Taco s2.4 @Mouth | Pop:Taco s6 t.2 d.5 | Ring s7 t.25 c#FFC84A | Ring s9 t.4 c#FFC84A | Burst:Snowflake s.6 n8 t.25 cW",
	},
	FoodBanana = {
		"it spins on its shell and leaves yellow circles",
		"Pop:Banana s2.4 @Mouth | Floor:Vortex s7 v700 t.15 d.8 c#FFE23A | Smoke s1.2 n8 t.15 cW @Ground | Pop:Star4 s3 t.7 cA @RightHand",
	},
	FoodNoodles = {
		"claws snip: noodles fly in equal pieces, one is a scarf",
		"Pop:Noodles s2.4 @Mouth | Slash s4 n2 t.1 cW @Mouth | Burst:Spark s1.6 n12 t.12 c#FFE08A @Mouth | Halo:Silk s1.4 n3 t.2 d1 c#FFE08A",
	},
	FoodIceCream = {
		"no brain freeze at all: it breathes out a snowstorm",
		"Pop:IceCream s2.6 @Mouth | Spray:Snowflake s1 n26 v20 t.2 cW @Mouth | Spray:Smoke s2.2 n12 v14 t.2 cW @Mouth | Pop:Star4 s3 t.6 cA",
	},
	FoodHotSauce = {
		"its shell melts, steam explodes, it freezes solid again",
		"Pop:HotSauce s2.4 @Mouth | Fall:Drop s.7 n14 t.1 c#FF8A5A | Burst:Smoke s2.6 n18 t.4 cW v14 | Flash s6 t.4 c#FF5A2E | Pop:Snowflake s5 t.8 cW | Burst:IceSpike s.8 n10 t.8 cS",
	},
	FoodSushi = {
		"one crossed cut; a snowflake falls in four pieces",
		"Pop:Sushi s2.4 @Mouth | Slash s7 n1 t.2 cW | Slash s7 n1 t.24 cS | Pop:Snowflake s4 t.1 cW d.3 | Fall:IceSpike s.8 n4 t.35 cS",
	},
	FoodPizza = {
		"cheese runs down the shell and sets into a golden wall",
		"Pop:Pizza s2.6 @Mouth | Fall:Beamlet s2.6 n12 t.15 c#FFCF4A v7 | Pop:ShieldHex s6 t.45 c#FFCF4A | Wave s8 t.45 c#FFCF4A",
	},
	FoodEnergySoda = {
		"claws clap faster and faster until they glow",
		"Pop:EnergySoda s2.4 @Mouth | Ring s4 t.1 cS | Ring s5 t.25 cS | Ring s6 t.37 c#FF4FC4 | Ring s7 t.46 c#FF4FC4 | Ring s9 t.53 c#FFF25A | Burst:Bolt s1 n14 t.55 c#FFF25A",
	},
	FoodDragonFruit = {
		"pink fire and blue ice twist together into a rainbow cloud",
		"Pop:DragonFruit s2.4 @Mouth | Spray:Flame s1.5 n16 v18 t.2 c#FF3E9A @Mouth | Spray:Snowflake s1 n16 v18 t.2 c#8FE9FF @Mouth | Burst:Smoke s2 n10 t.5 c#C8A8FF @Mouth",
	},
	FoodLuckyTaco = {
		"a clover freezes in a snowflake and shatters to glitter",
		"Pop:LuckyTaco s2.6 @Mouth | Pop:Snowflake s5 t.2 cW @Sky | Pop:LuckyTaco s2.6 t.2 @Sky | Burst:Star4 s.8 n18 t.6 c#7DFF8A @Sky",
	},
	-- Legendary food is locked for the two Commons; kept for reference.
	FoodGoldenBurger = {
		"its shell turns to a golden sunrise over snow",
		"Pop:GoldenBurger s3 @Mouth | Pop:Corona s10 t.25 d1 c#FFD23F | Burst:Snowflake s1 n16 t.3 c#FFE27A | Wave s12 t.3 c#FFD23F",
	},
	FoodStarCandy = {
		"a star melts through its shell and goes off",
		"Pop:StarCandy s2.6 @Mouth | Suck:Ember s.8 n16 t.1 c#FF9A3C | Flash s12 t.5 cW | Burst:Smoke s2.4 n14 t.5 cW | Burst:Ember s1 n22 t.5 c#FF7A1F",
	},
	FoodMoonCheese = {
		"night falls on the snow, a crescent stands over it",
		"Pop:MoonCheese s2.6 @Mouth | Glow s9 t.1 d1.1 c#0A1230 | Pop:Crescent s6 t.25 d1 cW @Sky | Fall:Snowflake s.7 n16 t.3 d.8 c#DCE4F2",
	},
	FoodNebulaSmoothie = {
		"violet northern lights rise from the shell",
		"Pop:NebulaSmoothie s2.6 @Mouth | Rise:Silk s3 n8 t.15 c#FF6EC7 v5 | Smoke s3 n12 t.2 c#A55AF0 | Rise:Star4 s.8 n14 t.4 cW",
	},
	FoodBlackHoleDonut = {
		"the snow around it is pulled in, then thrown out",
		"Pop:BlackHoleDonut s2.8 @Mouth | Pop:Vortex s8 t.1 d.7 v500 c#FF9A3C | Suck:Snowflake s1 n26 t.1 cW | Ring s13 t.75 c#FF9A3C | Burst:IceSpike s1 n18 t.75 cS",
	},

	ComboStreetFeast = {
		"a street stall folds open on its back, steam and lamps",
		"Floor:SnowSigil s13 d1.4 c#FFB347 | Fount:Taco s1.3 n5 @Sky | Fount:Noodles s1.3 n5 t.1 @Sky | Rise:Smoke s2 n10 t.1 cW @Sky | Rise:Glow s1.2 n8 c#FF9A3C | Wave s14 t.35 c#FFB347",
	},
	ComboSweetSlip = {
		"a yellow ice track curls into a loop",
		"Slash s12 n1 c#FFF07A @Ground | Floor:Vortex s12 v400 t.1 d1 c#CFF6FF | Pop:Banana s4 t.2 | Burst:Snowflake s1 n20 t.5 cW | Burst:IceCream s1 n4 t.5",
	},
	ComboSnackBox = {
		"its shell opens like a lunch box, snacks hop out in a line",
		"Flash s6 cA @Sky | Fount:BreadCrumb s1 n5 @Sky | Fount:Taco s1.2 n4 t.15 @Sky | Fount:Banana s1.2 n4 t.3 @Sky | Rise:Plus s.9 n10 t.35 c#7DFFB0 | Wave s10",
	},
	ComboSpicyTaco = {
		"it throws the burning taco like a discus round itself",
		"Halo:Taco s2.2 n1 d1.1 | Halo:Flame s1.6 n5 d1.1 c#FF7A1F | Smoke s2 n10 t.2 cW @Ground | Wave s13 t.5 c#FF4A1A",
	},
	ComboFireRoll = {
		"a black and red wheel; ice melts to steam under it",
		"Floor:Vortex s11 v700 d1.1 c#FF5A1F | Halo:Flame s2 n6 d1.1 c#FF3B1F | Burst:Smoke s2.4 n14 t.3 cW | Burst:Ember s.9 n22 t.6 c#FFD23F",
	},
	ComboPartyNight = {
		"breakdance on its shell, crystals throw colour",
		"Floor:Vortex s12 v500 d1.2 c#FF4FC4 | Fount:Prism s1 n12 c#FF4FC4 | Fount:Prism s1 n12 t.2 c#4FE8FF | Fount:Prism s1 n12 t.4 c#FFF25A | Rise:Note s1.1 n8 cA | Wave s14 t.3 c#4FE8FF",
	},
	ComboTropicalInferno = {
		"a volcano breaks through the ice and throws fruit",
		"Floor:Crack s13 d1.4 c#FFB01F | Pillar s4 d.8 t.15 c#FF5A2E | Fount:Flame s2.2 n22 t.15 c#FF7A1F | Fount:DragonFruit s1.4 n5 t.25 | Fount:Leaf s1.5 n10 t.25 c#5BD66B | Burst:Smoke s2.6 n12 t.2 cW @Ground",
	},
	ComboCosmicDiner = {
		"the diner lands in the snow, cheese moons roll out",
		"Pop:Planet s6 d1.3 c#4FE8FF @Sky | Pillar s4 d1 c#4FE8FF | Fall:MoonCheese s1.6 n6 t.3 | Fall:GoldenBurger s2.4 n2 t.4 | Smoke s2.6 n10 t.6 cW @Ground",
	},
	ComboStarfall = {
		"it claps a falling star out of the air",
		"Fall:Comet s2.6 n14 c#FFF07A | Pop:HitStar s6 t.45 cW | Floor:Vortex s14 v300 d1.4 c#8A5CFF | Fount:Star5 s1.2 n22 t.6 c#FFF07A | Wave s18 t.45 cS",
	},
	ComboBigBang = {
		"five lights between two claws; the clap makes a new sky",
		"Halo:Glow s1.8 n5 d.8 cA | Suck:Snowflake s1.4 n36 cW | Flash s28 t.85 cW | Wave s30 t.85 cS | Wave s22 t.95 c#FFD23F | Pop:Galaxy s18 t.9 d1.8 v60 c#A8D8FF | Fall:Snowflake s1.5 n34 t1.2 d1.3 cW",
	},

	PowerBasic = {
		"a short claw punch, a puff of snow",
		"Pop:HitStar s5.4 cW @Hit d.35 | Burst:Snowflake s1 n14 cS @Hit | Smoke s2.2 n8 cW @Hit | Ring s9 @Hit | Wave s9 @HitGround",
	},
	PowerFirst = {
		"Icicle Toss: a spear of ice flies like a comet, sticks, cracks and bursts",
		"Suck:Snowflake s.8 n12 cW @RightHand | Orb:Comet s4 cS | Trail:Snowflake s.9 n30 d.3 cW | Pop:Crack s6 t.27 cW @Hit d.3 | Burst:IceSpike s1.6 n24 t.4 cS @Hit | Flash s9 t.4 @Hit | Wave s14 t.4 @HitGround | Smoke s2.6 n10 t.4 cW @Hit",
	},
	PowerSecond = {
		"Deep Freeze: a crack of blue light runs to the foe and ice spikes close round it",
		"Floor:Crack s9 d1 cS | Beam s1.6 d.4 cS | Floor:SnowSigil s13 t.15 d1.8 cP @HitGround | Fount:IceSpike s2.6 n14 t.2 cS v14 @HitGround | Dome s9 t.3 d1.5 cP @Hit | Smoke s3.4 n12 t.3 cW @HitGround | Pop:Snowflake s7 t.35 cW @Hit d1",
	},
	UltimateCharge = {
		"it jumps out of sight; a light grows in the sky and its shadow in the snow",
		"Smoke s3 n12 cW @Ground | Rise:Comet s4 n1 cS v40 | Pop:Star4 s10 t.5 d1.2 cW @Sky | Floor:SnowSigil s20 t.3 d1.6 cP @HitGround | Floor:Glow s14 t.4 d1.4 c#0A1230 @HitGround",
	},
	UltimateStrike = {
		"it lands as a comet, claws first: crater, a wall of snow, silence",
		"Fall:Comet s12 n1 cS @Hit | Flash s26 t.28 cW @Hit | Floor:Crack s26 t.28 d2.2 cS @HitGround | Floor:SnowSigil s30 t.28 d2 cP @HitGround | Wave s34 t.28 cP @HitGround | Wave s24 t.4 cS @HitGround | Burst:IceSpike s2.6 n34 t.28 cS @Hit | Smoke s6 n20 t.32 cW @HitGround | Fall:Snowflake s1.5 n36 t1 d1.4 cW @Hit",
	},
	Enter = {
		"it drops in, shell first, and the floor freezes",
		"Fall:Comet s3.4 n1 cS | Flash s10 t.28 | Floor:Crack s12 t.28 d1.4 cS | Floor:SnowSigil s15 t.4 d1.4 | Wave s18 t.28 cW | Smoke s3 n12 t.3 cW @Ground",
	},
	Counter = {
		"the claws shut on the blow and hurl it back as splinters",
		"Pop:ClawPrint s6 d.35 cW | Slash s8 n2 cS | Spray:IceSpike s1.6 n18 v46 cS | Ring s10 cW | Flash s6 cW",
	},
	KnockedOut = {
		"it goes into its shell; snow covers it",
		"Smoke s2.4 n10 cW @Ground | Wave s9 cS | Fall:Snowflake s1 n28 d1.6 cW | Halo:Snowflake s.7 n3 d1.4 cS",
	},
	Win = {
		"two huge claps and fireworks of ice",
		"Ring s12 cW | Burst:Snowflake s1.4 n24 cS | Ring s16 t.45 cW | Burst:IceSpike s1.4 n24 t.45 cS | Pop:Snowflake s8 t.45 d1.4 cW @Sky | Fall:Snowflake s1.1 n34 t.8 d1.4 cW",
	},
	StatusStun = {
		"three ice cubes circle its shell and clink",
		"Halo:ShieldHex s1.4 n4 cS @Sky | Aura:Snowflake s.6 n5 cW | Trail:RingThin s5 n1.5 @Sky cS",
	},
	StatusShield = {
		"an ice wall of six sides turns round it",
		"Dome s9 cS | Halo:ShieldHex s2.4 n6 cS | Trail:Smoke s2 n2 @Ground cW",
	},
	ShieldBreak = {
		"the ice wall cracks and falls in slabs",
		"Pop:Crack s9 cW d.3 | Burst:ShieldHex s1.4 n10 cS | Burst:IceSpike s1.2 n16 cS | Ring s11 cW",
	},
	Cleanse = {
		"a clean ring of snow sweeps out, flames go out",
		"Wave s14 cW | Burst:Snowflake s1 n20 cW | Burst:Smoke s1.6 n10 cW | Pop:Snowflake s5 t.15 cS",
	},
}

-- Played on top of the line's own effects when the creature has the mutation.
-- Gain replaces nothing: it runs together with the line's GainMutation.
local Mutations: { [string]: Rows } = {
	Overgrown = {
		Gain = {
			"vines spiral up and a flower bursts open",
			"Floor:Vortex s10 v200 d1 | Fount:Leaf s1.4 n24 | Pop:Lotus s9 t.45 cA d1 | Rise:Petal s1 n14 t.5 cA",
		},
		Aura = {
			"leaves fall, fireflies float",
			"Aura:Leaf s.7 n6.6 | Aura:Glow s.5 n4 cS | Aura:Petal s.5 n2.2 cA",
		},
		Step = {
			"a flower opens and wilts",
			"Floor:Lotus s2.6 d1.2 cA | Fount:Leaf s.5 n3 @Ground | Wave s6",
		},
		Signature = {
			"a grove grows for one second and bows",
			"Fount:Leaf s2.2 n26 @Ground | Floor:Lotus s16 d1.6 cA | Rise:Petal s1.2 n20 t.3 cA | Wave s18",
		},
	},
	Gilded = {
		Gain = {
			"a sheet of gold sweeps over it, coins ring",
			"Rise:Beamlet s5 n14 v10 | Pop:Star4 s9 t.45 cW | Burst:Coin s1.1 n24 t.45 | Ring s12 t.45",
		},
		Aura = { "gold glints wink on and off", "Aura:Star4 s1 n8.8 cS | Aura:Coin s.5 n2.2" },
		Step = {
			"a gold print melts away",
			"Floor:Glow s2.6 d1 | Fount:Coin s.5 n3 @Ground | Wave s6",
		},
		Signature = {
			"a tidal wave of coins",
			"Fount:Coin s1.4 n40 @Ground | Wave s20 | Pop:Corona s12 d1 | Burst:Star4 s1.4 n16 t.3 cA",
		},
	},
	Toxic = {
		Gain = {
			"it swells, then bursts in green goo",
			"Pop:Bubble s8 d.45 | Burst:Slime s1.6 n22 t.45 | Smoke s3 n12 t.45 cA | Wave s13 t.45",
		},
		Aura = {
			"bubbles rise, purple gas leaks",
			"Aura:Bubble s.6 n11 | Trail:Smoke s1.8 n2 @Ground cA | Aura:Slime s.4 n3.3",
		},
		Step = {
			"a sticky splat that smokes",
			"Floor:Slime s2.8 d1.4 | Smoke s.8 n2 @Ground cA | Wave s6",
		},
		Signature = {
			"three sacs blow, one, two, three",
			"Burst:Slime s1.6 n16 | Smoke s3.4 n8 cA | Burst:Slime s1.6 n16 t.25 | Smoke s3.4 n8 t.25 cA | Burst:Slime s2 n20 t.5 | Wave s18 t.5",
		},
	},
	Ancient = {
		Gain = {
			"a ring of signs stamps the floor, stones close and turn",
			"Floor:StarSigil s13 d1.5 | Halo:Rune s1.4 n6 d1 | Burst:Ember s1.2 n18 t.45 cA | Smoke s2.4 n8 t.45 cA @Ground",
		},
		Aura = { "signs circle slowly, sand falls", "Halo:Rune s.8 n3 | Aura:Ember s.4 n6.6 cA" },
		Step = {
			"a glowing sign and dust",
			"Floor:Rune s2.6 d1.2 | Smoke s1 n3 @Ground cA | Wave s6",
		},
		Signature = {
			"everything falls apart and rebuilds round a flame",
			"Fall:Ember s1.6 n24 cA | Pop:Flame s5 t.4 d.8 | Suck:Rune s1.3 n20 t.6 | Floor:StarSigil s18 t.6 d1.6 | Flash s11 t1",
		},
	},
	Frozen = {
		Gain = {
			"frost closes it in a block, which shatters and hangs",
			"Rise:Snowflake s1 n16 | Dome s8 d.45 | Burst:IceSpike s1.6 n26 t.45 | Ring s13 t.45 cS | Smoke s3 n10 t.45 cW",
		},
		Aura = {
			"snow falls round it, mist pours down",
			"Aura:Snowflake s.7 n8.8 cS | Trail:Smoke s2 n2 @Ground cW",
		},
		Step = {
			"a patch of ice that cracks",
			"Floor:Crack s2.8 d1 cS | Fount:IceSpike s.5 n3 @Ground | Wave s6",
		},
		Signature = {
			"spears fire out in a star; green northern lights",
			"Burst:IceSpike s2.4 n24 | Rise:Silk s4 n8 cA v5 | Floor:SnowSigil s18 d1.6 | Wave s18 cS",
		},
	},
	Mecha = {
		Gain = {
			"sparks and arms weld plates on, lights switch on",
			"Suck:Gear s1.2 n14 | Burst:Spark s2 n24 t.2 cA | Burst:Spark s2 n24 t.4 cA | Ring s11 t.5 | Pop:ShieldHex s6 t.5",
		},
		Aura = {
			"a scan line runs up it, steam puffs",
			"Trail:RingThin s5 n.8 @Ground | Aura:Bolt s.5 n3.3 cA | Aura:Smoke s1 n2.2 cW",
		},
		Step = {
			"a square mark, sparks and steam",
			"Floor:ShieldHex s2.6 d.9 | Fount:Spark s.8 n5 @Ground cA | Wave s6",
		},
		Signature = {
			"it comes apart and slams back together",
			"Burst:Gear s1.8 n18 | Suck:Gear s1.8 n18 t.5 | Flash s11 t.95 | Wave s18 t.95 | Burst:Bolt s1.6 n14 t.95 cA",
		},
	},
	Voidtouched = {
		Gain = {
			"a black hand closes over it and opens with eyes in it",
			"Pop:Glow s12 d.8 c#0B0614 | Pop:Crack s10 t.35 cS d.7 | Burst:Eye s1.4 n12 t.45 cS | Suck:Smoke s2 n16 c#30165A",
		},
		Aura = {
			"ink runs upward; eyes open and close",
			"Aura:Smoke s1.5 n8.8 c#1C0B38 | Aura:Eye s.7 n2.64 cS | Aura:Crack s.6 n3.3 cS",
		},
		Step = {
			"its shadow moves before it does",
			"Floor:Glow s4 d1 c#0B0614 | Floor:Eye s2 t.2 d.7 cS | Wave s6",
		},
		Signature = {
			"every eye opens at once and colour drains",
			"Pop:Glow s18 d1.4 c#0B0614 | Burst:Eye s2 n26 t.3 cS | Pop:Eye s10 t.3 d1 cS | Ring s20 t1.1 cS",
		},
	},
	Cosmic = {
		Gain = {
			"stars rush in to a dot, then a small big bang",
			"Suck:Star4 s1.2 n30 cS | Flash s11 t.45 | Pop:Galaxy s11 t.45 d1.2 v80 | Halo:Planet s1.4 n4 t.5 d1.4 cA | Wave s15 t.45 cS",
		},
		Aura = {
			"planets circle, star dust drifts",
			"Halo:Planet s.8 n3 cA | Aura:Star4 s.6 n11 cS",
		},
		Step = {
			"a ring opens in space",
			"Floor:RingThin s3.4 d.9 cS | Fount:Star4 s.5 n4 @Ground | Wave s6",
		},
		Signature = {
			"a planet crosses the sun; light returns with a flare",
			"Pop:Corona s14 d1.4 cA | Pop:Glow s8 t.2 d.6 c#0A0E3C | Flash s14 t.9 | Pop:Galaxy s18 t.9 d1.4 v60 | Halo:Planet s2 n5 d1.8 cS",
		},
	},
	Prismatic = {
		Gain = {
			"a white beam goes in, six colours come out",
			"Pillar s2.4 d.5 cW | Burst:Prism s1.2 n8 t.45 c#FF3B4E | Burst:Prism s1.2 n8 t.5 c#FF9A2E | Burst:Prism s1.2 n8 t.55 c#FFE94A | Burst:Prism s1.2 n8 t.6 c#3BE477 | Burst:Prism s1.2 n8 t.65 c#3B8BFF | Burst:Prism s1.2 n8 t.7 c#9A4DFF",
		},
		Aura = {
			"glints in every colour",
			"Aura:Star4 s.8 n4.4 c#FF3B4E | Aura:Star4 s.8 n4.4 c#FFE94A | Aura:Star4 s.8 n4.4 c#3BE477 | Aura:Star4 s.8 n4.4 c#3B8BFF",
		},
		Step = {
			"each step stamps a colour and rings",
			"Floor:Prism s2.4 d1 | Rise:Note s.6 n1 cA @Ground | Wave s6",
		},
		Signature = {
			"colours slam back one per beat",
			"Wave s8 c#9A4DFF | Wave s10 t.12 c#3B8BFF | Wave s12 t.24 c#3BE477 | Wave s14 t.36 c#FFE94A | Wave s17 t.48 c#FF9A2E | Wave s21 t.6 c#FF3B4E | Flash s14 t.6 cW | Burst:Prism s1.8 n24 t.6 cW",
		},
	},
	Celestial = {
		Gain = {
			"a soft beam lifts it, wings of light fold and open",
			"Pillar s5 d1 cS | Fall:Feather s1.2 n20 | Pop:Corona s10 t.45 d1.1 | Ring s13 t.45 cS",
		},
		Aura = {
			"feathers sink, a warm halo glows",
			"Aura:Feather s.8 n4.4 cS | Aura:Star4 s.7 n8.8 | Trail:RingThin s3 n.7 @Sky",
		},
		Step = {
			"a small step of light",
			"Floor:Glow s3 d.9 cS | Rise:Star4 s.5 n3 @Ground | Wave s6",
		},
		Signature = {
			"dusk, one bell, then light rolls out in rings",
			"Pop:Corona s16 t.4 d1.4 | Pillar s7 t.4 d1.2 cS | Wave s16 t.4 | Wave s22 t.7 cS | Wave s28 t1 cA | Fall:Feather s1.6 n30 t.5 d1.2 cS",
		},
	},
	Genesis = {
		Gain = {
			"one drop divides again and again into new life",
			"Suck:Cell s1.4 n14 | Pop:Cell s7 t.3 d.5 | Burst:Leaf s1.1 n18 t.5 cS | Burst:Cell s1.1 n14 t.5 | Wave s15 t.5",
		},
		Aura = {
			"cells and small leaves of light swim round it",
			"Aura:Cell s.7 n8.8 | Halo:Glow s.6 n3 cS | Aura:Leaf s.5 n3.3",
		},
		Step = {
			"grass and coral sprout and fade",
			"Floor:Lotus s2.6 d1.2 | Fount:Leaf s.5 n4 @Ground cS | Wave s6",
		},
		Signature = {
			"life runs out in rings: water, grass, flowers",
			"Wave s14 c#3FC8FF | Wave s19 t.2 | Wave s24 t.4 cA | Fount:Leaf s1.6 n26 t.2 @Ground | Floor:Lotus s20 t.4 d1.6 cA | Rise:Cell s1.3 n20 t.5",
		},
	},
	Supernova = {
		Gain = {
			"it goes black and small, then a flat ring of fire",
			"Suck:Ember s1.2 n26 | Pop:Glow s6 t.2 d.25 c#1A0E0C | Flash s16 t.45 cW | Wave s22 t.45 | Pop:Corona s12 t.45 d1 | Burst:Flame s1.8 n22 t.45",
		},
		Aura = {
			"fire arcs and embers",
			"Aura:Ember s.6 n12 | Aura:Flame s1.3 n8.8 | Aura:Glow s2.4 n3 cS",
		},
		Step = {
			"the floor glows and cools",
			"Floor:Glow s3 d1.2 cA | Fount:Ember s.5 n5 @Ground | Wave s6",
		},
		Signature = {
			"half a second of black, then the biggest flash",
			"Pop:Glow s14 d.5 c#120806 | Suck:Ember s1.4 n36 | Flash s34 t.5 cW | Wave s36 t.5 cS | Wave s28 t.6 | Pop:Corona s22 t.5 d1.4 | Burst:Ember s2 n40 t.5 | Fall:Ember s.8 n26 t1.2 d1.2 c#8A7A78",
		},
	},
	Eclipse = {
		Gain = {
			"a black disc covers it; one diamond flash",
			"Pop:Corona s11 d1.1 cS | Pop:Glow s8 d.9 c#07070F | Pop:Star4 s10 t.55 cW d.4 | Burst:Crescent s1.3 n16 t.55",
		},
		Aura = {
			"crescents circle; only its edge shines",
			"Halo:Crescent s.8 n4 | Aura:Glow s3.4 n2 c#07070F | Aura:Star4 s.5 n4.4 cA",
		},
		Step = {
			"a round moon shadow slides ahead",
			"Floor:Glow s4 d1 c#07070F | Floor:Crescent s2.4 d1 | Wave s6",
		},
		Signature = {
			"all dark, the shadows tick, the diamond strikes",
			"Pop:Glow s20 d1.3 c#07070F | Pop:Corona s16 d1.5 cS | Floor:StarSigil s20 d1.4 v45 | Pop:Star4 s18 t1 cW d.5 | Burst:Crescent s2 n22 t1",
		},
	},
	Nebula = {
		Gain = {
			"a cocoon of silk with stars in it is pulled away",
			"Halo:Silk s2.6 n5 d.7 cA | Smoke s4 n16 | Burst:Star4 s1.2 n22 t.55 cS | Smoke s4 n12 t.55 cA | Ring s12 t.55 cS",
		},
		Aura = {
			"cloud and silk drift, stars light up",
			"Aura:Smoke s2 n6.6 | Aura:Smoke s1.6 n4.4 cA | Aura:Star4 s.7 n8.8 cS",
		},
		Step = {
			"a puff of violet cloud",
			"Smoke s1.2 n4 @Ground | Fount:Star4 s.5 n3 @Ground cS | Wave s6",
		},
		Signature = {
			"it becomes a cloud over the arena, stars switch on in it",
			"Smoke s8 n22 | Smoke s6 n18 t.15 cA | Halo:Silk s4 n6 d1.6 cA | Burst:Star4 s1.6 n40 t.5 cS | Pop:Lotus s16 t.9 d1.1 cA",
		},
	},
	Singularity = {
		Gain = {
			"everything slides in to a dot, then a thin ring snaps out",
			"Suck:Spark s2.6 n40 cS | Pop:Vortex s9 d.55 v700 | Pop:Glow s4 d.6 c#000000 | Ring s20 t.6 cS | Flash s9 t.6 cW",
		},
		Aura = {
			"sparks fall inward, a thin disc turns",
			"Halo:Spark s1.4 n5 | Trail:Vortex s6 n.6 @Chest | Aura:Glow s2.6 n2 c#000000",
		},
		Step = {
			"the floor dips like a sheet",
			"Floor:Vortex s3.4 v400 d.9 | Suck:Spark s1 n5 @Ground cS | Wave s6",
		},
		Signature = {
			"sound stops, all is dragged in, a ring of light blasts out",
			"Suck:Spark s3 n50 cS | Suck:Star4 s1.4 n24 cA | Pop:Vortex s18 d1 v700 | Pop:Glow s9 d1 c#000000 | Ring s34 t1 cS | Wave s34 t1 | Flash s18 t1 cW",
		},
	},
}

return {
	Order = Order,
	Shared = Shared,
	Elements = Elements,
	Twists = Twists,
	Lines = Lines,
	Mutations = Mutations,
}
