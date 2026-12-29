# 002 Nebula Bloom: complete creature file

Common, Water. A jellyfish that is really a flower: a bubble with a face that grows into a giant open bloom.
Egg: Tide Pearl. Baby: Glimmerbell. Grown: Lumibell. Apex: Nebula Bloom.
The master design is your jellyfish reference (it is not in the project folder, so the looks here come from docs/DESIGN_BOOK.md; if your picture differs, the picture wins).

**Contents:** 1 Skeleton, 2 Stages, 3 Everyday animations, 4 Evolution, 5 Powers, 6 Food, combos and status effects, 7 How to make the images, 8 Normal look, 9 All 15 mutations at all 4 stages, 10 Build notes, 11 Built VFX.

Names of all its pictures, models and clips: [RESOURCES.md](RESOURCES.md).

## 1. Skeleton
**Creature: `Master_Flyer`, 18 bones. Names approved by you on 2026-12-29 and now locked:** never rename or add bones. 010 Constellation Oracle and 011 Eventide Sovereign will use it too. It has the same number of bones as the dragon's rig and shares ten bone names with it.

```
RootBone                 whole body: hovering, dives, spins
└ HipBone                under the bell: the tendrils hang from here
  ├ SpineBone            lower bell and frill, holds the heart pearl
  │ ├ HeadBone           upper bell, face and flower bud
  │ │ └ JawBone          mouth: chew, gulp, shout
  │ ├ LeftWing1     └ LeftWing2       left side of the frill, later the left petals
  │ └ RightWing1    └ RightWing2      right side of the frill, later the right petals
  ├ LeftArm         └ LeftHand        front left tendril
  ├ RightArm        └ RightHand       front right tendril
  ├ LeftLeg         └ LeftFoot        back left tendril
  ├ RightLeg        └ RightFoot       back right tendril
  └ TailBone                          middle tendril
```

| Stage | Bones it really uses |
|---|---|
| Baby, 3 tendrils | both arms and the tail; frill bones move the soft rim; leg bones are there but move nothing |
| Grown, 5 tendrils | all 18 |
| Apex, 5 ribbons and 6 petals | all 18; three petals follow each side's Wing1, their tips follow Wing2 |

**How it squishes:** Roblox animations move and turn bones but do not scale them. The jelly pulse is made by moving HeadBone down toward HipBone while the wing bones swing out (flat and wide), then up while they swing in (tall and thin).
**Egg: `Master_Egg`:** RootBone (scalloped base, floor) and ShellBone (shell, bubble ring, bud).
**Attachments:** GroundAttachment, ChestAttachment (heart pearl and aura), MouthAttachment, LeftHandAttachment and RightHandAttachment (tips of the front tendrils). The egg has Ground and Chest only.
**Mutation parts never add bones.** Crowns and hats follow HeadBone, frill blades and petal pieces follow Wing2, lower-bell pieces follow SpineBone, tendril tips follow Hand, Foot and TailBone. Floating parts (moons, drones, coins, shards) are separate small meshes moved by script.

## 2. Stages
| Stage | Model | Levels | Height | Shape | Character | Triangles |
|---|---|---|---|---|---|---|
| 1 Egg, Tide Pearl | Egg | before hatching | 3 | pearl egg in a scalloped shell, ring of bubbles, closed pink bud on top | sleepy, blows bubbles | under 1,500 |
| 2 Baby, Glimmerbell | Stage1 | 1-4 | 2.5 | round bell, two huge eyes, three stubby tendrils, tiny bud | curious, bumps into everything | under 4,500 |
| 3 Grown, Lumibell | Stage2 | 5-8 | 4 | tall bell, big wavy frill, five tendrils, half-open bud | a show-off dancer | under 4,500 |
| 4 Apex, Nebula Bloom | Stage3 | 9-10 | 5.5 | double bell opened into six petals, five long ribbons, full flower crown | calm, graceful, unstoppable | up to about 10,000 |

Heights are in studs and are my suggestion.
**Normal colours:** water blue #2E9BFF, light aqua #A8ECFF, pearl #F3FBFF, petal pink #FF8AD0, deep sea #0B2A6B.
**Common rule kept:** the normal look has one simple feature (the flower) and at most two glow spots: the heart pearl and, on the Apex, the bud. The wild effects belong to the mutations.

## 3. Everyday animations (30 frames per second)
It never touches the floor. The bell leads, the frill follows 3 frames later, the tendrils 6, the tips 9, so everything flows like water.

| Clip | Frames | Bones that carry it | Baby | Grown | Apex | Effect |
|---|---|---|---|---|---|---|
| Idle | 60 loop | Head down and up, Wing1 out and in, tendrils trail | bobs, tilts, blinks one eye at a time | slow pulse, one tendril curls like a hand on a hip | petals breathe, ribbons draw slow curves | one bubble rises every 2 seconds |
| Walk | 30 loop | one pulse per loop, Root rises 8 and sinks 22 | hops through the air, overshoots, wobbles | glides, frill rolls like a wave | drifts without effort, body level | water ring on the floor under each pulse |
| Run | 20 loop | Root leans forward, Wing2 snaps shut, tendrils straight back | tumbles head over tendrils | shoots like a squid, bell first | petals fold to an arrow, one great beat | jet of bubbles and a blue streak |
| Happy | 45 loop | Root spin, Wing1 and Wing2 wide, arms up | bounces off the floor like a ball | twirl, frill flares flat | all petals ripple in a wave | bubbles pop into pink petals |
| Eat | 50 | arms bring food 1-12, Jaw chews 13-38, gulp 39-50 | stuffs it in with all three tendrils | tosses it up and catches it in the bell | a ribbon lifts it to its mouth, one bite | the food's own effect at frame 39 |
| Egg idle | 40 loop | ShellBone tilt | | | | bubble ring turns, pearl light slides over the shell |
| Egg wobble | 24 | ShellBone, RootBone hop | | | | a bubble grows out of the bud and pops |
| Egg hatch | 30, `TriggerVFX` at 18 | ShellBone | | | | shell swells like a bubble and pops into spray |

**Battle clips (24 frames each):**

| Clip | Motion | Marker |
|---|---|---|
| Ability_Free | bell pulls back 1-6, bonks forward 7-11, wobbles to rest 12-24 | `TriggerVFX` at 7 |
| Ability_Melee | both arm tendrils wind up behind 1-7, whip across 8-12, follow through 13-24 | at 8 |
| Ability_Ranged | bell swells and tips back 1-9, squeezes and fires from the mouth 10-14, is pushed back 15-24 | at 10 |
| Ability_AoE | rises with the frill closed 1-10, drops and flings it open 11-15, settles 16-24 | at 11 |

## 4. Evolution
| Change | Animation | Effect |
|---|---|---|
| Egg to Baby (60 frames) | bobs three times, each deeper 1-18; the shell stretches thin like a bubble 19-29; pops at 30; the baby drops, squishes flat, springs up too high and floats down upside down | spray hangs in the air as round drops, each showing a tiny upside-down baby; then they fall as rain |
| Baby to Grown (75) | chases its own bubbles in a circle 1-20; a waterspout closes round it 21-29; swap at 30 while fully white; it spins out and the frill opens with a snap that bounces twice | waterspout, a ring wave rolls across the floor, pink petals ride on it |
| Grown to Apex (90) | folds into a tight bud and rises 1-20; hangs in silence 21-29; swap at 30 in the flash; the petals open left, right, then the tips, 31-60; the ribbons fall and uncurl last 61-90 | a pillar of water stands up and freezes in the air, each petal opens with a soft boom and a ring of mist, a lotus of light is drawn on the floor |

A mutation keeps these moves and swaps in its own material, colours and gain effect.

## 5. Powers
| Power | Stats | Clip | What happens |
|---|---|---|---|
| Bonk (basic) | 30, no cooldown | Ability_Free | headbutts with the bell like a rubber ball; round splash, one pink petal |
| Splash Shot (element 1) | 100, 8 s | Ability_Ranged | the bell fills like a water balloon and fires a spinning ball of water with a comet tail; it bursts in a crown splash and a ring of drops (`Orb_Comet`) |
| Tidal Rest (element 2, level 5) | heals, 15 s | Ability_AoE | the frill opens, a ring of water rises round it, a lotus opens under it and light climbs its tendrils to the heart pearl (`Aegis_Halo`) |
| Food and combo powers | from the food | Free, Melee, Ranged or AoE | use the Water colours #2E9BFF and #A8ECFF, or its mutation's |
| Ultimate move | clip only, no power uses it yet | Ability_Ultimate 36f | rises and closes 1-12, the arena light turns blue 13-18, all petals burst open 19-24, a giant wave in the shape of a flower rolls outward 25-36 |

Strong against Fire and Magma. Weak to Nature and Electric. Snowstorm helps it, Heatwave hurts it.

## 6. Food, combos and status effects
**Locked for this creature (you decided to keep it, 2026-12-29):** it is Common, and the game lets only Legendary, Mythic and Secret creatures eat legendary food (`Config.Feed.LegendaryRarities`). So it cannot eat foods 11 to 15, gain their mutations, or make Cosmic Diner, Starfall or Big Bang. They are written below for reference only.

**What it does with each food. The effect fires on the swallow, frame 39 of Eat.**

| # | Food | Power | Eating animation | Swallow effect |
|---|---|---|---|---|
| 1 | Bread Crumb | Crumb Toss | sucks the crumbs up one by one like a vacuum, chases the last one | crumbs float up inside the bell and pop out as golden bubbles |
| 2 | Taco | Shell Up | bites, the filling falls out, catches every piece with a different tendril | a taco-shaped shell of light snaps shut round it, then opens |
| 3 | Banana | Slip Kick | peels it with great care, eats the peel, looks at the banana | slides sideways through the air; yellow swoosh and three wobbling after-images |
| 4 | Noodles | Slurp | mixes them up with its own tendrils and slurps one of those | a noodle spiral winds round it and it unwinds like a spinning top |
| 5 | Ice Cream | Frost Jab | sits on top of the cone, exactly like a second scoop | brain freeze: bell turns white from the top, eyes cross, one snowflake pops |
| 6 | Hot Sauce | Pepper Burst | drinks it all at once, smiles, stops smiling | goes red from the bottom up like a thermometer; steam whistles from the frill; it boils inside |
| 7 | Sushi | Blade Roll | holds two tendrils like chopsticks, misses twice, then stabs it | two clean slash arcs cross; a leaf falls in two halves |
| 8 | Pizza | Cheese Wall | pulls the slice away and the cheese keeps stretching | melted cheese hangs from the frill, sets into a golden curtain and drops |
| 9 | Energy Soda | Sugar Rush | shakes the can first, opens it, is hit in the face | fizz races round inside, it shakes into four blurred copies, speed lines |
| 10 | Dragon Fruit | Dragon Breath | hugs it, thinks it is another jellyfish, eats it anyway, looks sorry | burps a pink flame shaped like a small dragon that flies once round it |
| 11 | Golden Burger | Golden Age | opens the bell wide and lowers itself over it like a dish cover | golden rays burst through the skin; tiny golden seahorses swim out |
| 12 | Star Candy | Supernova | sucks it, it shines through one cheek, then the other | the light goes to its middle, a silent white flash shows its outline |
| 13 | Moon Cheese | Eclipse | nibbles it from full moon to half moon to crescent | the bell goes dark, a thin bright crescent slides across it |
| 14 | Nebula Smoothie | Nebula Veil | drinks through one tendril like a straw | violet and pink clouds bloom inside the bell and pour out under the frill |
| 15 | Black Hole Donut | Event Horizon | puts it on like a ring, and the ring eats back | it is pulled through the hole and comes out of the other side; a ring of light snaps shut |

