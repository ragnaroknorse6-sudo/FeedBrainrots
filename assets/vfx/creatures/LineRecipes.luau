--!strict
-- The own effects of creatures 004 to 034, in the recipe language of Recipes.
-- 001 to 003 are in Recipes. What is not here comes from the element or is shared.
-- FoodTwist and ComboTwist play on top of every shared food and combo effect.

type Rows = { [string]: { string } }

local Lines: { [string]: Rows } = {}

Lines.OrreryForgemaster = {
	EggAura = {
		"a gear band ticks round the egg, small sparks",
		"Trail:GearSigil s8 n.5 @Ground | Halo:Gear s.9 n4 v90 | Aura:Spark s.9 n6 cA",
	},
	EggWobble = {
		"the gear jumps one tooth, sparks spray",
		"Pop:Gear s6 v200 d.5 | Burst:Spark s2 n18 cA | Ring s8 cS",
	},
	EggHatch = {
		"the gear spins up, the halves unscrew, light pours out",
		"Pop:Gear s9 v600 d.6 | Ring s8 t.2 cA | Flash s11 t.45 | Burst:Gear s1.6 n16 t.45 | Burst:Spark s2.6 n24 t.45 cA | Wave s15 t.45",
	},
	Idle = {
		"a gear turns behind it, a spark falls",
		"Trail:Gear s4 n.7 v60 @Chest | Aura:Spark s.8 n4 cA",
	},
	Run = {
		"sparks and steam fly from its feet",
		"Trail:Spark s1.6 n26 @Ground cA | Trail:Smoke s2 n14 @Ground cS | Trail:Gear s1 n8",
	},
	Happy = {
		"it strikes its own chest like a bell, gears jump out",
		"Ring s8 cS | Ring s12 t.15 | Fount:Gear s1.3 n14 | Burst:Spark s2 n18 cA",
	},
	EvolveBaby = {
		"it powers on: rings light one by one",
		"Ring s5 cA | Ring s8 t.2 cA | Ring s11 t.4 cA | Flash s10 t.5 | Burst:Gear s1.3 n16 t.5 | Floor:GearSigil s11 t.4 d1.4 | Wave s13 t.5",
	},
	EvolveGrown = {
		"plates bolt on with showers of sparks",
		"Suck:ShieldHex s1.8 n14 | Suck:Gear s1.6 n14 t.3 | Burst:Spark s2.6 n26 t.4 cA | Burst:Spark s2.6 n26 t.6 cA | Pop:Hammer s7 t.7 cS d.4 | Flash s14 t.85 | Wave s19 t.85 | Floor:GearSigil s16 t.85 d1.6",
	},
	EvolveApex = {
		"brass rings lock into orbit, then one anvil strike",
		"Trail:GearSigil s20 n1 d1.4 @Ground | Halo:Planet s2 n5 d1.8 v260 cS | Ring s10 t.3 | Ring s14 t.5 | Ring s18 t.7 | Pop:Hammer s11 t.85 d.35 cS | Flash s22 t1.05 cW | Wave s30 t1.05 | Burst:Spark s4 n40 t1.05 cA | Burst:Gear s2.4 n22 t1.05 | Floor:Crack s18 t1.05 d1.6 cA",
	},
	ApexAura = {
		"an orrery turns round it, planets on brass rings",
		"Trail:GearSigil s12 n.35 @Ground | Halo:Planet s1.4 n4 v80 cS | Trail:RingThin s9 n.6 @Chest | Aura:Spark s1 n6 cA",
	},
	PowerBasic = {
		"a wrench knock, sparks and one loose gear",
		"Pop:HitStar s5.4 cA @Hit d.35 | Burst:Spark s2 n18 cS @Hit | Burst:Gear s1.2 n5 @Hit | Ring s9 @Hit | Wave s9 @HitGround",
	},
	UltimateCharge = {
		"the whole sky machine turns over its head",
		"Pop:GearSigil s16 d1.6 v160 | Pop:Gear s8 d1.6 v300 cS | Halo:Planet s1.8 n6 d1.5 v300 cA | Suck:Spark s2.4 n30 t.3 cA | Floor:GearSigil s18 d1.7 cA",
	},
	UltimateStrike = {
		"a hammer the size of a house comes down on a glowing anvil",
		"Fall:Hammer s13 n1 @Hit | Flash s26 t.3 cW @Hit | Wave s32 t.3 @HitGround | Wave s22 t.42 cA @HitGround | Floor:Crack s22 t.3 d2 cA @HitGround | Burst:Spark s5 n44 t.3 cA @Hit | Burst:Gear s2.6 n24 t.3 @Hit | Pop:GearSigil s16 t.5 v200 d1.2 cS @Hit",
	},
	Enter = {
		"it lands, the floor turns like a clock",
		"Fall:Gear s6 n1 | Flash s11 t.3 | Floor:GearSigil s17 t.3 d1.6 v120 | Wave s18 t.3 | Burst:Spark s2.6 n28 t.3 cA",
	},
	KnockedOut = {
		"springs and gears fall out, the light flickers off",
		"Burst:Gear s1.6 n16 | Burst:Spark s2 n16 cA | Smoke s2.8 n10 c#5A5048 | Glow s5 t.5 d.3 cA | Glow s4 t1 d.3 cA",
	},
	Win = {
		"all its rings open and planets of light rise",
		"Pop:GearSigil s15 d2 v90 | Halo:Planet s2.2 n6 d2 cA | Fount:Gear s1.6 n24 | Fall:Spark s1.6 n30 t.5 cS | Wave s18",
	},
	StatusShield = {
		"brass rings turn into a cage of light",
		"Dome s9 | Halo:ShieldHex s2.2 n6 cS | Trail:GearSigil s10 n.5 @Ground",
	},
	FoodTwist = {
		"gears click round it",
		"Halo:Gear s1.2 n4 t.25 d1 v260 | Burst:Spark s1.8 n14 t.35 cA",
	},
	ComboTwist = {
		"a great gear turns behind it",
		"Pop:Gear s11 t.15 v220 d1.2 | Burst:Spark s3 n28 t.5 cA",
	},
}

Lines.Worldshell = {
	EggAura = {
		"moss breathes, tiny leaves float up",
		"Aura:Leaf s.9 n6 | Trail:LeafSigil s8 n.5 @Ground | Halo:Rock s.7 n3 v60 cS",
	},
	EggWobble = {
		"a low rumble, pebbles hop",
		"Fount:Rock s.9 n14 cS @Ground | Wave s10 cS | Smoke s1.8 n8 @Ground cS",
	},
	EggHatch = {
		"it splits down the middle and green light comes out",
		"Pop:Crack s8 cS d.4 | Pillar s3 t.35 d.6 | Flash s10 t.4 | Burst:Rock s1.6 n18 t.4 cS | Fount:Leaf s1.3 n20 t.45 | Wave s15 t.4",
	},
	Idle = { "leaves drift off its shell", "Aura:Leaf s.9 n5 | Aura:Glow s.8 n3 cS" },
	Run = {
		"the ground shakes, dust and leaves behind it",
		"Trail:Smoke s2.4 n16 @Ground cS | Trail:Leaf s1.1 n18 | Trail:Rock s.9 n10 @Ground cS",
	},
	Happy = {
		"flowers pop out all over its shell",
		"Fount:Petal s1.2 n18 c#FF9AC4 @Sky | Fount:Leaf s1.2 n14 @Sky | Wave s12 | Floor:LeafSigil s10 d1",
	},
	EvolveBaby = {
		"a sprout breaks through the rubble",
		"Burst:Rock s1.4 n18 cS | Pop:Tree s5 t.3 @Ground d1 | Flash s9 t.3 | Fount:Leaf s1.2 n20 t.3 | Wave s13 t.3",
	},
	EvolveGrown = {
		"shell plates rise in turn, leaves swirl round it",
		"Floor:Vortex s14 v400 d1.1 | Halo:Leaf s2 n7 d1 v340 | Fount:Rock s1.6 n8 t.2 cS | Fount:Rock s1.8 n8 t.45 cS | Fount:Rock s2 n8 t.7 cS | Flash s14 t.9 | Wave s20 t.9 | Burst:Leaf s1.6 n28 t.9",
	},
	EvolveApex = {
		"a tree grows in one second, islands of stone lift into orbit",
		"Floor:Crack s16 d1 cA | Fount:Rock s2.2 n20 cS | Pop:Tree s17 t.5 d2 @Ground | Halo:Rock s3 n6 t.7 d2 v90 cS | Flash s18 t.5 | Wave s28 t.5 | Fount:Drop s1.4 n34 t.8 cA @Sky | Floor:LeafSigil s24 t.5 d2.4 | Fall:Leaf s1.6 n34 t1 d1.2",
	},
	ApexAura = {
		"floating stones circle, a waterfall mist shines",
		"Trail:LeafSigil s12 n.35 @Ground | Halo:Rock s1.7 n5 v50 cS | Aura:Leaf s1 n7 | Aura:Drop s.6 n6 cA",
	},
	PowerBasic = {
		"a shell bump, pebbles and leaves fly",
		"Pop:HitStar s5 cS @Hit d.35 | Burst:Rock s1.2 n12 cS @Hit | Burst:Leaf s1.1 n10 @Hit | Wave s11 @HitGround | Smoke s2 n6 cS @HitGround",
	},
	UltimateCharge = {
		"pieces of the arena lift off and gather over its shell",
		"Rise:Rock s2.4 n20 d1 cS | Floor:LeafSigil s20 d1.8 | Suck:Rock s2 n24 t.4 cS | Glow s9 d1.6 | Halo:Tree s2.6 n5 t.3 d1.4 v120",
	},
	UltimateStrike = {
		"a whole small world drops on the foe and turns into a forest",
		"Fall:Planet s15 n1 @Hit | Flash s26 t.32 @Hit | Wave s34 t.32 @HitGround | Floor:Crack s24 t.32 d2 cA @HitGround | Burst:Rock s3 n30 t.32 cS @Hit | Pop:Tree s15 t.5 d1.6 @HitGround | Fount:Leaf s2.4 n34 t.5 @HitGround | Smoke s5 n16 t.35 cS @HitGround",
	},
	Enter = {
		"it falls like a hill, grass runs out from it",
		"Fall:Rock s6 n1 cS | Flash s9 t.3 | Wave s20 t.3 | Floor:LeafSigil s18 t.35 d1.6 | Smoke s3.4 n14 t.3 cS @Ground | Fount:Leaf s1.4 n22 t.4",
	},
	KnockedOut = {
		"it becomes a quiet hill, one flower grows on it",
		"Smoke s2.8 n12 cS @Ground | Wave s10 cS | Pop:Lotus s4 t.7 d1.2 c#FF9AC4 @Sky | Fall:Leaf s1 n14 d1.2",
	},
	Win = {
		"a rainbow stands over the island",
		"Pop:Bow s15 t.2 d2 cW @Sky | Fount:Leaf s1.6 n28 | Fount:Drop s1.2 n26 cA @Sky | Wave s18 | Rise:Petal s1.2 n20 t.5 c#FF9AC4",
	},
	StatusShield = {
		"roots and stones close into a hill",
		"Dome s9.5 | Halo:Rock s2.2 n6 v70 cS | Trail:LeafSigil s11 n.5 @Ground",
	},
	FoodTwist = {
		"a small tree shoots up on its back",
		"Pop:Tree s4.6 t.3 d1 @Sky | Fount:Leaf s1 n14 t.35 @Sky",
	},
	ComboTwist = {
		"stones lift off and circle",
		"Halo:Rock s2 n6 t.2 d1.3 v160 cS | Fount:Leaf s1.6 n24 t.5",
	},
}

Lines.AuroraRegent = {
	EggAura = {
		"warm light breathes out through a golden fringe",
		"Aura:Glow s2 n5 | Halo:Star4 s1.1 n5 cS | Trail:SunSigil s8 n.5 @Ground",
	},
	EggWobble = {
		"a ray slips out of the crack",
		"Pop:Corona s8 d.5 | Burst:Star4 s1.2 n14 cS | Wave s8",
	},
	EggHatch = {
		"it opens like a sunrise, rays fan out",
		"Pop:Corona s13 t.2 d1 | Pop:SunSigil s8 t.2 d.8 cS | Flash s11 t.4 | Pillar s3.4 t.4 d.8 | Burst:Star4 s1.5 n24 t.4 cS | Wave s16 t.4 cA",
	},
	Idle = { "light flecks lift off its mane", "Aura:Star4 s1 n6 | Aura:Glow s1.2 n3 cA" },
	Run = {
		"a ribbon of dawn flows from its mane",
		"Trail:Silk s2 n16 cA | Trail:Star4 s1.1 n22 | Trail:Glow s2.4 n14 cS",
	},
	Happy = {
		"it shakes its mane and light sprays everywhere",
		"Burst:Star4 s1.5 n28 | Pop:Corona s9 d.6 | Ring s9 cA | Fall:Star4 s1 n14 t.35 cS",
	},
	EvolveBaby = {
		"a yawn, a puff of light, a paw print of gold",
		"Flash s10 | Pop:Paw s6 t.15 d.8 cS | Burst:Star4 s1.4 n22 | Floor:SunSigil s11 d1.5 | Wave s13",
	},
	EvolveGrown = {
		"the mane catches light hair by hair, then flares",
		"Suck:Star4 s1.2 n26 cS | Halo:Glow s1.8 n8 d.8 v260 | Pop:Corona s15 t.8 d.9 | Flash s14 t.8 | Wave s20 t.8 cA | Burst:Star4 s1.8 n28 t.8 | Pop:Antler s8 t.9 cS d.8 @Sky",
	},
	EvolveApex = {
		"one roar, and a curtain of aurora rises behind it",
		"Ring s10 cS | Ring s16 t.15 cS | Ring s22 t.3 cS | Flash s18 t.45 cW | Rise:Silk s5 n12 t.5 cA v7 | Rise:Silk s5 n12 t.75 c#8FA8FF v7 | Pop:Antler s15 t.6 d1.8 | Pop:Corona s20 t.5 d1.8 | Floor:SunSigil s24 t.5 d2.4 | Wave s28 t.5 cA | Fall:Star4 s1.5 n34 t1 d1.2 cS",
	},
	ApexAura = {
		"northern lights sway behind it, a sun sign underfoot",
		"Trail:SunSigil s12 n.35 @Ground | Aura:Silk s2.6 n3 cA | Halo:Star4 s1.4 n5 v70 | Aura:Glow s3 n3 cS",
	},
	PowerBasic = {
		"a paw swat leaves a print of light",
		"Pop:Paw s5.4 @Hit d.4 | Flash s7 cS @Hit | Burst:Star4 s1.2 n16 @Hit | Ring s9 cA @Hit",
	},
	UltimateCharge = {
		"the arena goes to night, its mane is the only sun",
		"Glow s18 d1.6 c#141A3A | Pop:Corona s12 d1.7 | Suck:Star4 s1.5 n34 t.3 cS | Halo:Silk s3 n6 d1.6 cA | Floor:SunSigil s19 d1.8",
	},
	UltimateStrike = {
		"dawn breaks: a roar of light sweeps the arena",
		"Beam s8 d.9 | Beam s3.4 d.9 cW | Flash s24 t.1 cW @Hit | Pop:Corona s20 t.1 d1.2 @Hit | Wave s32 t.1 cA @HitGround | Wave s22 t.25 @HitGround | Rise:Silk s5 n16 t.3 cA v10 @HitGround | Burst:Star4 s2.4 n34 t.1 cS @Hit | Pop:Paw s10 t.45 cS @Hit d.9",
	},
	Enter = {
		"a sunbeam finds it, the mane flares",
		"Pillar s6 d.9 cS | Flash s11 t.2 | Pop:Corona s14 t.25 d1.1 | Floor:SunSigil s16 t.25 d1.6 | Wave s18 t.25 cA | Fall:Star4 s1.2 n22 t.4 d.8",
	},
	KnockedOut = {
		"the light in its mane goes out like a lamp",
		"Glow s8 d.4 | Glow s5 t.5 d.3 | Glow s10 t.7 d1 c#10142E | Fall:Star4 s1.1 n16 t.3 d1.1 cS | Smoke s2 n6 cS @Ground",
	},
	Win = {
		"a crown of antlers in the sky, aurora all round",
		"Pop:Antler s13 d2 @Sky | Pop:Corona s15 d1.8 | Rise:Silk s4 n16 t.2 cA v7 | Fount:Star4 s1.7 n28 cS | Wave s20",
	},
	StatusShield = {
		"a golden dome with turning rays",
		"Dome s9.5 | Trail:SunSigil s11 n.6 @Ground | Halo:Star4 s1.6 n6 cS",
	},
	FoodTwist = {
		"its mane flashes gold",
		"Pop:Corona s7.5 t.3 d.7 | Burst:Star4 s1.2 n16 t.35 cS",
	},
	ComboTwist = {
		"aurora ribbons rise behind it",
		"Rise:Silk s3.4 n12 t.3 cA v7 | Pop:Corona s13 t.45 d.9",
	},
}

Lines.MeteorColossus = {
	EggAura = {
		"hot seams pulse, embers climb",
		"Aura:Ember s.9 n8 | Aura:Glow s2.4 n3 | Trail:Crack s6 n.7 @Ground cS",
	},
	EggWobble = {
		"a seam bursts and spits fire",
		"Pop:Crack s6 cS d.4 | Fount:Ember s1.1 n20 | Smoke s1.8 n6 c#4A3A3A",
	},
	EggHatch = {
		"the seams heat to white, it cracks like a geode",
		"Glow s9 d.5 | Pop:Crack s9 t.2 cS d.4 | Flash s12 t.45 | Burst:Rock s2 n20 t.45 | Burst:IceSpike s1.6 n14 t.45 cA | Fount:Flame s1.8 n18 t.45 | Wave s16 t.45",
	},
	Idle = { "embers rise from its back", "Aura:Ember s.9 n8 | Aura:Smoke s1.8 n1.5 c#4A3A3A" },
	Run = {
		"burning footprints and flying stones",
		"Trail:Ember s1.2 n26 @Ground | Trail:Rock s1.2 n14 @Ground | Trail:Flame s1.8 n16 @Ground cS",
	},
	Happy = {
		"it stomps, small volcanoes puff round it",
		"Wave s13 | Floor:Crack s10 d1 cS | Fount:Ember s1.3 n28 cS | Fount:Rock s1.2 n10",
	},
	EvolveBaby = {
		"it stomps out and hiccups one big ember",
		"Burst:Rock s1.6 n20 | Flash s10 | Wave s14 | Pop:Ember s4 t.4 cS @Mouth d.6 | Fount:Ember s1 n18 t.4 @Mouth",
	},
	EvolveGrown = {
		"its spines ignite one after another",
		"Pop:Flame s5 t.1 d.5 | Pop:Flame s6.5 t.3 d.5 cS | Pop:Flame s8 t.5 d.5 | Fount:IceSpike s2.2 n12 t.5 cA | Flash s14 t.8 | Wave s20 t.8 | Burst:Rock s2 n24 t.8 | Floor:Crack s15 t.8 d1.6 cS",
	},
	EvolveApex = {
		"a meteor hits it head on; the smoke clears and it stands there, twice the size",
		"Fall:Rock s12 n1 | Trail:Flame s3 n40 d.35 @Sky | Flash s24 t.32 cW | Wave s32 t.32 | Wave s22 t.45 cS | Floor:Crack s24 t.32 d2.4 cS | Smoke s6 n18 t.35 c#3A2C30 | Burst:Rock s3 n34 t.32 | Fount:IceSpike s3 n14 t1 cA | Pop:Corona s16 t1 d1.2 | Fount:Flame s3 n30 t1 cS",
	},
	ApexAura = {
		"lava cracks glow under it, burning rocks circle",
		"Trail:RockSigil s12 n.35 @Ground | Halo:Rock s1.7 n5 v70 | Aura:Ember s1 n10 cS | Aura:Glow s3.4 n2",
	},
	PowerBasic = {
		"a stone fist, a burst of embers",
		"Pop:HitStar s6 cS @Hit d.35 | Burst:Ember s1.3 n18 @Hit | Burst:Rock s1.3 n8 @Hit | Floor:Crack s7 d.7 cS @HitGround | Wave s11 @HitGround",
	},
	UltimateCharge = {
		"its crest burns white, the sky turns red",
		"Glow s18 d1.6 c#7A1408 | Suck:Ember s1.6 n36 cS | Floor:Crack s18 d1.8 | Fount:Flame s2.4 n30 t.4 | Pop:Corona s12 t.5 d1.2 cS",
	},
	UltimateStrike = {
		"it calls the meteor down again, on the foe",
		"Floor:RockSigil s18 d.6 cA @HitGround | Fall:Rock s16 n1 t.1 @Hit | Fall:Ember s2.4 n24 t.1 cS @Hit | Flash s28 t.42 cW @Hit | Wave s36 t.42 @HitGround | Wave s25 t.55 cS @HitGround | Floor:Crack s28 t.42 d2.2 cS @HitGround | Burst:Rock s3.6 n36 t.42 @Hit | Fount:Flame s3.4 n34 t.45 @HitGround | Smoke s6 n18 t.55 c#3A2C30 @Hit",
	},
	Enter = {
		"it drops in on fire and the floor breaks",
		"Fall:Rock s7 n1 | Flash s12 t.3 | Floor:Crack s16 t.3 d1.6 cS | Wave s20 t.3 | Fount:Ember s1.4 n30 t.3 cS | Smoke s3.4 n12 t.35 c#4A3A3A @Ground",
	},
	KnockedOut = {
		"it cools to black stone, one seam still glows",
		"Smoke s3.6 n14 c#4A3A3A | Fall:Ember s.9 n16 c#8A7A78 d1 | Floor:Crack s9 d1.6 | Glow s4 t.6 d1.2 cA",
	},
	Win = {
		"it erupts: a fountain of fire and crystal",
		"Pillar s5 d1 | Fount:Flame s2.4 n34 | Fount:IceSpike s2 n16 t.2 cA | Fount:Rock s2 n18 t.2 | Wave s20 | Floor:RockSigil s18 d2 cS | Fall:Ember s1.1 n30 t.7 d1 cS",
	},
	StatusShield = {
		"a wall of crystal grows round it",
		"Dome s9.5 cA | Halo:IceSpike s2.6 n7 cA v60 | Trail:RockSigil s11 n.5 @Ground",
	},
	FoodTwist = {
		"its back seams flare up",
		"Fount:Ember s1.1 n20 t.3 cS @Sky | Pop:Crack s5 t.3 cS d.5",
	},
	ComboTwist = {
		"small meteors come down round it",
		"Fall:Rock s2.2 n10 t.3 | Floor:Crack s13 t.6 d1 cS | Fount:Ember s1.4 n24 t.6 cS",
	},
}

