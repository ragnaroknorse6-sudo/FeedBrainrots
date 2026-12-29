# 003 Cometclaw: complete creature file

Common, Ice. A small crab-turtle whose claws grow until it can catch a comet in them.
Egg: Frostshell. Baby: Frostnip. Grown: Shardback. Apex: Cometclaw.
The master design is your crystal crab-turtle reference (it is not in the project folder, so the looks here come from docs/DESIGN_BOOK.md; if your picture differs, the picture wins).

**Contents:** 1 Skeleton, 2 Stages, 3 Everyday animations, 4 Evolution, 5 Powers, 6 Food, combos and status effects, 7 How to make the images, 8 Normal look, 9 Its 10 mutations at all 4 stages, 10 Build notes, 11 Built VFX.

Names of all its pictures, models and clips: [RESOURCES.md](RESOURCES.md).

## 1. Skeleton
**Creature: `Master_Quadruped`, the same locked 18 bones as 001 Lunar Drakino. No new bones.** The front legs are the claws; it walks on its back legs and knuckles, like a gorilla with pincers.

```
RootBone                 whole body: jumps, slides, spins on the shell
└ HipBone                weight, waddle
  ├ SpineBone            shell and crystals, chest core
  │ ├ HeadBone           face: looks out, pulls back into the shell
  │ │ └ JawBone          chew, shout
  │ ├ LeftFrontLeg  └ LeftFrontFoot     left arm, left claw
  │ ├ RightFrontLeg └ RightFrontFoot    right arm, right claw
  │ ├ LeftWing1     └ LeftWing2         not used, it has no wings
  │ └ RightWing1    └ RightWing2        not used
  ├ TailBone                            short tail
  ├ LeftBackLeg     └ LeftBackFoot
  └ RightBackLeg    └ RightBackFoot
```

**How the claws work:** the rig has one bone for each claw, so a pincer cannot open and close by itself. Each claw is modelled a little open, and the action is the two claws hitting each other: the **clap**, its signature move.
**How it hides:** HeadBone slides back under the shell, the legs fold, and RootBone drops until the shell sits on the floor.
**Egg: `Master_Egg`:** RootBone (nest, floor) and ShellBone (shell, band, top crystal).
**Attachments:** GroundAttachment, ChestAttachment (core and aura), MouthAttachment, LeftHandAttachment and RightHandAttachment (between the pincers of each claw). The egg has Ground and Chest only.
**Mutation parts never add bones.** Shell towers, trees and crests follow SpineBone, masks and hats HeadBone, claw pieces FrontFoot, tail pieces TailBone. Floating parts (planets, drones, shells, shards) are separate small meshes moved by script.

## 2. Stages
| Stage | Model | Levels | Height | Shape | Character | Triangles |
|---|---|---|---|---|---|---|
| 1 Egg, Frostshell | Egg | before hatching | 3 | white-blue egg, one tall crystal on top, a comet band round it, nest of snow | shivers | under 1,500 |
| 2 Baby, Frostnip | Stage1 | 1-4 | 2.5 | round shell, big eyes, two small claws, one crystal bump | brave and clumsy | under 4,500 |
| 3 Grown, Shardback | Stage2 | 5-8 | 3.5 | three shell crystals, broad claws, low heavy body | picks fights | under 4,500 |
| 4 Apex, Cometclaw | Stage3 | 9-10 | 5 | tall crystal crest, two enormous claws, wide shell | a wall that moves | up to about 10,000 |

Heights are in studs and are my suggestion.
**Normal colours:** deep navy skin #1B2A5C, snow shell #EAF6FF, ice crystal #7FE3FF, comet white #FFFFFF, warm amber eyes #FFB02E.
**Common rule kept:** one simple feature (the claws) and at most two glow spots: the chest core and, on the Apex, the crest crystal. The wild effects belong to the mutations.

## 3. Everyday animations (30 frames per second)
It is heavy. The body leads, the shell follows 3 frames later, the claws land last and hardest.

| Clip | Frames | Bones that carry it | Baby | Grown | Apex | Effect |
|---|---|---|---|---|---|---|
| Idle | 60 loop | Spine up and down, Head turns, front feet tap | taps its claws together, looks at them, pleased | rolls its shoulders, cracks its neck | breathes slowly, claws resting on the ground | cold breath every 2 seconds |
| Walk | 30 loop | back legs, Hip sways, claws swing | waddles, tips forward onto its face, goes on | swagger, claws dragging | heavy, each claw planted like a pillar | frost print under each step |
| Run | 20 loop | Root tilts, legs push together | falls on its belly and slides, legs still running | gallops on its knuckles | charges behind both claws like a snow plough | two trails of ice dust from the claws |
| Happy | 45 loop | Root spin, claws up | lands on its back and spins like a top | claps over its head and stamps | slow, proud clap, floor shakes | snowflakes burst out of each clap |
| Eat | 50 | head dip 1-12, Jaw chews 13-38, swallow 39-50 | holds the food in both claws, face first | cracks it open on its own shell | crushes it in one claw, catches the pieces | the food's own effect at frame 39 |
| Egg idle | 40 loop | ShellBone tilt | | | | comet runs round the band, frost breathes on the shell |
| Egg wobble | 24 | ShellBone, RootBone hop | | | | tapping from inside, snow falls off the top |
| Egg hatch | 30, `TriggerVFX` at 18 | ShellBone | | | | frost creeps up, the shell shatters as ice |

**Battle clips (24 frames each):**

| Clip | Motion | Marker |
|---|---|---|
| Ability_Free | one claw pulls back 1-6, short punch 7-11, shakes the claw as if it hurt 12-24 | `TriggerVFX` at 7 |
| Ability_Melee | both claws wide 1-7, clap together in front 8-12, dragged back by their weight 13-24 | at 8 |
| Ability_Ranged | claws close round a growing light 1-9, thrown open to fire 10-14, slides backward 15-24 | at 10 |
| Ability_AoE | stands up on its back legs 1-10, both claws slam down 11-15, shell bounces after it 16-24 | at 11 |

## 4. Evolution
| Change | Animation | Effect |
|---|---|---|
| Egg to Baby (60 frames) | three hard knocks from inside, each moves the egg a step 1-18; frost climbs the shell until it is white 19-29; shatters at 30; the baby slides out on its belly, right across the floor, turns, and slides back | ice pieces hang in the air for a beat, each with a tiny light, then fall and ring like glass |
| Baby to Grown (75) | pulls into its shell and shivers 1-20; the shell spins on the spot faster and faster 21-29; swap at 30 while fully white; three crystals come up with three clicks at 38, 46 and 54; the new claws punch out left, right | a ring of snow spins up from the floor, each click sends out a ring of frost |
| Grown to Apex (90) | looks up, a comet is coming 1-20; it opens its claws and braces 21-29; catches it at 30 in the flash, swap; is pushed back, digs in, holds 31-60; crushes it slowly, and the crest grows up like a crown 61-90 | white-blue comet trail, crater, a wall of snow, a huge snowflake of light burned into the floor |

A mutation keeps these moves and swaps in its own material, colours and gain effect.

## 5. Powers
| Power | Stats | Clip | What happens |
|---|---|---|---|
| Bonk (basic) | 30, no cooldown | Ability_Free | a short claw punch; a puff of snow and a white star |
| Icicle Toss (element 1) | 100, 8 s | Ability_Ranged | the claws squeeze a spear of ice out of the air and throw it like a comet; it sticks, cracks and bursts into splinters (`Orb_Comet`) |
| Deep Freeze (element 2, level 5) | 80 and Stun for 2 s, 15 s | Ability_AoE | the slam sends a crack of blue light to the target, a block of ice closes round it, and it can still be seen blinking inside (`Pillar_Nova`) |
| Food and combo powers | from the food | Free, Melee, Ranged or AoE | use the Ice colours #7FE3FF and #FFFFFF, or its mutation's |
| Ultimate move | clip only, no power uses it yet | Ability_Ultimate 36f | jumps into its shell and up out of the picture 1-12, a point of light in the sky 13-18, lands as a comet, claws first 19-24, stands in the crater in falling snow 25-36 |

Strong against Nature and Wind. Weak to Fire and Metal. Snowstorm helps it, Heatwave hurts it.

## 6. Food, combos and status effects
It is Common, so it eats the ten Common and Rare foods. **Legendary food is locked for it (your decision, 2026-12-29)**, and with it Genesis, Supernova, Eclipse, Nebula, Singularity and the combos Cosmic Diner, Starfall and Big Bang.