Lucky Taco (from the pack, no power): four-leaf clovers spin out of the bell and one sticks to its forehead.

**Combo unlock (45 frames): the foods circle its bell 1-14, collide at 15, it closes tight and rises 16-30, then opens with the effect 31-45.**

| Combo | Foods | What it does | Effect |
|---|---|---|---|
| Street Feast | Taco, Noodles | juggles plates on all its tendrils | a night-market of lanterns lights up round it, steam, plates land in a ring |
| Sweet Slip | Banana, Ice Cream | slides down a frozen banana and spins off the end | curved ice slide with a yellow stripe, ends in a splash of sprinkles |
| Snack Box | Bread Crumb, Taco, Banana | jumps into a lunch box, the lid shuts, bursts out | confetti of snacks, a golden healing glow |
| Spicy Taco | Taco, Hot Sauce | wears the burning shell as a hat and throws it | a flaming shell flies in a wide curve and leaves a red arc |
| Fire Roll | Hot Sauce, Sushi | wraps itself in seaweed and rolls | a burning wheel with a black rim leaves a line of fire |
| Party Night | Pizza, Energy Soda | the bell becomes a mirror ball and it dances | coloured light spots sweep the floor, confetti on each beat |
| Tropical Inferno | Banana, Dragon Fruit | hula with its frill, then a stamp | a palm tree of fire grows, drops burning coconuts |
| Cosmic Diner (locked) | Golden Burger, Moon Cheese | is lifted by a flying diner and drives it | neon saucer, a beam of light, a burger the size of a car lands |
| Starfall (locked) | Star Candy, Black Hole Donut | opens like a net and catches falling stars | stars fall in bent lines into a dark ring, then shoot back up |
| Big Bang (locked) | all five legendary foods | five lights sink into it, it closes, total silence | white screen, a new sky of stars, it opens as a flower of light in the middle |

**Status effects (animation of the body, then the effect):**

| Status | Body | Effect |
|---|---|---|
| Burn | hops from tendril to tendril, blows on the rim | small flames on the frill, steam where they touch the wet skin |
| Stun | goes limp and sags like a wet cloth, eyes roll | three starfish circle the bud |
| Shield | closes the frill round itself like a tulip | a clear pearl with a shine that slides over it; it cracks as it ends |
| Heal | the bell lifts, light climbs the tendrils | green-blue bubbles rise and pop into small plus signs |
| Boost | pulses at double speed, tendrils snap | blue arrows of water rise round it, heart pearl burns brighter |
| Cleanse | spins like a wet dog | a ring of clean water flies off and the flames go out |

## 7. How to make the images
Every prompt is complete: paste one, get one image.
1. **Normal look first (section 8).** For the Egg, Baby, Grown and Apex attach your jellyfish reference as image 1.
2. Fix one thing per message, for example: "Make the petals twice as large. Keep everything else identical."
3. **Then the mutations (section 9).** Attach your finished normal picture of the same stage as image 1. This keeps it the same creature in all 15.
4. When you love one, paste this in the same chat to get the picture I build from:

> Show exactly this creature again as a model sheet for a 3D artist: front three-quarter view, relaxed floating pose, bell upright, frill or petals half open, every tendril hanging separately and not touching the others. Keep every shape, ornament, colour and surface pattern identical. Show only the solid creature with empty space around it: no detached pieces, particles, beams, smoke or floor effects. Even neutral studio light, plain mid-grey background.

(For an egg, replace the pose words with "upright on a plain floor".)

## 8. Normal look

**Egg: Tide Pearl**
> Design a creature egg for a video game, the egg of the jellyfish in image 1. Use the colours of image 1, moved toward water blue, aqua and pearl. The shell is a big glossy pearl, pale blue at the top and deep blue at the bottom, with a soft rainbow shine and slow waves of light under the surface, like sunlight in a pool. It sits in an open scalloped seashell with thick rounded ridges and a pink inside. A ring of fat clear bubbles floats round the middle on a tilt. On top is a closed pink flower bud with two small wet leaves. The round shadow of a baby jellyfish with two big shut eyes shows through the shell. One glowing pearl of light in the middle is the brightest point. Small puddle under it with ripples. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, deep sea blue background.

*Animation and VFX:* The shadow breathes, and each breath pushes a bubble out of the bud. The bubble grows too big, wobbles and pops, and the shadow jumps. Light waves run down the shell like water down a window.

**Baby: Glimmerbell**
> Redesign the jellyfish in image 1 as a baby pet for a video game. Cute and funny. The body is one round squashy bell, like a water balloon, clear aqua at the rim and strong blue on top, with a thick white shine. Two huge dark blue eyes with big highlights, set low and wide, and a tiny open smile. Pink blush spots. Exactly three short, fat tendrils with round ends. A tiny closed pink flower bud with one leaf stands on its head like a hat. It has just blown a bubble bigger than itself, has got its face stuck in it and looks amazed. Water drops fly round it. One glowing pearl in its middle is the brightest point. Eye-level three-quarter view, whole body in frame, floating just above the floor, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, deep sea blue background.

*Animation and VFX:* It pulls, the bubble stretches, pops, and it is thrown backward and bounces three times, lower each time. It shakes itself and the bud flops over one eye. Drops land in small rings.

**Grown: Lumibell**
> Redesign the jellyfish in image 1 as the young, stronger form of a pet for a video game. Cocky and dangerous. The bell is tall and smooth, deep blue at the crown to clear aqua at the rim, with bold lighter stripes like petals about to open. A wide, thick, wavy frill runs round the rim like a dancer's skirt, aqua with a bright pink edge, thrown out by a fast spin. Exactly five long tendrils, thick at the top, two at the front raised like a fighter's hands with water curling round them. Sharp confident eyes with a pink line above them and a crooked smile. The flower bud on its head is half open. One glowing pearl in its middle is the brightest point. A ring of water whips round it. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, deep sea blue background.

*Animation and VFX:* It spins on the spot, the frill flies out flat, and a thin ring of water cuts outward and falls as rain. It stops dead, the tendrils wrap round it and unwrap again, and it flicks one drop off a tip as if it were nothing.

**Apex: Nebula Bloom**
> Redesign the jellyfish in image 1 as the key art of a final boss pet for a video game. Huge, beautiful and overwhelming. The body is a flower-shaped double bell. The upper bell has opened into six giant thick petals, deep sea blue at the heart, bright aqua in the middle and hot pink at the curled tips, wider than the creature is tall. Under them hangs a second, smaller bell like a glass lantern, with a calm proud face: large glowing eyes with long pink markings. Exactly five very long ribbon tendrils, aqua to pink, sweep through the whole picture in big curves. A full pink flower stands on its head like a crown. Only two things glow: a large pearl in its middle, the brightest point, and the centre of the crown flower. A flower-shaped wave of real water rises from the floor all round it and drops hang in the air. Low camera looking up, three-quarter view, whole body and all petals in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua and pink rim light, deep sea blue background.

*Animation and VFX:* The petals close until it is a tall bud, and the water round it goes flat as glass. The pearl beats once. The petals open, left, right, then the tips, and the wave rises with them, stands still for a beat as a perfect flower of water, and falls. The ribbons arrive last.

## 9. Mutations
The creature gets the mutation from its first serving of the food (the first ten can also come from a lucky roll). It keeps the mutation and the power, and the mutation grows with it. Each one has a shared set of moves, colours and a gain moment, and then its own look and its own animation at every stage.


| # | Mutation | Food | Power from that food | Idea |
|---|---|---|---|---|
| 1 | Overgrown | Bread Crumb | Crumb Toss | A drowned garden: a water lily that ate a whole swamp and kept growing. |
| 2 | Gilded | Taco | Shell Up | A sunken treasure: a queen's jewel that came alive at the bottom of the sea. |
| 3 | Toxic | Banana | Slip Kick | A chemical spill with eyes: a bag of glowing poison that keeps springing leaks. |
| 4 | Ancient | Noodles | Slurp | A lost temple of the sea, with something still praying inside it. |
| 5 | Frozen | Ice Cream | Frost Jab | A chandelier of ice: beautiful, silent, and sharp on every edge. |
| 6 | Mecha | Hot Sauce | Pepper Burst | A deep-sea war drone: half submarine, half flying saucer, all weapons. |
| 7 | Voidtouched | Sushi | Blade Roll | It looks like a jellyfish. The jellyfish is only the lure. The thing holding the lure is behind it. |
| 8 | Cosmic | Pizza | Cheese Wall | A baby universe in a bubble, still deciding where to put the planets. |
| 9 | Prismatic | Energy Soda | Sugar Rush | Light trapped in a crystal bell, bouncing faster and faster until it escapes. |
| 10 | Celestial | Dragon Fruit | Dragon Breath | A lantern from heaven that came down to look for someone. |
| 11 | Genesis | Golden Burger (legendary, locked) | Golden Age | The first drop of life: everything that will ever live is swimming inside it. |
| 12 | Supernova | Star Candy (legendary, locked) | Supernova | A star that has one second left, and is enjoying it. |
| 13 | Eclipse | Moon Cheese (legendary, locked) | Eclipse | The moon's own flower: it opens only when the sun goes out. |
| 14 | Nebula | Nebula Smoothie (legendary, locked) | Nebula Veil | A dancer made of smoke and silk. This is the form its name was waiting for. |
| 15 | Singularity | Black Hole Donut (legendary, locked) | Event Horizon | A hole in the world with a rim of light and a very small smile. |

### 9.1 Overgrown (Bread Crumb)
**A drowned garden: a water lily that ate a whole swamp and kept growing.**

**Colours:** moss #5F9B3A, bark #5A3B22, sap glow #C8FF4A, lotus pink #FF7FB6.

**Everyday moves:** Idle: the bell breathes and lily pads on it open and close. Walk: it hovers on a floating lily pad that sprouts under it and sinks behind. Run: the tendrils become whipping roots that pull it along. Eat: vines wrap the food, squeeze, and a berry pops out on top of its head.

**Moment it gains the mutation (30 frames):** Roots shoot up from the floor and knot into a ball round it (1-12), the ball swells and glows lime (13-18), then a giant lotus opens and it is sitting inside (19-30).

**Its powers:** Splash Shot becomes a spinning seed pod that bursts into thorn vines where it lands. Crumb Toss and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its scalloped base, bubble ring and flower bud on top, and change the rest as described. The pearl shell is wrapped in thick mossy roots that have cracked it, with lime sap glowing deep in every crack. The scalloped base has become a ring of giant lily pads holding a small puddle with two tadpoles in it. The bubble ring is now a hoop of twisted vine hung with dewdrops. The bud on top is a fat pink lotus, half open, with a golden-green seed blazing in the middle, the brightest point. One curly root tendril has poked out of a crack and is feeling the ground. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong bright lime rim light, dark forest green background.

*Animation and VFX:* The root tendril pats the floor, touches something and whips back inside. With every beat of the seed a new leaf uncurls and a dewdrop falls into the puddle with a ring. Hatch: the lotus opens, the roots let go all at once and the baby is flung up on a spring of vine.

**Baby**
> Redesign the baby jellyfish in image 1. Keep its round bell, two huge eyes, small mouth, three short tendrils and flower bud on top, and change the rest as described. Cute and funny. The bell is a soft round moss dome with a lily pad on top like a hat, and a real frog is sitting on the hat. The skin under the moss is glassy green, and lime light shows through the belly. The three tendrils are stubby roots with tiny leaves at the ends. Freckles of yellow pollen cover the cheeks. A small mushroom is growing out of one tendril and it is holding it up, very proud. The seed in its middle is the brightest point. Eye-level three-quarter view, whole body in frame, floating just above the floor, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong bright lime rim light, dark forest green background.