Lines.SolarPhoenixDrake = {
	EggAura = {
		"sun rays turn round the shell, embers float",
		"Aura:Ember s.9 n7 | Trail:SunSigil s8 n.5 @Ground | Halo:Flame s1.1 n5 v90 cA",
	},
	EggWobble = {
		"the rays spin up and flick sparks",
		"Pop:Corona s8 d.5 v200 cA | Fount:Ember s1.1 n18 | Wave s9",
	},
	EggHatch = {
		"the shell burns away to embers from top to bottom",
		"Aura:Flame s2.2 n40 d.5 | Flash s12 t.5 | Pop:Corona s14 t.5 d.8 cA | Burst:Ember s1.5 n30 t.5 | Burst:Feather s1.5 n14 t.5 cS | Wave s16 t.5",
	},
	Idle = { "its tail burns like a candle", "Aura:Ember s.9 n7 cA | Aura:Flame s1.3 n5" },
	Run = {
		"a road of fire behind it",
		"Trail:Flame s2.2 n30 | Trail:Ember s1 n24 cS | Trail:Glow s2.6 n12 cA",
	},
	Happy = {
		"a smoke ring, then a loop of fire through it",
		"Ring s7 c#C8B8B0 | Halo:Flame s2 n6 t.15 d.9 v420 | Burst:Ember s1.2 n22 t.3 cS | Wave s11 t.3",
	},
	EvolveBaby = {
		"it flaps, falls, and puffs a smoke ring",
		"Flash s11 | Burst:Feather s1.6 n20 | Ring s6 t.4 c#C8B8B0 @Mouth | Smoke s1.8 n8 t.4 c#8A7A78 @Mouth | Wave s13 | Fount:Ember s1.1 n20",
	},
	EvolveGrown = {
		"a spiral of fire lifts it, it lands wings first",
		"Floor:Vortex s15 v600 d1 | Halo:Flame s2.6 n8 d.9 v480 | Pillar s5 t.3 d.7 | Flash s15 t.85 | Wave s21 t.85 cS | Burst:Feather s2.2 n24 t.85 | Burst:Ember s1.4 n28 t.85 cS",
	},
	EvolveApex = {
		"it falls to ash. One second of nothing. Then it rises",
		"Burst:Ember s1.2 n26 c#8A7A78 | Smoke s4 n14 c#4A4040 | Glow s4 t.6 d.4 cS | Pillar s8 t1 d1.2 | Flash s26 t1 cW | Pop:Corona s22 t1 d1.7 cA | Wave s32 t1 | Wave s23 t1.15 cS | Fount:Flame s3.4 n40 t1 | Burst:Feather s3 n30 t1 cS | Floor:SunSigil s26 t1 d2.2 cA",
	},
	ApexAura = {
		"a sun ring turns behind it, burning feathers fall",
		"Trail:Corona s11 n.5 @Chest cA | Trail:SunSigil s12 n.35 @Ground | Aura:Feather s1.3 n4 | Aura:Ember s1 n9 cS",
	},
	PowerBasic = {
		"a wing slap that leaves fire in the air",
		"Slash s9 n2 cS @Hit | Burst:Flame s1.4 n14 @Hit | Burst:Ember s1 n14 cS @Hit | Flash s7 @Hit | Wave s10 @HitGround",
	},
	UltimateCharge = {
		"it climbs into the sun and becomes one",
		"Rise:Flame s3 n26 v24 | Pop:Corona s15 t.3 d1.4 cA @Sky | Pop:Glow s8 t.3 d1.4 cS @Sky | Suck:Ember s1.6 n34 cS | Floor:SunSigil s20 d1.8",
	},
	UltimateStrike = {
		"the sun itself comes down with wings",
		"Fall:Feather s9 n1 v34 cS @Hit | Fall:Flame s6 n6 v34 @Hit | Flash s28 t.27 cW @Hit | Pop:Corona s24 t.27 d1.4 cA @Hit | Pillar s9 t.27 d.9 @HitGround | Wave s36 t.27 @HitGround | Wave s25 t.4 cS @HitGround | Burst:Feather s3.4 n34 t.27 @Hit | Fount:Flame s3.6 n36 t.3 @HitGround | Floor:SunSigil s26 t.3 d1.9 cA @HitGround",
	},
	Enter = {
		"a burning comet spreads its wings at the last moment",
		"Fall:Flame s6 n1 v30 | Flash s12 t.3 | Pop:Corona s15 t.3 d1 cA | Burst:Feather s2 n24 t.3 | Wave s20 t.3 | Floor:SunSigil s17 t.3 d1.6",
	},
	KnockedOut = {
		"a heap of ash with one warm spark in it",
		"Smoke s3.4 n14 c#5A4C4A | Fall:Ember s.8 n22 c#9A8A84 d1.1 | Fall:Feather s1.5 n8 d1.1 | Glow s3.6 t.7 d1.2 cS @Ground",
	},
	Win = {
		"a phoenix of light rises over it",
		"Pillar s5 d1 cA | Pop:Corona s18 d2 cA | Rise:Feather s2.4 n24 v12 cS | Fount:Flame s2.4 n32 | Fall:Ember s1.1 n30 t.7 d1.1 cS | Wave s21",
	},
	StatusShield = {
		"burning wings close round it",
		"Dome s9.5 | Halo:Feather s2.4 n7 cS v80 | Aura:Flame s1.7 n10",
	},
	FoodTwist = {
		"its feathers light up from the tips",
		"Burst:Feather s1.4 n12 t.3 cS | Halo:Flame s1.3 n5 t.3 d.9 v260",
	},
	ComboTwist = {
		"a sun rises behind it",
		"Pop:Corona s15 t.35 d1.1 cA | Rise:Feather s1.7 n14 t.4",
	},
}

Lines.HorizonSeraph = {
	EggAura = {
		"ribbons of wind wrap the shell",
		"Halo:Silk s1.7 n4 v120 | Aura:Feather s.9 n4 cS | Trail:Vortex s7 n.7 v90 @Ground cA",
	},
	EggWobble = {
		"it spins like a top, wind whips off it",
		"Floor:Vortex s9 v700 d.6 | Burst:Feather s1 n12 cS | Ring s8 cA",
	},
	EggHatch = {
		"the shell unravels like one long ribbon",
		"Halo:Silk s2.4 n6 d.7 v500 | Rise:Silk s2 n12 t.2 cA v16 | Flash s11 t.55 | Burst:Feather s1.6 n26 t.55 cS | Ring s15 t.55 | Wave s16 t.55 cA",
	},
	Idle = {
		"feathers float round it, never landing",
		"Aura:Feather s1.1 n5 cS | Aura:Silk s1.4 n2",
	},
	Run = {
		"it leaves a painted line in the air",
		"Trail:Silk s2.2 n24 | Trail:Feather s1.2 n18 cS | Trail:Silk s1.8 n18 cA",
	},
	Happy = {
		"a full loop in the air, drawn in light",
		"Ring s11 cS | Ring s14 t.12 | Halo:Feather s1.7 n8 d.9 v440 cS | Burst:Silk s1.7 n14 t.25 cA",
	},
	EvolveBaby = {
		"it shoots up, loops once, lands in its own feathers",
		"Pillar s3 d.5 cS | Ring s12 t.2 | Flash s10 t.2 | Fall:Feather s1.3 n26 t.4 d.8 cS | Wave s14 | Floor:Vortex s11 v400 d1.1 cA",
	},
	EvolveGrown = {
		"a whirlwind takes it up in a corkscrew",
		"Floor:Vortex s16 v720 d1.2 | Pop:Vortex s12 t.2 v720 d.8 cA | Rise:Feather s1.7 n26 v20 cS | Rise:Silk s2.4 n18 t.2 v18 | Flash s14 t.9 | Ring s19 t.9 cS | Wave s20 t.9 | Burst:Feather s2 n24 t.9 cS",
	},
	EvolveApex = {
		"it draws a full circle in the sky, and the circle opens into aurora",
		"Pop:RingThin s20 d1.6 cS | Halo:Star4 s2 n10 d1 v360 cS | Flash s20 t.8 cW | Rise:Silk s6 n14 t.85 v8 | Rise:Silk s6 n14 t1.05 cA v8 | Burst:Feather s3 n34 t.8 cS | Wave s30 t.8 | Ring s27 t.8 cA | Ring s22 t1 | Floor:StarSigil s25 t.8 d2.3 | Fall:Feather s1.8 n34 t1.3 d1.2 cS",
	},
	ApexAura = {
		"a ring of wind through its coils, aurora on its wings",
		"Trail:Vortex s11 n.6 v70 @Ground | Halo:Feather s1.7 n6 v60 cS | Aura:Silk s2.4 n4 cA | Aura:Star4 s1 n5 cS",
	},
	PowerBasic = {
		"a tail flick, the air snaps",
		"Slash s10 n2 cS @Hit | Ring s10 @Hit | Burst:Feather s1.2 n12 cS @Hit | Burst:Silk s1.3 n8 cA @Hit | Flash s6 @Hit",
	},
	UltimateCharge = {
		"it coils round the whole arena, the clouds turn",
		"Pop:Vortex s22 d1.7 v200 cS | Floor:Vortex s22 d1.7 v400 | Halo:Feather s2.4 n10 d1.6 v360 cS | Suck:Silk s2.4 n26 t.3 cA | Glow s8 d1.6 cS",
	},
	UltimateStrike = {
		"the horizon folds: a hurricane with wings",
		"Pop:Vortex s22 d1.6 v800 @Hit | Floor:Vortex s28 d1.6 v700 cS @HitGround | Flash s22 t.15 cW @Hit | Rise:Silk s5 n24 t.1 v24 @HitGround | Rise:Feather s3 n34 t.2 v24 cS @HitGround | Slash s18 n4 t.3 cS @Hit | Ring s28 t.6 cA @Hit | Wave s34 t.6 @HitGround | Burst:Feather s3 n34 t.6 cS @Hit",
	},
	Enter = {
		"the clouds open and it winds down a sunbeam",
		"Pillar s5 d1 cS | Halo:Silk s2.7 n6 d1 v440 | Flash s10 t.35 | Ring s17 t.35 cA | Fall:Feather s1.6 n26 t.2 d.9 cS | Floor:StarSigil s17 t.35 d1.5",
	},
	KnockedOut = {
		"the wind drops; feathers rock slowly down",
		"Fall:Feather s1.7 n24 d1.4 cS | Floor:Vortex s10 v60 d1.6 | Smoke s2.4 n8 cS @Ground",
	},
	Win = {
		"it writes a ribbon of aurora across the sky",
		"Rise:Silk s5 n16 v7 | Rise:Silk s5 n16 t.25 cA v7 | Pop:RingThin s16 d2 cS | Burst:Feather s2.2 n28 cS | Halo:Star4 s1.8 n8 d2 cS | Wave s20",
	},
	StatusShield = {
		"wind circles it so fast that it shines",
		"Dome s9.5 cS | Halo:Silk s2.6 n6 v420 | Trail:Vortex s11 n1 v300 @Ground",
	},
	FoodTwist = {
		"a ribbon of wind loops round it",
		"Halo:Silk s1.7 n4 t.25 d.9 v440 | Burst:Feather s1.2 n12 t.35 cS",
	},
	ComboTwist = {
		"a whirlwind carries it all into the air",
		"Pop:Vortex s13 t.2 v600 d1.1 | Rise:Feather s1.7 n18 t.3 v18 cS",
	},
}

Lines.ConstellationOracle = {
	EggAura = {
		"two rings tilt round it, stars blink",
		"Trail:RingThin s7 n.7 @Chest cA | Halo:Star4 s1.1 n5 cS | Trail:EyeSigil s8 n.5 @Ground",
	},
	EggWobble = {
		"the rings stop, then jump",
		"Ring s7 cA | Ring s9 t.15 cS | Burst:Star4 s1.1 n14 cS",
	},
	EggHatch = {
		"the rings line up and the egg opens like an eye",
		"Ring s9 cA | Ring s9 t.2 cS | Pop:Eye s8 t.35 d.7 cS | Flash s11 t.5 | Burst:Star4 s1.6 n26 t.5 cA | Pop:Constellation s10 t.5 d1 cS | Wave s15 t.5",
	},
	Idle = {
		"three stars think along with it",
		"Halo:Star4 s1.2 n3 cA @Sky | Aura:Star4 s.8 n6 cS",
	},
	Run = {
		"it leaves a line of joined stars",
		"Trail:Star4 s1.5 n20 cA | Trail:Constellation s3 n7 cS | Trail:Glow s2.2 n12",
	},
	Happy = {
		"it claps and its stars dance",
		"Halo:Star4 s1.7 n8 d1 v420 cA | Ring s9 cS | Burst:Star4 s1.4 n20 t.2 cS | Pop:Constellation s8 t.2 d.8",
	},
	EvolveBaby = {
		"it blinks, and three stars blink back",
		"Pop:Eye s6 d.6 cS | Flash s9 t.3 | Pop:Star4 s4 t.35 cA @Sky | Pop:Star4 s4 t.5 cA @LeftHand | Pop:Star4 s4 t.65 cA @RightHand | Wave s13 t.3 | Floor:EyeSigil s11 t.3 d1.4",
	},
	EvolveGrown = {
		"one finger draws a star line, and it steps through",
		"Pop:Constellation s13 d1.1 cA | Trail:Star4 s1.7 n30 d.8 @RightHand cS | Suck:Star4 s1.3 n26 t.2 cS | Flash s14 t.9 | Wave s20 t.9 cA | Burst:Star4 s1.8 n28 t.9 cS | Floor:EyeSigil s17 t.9 d1.6",
	},
	EvolveApex = {
		"points of light connect into its own shape, then it steps out of the picture",
		"Fall:Star4 s1.8 n24 cS | Pop:Constellation s18 t.3 d1.6 cA | Pop:EyeSigil s20 t.7 d1.7 v60 | Flash s20 t1 cW | Wave s30 t1 | Ring s24 t1 cA | Halo:Planet s2.4 n6 t1 d1.7 cS | Burst:Star4 s2.6 n36 t1 cA | Floor:EyeSigil s25 t1 d2.2 cS",
	},
	ApexAura = {
		"a star map turns behind it, spheres orbit",
		"Trail:EyeSigil s12 n.35 @Ground | Trail:Constellation s9 n.5 @Chest cA | Halo:Planet s1.3 n4 v70 cS | Aura:Star4 s1 n6 cA",
	},
	PowerBasic = {
		"it points; a star taps the foe on the head",
		"Pop:Star4 s7 cA @Hit d.4 | Ring s9 cS @Hit | Burst:Star4 s1.1 n14 cS @Hit | Flash s6 @Hit",
	},
	UltimateCharge = {
		"four hands turn the sky like a wheel",
		"Pop:EyeSigil s19 d1.7 v120 | Pop:Constellation s14 d1.7 cA v60 | Suck:Star4 s1.7 n36 cS | Halo:Star4 s2 n8 d1.6 v360 cA | Floor:StarSigil s20 d1.8 cS",
	},
	UltimateStrike = {
		"it has already seen how this ends: every star points at the foe",
		"Pop:Eye s16 d1.4 cS @Hit | Beam s2.6 d.6 t.2 cA | Fall:Comet s2.8 n14 t.2 cA @Hit | Fall:Comet s2.8 n14 t.4 cS @Hit | Flash s24 t.55 cW @Hit | Pop:Constellation s20 t.55 d1.3 cA @Hit | Wave s32 t.55 @HitGround | Ring s24 t.55 cS @Hit | Floor:EyeSigil s26 t.55 d1.7 @HitGround | Burst:Star4 s2.6 n36 t.55 cS @Hit",
	},
	Enter = {
		"stars gather into a door, it floats out",
		"Suck:Star4 s1.5 n28 cS | Pop:EyeSigil s11 t.25 d1 | Flash s11 t.4 | Wave s18 t.4 cA | Floor:EyeSigil s17 t.4 d1.5 | Burst:Star4 s1.5 n22 t.4 cA",
	},
	KnockedOut = {
		"its star map goes dark, point by point",
		"Pop:Constellation s10 d1.4 | Fall:Star4 s1.2 n18 d1.2 cS | Pop:Eye s4 t.8 d.8 c#4A3A8A",
	},
	Win = {
		"a new constellation, named after it",
		"Pop:Constellation s15 d2 cA @Sky | Halo:Star4 s2 n8 d2 cS | Fount:Star4 s1.8 n28 cA | Ring s16 t.3 cS | Fall:Star4 s1.4 n30 t.7 d1.1 cS | Wave s19",
	},
	StatusShield = {
		"a globe of the night sky, stars joined on it",
		"Dome s9.5 | Trail:Constellation s9 n.8 @Chest cA | Halo:Star4 s1.6 n6 cS",
	},
	FoodTwist = {
		"stars join up over its head",
		"Pop:Constellation s6.5 t.3 d.9 cA @Sky | Burst:Star4 s1.2 n14 t.35 cS",
	},
	ComboTwist = {
		"the star map behind it lights up",
		"Pop:EyeSigil s13 t.2 d1.2 v80 | Halo:Star4 s1.7 n7 t.3 d1.1 cA",
	},
}

Lines.EventideSovereign = {
	EggAura = {
		"a thin violet ring round a hole in the light",
		"Aura:Glow s4.4 n4 c#08040F | Trail:Corona s7.5 n.9 @Chest | Halo:Crescent s1 n4 cS",
	},
	EggWobble = {
		"the light bends toward it for a moment",
		"Suck:Spark s2 n26 cS | Pop:Vortex s7 v500 d.5 | Ring s8 cA",
	},
	EggHatch = {
		"all light is sucked in, the egg folds into nothing, and something looks out",
		"Suck:Spark s2.8 n40 cS | Pop:Glow s12 d.7 c#050209 | Pop:Eye s7 t.4 d.6 cS | Ring s18 t.75 cS | Flash s11 t.75 | Burst:Crescent s1.7 n22 t.75 cS | Wave s17 t.75 cA",
	},
	Idle = {
		"ink drifts up, a crescent circles",
		"Aura:Smoke s2 n5 c#1A0C33 | Halo:Crescent s1.2 n2 cS | Aura:Star4 s.8 n4 cA",
	},
	Run = {
		"a tear in the air closes behind it",
		"Trail:Smoke s2.6 n20 c#1A0C33 | Trail:Crescent s1.4 n16 cS | Trail:Vortex s2.6 n8",
	},
	Happy = {
		"its hands clap from three sides",
		"Pop:Hand s5 cS @LeftHand d.4 | Pop:Hand s5 cS @RightHand d.4 | Pop:Hand s5 t.2 cA @Sky d.4 | Ring s10 t.2 | Burst:Crescent s1.4 n18 t.2 cS",
	},
	EvolveBaby = {
		"it pops out of a tiny portal and looks back in",
		"Pop:Vortex s9 d.8 v500 | Pop:Glow s5 d.8 c#050209 | Flash s9 t.4 cS | Burst:Smoke s2 n14 t.4 c#1A0C33 | Ring s12 t.4 cA | Pop:Eye s4 t.6 cS @Sky d.7",
	},
	EvolveGrown = {
		"two hands tear the air open from the inside",
		"Pop:Crack s12 d.9 cS | Pop:Hand s6 t.2 cS @LeftHand d.7 | Pop:Hand s6 t.2 cS @RightHand d.7 | Pop:Glow s12 t.4 c#050209 d.6 | Flash s14 t.9 cS | Ring s20 t.9 cA | Wave s21 t.9 | Burst:Crescent s2 n26 t.9 cS | Smoke s4 n14 t.9 c#1A0C33",
	},
	EvolveApex = {
		"the screen dims, a ring of fire ignites, six hands arrive one by one",
		"Glow s34 d2 c#050209 | Pop:Vortex s20 t.4 d2 v300 | Pop:Glow s10 t.4 d2 c#000000 | Ring s24 t.4 cA | Pop:Hand s5 t.6 cS @LeftHand d1.4 | Pop:Hand s5 t.75 cS @RightHand d1.3 | Pop:Hand s5 t.9 cS @Sky d1.2 | Halo:Hand s3 n6 t1.05 d1.4 v60 cS | Flash s20 t1.3 | Wave s32 t1.3 | Ring s30 t1.3 cS | Floor:MoonSigil s26 t1 d2 | Halo:Planet s2.2 n5 t1.2 d1.5 cA",
	},
	ApexAura = {
		"an accretion ring turns, hands float, space bends",
		"Trail:Vortex s11 n.6 v120 @Chest | Trail:MoonSigil s12 n.35 @Ground | Halo:Hand s1.9 n6 v40 cS | Aura:Glow s4 n2 c#050209 | Aura:Star4 s1 n5 cA",
	},
	PowerBasic = {
		"a floating hand flicks the foe",
		"Pop:Hand s6 cS @Hit d.4 | Ring s9 cA @Hit | Burst:Crescent s1.2 n12 @Hit | Smoke s2 n6 c#1A0C33 @Hit | Flash s6 cS @Hit",
	},
	UltimateCharge = {
		"it eats the light of the arena, only the ring remains",
		"Glow s40 d1.8 c#050209 | Pop:Corona s16 d1.7 cS | Pop:Glow s9 d1.7 c#000000 | Suck:Spark s3.6 n46 cS | Suck:Crescent s2 n20 t.4 cA | Halo:Hand s2.8 n6 d1.6 v90",
	},
	UltimateStrike = {
		"six hands close the evening round the foe, and open it empty",
		"Pop:Glow s26 d1.2 c#050209 @Hit | Halo:Hand s4.4 n6 d.9 v240 cS @Hit | Suck:Spark s3.4 n46 cS @Hit | Pop:Vortex s18 d1 v800 @Hit | Flash s28 t1 @Hit | Ring s34 t1 cS @Hit | Ring s25 t1.12 cA @Hit | Wave s36 t1 @HitGround | Burst:Crescent s3 n34 t1 cS @Hit | Pop:Eye s13 t1.05 d1 cS @Hit | Floor:MoonSigil s28 t1 d1.4 @HitGround",
	},
	Enter = {
		"a crack in the air, a hand, then the rest of it",
		"Pop:Crack s9 d.5 cS | Pop:Hand s6 t.15 cS d.5 | Pop:Vortex s13 t.35 v500 d.9 | Flash s11 t.45 | Ring s18 t.45 cA | Floor:MoonSigil s17 t.45 d1.5 | Smoke s3.4 n14 t.45 c#1A0C33 @Ground",
	},
	KnockedOut = {
		"it folds into a point; one hand waves",
		"Suck:Smoke s2.6 n18 c#1A0C33 | Pop:Vortex s8 v300 d.8 | Ring s10 t.8 | Pop:Hand s4 t.9 d1 cS @Ground",
	},
	Win = {
		"a moonrise of its own, all six hands raised",
		"Pop:Crescent s14 d2 cS @Sky | Halo:Hand s2.8 n6 d2 v50 cS | Floor:MoonSigil s20 d2 | Fount:Crescent s1.8 n24 cA | Ring s20 t.3 | Fall:Star4 s1.4 n30 t.6 d1.2 cS",
	},
	StatusShield = {
		"its hands stand round it, palms out",
		"Dome s9.5 | Halo:Hand s2.6 n6 v40 cS | Aura:Glow s4 n2 c#050209",
	},
	FoodTwist = {
		"a spare hand wipes its mouth, crescents spin",
		"Pop:Hand s3.4 t.35 cS @Mouth d.6 | Halo:Crescent s1.3 n5 t.25 d1 cS v240",
	},
	ComboTwist = {
		"six hands applaud in the dark",
		"Glow s15 d1.3 c#050209 | Halo:Hand s2.4 n6 t.2 d1.2 v120 cS | Ring s16 t.5 cA",
	},
}