**What it does with each food. The effect fires on the swallow, frame 39 of Eat.**

| # | Food | Power | Eating animation | Swallow effect |
|---|---|---|---|---|
| 1 | Bread Crumb | Crumb Toss | tries to pick up one crumb with huge claws, fails three times, licks the floor | crumbs bounce about inside the shell like popcorn and shoot out of the top |
| 2 | Taco | Shell Up | compares the taco shell with its own shell, nods with respect, bites | its shell flashes gold in the shape of a taco and rings when tapped |
| 3 | Banana | Slip Kick | squeezes it, the banana flies up, it catches it in its mouth | steps on the peel, does a full spin on its shell, comes up with one claw raised |
| 4 | Noodles | Slurp | uses its claws as scissors, cuts them all to the same length, very pleased | the last noodle goes round the shell like a scarf and is slurped away |
| 5 | Ice Cream | Frost Jab | it is an ice creature: it swallows the whole thing, cone too, and wants more | no brain freeze at all; its breath puts snow on the player's side of the screen for a moment |
| 6 | Hot Sauce | Pepper Burst | one drop on the tongue, stares, runs on the spot | its shell melts like a candle for a second, steam explodes, it freezes solid again |
| 7 | Sushi | Blade Roll | juggles two pieces, claps them flat, eats the sandwich | both claws draw one crossed cut of white light, and a snowflake falls in four pieces |
| 8 | Pizza | Cheese Wall | cuts eight perfect slices, eats them in one stack | cheese runs down the shell and sets into a golden wall in front of it |
| 9 | Energy Soda | Sugar Rush | cannot open the can, bites through the middle | claws clap by themselves, faster and faster, until they glow, and pull it off the ground |
| 10 | Dragon Fruit | Dragon Breath | cracks it like a nut and finds it beautiful, then eats it | pink fire and blue ice come out together, twist into a spiral and make a rainbow cloud |

Lucky Taco (from the pack, no power): a four-leaf clover freezes in a snowflake over its head and shatters into green glitter.

**Combo unlock (45 frames): the foods circle its shell 1-14, are clapped together at 15, it hides in its shell and shakes 16-30, then bursts out with the effect 31-45.**

| Combo | Foods | What it does | Effect |
|---|---|---|---|
| Street Feast | Taco, Noodles | turns its shell into a hot plate and cooks on it | a little street stall folds open on its back, lamps, steam, plates fly out in a ring |
| Sweet Slip | Banana, Ice Cream | slides past on its belly, steering with one claw | a banana-yellow ice track curls up into a loop and throws the target off its feet |
| Snack Box | Bread Crumb, Taco, Banana | opens its shell like a lunch box and offers it round | snacks hop out in a line, each leaves a green plus sign |
| Spicy Taco | Taco, Hot Sauce | throws the burning taco like a discus | a spinning shell of fire skips over the floor three times |
| Fire Roll | Hot Sauce, Sushi | pulls into its shell and rolls | a black and red burning wheel, sparks where it bites the ground |
| Party Night | Pizza, Energy Soda | breakdances on its shell | the crystals throw coloured spots, floor tiles light under it in time |
| Tropical Inferno | Banana, Dragon Fruit | sunglasses on, claps like maracas, then slams | a volcano with a palm tree on it rises and throws burning fruit |

**Status effects (animation of the body, then the effect):**

| Status | Body | Effect |
|---|---|---|
| Burn | sits in its own snow and hisses | small flames on the shell, drops run down, steam |
| Stun | the head goes in, one claw stays out, limp | three ice cubes circle the shell and clink |
| Shield | both claws close in front of its face like a gate | a six-sided ice wall turns round it and cracks as it ends |
| Heal | puffs up, cracks in the shell close | blue snowflakes rise and turn into small plus signs |
| Boost | bangs its claws on its chest | white-blue arrows of frost climb, breath comes in fast puffs |
| Cleanse | shakes snow off like a dog | a clean ring of snow sweeps out and the flames go out |

## 7. How to make the images
Every prompt is complete: paste one, get one image.
1. **Normal look first (section 8).** For the Egg, Baby, Grown and Apex attach your crab-turtle reference as image 1.
2. Fix one thing per message, for example: "Make the claws twice as large. Keep everything else identical."
3. **Then the mutations (section 9).** Attach your finished normal picture of the same stage as image 1. This keeps it the same creature in all ten.
4. When you love one, paste this in the same chat to get the picture I build from:

> Show exactly this creature again as a model sheet for a 3D artist: front three-quarter view, relaxed standing pose, both claws held a little away from the body and slightly open, legs apart, head fully out of the shell. Keep every shape, ornament, colour and surface pattern identical. Show only the solid creature with empty space around it: no detached pieces, particles, beams, smoke or floor effects. Even neutral studio light, plain mid-grey background.

(For an egg, replace the pose words with "upright on a plain floor".)

## 8. Normal look

**Egg: Frostshell**
> Design a creature egg for a video game, the egg of the crab-turtle in image 1. Use the colours of image 1, moved toward navy, snow white and ice blue. The shell is thick, white-blue and frosty, with big chunky six-sided plates like a turtle shell, and blue light showing in the lines between them. One tall, clear, sharp ice crystal stands on top. Round the middle runs a wide navy band with a small bright comet racing along it, its tail going almost all the way round. The egg sits in a nest of packed snow and broken ice. One plate at the front has been pushed out a little from inside, and a tiny navy claw is feeling round the edge of the hole. The core glows through that hole and is the brightest point. Frost smoke rolls down the sides. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong ice blue rim light, dark navy background.

*Animation and VFX:* The claw finds the loose plate, pulls it back like a door and shuts it. Knock, knock. The comet jumps with each knock and leaves a line of frost, which melts before it comes round again.

**Baby: Frostnip**
> Redesign the crab-turtle in image 1 as a baby pet for a video game. Cute and funny. It has a round snow-white shell like a snowball, with one stubby blue crystal bump on top. The body is chubby and navy blue with a pale blue belly. A big round head with two huge amber eyes and a tiny smile with one tooth. Exactly two short arms that end in small round claws, and two short back legs. One claw has caught its own other claw, and it is staring at them, very confused. Frost on its cheeks like freckles, a snowflake melting on its nose. It has just slid in and left a track in the snow behind it. The glowing core in its chest is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong ice blue rim light, dark navy background.

*Animation and VFX:* It pulls, both claws come free, and it falls on its back and rocks like a bowl. The legs kick, it spins twice, stops, and claps for itself. The clap makes one tiny snowflake, and it gasps.

**Grown: Shardback**
> Redesign the crab-turtle in image 1 as the young, stronger form of a pet for a video game. Cocky and dangerous. The body is low, wide and muscular, dark navy, standing on two strong back legs and one planted claw. The snow-white shell has thick angular plates and exactly three big sharp ice crystals along the ridge, leaning back. Two broad heavy claws with jagged ice-blue inner edges; one is raised and drags an arc of ice dust through the air. Amber eyes, one eyebrow up, a crooked grin with a chipped tooth, a pale scar across the shell. Frost armour on its elbows and brow. The glowing core in its chest is the brightest point. Broken ice jumps up from the ground where its claw has hit. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong ice blue rim light, dark navy background.

*Animation and VFX:* It cracks its neck left, right, and calls you closer with one claw. A slam: three spikes of ice shoot up in front of it, one, two, three, and it blows the snow off its claw.

**Apex: Cometclaw**
> Redesign the crab-turtle in image 1 as the key art of a final boss pet for a video game. Huge, heavy and overwhelming. The two claws are gigantic, each larger than its body, dark navy and snow white with thick jagged edges of clear blue ice, trailing cold white fire like comets. One claw is raised over its head and the other is smashed into the ground. The shell is a wide snow-white fortress of layered plates with a tall crest of sharp ice crystals rising from it like a frozen explosion. A strong turtle head with a heavy brow, a beak-like jaw and burning amber eyes. Only two things glow: the core in its chest, the brightest point, and the tallest crystal of the crest. It stands in a fresh crater with a ring of snow and broken ground flying outward. Low camera looking up, three-quarter view, whole body and both claws in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong ice blue rim light, dark navy background.