*Animation and VFX:* The frog jumps off, it panics, spins to look for it, and the frog lands back on its head. When it is happy, daisies pop out all over the bell one by one, then all blow off together in a puff of pollen.

**Grown**
> Redesign the young jellyfish in image 1. Keep its tall bell, face, frill and five tendrils, and change the rest as described. Cocky and dangerous. The bell is taller and plated with overlapping bark scales, lime sap burning in the gaps. The frill is a ruff of torn banana leaves with blazing veins. The five tendrils are thorned vines as thick as rope, two of them coiled back ready to whip. A row of orange shelf mushrooms climbs one side like shoulder armour. Its eyes are narrow and bright green under a heavy brow of moss. The seed sits in a cage of roots in its middle, the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong bright lime rim light, dark forest green background.

*Animation and VFX:* It cracks two vines like whips and thorns stick in the floor, then sprout into small ferns and wilt. Spores drift out of the mushrooms each time it breathes out.

**Apex**
> Redesign the jellyfish in image 1 as the key art of a final boss pet. Keep it readable as the same flower-shaped jellyfish with six petals, a face and five long tendrils, and change the rest as described. Huge and overwhelming. The flower-shaped double bell is one colossal lotus of six petals, each as long as its body, deep pink at the tips and lime at the root, with bark ribs running through them. The lower bell is an upturned swamp island with moss, waterfalls and hanging moss curtains. The five tendrils are huge living roots that end in snapping flytrap jaws. A small twisted tree has grown out of the crown bud, hung with glowing lantern fruit. Vines explode from the floor in a spiral around it and fireflies fill the air. The core in its middle lights the body around it. Low camera looking up, three-quarter view, whole body and all petals in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong bright lime rim light, dark forest green background.

*Animation and VFX:* The petals close, everything goes quiet, a heartbeat of lime runs down the roots, then the petals slam open and a wave of water lilies races across the floor. The flytraps snap at passing fireflies on their own, half a second apart.


### 9.2 Gilded (Taco)
**A sunken treasure: a queen's jewel that came alive at the bottom of the sea.**

**Colours:** molten gold #FFC428, white-hot #FFF3B0, ruby #D4123C, pearl #FFF1E0.

**Everyday moves:** Idle: gold runs down the tendrils in slow drops that never fall. Walk: coins appear under it like stepping stones and flip away. Run: it dives through a stream of coins. Eat: the food turns to solid gold, it bites it to test it is real, then swallows it whole.

**Moment it gains the mutation (30 frames):** A gold drop lands on its head and runs down (1-12), it freezes as a statue with a hard glint (13-18), then the statue cracks and the polished creature bursts out with a ring of coins (19-30).

**Its powers:** Splash Shot becomes a heavy gold bubble that rings like a bell and splits into coins. Shell Up and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its scalloped base, bubble ring and flower bud on top, and change the rest as described. The shell is a mirror-polished golden treasure egg, engraved with waves, and its lower third is melting into a glowing pool. The scalloped base is a real golden clam, open, piled with coins and pearls. The bubble ring is a necklace of huge white pearls spinning round the egg. The bud on top is a cut ruby in a crown setting, the brightest point, throwing red light on the gold. A golden tendril has slipped out of the clam and is stealing a coin. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep crimson black background.

*Animation and VFX:* The tendril drags the coin in, the clam snaps shut like a purse, and a satisfied glint runs round the shell. Hatch: the clam opens wide, a fountain of coins shoots up and the baby comes down on top of the pile.

**Baby**
> Redesign the baby jellyfish in image 1. Keep its round bell, two huge eyes, small mouth, three short tendrils and flower bud on top, and change the rest as described. Cute and funny. The bell is smooth shiny gold, like a chocolate coin with the foil still on, a corner of the foil peeling. A pearl necklace far too long for it is wrapped round it three times. The three tendrils drip gold like honey. Its cheeks are full because it is hiding coins in its mouth, and one is sticking out. A tiny tilted crown sits on the bud. Its eyes are big ambers looking sideways, guilty. The ruby in its middle is the brightest point. Eye-level three-quarter view, whole body in frame, floating just above the floor, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep crimson black background.

*Animation and VFX:* It hiccups and a coin shoots out, rolls away, and it chases it in a circle. It trips on the necklace, lands on its own reflection in the gold puddle and stops to admire itself.

**Grown**
> Redesign the young jellyfish in image 1. Keep its tall bell, face, frill and five tendrils, and change the rest as described. Cocky and dangerous. The bell is engraved gold plate in overlapping fans like scallop shells, with molten gold glowing between them. The frill is a skirt of thin golden blades with white-hot edges. The five tendrils are heavy gold chains, each ending in a different treasure: a hook, a key, a ruby, a dagger, a bell. Strings of pearls swing across the front. A sharp crown has grown out of the bud. One eye is behind a ruby monocle. The ruby in its middle is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep crimson black background.

*Animation and VFX:* It spins and the blade skirt fans out with a rising ring of metal notes, then snaps shut with a flash. It twirls the key on its chain, catches it without looking, and coins hop off the floor.

**Apex**
> Redesign the jellyfish in image 1 as the key art of a final boss pet. Keep it readable as the same flower-shaped jellyfish with six petals, a face and five long tendrils, and change the rest as described. Huge and overwhelming. The flower-shaped double bell is six giant petals of liquid mirror gold, their edges white-hot and still dripping, opened like a throne. The lower bell is a jewelled chandelier with hundreds of hanging pearls. The five tendrils are long crimson silk ribbons weighted with golden anchors. A towering crown floats above the bud and holds a blazing ruby the size of its head. Behind it the front of a sunken golden ship rises out of a pool of molten gold, and rings of coins spiral up around everything. The core in its middle lights the body around it. Low camera looking up, three-quarter view, whole body and all petals in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep crimson black background.

*Animation and VFX:* It lifts its chin, the pool climbs behind it and freezes into a golden wave with its own face carved in it, holds for a beat, then crashes back into liquid. Ruby light sweeps the ground like a lighthouse, and every pearl flashes as it passes.


### 9.3 Toxic (Banana)
**A chemical spill with eyes: a bag of glowing poison that keeps springing leaks.**

**Colours:** acid green #A6FF1F, poison yellow #F4FF3A, gas purple #8A3FD1, tar black #15101C.

**Everyday moves:** Idle: bubbles rise through the body and burst at the top with a burp. Walk: it bounces, and each bounce leaves a sticky splat. Run: it lets out gas and flies like a loose balloon. Eat: the food can be seen inside, fizzing away to bones or a stick.

**Moment it gains the mutation (30 frames):** It turns green in the face and swells (1-12), shakes at double size with the skin going see-through (13-18), then bursts into goo that crawls back together (19-30).

**Its powers:** Splash Shot becomes a wobbling slime ball that sticks, swells and pops into purple gas. Slip Kick and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its scalloped base, bubble ring and flower bud on top, and change the rest as described. The shell is a thick see-through sack of neon green slime, bulging where it leans. Inside floats a tiny skeleton jellyfish with glowing eyes. The scalloped base is a rusty black drum lid, eaten through with holes and leaking. The bubble ring is purple gas bubbles with little skull-shaped highlights. The bud on top is a swollen yellow pustule about to pop, the brightest point. Slime drips off the edge and burns smoking holes in the floor. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong purple rim light, dark violet black background.

*Animation and VFX:* The skeleton knocks from inside and the slime bulges into the shape of a face, then sinks back. Hatch: the pustule pops, the sack empties like a balloon and flies off round the room, leaving the baby sitting in a puddle.

**Baby**
> Redesign the baby jellyfish in image 1. Keep its round bell, two huge eyes, small mouth, three short tendrils and flower bud on top, and change the rest as described. Cute and funny. The bell is a wobbling drop of see-through green jelly with bubbles rising in it, and a fish bone, a boot and a bottle cap floating inside from its last lunch. Its huge eyes point in slightly different directions. The three tendrils are melting into strings, and one has stuck to the floor and stretched long like chewing gum. A purple tongue hangs out sideways. A green stink cloud floats over its head and it is sniffing it, amazed. The yellow core in its middle is the brightest point. Eye-level three-quarter view, whole body in frame, floating just above the floor, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong purple rim light, dark violet black background.

*Animation and VFX:* It pulls on the stuck tendril, it stretches, snaps back and slaps it in the face, and the whole body ripples for a second. It burps a gas ring and swims through it.

**Grown**
> Redesign the young jellyfish in image 1. Keep its tall bell, face, frill and five tendrils, and change the rest as described. Cocky and dangerous. The bell is stretched tight over a black skeleton with ribs like umbrella spokes, green light pouring between them. The frill is ragged slime curtain full of holes, still dripping. Three yellow poison sacs hang under the bell and pulse out of step. The five tendrils are black bone whips wrapped in slime, with barbed stingers. A cracked gas mask lens covers one eye and purple gas leaks from under it. Its grin is too wide, with strings of slime between the teeth. The core is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong purple rim light, dark violet black background.

*Animation and VFX:* It squeezes one sac, the sac turns white, squirts, and a line of small fires of green steam runs along the floor. It shivers with pleasure and the skeleton rattles a moment after the body does.

**Apex**
> Redesign the jellyfish in image 1 as the key art of a final boss pet. Keep it readable as the same flower-shaped jellyfish with six petals, a face and five long tendrils, and change the rest as described. Huge and overwhelming. The flower-shaped double bell is a monstrous corpse flower: six wet, see-through green petals with black veins, spotted yellow, curling open round a mouth of glowing acid. The lower bell is a cluster of giant pressure sacs, one splitting at the seam. A huge black ribcage shows through the jelly. The five tendrils are pipes and bones that spray purple gas from the ends. It hangs over a boiling lake that is dissolving a stone pillar and a road sign. Thick purple smoke crawls along the ground, lit green from below. The core in its middle lights the body around it. Low camera looking up, three-quarter view, whole body and all petals in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong purple rim light, dark violet black background.

*Animation and VFX:* It melts into the lake until only two eyes float there, blinks, then the skeleton climbs out and the jelly pours up its bones. The sacs burst one, two, three, and each blast rocks it back and leaves a mushroom of purple gas.


### 9.4 Ancient (Noodles)
**A lost temple of the sea, with something still praying inside it.**

**Colours:** sandstone #B79F78, barnacle white #E9E2D0, rune turquoise #2FF0D8, bronze green #4E8A78.

**Everyday moves:** Idle: the stone rings of the body turn slowly against each other like a lock. Walk: it floats a hand high and dust falls off it in time. Run: it folds into a stone wheel and rolls. Eat: it lays the food on a small altar, bows, and the light takes it.

**Moment it gains the mutation (30 frames):** Stone blocks rise from the floor and circle it (1-12), stack round it into a closed shrine with every rune lit (13-18), then the shrine turns once and opens (19-30).

**Its powers:** Splash Shot becomes a carved stone disc that spins, stamps a glowing rune and sinks a small pillar into the ground. Slurp and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its scalloped base, bubble ring and flower bud on top, and change the rest as described. The shell is built of curved stone blocks floating a finger apart, carved with waves, eyes and fish, turquoise light burning in the gaps. The scalloped base is a cracked temple step covered in barnacles and starfish. The bubble ring is a floating stone ring with symbols, turning like a dial. The bud on top is a closed stone hand holding a turquoise flame, the brightest point. Sea water runs out of the gaps and dries into sand. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong turquoise rim light, dusty dark brown background.

*Animation and VFX:* The dial clicks round one symbol at a time and each click lights one block. Hatch: on the last click the stone hand opens, the flame drops into the egg, and the blocks slide apart in rings and hang in the air as the baby looks out.