Lines.Bramblehare = {
	EggAura = {
		"a clover turns on top, pollen floats",
		"Halo:Clover s1 n3 v60 | Aura:Glow s.9 n5 cS | Aura:Leaf s.7 n3",
	},
	EggWobble = { "leaves shake loose", "Fall:Leaf s1 n14 @Sky | Wave s8 | Burst:Clover s.9 n8" },
	EggHatch = {
		"the clover spins, the shell peels off like leaves",
		"Pop:Clover s6 v500 d.5 @Sky | Flash s9 t.4 | Burst:Leaf s1.6 n28 t.4 | Burst:Petal s1.1 n14 t.4 cA | Wave s14 t.4",
	},
	Idle = { "a leaf lands, a leaf leaves", "Aura:Leaf s.9 n4 | Aura:Glow s.8 n3 cS" },
	Run = {
		"each hop throws up grass",
		"Trail:Leaf s1.2 n22 @Ground | Trail:Clover s1 n10 @Ground | Trail:Petal s.9 n10 cA",
	},
	Happy = {
		"flowers pop open wherever it lands",
		"Floor:Lotus s9 d1 cA | Fount:Petal s1.2 n18 cA | Fount:Clover s1.1 n12 | Wave s11",
	},
	EvolveBaby = {
		"out it hops, one leaf falls on its nose",
		"Flash s9 | Burst:Leaf s1.4 n22 | Wave s12 | Fall:Leaf s2 n1 t.4 @Mouth | Floor:LeafSigil s10 d1.4",
	},
	EvolveGrown = {
		"a whirl of leaves, it lands on one foot",
		"Floor:Vortex s14 v560 d1 | Halo:Leaf s1.9 n8 d.9 v460 | Flash s13 t.85 | Wave s18 t.85 | Burst:Leaf s1.7 n26 t.85 | Burst:Petal s1.4 n16 t.85 cA",
	},
	EvolveApex = {
		"flowers bloom in a ring, a crown of branches grows",
		"Floor:LeafSigil s22 d2.4 | Halo:Lotus s3 n8 t.2 d1.8 v40 cA | Pillar s6 t.6 d1 cS | Flash s17 t.6 | Pop:Antler s12 t.7 d1.6 cS | Wave s26 t.6 | Fount:Leaf s2 n34 t.6 | Fall:Petal s1.5 n34 t1 d1.3 cA",
	},
	ApexAura = {
		"a garden grows round its feet",
		"Trail:LeafSigil s11 n.35 @Ground | Halo:Clover s1.4 n4 v60 | Aura:Petal s.9 n5 cA | Aura:Leaf s.9 n5",
	},
	PowerBasic = {
		"a two-foot kick, clover everywhere",
		"Pop:HitStar s5.4 cS @Hit d.35 | Burst:Clover s1.2 n14 @Hit | Burst:Leaf s1 n10 @Hit | Wave s11 @HitGround",
	},
	UltimateCharge = {
		"it thumps the ground, roots light up under the arena",
		"Wave s14 | Wave s18 t.3 | Wave s22 t.6 | Floor:LeafSigil s20 d1.8 | Rise:Leaf s1.6 n30 t.3 | Suck:Clover s1.4 n24 t.4 cS",
	},
	UltimateStrike = {
		"a bramble forest bursts up under the foe and flowers",
		"Fount:Thorn s4 n22 @HitGround | Pillar s6 d.7 @HitGround | Flash s20 t.1 @Hit | Wave s28 t.1 @HitGround | Floor:LeafSigil s24 t.1 d1.9 cS @HitGround | Pop:Tree s13 t.35 d1.3 @HitGround | Burst:Leaf s2.6 n34 t.1 @Hit | Halo:Lotus s3 n7 t.6 d1.2 cA @HitGround | Fall:Petal s1.6 n30 t.8 d1 cA @Hit",
	},
	Enter = {
		"three hops, three flowers, there it is",
		"Floor:Lotus s6 cA | Floor:Lotus s9 t.2 cA | Floor:Lotus s13 t.4 d1.4 cA | Flash s9 t.4 | Wave s17 t.4 | Fount:Leaf s1.5 n26 t.4",
	},
	KnockedOut = {
		"it curls up under a blanket of leaves",
		"Fall:Leaf s1.5 n28 d1.3 | Smoke s2 n6 cS @Ground | Pop:Clover s3 t1 d.8 @Sky",
	},
	Win = {
		"a meadow, a rainbow of petals, one lucky clover",
		"Pop:Clover s11 d1.9 @Sky | Floor:LeafSigil s18 d2 | Fount:Petal s1.6 n30 cA | Fount:Leaf s1.5 n22 | Fall:Petal s1.3 n30 t.6 d1.2 cA | Wave s18",
	},
	StatusShield = {
		"a ball of brambles with flowers in it",
		"Dome s9 | Halo:Thorn s2 n8 v70 | Halo:Petal s1.2 n4 cA",
	},
	FoodTwist = {
		"flowers open on its ears",
		"Pop:Lotus s3.6 t.3 cA @Sky d.9 | Fount:Clover s1 n10 t.35 @Sky",
	},
	ComboTwist = {
		"clover rains down for luck",
		"Fall:Clover s1.4 n22 t.3 d.8 | Floor:LeafSigil s14 t.4 d1.2",
	},
}

Lines.Voltiger = {
	EggAura = {
		"arcs jump round the zigzag band",
		"Halo:Bolt s1.1 n4 v240 | Aura:Spark s1.2 n8 cS | Trail:BoltSigil s8 n.5 @Ground",
	},
	EggWobble = {
		"a shock, its shell stands on end",
		"Burst:Bolt s1.3 n14 | Flash s6 cW | Ring s8 cA",
	},
	EggHatch = {
		"the zigzag splits with a bang of light",
		"Halo:Bolt s1.6 n6 d.4 v600 | Pillar s3 t.35 d.2 cW | Flash s13 t.4 cW | Burst:Bolt s2 n26 t.4 | Burst:Spark s2.6 n24 t.4 cS | Wave s15 t.4 cA",
	},
	Idle = { "static crackles over its stripes", "Aura:Bolt s.9 n5 | Aura:Spark s1.1 n6 cS" },
	Run = {
		"it is only a yellow line",
		"Trail:Bolt s1.6 n26 | Trail:Spark s2.4 n28 cS | Trail:Glow s2.4 n16 cA",
	},
	Happy = {
		"a figure eight of sparks",
		"Halo:Spark s2.2 n8 d.8 v700 cS | Burst:Bolt s1.4 n18 t.2 | Ring s9 | Ring s12 t.15 cA",
	},
	EvolveBaby = {
		"its fur stands up, tiny zap",
		"Burst:Spark s1.8 n24 cS | Flash s10 t.3 | Pop:Bolt s5 t.3 | Burst:Bolt s1.4 n18 t.3 | Wave s13 t.3",
	},
	EvolveGrown = {
		"it dashes so fast that there are three of it",
		"Slash s13 n4 cS | Floor:Vortex s15 v900 d.9 | Trail:Spark s3 n50 d.8 | Flash s14 t.85 cW | Wave s20 t.85 | Burst:Bolt s2.2 n28 t.85 | Pop:ClawPrint s9 t.9 cS d.7",
	},
	EvolveApex = {
		"lightning strikes it, and its stripes light up in order",
		"Glow s20 d.8 c#0A1030 | Pillar s8 t.4 d.25 cW | Pillar s10 t.7 d.4 | Flash s24 t.7 cW | Pop:Bolt s18 t.7 d.7 cS | Wave s30 t.7 | Ring s12 t.9 | Ring s17 t1.05 | Ring s22 t1.2 cA | Burst:Bolt s3 n36 t.7 | Floor:BoltSigil s24 t.7 d2.2 | Halo:Bolt s2.2 n8 t.9 d1.4 v420 cS",
	},
	ApexAura = {
		"a storm mane: bolts run round it",
		"Trail:BoltSigil s12 n.35 @Ground | Halo:Bolt s1.7 n6 v260 | Aura:Spark s1.6 n10 cS | Aura:Cloud s1.8 n2 c#5A6488",
	},
	PowerBasic = {
		"a claw swipe with a shock in it",
		"Slash s9 n3 cS @Hit | Pop:ClawPrint s6 t.1 @Hit d.4 | Burst:Bolt s1.3 n12 t.1 @Hit | Flash s7 cW @Hit",
	},
	UltimateCharge = {
		"thunderheads roll in, every hair is a needle",
		"Fall:Cloud s3.4 n14 v3 c#4A5478 | Halo:Bolt s2.2 n8 d1.6 v600 | Suck:Spark s3 n36 cS | Floor:BoltSigil s20 d1.8 | Glow s8 d1.6 cA",
	},
	UltimateStrike = {
		"it becomes the lightning: nine strikes, one roar",
		"Slash s16 n5 @Hit | Pillar s5 t.1 d.12 cW @HitGround | Pillar s6 t.26 d.12 cS @HitGround | Pillar s10 t.45 d.45 @HitGround | Flash s28 t.45 cW @Hit | Pop:Bolt s18 t.45 cS @Hit d.6 | Pop:ClawPrint s14 t.6 @Hit d1 | Burst:Bolt s3.4 n40 t.45 @Hit | Burst:Spark s5 n34 t.45 cS @Hit | Wave s34 t.45 @HitGround | Floor:BoltSigil s26 t.45 d1.8 cA @HitGround",
	},
	Enter = {
		"one bolt, and it is standing in the smoke",
		"Pillar s5 d.3 cW | Flash s14 cW | Burst:Bolt s2 n24 | Wave s19 | Floor:BoltSigil s16 d1.6 | Smoke s2.8 n10 t.1 cS @Ground",
	},
	KnockedOut = {
		"its battery is flat: fizz, fizz, nothing",
		"Burst:Spark s1.6 n14 | Burst:Spark s1.2 n8 t.5 | Smoke s2.6 n10 c#5A5A6A | Glow s4 t.9 d.3",
	},
	Win = {
		"it roars and lightning answers",
		"Ring s11 cS | Ring s16 t.15 | Pillar s4 t.4 d.3 cW @LeftHand | Pillar s4 t.6 d.3 cW @RightHand | Fount:Bolt s1.8 n28 t.4 | Pop:Bolt s10 t.4 d1.4 @Sky | Wave s20 t.4 cA",
	},
	StatusShield = {
		"a cage of lightning",
		"Dome s9 cA | Halo:Bolt s2.2 n8 v420 | Trail:BoltSigil s10 n.6 @Ground",
	},
	FoodTwist = { "its whiskers spark", "Burst:Bolt s1.3 n14 t.3 | Ring s7 t.3 cA" },
	ComboTwist = {
		"lightning joins in",
		"Pillar s3.4 t.45 d.2 cW | Burst:Bolt s1.9 n22 t.45 | Flash s9 t.45 cW",
	},
}

Lines.Mirebloom = {
	EggAura = {
		"its bumps bubble, swamp mist rolls",
		"Aura:Bubble s1 n6 | Trail:Smoke s2 n2.5 @Ground cA | Aura:Slime s.7 n3",
	},
	EggWobble = {
		"a bump pops: blub",
		"Pop:Bubble s4 d.4 @Sky | Burst:Slime s1 n14 t.35 @Sky | Wave s8 cA",
	},
	EggHatch = {
		"the shell melts open and slides away",
		"Fall:Slime s1.4 n18 v14 | Floor:Slime s11 t.2 d1.4 | Flash s9 t.45 cS | Burst:Bubble s1.5 n20 t.45 | Burst:Slime s1.5 n18 t.45 cA | Wave s14 t.45",
	},
	Idle = { "a bubble grows, wobbles, pops", "Aura:Bubble s1.1 n4 | Aura:Smoke s1.6 n1.5 cA" },
	Run = {
		"splat, splat, splat",
		"Trail:Slime s1.5 n18 @Ground | Trail:Bubble s1 n16 | Trail:Drop s.8 n12 cS",
	},
	Happy = {
		"it croaks a bubble as big as itself",
		"Pop:Bubble s9 d.6 | Burst:Drop s1 n22 t.55 cS | Burst:Petal s1.1 n12 t.55 cA | Wave s12 t.55",
	},
	EvolveBaby = {
		"one croak, one bubble, plop",
		"Pop:Splash s8 @Ground | Flash s8 | Pop:Bubble s4.6 t.3 d.7 @Mouth | Burst:Slime s1.2 n18 | Wave s12",
	},
	EvolveGrown = {
		"a great jump, and rings run over the swamp",
		"Wave s10 | Rise:Bubble s1.4 n24 v14 | Flash s12 t.8 | Pop:Splash s13 t.8 @Ground | Wave s15 t.8 | Wave s20 t.95 cS | Wave s25 t1.1 cA | Burst:Slime s1.7 n24 t.8",
	},
	EvolveApex = {
		"the flower on its back opens and breathes out a cloud",
		"Suck:Bubble s1.4 n30 | Floor:FlowerSigil s22 d2.4 cA | Pop:Lotus s17 t.7 d1.7 cA @Sky | Flash s16 t.7 cS | Smoke s6 n18 t.75 cA | Burst:Bubble s2 n30 t.7 | Wave s28 t.7 | Fall:Petal s1.6 n30 t1.1 d1.2 cA | Rise:Bubble s1.6 n24 t1",
	},
	ApexAura = {
		"spores glow in purple mist, lilies turn",
		"Trail:FlowerSigil s11 n.35 @Ground cA | Trail:Smoke s2.6 n3 @Ground cA | Aura:Bubble s1.1 n6 | Halo:Petal s1.3 n4 cA",
	},
	PowerBasic = {
		"a tongue flick: slap",
		"Beam s1 d.18 c#FF7FA8 | Pop:Slime s6 @Hit d.4 | Burst:Drop s1 n16 cS @Hit | Ring s9 @Hit | Wave s10 @HitGround",
	},
	UltimateCharge = {
		"it swells, and swells, and swells",
		"Pop:Bubble s8 d.6 | Pop:Bubble s12 t.5 d.6 | Pop:Bubble s17 t1 d.7 | Suck:Slime s1.7 n28 | Floor:FlowerSigil s18 d1.8 cA | Rise:Bubble s1.3 n26",
	},
	UltimateStrike = {
		"one burp to end them all",
		"Ring s14 | Spray:Bubble s2.4 n30 v36 | Spray:Smoke s4 n20 v32 cA | Flash s18 t.3 cS @Hit | Smoke s7 n22 t.3 @Hit | Smoke s6 n16 t.4 cA @Hit | Burst:Slime s3 n34 t.3 @Hit | Pop:Lotus s16 t.5 d1.2 cA @Hit | Wave s32 t.3 @HitGround | Floor:Slime s24 t.3 d1.8 @HitGround | Rise:Bubble s2 n28 t.6 @HitGround",
	},
	Enter = {
		"a lily pad opens in the floor, up it comes",
		"Floor:Lotus s14 d1.5 | Pop:Splash s12 t.25 @Ground | Flash s8 t.25 cS | Fount:Drop s1.2 n26 t.25 | Wave s18 t.25 cA | Rise:Bubble s1.2 n16 t.3",
	},
	KnockedOut = {
		"it goes flat like a balloon",
		"Spray:Smoke s1.6 n16 v20 cS @Mouth | Floor:Slime s10 d1.5 | Burst:Bubble s1 n12 | Pop:Lotus s3.4 t.9 cA @Ground d1",
	},
	Win = {
		"a swamp choir of bubbles, a flower in the sky",
		"Pop:Lotus s12 d1.9 cA @Sky | Fount:Bubble s1.8 n30 | Fount:Drop s1.2 n24 cS | Wave s15 | Wave s20 t.3 cA | Fall:Petal s1.3 n28 t.6 d1.2 cA",
	},
	StatusShield = {
		"a thick bubble of slime",
		"Dome s9 | Halo:Slime s1.7 n6 v70 | Aura:Bubble s1.1 n6 cS",
	},
	FoodTwist = {
		"it burps a bubble",
		"Pop:Bubble s5 t.4 d.6 @Mouth | Burst:Drop s.8 n12 t.95 cS @Mouth",
	},
	ComboTwist = {
		"the swamp boils over with joy",
		"Rise:Bubble s1.7 n26 t.2 | Pop:Lotus s11 t.5 cA @Ground d1",
	},
}

Lines.Echofin = {
	EggAura = {
		"it hums: rings run off it",
		"Trail:RingThin s7 n1.5 @Chest | Halo:Bell s1 n3 cS v60 | Aura:Note s.8 n4",
	},
	EggWobble = { "ding", "Pop:Bell s5 cS d.5 | Ring s8 | Ring s11 t.12 cA" },
	EggHatch = {
		"it rings three times and cracks on the third",
		"Ring s8 | Ring s11 t.25 cS | Pop:Bell s7 t.45 cS d.5 | Flash s11 t.5 | Ring s16 t.5 cA | Burst:Note s1.7 n24 t.5 | Wave s15 t.5",
	},
	Idle = { "it hums to itself", "Aura:Note s1 n4 | Trail:RingThin s6 n1 @Chest cS" },
	Run = {
		"a melody is left hanging in the air",
		"Trail:Note s1.4 n18 | Trail:RingThin s3 n10 cA | Trail:Glow s2 n12 cS",
	},
	Happy = {
		"it chirps a whole chord",
		"Burst:Note s1.6 n10 | Burst:Note s1.6 n10 t.15 cA | Burst:Note s1.6 n10 t.3 c#FFE27A | Ring s9 | Ring s12 t.15 cA | Ring s15 t.3 c#FFE27A",
	},
	EvolveBaby = {
		"its very first note",
		"Flash s9 | Pop:Note s5 t.25 d.8 @Sky | Ring s8 t.25 | Ring s12 t.35 cA | Burst:Note s1.2 n16 t.25 cS | Wave s13",
	},
	EvolveGrown = {
		"sound rings lift it higher and higher",
		"Trail:RingThin s11 n9 d.8 @Ground | Halo:Bell s1.8 n5 d.9 v300 cS | Flash s13 t.85 | Ring s14 t.85 | Ring s19 t.95 cA | Wave s20 t.85 cS | Burst:Note s1.9 n28 t.85",
	},
	EvolveApex = {
		"it sings, and the arena sings back in three colours",
		"Floor:NoteSigil s23 d2.4 | Ring s12 t.3 | Ring s12 t.6 cA | Ring s12 t.9 c#FFE27A | Pop:Bell s13 t.9 d1.3 cS @Sky | Flash s17 t.9 cW | Wave s20 t.9 | Wave s26 t1.05 cA | Wave s32 t1.2 c#FFE27A | Burst:Note s2.6 n34 t.9 | Halo:Bell s2.4 n7 t1 d1.4 cS",
	},
	ApexAura = {
		"a halo of bells, music on the floor",
		"Trail:NoteSigil s11 n.35 @Ground | Halo:Bell s1.5 n5 v60 cS | Aura:Note s1.1 n6 | Trail:RingThin s8 n1 @Chest cA",
	},
	PowerBasic = {
		"a fin slap, on the beat",
		"Pop:Note s6 @Hit d.4 | Ring s8 cS @Hit | Ring s11 t.1 cA @Hit | Burst:Note s1.2 n12 @Hit | Flash s6 @Hit",
	},
	UltimateCharge = {
		"all noise goes quiet; it breathes in the silence",
		"Suck:Note s1.9 n34 | Suck:RingThin s3 n14 cS | Floor:NoteSigil s19 d1.8 | Pop:Bell s7 t.5 d1.1 cS @Sky | Glow s8 d1.6 cA",
	},
	UltimateStrike = {
		"the high note: windows three islands away break",
		"Beam s7 d1 cS | Trail:RingThin s9 n14 d.8 @Mouth | Flash s22 t.15 cW @Hit | Ring s16 t.15 @Hit | Ring s22 t.3 cA @Hit | Ring s28 t.45 c#FFE27A @Hit | Pop:Crack s14 t.45 cW @Hit d.6 | Wave s32 t.45 @HitGround | Burst:Note s3 n36 t.15 @Hit | Burst:Bell s2.2 n10 t.45 cS @Hit | Floor:NoteSigil s25 t.3 d1.7 cA @HitGround",
	},
	Enter = {
		"a drum roll of rings, ta-da",
		"Ring s6 cS | Ring s8 t.1 cS | Ring s10 t.2 cS | Flash s10 t.35 | Ring s17 t.35 | Wave s18 t.35 cA | Floor:NoteSigil s15 t.35 d1.5 | Burst:Note s1.6 n24 t.35",
	},
	KnockedOut = {
		"a sad slide down the scale",
		"Fall:Note s1.7 n4 | Fall:Note s1.4 n4 t.3 cA | Fall:Note s1.1 n4 t.6 cS | Ring s6 t.9 c#8A7A98 | Smoke s2 n6 cS @Ground",
	},
	Win = {
		"encore! a whole orchestra of light",
		"Pop:NoteSigil s14 d2 v40 | Fount:Note s1.9 n30 | Halo:Bell s2 n7 d2 cS | Ring s14 t.2 | Ring s18 t.4 cA | Ring s22 t.6 c#FFE27A | Fall:Note s1.4 n24 t.7 d1.1 cA",
	},
	StatusShield = {
		"a wall of standing sound",
		"Dome s9 | Trail:RingThin s10 n3 @Ground cS | Halo:Bell s1.6 n5 cS",
	},
	FoodTwist = {
		"each bite is a note",
		"Burst:Note s1.3 n14 t.25 | Ring s8 t.3 | Ring s11 t.45 cA",
	},
	ComboTwist = {
		"the beat drops",
		"Floor:NoteSigil s14 t.2 d1.2 | Burst:Note s1.9 n22 t.5 | Ring s18 t.5 cA",
	},
}