*Animation and VFX:* It opens its arms, very slowly, and the snow in the air is drawn in between the claws. It holds. Then the clap: no sound for one frame, a white flash, and a wall of snow rolls out in a ring. The crest rings like a bell after it.

## 9. Mutations
The creature gets the mutation from its first serving of the food, or from a lucky roll. It keeps the mutation and the power, and the mutation grows with it. Each one has a shared set of moves, colours and a gain moment, and then its own look and its own animation at every stage.


| # | Mutation | Food | Power from that food | Idea |
|---|---|---|---|---|
| 1 | Overgrown | Bread Crumb | Crumb Toss | A walking hill: a whole forest woke up on its back and it is proud of every tree. |
| 2 | Gilded | Taco | Shell Up | A living treasure vault, and it bites anybody who tries the lock. |
| 3 | Toxic | Banana | Slip Kick | A leaking barrel that learned to walk and thinks it smells wonderful. |
| 4 | Ancient | Noodles | Slurp | A fortress that has guarded one door for ten thousand years and forgot which door. |
| 5 | Frozen | Ice Cream | Frost Jab | It was cold before. Now something huge and prehistoric is frozen inside it, and it is thawing. |
| 6 | Mecha | Hot Sauce | Pepper Burst | A siege tank with eight gears, two hammers and a very short temper. |
| 7 | Voidtouched | Sushi | Blade Roll | The shell is empty. Something moved in, the way a hermit crab does. |
| 8 | Cosmic | Pizza | Cheese Wall | The comet it was named after finally landed, and it caught it. |
| 9 | Prismatic | Energy Soda | Sugar Rush | A walking crystal cave, and somebody turned on the lights inside. |
| 10 | Celestial | Dragon Fruit | Dragon Breath | The old gatekeeper of heaven: it carries the gate on its back. |

### 9.1 Overgrown (Bread Crumb)
**A walking hill: a whole forest woke up on its back and it is proud of every tree.**

**Colours:** moss #5F9B3A, bark #5A3B22, sap glow #C8FF4A, mushroom red #E8402F.

**Everyday moves:** Idle: trees on its shell sway and drop leaves. Walk: grass springs up in each footprint. Run: it tucks in and rolls downhill as a ball of moss. Eat: it plants the food on its shell, and a bush grows and drops it back as fruit.

**Moment it gains the mutation (30 frames):** Moss races up its legs (1-12), it pulls into the shell and the shell becomes a round green hill (13-18), then a tree shoots out of the top and it pops its head out underneath (19-30).

**Its powers:** Icicle Toss becomes a spinning pine cone that sticks, sprouts and bursts into thorns. Crumb Toss and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its top crystal, middle band and nest, and change the rest as described. The shell is a round boulder of moss and bark, split by zigzag cracks full of lime light. The band is a thick braided vine with red mushrooms growing along it like buttons. The nest is a bowl of twisted roots holding wet earth, ferns and one surprised snail. The crystal on top has turned into a fat sapling trunk with a single huge leaf, and a golden-green seed blazes inside a hole in the trunk, the brightest point. Two tiny leaf-shaped claws have already poked out at the sides. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong bright lime rim light, dark forest green background.

*Animation and VFX:* The two claws feel around, find the snail, pat it, and slip back in. The big leaf turns to follow the light. Hatch: the roots pull in opposite directions, the boulder splits like a nut, and the baby rolls out wearing the leaf as a hat.

**Baby**
> Redesign the baby crab-turtle in image 1. Keep its round shell, big head, huge eyes, two small claws and two short back legs, and change the rest as described. Cute and funny. The shell is a soft round tuft of moss with daisies on it, one much too tall and wobbling. The claws are two chubby green buds that have not opened. The skin is pale young wood with rings like a tree stump on the cheeks. A caterpillar is asleep on its nose and it is holding its breath so as not to wake it, eyes crossed, cheeks puffed. Lime light glows through the gaps under the shell. The seed in its chest is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong bright lime rim light, dark forest green background.

*Animation and VFX:* It lets its breath out, the caterpillar bounces away like a spring, and the shock makes all the daisies fire their petals at once. It then waters itself with its own tears and a new daisy grows.

**Grown**
> Redesign the young crab-turtle in image 1. Keep its low wide body, shell with three big spikes on the ridge, two broad claws and two back legs, and change the rest as described. Cocky and dangerous. The shell is stacked bark plates with three crooked trees growing where the crystals were, their roots gripping the plates like fingers. Lime sap glows between the plates and runs down in bright drops. The claws are heavy carved wood, one shaped like an axe head, wrapped in thorned vines. Red mushrooms with glowing gills stand along the spine. A beard of moss hangs from the chin. Its amber eyes are narrow under a brow of bark. The seed behind its chest plates is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong bright lime rim light, dark forest green background.

*Animation and VFX:* It hammers one claw into the ground, and a row of wooden spikes runs forward, each sprouting one leaf at the end. The trees lean back with the swing and spring forward after it.

**Apex**
> Redesign the crab-turtle in image 1 as the key art of a final boss pet. Keep it readable as the same crab-turtle with a wide shell, a tall crest and two gigantic claws, and change the rest as described. Huge and overwhelming. The shell is a small mountain covered in ancient forest: giant trees with glowing lime veins, a waterfall that pours over one side, birds circling the tops. The crest is one colossal twisted tree with a crown of red leaves wider than the body. The two claws are huge living tree trunks that end in snapping wooden jaws full of thorns, one raised and one planted deep in the ground. Roots have burst out all round it, lifting pieces of road. Its face looks out from under a stone arch of roots, eyes like lanterns. The seed burns in its chest like a green sun. The core in its chest is the brightest point. Low camera looking up, three-quarter view, whole body and both claws in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong bright lime rim light, dark forest green background.

*Animation and VFX:* It lowers itself and the forest goes quiet; for a moment it is only a hill. Then the ground shakes, it stands up under the trees, every leaf turns lime, and the claws clap so that a ring of saplings shoots up all round it and bends away in the wind of the blow.


### 9.2 Gilded (Taco)
**A living treasure vault, and it bites anybody who tries the lock.**

**Colours:** molten gold #FFC428, white-hot #FFF3B0, emerald #12B76A, black iron #1A1614.

**Everyday moves:** Idle: locks on the shell click and turn. Walk: coins jingle inside it with each step. Run: the shell shuts and it rolls like a giant coin. Eat: it weighs the food in one claw, nods, turns it to gold and drops it through a slot in its shell.

**Moment it gains the mutation (30 frames):** Gold pours up out of the floor round its feet (1-12), it closes in a solid gold cube with a stamp on it (13-18), then the stamp turns like a dial and the cube opens as shell and claws (19-30).

**Its powers:** Icicle Toss becomes a huge spinning coin that rolls on its edge, hits, and lands heads up with a flash. Shell Up and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its top crystal, middle band and nest, and change the rest as described. The shell is a round golden safe with engraved snowflakes, thick hinges, and gold melting slowly from the lower seam. The band is a ring of number dials that turn by themselves. The nest is a heap of coins, goblets and green gems, still sliding. The crystal on top is one gigantic cut emerald in a gold claw setting, blazing from inside, the brightest point. Through the round keyhole in the front, one suspicious eye looks out. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep crimson black background.

*Animation and VFX:* The eye watches the player, sees them look at the coins, and a small gold claw comes out of the keyhole and pulls the nearest coins closer. Hatch: the dials spin, three heavy clicks, the door swings open and the baby sits inside on its first coin.

**Baby**
> Redesign the baby crab-turtle in image 1. Keep its round shell, big head, huge eyes, two small claws and two short back legs, and change the rest as described. Cute and funny. The shell is a shiny golden piggy bank with a coin slot, and a coin is stuck halfway in it. The claws are two tiny gold crab claws, both squeezing the same enormous emerald. A price tag hangs from one leg. Its cheeks are round and mirror-bright and you can see the room in them. One leg stands in a puddle of melted gold. It looks up with giant amber eyes, daring anyone to take the gem. The green light in its chest is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep crimson black background.

*Animation and VFX:* It shakes itself to hear how rich it is, the stuck coin drops in with a ding, and it is so happy that it falls on its back and rocks there, legs waving, still holding the gem.