**Baby**
> Redesign the baby jellyfish in image 1. Keep its round bell, two huge eyes, small mouth, three short tendrils and flower bud on top, and change the rest as described. Cute and funny. The bell is one round mossy stone pot, a chip missing from the rim, with a painted-on face like an old jar and two very alive glowing eyes. The three tendrils are chains of round stone beads, held by turquoise light. A tiny crab lives in a hole in its side and is leaning out. A piece of its rim has fallen off and it is trying to put it back upside down. The flame inside shines out through the cracks and is the brightest point. Eye-level three-quarter view, whole body in frame, floating just above the floor, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong turquoise rim light, dusty dark brown background.

*Animation and VFX:* It sneezes dust, all the beads fall off the tendrils and roll away, and the light pulls them back like beads on a string, one of them last. The crab ducks in and shuts a pebble door.

**Grown**
> Redesign the young jellyfish in image 1. Keep its tall bell, face, frill and five tendrils, and change the rest as described. Cocky and dangerous. The bell is a carved stone helmet split into four plates, with a stern bronze war mask on the front, green with age. The frill is a ring of floating carved tiles that click round it like clockwork. The five tendrils are long bronze and stone chains ending in broken spear points. Torn turquoise banners hang from the rim. Coral has grown over one half like a scar. The eyes burn in the mask's slits. The flame in a small stone cage in its middle is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong turquoise rim light, dusty dark brown background.

*Animation and VFX:* The tiles stop, turn face out, and light up in order, then fire a ring of symbols along the floor. It taps the mask straight with one spear point, like a fighter with a helmet.

**Apex**
> Redesign the jellyfish in image 1 as the key art of a final boss pet. Keep it readable as the same flower-shaped jellyfish with six petals, a face and five long tendrils, and change the rest as described. Huge and overwhelming. The flower-shaped double bell is a floating temple: six colossal carved stone petals that do not touch, turquoise light pouring from every gap, with stairs, doorways and tiny windows cut into them. The lower bell is an upside-down dome with hanging pillars and bronze bells. The five tendrils are lines of broken columns strung on light, twisting like a spine. A giant half-broken stone face is carved on the front, with pure light behind the broken half. A calendar ring wider than the body turns behind it. Sand and sea water fall upward around it. The core in its middle lights the body around it. Low camera looking up, three-quarter view, whole body and all petals in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong turquoise rim light, dusty dark brown background.

*Animation and VFX:* Every block drops to the floor in a crash of dust and only the flame hangs there. A deep bell rings, and the temple rebuilds itself round the flame from the pillars up, turning into place. On the last block all the windows light at once.


### 9.5 Frozen (Ice Cream)
**A chandelier of ice: beautiful, silent, and sharp on every edge.**

**Colours:** deep ice #1E6FD9, cyan #7FE3FF, snow #F4FCFF, aurora mint #8CFFD6.

**Everyday moves:** Idle: icicles chime against each other and mist falls from the frill. Walk: a snowflake of ice forms under it with each pulse and cracks. Run: it slides on its rim, spinning like a curling stone. Eat: the food freezes, it cracks it like a nut, and its eyes cross with brain freeze.

**Moment it gains the mutation (30 frames):** Frost climbs from the floor and covers it (1-12), a thick block of ice closes with its shape dark inside (13-18), then the block shatters outward and each piece stops in the air before it falls (19-30).

**Its powers:** Splash Shot becomes an ice flower that spins flat like a saw and bursts into needles. Frost Jab and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its scalloped base, bubble ring and flower bud on top, and change the rest as described. The shell is clear blue ice, thick as a wall, with a frozen wave trapped in it and a sleeping jellyfish shadow behind the wave. The scalloped base is a frozen splash, every drop still hanging. The bubble ring is a ring of snowballs and ice beads. The bud on top is a frozen rose with frost on each petal, glowing cyan, the brightest point. Long icicles hang from the shell, all bent by a wind that is no longer there. Mist pours over the edge. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* The shadow turns over and yawns, and its breath fogs the ice from inside, then a small tendril draws a smile in the fog. Hatch: one crack runs all the way round, silence, and the top half slides off like a lid.

**Baby**
> Redesign the baby jellyfish in image 1. Keep its round bell, two huge eyes, small mouth, three short tendrils and flower bud on top, and change the rest as described. Cute and funny. The bell is a round scoop of blue ice with a thick cap of snow and a carrot stuck in it, as if someone began building a snowman. The cheeks are bright pink with cold. The three tendrils are icicles in odd woolly socks. Its breath has frozen into a small solid cloud in front of its face and it is poking it. A tiny penguin-shaped snowflake sits on the bud. The cyan heart shows through its middle, warm and soft, and is the brightest point. Eye-level three-quarter view, whole body in frame, floating just above the floor, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Its teeth chatter so hard that it moves backward across the floor. It sneezes, a snow cone lands on its head, and it goes stiff with surprise and falls over with a clink.

**Grown**
> Redesign the young jellyfish in image 1. Keep its tall bell, face, frill and five tendrils, and change the rest as described. Cocky and dangerous. The bell is cut sapphire ice with sharp white frost armour sweeping back from the crown. The frill is a circle of thin ice blades, like a skirt of swords, beginning to float free. The five tendrils are long jointed icicles, clear as glass, each with a hooked point. A scarf of blown snow streams behind it. Aurora light moves inside the body, mint to blue. The eyes are thin and white. The cyan heart is the brightest point and shines through the blades. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* The blades rise, turn edge-on, and spin round it once with a rising chime, then drop back into place in a wave. Frost flowers grow across the floor from under it and fade.

**Apex**
> Redesign the jellyfish in image 1 as the key art of a final boss pet. Keep it readable as the same flower-shaped jellyfish with six petals, a face and five long tendrils, and change the rest as described. Huge and overwhelming. The flower-shaped double bell is a palace chandelier of ice: six giant petals of clear sapphire with white feathered frost inside, edges sharp as glass. The lower bell hangs tier under tier of long ice crystals. The five tendrils are frozen waterfalls, still flowing deep inside. A crown of tall ice spires rises from the bud, and a full aurora curtain hangs in the air behind it like a cape. A frozen sea has burst up from the floor in a ring of standing waves, and snow hangs in the air, not moving. The core in its middle lights the body around it. Low camera looking up, three-quarter view, whole body and all petals in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* It breathes in, all sound and snow stop. The crystals drop from the lower bell and stand in the floor in a perfect circle, light jumps from one to the next, then all of them fly back up, tier by tier. The aurora flares on the last one.


### 9.6 Mecha (Hot Sauce)
**A deep-sea war drone: half submarine, half flying saucer, all weapons.**

**Colours:** white armour #EEF3F8, graphite #2B3440, reactor cyan #2FE6FF, hazard orange #FF7A1A.

**Everyday moves:** Idle: a scan line runs down the body and the rotor under it hums. Walk: small jets fire left, right, left. Run: the tendrils lock together into one engine and it shoots off like a torpedo. Eat: a hatch opens, a robot arm grabs the food, it is crushed inside and steam blows out of both sides.

**Moment it gains the mutation (30 frames):** Four robot arms rise from the floor (1-12), weld plates on it in a shower of sparks (13-18), then the arms fold away, its eyes switch on and it salutes (19-30).

**Its powers:** Splash Shot becomes a small homing torpedo that locks on with a cyan ring and bursts in orange fire. Pepper Burst and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its scalloped base, bubble ring and flower bud on top, and change the rest as described. The shell is a white diving capsule with orange stripes, rivets and a round porthole. Behind the thick glass one cyan eye lens looks out and adjusts its focus. The scalloped base is a launch pad with folding feet and warning lights. The bubble ring is a spinning radar ring. The bud on top is a red alarm light in a cage above a glowing reactor cap, the brightest point. Two panels are open, showing pipes and small moving pistons, and steam vents from the side. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small orange accents rim light, dark steel blue background.

*Animation and VFX:* The lens zooms at the nearest player, the wiper cleans the glass from inside, and the radar beeps. Hatch: the alarm turns, a voice counts with three lights, the bolts blow out one by one and the capsule splits in four.

**Baby**
> Redesign the baby jellyfish in image 1. Keep its round bell, two huge eyes, small mouth, three short tendrils and flower bud on top, and change the rest as described. Cute and funny. The bell is a round white toy submarine with chunky rivets and a tiny propeller on the bud spinning the wrong way. Its face is a dark screen with two big cyan eyes made of dots, showing a loading bar where the mouth should be. The three tendrils are bendy metal hoses with a gripper, a plug and a duck-shaped squeaky toy. One panel hangs open on a spring, and sparks jump out. It is holding its own screw and does not know where it goes. The reactor in its middle is the brightest point. Eye-level three-quarter view, whole body in frame, floating just above the floor, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small orange accents rim light, dark steel blue background.

*Animation and VFX:* It plugs itself in, its eyes go wide, all the lights flash and it shoots up and bangs its head. The screen shows a sad face, reboots, and shows a heart.

**Grown**
> Redesign the young jellyfish in image 1. Keep its tall bell, face, frill and five tendrils, and change the rest as described. Cocky and dangerous. The bell is a sleek graphite and white helmet with a sharp visor and a glowing orange vent on each side. The frill is six folding turbine blades that glow at the edges. The five tendrils are jointed mechanical arms: a drill, a claw, a cannon, a blade and a grappling hook. Red running lights blink along the rim. Cables show at every joint. One plate is scratched and painted with tally marks. The reactor behind its glass is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small orange accents rim light, dark steel blue background.

*Animation and VFX:* The cannon arm folds out, clicks, locks, and a cyan target ring slides across the floor. It finds nothing, blows the smoke off the barrel anyway and folds away. The drill spins by itself and the claw slaps it.

**Apex**
> Redesign the jellyfish in image 1 as the key art of a final boss pet. Keep it readable as the same flower-shaped jellyfish with six petals, a face and five long tendrils, and change the rest as described. Huge and overwhelming. The flower-shaped double bell is a floating fortress: six huge armoured petals, each opening on pistons to show rows of missiles, cyan wiring and burning engines. The lower bell is a triple-ring reactor spinning at three speeds. The five tendrils are massive segmented war arms with drills, claws and a glowing plasma blade. A command tower with radar rises from the crown bud. Small drone jellyfish fly out of the petals in formation. Target holograms circle it, searchlights cut through the smoke, and the floor is bending under its thrust. The core in its middle lights the body around it. Low camera looking up, three-quarter view, whole body and all petals in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small orange accents rim light, dark steel blue background.

*Animation and VFX:* The petals close into a perfect steel sphere, it goes dark, one light blinks, then it opens plate by plate from the bottom with a heavy clang each time, and the drones pour out and form a ring. The reactor flares and all the smoke is blown flat.


### 9.7 Voidtouched (Sushi)
**It looks like a jellyfish. The jellyfish is only the lure. The thing holding the lure is behind it.**

**Colours:** void black #0B0614, deep violet #30165A, magenta #FF2BD6, bruise blue #3A3FA8.

**Everyday moves:** Idle: its shadow has more tendrils than it does, and they move first. Walk: it does not move, the world skips and it is nearer. Run: it sinks into its shadow and only the eyes race along the floor. Eat: the food is gone, and a second later there is a crunch from behind the player.

**Moment it gains the mutation (30 frames):** The light round it goes out and its shadow stands up (1-12), the shadow's hand closes over it (13-18), and opens again with magenta cracks bleeding light and one eye too many (19-30).