Lines.Pebblepup = {
	EggAura = {
		"stones shift, dust trickles",
		"Halo:Rock s1 n4 v50 | Aura:Smoke s1.6 n3 cS | Aura:Spark s.9 n3 cA",
	},
	EggWobble = {
		"a stone falls off and hops back on",
		"Fount:Rock s1.2 n10 @Ground | Wave s8 cS | Smoke s1.8 n8 @Ground cS",
	},
	EggHatch = {
		"the stones tumble down, a tail wags in the dust",
		"Fall:Rock s1.6 n16 | Smoke s3 n14 t.25 cS | Flash s9 t.45 | Burst:Rock s1.8 n22 t.45 | Pop:Paw s6 t.5 cS d.8 | Wave s15 t.45",
	},
	Idle = { "a little dust, a wag, a pebble", "Aura:Smoke s1.6 n2 cS | Aura:Rock s.7 n2.5" },
	Run = {
		"gravel sprays from four paws",
		"Trail:Rock s1.2 n24 @Ground | Trail:Smoke s2.2 n18 @Ground cS | Trail:Spark s1.4 n12 @Ground cA",
	},
	Happy = {
		"it shakes, and the dust takes the shape of a paw",
		"Smoke s2.4 n14 cS | Pop:Paw s8 t.2 d.8 | Burst:Rock s1.1 n16 | Wave s11",
	},
	EvolveBaby = {
		"it shakes off the rubble, sneeze",
		"Burst:Rock s1.5 n20 | Smoke s2.6 n14 cS | Flash s8 | Spray:Smoke s1.4 n10 t.45 v16 cS @Mouth | Wave s13",
	},
	EvolveGrown = {
		"one stomp and stone pillars shoot up round it",
		"Floor:RockSigil s15 d1.6 | Fount:Rock s2.2 n10 t.2 | Fount:Rock s2.6 n10 t.45 | Suck:Rock s1.8 n20 t.4 cS | Flash s13 t.85 | Floor:Crack s16 t.85 d1.4 cA | Wave s20 t.85 | Smoke s3.4 n14 t.85 cS",
	},
	EvolveApex = {
		"the ground cracks in a star, boulders lock on like a mane",
		"Floor:Crack s22 d2.2 cA | Wave s16 | Rise:Rock s2.6 n20 t.2 v9 | Suck:Rock s2.8 n30 t.7 | Ring s10 t.8 cS | Ring s14 t.95 cS | Flash s18 t1.15 | Pop:Paw s14 t1.2 d1.2 cS | Wave s30 t1.15 | Burst:Rock s3 n30 t1.15 | Floor:RockSigil s23 t1.15 d2 | Smoke s5 n16 t1.15 cS @Ground",
	},
	ApexAura = {
		"boulders roll round it like loyal moons",
		"Trail:RockSigil s11 n.35 @Ground | Halo:Rock s1.9 n5 v60 | Aura:Smoke s2 n3 cS | Aura:Spark s1.2 n5 cA",
	},
	PowerBasic = {
		"a headbutt, stone on stone",
		"Pop:HitStar s6 cA @Hit d.35 | Burst:Rock s1.4 n14 @Hit | Burst:Spark s1.8 n12 cS @Hit | Wave s11 @HitGround | Smoke s2 n6 cS @HitGround",
	},
	UltimateCharge = {
		"it digs, faster and faster, the arena trembles",
		"Fount:Rock s2 n26 @Ground | Fount:Rock s2 n26 t.5 @Ground | Smoke s4 n16 cS @Ground | Floor:Crack s18 d1.8 cA | Suck:Rock s1.7 n26 t.6 | Wave s14 t.4 | Wave s18 t.9",
	},
	UltimateStrike = {
		"it throws the bone of a mountain",
		"Orb:Rock s9 | Trail:Smoke s3.4 n40 d.3 cS | Flash s22 t.27 cS @Hit | Pop:HitStar s14 t.27 cA @Hit d.45 | Floor:Crack s26 t.27 d2 cA @HitGround | Burst:Rock s3.6 n40 t.27 @Hit | Fount:Rock s3 n16 t.5 @HitGround | Wave s34 t.27 @HitGround | Wave s24 t.4 cA @HitGround | Pop:Paw s12 t.6 cS @Hit d1 | Smoke s6 n18 t.3 cS @HitGround",
	},
	Enter = {
		"a boulder rolls in and unrolls into a dog",
		"Fall:Rock s5 n1 | Flash s8 t.3 | Burst:Rock s1.7 n22 t.3 | Wave s18 t.3 | Floor:RockSigil s15 t.3 d1.5 | Smoke s3 n14 t.3 cS @Ground",
	},
	KnockedOut = {
		"it plays dead as a pile of stones",
		"Fall:Rock s1.7 n16 | Smoke s3 n12 t.3 cS @Ground | Wave s9 t.3 cS | Pop:Paw s3.4 t1 d.8 cS @Sky",
	},
	Win = {
		"it howls, and the mountain claps",
		"Ring s12 cS | Ring s16 t.2 | Fount:Rock s2 n28 | Pop:Paw s11 d1.9 cA @Sky | Floor:RockSigil s18 d2 | Burst:Spark s2.6 n26 t.3 cA | Wave s20",
	},
	StatusShield = {
		"a dry stone wall stacks itself",
		"Dome s9 cS | Halo:Rock s2.6 n8 v40 | Trail:RockSigil s10 n.5 @Ground",
	},
	FoodTwist = {
		"its tail drums up pebbles",
		"Fount:Rock s1.1 n14 t.3 @Ground | Pop:Paw s4 t.35 cA @Sky d.8",
	},
	ComboTwist = {
		"stones jump in time",
		"Fount:Rock s1.9 n14 t.2 | Fount:Rock s1.9 n14 t.55 | Wave s15 t.55",
	},
}

Lines.Dewdrake = {
	EggAura = {
		"drops run up the shell instead of down",
		"Aura:Drop s.9 n7 | Trail:RingThin s7 n1 @Ground cS | Aura:Glow s1.8 n2 cA",
	},
	EggWobble = { "drip. drip. plop", "Fall:Drop s1.2 n4 | Wave s7 t.3 | Wave s10 t.45 cS" },
	EggHatch = {
		"it splashes open like a dropped raindrop",
		"Pop:Drop s8 d.45 | Pop:Splash s12 t.4 cS @Ground | Flash s9 t.4 | Burst:Drop s1.4 n30 t.4 | Wave s15 t.4 | Wave s20 t.55 cA",
	},
	Idle = { "a drop goes round its crest", "Halo:Drop s1 n2 v90 | Aura:Bubble s.8 n4 cS" },
	Run = {
		"a small river follows it",
		"Trail:Drop s1.3 n28 | Trail:Bubble s1 n18 cS | Trail:Glow s2.2 n14 cA",
	},
	Happy = {
		"it jumps through its own bubble ring",
		"Ring s9 cS | Halo:Bubble s1.4 n8 d.8 v380 cS | Pop:Splash s8 t.35 @Ground | Burst:Drop s1.1 n18 t.35",
	},
	EvolveBaby = {
		"it spits a bubble ring and swims through",
		"Flash s9 | Pop:Splash s8 cS @Ground | Ring s7 t.35 cS @Mouth | Burst:Bubble s1.2 n18 t.35 cS | Wave s13",
	},
	EvolveGrown = {
		"a water spiral lifts it to the sky",
		"Floor:Vortex s15 v560 d1.1 | Halo:Drop s2 n8 d1 v460 cS | Rise:Drop s1.5 n28 v18 | Flash s13 t.9 | Pop:Splash s15 t.9 cS @Ground | Wave s21 t.9 | Burst:Drop s1.6 n26 t.9 cA",
	},
	EvolveApex = {
		"a great wave rises, stands still, and falls away from it",
		"Rise:Drop s2.2 n40 v16 | Pillar s8 d1 | Pop:Splash s22 t.3 d.8 cS @Ground | Pop:Glow s5 t.7 d1.2 cA @Sky | Flash s18 t1 cW | Wave s24 t1 | Wave s30 t1.12 cS | Wave s36 t1.25 cA | Fall:Drop s1.3 n40 t1.1 d1 cS | Floor:FlowerSigil s24 t1 d2",
	},
	ApexAura = {
		"its pearl shines, a ring of water flows round it",
		"Trail:FlowerSigil s11 n.35 @Ground | Halo:Drop s1.4 n7 v110 | Aura:Bubble s1 n5 cS | Aura:Glow s3 n2 cA",
	},
	PowerBasic = {
		"a wet tail slap",
		"Pop:Splash s7.4 cS @Hit d.35 | Burst:Drop s1.1 n20 @Hit | Slash s8 n1 cS @Hit | Wave s10 @HitGround",
	},
	UltimateCharge = {
		"it swims in circles until the arena is a whirlpool",
		"Floor:Vortex s22 d1.8 v560 | Floor:Vortex s14 d1.8 v800 cS | Suck:Drop s1.7 n36 | Halo:Drop s2.2 n8 d1.6 v460 cA | Rise:Bubble s1.4 n24 t.4 cS",
	},
	UltimateStrike = {
		"the river remembers it is a dragon",
		"Beam s8 d.9 | Trail:Drop s2.4 n40 d.6 cS | Flash s20 t.15 cS @Hit | Pop:Splash s22 t.15 cS @HitGround | Pop:Vortex s16 t.2 v700 d1 @Hit | Burst:Drop s2.6 n40 t.15 @Hit | Wave s26 t.15 @HitGround | Wave s34 t.35 cS @HitGround | Fall:Drop s1.4 n40 t.7 d1 cS @Hit | Pop:Bow s15 t1.1 cW d1 @Hit",
	},
	Enter = {
		"a puddle, a ripple, a leap",
		"Floor:RingThin s9 d.6 cS | Floor:RingThin s13 t.15 d.6 | Pop:Splash s12 t.35 cS @Ground | Fount:Drop s1.5 n30 t.35 | Flash s8 t.35 | Wave s18 t.35 | Floor:FlowerSigil s14 t.35 d1.4",
	},
	KnockedOut = {
		"it melts to a puddle with two eyes",
		"Fall:Drop s1.2 n24 | Floor:Glow s11 d1.6 | Floor:RingThin s9 t.3 d1.2 cS | Pop:Bubble s2.6 t.9 d.9 cS @Ground",
	},
	Win = {
		"it rains only where it dances, with a rainbow",
		"Pop:Bow s14 d2 cW @Sky | Fount:Drop s1.6 n36 | Fall:Drop s1.1 n40 t.3 d1.4 cS | Pop:Splash s12 @Ground cS | Wave s18 | Wave s23 t.25 cA",
	},
	StatusShield = {
		"it hides inside one perfect drop",
		"Dome s9 cS | Pop:Drop s9 d1 | Trail:RingThin s10 n1.5 @Ground cS | Halo:Bubble s1.2 n5 cS",
	},
	FoodTwist = {
		"a splash, and it drinks the splash",
		"Pop:Splash s6 t.3 cS @Ground | Suck:Drop s.9 n16 t.45",
	},
	ComboTwist = {
		"a wave rolls out under everything",
		"Wave s18 t.4 | Pop:Splash s13 t.4 cS @Ground | Fall:Drop s1 n26 t.6 cS",
	},
}

Lines.Fluffnimbus = {
	EggAura = {
		"small clouds sail round it",
		"Halo:Cloud s1.4 n4 v50 cS | Aura:Star5 s.6 n3 cA | Trail:Smoke s1.8 n2 @Ground cS",
	},
	EggWobble = {
		"boing, a cloud puffs out",
		"Pop:Cloud s5 cS d.5 @Sky | Smoke s1.8 n8 cS | Wave s8",
	},
	EggHatch = {
		"the cloud blows up like a balloon and pops",
		"Pop:Cloud s11 d.5 cS | Flash s9 t.45 cW | Burst:Cloud s2 n18 t.45 cS | Burst:Star5 s1.2 n18 t.45 cA | Pop:Bow s9 t.55 cW d.9 @Sky | Wave s14 t.45",
	},
	Idle = {
		"a tiny private cloud follows it",
		"Halo:Cloud s1.3 n1 v40 cS @Sky | Aura:Star5 s.7 n3 cA",
	},
	Run = {
		"puff, puff, puff",
		"Trail:Cloud s1.8 n14 @Ground cS | Trail:Star5 s1 n14 cA | Trail:Bow s2.4 n5 cW",
	},
	Happy = {
		"it bounces, stars fly out of the fluff",
		"Wave s9 | Pop:Cloud s7 cS @Ground d.6 | Fount:Star5 s1.3 n22 cA | Wave s12 t.3 | Fount:Cloud s1.4 n10 cS",
	},
	EvolveBaby = {
		"it bounces twice and floats",
		"Smoke s2.6 n14 cS | Flash s8 | Wave s10 | Wave s14 t.35 | Burst:Star5 s1.1 n18 t.35 cA | Fount:Cloud s1.5 n12 cS",
	},
	EvolveGrown = {
		"it goes up like a balloon and comes down like a feather",
		"Smoke s3.4 n16 cS @Ground | Rise:Cloud s2.2 n14 v14 cS | Pop:Cloud s13 t.5 d.7 cS | Flash s12 t.9 | Fall:Feather s1.7 n24 t.9 d.7 cS | Wave s19 t.9 | Burst:Star5 s1.5 n22 t.9 cA",
	},
	EvolveApex = {
		"the clouds part, a sunbeam, and the rainbow draws itself",
		"Smoke s6 n20 cS | Pop:Cloud s18 d.7 cS | Burst:Cloud s3 n20 t.6 cS | Pillar s7 t.6 d1.4 c#FFF2B8 | Flash s17 t.6 cW | Pop:Bow s22 t.8 d1.9 cW @Sky | Wave s28 t.6 | Floor:SunSigil s22 t.6 d2.2 c#FFE8A0 | Fall:Star5 s1.6 n34 t1.1 d1.2 cA | Fount:Feather s1.8 n22 t.6 cS",
	},
	ApexAura = {
		"it stands on its own weather, with a rainbow",
		"Trail:Bow s9 n.5 v0 @Sky cW | Trail:Cloud s3 n2 @Ground cS | Halo:Cloud s1.6 n4 v40 cS | Aura:Star5 s.9 n5 cA",
	},
	PowerBasic = {
		"a pillow fight",
		"Pop:Cloud s7 cS @Hit d.4 | Burst:Feather s1.3 n14 cS @Hit | Burst:Star5 s1.1 n10 cA @Hit | Ring s9 @Hit",
	},
	UltimateCharge = {
		"it eats clouds until it is one",
		"Suck:Cloud s2.4 n24 cS | Pop:Cloud s10 d.8 cS | Pop:Cloud s17 t.7 d1 cS | Floor:Vortex s18 d1.7 v300 | Halo:Star5 s1.7 n7 d1.6 cA",
	},
	UltimateStrike = {
		"the softest avalanche in the world",
		"Fall:Cloud s11 n5 v26 cS @Hit | Flash s18 t.35 cW @Hit | Smoke s7 n24 t.35 cS @Hit | Wave s32 t.35 @HitGround | Burst:Feather s2.4 n34 t.35 cS @Hit | Burst:Star5 s2.4 n30 t.35 cA @Hit | Pop:Bow s20 t.6 d1.4 cW @Hit | Ring s24 t.35 cA @Hit | Fall:Star5 s1.5 n26 t1 cA @Hit",
	},
	Enter = {
		"it rides in on a cloud, which leaves",
		"Fall:Cloud s6 n1 v24 cS | Flash s8 t.35 | Smoke s3 n14 t.35 cS @Ground | Wave s17 t.35 | Pop:Bow s11 t.4 cW d1.1 @Sky | Burst:Star5 s1.3 n20 t.35 cA",
	},
	KnockedOut = {
		"it rains a little, then it naps on itself",
		"Pop:Cloud s6 d1.6 c#9FB0C8 @Sky | Fall:Drop s.9 n26 d1.2 | Smoke s2.2 n8 cS @Ground",
	},
	Win = {
		"double rainbow",
		"Pop:Bow s13 d2 cW @Sky | Pop:Bow s20 t.25 d1.8 cW @Sky | Fount:Star5 s1.7 n30 cA | Fount:Cloud s1.9 n16 cS | Wave s18 | Fall:Feather s1.4 n24 t.6 d1.2 cS",
	},
	StatusShield = {
		"wrapped in cotton wool",
		"Dome s9 cS | Halo:Cloud s2.6 n7 v50 cS | Aura:Star5 s.9 n4 cA",
	},
	FoodTwist = {
		"it hiccups a cloud",
		"Pop:Cloud s4 t.35 cS @Mouth d.7 | Burst:Star5 s1 n12 t.35 cA",
	},
	ComboTwist = {
		"a rainbow lands on it",
		"Pop:Bow s12 t.35 cW d1.2 @Sky | Burst:Cloud s1.8 n14 t.45 cS",
	},
}

Lines.Cindermole = {
	EggAura = {
		"coals breathe: dark, red, dark, red",
		"Aura:Glow s3 n3 cA | Aura:Ember s.9 n7 | Aura:Smoke s1.6 n2 c#4A3E3A",
	},
	EggWobble = {
		"a poke, sparks fly up the chimney",
		"Fount:Ember s1.1 n22 @Sky | Glow s6 cA | Smoke s1.6 n6 c#4A3E3A @Sky",
	},
	EggHatch = {
		"the glow spreads and the shell falls to ash",
		"Glow s9 d.6 cA | Fall:Ember s1 n24 c#6A5A54 | Flash s10 t.5 | Fount:Ember s1.4 n28 t.5 | Smoke s3 n12 t.5 c#4A3E3A | Wave s14 t.5",
	},
	Idle = {
		"its nose glows, a wisp of smoke",
		"Aura:Ember s.9 n6 | Trail:Smoke s1.5 n2 @Mouth c#6A5A54",
	},
	Run = {
		"a glowing tunnel line in the floor",
		"Trail:Ember s1.2 n24 @Ground | Trail:Rock s1.1 n16 @Ground c#8A6A54 | Trail:Smoke s2 n14 @Ground c#5A4A44",
	},
	Happy = {
		"it digs a circle and pops up in the middle",
		"Floor:Vortex s10 v500 d.7 | Fount:Rock s1.2 n14 c#8A6A54 | Fount:Ember s1.2 n22 t.3 cS | Wave s11 t.3",
	},
	EvolveBaby = {
		"up through the floor, blink, blink",
		"Floor:Crack s9 d1 | Fount:Rock s1.5 n18 c#8A6A54 | Flash s8 t.25 | Fount:Ember s1.1 n20 t.25 | Smoke s2.4 n10 t.25 c#6A5A54 @Ground | Wave s13 t.25",
	},
	EvolveGrown = {
		"claws strike the anvil of the world: clang, clang, clang",
		"Slash s10 n1 cS | Burst:Spark s2.6 n18 cS | Slash s11 n1 t.3 cS | Burst:Spark s2.8 n20 t.3 cS | Slash s13 n1 t.6 cW | Pop:ClawPrint s10 t.75 d.8 | Flash s14 t.75 | Fount:Ember s1.6 n30 t.75 | Wave s19 t.75 | Floor:Crack s14 t.75 d1.4",
	},
	EvolveApex = {
		"the floor swells, bulges, and it erupts out of a crater",
		"Floor:Crack s14 d1 | Wave s10 | Wave s14 t.35 | Glow s8 t.3 d.6 cA @Ground | Pillar s8 t.8 d.9 | Flash s20 t.8 cS | Floor:Crack s25 t.8 d2.2 cS | Fount:Rock s3 n26 t.8 c#8A6A54 | Fount:Flame s3 n30 t.8 | Fount:Ember s1.8 n36 t.8 cS | Wave s30 t.8 | Smoke s6 n16 t.9 c#4A3E3A | Pop:Corona s14 t1.1 d1.2 cA",
	},
	ApexAura = {
		"a lava lamp on its head, coals round its feet",
		"Trail:RockSigil s11 n.35 @Ground cA | Trail:Bubble s1.2 n3 @Sky | Halo:Ember s1.4 n6 v80 cS | Aura:Glow s3 n3 cA",
	},
	PowerBasic = {
		"a hot claw jab",
		"Slash s8 n2 cS @Hit | Pop:ClawPrint s5.4 t.1 cA @Hit d.4 | Burst:Ember s1.2 n18 t.1 @Hit | Flash s6 t.1 @Hit | Wave s9 @HitGround",
	},
	UltimateCharge = {
		"it dives; a glowing bump races through the floor",
		"Smoke s3 n12 c#6A5A54 @Ground | Fount:Rock s1.8 n20 c#8A6A54 | Floor:Vortex s12 v700 d1 | Floor:Crack s16 t.4 d1.4 @HitGround | Floor:Glow s13 t.6 d1.2 cA @HitGround | Fount:Ember s1.2 n24 t.8 @HitGround",
	},
	UltimateStrike = {
		"it comes up under the foe with a volcano on its head",
		"Pillar s11 d.9 @HitGround | Flash s24 cS @Hit | Floor:Crack s28 d2 cS @HitGround | Fount:Rock s3.4 n30 c#8A6A54 @HitGround | Fount:Flame s3.8 n40 @HitGround | Fount:Ember s2.2 n40 t.1 cS @HitGround | Wave s34 @HitGround | Wave s24 t.15 cA @HitGround | Smoke s7 n18 t.3 c#4A3E3A @Hit | Fall:Ember s1.8 n30 t.8 cS @Hit",
	},
	Enter = {
		"a drill of sparks out of the ground",
		"Floor:Vortex s13 v900 d.6 | Fount:Spark s2.6 n30 cS | Flash s9 t.35 | Fount:Rock s1.9 n20 t.35 c#8A6A54 | Floor:Crack s14 t.35 d1.5 | Wave s17 t.35 | Fount:Ember s1.3 n24 t.35",
	},
	KnockedOut = {
		"it digs itself in, only smoke comes out",
		"Fount:Rock s1.3 n14 c#8A6A54 | Floor:Vortex s8 v300 d.8 | Smoke s3 n14 t.3 c#5A4A44 @Ground | Glow s3 t.9 d.9 cA @Ground",
	},
	Win = {
		"fireworks from its helmet",
		"Pillar s3 d.5 cS | Burst:Ember s1.8 n30 t.3 @Sky | Burst:Spark s3 n26 t.6 cS @Sky | Burst:Flame s1.8 n24 t.9 @Sky | Fount:Rock s1.6 n16 c#8A6A54 | Wave s18 | Floor:RockSigil s17 d2",
	},
	StatusShield = {
		"its apron plate glows, a wall of coals",
		"Dome s9 | Halo:Rock s2 n7 v50 c#8A5A44 | Aura:Ember s1 n12 cS",
	},
	FoodTwist = {
		"its helmet lamp bubbles over",
		"Fount:Ember s1.1 n18 t.3 @Sky | Glow s6 t.3 cA @Sky",
	},
	ComboTwist = {
		"the floor cracks and glows with joy",
		"Floor:Crack s14 t.3 d1.2 cS | Fount:Ember s1.5 n28 t.5 | Pillar s3 t.5 d.5 cA",
	},
}