**Grown**
> Redesign the young crab-turtle in image 1. Keep its low wide body, shell with three big spikes on the ridge, two broad claws and two back legs, and change the rest as described. Cocky and dangerous. The shell is plated like a knight's shield in engraved gold, with three tall emerald spikes in crown settings. White-hot gold shows at each joint. The claws are big golden gauntlets, one edge ground sharp as a sword, with heavy rings on the pincers. Black iron chains with padlocks cross the shell. A gold tooth shines in its crooked smile. Coins are pressed into the belly plates like scales. The emerald in its chest, behind a small iron grille, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep crimson black background.

*Animation and VFX:* It flips a coin off one claw, catches it on the other, looks at it and grins. Then it slams both claws down, the padlocks jump, and all the emeralds flash in order, left to right.

**Apex**
> Redesign the crab-turtle in image 1 as the key art of a final boss pet. Keep it readable as the same crab-turtle with a wide shell, a tall crest and two gigantic claws, and change the rest as described. Huge and overwhelming. The shell is a colossal royal vault with its great round door swung open, and golden light, rivers of coins and floating crowns pour out from inside. The crest is a wall of giant emerald blades set in gold, like a peacock tail. The two claws are monstrous golden presses, engraved with kings and snowflakes, edges white-hot and dripping. Green silk banners stream from black iron spears on its back. Its face wears a gold war mask with a broken horn. It stands on a mountain of treasure that melts into a pool under its weight. The emerald heart lights the inside of the vault. The core in its chest is the brightest point. Low camera looking up, three-quarter view, whole body and both claws in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep crimson black background.

*Animation and VFX:* The door slams shut and everything goes dark but one line of light round the edge. The dials turn: click, click, click. The door bursts open, a tidal wave of coins rolls over the floor, freezes in mid-air, and is pulled back in as it claps its claws.


### 9.3 Toxic (Banana)
**A leaking barrel that learned to walk and thinks it smells wonderful.**

**Colours:** acid green #A6FF1F, warning yellow #FFE21A, gas purple #8A3FD1, tar black #15101C.

**Everyday moves:** Idle: the shell bubbles like a pot and the lid rattles. Walk: its feet stick and come loose with a pop. Run: it slips on its own slime and slides, spinning. Eat: it drops the food into the shell, stirs with one claw, and drinks the soup.

**Moment it gains the mutation (30 frames):** Its shell swells with gas (1-12), it lifts off the ground like a balloon, cheeks tight, legs kicking (13-18), then it lets go, whizzes about and lands dripping and glowing (19-30).

**Its powers:** Icicle Toss becomes a barrel-shaped blob that bounces twice and bursts into a purple cloud. Slip Kick and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its top crystal, middle band and nest, and change the rest as described. The shell is a round, half-melted barrel of see-through green slime with yellow and black warning stripes sliding off it. Three-eyed fish skeletons float inside. The band is a rusty pipe that leaks purple gas at every joint. The nest is a crushed oil drum full of bubbling sludge. The crystal on top is a swollen glass flask boiling with yellow acid, the brightest point. A rubber duck in the sludge is slowly dissolving and still smiling. Smoke rises where drops touch the floor. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong purple rim light, dark violet black background.

*Animation and VFX:* The flask boils over, a drop runs down and eats the last warning stripe. The egg shivers and giggles. Hatch: the pipe pops off, spins round the room hissing, and the egg sags and melts until the baby is wearing it.

**Baby**
> Redesign the baby crab-turtle in image 1. Keep its round shell, big head, huge eyes, two small claws and two short back legs, and change the rest as described. Cute and funny. The shell is a wobbling dome of green jelly, and the last things it ate are floating in it: a sock, a fork, a fish bone. The claws are two sticky blobs stuck to each other, and it is pulling to get them apart. A bucket sits on its head. Slime drips from its nose. A cloud of purple gas rises from behind it and it is looking at the player as if they did it. Its body is a chubby yellow-green, with darker spots like a poison frog. The acid light in its chest is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong purple rim light, dark violet black background.

*Animation and VFX:* The claws come apart with a twang and slap it in the face. The jelly shell keeps wobbling after it stops, so it has to hold it still. Its hiccups make green rings.

**Grown**
> Redesign the young crab-turtle in image 1. Keep its low wide body, shell with three big spikes on the ridge, two broad claws and two back legs, and change the rest as described. Cocky and dangerous. The shell is cracked black plates pushed apart by three yellow poison sacs that glow and pulse out of step. Green slime runs from under them and hangs in strings. One claw is bare black bone wrapped in slime; the other is swollen huge, spotted and ready to burst. Broken pipes stick out of its back and breathe purple gas. A cracked gas mask covers half its grin. The feet melt small holes wherever they stand. The bubbling core shows through a hole in its chest plate and is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong purple rim light, dark violet black background.

*Animation and VFX:* It snaps the big claw, a bubble of acid squeezes out, floats, and pops on the floor, and a green flame runs along the splash. One sac sprays by accident and it slides sideways, claws digging in.

**Apex**
> Redesign the crab-turtle in image 1 as the key art of a final boss pet. Keep it readable as the same crab-turtle with a wide shell, a tall crest and two gigantic claws, and change the rest as described. Huge and overwhelming. The shell is a ruined chemical plant: leaning chimneys pour out purple smoke, glass tanks of green acid crack and spill, warning lights turn. The crest is a crown of burst pipes that spray poison like a fountain. Slime runs down its sides in curtains and a second mouth has opened in it. The two claws are giant dripping jaws of black bone and jelly, so heavy that they drag. Its eyes are three, all yellow, all different sizes. It wades through a boiling swamp that is swallowing a truck. The acid core lights the smoke from below. The core in its chest is the brightest point. Low camera looking up, three-quarter view, whole body and both claws in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong purple rim light, dark violet black background.

*Animation and VFX:* It sinks until only the chimneys stand out of the swamp. Bubbles, then nothing. The chimneys blow one, two, three purple rings, the swamp bulges and it bursts up through it, claws wide, and the slime rains back down and hisses.


### 9.4 Ancient (Noodles)
**A fortress that has guarded one door for ten thousand years and forgot which door.**

**Colours:** granite #8D8878, sand #D3B98A, rune blue #35D6FF, old copper #4E8A78.

**Everyday moves:** Idle: its runes light up in a slow line, like a thought. Walk: stone grinds on stone, dust falls at each step. Run: the shell drops flat and it slides like a heavy sled. Eat: it lays the food on its shell altar, waits, and the food sinks into the stone.

**Moment it gains the mutation (30 frames):** Sand blows in and buries it (1-12), a stone tablet with its picture stands there (13-18), then the tablet's eyes light up and it breaks out through its own picture (19-30).

**Its powers:** Icicle Toss becomes a square stone block with a glowing rune that slams down and leaves its mark on the floor. Slurp and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its top crystal, middle band and nest, and change the rest as described. The shell is a round granite boulder carved with a spiral of little crab-turtles walking up to the top, rune-blue light running in the lines. The band is a ring of copper gone green, with a sun, a moon and a comet on it. The nest is a broken stone well filled with sand. The crystal on top is an old stone tower with a tiny window, and a blue fire burning in it, the brightest point. Small stones float round the egg and roots hold one crack closed. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong turquoise rim light, dusty dark brown background.

*Animation and VFX:* The carved crab-turtles walk one step round the spiral each time the fire flickers. Hatch: they reach the top, the tower sinks in like a button, a deep gong sounds, and the boulder opens along the spiral like a peeled orange.

**Baby**
> Redesign the baby crab-turtle in image 1. Keep its round shell, big head, huge eyes, two small claws and two short back legs, and change the rest as described. Cute and funny. The shell is a small stone hut with a crooked chimney, a door and one lit window, and a bird's nest on the roof. The claws are two mossy bricks. The face is a round pebble with painted warrior stripes that it has clearly drawn on itself. A stone beard, too big for a baby, is tied on with string. One leg is shorter than the others, so it has put a book under it. Blue light shines out of the cracks when it breathes. The fire in its chest is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong turquoise rim light, dusty dark brown background.

*Animation and VFX:* It knocks on its own shell, opens the little door, looks in, and shuts it again quickly. The beard falls off, it looks both ways, and puts it back on. Dust puffs from the chimney when it laughs.