**Its powers:** Splash Shot becomes a black tear in the air with teeth that closes on the target. Blade Roll and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its scalloped base, bubble ring and flower bud on top, and change the rest as described. The shell is black pearl, so dark it looks like a hole, with one long wet crack across it. The crack is an eyelid. It is open a little and a huge magenta eye looks out, the brightest point. The scalloped base is a ring of black claws holding the egg from below. The bubble ring is a ring of small floating eyes, all looking the same way as the big one. The bud on top is a curled black flower that drips ink upward. The shadow of the egg on the floor is already hatched. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The big eye follows the nearest player; if the camera comes close, all the small eyes turn to look too. Hatch: the eye shuts, everything is still, then thin black tendrils come out through the shadow on the floor and pull the baby up from below.

**Baby**
> Redesign the baby jellyfish in image 1. Keep its round bell, two huge eyes, small mouth, three short tendrils and flower bud on top, and change the rest as described. Cute and funny. The bell is soft ink black that frays into smoke at the rim, with a magenta glow inside like a lamp under a blanket. It has two huge cute eyes and a third small one on the bud that is always looking behind it. The three tendrils are scribbles, as if drawn by a child. It is smiling sweetly. Behind it, very faint in the dark, an enormous shape with many teeth is smiling in exactly the same way. The baby is waving hello. The core is the brightest point. Eye-level three-quarter view, whole body in frame, floating just above the floor, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* It waves, and a gigantic shadow tendril behind it waves too, a moment late. It hides behind its own tendrils to play peekaboo, and when it opens them it is on the other side of the screen.

**Grown**
> Redesign the young jellyfish in image 1. Keep its tall bell, face, frill and five tendrils, and change the rest as described. Cocky and dangerous. The jellyfish skin has torn open at the front like a bad costume, and glossy black thorn plates push out from under it. The frill is a circle of long thin teeth that open and close slowly. Four magenta eyes sit at different heights under the bell. Three of the five tendrils are normal; two are long, thin, many-jointed arms with hands that touch the floor. The air round it has fine magenta cracks like broken glass. The core in its middle is a slit pupil, the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* One of the hands walks on its fingers up its own bell and holds an eye shut, as if telling it to be quiet. For three frames the picture turns inside out, black to magenta, and its real outline is far too big.

**Apex**
> Redesign the jellyfish in image 1 as the key art of a final boss pet. Keep it readable as the same flower-shaped jellyfish with six petals, a face and five long tendrils, and change the rest as described. Huge and overwhelming. The flower-shaped double bell is a terrible black flower: six long petals lined with magenta eyes on the inside, opening round a deep throat of teeth and light. The lower bell is torn cloth and ink running upward into the sky. The five tendrils end in long-fingered hands, and one of them holds a small, harmless, glowing jellyfish on a string: the lure. Behind it a vast shape made only of outline and eyes fills the dark, and the string goes up to it. The ground is cracked like glass over a bottomless magenta drop. The core in its middle lights the body around it. Low camera looking up, three-quarter view, whole body and all petals in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The little lure waves. The petals shut on it with no sound. Then every eye in the dark opens in a wave from left to right, looks at the player, and shuts. When it is calm again, the lure is back, waving. Colours near it drain to grey while the eyes are open.


### 9.8 Cosmic (Pizza)
**A baby universe in a bubble, still deciding where to put the planets.**

**Colours:** space navy #0A0E3C, violet #6A3CFF, star teal #35F2E0, rose #FF6FAE.

**Everyday moves:** Idle: a tiny galaxy turns inside the bell and moons circle the rim. Walk: it drifts with no weight, each pulse leaves a ring of stars. Run: it folds its tendrils and becomes a comet. Eat: the food goes into orbit, shrinks with each lap, and becomes a new star inside it.

**Moment it gains the mutation (30 frames):** Stars are pulled out of the air into its middle (1-12), it shrinks to one bright dot (13-18), then a small big bang rebuilds it with space inside and planets flung into orbit (19-30).

**Its powers:** Splash Shot becomes a small ringed planet that hits, cracks and throws its ring outward. Cheese Wall and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its scalloped base, bubble ring and flower bud on top, and change the rest as described. The shell is clear glass and holds a whole small night sky, with teal and rose clouds turning and tiny stars being born. The scalloped base is a cratered moon, broken open like a nest. The bubble ring is an asteroid belt with four little planets, each different: one striped, one icy, one on fire, one with its own ring. The bud on top is a newborn sun just beginning to burn, the brightest point. A jellyfish is drawn inside in thin constellation lines. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong teal and rose rim light, black navy background.

*Animation and VFX:* Shooting stars cross the inside and the constellation jellyfish swims slowly from one side to the other. Hatch: the four planets line up with a chime, the glass becomes a ring of light, and the sky pours out and folds into the baby.

**Baby**
> Redesign the baby jellyfish in image 1. Keep its round bell, two huge eyes, small mouth, three short tendrils and flower bud on top, and change the rest as described. Cute and funny. The bell is a snow globe of space, and it has shaken itself so the stars are swirling. The eyes are two shiny planets with rings for eyelashes. A tiny moon circles its head and keeps bumping into the bud. The three tendrils are puffy star trails. It has a toy astronaut helmet, on backwards. It has caught a shooting star and is holding it like a hot potato. Crumbs of stardust are round its mouth. The little sun in its middle is the brightest point. Eye-level three-quarter view, whole body in frame, floating just above the floor, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong teal and rose rim light, black navy background.

*Animation and VFX:* The moon bumps it, it gets cross and blows the moon away; the moon comes back from the other side and bumps it again. When it is happy, the stars inside spell a smile.

**Grown**
> Redesign the young jellyfish in image 1. Keep its tall bell, face, frill and five tendrils, and change the rest as described. Cocky and dangerous. The bell is deep space with a clear spiral galaxy turning under the glass and thin silver armour rings floating off the surface. The frill is a flat ring like Saturn's, made of ice and light, tilted hard. The five tendrils are comet tails, teal turning to rose, each with a small bright head. Two moons orbit fast in opposite directions. Constellation lines join the stars on its body into the shape of a spear. The young sun in its middle is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong teal and rose rim light, black navy background.

*Animation and VFX:* It tilts its ring, the ring spins up and throws off a line of glowing stones, then pulls them back. The spear constellation leaves the body, flies round it once and settles again as stars.

**Apex**
> Redesign the jellyfish in image 1 as the key art of a final boss pet. Keep it readable as the same flower-shaped jellyfish with six petals, a face and five long tendrils, and change the rest as described. Huge and overwhelming. The flower-shaped double bell is a blooming nebula with no skin at all: six gigantic petals of violet, teal and rose star cloud with hard bright edges, a great spiral galaxy turning at their centre. The lower bell is ring inside ring of planets, every one different, one with a storm and one with tiny city lights. The five tendrils are rivers of stars that fade into the distance. The crown bud is a blazing young sun with flares. Thin silver arcs float round it like the frame of an old star globe. The floor is a mirror of the sky with no edge. The core in its middle lights the body around it. Low camera looking up, three-quarter view, whole body and all petals in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong teal and rose rim light, black navy background.

*Animation and VFX:* One planet crosses the sun and a giant shadow sweeps the arena; when the light returns it flares and all the petals ripple outward. The planets then fall into one line with a deep hum, and a beam of starlight runs through all of them.


### 9.9 Prismatic (Energy Soda)
**Light trapped in a crystal bell, bouncing faster and faster until it escapes.**

**Colours:** clear crystal #F6FBFF, then pure red #FF3B4E, orange #FF9A2E, yellow #FFE94A, green #3BE477, blue #3B8BFF, violet #9A4DFF.

**Everyday moves:** Idle: a rainbow glint runs round the rim like a wet finger on a glass. Walk: each pulse plays a note and stamps a coloured shape on the floor. Run: it splits into six copies, one for each colour, that snap back together. Eat: the food becomes a block of pure colour and the whole body changes to match.

**Moment it gains the mutation (30 frames):** A white beam comes down on its head (1-12), light bounces about inside faster and faster (13-18), then it bursts out in six flat rays that turn once round the arena (19-30).

**Its powers:** Splash Shot becomes a crystal dart that splits into six coloured darts just before it lands. Sugar Rush and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its scalloped base, bubble ring and flower bud on top, and change the rest as described. The shell is one giant cut crystal with large flat faces, each showing a slightly different picture of the baby inside. A thin white beam goes in at the back and six thick coloured rays come out at the front and paint the floor. The scalloped base is a fan of stained glass. The bubble ring is soap bubbles with oily rainbow skins. The bud on top is a clear crystal tulip holding pure white light, the brightest point. Rainbow cracks spread down from it. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The rays turn slowly, and wherever two cross, a small sparkle of a new colour pops. Hatch: the egg rings with one clean note, the note rises, and on the highest point the crystal shatters and hangs as a sphere of pieces round the baby.

**Baby**
> Redesign the baby jellyfish in image 1. Keep its round bell, two huge eyes, small mouth, three short tendrils and flower bud on top, and change the rest as described. Cute and funny. The bell is a chunky gemstone, pink on one side and mint on the other, with big easy facets like a toy jewel. The eyes are huge kaleidoscopes, a pattern turning in each. The three tendrils are strings of coloured glass beads. It has swallowed a rainbow too big for it: one end sticks out of its mouth and the other out of the top of its head. It looks delighted and slightly sick. A little prism floats above the bud. The white light in its middle is the brightest point. Eye-level three-quarter view, whole body in frame, floating just above the floor, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* It slurps the rainbow in like a noodle, holds it, shakes, and burps a perfect round rainbow. Each hop changes its colour, and it checks its tendrils each time to see which one it is now.

**Grown**
> Redesign the young jellyfish in image 1. Keep its tall bell, face, frill and five tendrils, and change the rest as described. Cocky and dangerous. The bell is hard, sharp crystal in clean bands from red at the crown to violet at the rim. The frill is a ring of stained-glass panes in black metal frames, starting to lift away. The five tendrils are long clear blades with one colour burning inside each. A spike of raw crystal grows from one side. Hard triangles of light lie on the floor all round it. The eyes are two bright white cuts. The core is white light too strong to look at, the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The panes flip one by one like cards, making a wave of colour, then all turn white together and flash. It dashes, leaves a clear crystal copy of itself standing there, and the copy shatters when it looks back.

**Apex**
> Redesign the jellyfish in image 1 as the key art of a final boss pet. Keep it readable as the same flower-shaped jellyfish with six petals, a face and five long tendrils, and change the rest as described. Huge and overwhelming. The flower-shaped double bell is a colossal crystal flower of six petals, each one pure colour, red to violet, cut like a diamond the size of a door. A solid beam of white light strikes the crown bud from above and leaves through the petals as six blinding rays that cross the whole scene. The lower bell is a hanging storm of glass shards, all turning. The five tendrils are chains of prisms that split every ray again. Broken pieces of rainbow glass float everywhere, each with its reflection. The floor is a black mirror covered in crossing colours. The core in its middle lights the body around it. Low camera looking up, three-quarter view, whole body and all petals in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The petals close and the white beam is trapped; the crystal hums, shakes and turns too bright to see. It opens one petal at a time, red to violet, each with a higher note and a ray that swings across the arena. The last note shatters the shards into glitter that falls upward.


### 9.10 Celestial (Dragon Fruit)
**A lantern from heaven that came down to look for someone.**

**Colours:** pearl #FFF8EA, soft gold #FFD87A, sunrise rose #FFB3A0, sky blue #9CD4FF.

**Everyday moves:** Idle: a halo turns, small bells ring, and feathers sink past it. Walk: a round cloud forms under it at each pulse. Run: it opens like a parachute and rides a beam of light. Eat: the food floats up, is blessed with a tiny chime, and returns as a warm drop it drinks.

**Moment it gains the mutation (30 frames):** A soft beam finds it and lifts it up (1-12), wings of light fold round it like hands (13-18), then they open, a halo drops and lands a little crooked, and it straightens it (19-30).