Lines.Lumimoth = {
	EggAura = {
		"a lamp inside a cocoon, moths of light come to it",
		"Halo:Moth s1.2 n3 v70 | Aura:Glow s2.4 n4 cS | Aura:Star4 s.7 n4 cA",
	},
	EggWobble = {
		"the silk glows and stretches",
		"Glow s7 cS | Halo:Silk s1.5 n4 d.7 v200 cS | Burst:Star4 s.9 n10",
	},
	EggHatch = {
		"threads unwind one by one, light pours out",
		"Halo:Silk s2.2 n6 d.7 v420 cS | Glow s9 t.3 d.5 | Flash s11 t.6 cW | Burst:Moth s1.8 n16 t.6 | Burst:Star4 s1.3 n20 t.6 cA | Wave s14 t.6 cS",
	},
	Idle = { "glitter powder sinks from its wings", "Aura:Star4 s.8 n8 | Halo:Moth s1 n1 v60 cS" },
	Run = {
		"a loop of golden powder",
		"Trail:Star4 s1.1 n34 | Trail:Glow s2.2 n16 cA | Trail:Moth s1.3 n7 cS",
	},
	Happy = {
		"a dance round its own light",
		"Glow s8 d.9 | Halo:Moth s1.8 n5 d1 v360 cS | Burst:Star4 s1.2 n22 t.2 | Ring s10 t.2 cA",
	},
	EvolveBaby = {
		"it curls up, thinks, and switches on",
		"Suck:Star4 s1 n18 cS | Flash s11 t.4 cW | Pop:Corona s10 t.4 d.7 | Burst:Star4 s1.3 n20 t.4 cA | Wave s13 t.4",
	},
	EvolveGrown = {
		"wrapped in silk, then two wings push it open",
		"Halo:Silk s2.7 n7 d.8 v380 cS | Pop:Glow s8 d.8 cS | Pop:Moth s13 t.8 d.9 | Flash s14 t.8 | Wave s19 t.8 cA | Burst:Star4 s1.7 n28 t.8 | Fall:Star4 s1 n20 t1.1 cS",
	},
	EvolveApex = {
		"four wings open, and every eye spot flashes",
		"Suck:Moth s1.7 n24 | Glow s15 d.8 c#151030 | Pop:Moth s21 t.8 d1.8 | Flash s18 t.8 cW | Pop:Eye s5 t1 cA @LeftHand d1.1 | Pop:Eye s5 t1.15 cA @RightHand d1.1 | Ring s18 t1 cA | Ring s23 t1.15 | Wave s29 t.8 cS | Floor:EyeSigil s24 t.8 d2.2 | Burst:Moth s2.4 n24 t.8 cS | Fall:Star4 s1.3 n36 t1.2 d1.2",
	},
	ApexAura = {
		"a lantern in the dark, moths come from everywhere",
		"Trail:EyeSigil s11 n.35 @Ground cA | Halo:Moth s1.6 n5 v70 | Aura:Star4 s1 n9 cS | Aura:Glow s3.4 n3",
	},
	PowerBasic = {
		"a wing clap full of powder",
		"Pop:Moth s7 cS @Hit d.4 | Burst:Star4 s1.2 n20 @Hit | Smoke s2 n8 @Hit cA | Flash s7 @Hit | Ring s9 cA @Hit",
	},
	UltimateCharge = {
		"all lamps go out except one",
		"Glow s22 d1.6 c#0E0A22 | Pop:Glow s7 d1.6 cS | Suck:Moth s2 n34 | Halo:Moth s2 n6 d1.6 v300 cA | Floor:EyeSigil s19 d1.8",
	},
	UltimateStrike = {
		"a thousand moths, one light",
		"Spray:Moth s2.2 n34 v40 | Beam s6 d.8 t.15 | Beam s2.6 d.8 t.15 cW | Flash s24 t.2 cW @Hit | Pop:Moth s22 t.25 d1.2 cS @Hit | Burst:Moth s2.8 n32 t.25 @Hit | Wave s31 t.25 cA @HitGround | Ring s24 t.3 @Hit | Floor:EyeSigil s25 t.25 d1.7 @HitGround | Fall:Star4 s1.5 n34 t.8 d1 @Hit",
	},
	Enter = {
		"a spotlight, and it flies into it, of course",
		"Pillar s6 d1.1 cS | Pop:Moth s10 t.25 d.9 | Flash s9 t.25 | Burst:Star4 s1.4 n24 t.25 | Wave s17 t.25 cA | Floor:EyeSigil s15 t.25 d1.4",
	},
	KnockedOut = {
		"its lamp flickers, once, twice, out",
		"Glow s7 d.25 | Glow s6 t.4 d.2 | Glow s4 t.75 d.2 | Fall:Star4 s1 n22 t.3 d1.1 | Smoke s2 n6 t.9 cS @Sky",
	},
	Win = {
		"it writes its name in light",
		"Pop:Moth s14 d2 @Sky | Halo:Star4 s1.8 n9 d2 v300 cS | Fount:Star4 s1.6 n32 | Burst:Moth s2 n16 t.4 cA | Wave s19 | Fall:Star4 s1.1 n30 t.7 d1.1 cA",
	},
	StatusShield = {
		"a paper lantern closes round it",
		"Dome s9 | Halo:Silk s2.4 n6 v60 cS | Aura:Glow s3 n4 cS",
	},
	FoodTwist = {
		"its lamp shines through its belly",
		"Glow s7 t.25 d.9 cS | Halo:Moth s1.3 n4 t.3 d1 v240",
	},
	ComboTwist = {
		"moths swirl in to see",
		"Suck:Moth s1.6 n20 t.1 | Burst:Moth s1.8 n16 t.55 cS | Ring s14 t.55 cA",
	},
}

Lines.Quillfrost = {
	EggAura = {
		"frost spikes breathe cold",
		"Halo:IceSpike s1.2 n6 v40 | Aura:Snowflake s.8 n5 cS | Trail:Smoke s1.8 n2 @Ground cW",
	},
	EggWobble = {
		"clink: a spike shoots off",
		"Burst:IceSpike s1.2 n12 | Ring s7 cS | Smoke s1.5 n6 cW",
	},
	EggHatch = {
		"every spike flies off at once",
		"Ring s6 cS | Pop:Crack s7 t.25 cW d.3 | Flash s10 t.4 | Burst:IceSpike s2.2 n36 t.4 | Burst:Prism s1.2 n12 t.4 cA | Wave s15 t.4 cS",
	},
	Idle = { "its quills chime in the wind", "Aura:Prism s.8 n3 cA | Aura:Snowflake s.8 n5 cS" },
	Run = {
		"needles of frost shoot up behind it",
		"Trail:IceSpike s1.6 n26 @Ground | Trail:Snowflake s1 n18 cS | Trail:Smoke s1.8 n12 @Ground cW",
	},
	Happy = {
		"it rolls into a snowball and pops open",
		"Pop:Glow s7 d.35 cW | Burst:Snowflake s1.3 n22 t.35 cS | Burst:IceSpike s1.4 n16 t.35 | Ring s10 t.35 cA",
	},
	EvolveBaby = {
		"a snowball rolls out, sneezes, has feet",
		"Smoke s2.6 n14 cW | Flash s9 | Burst:Snowflake s1.3 n22 cS | Fount:IceSpike s1.2 n14 t.4 | Wave s13",
	},
	EvolveGrown = {
		"the quills fan out one by one, a scale of glass notes",
		"Ring s7 cS | Fount:IceSpike s1.8 n7 | Ring s9 t.2 cS | Fount:IceSpike s2.1 n8 t.2 | Ring s11 t.4 cA | Fount:IceSpike s2.4 n9 t.4 | Flash s13 t.75 | Burst:IceSpike s2.4 n28 t.75 | Pop:SnowSigil s11 t.75 d.9 cS | Wave s19 t.75",
	},
	EvolveApex = {
		"a blizzard hides it; when it stops, a crown of prisms stands there",
		"Floor:Vortex s24 v600 d1.2 cS | Pop:Vortex s18 v600 d1 cW | Smoke s5 n20 cW | Fall:Snowflake s1.6 n40 d1 cS | Flash s19 t1.1 cW | Fount:IceSpike s4 n24 t1.1 | Halo:Prism s2.4 n8 t1.2 d1.5 cA | Pop:Bow s14 t1.3 cW d1.2 @Sky | Wave s29 t1.1 | Floor:SnowSigil s24 t1.1 d2.1",
	},
	ApexAura = {
		"prisms turn and throw small rainbows",
		"Trail:SnowSigil s11 n.35 @Ground | Halo:Prism s1.4 n5 v60 cA | Aura:Snowflake s.9 n6 cS | Halo:IceSpike s1.6 n4 v90",
	},
	PowerBasic = {
		"a prickly bump, needles stay in",
		"Pop:HitStar s5.4 cS @Hit d.35 | Burst:IceSpike s1.5 n18 @Hit | Ring s9 cA @Hit | Smoke s1.8 n6 cW @Hit",
	},
	UltimateCharge = {
		"a thousand quills rise and turn toward the foe",
		"Rise:IceSpike s2.2 n36 v7 | Halo:IceSpike s2.6 n10 d1.6 v300 cS | Suck:Prism s1.6 n24 t.4 cA | Floor:SnowSigil s19 d1.8 | Glow s7 d1.6 cS",
	},
	UltimateStrike = {
		"they all let go",
		"Spray:IceSpike s3 n40 v50 | Spray:IceSpike s3 n40 t.15 v50 cS | Fall:IceSpike s4 n20 t.3 @Hit | Flash s22 t.35 cW @Hit | Pop:Snowflake s16 t.35 d1 cS @Hit | Burst:IceSpike s3.4 n40 t.35 @Hit | Burst:Prism s2.2 n20 t.35 cA @Hit | Wave s31 t.35 @HitGround | Floor:SnowSigil s25 t.35 d1.7 @HitGround | Pop:Bow s16 t.9 cW d.9 @Hit",
	},
	Enter = {
		"a snowball rolls in and bursts",
		"Fall:Snowflake s5 n1 v26 cS | Flash s9 t.35 cW | Burst:IceSpike s2 n26 t.35 | Smoke s3 n14 t.35 cW @Ground | Wave s17 t.35 | Floor:SnowSigil s16 t.35 d1.5",
	},
	KnockedOut = {
		"it rolls up; snow on top, one quill droops",
		"Pop:Glow s5 d.6 cS | Fall:Snowflake s1.1 n28 d1.4 cW | Fall:IceSpike s1.4 n5 t.5 | Smoke s2.2 n8 cW @Ground",
	},
	Win = {
		"a glass concert, rainbows on all sides",
		"Fount:IceSpike s2 n26 | Halo:Prism s2 n8 d2 cA | Pop:Bow s14 t.3 d1.7 cW @Sky | Ring s13 cS | Ring s17 t.2 cA | Fall:Snowflake s1.2 n32 t.6 d1.2 cS | Wave s18",
	},
	StatusShield = {
		"all quills out: touch it, go on",
		"Dome s9 | Halo:IceSpike s3 n10 v60 cS | Trail:SnowSigil s10 n.5 @Ground",
	},
	FoodTwist = {
		"its quills stand up with a ping",
		"Burst:IceSpike s1.3 n18 t.3 | Ring s8 t.3 cA",
	},
	ComboTwist = {
		"prisms split the light into colours",
		"Halo:Prism s1.8 n7 t.2 d1.2 v220 cA | Burst:IceSpike s2 n24 t.5",
	},
}

Lines.Gearjackal = {
	EggAura = {
		"rivets glint, a thread of steam",
		"Aura:Star4 s1 n4 cS | Trail:Smoke s1.4 n2 @Sky cS | Trail:GearSigil s8 n.5 @Ground",
	},
	EggWobble = {
		"pop, a rivet shoots off",
		"Burst:Spark s2 n14 cA | Ring s6 cS | Burst:Smoke s1.4 n8 cS",
	},
	EggHatch = {
		"the rivets pop one by one, then the plates fall open",
		"Burst:Spark s1.8 n8 cA | Burst:Spark s2 n10 t.15 cA | Burst:Spark s2.2 n12 t.3 cA | Flash s10 t.5 cA | Burst:ShieldHex s1.7 n14 t.5 cS | Burst:Gear s1.5 n14 t.5 | Smoke s2.8 n12 t.5 cS | Wave s15 t.5",
	},
	Idle = {
		"the key in its back turns",
		"Trail:Gear s3 n.8 v90 @Sky | Aura:Smoke s1.4 n1.5 cS | Aura:Spark s.9 n3 cA",
	},
	Run = {
		"gears whirr, sparks, a line of steam",
		"Trail:Spark s2 n30 @Ground cA | Trail:Smoke s2 n18 cS | Trail:Gear s1.3 n9",
	},
	Happy = {
		"it winds itself up and spins",
		"Floor:Vortex s10 v800 d.7 cS | Halo:Gear s1.5 n5 d.8 v500 | Burst:Spark s2 n20 t.3 cA | Ring s10 t.3",
	},
	EvolveBaby = {
		"click, click, click, bark",
		"Pop:Gear s5 v300 d.6 | Ring s6 | Ring s8 t.18 | Ring s10 t.36 cA | Flash s9 t.5 | Burst:Bolt s1.2 n16 t.5 cA | Wave s13 t.5",
	},
	EvolveGrown = {
		"the gears catch and steam bursts from every joint",
		"Halo:Gear s2.4 n6 d.9 v560 | Suck:ShieldHex s1.7 n18 t.2 cS | Burst:Smoke s3 n16 t.7 cS v18 | Flash s13 t.85 cA | Wave s19 t.85 | Burst:Spark s2.8 n28 t.85 cA | Floor:GearSigil s16 t.85 d1.5",
	},
	EvolveApex = {
		"a frame of light, panels unfold over it, the core switches on",
		"Pop:Constellation s13 d1 cS | Suck:ShieldHex s2.4 n28 t.3 | Ring s9 t.5 cS | Ring s12 t.65 cS | Ring s15 t.8 cS | Pop:Glow s7 t1 d1.4 cA | Flash s18 t1 cA | Wave s28 t1 | Pop:GearSigil s18 t1 d1.4 v200 | Slash s16 n2 t1.15 cS | Burst:Bolt s2.4 n28 t1 cA | Floor:GearSigil s24 t1 d2.1 | Burst:Smoke s4 n16 t1 cS",
	},
	ApexAura = {
		"its core hums amber, blades of light circle",
		"Trail:GearSigil s11 n.35 @Ground | Halo:Blade s1.9 n4 v110 cS | Aura:Glow s3 n3 cA | Aura:Bolt s1 n4 cA",
	},
	PowerBasic = {
		"snap: steel jaws",
		"Slash s8 n2 cS @Hit | Pop:HitStar s5 t.08 cA @Hit d.35 | Burst:Spark s2.2 n20 t.08 cA @Hit | Burst:Gear s1.1 n6 t.08 @Hit | Ring s9 @Hit",
	},
	UltimateCharge = {
		"it unfolds, piece by piece, into something larger",
		"Burst:ShieldHex s1.7 n14 | Halo:Blade s2.8 n8 d1.6 v300 cS | Suck:Gear s1.8 n28 t.4 | Pop:GearSigil s15 d1.6 v200 | Glow s8 t.5 d1.1 cA | Floor:GearSigil s18 d1.8 cA",
	},
	UltimateStrike = {
		"one leap; the tail blade draws a line, the line opens",
		"Slash s20 n1 cW @Hit | Trail:Spark s3 n44 d.4 cA | Flash s12 t.05 cW @Hit | Slash s22 n3 t.4 cS @Hit | Flash s24 t.5 cA @Hit | Pop:Crack s14 t.5 cS @Hit d.6 | Burst:Gear s2.8 n28 t.5 @Hit | Burst:Spark s5 n40 t.5 cA @Hit | Fall:Blade s4 n10 t.5 cS @Hit | Wave s31 t.5 @HitGround | Floor:GearSigil s24 t.5 d1.6 @HitGround",
	},
	Enter = {
		"headlights in the smoke, then the rest",
		"Smoke s4 n16 cS | Pop:Glow s3 t.1 cA @LeftHand d.6 | Pop:Glow s3 t.1 cA @RightHand d.6 | Flash s10 t.5 | Burst:Spark s2.6 n26 t.5 cA | Wave s17 t.5 | Floor:GearSigil s16 t.5 d1.4",
	},
	KnockedOut = {
		"its key falls out",
		"Burst:Gear s1.4 n12 | Burst:Spark s1.8 n14 cA | Smoke s2.6 n10 cS | Fall:Gear s3 n1 t.6 | Ring s5 t.95 cS @Ground",
	},
	Win = {
		"it howls: three gears of light, one siren",
		"Halo:Gear s2.8 n3 d2 v200 | Ring s11 cA | Ring s15 t.2 cA | Fount:Bolt s1.7 n24 cA | Fount:Gear s1.7 n16 | Wave s19 | Floor:GearSigil s18 d2",
	},
	StatusShield = {
		"panels fold out and lock",
		"Dome s9 cS | Halo:ShieldHex s2.8 n7 v50 | Trail:GearSigil s10 n.5 @Ground",
	},
	FoodTwist = {
		"steam from both ears",
		"Burst:Smoke s1.7 n12 t.3 cS @Sky | Halo:Gear s1.2 n3 t.3 d.9 v320",
	},
	ComboTwist = {
		"it goes into overdrive",
		"Halo:Gear s2 n6 t.2 d1.1 v560 | Burst:Spark s2.6 n26 t.5 cA | Ring s15 t.5 cA",
	},
}

Lines.SporelingWarden = {
	EggAura = {
		"spores glow under the cap",
		"Aura:Glow s.9 n8 cA | Halo:Mushroom s1.1 n4 v40 | Aura:Cell s.8 n4 cS",
	},
	EggWobble = {
		"the cap tips and puffs",
		"Burst:Smoke s1.6 n10 cS @Sky | Burst:Cell s1 n12 cA @Sky | Wave s8",
	},
	EggHatch = {
		"the cap lifts off on a cloud of spores",
		"Rise:Mushroom s5 n1 v14 | Smoke s3 n14 t.2 cS | Flash s9 t.4 | Fount:Mushroom s1.4 n12 t.4 | Burst:Cell s1.4 n24 t.4 cA | Wave s14 t.4 cA",
	},
	Idle = { "a spore floats up and blinks", "Aura:Cell s.9 n5 cA | Aura:Glow s.8 n4 cS" },
	Run = {
		"mushrooms pop up in its footprints",
		"Trail:Mushroom s1.5 n14 @Ground | Trail:Cell s1 n18 cA | Trail:Smoke s1.6 n10 @Ground cS",
	},
	Happy = {
		"it tips its hat, a ring of toadstools",
		"Halo:Mushroom s2 n8 d1 v60 @Ground | Fount:Cell s1.2 n20 cA | Wave s12 cA",
	},
	EvolveBaby = {
		"it tips its hat to the whole arena",
		"Flash s8 | Pop:Mushroom s6 d.9 @Ground | Burst:Cell s1.2 n22 cA | Smoke s2.2 n10 cS @Ground | Wave s13",
	},
	EvolveGrown = {
		"a leaf shield slams down, spores ring out",
		"Suck:Leaf s1.6 n22 cA | Pop:ShieldHex s8 t.5 cA d.6 | Pop:Mushroom s12 t.75 d.9 @Ground | Flash s13 t.75 | Wave s16 t.75 cA | Wave s21 t.9 | Burst:Cell s1.8 n30 t.75 cS | Fount:Mushroom s1.7 n12 t.75",
	},
	EvolveApex = {
		"a ring of forest shoots up, and bows to its warden",
		"Floor:LeafSigil s24 d2.5 cA | Fount:Leaf s1.8 n28 cA | Halo:Tree s4 n8 t.4 d1.8 v30 cA | Pop:Mushroom s18 t.8 d1.6 @Ground | Flash s17 t.8 cS | Wave s29 t.8 cA | Burst:Cell s2.4 n34 t.8 cS | Rise:Glow s1.4 n30 t1 cA | Fount:Mushroom s2.2 n16 t.8",
	},
	ApexAura = {
		"a fairy ring follows it",
		"Trail:LeafSigil s11 n.35 @Ground cA | Halo:Mushroom s1.6 n7 v30 @Ground | Aura:Glow s1 n9 cA | Aura:Cell s1 n5 cS",
	},
	PowerBasic = {
		"a bonk with the cap: boing",
		"Pop:Mushroom s6 @Hit d.4 | Burst:Cell s1.2 n16 cA @Hit | Ring s9 @Hit | Smoke s2 n8 cS @Hit",
	},
	UltimateCharge = {
		"threads of light run under the arena, everything grows",
		"Floor:Crack s20 d1.8 cA | Floor:LeafSigil s20 t.3 d1.6 cA | Rise:Cell s1.6 n34 cS | Fount:Mushroom s1.7 n10 t.4 | Fount:Mushroom s2.1 n12 t.9 | Suck:Glow s1.4 n24 t.5 cA",
	},
	UltimateStrike = {
		"one gigantic mushroom, straight up",
		"Pop:Mushroom s24 d1.3 @HitGround | Pillar s7 d.6 cS @HitGround | Flash s20 cS @Hit | Wave s32 @HitGround | Wave s23 t.15 cA @HitGround | Fount:Rock s2 n16 c#8A6A4A @HitGround | Burst:Cell s2.8 n36 t.1 cA @Hit | Smoke s7 n18 t.3 cS @Hit | Halo:Mushroom s3 n7 t.5 d1.1 v40 @HitGround | Fall:Glow s1.4 n34 t.8 d1 cA @Hit",
	},
	Enter = {
		"a mushroom grows, opens an eye, walks",
		"Pop:Mushroom s9 d.6 @Ground | Flash s8 t.4 | Fount:Mushroom s1.6 n12 t.4 | Smoke s2.8 n12 t.4 cS @Ground | Wave s17 t.4 cA | Floor:LeafSigil s15 t.4 d1.5 cA",
	},
	KnockedOut = {
		"only the hat is left standing",
		"Smoke s2.8 n12 cS | Pop:Mushroom s4 t.4 d1.4 @Ground | Fall:Cell s1 n16 d1.2 cA",
	},
	Win = {
		"the forest band plays, spores glitter",
		"Halo:Mushroom s2.7 n8 d2 v60 @Ground | Fount:Cell s1.6 n30 cA | Rise:Note s1.5 n12 cS | Pop:Mushroom s10 d1.9 @Sky | Fall:Glow s1.2 n34 t.6 d1.2 cA | Wave s18 cA",
	},
	StatusShield = {
		"a leaf shield and a ring of toadstools",
		"Dome s9 cA | Halo:Mushroom s2.2 n8 v40 @Ground | Halo:Leaf s2 n4 cA",
	},
	FoodTwist = {
		"tiny mushrooms pop up to beg",
		"Halo:Mushroom s1.4 n6 t.25 d1.1 v30 @Ground | Burst:Cell s1 n14 t.35 cA",
	},
	ComboTwist = {
		"a fairy ring dances",
		"Halo:Mushroom s2.2 n8 t.2 d1.3 v120 @Ground | Burst:Cell s1.7 n24 t.5 cA",
	},
}