**Grown**
> Redesign the young crab-turtle in image 1. Keep its low wide body, shell with three big spikes on the ridge, two broad claws and two back legs, and change the rest as described. Cocky and dangerous. The shell is a round watchtower wall with battlements, three stone standing pillars covered in blue runes, and arrows still stuck in it from an old war. The claws are two carved stone lion heads with copper teeth. A cracked copper war mask covers its brow. Broken chains hang from its legs. The plates float a little apart, blue light in the gaps, and turn slowly like a mill. Grass grows on one shoulder. The fire burns behind a barred gate in its chest and is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong turquoise rim light, dusty dark brown background.

*Animation and VFX:* It bangs the lion heads together, sparks fly, and the runes on all three pillars spin and stop on the same sign. A ghostly blue wall of old shields stands up in front of it for a moment.

**Apex**
> Redesign the crab-turtle in image 1 as the key art of a final boss pet. Keep it readable as the same crab-turtle with a wide shell, a tall crest and two gigantic claws, and change the rest as described. Huge and overwhelming. The shell is a whole lost citadel: walls, stairs, broken towers and a great dome, blue fire in every window, blocks floating off its edges. The crest is three colossal standing stones with a ring of burning runes turning between them like a gate, and stars can be seen through the gate. The two claws are giant stone gods' hands closed into fists, copper rings on each finger. Half of its stone face has broken away, and blue light in the shape of a younger face shines behind it. Sand pours from its sides like waterfalls. The fire in its chest throws the shadows of the towers across the sky. The core in its chest is the brightest point. Low camera looking up, three-quarter view, whole body and both claws in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong turquoise rim light, dusty dark brown background.

*Animation and VFX:* All the windows go dark, one by one. The gate stops. It kneels, and the ground answers with a knock. It knocks back with both fists, every window lights at once, and the gate opens with a blue beam that writes a giant rune on the floor.


### 9.5 Frozen (Ice Cream)
**It was cold before. Now something huge and prehistoric is frozen inside it, and it is thawing.**

**Colours:** glacier blue #0F4FA8, ice cyan #7FE3FF, snow #F7FDFF, aurora green #7DFFB8.

**Everyday moves:** Idle: a small snowstorm turns over its shell. Walk: the floor freezes and creaks. Run: it lies on its belly and slides like a curling stone. Eat: it freezes the food into an ice cube, polishes it, and swallows the cube whole.

**Moment it gains the mutation (30 frames):** Snow falls only on it, more and more (1-12), until there is only a snowdrift with two eyes (13-18), then the drift explodes and long clear spikes stand all over it (19-30).

**Its powers:** Icicle Toss becomes a spear of clear ice that pins the target's shadow and shatters. Frost Jab and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its top crystal, middle band and nest, and change the rest as described. The shell is a round piece of ancient glacier, clear as glass and deep blue in the middle, with a mammoth tusk, a feather and an old shoe frozen at different depths. The band is a frozen river that has stopped halfway round. The nest is jagged ice pushed up from the floor, like something fell from the sky here. The crystal on top is a giant snow crystal, six points sharp as swords, with green aurora light moving in it, the brightest point. A big dark eye is closed deep inside the ice, far too big for this egg. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* The aurora moves, and the big eye behind the ice opens a little, looks, and closes. The small egg shivers. Hatch: a deep crack, blue light, the ice slides apart in slabs, and out comes only a tiny baby, very pleased with itself.

**Baby**
> Redesign the baby crab-turtle in image 1. Keep its round shell, big head, huge eyes, two small claws and two short back legs, and change the rest as described. Cute and funny. The shell is a snow igloo with a small door and a lamp inside. The claws are two ice lollies, and it has licked one and its tongue is stuck to it. Its cheeks are bright pink and its eyebrows are made of frost. A woolly hat with a bobble hangs from the top of the igloo. A baby snowman has built itself on its back and is holding on. Its little legs are frozen to the ground in a puddle. The warm lamp light in its chest is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* It pulls its tongue, the lolly comes too, and it topples backward and slides away on the igloo like a sledge, spinning, snowman screaming. It leaves a perfect round hole in a snowbank.

**Grown**
> Redesign the young crab-turtle in image 1. Keep its low wide body, shell with three big spikes on the ridge, two broad claws and two back legs, and change the rest as described. Cocky and dangerous. The shell is dark glacier ice with three crooked towers of clear crystal, each with a bolt of aurora green trapped inside. A white mane of frozen wind sweeps back from its neck. The claws are twin axes of ice, clear at the edge and blue at the heart, notched from fights. Under the ice of the shell the dark shape of a much larger, older beast can be seen, with its claws in the same pose. Frozen breath pours from its mouth and falls. The eyes are white. The green light in its chest is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* It strikes, and the old beast in the ice strikes too, a beat later, and a second, bigger claw mark appears on the floor. The mane breaks off like glass and grows back in three clicks.

**Apex**
> Redesign the crab-turtle in image 1 as the key art of a final boss pet. Keep it readable as the same crab-turtle with a wide shell, a tall crest and two gigantic claws, and change the rest as described. Huge and overwhelming. The shell is a floating iceberg fortress, cut by glowing canyons, with towers of ice taller than its body and an avalanche always falling down one side. The crest is one immense comet of clear ice, stuck where it hit, with an aurora streaming from it across the whole sky. The two claws are glaciers with teeth, big enough to hold a house, cold smoke rolling off them. The ghost of the prehistoric beast, made of green aurora light, stands up out of the ice behind it with the same raised claws. The sea has frozen in mid-wave all round it. The green heart beats inside like something waking. The core in its chest is the brightest point. Low camera looking up, three-quarter view, whole body and both claws in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* It folds itself into the iceberg and the snow stops in the air. Something knocks from inside, once, twice. The aurora beast rises to its full height, both of them clap their claws together, and a white wall of snow crosses the arena and leaves everything coated in ice.


### 9.6 Mecha (Hot Sauce)
**A siege tank with eight gears, two hammers and a very short temper.**

**Colours:** white armour #EEF3F8, gunmetal #2B3440, reactor cyan #2FE6FF, hazard orange #FF7A1A.

**Everyday moves:** Idle: the engine turns over, vents open and shut. Walk: heavy hydraulic steps, the ground shakes. Run: the legs fold and tank tracks come down. Eat: a conveyor belt comes out, scans the food, stamps it OK and pulls it in; two chimneys puff.

**Moment it gains the mutation (30 frames):** The floor opens and it goes down on a lift (1-12), hammering, sparks and a loud drill from below (13-18), then it comes back up with new armour, and the last bolt screws itself in (19-30).

**Its powers:** Icicle Toss becomes a cannon shell that opens in the air into four small drills. Pepper Burst and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its top crystal, middle band and nest, and change the rest as described. The shell is a round armoured bunker of white plates and big orange bolts, with two plates open to show gears and glowing cyan cables. The band is a tank track that turns round the egg. The nest is a steel landing cradle on four hydraulic feet, with a warning light. The crystal on top is a glass reactor rod in a cage with cyan lightning inside it, the brightest point. A periscope sticks out and is looking straight at us. A sticker on the side shows a crab with a red line through it. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small orange accents rim light, dark steel blue background.

*Animation and VFX:* The periscope turns, sees the player, jumps, and dives down; then it comes up slowly on the other side. Hatch: a siren, the track speeds up, all the bolts shoot out like corks, and the bunker unfolds into a small workshop with the baby in the middle.

**Baby**
> Redesign the baby crab-turtle in image 1. Keep its round shell, big head, huge eyes, two small claws and two short back legs, and change the rest as described. Cute and funny. The shell is a small round robot vacuum cleaner with a cyan light ring and a face on the front made of dots. The claws are two mismatched tools: a spanner and a rubber plunger. The plunger is stuck to its own head. A wind-up key turns on its back. One wheel is missing, so it leans. A paper note that says nothing readable is taped to its side. Cables hang out like hair. It is proudly holding up a bolt that has clearly just fallen out of it. The reactor in its chest is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small orange accents rim light, dark steel blue background.

*Animation and VFX:* The key runs down, it slows, droops, stops. It reaches round, winds itself up, far too much, and shoots off, bouncing off the walls. The plunger comes off with a pop that knocks it over.

**Grown**
> Redesign the young crab-turtle in image 1. Keep its low wide body, shell with three big spikes on the ridge, two broad claws and two back legs, and change the rest as described. Cocky and dangerous. The shell is a sloped gunmetal tank hull with three missile tubes in place of the crystals, their doors half open, cyan light inside. The claws are giant hydraulic grabs with orange teeth and pistons as thick as its legs. Tracks run along the sides, and burnt exhausts smoke behind. Its visor is one long cyan slit with a scratch across it. Rows of small painted crabs count its victories. Bundles of cable show at the joints. The reactor spins behind an armoured window in its chest and is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small orange accents rim light, dark steel blue background.