**Its powers:** Splash Shot becomes a golden bell of light that drops over the target and rings once. Dragon Breath and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its scalloped base, bubble ring and flower bud on top, and change the rest as described. The shell is warm white pearl with thin gold filigree in the shape of waves and clouds, lit softly from inside. The scalloped base is a nest of white feathers in a golden shell. The bubble ring is a broken halo with tiny gold bells hanging from it. The bud on top is a golden lotus with a small white sun over it, the brightest point. Four small wings are folded over the front of the egg like hands over a face. A slanting shaft of evening light falls on it. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, dusk blue background.

*Animation and VFX:* One wing lifts to peek at the player and folds back quickly, and the little bells ring. Hatch: the wings open two by two, the pearl turns to light and rises, and the baby is left asleep in the feathers.

**Baby**
> Redesign the baby jellyfish in image 1. Keep its round bell, two huge eyes, small mouth, three short tendrils and flower bud on top, and change the rest as described. Cute and funny. The bell is a fluffy white cloud-lantern with rosy cheeks and a warm light inside. Two tiny wings on its sides flap much too fast. The three tendrils are gold ribbons with a small bell on each. A halo that is too big has slipped down round its middle like a rubber ring and it is stuck. A white feather lies on the bud. It has just rung one of its own bells and jumped at the noise. The small sun in its middle is the brightest point. Eye-level three-quarter view, whole body in frame, floating just above the floor, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, dusk blue background.

*Animation and VFX:* It yawns, its light dims, it falls asleep in the air and sinks slowly until the bells touch the floor and ring; it wakes with a start and shoots up. It holds a tendril over the next bell so that it cannot ring.

**Grown**
> Redesign the young jellyfish in image 1. Keep its tall bell, face, frill and five tendrils, and change the rest as described. Cocky and dangerous. The bell is white marble with veins of gold and a crest like a sunrise. The frill is a double row of long white feathers with gold tips that open and close like a fan. The five tendrils are long silk ribbons, white to rose, two of them holding a thin golden staff with rings on it. A full halo turns behind the head, made of small sharp rays. Its eyes are closed and peaceful, with gold lines painted under them. The sun behind a golden grille in its middle is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, dusk blue background.

*Animation and VFX:* It taps the staff on the ground, the rings chime, and a wide ring of warm light rolls out, with small golden flowers growing at its edge. For one beat its eyes open, blazing white, and close again.

**Apex**
> Redesign the jellyfish in image 1 as the key art of a final boss pet. Keep it readable as the same flower-shaped jellyfish with six petals, a face and five long tendrils, and change the rest as described. Huge and overwhelming. The flower-shaped double bell is a heavenly lotus: six colossal petals of glowing pearl that become giant feathered wings at their ends and fill the picture. The lower bell is a golden cathedral lamp with hundreds of small flames and hanging bells. The five tendrils are endless silk ribbons, white, gold and rose, that write slow curves in the air. A towering sunburst with three turning halos stands behind it. A golden veil covers its eyes, and one eye of pure light burns above. Clouds pour down round it like water, and light falls in wide golden shafts. The core in its middle lights the body around it. Low camera looking up, three-quarter view, whole body and all petals in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, dusk blue background.

*Animation and VFX:* The wings fold and the whole scene goes to dusk; every small flame goes out in turn. One bell rings. The wings open pair by pair, and each brings back one part of the light: first gold, then rose, then white. The last ring draws a huge glowing lotus on the floor.


---
**Mutations 11 to 15 come from legendary food, which a Common creature cannot eat (see section 6). Do not make these images or models for Nebula Bloom; they are kept for reference only.**

### 9.11 Genesis (Golden Burger, legendary)
**The first drop of life: everything that will ever live is swimming inside it.**

**Colours:** sea green #50E1AA, life gold #FFD65A, coral #FF8C70, first-ocean teal #0E5A66.

**Everyday moves:** Idle: tiny fish, seeds and birds of light swim round inside the bell. Walk: grass and coral grow under it and fold away behind. Run: it rides a wave full of leaping light animals. Eat: the food wakes up as a small glowing animal, bows, and jumps into its mouth.

**Moment it gains the mutation (30 frames):** One golden drop falls on it (1-12), it divides into two, four, eight glowing cells (13-18), then the cells close up into the new body and flowers and fish burst out in a ring (19-30).

**Its powers:** Splash Shot becomes a drop of light that becomes a leaping whale on the way and splashes into flowers. Golden Age and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its scalloped base, bubble ring and flower bud on top, and change the rest as described. The shell is a huge clear drop of the first ocean that holds its egg shape by itself. A golden spark inside divides again and again, building a tiny jellyfish out of glowing cells. The scalloped base is living coral, pink and orange, with small anemones opening. The bubble ring is a double twist of light, like DNA. The bud on top is a green-gold sprout with two leaves, the brightest point. Where drops fall, moss, shells and one tiny flower have already grown. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sea-green and gold rim light, deep teal black background.

*Animation and VFX:* The shape inside changes: cell, fish, tadpole, flower, jellyfish, with a soft pulse each time. Hatch: the drop lets go, falls, and splashes into a small green island with the baby in the middle and a new sprout on its head.

**Baby**
> Redesign the baby jellyfish in image 1. Keep its round bell, two huge eyes, small mouth, three short tendrils and flower bud on top, and change the rest as described. Cute and funny. The bell is smooth sea-green jelly with gold dots swimming inside, and it has not decided what it is: one eye has lashes like petals, one side has gills, there is a small duck foot among the three tendrils and a leaf where it does not belong. A little fish of light swims in its cheek. It is nose to nose with a tiny glowing copy of itself that it has just made by sneezing, and both look equally shocked. The golden spark in its middle is the brightest point. Eye-level three-quarter view, whole body in frame, floating just above the floor, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sea-green and gold rim light, deep teal black background.

*Animation and VFX:* The copy imitates everything one beat late, then does something first, and the baby copies it. While it is not looking, one tendril turns into a tail, a wing, a carrot, and back.

**Grown**
> Redesign the young jellyfish in image 1. Keep its tall bell, face, frill and five tendrils, and change the rest as described. Cocky and dangerous. The bell is sea-green hide with gold spiral lines that glow in turn. One half of the frill is a fish fin with coral bones, the other half is feathers and leaves. The five tendrils are all different: an eel, a vine, a feathered tail, a coral branch and a snake of light. Horns of young coral grow round the crown. A pack of small light animals, wolves, rays and swallows, circles under it. The golden spark, held in a coil of double-twist light, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sea-green and gold rim light, deep teal black background.

*Animation and VFX:* It touches the floor and a deer of light stands up, runs a full lap round it, leaps and dives back into its bell. The gold spirals light up along the way like a drumbeat.

**Apex**
> Redesign the jellyfish in image 1 as the key art of a final boss pet. Keep it readable as the same flower-shaped jellyfish with six petals, a face and five long tendrils, and change the rest as described. Huge and overwhelming. The flower-shaped double bell is a living world in bloom: six giant petals, one ocean, one forest, one coral reef, one meadow, one snowy mountain, one golden sky, all growing into each other. The lower bell is a clear sea with whales of light swimming in it, and waterfalls pour off its rim. The five tendrils are a coiled river, roots, a coral spine, a trail of birds and a double twist of light. A golden tree of life stands on the crown bud. Herds, flocks and shoals of light stream out behind it and the bare floor turns green under it. The core in its middle lights the body around it. Low camera looking up, three-quarter view, whole body and all petals in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sea-green and gold rim light, deep teal black background.

*Animation and VFX:* It pulses once with no sound, and life runs out in rings: water, grass, flowers, animals. All the animals stop and look at it, bow, and rush back into its heart as it breathes in, and the spark becomes too bright to look at.


### 9.12 Supernova (Star Candy, legendary)
**A star that has one second left, and is enjoying it.**

**Colours:** white-hot #FFFBE8, plasma orange #FF7A1F, solar red #D9230F, dead crust #1A0E0C.

**Everyday moves:** Idle: it swells, almost blows, thinks better of it. Walk: the floor glows, melts and sets again under it. Run: a fireball with five burning tails. Eat: the food flashes to ash a hand away; it licks the ash off its lips.

**Moment it gains the mutation (30 frames):** It shrinks and darkens and the sound goes low (1-12), it is a black ball with light at the cracks (13-18), then one white frame and a flat ring of fire, and it hangs there new and burning (19-30).

**Its powers:** Splash Shot becomes a tiny sun that shrinks to a dot on the target, then goes off as a flat ring. Supernova and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its scalloped base, bubble ring and flower bud on top, and change the rest as described. The shell is black star crust, cracked everywhere, with orange-white light standing out of each crack in long straight beams. The scalloped base is a crater of melted glass, still red. The bubble ring is a loop of solar fire with beads of plasma running on it. The bud on top is a flame that burns pure white, the brightest point. Pieces of crust have come loose and float a little way off, their undersides glowing. The air ripples with heat. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white-hot orange rim light, dark ember red black background.

*Animation and VFX:* It beats, each beat bigger, and the loose crust lifts, then sucks back in. Hatch: it shrinks to the size of a marble, one silent white frame, then the ring blast, and the baby sits there with a smoking head.

**Baby**
> Redesign the baby jellyfish in image 1. Keep its round bell, two huge eyes, small mouth, three short tendrils and flower bud on top, and change the rest as described. Cute and funny. The bell is a round ball of orange fire wearing a cap of black crust that is too small. Its cheeks are blown up tight and its eyes are watering, because it is trying very hard not to explode. Smoke whistles from both sides. The three tendrils are lit fuses, burning down at three speeds, and one of them has almost reached the end. A marshmallow on a stick is floating near it, already toasted. The white-hot dot in its middle is the brightest point. Eye-level three-quarter view, whole body in frame, floating just above the floor, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white-hot orange rim light, dark ember red black background.

*Animation and VFX:* It blows out one fuse, then the second, forgets the third, looks at the player, and goes off with a tiny pop. When the smoke clears it is black with soot, blinks twice and coughs a perfect little ring.

**Grown**
> Redesign the young jellyfish in image 1. Keep its tall bell, face, frill and five tendrils, and change the rest as described. Cocky and dangerous. The bell is plates of cracked black crust floating on boiling plasma. The frill is a circle of fire that curls and snaps like a whip. The five tendrils are arcs of solar flame that leap out, bend, and dive back into the body. The crown bud is a jet of white fire. Its eyes are two holes with pure light behind them, and it is grinning. The floor under it is a round pool of glass. The white core shows through the largest crack and is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white-hot orange rim light, dark ember red black background.

*Animation and VFX:* The plates open, heat roars out in a ring and bends the picture, and they clap shut. It catches one of its own fire arcs, spins it like a skipping rope and swallows it.

**Apex**
> Redesign the jellyfish in image 1 as the key art of a final boss pet. Keep it readable as the same flower-shaped jellyfish with six petals, a face and five long tendrils, and change the rest as described. Huge and overwhelming. The flower-shaped double bell is a star exploding into a flower: six titanic petals of white, orange and deep red fire curl outward, with the last pieces of black crust blown off and hanging in the air, lit from behind. The lower bell is a sphere of white-hot plasma crossed by dark storms. The five tendrils are solar flares longer than the picture. Behind it a flat shock ring cuts across everything. The floor is a lake of glowing glass with its reflection in it, and every shadow points straight away from it. The core in its middle lights the body around it. Low camera looking up, three-quarter view, whole body and all petals in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white-hot orange rim light, dark ember red black background.

*Animation and VFX:* All the fire is pulled in at once, the petals close, the light dies and there is half a second of black with one red dot. Then the biggest flash in the game: a white frame, a flat ring that crosses the whole arena, and the petals open slowly in the silence after it, with ash falling like snow.