Lines.Nightlynx = {
	EggAura = {
		"dusk leaks out of it",
		"Aura:Smoke s2 n5 c#1C1540 | Halo:Crescent s1.2 n3 cS | Aura:Star4 s.8 n5 cA",
	},
	EggWobble = {
		"the crescent blinks",
		"Pop:Crescent s5 cA d.5 | Smoke s2 n8 c#1C1540 | Burst:Star4 s1 n10 cS",
	},
	EggHatch = {
		"the crescent closes to a full moon and the shell fades",
		"Pop:Crescent s8 d.5 cA | Glow s10 d.7 c#0C0822 | Pop:Glow s8 t.45 cA d.6 | Flash s9 t.5 cS | Burst:Crescent s1.6 n20 t.5 | Smoke s3 n14 t.5 c#1C1540 | Wave s15 t.5",
	},
	Idle = {
		"its shadow moves a little late",
		"Trail:Smoke s2 n4 @Ground c#1C1540 | Aura:Star4 s.8 n4 cA",
	},
	Run = {
		"smoke with eyes",
		"Trail:Smoke s2.6 n20 c#4A3AA0 | Trail:Crescent s1.8 n20 cA | Trail:Eye s2 n7 cA",
	},
	Happy = {
		"it chases a moonbeam",
		"Pop:Crescent s6 cA @Sky d.8 | Halo:Star4 s1.3 n6 d.9 v380 cA | Burst:Crescent s1.3 n16 t.2 | Wave s11",
	},
	EvolveBaby = {
		"it hides in its own shadow, peeks out",
		"Floor:Glow s11 d1.3 c#0C0822 | Pop:Eye s3 t.2 cA @LeftHand d.6 | Pop:Eye s3 t.2 cA @RightHand d.6 | Flash s8 t.6 cS | Smoke s2.4 n12 t.6 c#2A2060 | Burst:Crescent s1.2 n16 t.6 | Wave s13 t.6",
	},
	EvolveGrown = {
		"it walks into smoke small and out of it tall",
		"Smoke s4.4 n22 c#1C1540 | Halo:Smoke s2.6 n7 d1 v260 c#2A2060 | Pop:Eye s4.4 t.5 cA d.6 | Flash s12 t.9 | Slash s13 n2 t.9 cS | Wave s19 t.9 | Burst:Crescent s1.9 n24 t.9 cS | Floor:MoonSigil s16 t.9 d1.5",
	},
	EvolveApex = {
		"night falls, the moon rises behind it, its eyes open",
		"Glow s32 d2.2 c#0C0822 | Pop:Glow s15 t.4 d2 cA | Pop:Crescent s18 t.4 d2 cA | Smoke s5 n18 t.5 c#1C1540 @Ground | Pop:Eye s4 t1 cS @LeftHand d1.2 | Pop:Eye s4 t1 cS @RightHand d1.2 | Flash s16 t1.1 | Wave s28 t1.1 | Floor:MoonSigil s24 t1 d2 cS | Burst:Crescent s2.4 n28 t1.1 cS | Fall:Star4 s1.4 n34 t1.2 d1.2 cA",
	},
	ApexAura = {
		"moonlight on smoke, crescents like claws",
		"Trail:MoonSigil s11 n.35 @Ground cS | Halo:Crescent s1.6 n5 v70 cA | Trail:Smoke s2.8 n4 @Ground c#1C1540 | Aura:Star4 s1 n5 cS",
	},
	PowerBasic = {
		"you never see the paw",
		"Slash s8 n3 cS @Hit | Smoke s2.2 n8 c#1C1540 @Hit | Burst:Crescent s1.2 n12 t.12 cA @Hit | Flash s6 t.12 @Hit",
	},
	UltimateCharge = {
		"it is gone. Only two eyes, then more",
		"Glow s30 d1.8 c#0C0822 | Pop:Eye s6 t.3 cA @LeftHand d1.4 | Pop:Eye s6 t.3 cA @RightHand d1.4 | Halo:Eye s3.4 n6 t.7 d1 v30 cA | Suck:Crescent s2.2 n30 t.2 cS | Pop:Crescent s14 t.6 d1.1 cA @Sky | Floor:MoonSigil s19 d1.8 cA",
	},
	UltimateStrike = {
		"seven cuts between two heartbeats, then the moon falls",
		"Pop:Glow s22 d.8 c#0C0822 @Hit | Slash s16 n7 t.05 cS @Hit | Flash s10 t.55 cW @Hit | Fall:Crescent s14 n1 t.45 cA v34 @Hit | Flash s25 t.75 cA @Hit | Pop:ClawPrint s15 t.75 @Hit d1 | Wave s32 t.75 @HitGround | Burst:Crescent s3 n34 t.75 cS @Hit | Floor:MoonSigil s25 t.75 d1.6 cA @HitGround | Smoke s6 n18 t.8 c#1C1540 @HitGround",
	},
	Enter = {
		"the lights blink, now it is there",
		"Glow s22 d.35 c#0C0822 | Smoke s3.4 n16 c#1C1540 | Pop:Eye s4 t.25 cA d.5 | Flash s9 t.5 cS | Wave s17 t.5 | Floor:MoonSigil s16 t.5 d1.5 cA | Burst:Crescent s1.5 n18 t.5",
	},
	KnockedOut = {
		"it pours into its own shadow",
		"Fall:Smoke s2.4 n16 c#1C1540 | Floor:Glow s12 d1.8 c#0C0822 | Pop:Eye s2.6 t.8 cA d.8 @Ground",
	},
	Win = {
		"it sits on the moon",
		"Pop:Crescent s14 d2 cA @Sky | Fount:Star4 s1.7 n28 cS | Fount:Crescent s1.6 n18 | Trail:Smoke s3 n14 d1.4 @Ground c#1C1540 | Fall:Star4 s1.3 n30 t.6 d1.2 cA | Wave s19 cS",
	},
	StatusShield = {
		"wrapped in night, stars on it",
		"Dome s9 | Halo:Smoke s2.4 n6 v80 c#1C1540 | Halo:Star4 s1.4 n5 cA",
	},
	FoodTwist = {
		"its eyes flash, moons spin",
		"Pop:Eye s3.4 t.3 cA @Sky d.8 | Halo:Crescent s1.3 n5 t.3 d1 v280 cS",
	},
	ComboTwist = {
		"the moon comes to look",
		"Pop:Crescent s12 t.2 d1.2 cA | Smoke s3 n14 t.3 c#1C1540 @Ground | Burst:Star4 s1.6 n20 t.5 cS",
	},
}

Lines.Tidecaller = {
	EggAura = {
		"you can hear the sea in it",
		"Trail:RingThin s8 n1.2 @Ground cS | Aura:Bubble s1 n6 cS | Halo:Shell s1.1 n3 v40 cA",
	},
	EggWobble = {
		"a wave slaps out of the shell",
		"Pop:Splash s7 cS @Ground | Burst:Drop s1 n16 | Wave s9",
	},
	EggHatch = {
		"the spiral uncoils and the sea comes with it",
		"Pop:Vortex s9 v400 d.6 cS | Pop:Shell s8 t.35 cA d.7 | Flash s10 t.45 | Pop:Splash s13 t.45 cS @Ground | Burst:Drop s1.5 n30 t.45 | Wave s16 t.45 | Wave s21 t.6 cA",
	},
	Idle = { "bubbles through coral", "Aura:Bubble s1 n6 cS | Aura:Drop s.8 n3" },
	Run = {
		"it surfs its own wave",
		"Trail:Drop s1.7 n30 @Ground | Trail:Bubble s1.3 n20 cS | Trail:Splash s2.6 n8 @Ground cS",
	},
	Happy = {
		"splash with both hands",
		"Pop:Splash s7 cS @LeftHand | Pop:Splash s7 t.2 cS @RightHand | Burst:Drop s1.2 n24 t.2 | Burst:Shell s1.1 n8 t.2 cA | Wave s12 t.2",
	},
	EvolveBaby = {
		"it paddles out of a puddle twice its size",
		"Pop:Splash s11 cS @Ground | Flash s9 | Burst:Bubble s1.3 n22 cS | Fount:Drop s1.2 n26 | Wave s14 | Pop:Shell s4 t.4 cA @Sky d.8",
	},
	EvolveGrown = {
		"one tap of the staff, a column of bubbles",
		"Ring s6 cA @Ground | Wave s10 cA | Pillar s6 t.25 d.8 | Rise:Bubble s1.8 n34 t.2 v16 cS | Flash s13 t.85 | Pop:Shell s12 t.85 cA d.9 | Wave s20 t.85 | Pop:Splash s14 t.85 cS @Ground | Burst:Drop s1.7 n26 t.85",
	},
	EvolveApex = {
		"the tide circles it, climbs, and becomes its cloak",
		"Floor:Vortex s24 v440 d1.4 | Halo:Drop s2.8 n10 d1.2 v420 cS | Halo:Silk s3.4 n6 t.4 d1 v300 | Pillar s8 t.7 d.9 cS | Flash s19 t1.1 cW | Pop:Crown s13 t1.1 d1.4 cA @Sky | Pop:Splash s23 t1.1 cS @Ground | Wave s26 t1.1 | Wave s33 t1.25 cS | Floor:FlowerSigil s24 t1.1 d2.1 cA | Fall:Drop s1.4 n36 t1.4 d1 cS",
	},
	ApexAura = {
		"the sea walks with it",
		"Trail:FlowerSigil s12 n.35 @Ground cA | Halo:Drop s1.6 n8 v100 | Trail:RingThin s11 n.9 @Ground cS | Halo:Shell s1.3 n3 v60 cA | Aura:Bubble s1 n6 cS",
	},
	PowerBasic = {
		"a trident poke, splash",
		"Pop:Splash s7.4 cS @Hit d.35 | Burst:Thorn s1.3 n6 cS @Hit | Burst:Drop s1.2 n18 @Hit | Ring s10 cA @Hit | Wave s10 @HitGround",
	},
	UltimateCharge = {
		"the water goes out. All of it",
		"Suck:Drop s2 n44 | Floor:Vortex s22 d1.8 v360 cS | Pop:Shell s10 t.4 d1.3 cA @Sky | Ring s16 t.5 cS | Ring s16 t.9 cS | Glow s9 d1.6",
	},
	UltimateStrike = {
		"and then it comes back",
		"Pop:Splash s30 cS @HitGround d.9 | Beam s10 d.6 | Trail:Splash s6 n24 d.4 cS | Flash s22 t.1 cW @Hit | Wave s30 t.1 @HitGround | Wave s38 t.25 cS @HitGround | Burst:Drop s3 n44 t.1 @Hit | Burst:Shell s2.4 n14 t.1 cA @Hit | Pop:Vortex s18 t.4 v600 d1 cS @Hit | Fall:Drop s1.7 n44 t.7 d1 cS @Hit | Floor:FlowerSigil s26 t.2 d1.8 cA @HitGround",
	},
	Enter = {
		"a wave carries it in and bows",
		"Pop:Splash s14 cS @Ground | Halo:Drop s2 n8 d.8 v380 | Flash s9 t.3 | Wave s19 t.3 | Pop:Shell s8 t.35 cA d1 | Fount:Drop s1.5 n30 t.3 cS | Floor:FlowerSigil s16 t.3 d1.5",
	},
	KnockedOut = {
		"low tide",
		"Floor:Glow s13 d1.7 | Fall:Drop s1.3 n24 cS | Pop:Shell s4 t.6 d1.2 cA @Ground | Rise:Bubble s1 n8 t.6 cS",
	},
	Win = {
		"the whole reef sings",
		"Pop:Shell s13 d2 cA @Sky | Fount:Drop s1.8 n38 cS | Fount:Shell s1.6 n14 cA | Rise:Bubble s1.7 n26 cS | Wave s19 | Wave s25 t.3 cS | Pop:Bow s16 t.6 d1.4 cW @Sky",
	},
	StatusShield = {
		"a shell of water, a shell of coral",
		"Dome s9.5 cS | Halo:Shell s2.4 n6 v50 cA | Trail:RingThin s11 n1.5 @Ground cS",
	},
	FoodTwist = {
		"a shell full of bubbles",
		"Pop:Shell s5 t.3 cA @Sky d.8 | Rise:Bubble s1.1 n16 t.3 cS",
	},
	ComboTwist = {
		"the tide comes in to dance",
		"Halo:Drop s2 n9 t.2 d1.2 v360 cS | Pop:Splash s14 t.5 cS @Ground | Wave s18 t.5",
	},
}

Lines.Thunderroc = {
	EggAura = {
		"a storm the size of an egg",
		"Halo:Cloud s1.4 n4 v70 c#7A8AB0 | Aura:Bolt s1 n5 cA | Aura:Glow s2 n2",
	},
	EggWobble = {
		"rumble, flash",
		"Pop:Cloud s6 c#7A8AB0 d.5 | Flash s7 t.2 cW | Burst:Bolt s1.3 n12 t.2 cA",
	},
	EggHatch = {
		"rumble, flash, split",
		"Smoke s3 n12 c#5A6890 | Pillar s4 t.4 d.25 cW | Flash s14 t.4 cW | Burst:Feather s1.7 n20 t.4 cS | Burst:Bolt s2 n24 t.4 cA | Wave s16 t.4 | Pop:Crack s9 t.4 cA d.4",
	},
	Idle = { "static between its feathers", "Aura:Bolt s1 n4 cA | Aura:Feather s1 n3" },
	Run = {
		"thunder arrives after it",
		"Trail:Bolt s1.7 n20 cA | Trail:Feather s1.4 n18 | Trail:RingThin s4 n8 cS | Trail:Spark s2.2 n18 cS",
	},
	Happy = {
		"a barrel roll in a ring of arcs",
		"Halo:Bolt s1.9 n8 d.8 v600 cA | Halo:Feather s1.6 n6 d.8 v600 | Ring s11 cS | Burst:Bolt s1.4 n16 t.3 cA",
	},
	EvolveBaby = {
		"it zaps itself and fluffs up",
		"Pop:Bolt s5 cA d.4 | Flash s10 t.2 cW | Burst:Feather s1.6 n26 t.2 cS | Burst:Spark s2 n20 t.2 cA | Wave s13 t.2",
	},
	EvolveGrown = {
		"it rolls through a cloud and comes out charged",
		"Pop:Cloud s14 d.9 c#6A7AA8 | Halo:Bolt s2.4 n8 d.8 v680 cA | Pillar s5 t.7 d.2 cW | Flash s15 t.8 cW | Ring s18 t.8 | Wave s21 t.8 cA | Burst:Feather s2.2 n26 t.8 | Burst:Bolt s2.3 n26 t.8 cA",
	},
	EvolveApex = {
		"one thunderclap, and the wings are as wide as the storm",
		"Glow s24 d.9 c#0A1030 | Fall:Cloud s4 n14 v4 c#4A5880 | Pillar s6 t.4 d.12 cW @LeftHand | Pillar s6 t.6 d.12 cW @RightHand | Pillar s12 t.9 d.4 cA | Flash s26 t.9 cW | Ring s20 t.9 cS | Ring s26 t1.02 | Ring s32 t1.14 cS | Wave s34 t.9 | Burst:Feather s3.4 n36 t.9 | Halo:RingThin s3.4 n8 t1.1 d1.4 v90 cA | Floor:BoltSigil s26 t.9 d2.2 cA | Burst:Bolt s3 n34 t.9 cA",
	},
	ApexAura = {
		"a ring of thunder drums turns behind it",
		"Trail:BoltSigil s12 n.35 @Ground cA | Halo:RingThin s2.4 n7 v70 cA | Aura:Bolt s1.3 n7 cA | Aura:Feather s1.2 n4 | Trail:Cloud s2.6 n2 @Ground c#5A6890",
	},
	PowerBasic = {
		"a talon strike with a shock",
		"Slash s9 n3 cS @Hit | Pop:ClawPrint s6 t.1 cA @Hit d.4 | Burst:Bolt s1.4 n14 t.1 cA @Hit | Burst:Feather s1.2 n8 t.1 @Hit | Flash s7 t.1 cW @Hit",
	},
	UltimateCharge = {
		"it beats the drums of the sky",
		"Ring s12 cA | Ring s16 t.3 cA | Ring s20 t.6 cA | Ring s24 t.9 cA | Fall:Cloud s4 n16 v3 c#4A5880 | Halo:RingThin s3 n8 d1.6 v200 cA | Suck:Bolt s2 n34 t.3 | Floor:BoltSigil s20 d1.8",
	},
	UltimateStrike = {
		"it dives with the whole storm on its back",
		"Fall:Feather s10 n1 v36 @Hit | Fall:Bolt s4 n10 v34 cA @Hit | Pillar s12 t.27 d.45 cW @HitGround | Flash s30 t.27 cW @Hit | Pop:Bolt s20 t.27 cA @Hit d.6 | Ring s26 t.27 cS @Hit | Ring s34 t.4 @Hit | Wave s36 t.27 cA @HitGround | Burst:Feather s3.4 n34 t.27 @Hit | Burst:Bolt s3.6 n40 t.27 cA @Hit | Floor:Crack s26 t.27 d1.8 cA @HitGround | Smoke s6 n16 t.4 c#5A6890 @Hit",
	},
	Enter = {
		"a shadow, a boom, a landing",
		"Floor:Moth s14 d.4 c#0A1030 | Fall:Feather s6 n1 v30 | Flash s13 t.3 cW | Ring s19 t.3 | Wave s20 t.3 cA | Burst:Feather s1.9 n24 t.3 | Burst:Bolt s1.8 n20 t.3 cA | Floor:BoltSigil s16 t.3 d1.5",
	},
	KnockedOut = {
		"smoking feathers, one last spark",
		"Fall:Feather s1.7 n20 d1.2 | Smoke s3.2 n12 c#5A6890 | Burst:Spark s1.6 n12 t.6 cA | Glow s3 t1 d.3 cA",
	},
	Win = {
		"lightning on both sides, wings wide",
		"Pillar s5 d.25 cW @LeftHand | Pillar s5 t.2 d.25 cW @RightHand | Flash s13 t.2 cW | Fount:Feather s2 n24 | Fount:Bolt s1.9 n26 cA | Halo:RingThin s3 n8 d2 v90 cA | Ring s19 t.2 | Wave s22 t.2 cA",
	},
	StatusShield = {
		"a thunderhead closes round it",
		"Dome s9.5 | Halo:Cloud s2.7 n7 v80 c#7A8AB0 | Halo:Bolt s1.6 n4 v240 cA",
	},
	FoodTwist = {
		"its crest crackles",
		"Burst:Bolt s1.4 n14 t.3 cA @Sky | Burst:Feather s1.2 n10 t.35",
	},
	ComboTwist = {
		"thunder applauds",
		"Ring s14 t.4 cA | Ring s19 t.52 | Pillar s4 t.4 d.2 cW | Burst:Feather s1.8 n18 t.45",
	},
}

Lines.Thornmaw = {
	EggAura = {
		"the pod breathes, thorns twitch",
		"Halo:Thorn s1.2 n5 v40 | Aura:Petal s.9 n4 cS | Aura:Smoke s1.7 n2 cA",
	},
	EggWobble = {
		"it bites the air from inside",
		"Burst:Thorn s1.3 n12 | Burst:Drop s.9 n12 cA | Ring s7 cS",
	},
	EggHatch = {
		"the pod twists open like a screw",
		"Pop:Vortex s9 v500 d.5 | Burst:Petal s1.8 n24 t.45 cS | Flash s10 t.45 | Burst:Thorn s1.9 n20 t.45 | Smoke s3 n12 t.45 cA | Wave s15 t.45",
	},
	Idle = { "a green drop falls from a fang", "Trail:Drop s1 n2 @Mouth cA | Aura:Petal s.9 n4 cS" },
	Run = {
		"brambles race along beside it",
		"Trail:Thorn s1.8 n26 @Ground | Trail:Petal s1.2 n16 cS | Trail:Drop s.9 n14 cA",
	},
	Happy = {
		"its flower hood claps",
		"Pop:Lotus s9 d.7 cS | Burst:Petal s1.4 n22 cS | Ring s10 t.1 cA | Fount:Thorn s1.3 n10",
	},
	EvolveBaby = {
		"it flicks one green drop: hiss",
		"Flash s9 | Burst:Petal s1.4 n22 cS | Orb:Drop s2 cA | Floor:Slime s6 t.3 cA @HitGround d1.2 | Smoke s2 n8 t.3 cA @HitGround | Wave s13",
	},
	EvolveGrown = {
		"it coils into a spring, tighter, tighter, tighter",
		"Floor:Vortex s15 v700 d1 | Halo:Thorn s2.2 n9 d.9 v560 | Suck:Petal s1.4 n24 cS | Flash s14 t.9 | Fount:Thorn s2.8 n18 t.9 | Burst:Petal s1.9 n28 t.9 cS | Wave s20 t.9 cA | Pillar s4 t.9 d.5",
	},
	EvolveApex = {
		"the hood blooms, wide as a stage, and pollen explodes",
		"Floor:FlowerSigil s25 d2.4 | Fount:Thorn s3 n18 t.2 | Pop:Lotus s12 t.4 d.5 | Pop:Lotus s22 t.8 d1.7 cS | Flash s19 t.8 | Smoke s6 n18 t.85 cA | Burst:Petal s2.8 n36 t.8 cS | Burst:Star4 s1.7 n30 t.9 cA | Wave s30 t.8 | Halo:Thorn s3 n10 t.9 d1.5 v60 | Fall:Petal s1.6 n34 t1.2 d1.2",
	},
	ApexAura = {
		"thorns circle, poison perfume",
		"Trail:FlowerSigil s12 n.35 @Ground | Halo:Thorn s1.8 n7 v60 | Aura:Petal s1.1 n6 cS | Trail:Smoke s2.6 n3 @Ground cA",
	},
	PowerBasic = {
		"one quick bite",
		"Slash s8 n2 cS @Hit | Burst:Thorn s1.5 n10 t.08 @Hit | Pop:HitStar s5 t.08 cA @Hit d.35 | Burst:Drop s1.1 n14 t.08 cA @Hit | Ring s9 @Hit",
	},
	UltimateCharge = {
		"a garden opens round the foe. It is not a garden",
		"Floor:FlowerSigil s22 d1.8 @HitGround | Halo:Lotus s3 n8 d1.7 v30 cS @HitGround | Suck:Petal s1.7 n30 cS | Pop:Lotus s9 t.5 d1.2 | Trail:Smoke s3 n10 d1.4 cA @HitGround",
	},
	UltimateStrike = {
		"the flower closes",
		"Pop:Lotus s22 d.8 cS @Hit | Fount:Thorn s4.6 n26 t.1 v26 @HitGround | Slash s18 n4 t.35 cS @Hit | Flash s24 t.6 @Hit | Pop:Crack s14 t.6 cA @Hit d.6 | Burst:Petal s3 n38 t.6 cS @Hit | Burst:Thorn s3.4 n28 t.6 @Hit | Burst:Slime s2.4 n22 t.6 cA @Hit | Wave s33 t.6 @HitGround | Smoke s6 n16 t.65 cA @Hit | Fall:Petal s1.7 n30 t1 cS @Hit",
	},
	Enter = {
		"a flower opens in the floor, and bows, and grins",
		"Floor:Lotus s16 d1.6 cS | Fount:Thorn s2 n14 t.2 | Flash s9 t.35 | Burst:Petal s1.7 n26 t.35 cS | Wave s18 t.35 cA | Smoke s2.8 n12 t.35 cA @Ground",
	},
	KnockedOut = {
		"it wilts, petal by petal",
		"Fall:Petal s1.6 n10 cS | Fall:Petal s1.5 n10 t.4 | Fall:Petal s1.3 n8 t.8 cA | Smoke s2.4 n8 cA @Ground",
	},
	Win = {
		"a bouquet, thrown to itself",
		"Pop:Lotus s14 d2 cS @Sky | Halo:Lotus s2.2 n7 d2 v80 | Fount:Petal s1.8 n32 cS | Fount:Thorn s1.7 n14 | Wave s19 | Fall:Petal s1.4 n32 t.6 d1.2",
	},
	StatusShield = {
		"a cage of thorns in flower",
		"Dome s9.5 | Halo:Thorn s3 n10 v50 | Halo:Petal s1.4 n5 cS",
	},
	FoodTwist = {
		"thorns pop out with delight",
		"Burst:Thorn s1.4 n12 t.3 | Burst:Petal s1.2 n14 t.35 cS",
	},
	ComboTwist = {
		"its hood opens like a stage curtain",
		"Pop:Lotus s13 t.3 d1.1 cS | Burst:Thorn s2 n16 t.5",
	},
}