*Animation and VFX:* It crosses the grabs, the pistons load with a hiss, and it punches so hard that the hull slides back on its tracks and the empty shells jump out. The visor plays a tiny victory pattern.

**Apex**
> Redesign the crab-turtle in image 1 as the key art of a final boss pet. Keep it readable as the same crab-turtle with a wide shell, a tall crest and two gigantic claws, and change the rest as described. Huge and overwhelming. The shell is a walking battle fortress, plate over plate of white and gunmetal armour opening like a flower to show the giant engine, spinning turbines, cranes and rows of cannons. The crest is a huge rail gun made of two blades of metal with cyan lightning jumping between them. The two claws are building-sized wrecking machines, one a crusher with orange teeth, one a drill made of three drills. Repair drones shaped like little crabs crawl over it with welding sparks. Searchlights cut through steam. The road breaks under its feet. The reactor has three rings and shines through every gap in the armour. The core in its chest is the brightest point. Low camera looking up, three-quarter view, whole body and both claws in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small orange accents rim light, dark steel blue background.

*Animation and VFX:* It folds itself up, plate by plate, into a perfect steel ball that rolls once round the arena and stops. Silence, one beep. It unfolds in a single wave from the feet up, slams the claws together, and the rail gun fires a cyan line straight up that parts the clouds.


### 9.7 Voidtouched (Sushi)
**The shell is empty. Something moved in, the way a hermit crab does.**

**Colours:** void black #0B0614, deep violet #30165A, magenta #FF2BD6, bone #CFC4DA.

**Everyday moves:** Idle: small things knock inside the shell. Walk: too many legs for a moment, then four again. Run: the shell stays where it is and the dark inside pours out ahead, then the shell appears round it. Eat: the shell opens like a mouth in the wrong place.

**Moment it gains the mutation (30 frames):** Its head goes into the shell and does not come back (1-12), the shell shakes, scratches, goes quiet (13-18), then many thin fingers come out round the edge, pull, and it is wearing itself again, wrongly (19-30).

**Its powers:** Icicle Toss becomes a black claw that comes up out of the target's own shadow and snaps shut. Blade Roll and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its top crystal, middle band and nest, and change the rest as described. The shell is pale bone violet, cracked, and hollow: through a round hole in the front there is only darkness with two far-off magenta lights in it, much farther away than the egg is deep. The band is a ring of small teeth, all the way round. The nest is a heap of other empty shells, each with a hole. The crystal on top is a black thorn with a magenta slit that opens like an eye, the brightest point. Long thin fingers hold the edge of the hole from inside. Dust falls upward round it. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The fingers tap, one after another, bored. The two far lights come nearer, blink, and are suddenly right at the hole. Hatch: a hand comes out, feels the floor, takes hold of the egg from outside and pulls it inside out.

**Baby**
> Redesign the baby crab-turtle in image 1. Keep its round shell, big head, huge eyes, two small claws and two short back legs, and change the rest as described. Cute and funny. The shell is black and shiny with one sticking plaster on it. The claws are two soft ink mittens. It has a sweet round face with big magenta eyes, but the face is slightly too high and has clearly been put on in a hurry. Under the edge of the shell, in the dark, a row of other small eyes look out, all excited. It holds up a drawing of a normal crab-turtle, to prove that it is one. One extra leg is hiding behind the others. The magenta light in its chest is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The face slips, a small hand from inside pushes it straight, and it smiles wider. The eyes under the shell giggle and it kicks the shell to make them stop.

**Grown**
> Redesign the young crab-turtle in image 1. Keep its low wide body, shell with three big spikes on the ridge, two broad claws and two back legs, and change the rest as described. Cocky and dangerous. The shell has split along the middle and is held open by long black fingers. Between the halves there is a deep violet dark with rows of magenta eyes going back and back. Three black thorns stand on the shell, leaning toward us. The claws are too long, with one joint too many, and end in hooks of pale bone. The head is an empty mask of the baby's face, hanging loose, with a brighter eye behind each eyehole. Its shadow has the shape of something with wings. The largest eye, in the middle of its chest, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The two halves of the shell clap shut, bite the air and open again with a sigh. The mask turns all the way round to look behind it, while the body goes on walking forward.

**Apex**
> Redesign the crab-turtle in image 1 as the key art of a final boss pet. Keep it readable as the same crab-turtle with a wide shell, a tall crest and two gigantic claws, and change the rest as described. Huge and overwhelming. The shell is a cathedral of black bone, broken open from inside by the thing that lives in it: a storm of violet dark with one gigantic magenta eye at the centre and dozens of smaller ones round it. The crest is a crown of long black fingers, reaching up and slowly closing. The two claws are the size of doors, made of many smaller claws holding on to each other, bone teeth along the edges. The old head hangs in front on a thread like a lamp, still smiling. Other empty shells float round it in a ring, and in each of them something opens one eye. The ground under it has gone, and it stands on nothing. The core in its chest is the brightest point. Low camera looking up, three-quarter view, whole body and both claws in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The great eye shuts and the shell closes over it, and for a second it is a normal, friendly crab-turtle, waving. Then every shell in the ring turns to face the player, all the eyes open, and the claws clap round the whole screen like a mouth. Colours fade while it happens and come back with a snap.


### 9.8 Cosmic (Pizza)
**The comet it was named after finally landed, and it caught it.**

**Colours:** space navy #0A0E3C, comet ice #9FF3FF, violet #6A3CFF, rose #FF6FAE.

**Everyday moves:** Idle: a planet system turns slowly over its shell. Walk: each step makes a small ring in space, like a stone in water. Run: it becomes a shooting star with claws. Eat: it holds the food between its claws, squeezes, and it shines like a new star before it eats it.

**Moment it gains the mutation (30 frames):** A bright dot appears high above (1-12), it looks up, opens its claws, and catches a falling comet in a flood of light (13-18), then the light pours into its shell and planets roll out of it (19-30).

**Its powers:** Icicle Toss becomes a comet the size of its claw, with a long rose tail that wraps round the target. Cheese Wall and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its top crystal, middle band and nest, and change the rest as described. The shell is a small round moon, navy blue, with glowing craters, and through one broken crater a whole violet galaxy can be seen turning inside. The band is a ring like Saturn's, made of ice and teal dust. The nest is a fresh smoking crater with glowing edges. The crystal on top is a comet that has just hit, still burning teal and rose, its tail curling away upward, the brightest point. A tiny flag has been planted on the moon, and there are very small claw prints beside it. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong teal and rose rim light, black navy background.

*Animation and VFX:* The claw prints go on by themselves, round the moon and back to the flag. The comet's tail waves as if in wind. Hatch: the ring tilts, spins and cuts the moon neatly in two, and the baby floats out holding the flag.

**Baby**
> Redesign the baby crab-turtle in image 1. Keep its round shell, big head, huge eyes, two small claws and two short back legs, and change the rest as described. Cute and funny. The shell is a chubby round planet with swirling clouds, a tiny storm, and a ring round it that sits crooked like a hat. The claws are two crescent moons. Its skin is dark blue with stars that twinkle when it is tickled. Two small moons circle it and it is trying to snap one out of the air, cross-eyed, tongue out. It wears one space boot. There is stardust all over its mouth, and one of the planets has a bite in it. The small comet light in its chest is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong teal and rose rim light, black navy background.

*Animation and VFX:* It snaps, misses, spins with the swing and keeps spinning, because there is no weight. The moons begin to go round the other way. It holds on to its ring with both claws until it stops, dizzy, with stars round its head that are real stars.

**Grown**
> Redesign the young crab-turtle in image 1. Keep its low wide body, shell with three big spikes on the ridge, two broad claws and two back legs, and change the rest as described. Cocky and dangerous. The shell is a window into space with a bright spiral galaxy in it, held by a frame of silver armour. In place of the crystals there are three frozen comets, their tails streaming backward. The claws are cut from meteor iron, black and pitted, with glowing teal edges. A belt of small rocks turns round its middle. Lines of light join the stars on its legs into the shape of a crab. The eyes are two white dots with rings. The comet heart in its chest is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong teal and rose rim light, black navy background.