### 9.13 Eclipse (Moon Cheese, legendary)
**The moon's own flower: it opens only when the sun goes out.**

**Colours:** black sun #07070F, silver #DCE4F2, corona white #FFFDF0, thin gold #E8B84A.

**Everyday moves:** Idle: only its bright rim moves, and it goes through the shapes of the moon. Walk: no sound, a round shadow slides ahead of it. Run: a silver crescent that cuts across the floor. Eat: a shadow slides over the food, covers it, and slides off an empty plate.

**Moment it gains the mutation (30 frames):** A black disc slides over it from the side (1-12), total cover, only a burning ring is left (13-18), then one diamond flash on the edge and it steps out in silver (19-30).

**Its powers:** Splash Shot becomes a spinning silver crescent that comes back like a boomerang. Eclipse and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its scalloped base, bubble ring and flower bud on top, and change the rest as described. The shell is a perfect black ball with a thin ring of white fire round its edge. It gives no light forward at all; everything near it is lit from behind. The scalloped base is a silver crescent moon lying on its back, holding the egg like a cradle. The bubble ring is eight small moons, each in a different shape from new to full. The bud on top is a closed silver night flower with a black pearl, and light leaking round the pearl is the brightest point. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong silver white with a thin gold edge rim light, blue-black background.

*Animation and VFX:* The moons turn and each passes behind the egg, and the ring flares when the full one lines up. Hatch: the ring goes out, complete dark, one diamond flash, and the baby is sitting in the crescent, rocking it.

**Baby**
> Redesign the baby jellyfish in image 1. Keep its round bell, two huge eyes, small mouth, three short tendrils and flower bud on top, and change the rest as described. Cute and funny. The bell is soft blue-black velvet with a glowing silver rim. The eyes are two moons that go from thin crescents to full and round when it is surprised. The three tendrils are little silver chains with a star on each. It wears a nightcap made of shadow, with a moon on the end, and is holding a slice of moon cheese with one bite gone, and there are crumbs on its face. It is one tendril to its mouth: shh. The ringed pearl in its middle is the brightest point. Eye-level three-quarter view, whole body in frame, floating just above the floor, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong silver white with a thin gold edge rim light, blue-black background.

*Animation and VFX:* It tiptoes past in the dark with only its eyes showing, squeaks by accident, and shuts its eyes so that nobody can see it. The cap slides over its face and it bumps into a wall.

**Grown**
> Redesign the young jellyfish in image 1. Keep its tall bell, face, frill and five tendrils, and change the rest as described. Cocky and dangerous. The bell is black and polished with silver armour in crescent shapes, one inside the other. The frill is a ring of curved moon blades, dark in the middle, burning white at the edge. The five tendrils are long silver chains, two of them swinging large crescent sickles. A black disc floats behind the crown and covers most of a small sun. Its eyes are two thin white lines. Its shadow falls toward the light, not away from it. The dark pearl in its middle, with light leaking round it, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong silver white with a thin gold edge rim light, blue-black background.

*Animation and VFX:* The disc slides across, it becomes only an outline, and both sickles draw white circles in the dark; the disc slides off and it is behind where it was, chains still swinging.

**Apex**
> Redesign the jellyfish in image 1 as the key art of a final boss pet. Keep it readable as the same flower-shaped jellyfish with six petals, a face and five long tendrils, and change the rest as described. Huge and overwhelming. The flower-shaped double bell is a vast night flower: six long black petals edged with white fire, opened in front of a giant black sun whose burning ring is wider than the whole creature. The lower bell is layer under layer of silver crescents, like the works of a moon clock. The five tendrils are rivers of silver chain hung with moons in every shape. A tall silver crown of two crescents rises from the bud and holds the dark pearl between its points. Long hard shadows turn across the floor like clock hands. The sky behind it is noon and midnight at once, cut down the middle. The core in its middle lights the body around it. Low camera looking up, three-quarter view, whole body and all petals in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong silver white with a thin gold edge rim light, blue-black background.

*Animation and VFX:* The moons on the chains go dark one after another until the arena is black, and only the ring and two eyes are left. The shadows on the floor turn, tick, tick, and stop on the target. The diamond flash strikes, and all the petals show for one frame, wide open.


### 9.14 Nebula (Nebula Smoothie, legendary)
**A dancer made of smoke and silk. This is the form its name was waiting for.**

**Colours:** violet #965AD2, hot pink #FF6EC7, deep plum #2A0F3E, newborn star #FFF4D6.

**Everyday moves:** Idle: it loosens into cloud at the edges and gathers itself in again. Walk: one long veil flows ahead and the body pours along after it. Run: a ribbon of pink smoke with two bright eyes. Eat: cloud wraps the food, takes its colour for a while, and glitters.

**Moment it gains the mutation (30 frames):** Ribbons of mist wind up round it from the floor (1-12), it is a closed cocoon of silk with stars moving inside (13-18), then the silk is pulled away in one sweep and it spins out (19-30).

**Its powers:** Splash Shot becomes a scarf of violet cloud that wraps the target and bursts into small stars. Nebula Veil and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its scalloped base, bubble ring and flower bud on top, and change the rest as described. There is hardly a shell: thick pink and violet cloud turns slowly in the shape of an egg, tied with three shining silk ribbons. The scalloped base is a cushion of plum-coloured mist. The bubble ring is a floating veil that never touches itself. The bud on top is a flower of soft smoke with a cluster of newborn stars in it, the brightest point. A small sleeping face appears in the cloud, with a bubble at its nose. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet and pink rim light, deep plum black background.

*Animation and VFX:* The face yawns, turns away from the light and pulls a ribbon over itself. Hatch: the ribbons untie one, two, three, the cloud rolls out over the floor, and then all of it runs back and stands up as the baby.

**Baby**
> Redesign the baby jellyfish in image 1. Keep its round bell, two huge eyes, small mouth, three short tendrils and flower bud on top, and change the rest as described. Cute and funny. The bell is a puff of candyfloss cloud, pink on top and violet below, with three small stars blinking inside. The cheeks sparkle. The three tendrils are curls of mist that come apart if it moves too fast. It has wrapped itself in a silk veil many sizes too long, like a child in a curtain, and only the eyes and one curl show. A small rain cloud of glitter hangs over it. A lick of pink is missing from its side, and it has pink on its lips. The star cluster in its middle is the brightest point. Eye-level three-quarter view, whole body in frame, floating just above the floor, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet and pink rim light, deep plum black background.

*Animation and VFX:* It spins to look elegant, winds itself up completely in the veil and falls over as a neat roll. It sneezes, turns into three small clouds with one eye each and a third with the mouth, and they hurry back together.

**Grown**
> Redesign the young jellyfish in image 1. Keep its tall bell, face, frill and five tendrils, and change the rest as described. Cocky and dangerous. The bell is solid pearl at the face and turns to flowing violet cloud toward the rim. The frill is a dancer's skirt, layer on layer of see-through pink silk with stars sewn in. The five tendrils are long sleeves of silk that never stop moving, two of them held up in a pose. A thin veil covers the face below the eyes, and the eyes are half closed, sure of themselves. Pearls float where a necklace would be. The newborn stars in its middle are the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet and pink rim light, deep plum black background.

*Animation and VFX:* It turns once, the sleeves draw a full circle and close, and it is gone. A veil sinks to the floor, something moves under it, and it rises up again wearing it.

**Apex**
> Redesign the jellyfish in image 1 as the key art of a final boss pet. Keep it readable as the same flower-shaped jellyfish with six petals, a face and five long tendrils, and change the rest as described. Huge and overwhelming. The flower-shaped double bell is the greatest flower in the sky: six immense petals of glowing cloud, hot pink at the heart and deep violet at the tips, with folds like heavy silk and new stars lighting up inside them. The lower bell is a ball gown of mist that spreads into a sea of cloud across the whole floor. The five tendrils are endless silk ribbons, curling through the picture and passing behind and in front of it. A crown of pearls and small stars sits on the bud, with a long veil. Pillars of star cloud rise behind it like a stage. The core in its middle lights the body around it. Low camera looking up, three-quarter view, whole body and all petals in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet and pink rim light, deep plum black background.

*Animation and VFX:* It bows, breathes out, and becomes a cloud that covers the arena, and stars come on in it one by one like stage lights. Then the ribbons draw its shape in the air first, the cloud pours into the drawing, and the petals open on the last note.


### 9.15 Singularity (Black Hole Donut, legendary)
**A hole in the world with a rim of light and a very small smile.**

**Colours:** nothing #000000, disc orange #FF9A3C, disc white #FFF1D6, stretched blue #5B7BFF.

**Everyday moves:** Idle: everything near it leans in, even its own tendrils. Walk: the floor sags under it like a sheet with a ball on it. Run: the distance folds and it is there. Eat: the food is pulled into a long noodle and goes in without touching the sides.

**Moment it gains the mutation (30 frames):** Everything near slides toward it and stretches (1-12), it all closes to a dot and the sound stops (13-18), then a thin ring of light snaps outward and it unfolds inside the ring (19-30).

**Its powers:** Splash Shot becomes a black marble that drags the target one step in, then snaps shut with a ring of light. Event Horizon and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its scalloped base, bubble ring and flower bud on top, and change the rest as described. The egg is a perfect black ball with no surface at all, circled by a thin blazing disc of orange-white light that also bends up over the top of it. The scalloped base has been pulled into long curved strands, rising like petals and flowing in. The bubble ring is bubbles stretched into thin needles, all pointing at the middle. The bud on top is a small dent where the light bends most, the brightest point. The floor tiles curl up toward it and one has already come loose. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong thin orange-white rim light, pure deep black with faint stars background.

*Animation and VFX:* Small things near it slide closer each time it pulses, then slide back. Hatch: the disc spins to a white line, everything snaps in and even the egg is gone, one empty beat, and the baby pops out backward and bounces.

**Baby**
> Redesign the baby jellyfish in image 1. Keep its round bell, two huge eyes, small mouth, three short tendrils and flower bud on top, and change the rest as described. Cute and funny. The bell is a small round piece of pure nothing with a thin glowing outline and two little rings of light for eyes. A disc of light sits round it like a tutu. The three tendrils are stretched far too long, and they curl round and go into its own back. A teaspoon, a rubber duck, a slice of pizza and somebody's hat are in orbit round it, and it is looking at the ceiling, pretending that it has nothing to do with it. The bright edge of the hole in its middle is the brightest point. Eye-level three-quarter view, whole body in frame, floating just above the floor, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong thin orange-white rim light, pure deep black with faint stars background.

*Animation and VFX:* The hat drops onto its head and is slowly sucked down through it. It burps, and the duck shoots out and squeaks. It tries to hug its own disc and turns inside out for a moment.

**Grown**
> Redesign the young jellyfish in image 1. Keep its tall bell, face, frill and five tendrils, and change the rest as described. Cocky and dangerous. The bell is flat black with no inside, drawn only by a bent line of light, and stars behind it are bent into arcs. The frill is a fast, thin, tilted disc of orange-white fire with dark gaps. The five tendrils are long threads of stretched light that spiral slowly inward. The crown bud is pulled into a sharp curved horn. Pieces of the floor rise, turn into strands and wind on to the disc like thread. The eyes are two thin rings, close together. The inner edge of the disc is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong thin orange-white rim light, pure deep black with faint stars background.

*Animation and VFX:* It taps the ground with one thread and everything jumps a step nearer. It turns, and for a moment its front and back can both be seen. A stone falls toward it, slows down, turns red and never quite arrives.