Lines.Choirstag = {
	EggAura = {
		"golden strings tremble",
		"Trail:RingThin s7 n1.2 @Chest | Aura:Note s.9 n4 cS | Aura:Star4 s.8 n4",
	},
	EggWobble = { "pling", "Ring s7 | Pop:Note s4 @Sky d.6 | Burst:Star4 s1 n10 cS" },
	EggHatch = {
		"each string is plucked in turn, on the last the shell parts",
		"Ring s6 | Ring s8 t.12 cS | Ring s10 t.24 | Ring s12 t.36 cS | Flash s11 t.55 cW | Pop:NoteSigil s10 t.55 d.9 | Burst:Note s1.7 n24 t.55 | Pillar s3.4 t.55 d.7 cS | Wave s16 t.55 cA",
	},
	Idle = {
		"a quiet chord hangs round its antlers",
		"Halo:Note s1.1 n3 v50 @Sky | Aura:Star4 s.9 n5 cS",
	},
	Run = {
		"each hoof is a harp string",
		"Trail:Note s1.5 n16 | Trail:RingThin s5 n10 @Ground cS | Trail:Star4 s1.2 n20 cA",
	},
	Happy = {
		"it rings both ears",
		"Pop:Bell s4.6 cS @LeftHand d.5 | Pop:Bell s4.6 t.2 cS @RightHand d.5 | Ring s9 | Ring s12 t.2 cA | Burst:Note s1.5 n20 t.2",
	},
	EvolveBaby = {
		"ting, tang: two small bells",
		"Flash s9 | Pop:Bell s4 t.2 cS @LeftHand | Pop:Bell s4 t.4 cS @RightHand | Ring s9 t.2 | Ring s12 t.4 cA | Burst:Note s1.3 n18 t.4 | Wave s13",
	},
	EvolveGrown = {
		"strings of light run between its antlers, it strums",
		"Pop:Antler s10 d1 | Trail:Beamlet s3 n24 d.7 @Sky cS | Halo:Note s1.8 n7 d.9 v300 | Flash s13 t.85 | Ring s15 t.85 | Ring s20 t.97 cA | Wave s21 t.85 cS | Burst:Note s2 n30 t.85",
	},
	EvolveApex = {
		"a chord like a cathedral, golden discs spin up at its shoulders",
		"Pillar s7 d1.4 cS | Pop:NoteSigil s9 t.3 d1.8 v300 @LeftHand | Pop:NoteSigil s9 t.5 d1.6 v300 @RightHand | Flash s19 t.9 cW | Pop:Antler s18 t.9 d1.6 | Pop:Corona s18 t.9 d1.4 cS | Wave s22 t.9 | Wave s28 t1.05 cS | Wave s34 t1.2 cA | Burst:Note s2.6 n36 t.9 | Floor:NoteSigil s25 t.9 d2.2 | Fall:Feather s1.7 n28 t1.2 d1.2 cS",
	},
	ApexAura = {
		"a choir you can nearly hear",
		"Trail:NoteSigil s12 n.35 @Ground | Halo:Bell s1.5 n6 v50 cS | Aura:Note s1.1 n5 cA | Trail:RingThin s9 n1 @Chest",
	},
	PowerBasic = {
		"an antler tap: gong",
		"Ring s8 @Hit | Ring s11 t.08 cS @Hit | Pop:HitStar s5 cS @Hit d.35 | Burst:Note s1.3 n14 @Hit | Flash s6 @Hit",
	},
	UltimateCharge = {
		"it raises its head; the choir breathes in",
		"Suck:Note s1.9 n34 | Halo:Bell s2 n8 d1.6 v120 cS | Pop:Antler s13 t.3 d1.4 | Pop:NoteSigil s17 d1.7 v90 cS | Floor:NoteSigil s20 d1.8 | Glow s8 d1.6 cA",
	},
	UltimateStrike = {
		"the last chord of the world, in gold",
		"Ring s14 cS | Beam s9 d1 | Beam s4 d1 cW | Trail:RingThin s10 n14 d.8 @Mouth cS | Flash s26 t.15 cW @Hit | Pop:NoteSigil s20 t.15 d1.4 v200 @Hit | Wave s26 t.15 @HitGround | Wave s32 t.35 cS @HitGround | Wave s38 t.55 cA @HitGround | Burst:Note s3.2 n40 t.15 @Hit | Fall:Bell s3 n10 t.5 v20 cS @Hit | Pop:Corona s20 t.3 d1.2 @Hit",
	},
	Enter = {
		"a fanfare",
		"Ring s9 cS | Ring s12 t.12 cS | Pillar s5 t.3 d.9 cS | Flash s10 t.35 | Pop:Antler s9 t.35 d1 | Wave s19 t.35 cA | Floor:NoteSigil s17 t.35 d1.5 | Burst:Note s1.7 n24 t.35",
	},
	KnockedOut = {
		"a string snaps",
		"Ring s7 cS | Slash s6 n1 cS | Fall:Note s1.6 n12 t.2 | Fall:Star4 s1 n14 t.3 d1 cS | Smoke s2.2 n6 cS @Ground",
	},
	Win = {
		"standing ovation",
		"Pop:Antler s13 d2 @Sky | Halo:Bell s2.2 n8 d2 v90 cS | Fount:Note s2 n30 | Ring s15 t.2 | Ring s20 t.4 cA | Fall:Petal s1.5 n34 t.5 d1.3 cA | Wave s21",
	},
	StatusShield = {
		"a dome of held notes",
		"Dome s9.5 | Halo:Bell s2 n6 v50 cS | Trail:NoteSigil s11 n.6 @Ground",
	},
	FoodTwist = {
		"a little fanfare for a good meal",
		"Burst:Note s1.4 n14 t.3 | Pop:Bell s3.6 t.35 cS @Sky d.8",
	},
	ComboTwist = {
		"the choir comes in",
		"Ring s13 t.35 | Ring s18 t.5 cA | Halo:Bell s1.8 n6 t.3 d1.1 cS | Burst:Note s1.9 n22 t.5",
	},
}

Lines.FrostEmpress = {
	EggAura = {
		"a small crown floats over the ice",
		"Trail:Crown s2.6 n.8 v1 @Sky cS | Aura:Snowflake s.9 n7 cS | Trail:SnowSigil s8 n.5 @Ground",
	},
	EggWobble = {
		"the crown hops and settles",
		"Pop:Crown s4 cS @Sky d.6 | Burst:IceSpike s1.2 n14 | Ring s8 cA",
	},
	EggHatch = {
		"the crown lifts, the egg falls apart in facets",
		"Rise:Crown s4 n1 v8 cS @Sky | Pop:Crack s9 t.3 cW d.35 | Flash s12 t.5 cW | Burst:Prism s1.8 n20 t.5 cS | Burst:IceSpike s2 n26 t.5 | Pop:Snowflake s10 t.5 cS d.9 | Wave s16 t.5",
	},
	Idle = {
		"snow falls only where she allows it",
		"Aura:Snowflake s1 n8 cS | Halo:Star4 s.9 n3 cA",
	},
	Run = {
		"she skates on a path that freezes under her",
		"Trail:Snowflake s1.4 n26 cS | Trail:IceSpike s1.6 n16 @Ground | Trail:Silk s2 n14 cA",
	},
	Happy = {
		"one spin, one perfect snowflake",
		"Pop:Snowflake s9 v160 d.9 cS | Halo:Snowflake s1.6 n7 d.9 v340 | Burst:Star4 s1.2 n18 t.2 cA | Ring s11 cS",
	},
	EvolveBaby = {
		"she spins a snowflake and wears it",
		"Pop:Snowflake s7 v400 d.8 cS | Flash s9 t.35 | Burst:Snowflake s1.4 n24 t.35 | Pop:Crown s3.4 t.55 cS @Sky d.9 | Wave s13 t.35 | Floor:SnowSigil s12 t.35 d1.4",
	},
	EvolveGrown = {
		"she skates a circle, the circle rises as a wall of ice",
		"Floor:Vortex s16 v500 d1 cS | Trail:Snowflake s1.7 n40 d.9 cS | Fount:IceSpike s3 n18 t.6 | Flash s14 t.9 | Pop:Snowflake s14 t.9 d.9 cS | Burst:Prism s1.8 n20 t.9 cA | Wave s21 t.9 | Floor:SnowSigil s18 t.9 d1.6",
	},
	EvolveApex = {
		"a throne of ice forms, she rises from it, it shatters",
		"Floor:SnowSigil s25 d2.6 | Fount:IceSpike s4.6 n20 t.1 v24 | Dome s14 t.3 d.8 | Smoke s5 n18 t.3 cW @Ground | Pop:Crown s13 t.8 d1.6 cS @Sky | Flash s22 t1.1 cW | Burst:IceSpike s3.4 n38 t1.1 | Burst:Prism s2.6 n24 t1.1 cA | Wave s32 t1.1 | Wave s23 t1.25 cS | Halo:Snowflake s2.8 n8 t1.2 d1.5 v80 cS | Rise:Silk s4 n12 t1.3 v7 cA | Fall:Snowflake s1.7 n36 t1.4 d1.2 cS",
	},
	ApexAura = {
		"a halo of snowflakes, a floor of mirrors",
		"Trail:SnowSigil s12 n.35 @Ground | Halo:Snowflake s1.7 n6 v60 cS @Sky | Aura:Prism s.9 n4 cA | Trail:Smoke s2.6 n3 @Ground cW | Halo:IceSpike s1.8 n6 v40",
	},
	PowerBasic = {
		"a slap with a glove of ice",
		"Slash s9 n1 cS @Hit | Pop:Snowflake s6 cS @Hit d.45 | Burst:Prism s1.2 n14 @Hit | Flash s7 cW @Hit | Ring s10 cA @Hit",
	},
	UltimateCharge = {
		"she lifts one hand and the weather kneels",
		"Pop:Snowflake s17 d1.7 v90 cS @Sky | Fall:Snowflake s1.7 n40 d1.3 cS | Halo:IceSpike s3 n9 d1.6 v160 | Suck:Snowflake s1.7 n30 t.4 cA | Floor:SnowSigil s21 d1.8 | Rise:Silk s3.4 n10 cA v7",
	},
	UltimateStrike = {
		"winter, all of it, now",
		"Beam s7 d.6 cS | Floor:SnowSigil s28 t.15 d2 @HitGround | Fount:IceSpike s6 n26 t.2 v28 @HitGround | Dome s15 t.3 d.7 cS @Hit | Flash s28 t1 cW @Hit | Pop:Crown s13 t1 cS @Hit d1.1 | Pop:Snowflake s24 t1 d1.2 @Hit | Burst:IceSpike s4 n40 t1 @Hit | Burst:Prism s3 n28 t1 cA @Hit | Wave s36 t1 cS @HitGround | Smoke s6 n18 t1.05 cW @HitGround",
	},
	Enter = {
		"a staircase of ice, and she takes the last step",
		"Fount:IceSpike s1.8 n10 | Fount:IceSpike s2.2 n10 t.18 | Fount:IceSpike s2.6 n10 t.36 | Flash s11 t.5 cW | Pop:Crown s6 t.5 cS @Sky d1 | Wave s20 t.5 cS | Floor:SnowSigil s18 t.5 d1.6 | Fall:Snowflake s1.3 n26 t.5 d.8 cS",
	},
	KnockedOut = {
		"she becomes a statue, politely",
		"Dome s8 d1.6 | Smoke s2.8 n12 cW @Ground | Fall:Crown s2.6 n1 t.5 cS v12 | Fall:Snowflake s1.2 n24 d1.4 cS",
	},
	Win = {
		"she does not cheer. The sky does",
		"Pop:Crown s12 d2 cS @Sky | Pop:Snowflake s18 d1.9 v40 | Rise:Silk s4.4 n16 t.2 v7 cA | Fount:Prism s1.7 n24 cA | Fall:Snowflake s1.5 n38 t.5 d1.3 cS | Wave s22 cS",
	},
	StatusShield = {
		"six mirrors of ice",
		"Dome s9.5 cS | Halo:ShieldHex s3 n6 v50 | Halo:Snowflake s1.6 n5 cA",
	},
	FoodTwist = {
		"she dabs her mouth, frost sparkles",
		"Pop:Snowflake s5.4 t.3 cS d.8 @Sky | Burst:Prism s1.1 n14 t.35 cA",
	},
	ComboTwist = {
		"a ballroom of snowflakes",
		"Halo:Snowflake s2.2 n8 t.2 d1.2 v260 cS | Floor:SnowSigil s15 t.4 d1.2 | Burst:Prism s1.7 n20 t.5 cA",
	},
}

Lines.IronscaleWyvern = {
	EggAura = {
		"black iron, a hot core, slow sparks",
		"Aura:Glow s2.8 n3 cA | Aura:Spark s1.4 n7 cA | Trail:GearSigil s8 n.5 @Ground",
	},
	EggWobble = {
		"a hammer rings somewhere",
		"Pop:Hammer s4.6 cS @Sky d.4 | Burst:Spark s2.4 n18 t.1 cA | Ring s8 t.1",
	},
	EggHatch = {
		"three hammer blows: the third one breaks it",
		"Pop:Hammer s6 cS @Sky d.25 | Burst:Spark s2.4 n16 t.1 cA | Pop:Hammer s7 t.3 cS @Sky d.25 | Burst:Spark s2.8 n18 t.4 cA | Pop:Hammer s9 t.6 cS @Sky d.3 | Flash s13 t.7 cA | Burst:ShieldHex s1.9 n18 t.7 | Burst:Spark s3.4 n30 t.7 cA | Wave s17 t.7 | Floor:Crack s11 t.7 cA",
	},
	Idle = { "light slides over its armour", "Aura:Star4 s1.3 n4 cS | Aura:Spark s1 n4 cA" },
	Run = {
		"its claws strike sparks from the ground",
		"Trail:Spark s2.6 n36 @Ground cA | Trail:Blade s1.7 n12 cS | Trail:Smoke s1.8 n10 @Ground c#6A7080",
	},
	Happy = {
		"it fans its blades: shhhing",
		"Slash s10 n3 cS | Halo:Blade s2 n8 d.8 v420 cS | Burst:Spark s2.2 n20 t.2 cA | Ring s11 t.2",
	},
	EvolveBaby = {
		"clank, clank, sneeze: bolts everywhere",
		"Ring s6 | Ring s8 t.2 | Flash s9 t.4 | Spray:Gear s1.2 n14 t.45 v24 @Mouth | Spray:Spark s1.8 n16 t.45 v28 @Mouth cA | Burst:ShieldHex s1.3 n14 t.4 | Wave s13 t.4",
	},
	EvolveGrown = {
		"blades fan out from its back, one, two, three, all",
		"Fount:Blade s2.4 n5 cS | Fount:Blade s2.8 n6 t.25 cS | Fount:Blade s3.2 n8 t.5 cS | Suck:ShieldHex s1.9 n22 t.3 | Flash s15 t.85 cW | Slash s15 n3 t.85 cS | Wave s20 t.85 | Burst:Spark s3.4 n32 t.85 cA | Floor:GearSigil s17 t.85 d1.6",
	},
	EvolveApex = {
		"molten metal pours over it, cools, and it opens its eyes in mirror armour",
		"Fall:Drop s2.2 n34 d.8 c#FF8A2A v22 | Glow s14 d1.1 c#FF6A1A | Floor:Glow s16 t.4 d1.2 c#FF7A1F | Burst:Smoke s4 n18 t1 cS | Flash s24 t1.1 cW | Pop:Star4 s16 t1.1 cW d.6 | Halo:Blade s3.6 n10 t1.15 d1.6 v90 cS | Ring s18 t1.1 cA | Ring s24 t1.22 cS | Wave s32 t1.1 | Burst:Spark s5 n40 t1.1 cA | Floor:GearSigil s25 t1.1 d2.1 cA | Burst:ShieldHex s2.4 n24 t1.1",
	},
	ApexAura = {
		"a gold ring in its chest, blades hang in the air",
		"Trail:GearSigil s12 n.35 @Ground cA | Halo:Blade s2.2 n8 v50 cS | Aura:Star4 s1.4 n5 cS | Trail:RingThin s8 n.8 @Chest cA",
	},
	PowerBasic = {
		"a wing edge: clean cut",
		"Slash s10 n2 cS @Hit | Flash s8 t.07 cW @Hit | Burst:Spark s2.6 n22 t.07 cA @Hit | Ring s10 t.07 @Hit | Burst:ShieldHex s1 n6 t.07 @Hit",
	},
	UltimateCharge = {
		"every blade in the arena stands up",
		"Rise:Blade s3.4 n30 v7 cS | Halo:Blade s3.4 n10 d1.6 v260 | Suck:Spark s3 n36 cA | Pop:GearSigil s16 d1.7 v140 | Glow s8 d1.6 cA | Floor:GearSigil s20 d1.8 cA",
	},
	UltimateStrike = {
		"a rain of swords, and then the dragon",
		"Fall:Blade s4.4 n16 cS @Hit | Fall:Blade s4.4 n16 t.2 @Hit | Fall:Blade s12 n1 t.4 cS v34 @Hit | Flash s28 t.7 cW @Hit | Slash s22 n4 t.7 cS @Hit | Pop:HitStar s16 t.7 cA @Hit d.45 | Floor:Crack s27 t.7 d1.8 cA @HitGround | Wave s35 t.7 @HitGround | Burst:Spark s6 n44 t.7 cA @Hit | Burst:ShieldHex s3 n26 t.7 @Hit | Halo:Blade s4 n8 t.8 d1.1 v60 cS @Hit",
	},
	Enter = {
		"a sword falls. It was a wing",
		"Fall:Blade s7 n1 v34 cS | Flash s12 t.28 cW | Slash s13 n2 t.28 cS | Burst:Spark s3 n30 t.28 cA | Wave s19 t.28 | Floor:GearSigil s17 t.28 d1.6 | Floor:Crack s13 t.28 d1.3 cA",
	},
	KnockedOut = {
		"armour drops, plate after plate",
		"Fall:ShieldHex s2 n8 | Fall:ShieldHex s2 n8 t.35 | Fall:Blade s2 n5 t.6 cS | Smoke s3 n10 c#6A7080 @Ground | Glow s4 t1 d.5 cA",
	},
	Win = {
		"swords crossed over its head, gold light",
		"Halo:Blade s3.2 n10 d2 v60 cS | Pop:Corona s16 d1.9 cA | Fount:Spark s3.4 n40 cA | Fount:Blade s2.2 n12 cS | Flash s13 cW | Wave s21 | Floor:GearSigil s19 d2 cA",
	},
	StatusShield = {
		"scales lock into a wall of mirrors",
		"Dome s9.5 cS | Halo:ShieldHex s3 n8 v60 | Halo:Blade s1.9 n4 cS",
	},
	FoodTwist = {
		"its scales ripple and ring",
		"Ring s8 t.3 cS | Burst:Spark s2.2 n18 t.3 cA | Halo:Blade s1.5 n5 t.3 d.9 v260 cS",
	},
	ComboTwist = {
		"a salute of swords",
		"Fount:Blade s2.6 n14 t.3 cS | Burst:Spark s3.2 n30 t.5 cA | Slash s14 n2 t.5 cS",
	},
}

Lines.VerdantTitan = {
	EggAura = {
		"a green seam beats like a heart",
		"Aura:Glow s3.4 n2.5 cS | Aura:Leaf s1 n6 | Trail:LeafSigil s9 n.5 @Ground",
	},
	EggWobble = {
		"roots feel for the ground",
		"Floor:Crack s8 d.9 | Fount:Leaf s1.1 n14 | Wave s9 cS",
	},
	EggHatch = {
		"roots grip, the seed splits, spring",
		"Floor:Crack s13 d1.4 | Pillar s4 t.35 d.8 cS | Flash s11 t.45 | Pop:Tree s9 t.45 d1.1 @Ground | Fount:Leaf s1.8 n30 t.45 | Burst:Petal s1.5 n22 t.45 cA | Wave s17 t.45",
	},
	Idle = {
		"blossoms fall from its antlers",
		"Fall:Petal s1.1 n1 | Aura:Petal s1 n5 cA | Aura:Leaf s1 n4 | Aura:Glow s.9 n4 cS",
	},
	Run = {
		"flowers grow where it steps, and wave",
		"Trail:Leaf s1.6 n24 @Ground | Trail:Petal s1.3 n20 cA | Trail:Lotus s2.4 n8 @Ground cA",
	},
	Happy = {
		"one flower, then all of them",
		"Pop:Lotus s4 cA @Sky d.8 | Halo:Lotus s2 n7 t.25 d.9 v60 cA @Ground | Fount:Petal s1.5 n24 t.25 cA | Wave s13 t.25",
	},
	EvolveBaby = {
		"it sprouts, sniffs its own flower",
		"Flash s9 | Fount:Leaf s1.5 n24 | Pop:Lotus s4 t.4 cA @Sky d1 | Wave s14 | Floor:LeafSigil s12 d1.5",
	},
	EvolveGrown = {
		"a storm of petals takes it and gives it back in bark",
		"Pop:Vortex s14 v520 d.9 cA | Halo:Petal s2 n10 d.9 v480 cA | Rise:Leaf s1.8 n28 v16 | Flash s14 t.9 cS | Pop:Antler s11 t.95 d1 cS @Sky | Wave s21 t.9 | Burst:Petal s2.2 n34 t.9 cA | Burst:Leaf s2 n24 t.9",
	},
	EvolveApex = {
		"a tree grows to the sky, and then it walks out of the tree",
		"Floor:Crack s18 d1.4 cS | Floor:LeafSigil s27 t.3 d2.5 | Pillar s8 t.3 d1.2 cS | Pop:Tree s24 t.4 d1.6 @Ground | Fount:Leaf s2.4 n40 t.4 | Flash s22 t1.2 cS | Pop:Antler s18 t1.25 d1.3 cA | Wave s34 t1.2 | Wave s25 t1.35 cS | Halo:Tree s4.4 n7 t1.25 d1.5 v30 | Burst:Petal s3 n38 t1.2 cA | Rise:Glow s1.8 n28 t1.3 cA | Fall:Petal s1.8 n36 t1.4 d1.2 cA",
	},
	ApexAura = {
		"lantern fruit glows, a grove walks with it",
		"Trail:LeafSigil s13 n.35 @Ground | Halo:Glow s1.7 n5 v40 cA | Aura:Petal s1.2 n6 cA | Aura:Leaf s1.2 n6 | Halo:Tree s2 n5 v24 @Ground",
	},
	PowerBasic = {
		"a branch swings: whack",
		"Slash s10 n1 cS @Hit | Pop:HitStar s6 cS @Hit d.35 | Burst:Leaf s1.6 n18 @Hit | Burst:Petal s1.3 n10 cA @Hit | Wave s12 @HitGround",
	},
	UltimateCharge = {
		"the arena floor becomes a forest floor",
		"Floor:LeafSigil s24 d1.9 | Halo:Tree s3.6 n8 d1.7 v24 @Ground | Rise:Leaf s1.9 n34 | Suck:Glow s1.8 n30 t.3 cS | Pop:Antler s13 t.4 d1.3 cA @Sky | Wave s16 | Wave s21 t.5",
	},
	UltimateStrike = {
		"a hundred years of forest in one second",
		"Floor:Crack s28 d2 cS @HitGround | Fount:Thorn s5 n24 v28 c#8A6A3A @HitGround | Pop:Tree s28 t.25 d1.5 @HitGround | Pillar s9 t.25 d.7 cS @HitGround | Flash s26 t.25 cS @Hit | Wave s36 t.25 @HitGround | Wave s26 t.4 cA @HitGround | Burst:Leaf s3.4 n44 t.25 @Hit | Halo:Lotus s4 n8 t.6 d1.2 v40 cA @HitGround | Burst:Petal s2.8 n34 t.6 cA @Hit | Fall:Petal s1.8 n36 t1 cA @Hit",
	},
	Enter = {
		"a grove opens like a door",
		"Halo:Tree s3.4 n6 d1.1 v90 @Ground | Fount:Leaf s1.8 n30 t.2 | Flash s11 t.45 cS | Wave s20 t.45 | Floor:LeafSigil s18 t.45 d1.6 | Burst:Petal s1.8 n26 t.45 cA",
	},
	KnockedOut = {
		"autumn",
		"Fall:Leaf s1.9 n16 c#E89A3A | Fall:Leaf s1.7 n16 t.4 c#D9622E | Fall:Leaf s1.5 n12 t.8 c#A8482E | Smoke s2.6 n8 cS @Ground",
	},
	Win = {
		"first day of spring",
		"Pop:Tree s16 d2 cA @Ground | Pop:Antler s13 d1.9 cS @Sky | Fount:Petal s2 n36 cA | Fount:Leaf s1.8 n28 | Halo:Lotus s2.6 n8 t.3 d1.7 v50 cA @Ground | Fall:Petal s1.6 n36 t.6 d1.3 cA | Wave s22",
	},
	StatusShield = {
		"bark, and behind the bark more bark",
		"Dome s9.5 | Halo:Tree s2.8 n7 v30 @Ground | Halo:Leaf s1.9 n6 cS",
	},
	FoodTwist = {
		"its antlers burst into flower",
		"Pop:Antler s4.6 t.3 cS @Sky d.9 | Fount:Petal s1.3 n18 t.35 cA @Sky",
	},
	ComboTwist = {
		"trees lean in to share",
		"Halo:Tree s3 n7 t.2 d1.3 v30 @Ground | Burst:Petal s1.9 n28 t.5 cA | Floor:LeafSigil s16 t.4 d1.2",
	},
}