*Animation and VFX:* It clicks a claw and the belt of rocks stops dead, lines up, and shoots past in single file, then swings back into orbit. The star lines light up one at a time as it moves.

**Apex**
> Redesign the crab-turtle in image 1 as the key art of a final boss pet. Keep it readable as the same crab-turtle with a wide shell, a tall crest and two gigantic claws, and change the rest as described. Huge and overwhelming. The shell is a dome of open space with a whole star system over it: a blazing teal sun, seven different planets on tilted rings, one with a storm, one of broken ice, one with tiny lights. The crest is a colossal comet, burning teal and rose, its tail crossing the entire sky behind. The two claws are made of black meteor iron and starlight, and between them it is crushing a small star, light bursting out through the pincers. Silver armour floats just off its legs. The ground is a ring of broken moon, with craters and floating rock. The star between its claws and the heart in its chest shine with one light. The core in its chest is the brightest point. Low camera looking up, three-quarter view, whole body and both claws in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong teal and rose rim light, black navy background.

*Animation and VFX:* It lifts its claws and the planets run faster and faster until they are only rings of light. The claws clap, the rings collapse into one point, one dark beat, and a flat blue-white wave spreads out and leaves the planets hanging in new places, still rocking.


### 9.9 Prismatic (Energy Soda)
**A walking crystal cave, and somebody turned on the lights inside.**

**Colours:** clear crystal #F6FBFF, then pure red #FF3B4E, orange #FF9A2E, yellow #FFE94A, green #3BE477, blue #3B8BFF, violet #9A4DFF.

**Everyday moves:** Idle: light walks from crystal to crystal. Walk: each foot rings a different note. Run: a rainbow road rolls out in front of it. Eat: the food breaks into pixels of colour which climb its crystals from bottom to top like a loading bar.

**Moment it gains the mutation (30 frames):** Crystals push up through the floor in rainbow order (1-12), and close over it as one big geode (13-18), then the geode cracks and beams shoot from every crack (19-30).

**Its powers:** Icicle Toss becomes a handful of coloured crystal darts that hit one after another, playing a scale. Sugar Rush and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its top crystal, middle band and nest, and change the rest as described. The shell is a plain grey stone geode, broken open at the front, and inside it there is a blazing cave of crystals in every pure colour, arranged like a rainbow. The band is a ring of clear prisms, each throwing a small stripe of colour. The nest is a bed of broken coloured glass. The crystal on top is a giant clear tower crystal, full of white light, the brightest point, sending six coloured beams to the floor. A tiny shadow with two claws is pressing its nose to the crystals from inside. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The shadow taps a crystal and it rings; it taps another; then it plays a small tune, and the beams change with each note. Hatch: it plays one very high note, stops, too late, and the geode falls apart round it in coloured pieces.

**Baby**
> Redesign the baby crab-turtle in image 1. Keep its round shell, big head, huge eyes, two small claws and two short back legs, and change the rest as described. Cute and funny. The shell is a round glass sweet jar full of coloured crystals, and it is so full that they push up the lid. The claws are two big gem lollipops, one red and one blue, and where they cross there is a violet spark, and it is looking at it as if it had invented violet. The skin changes from yellow at the nose to pink at the back. The eyes are cut like gems, with a different colour in each. There is glitter in its eyebrows. The white light in its chest is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* It mixes the colours on purpose, spark, spark, bigger spark, and a rainbow puff goes off in its face. It is left in black and white, very shocked, and the colour comes back from the feet up.

**Grown**
> Redesign the young crab-turtle in image 1. Keep its low wide body, shell with three big spikes on the ridge, two broad claws and two back legs, and change the rest as described. Cocky and dangerous. The shell is dark rock split by huge crystals in clean colours, red at the neck to violet at the tail, the three biggest standing like swords. The claws are clear cut diamond, with a rainbow edge that bends everything seen through them. Crystal knuckles stand on its legs. Hard triangles of colour lie on the floor and move when it moves. Its grin is a row of small sharp gems. One cracked crystal flickers like a broken lamp. The white light in its chest is the brightest point and the crystals drink from it. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* It drags a claw along its own crystals like a stick on a fence, six notes, six flashes. The last one fires a beam that splits on the other claw and draws a coloured star on the floor.

**Apex**
> Redesign the crab-turtle in image 1 as the key art of a final boss pet. Keep it readable as the same crab-turtle with a wide shell, a tall crest and two gigantic claws, and change the rest as described. Huge and overwhelming. The shell is a mountain of colossal crystals in a full rainbow, each as tall as a tower, light racing up and down inside them. The crest is one gigantic clear prism; a white beam falls into it from the sky, and six blinding coloured beams break out and sweep the whole scene like searchlights. The two claws are huge blades of diamond with six colours burning in their edges. Between the crystals there are dark caves, full of small glittering lights. Floating shards form broken rings round it, and each shard shows its face from a different side. The floor is a black mirror with the whole rainbow upside down in it. The core in its chest is the brightest point. Low camera looking up, three-quarter view, whole body and both claws in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The colours go out one at a time, violet to red, until it is grey stone. It taps its claws together once, softly. White light climbs the prism, and the colours slam back, one per beat, each with a beam and a deeper note, until all six cross on one spot and burn a rainbow star there.


### 9.10 Celestial (Dragon Fruit)
**The old gatekeeper of heaven: it carries the gate on its back.**

**Colours:** ivory #FFF8EA, soft gold #FFD87A, dawn rose #FFB3A0, sky blue #9CD4FF.

**Everyday moves:** Idle: small bells swing and clouds roll slowly off its shell. Walk: marble steps appear under it and fade. Run: clouds lift it and it gallops on air. Eat: it says a short thank-you with its claws together, the food shines, and it eats it very politely.

**Moment it gains the mutation (30 frames):** A golden line is drawn round it on the floor (1-12), two doors of light rise and close with it inside (13-18), then someone knocks, the doors open, and it walks out shining with a halo (19-30).

**Its powers:** Icicle Toss becomes a golden key of light that turns in the air and drops a pillar on the target. Dragon Breath and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its top crystal, middle band and nest, and change the rest as described. The shell is smooth ivory with a pair of tall golden doors on the front, carved with clouds and stars, and warm light coming through the gap between them. The band is a halo, broken in one place and mended with gold. The nest is a thick soft cloud with small gold bells in it. The crystal on top is a church-window crystal in rose and blue with a white flame behind it, the brightest point. Four short feathered wings hold the egg from behind. A tiny claw has pushed a doormat out through the doors. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, dusk blue background.

*Animation and VFX:* The doors open a finger wide, an eye looks out, and they shut; the bells ring. Then the claw comes out and straightens the mat. Hatch: a knock from inside, the doors swing wide, light rolls down like a carpet, and the baby trips over the mat.

**Baby**
> Redesign the baby crab-turtle in image 1. Keep its round shell, big head, huge eyes, two small claws and two short back legs, and change the rest as described. Cute and funny. The shell is a small white cloud with a golden garden gate on top. The claws are two fluffy white mittens with gold tips, holding a key as big as itself. It has a tiny gold moustache of light and a very serious face, because it is on guard duty. Two little wings on its shell hold up a halo that keeps sliding over its eyes. A bird has fallen asleep on the halo. Its cheeks are rosy, and one leg is asleep and sticks out. The warm light in its chest is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, dusk blue background.

*Animation and VFX:* It stands to attention, salutes with the key, and hits itself on the head with it. The halo rings like a plate. Slowly its eyes close, it snores, and small golden Zs float up and become stars.

**Grown**
> Redesign the young crab-turtle in image 1. Keep its low wide body, shell with three big spikes on the ridge, two broad claws and two back legs, and change the rest as described. Cocky and dangerous. The shell is white marble with gold in the cracks and three tall golden bell towers on it, their bells swinging. Large feathered wings lie along the sides like shields. The claws are ivory gauntlets with gold filigree, one of them carved as a great golden key with sharp teeth. A blue silk scarf blows behind it. The brow has a small sunburst crest, and gold paint runs under its calm, bright eyes. Its halo is solid, turning, with fine rays. The white flame in a golden lamp in its chest is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, dusk blue background.

*Animation and VFX:* It turns the key claw in the empty air. There is a click, a door of light opens for a moment, and a warm wind with feathers blows out. All three bells swing the same way and ring once, together.