**Apex**
> Redesign the jellyfish in image 1 as the key art of a final boss pet. Keep it readable as the same flower-shaped jellyfish with six petals, a face and five long tendrils, and change the rest as described. Huge and overwhelming. The flower-shaped double bell has bloomed inside out: six giant petals of black armour, their tips stretched into long threads, all curve inward and pour into a huge perfect black sphere. Round the sphere burns a vast thin disc of white and orange that bends over the top and under the bottom like a second flower. The lower bell is broken rings of light, falling. The five tendrils are bent rivers of starlight, showing the same stars twice. Pillars, coins, ships and pieces of moon are pulled into long strands round it. The floor rises on every side like the inside of a bowl. The core in its middle lights the body around it. Low camera looking up, three-quarter view, whole body and all petals in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong thin orange-white rim light, pure deep black with faint stars background.

*Animation and VFX:* The music, the particles and the wind all stop. Everything leans, stretches and goes in, and the petals follow it one by one, then the disc, until there is nothing on the screen but black for one beat. A thin ring of light blasts across the arena, and it opens again from a single point, petal by petal, the wrong way round.


## 10. Build notes
- **Decided 2026-12-29:** legendary food stays locked for Common creatures, so skip the images and models for mutations 11 to 15.
- **Order:** normal Egg, Baby, Grown, Apex first, then mutations.
- **Model:** 3D shape from your CLEAN image, cleaned in Blender to the triangle limits in section 2, painted texture plus a glow map for the pearl, bud, cracks and petal light. Mutation pieces count toward the limit.
- **Jelly look:** paint the see-through look on a solid body (light rim, dark middle, glow map). Several real see-through layers over each other can draw in the wrong order in Roblox, so use one at most, and test it in Studio.
- **Tendrils:** each has only one or two bones, so give them enough rings to bend smoothly, and model them hanging straight and apart.
- **Rig:** UniRig makes the first weights; they are then mapped to the names in section 1, as for 001.
- **Effect size:** Egg shows the core only, Baby one funny accident, Grown one floor or frill effect, Apex everything. Lower the particles on phones.
- **Timing:** about half a second of wind-up, brightest in the first quarter, quick fade. The largest flash belongs to evolution, gaining a mutation and the ultimate.
- **Not tested yet:** no image, model or animation has been made from this file.

## 11. Built VFX for every interaction
These effects exist: 101 for this creature, plus 40 for its 10 mutations. They are in `assets/vfx/creatures/CreatureVfx.rbxm`, and a picture of each is in [vfx/002_VFX.jpg](vfx/002_VFX.jpg) (mutations: [Mutations_VFX.jpg](../_SHARED/Mutations_VFX.jpg)).
To change one, edit its line in `Recipes.luau` and run `lune run BuildCreatureVfx`. Names with * use a recipe shared by all creatures, in this creature's colours and shapes.
Not done yet: the game does not play them (a separate step), and the pictures in `sprites/` need uploading, with their ids in `Sprites.luau`.

**Egg**

| Effect | What the player sees |
|---|---|
| EggAura | bubbles rise from the bud, water light runs over it |
| EggWobble | a bubble grows out of the bud and pops |
| EggTouch * | a soft ring and a few petals answer the hand |
| EggHatch | the shell swells like a bubble and pops into hanging drops, then rain |

**Everyday**

| Effect | What the player sees |
|---|---|
| Idle | one bubble floats up now and then, a petal falls |
| Walk | a water ring opens on the floor under each pulse |
| Run | a jet of bubbles and one long blue streak |
| Jump * | a ring stays where it left the ground |
| Land * | dust ring and a small bounce of petals |
| Happy | bubbles fly out and each one pops into a petal |
| Bored | it blows one perfect bubble and pokes it |
| EatBite | drops and a petal at each bite |

**Growing**

| Effect | What the player sees |
|---|---|
| GainXp * | a few petals fly into its chest |
| LevelUp | a lotus opens under it, petals lift it |
| EvolveBaby | it springs out of a crown of water |
| EvolveGrown | a waterspout closes round it, then the frill snaps open and petals ride the wave |
| EvolveApex | a pillar of water freezes in the air; the petals open with three booms on a lotus of light |
| ApexAura | a lotus of light turns under it, petals and bubbles float round |
| LearnPower | a drop falls, rings spread, the idea blooms on its head |
| GainMutation | it closes into a bud; it opens and every petal is new |
| EmpoweredGlow * | a bright outline of light and slow gold sparks that stay on |
| FavouriteFood * | hearts burst out with its petals |
| RefuseFood * | a grey puff; the food bounces off |

**Player and base**

| Effect | What the player sees |
|---|---|
| Petted * | hearts float up |
| Placed * | its sign lights up on the floor under it |
| PickedUp * | a short trail of petals from the floor |
| GiveMoney * | coins jump out of it |
| Stolen * | a red alarm ring and sweat drops |
| Saved * | a shield flashes, then hearts |
| Sold * | it turns into light and coins |
| Fused * | light is drawn in, a pause, then a huge flash |

**Swallowing a food**

| Effect | What the player sees |
|---|---|
| FoodBreadCrumb | crumbs float up inside the bell and leave as golden bubbles |
| FoodTaco | a seashell of light in taco colours snaps shut round it |
| FoodBanana | it slides through the air, three wobbly yellow rings behind |
| FoodNoodles | a noodle spiral winds round it and lets go |
| FoodIceCream | brain freeze: a bubble freezes and cracks over its head |
| FoodHotSauce | it boils: bubbles race up and steam whistles from the frill |
| FoodSushi | two water-thin cuts, a petal falls in half |
| FoodPizza | melted cheese hangs off the frill like a curtain |
| FoodEnergySoda | fizz races round inside it and it shakes into blurs |
| FoodDragonFruit | a pink flame flies once round it like a tiny dragon |
| FoodLuckyTaco | clovers spin out of the bell, one sticks to it |

**Finding a combo**

| Effect | What the player sees |
|---|---|
| ComboMix * | the foods circle its head and are crushed together |
| ComboStreetFeast | lanterns float up on the water, plates land in a ring |
| ComboSweetSlip | a curved ice slide ends in a splash of sprinkles |
| ComboSnackBox | a clam opens and throws snacks like pearls |
| ComboSpicyTaco | it wears the burning shell, steam everywhere |
| ComboFireRoll | a ring of fire turns over a ring of water |
| ComboPartyNight | the bell is a mirror ball full of coloured bubbles |
| ComboTropicalInferno | a burning flower island rises with palms of petals |

**Own battle powers**

| Effect | What the player sees |
|---|---|
| PowerBasic | a rubbery bonk: round splash, one petal |
| PowerFirst | Splash Shot: a spinning water ball with a comet tail bursts in a crown |
| PowerSecond | Tidal Rest: water rises round it, a lotus opens and light climbs to its heart |
| UltimateCharge | the arena turns blue and still; it closes to a glowing bud |
| UltimateStrike | all petals burst open and a giant wave in the shape of a flower rolls out |

**Food powers in battle**

| Effect | What the player sees |
|---|---|
| PowerCrumbToss * | golden crumbs hop at the foe like hail |
| PowerShellUp * | a giant taco shell closes over it and rings |
| PowerSlipKick * | a yellow kick arc; the foe slips on a peel |
| PowerSlurp * | noodles spin in from all sides and turn into health |
| PowerFrostJab * | a cold punch; ice snaps shut round the fist mark |
| PowerPepperBurst * | a red hot stream, then fire that stays |
| PowerBladeRoll * | it rolls through; three clean white cuts appear late |
| PowerCheeseWall * | melted cheese rises, stretches and sets into a wall |
| PowerSugarRush * | fizz, lightning and speed lines all over it |
| PowerDragonBreath * | a pink fire cone with seeds in it |

**Combo powers in battle**

| Effect | What the player sees |
|---|---|
| PowerSnackToss * | mixed snacks rain on the foe |
| PowerLunchSlam * | a giant burger-sized hit mark |
| PowerStreetFeast * | a table of light lands; plates burst in a ring |
| PowerSweetSlip * | a frozen banana slide sweeps the foe off its feet |
| PowerSnackBox * | a gift box of light opens, snacks heal it |
| PowerSpicyTaco * | a burning taco spins like a blade, comes back |
| PowerFireRoll * | a black and red wheel of fire leaves a burning line |
| PowerPartyNight * | coloured spots, notes and confetti on the beat |
| PowerTropicalInferno * | a volcano of fruit and fire opens under the foe |

**Battle moments**

| Effect | What the player sees |
|---|---|
| Enter | a big drop falls from the sky and it unfolds out of the splash |
| Windup * | light gathers in its chest: the cue to dodge |
| Charging * | rising rings and sparks while it charges |
| DashIn * | speed lines and a ring behind it |
| DashAway * | a puff and a line of petals where it was |
| DodgeStep * | a quick side streak |
| PerfectDodge * | time seems to stop: a bright ring and a clear flash |
| Counter | the bell dips in, stretches and flings the blow back |
| Hurt * | a hit star and flying bits |
| StrongHit * | a big gold hit star, cracks in the floor, flying petals |
| WeakHit * | a small dull puff |
| Blocked * | a shield plate lights where it was hit |
| Clash * | two lights push against each other, sparks everywhere |
| SwapOut * | it turns into light and shoots up |
| SwapIn * | light falls down and it stands in it |
| KnockedOut | it pops, shrinks and a single bubble floats away |
| Win | a fountain, a rainbow of bubbles and raining petals |
| Lose * | a small grey rain cloud |

**Status effects**

| Effect | What the player sees |
|---|---|
| StatusBurn * | flames sit on its back, smoke above |
| StatusStun | three bubbles circle the bud, a star in each |
| StatusShield | it closes like a tulip inside a pearl of water |
| ShieldBreak | the pearl bursts like a soap bubble |
| StatusHeal * | plus signs rise in a ring of light |
| StatusBoost * | arrows climb round it and its core burns |
| Cleanse | a ring of clean water flies off and the flames hiss out |

**Weather in battle**

| Effect | What the player sees |
|---|---|
| WeatherHelps * | the weather flows into it, arrow up |
| WeatherHurts * | the weather presses it down, colour drains |

**Mutations.** A mutation recolours every effect above and swaps its shapes, and adds four of its own.

| Mutation | Gain | Aura | Step | Signature |
|---|---|---|---|---|
| Overgrown | vines spiral up and a flower bursts open | leaves fall, fireflies float | a flower opens and wilts | a grove grows for one second and bows |
| Gilded | a sheet of gold sweeps over it, coins ring | gold glints wink on and off | a gold print melts away | a tidal wave of coins |
| Toxic | it swells, then bursts in green goo | bubbles rise, purple gas leaks | a sticky splat that smokes | three sacs blow, one, two, three |
| Ancient | a ring of signs stamps the floor, stones close and turn | signs circle slowly, sand falls | a glowing sign and dust | everything falls apart and rebuilds round a flame |
| Frozen | frost closes it in a block, which shatters and hangs | snow falls round it, mist pours down | a patch of ice that cracks | spears fire out in a star; green northern lights |
| Mecha | sparks and arms weld plates on, lights switch on | a scan line runs up it, steam puffs | a square mark, sparks and steam | it comes apart and slams back together |
| Voidtouched | a black hand closes over it and opens with eyes in it | ink runs upward; eyes open and close | its shadow moves before it does | every eye opens at once and colour drains |
| Cosmic | stars rush in to a dot, then a small big bang | planets circle, star dust drifts | a ring opens in space | a planet crosses the sun; light returns with a flare |
| Prismatic | a white beam goes in, six colours come out | glints in every colour | each step stamps a colour and rings | colours slam back one per beat |
| Celestial | a soft beam lifts it, wings of light fold and open | feathers sink, a warm halo glows | a small step of light | dusk, one bell, then light rolls out in rings |