Lines.PrismKirin = {
	EggAura = {
		"a rainbow is locked inside",
		"Halo:Prism s1.2 n6 v80 | Aura:Star4 s.9 n6 cS | Trail:PrismSigil s8 n.5 @Ground cA",
	},
	EggWobble = {
		"it throws colours at the walls",
		"Burst:Prism s1.3 n6 c#FF4B5C | Burst:Prism s1.3 n6 t.06 c#FFE94A | Burst:Prism s1.3 n6 t.12 c#3BE477 | Burst:Prism s1.3 n6 t.18 c#3BA8FF | Ring s8 cS",
	},
	EggHatch = {
		"a white beam goes in, seven colours come out",
		"Pillar s2.6 d.5 cW | Flash s12 t.45 cW | Pop:Bow s15 t.45 d1.1 cW | Burst:Prism s2 n24 t.45 cS | Burst:Star4 s1.5 n20 t.45 cA | Ring s14 t.45 | Ring s18 t.57 cA | Wave s16 t.45 c#FFE94A",
	},
	Idle = {
		"each breath is another colour",
		"Aura:Star4 s1.1 n3 c#FF7A8A | Aura:Star4 s1.1 n3 c#FFE94A | Aura:Star4 s1.1 n3 c#6FE8FF | Aura:Prism s.8 n3",
	},
	Run = {
		"it runs on a road of light that it brings along",
		"Trail:Bow s3.4 n14 cW | Trail:Star4 s1.4 n24 cS | Trail:Prism s1.2 n14 cA",
	},
	Happy = {
		"its hooves strike sparks of every colour",
		"Fount:Star4 s1.5 n10 c#FF4B5C | Fount:Star4 s1.5 n10 t.08 c#FFE94A | Fount:Star4 s1.5 n10 t.16 c#3BE477 | Fount:Star4 s1.5 n10 t.24 c#3BA8FF | Pop:Bow s9 t.1 cW d.9 @Sky | Ring s11 cS",
	},
	EvolveBaby = {
		"one hoof, one sparkle, a whole rainbow",
		"Flash s10 cW | Pop:Star4 s6 t.2 cS @Ground d.6 | Pop:Bow s9 t.35 cW @Sky d1.1 | Burst:Star4 s1.4 n24 cS | Wave s14 cA | Floor:PrismSigil s12 d1.5",
	},
	EvolveGrown = {
		"ribbons of colour braid themselves into its mane",
		"Halo:Silk s2.4 n3 d1 v420 c#FF6F8A | Halo:Silk s2.4 n3 d1 v360 c#FFE94A | Halo:Silk s2.4 n3 d1 v300 c#6FE8FF | Flash s14 t.9 cW | Pop:Bow s15 t.9 cW d1 | Ring s18 t.9 cS | Wave s21 t.9 cA | Burst:Prism s2.2 n28 t.9 | Floor:PrismSigil s17 t.9 d1.6 cS",
	},
	EvolveApex = {
		"a prism bursts, and the colours weave its wings",
		"Pop:Prism s14 d.8 cS | Suck:Star4 s1.7 n34 cW | Flash s24 t.8 cW | Wave s18 t.8 c#FF4B5C | Wave s21 t.87 c#FF9A2E | Wave s24 t.94 c#FFE94A | Wave s27 t1.01 c#3BE477 | Wave s30 t1.08 c#3BA8FF | Wave s33 t1.15 c#9A6BFF | Pop:Bow s26 t.9 d1.7 cW | Rise:Silk s4.6 n12 t1 v8 | Rise:Silk s4.6 n12 t1.1 cA v8 | Burst:Prism s3 n36 t.8 cS | Floor:PrismSigil s26 t.8 d2.3 | Fall:Star4 s1.6 n34 t1.3 d1.2 cS",
	},
	ApexAura = {
		"a rainbow halo, prisms on a slow wheel",
		"Trail:PrismSigil s12 n.35 @Ground | Trail:Bow s8 n.6 v0 @Sky cW | Halo:Prism s1.8 n7 v60 cS | Aura:Star4 s1.2 n4 c#FFE94A | Aura:Star4 s1.2 n4 cA",
	},
	PowerBasic = {
		"a horn tap: every colour at once",
		"Pop:Star4 s8 cW @Hit d.35 | Burst:Prism s1.4 n8 c#FF4B5C @Hit | Burst:Prism s1.4 n8 c#FFE94A @Hit | Burst:Prism s1.4 n8 c#3BA8FF @Hit | Ring s10 cS @Hit | Flash s7 cW @Hit",
	},
	UltimateCharge = {
		"it takes all colour out of the arena",
		"Suck:Prism s2 n14 c#FF4B5C | Suck:Prism s2 n14 t.2 c#FFE94A | Suck:Prism s2 n14 t.4 c#3BE477 | Suck:Prism s2 n14 t.6 c#3BA8FF | Suck:Prism s2 n14 t.8 c#9A6BFF | Pop:PrismSigil s17 d1.7 v120 cS | Glow s8 t.8 d.9 cW | Floor:PrismSigil s21 d1.8 cA",
	},
	UltimateStrike = {
		"and gives it all back in one ray",
		"Beam s10 d1 c#FF6F8A | Beam s7.4 d1 c#FFE94A | Beam s5 d1 c#6FE8FF | Beam s2.6 d1 cW | Flash s28 t.1 cW @Hit | Pop:Bow s24 t.2 d1.4 cW @Hit | Burst:Prism s3.4 n14 t.1 c#FF4B5C @Hit | Burst:Prism s3.4 n14 t.15 c#FFE94A @Hit | Burst:Prism s3.4 n14 t.2 c#3BE477 @Hit | Burst:Prism s3.4 n14 t.25 c#3BA8FF @Hit | Wave s28 t.1 @HitGround | Wave s36 t.3 cA @HitGround | Floor:PrismSigil s27 t.1 d1.8 cS @HitGround",
	},
	Enter = {
		"it gallops down a rainbow",
		"Pop:Bow s18 d1.3 cW @Sky | Fall:Star4 s1.6 n24 cS | Flash s11 t.4 cW | Ring s17 t.4 | Wave s20 t.4 cA | Burst:Prism s1.8 n26 t.4 cS | Floor:PrismSigil s17 t.4 d1.5",
	},
	KnockedOut = {
		"its colours run out, one after another",
		"Fall:Prism s1.4 n8 c#FF4B5C | Fall:Prism s1.4 n8 t.3 c#FFE94A | Fall:Prism s1.4 n8 t.6 c#3BA8FF | Fall:Star4 s1 n12 t.9 c#9AA3B5 | Smoke s2.2 n6 cS @Ground",
	},
	Win = {
		"all the rainbows it knows",
		"Pop:Bow s12 d2 cW @Sky | Pop:Bow s18 t.2 d1.8 cW @Sky | Pop:Bow s25 t.4 d1.6 cW @Sky | Fount:Prism s1.8 n24 | Fount:Star4 s1.8 n28 cS | Wave s18 | Wave s23 t.2 cA | Fall:Star4 s1.4 n32 t.7 d1.2 c#FFE94A",
	},
	StatusShield = {
		"a cut diamond",
		"Dome s9.5 cS | Halo:Prism s2.6 n8 v80 | Trail:PrismSigil s11 n.6 @Ground cA",
	},
	FoodTwist = {
		"a small rainbow burps out",
		"Pop:Bow s6 t.35 cW @Sky d.9 | Burst:Prism s1.2 n16 t.35",
	},
	ComboTwist = {
		"every colour joins the party",
		"Wave s12 t.3 c#FF4B5C | Wave s15 t.4 c#FFE94A | Wave s18 t.5 c#3BA8FF | Pop:Bow s14 t.35 cW d1.1 | Burst:Prism s2 n22 t.5 cS",
	},
}

Lines.Stormleviathan = {
	EggAura = {
		"a lightning eye, not quite shut",
		"Trail:Vortex s8 n.8 v120 @Ground | Halo:Cloud s1.6 n5 v90 c#4A5A8A | Aura:Bolt s1.1 n5 cA",
	},
	EggWobble = { "the eye twitches", "Pop:Eye s6 cA d.5 | Burst:Bolt s1.5 n14 cS | Ring s8" },
	EggHatch = {
		"the eye opens, and the storm inside looks for the door",
		"Pop:Eye s9 cA d.6 | Floor:Vortex s15 v600 d1.1 | Halo:Cloud s2.4 n8 d.8 v460 c#4A5A8A | Pillar s5 t.5 d.3 cW | Flash s14 t.55 cW | Burst:Bolt s2.3 n28 t.55 cA | Burst:Drop s1.7 n26 t.55 cS | Wave s18 t.55",
	},
	Idle = {
		"drizzle and static",
		"Aura:Drop s.8 n5 cS | Aura:Bolt s1.1 n4 cA | Trail:Cloud s2.2 n1.5 @Ground c#4A5A8A",
	},
	Run = {
		"weather warning",
		"Trail:Cloud s2.7 n14 c#4A5A8A | Trail:Bolt s1.8 n20 cA | Trail:Drop s1.4 n24 cS",
	},
	Happy = {
		"a crackling loop, then it drums on a cloud",
		"Halo:Bolt s2 n9 d.9 v600 cA | Pop:Cloud s8 t.2 cS @Ground d.7 | Ring s11 cS | Ring s15 t.2 | Burst:Drop s1.4 n22 t.2 cS",
	},
	EvolveBaby = {
		"a loop, a crackle, a very small thunder",
		"Ring s9 cA | Flash s10 t.25 cW | Burst:Bolt s1.6 n22 t.25 cA | Pop:Splash s9 t.25 cS @Ground | Pop:Cloud s5 t.45 cS @Sky d.9 | Wave s14 t.25",
	},
	EvolveGrown = {
		"it winds itself round a bolt of lightning and climbs",
		"Pillar s4 d1 cW | Halo:Bolt s2.4 n8 d.9 v640 cA | Floor:Vortex s17 v640 d1.1 | Rise:Cloud s2.6 n14 v13 c#5A6A9A | Flash s16 t.9 cW | Ring s20 t.9 | Wave s23 t.9 cA | Pop:Bolt s14 t.9 cA d.6 | Burst:Drop s2 n28 t.9 cS | Burst:Bolt s2.4 n26 t.9",
	},
	EvolveApex = {
		"a wall of cloud splits from top to bottom, and it fills the gap",
		"Glow s36 d1.3 c#070C24 | Fall:Cloud s6 n20 v4 c#3A4874 | Pop:Eye s10 t.5 cA d.7 | Pillar s14 t1 d.5 cW | Flash s30 t1 cW | Pop:Splash s28 t1 cS @Ground | Burst:Cloud s4.4 n24 t1 c#5A6A9A | Ring s24 t1 | Ring s31 t1.12 cA | Wave s38 t1 | Halo:RingThin s4 n9 t1.15 d1.6 v90 cA | Floor:Vortex s30 t1 v260 d2 cS | Burst:Bolt s3.6 n40 t1 cA | Fall:Drop s1.6 n40 t1.2 d1.2 cS",
	},
	ApexAura = {
		"a collar of cloud, drums of thunder, rain on the floor",
		"Trail:BoltSigil s13 n.35 @Ground | Halo:Cloud s2.4 n7 v50 c#5A6A9A | Halo:RingThin s2.6 n5 v90 cA | Aura:Bolt s1.4 n7 cA | Aura:Drop s1 n8 cS",
	},
	PowerBasic = {
		"a tail like a wet cable",
		"Slash s11 n1 cS @Hit | Pop:Splash s8 cS @Hit d.35 | Burst:Bolt s1.7 n16 cA @Hit | Flash s8 cW @Hit | Wave s12 @HitGround",
	},
	UltimateCharge = {
		"the sea goes up, the sky comes down",
		"Rise:Drop s2.2 n40 v14 cS | Fall:Cloud s5 n18 v4 c#3A4874 | Pop:Vortex s22 d1.7 v340 | Floor:Vortex s24 d1.8 v500 cS | Halo:Bolt s2.7 n9 d1.6 v500 cA | Suck:Bolt s2.2 n34 t.4",
	},
	UltimateStrike = {
		"it swallows the arena and spits out the storm",
		"Beam s10 d.9 | Beam s4.4 d.9 cW | Trail:Bolt s3 n34 d.7 cA | Pop:Vortex s26 d1.4 v700 @Hit | Pillar s7 t.2 d.12 cW @HitGround | Pillar s9 t.4 d.12 cA @HitGround | Pillar s15 t.65 d.5 cW @HitGround | Flash s32 t.65 cW @Hit | Pop:Splash s28 t.65 cS @HitGround | Pop:Bolt s22 t.65 cA @Hit d.7 | Wave s30 t.65 @HitGround | Wave s40 t.8 cA @HitGround | Burst:Bolt s4 n44 t.65 cA @Hit | Burst:Drop s3 n40 t.65 cS @Hit",
	},
	Enter = {
		"rain first. Then the reason for it",
		"Fall:Drop s1.4 n34 d.6 cS | Fall:Cloud s4 n10 v8 c#4A5A8A | Pillar s6 t.5 d.3 cW | Flash s14 t.5 cW | Pop:Splash s16 t.5 cS @Ground | Wave s22 t.5 | Floor:BoltSigil s19 t.5 d1.6 cA | Burst:Bolt s2 n24 t.5 cA",
	},
	KnockedOut = {
		"the storm rains itself out",
		"Pop:Cloud s8 d1.7 c#5A6A9A @Sky | Fall:Drop s1.2 n36 d1.4 cS | Floor:RingThin s12 t.4 d1.2 cS | Glow s3 t1.1 d.3 cA",
	},
	Win = {
		"thunder rolls round the whole sky and back",
		"Ring s15 cA | Ring s21 t.15 | Ring s27 t.3 cS | Pillar s5 d.2 cW @LeftHand | Pillar s5 t.25 d.2 cW @RightHand | Halo:RingThin s3.4 n9 d2 v120 cA | Fount:Bolt s2.2 n30 cA | Fount:Drop s1.8 n36 cS | Wave s24 t.3",
	},
	StatusShield = {
		"the eye of the storm: calm in here",
		"Dome s9.5 | Halo:Cloud s3 n8 v160 c#5A6A9A | Halo:Bolt s1.8 n5 v300 cA",
	},
	FoodTwist = {
		"a small thunder rolls in its belly",
		"Ring s8 t.3 cA | Burst:Bolt s1.5 n14 t.3 cA | Pop:Cloud s4 t.35 cS @Mouth d.7",
	},
	ComboTwist = {
		"the storm joins in on drums",
		"Halo:RingThin s2.7 n7 t.2 d1.2 v240 cA | Pillar s5 t.5 d.2 cW | Burst:Drop s1.9 n26 t.5 cS",
	},
}

Lines.FirstLight = {
	EggAura = {
		"it throws no shadow; everything else does",
		"Aura:Glow s4.6 n4 cS | Halo:Star4 s1.1 n6 v50 | Trail:SunSigil s8 n.5 @Ground",
	},
	EggWobble = {
		"for a moment it is morning",
		"Glow s15 d.6 | Pop:Corona s9 d.7 cS | Burst:Star4 s1.2 n16 cA",
	},
	EggHatch = {
		"silence. One white flash. Something is there that was not",
		"Suck:Star4 s1.4 n34 cW | Pop:Glow s3 t.3 d.45 cW | Flash s26 t.75 cW | Pop:Corona s18 t.75 d1.2 | Ring s22 t.75 cS | Burst:Star4 s2.2 n34 t.75 | Wave s22 t.75 cA | Floor:SunSigil s16 t.75 d1.6",
	},
	Idle = {
		"motes of light, worlds the size of marbles",
		"Aura:Star4 s1.1 n8 | Halo:Planet s1 n3 v50 cA | Aura:Glow s2.4 n2 cS",
	},
	Run = {
		"a trail of small mornings",
		"Trail:Glow s3.2 n20 | Trail:Star4 s1.7 n28 cS | Trail:Corona s2.6 n7 cA",
	},
	Happy = {
		"it laughs, a star is born",
		"Suck:Star4 s1.1 n18 cS | Flash s10 t.35 cW | Pop:Star4 s10 t.35 d.8 cA @Sky | Burst:Star4 s1.7 n28 t.35 | Ring s13 t.35 cS",
	},
	EvolveBaby = {
		"it circles its own shell like a moon",
		"Halo:Star4 s2.4 n1 d1 v500 | Ring s10 cS | Flash s13 t.6 cW | Pop:Corona s13 t.6 d1 | Burst:Star4 s1.7 n28 t.6 cS | Wave s16 t.6 cA | Halo:Planet s1.5 n4 t.7 d1.1 cA",
	},
	EvolveGrown = {
		"it lifts a small sun in both hands and puts it in its chest",
		"Pop:Corona s8 d.8 @Sky | Pop:Glow s5 d.8 cS @Sky | Suck:Star4 s1.6 n32 t.4 cS | Pillar s6 t.7 d.9 cS | Flash s18 t.9 cW | Pop:Corona s18 t.9 d1.1 | Burst:Feather s2.4 n28 t.9 cS | Ring s22 t.9 cA | Wave s24 t.9 | Floor:SunSigil s19 t.9 d1.7",
	},
	EvolveApex = {
		"everything goes to one point. Nothing. Then the universe",
		"Glow s44 d1.4 c#04040A | Suck:Star4 s2 n50 cW | Suck:Planet s2 n14 t.3 cA | Pop:Star4 s4 t.8 d.5 cW | Flash s40 t1.3 cW | Pop:Galaxy s30 t1.35 d2 v50 cA | Pop:Corona s24 t1.35 d1.8 | Ring s30 t1.3 cS | Ring s38 t1.45 | Wave s40 t1.3 | Wave s30 t1.45 cA | Halo:Planet s3 n8 t1.4 d1.8 v60 cS | Burst:Star4 s3.4 n50 t1.3 cS | Burst:Feather s3.4 n30 t1.4 cS | Floor:SunSigil s30 t1.35 d2.1 | Fall:Star4 s1.8 n40 t1.7 d1.2",
	},
	ApexAura = {
		"a halo with no face, worlds in orbit, dawn at its feet",
		"Trail:SunSigil s13 n.35 @Ground | Trail:Corona s6 n.7 @Sky cS | Halo:Planet s1.7 n6 v40 cA | Aura:Feather s1.3 n4 cS | Aura:Star4 s1.3 n8 | Aura:Glow s4 n2",
	},
	PowerBasic = {
		"it touches the foe with one finger of light",
		"Pop:Star4 s9 cS @Hit d.4 | Ring s9 @Hit | Ring s13 t.1 cA @Hit | Burst:Star4 s1.4 n20 @Hit | Flash s9 cW @Hit",
	},
	UltimateCharge = {
		"it closes its hands, and there is no light anywhere else",
		"Glow s44 d1.8 c#04040A | Suck:Star4 s2.2 n50 cW | Pop:Glow s5 d1.7 cS | Pop:SunSigil s14 t.4 d1.4 v60 | Halo:Planet s2.4 n8 d1.7 v240 cA | Halo:Feather s3 n6 t.3 d1.4 v40 cS",
	},
	UltimateStrike = {
		"let there be",
		"Pop:Star4 s5 d.4 cW @Hit | Flash s46 t.4 cW @Hit | Pillar s16 t.4 d1 cS @HitGround | Pop:Corona s32 t.42 d1.6 @Hit | Pop:Galaxy s26 t.5 d1.6 v80 cA @Hit | Ring s36 t.4 cS @Hit | Ring s44 t.55 @Hit | Wave s34 t.4 @HitGround | Wave s44 t.55 cA @HitGround | Burst:Star4 s4 n50 t.4 cS @Hit | Halo:Planet s3.4 n8 t.6 d1.3 v120 @Hit | Burst:Feather s3.4 n30 t.5 cS @Hit | Floor:SunSigil s32 t.45 d1.8 @HitGround | Fall:Star4 s1.9 n40 t1.1 cS @Hit",
	},
	Enter = {
		"a line of light opens like a door",
		"Pillar s1.4 d.5 cW | Pillar s9 t.45 d1 cS | Flash s16 t.45 cW | Pop:Corona s17 t.5 d1.2 | Wave s22 t.45 cA | Floor:SunSigil s19 t.45 d1.6 | Fall:Feather s1.8 n24 t.5 d.9 cS | Halo:Planet s1.8 n6 t.5 d1.2 cA",
	},
	KnockedOut = {
		"sunset",
		"Glow s14 d.6 c#FF9A4A | Glow s12 t.5 d.6 c#D94A6A | Glow s14 t1 d.8 c#1A1440 | Fall:Star4 s1.4 n24 t.4 d1.2 | Fall:Feather s1.6 n10 t.4 cS",
	},
	Win = {
		"sunrise over everybody",
		"Pop:Corona s22 d2 | Pop:SunSigil s14 d2 v30 cS | Pillar s7 d1.4 cS | Halo:Planet s2.6 n8 d2 v60 cA | Fount:Star4 s2.2 n38 cS | Fall:Feather s1.7 n32 t.5 d1.3 cS | Wave s22 | Wave s29 t.3 cA",
	},
	StatusShield = {
		"a sphere of first morning",
		"Dome s9.5 cS | Halo:Feather s2.6 n6 v40 cS | Trail:SunSigil s11 n.6 @Ground | Halo:Star4 s1.7 n5",
	},
	FoodTwist = {
		"for one second it glows like a window",
		"Pop:Corona s8 t.3 d.8 | Halo:Planet s1.3 n4 t.3 d1 v240 cA | Burst:Star4 s1.3 n16 t.35 cS",
	},
	ComboTwist = {
		"a small universe comes to dinner",
		"Pop:Galaxy s14 t.25 d1.2 v120 cA | Halo:Planet s2 n7 t.3 d1.2 v160 cS | Flash s11 t.5 cW",
	},
}

return Lines