**Apex**
> Redesign the crab-turtle in image 1 as the key art of a final boss pet. Keep it readable as the same crab-turtle with a wide shell, a tall crest and two gigantic claws, and change the rest as described. Huge and overwhelming. The shell is a city of heaven: white towers, golden roofs, stairs of cloud, waterfalls of light running down between them. The crest is two colossal golden gates, standing wide open, with a blinding dawn behind them and long rays pouring through. Six enormous feathered wings, ivory to rose, spread from under the shell. The two claws are great carved golden lions of light, wrapped in silk, one holding a key as long as its body. Three halos turn behind its head at different speeds. Its old, kind face has a beard of cloud and eyes of pure white. The flame in its chest and the light behind the gates pulse together. The core in its chest is the brightest point. Low camera looking up, three-quarter view, whole body and both claws in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, dusk blue background.

*Animation and VFX:* The gates swing shut and the dawn is gone, evening falls over the arena. It bows its head and lifts the key. The lock turns with the sound of a hundred bells, the gates burst open, and the light rolls out over the floor like a wave, with golden stairs rising out of it, step by step, to its feet.


## 10. Build notes
- **Order:** normal Egg, Baby, Grown, Apex first, then mutations.
- **Model:** 3D shape from your CLEAN image, cleaned in Blender to the triangle limits in section 2, painted texture plus a glow map for the core, cracks and crystals. Mutation pieces count toward the limit.
- **Ice look:** paint the see-through look on solid crystals (light edges, dark middle, glow map). Several real see-through layers over each other can draw in the wrong order in Roblox, so test any in Studio first.
- **Claws:** solid and a little open. They are the silhouette, so spend triangles there first. Check that they do not cut into the shell or each other in the clap.
- **Rig:** the same skeleton as 001. UniRig makes the first weights; they are then mapped to the names in section 1. The shell must follow SpineBone alone so that it stays hard and does not bend.
- **Effect size:** Egg shows the core only, Baby one funny accident, Grown one floor or claw effect, Apex everything. Lower the particles on phones.
- **Timing:** about half a second of wind-up, brightest in the first quarter, quick fade. The largest flash belongs to evolution, gaining a mutation and the ultimate.
- **Not tested yet:** no image, model or animation has been made from this file.

## 11. Built VFX for every interaction
These effects exist: 101 for this creature, plus 40 for its 10 mutations. They are in `assets/vfx/creatures/CreatureVfx.rbxm`, and a picture of each is in [vfx/003_VFX.jpg](vfx/003_VFX.jpg) (mutations: [Mutations_VFX.jpg](../_SHARED/Mutations_VFX.jpg)).
To change one, edit its line in `Recipes.luau` and run `lune run BuildCreatureVfx`. Names with * use a recipe shared by all creatures, in this creature's colours and shapes.
Not done yet: the game does not play them (a separate step), and the pictures in `sprites/` need uploading, with their ids in `Sprites.luau`.

**Egg**

| Effect | What the player sees |
|---|---|
| EggAura | a small comet runs round the band, frost breathes off it |
| EggWobble | knock, knock: snow falls off the top |
| EggTouch * | a soft ring and a few snowflakes answer the hand |
| EggHatch | frost climbs to the top, the shell shatters and hangs in the air like glass |

**Everyday**

| Effect | What the player sees |
|---|---|
| Idle | cold breath and a slow snowflake |
| Walk | a frost claw print that cracks and melts |
| Run | two trails of ice dust from the claws |
| Jump * | a ring stays where it left the ground |
| Land * | dust ring and a small bounce of snowflakes |
| Happy | a big clap: snowflakes jump out in a ring |
| Bored | it breathes on its claw and polishes it to a shine |
| EatBite | chips of ice at each crunch |

**Growing**

| Effect | What the player sees |
|---|---|
| GainXp * | a few snowflakes fly into its chest |
| LevelUp | ice crystals shoot up round it like a crown |
| EvolveBaby | it slides out right across the floor on a sheet of ice |
| EvolveGrown | it spins in a ring of snow; three crystals grow in with three clicks |
| EvolveApex | it catches a falling comet in its claws, holds it, and crushes it |
| ApexAura | a snow sign turns under it, ice shards circle, mist pours down |
| LearnPower | frost writes on its shell, then it clicks |
| GainMutation | it hides in its shell; the shell shakes, cracks and bursts out new |
| EmpoweredGlow * | a bright outline of light and slow gold sparks that stay on |
| FavouriteFood * | hearts burst out with its snowflakes |
| RefuseFood * | a grey puff; the food bounces off |

**Player and base**

| Effect | What the player sees |
|---|---|
| Petted * | hearts float up |
| Placed * | its sign lights up on the floor under it |
| PickedUp * | a short trail of snowflakes from the floor |
| GiveMoney * | coins jump out of it |
| Stolen * | a red alarm ring and sweat drops |
| Saved * | a shield flashes, then hearts |
| Sold * | it turns into light and coins |
| Fused * | light is drawn in, a pause, then a huge flash |

**Swallowing a food**

| Effect | What the player sees |
|---|---|
| FoodBreadCrumb | crumbs bounce in the shell like popcorn and shoot out |
| FoodTaco | its shell flashes gold in the shape of a taco and rings |
| FoodBanana | it spins on its shell and leaves yellow circles |
| FoodNoodles | claws snip: noodles fly in equal pieces, one is a scarf |
| FoodIceCream | no brain freeze at all: it breathes out a snowstorm |
| FoodHotSauce | its shell melts, steam explodes, it freezes solid again |
| FoodSushi | one crossed cut; a snowflake falls in four pieces |
| FoodPizza | cheese runs down the shell and sets into a golden wall |
| FoodEnergySoda | claws clap faster and faster until they glow |
| FoodDragonFruit | pink fire and blue ice twist together into a rainbow cloud |
| FoodLuckyTaco | a clover freezes in a snowflake and shatters to glitter |

**Finding a combo**

| Effect | What the player sees |
|---|---|
| ComboMix * | the foods circle its head and are crushed together |
| ComboStreetFeast | a street stall folds open on its back, steam and lamps |
| ComboSweetSlip | a yellow ice track curls into a loop |
| ComboSnackBox | its shell opens like a lunch box, snacks hop out in a line |
| ComboSpicyTaco | it throws the burning taco like a discus round itself |
| ComboFireRoll | a black and red wheel; ice melts to steam under it |
| ComboPartyNight | breakdance on its shell, crystals throw colour |
| ComboTropicalInferno | a volcano breaks through the ice and throws fruit |

**Own battle powers**

| Effect | What the player sees |
|---|---|
| PowerBasic | a short claw punch, a puff of snow |
| PowerFirst | Icicle Toss: a spear of ice flies like a comet, sticks, cracks and bursts |
| PowerSecond | Deep Freeze: a crack of blue light runs to the foe and ice spikes close round it |
| UltimateCharge | it jumps out of sight; a light grows in the sky and its shadow in the snow |
| UltimateStrike | it lands as a comet, claws first: crater, a wall of snow, silence |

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
| Enter | it drops in, shell first, and the floor freezes |
| Windup * | light gathers in its chest: the cue to dodge |
| Charging * | rising rings and sparks while it charges |
| DashIn * | speed lines and a ring behind it |
| DashAway * | a puff and a line of snowflakes where it was |
| DodgeStep * | a quick side streak |
| PerfectDodge * | time seems to stop: a bright ring and a clear flash |
| Counter | the claws shut on the blow and hurl it back as splinters |
| Hurt * | a hit star and flying bits |
| StrongHit * | a big gold hit star, cracks in the floor, flying snowflakes |
| WeakHit * | a small dull puff |
| Blocked * | a shield plate lights where it was hit |
| Clash * | two lights push against each other, sparks everywhere |
| SwapOut * | it turns into light and shoots up |
| SwapIn * | light falls down and it stands in it |
| KnockedOut | it goes into its shell; snow covers it |
| Win | two huge claps and fireworks of ice |
| Lose * | a small grey rain cloud |

**Status effects**

| Effect | What the player sees |
|---|---|
| StatusBurn * | flames sit on its back, smoke above |
| StatusStun | three ice cubes circle its shell and clink |
| StatusShield | an ice wall of six sides turns round it |
| ShieldBreak | the ice wall cracks and falls in slabs |
| StatusHeal * | plus signs rise in a ring of light |
| StatusBoost * | arrows climb round it and its core burns |
| Cleanse | a clean ring of snow sweeps out, flames go out |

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
