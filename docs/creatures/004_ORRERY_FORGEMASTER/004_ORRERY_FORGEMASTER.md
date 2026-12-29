# 004 Orrery Forgemaster: complete creature file

Rare, Metal. A small brass robot who fixes things, and who grows into the smith that built the planets.
Egg: Cog. Baby: Tinker. Grown: Brasswright. Apex: Orrery Forgemaster.
The master design is your gold golem reference (it is not in the project folder, so the looks here come from docs/DESIGN_BOOK.md; if your picture differs, the picture wins).

**Contents:** 1 Skeleton, 2 Stages, 3 Everyday animations, 4 Evolution, 5 Powers, 6 Food, combos and status effects, 7 How to make the images, 8 Normal look, 9 Its 10 mutations at all 4 stages, 10 Build notes, 11 Built VFX. The names of all its pictures, models and clips are in [RESOURCES.md](RESOURCES.md).

## 1. Skeleton
**Creature: `Master_Biped`, 22 bones. THESE NAMES ARE A PROPOSAL AND NEED YOUR YES.** After that they are locked for every two-legged creature: 004, 007, 008, 019, 023, 025, 029 and 030.

```
RootBone                 whole body: jumps, landings, spins
└ HipBone                weight, stomp
  ├ SpineBone            chest, core, shoulder plates, ring mount on the back
  │ ├ HeadBone           face; turns all the way round, it is a robot
  │ │ └ JawBone          jaw plate: chew, shout
  │ ├ LeftArm     └ LeftForearm   └ LeftHand      three-fingered hand
  │ ├ RightArm    └ RightForearm  └ RightHand     the tool: wrench, then hammer
  │ ├ LeftWing1   └ LeftWing2                     not used, it has no wings
  │ └ RightWing1  └ RightWing2                    not used
  ├ TailBone                                      Baby: the winding key. Grown and Apex: the pendulum
  ├ LeftLeg       └ LeftShin      └ LeftFoot
  └ RightLeg      └ RightShin     └ RightFoot
```

**Why 22 and not 18:** the 18 names you approved for the Flyer are all here. The four new ones (LeftForearm, RightForearm, LeftShin, RightShin) are the elbows and knees. Without them a hammer swing and a walk are stiff, and they cannot be added later, because the rig is locked. If you want it simpler, 18 also works for this golem, but the dragons and the Frost Empress will look like they have broomstick arms.
**The tick, its signature move:** it never moves smoothly. Every part goes, stops for 2 frames, and goes again, like the second hand of a clock. The bigger the stage, the slower and heavier the tick.
**Rings and gears:** they are not bones. The back rings, small planets and the egg's gear band are separate small meshes turned by script, so they never stop, even when the body does.
**Egg: `Master_Egg`:** RootBone (three ball feet, floor) and ShellBone (shell, key on top). At the hatch the shell is swapped for two half shells, moved by script, so they can unscrew.
**Attachments:** GroundAttachment, ChestAttachment (core and aura), MouthAttachment, LeftHandAttachment, RightHandAttachment (the head of the tool). The egg has Ground and Chest only.
**Mutation parts never add bones.** Hats and masks follow HeadBone, tool heads RightHand, shoulder pieces SpineBone, pendulum pieces TailBone, shoes the Foot bones. Floating parts are separate small meshes moved by script.

## 2. Stages
| Stage | Model | Levels | Height | Shape | Character | Triangles |
|---|---|---|---|---|---|---|
| 1 Egg, Cog | Egg | before hatching | 3 | brass egg, thick gear band, winding key on top, three ball feet | ticks | under 1,500 |
| 2 Baby, Tinker | Stage1 | 1-4 | 2.5 | round kettle body, big head, two lamp eyes, one wrench hand far too big for it, winding key in its back | wants to fix everything, breaks it first | under 4,500 |
| 3 Grown, Brasswright | Stage2 | 5-8 | 4 | wide and stocky, riveted shoulder plates, hammer arm, chimney pipe | a boss at work, sleeves up | under 4,500 |
| 4 Apex, Orrery Forgemaster | Stage3 | 9-10 | 6 | tall, narrow waist, huge shoulders, three brass rings on its back with small planets, star furnace in the chest, giant hammer | calm; it has built worlds and has time | up to about 10,000 |

Heights are in studs and are my suggestion.
**Normal colours:** warm brass #E8A33C, pale gold #FFE9B0, furnace orange #FF7A2E, dark bronze #5A3418, enamel teal #1F8A8C.
**Rare rule kept:** armour and rings as decoration, and only a few glow spots: eyes, chest core and, on the Apex, the little planets. The wild effects belong to the mutations.

## 3. Everyday animations (30 frames per second)
Everything ticks. The body moves, stops hard, and the loose parts (key, pendulum, plates) rattle on for 3 frames.

| Clip | Frames | Bones that carry it | Baby | Grown | Apex | Effect |
|---|---|---|---|---|---|---|
| Idle | 60 loop | Head in four ticks, Spine, TailBone | tightens a bolt on its own arm, the other arm falls limp, it looks away | wipes its hammer with its thumb, checks the edge | stands still, only the rings turn, one finger counts the ticks | a gear turns behind it, a spark falls |
| Walk | 30 loop | legs in ticks, Hip drops, tool swings | waddles like a wind-up toy, key turning in its back | heavy boots, hammer on the shoulder | one slow step per loop, the ground answers | a glowing print under each step |
| Run | 20 loop | Root forward, arms pump | legs turn like wheels, body lags behind, nearly falls | drags the hammer head behind it, a line of sparks | shoulders down like a train, steam from both sides | sparks and steam from its feet |
| Happy | 45 loop | Head full spin, arms up | the head spins three times and stops facing backwards | bangs its own chest like a bell | opens its arms, all three rings line up and ring once | gears jump out |
| Eat | 50 | hand lifts 1-12, Jaw chews 13-38, swallow 39-50 | puts the food in its chest door by mistake, takes it out, uses its mouth | flattens it on its knee with the hammer, then eats the plate | holds it over the furnace, toasts it, eats it with two fingers | the food's own effect at frame 39 |
| Egg idle | 40 loop | ShellBone tilt, in ticks | | | | the gear band ticks round, small sparks |
| Egg wobble | 24 | ShellBone, RootBone hop | | | | the gear jumps one tooth, sparks spray |
| Egg hatch | 30, `TriggerVFX` at 18 | ShellBone | | | | the gear spins up, the halves unscrew, light pours out |

**Battle clips (24 frames each):**

| Clip | Motion | Marker |
|---|---|---|
| Ability_Free | tool hand winds back in three ticks 1-6, short knock 7-11, looks whether it broke 12-24 | `TriggerVFX` at 7 |
| Ability_Melee | the upper body turns nearly all the way round like a spring 1-7, lets go, the tool arrives with the whole body behind it 8-12, wobbles to a stop 13-24 | at 8 |
| Ability_Ranged | chest door opens, heat gathers 1-9, throws a glowing piece out with an open hand 10-14, door slams shut 15-24 | at 10 |
| Ability_AoE | lifts the tool over its head 1-10, hits the floor 11-15, plates jump up round it 16-24 | at 11 |

## 4. Evolution
| Change | Animation | Effect |
|---|---|---|
| Egg to Baby (60 frames) | tick, tock, the gear band goes faster 1-18; the key turns by itself, the top half begins to unscrew 19-29; at 30 it flies off; a small arm with a big wrench comes out, feels for the rim, and pulls the baby up 31-60; its eyes switch on, one, then the other | rings of light come on one by one round it; the top half lands on its head as a hat |
| Baby to Grown (75) | the key in its back is wound, tighter and tighter, by a hand of light 1-20; it shakes 21-29; swap at 30 while fully white; shoulder plates slam on at 38 and 46, the hammer drops into its hand at 54, and it stamps out the last sparks | plates fly in from all sides, showers of sparks, one hammer blow |
| Grown to Apex (90) | throws its hammer straight up and waits 1-20; folds its arms, taps its foot 21-29; it comes down as a giant one and is caught at 30 in the flash, swap; it holds out one hand and three rings drop out of the sky and lock on its back, clang at 40, 48, 56; one blow on an anvil of light 61-90 | the rings line up like an eclipse, sparks turn into little planets and stay in orbit |

A mutation keeps these moves and swaps in its own material, colours and gain effect.

## 5. Powers
| Power | Stats | Clip | What happens |
|---|---|---|---|
| Bonk (basic) | 30, no cooldown | Ability_Free | a knock with the tool; sparks and one loose gear, which it picks up again |
| Iron Bash (element 1) | 110, 9 s | Ability_Melee | the wound-up body lets go, one hammer blow, sparks to the sky, and the target rings like a bell (`Blitz_Slash`) |
| Steel Plate (element 2, level 5) | Shield, 14 s | Ability_AoE | it hits the floor and three plates stand up and slam on, one, two, three (`Aegis_Halo`) |
| Food and combo powers | from the food | Free, Melee, Ranged or AoE | use its brass colours #E8A33C and #FFE9B0, or its mutation's |
| Ultimate move | clip only, no power uses it yet | Ability_Ultimate 36f | points up and the whole sky machine turns over its head 1-12, stops it with one finger 13-18, a hammer the size of a house comes down 19-24, it blows on its thumb 25-36 |

Strong against Ice and Poison. Weak to Electric and Magma. Golden Hour helps it, Rainstorm hurts it (rust).

## 6. Food, combos and status effects
It is Rare, so it eats the ten Common and Rare foods. **Legendary food is locked for it (your decision, 2026-12-29)**, and with it Genesis, Supernova, Eclipse, Nebula, Singularity and the combos Cosmic Diner, Starfall and Big Bang.

**What it does with each food. The effect fires on the swallow, frame 39 of Eat.** The built effect is the shared food effect with this creature's gears round it; the last column is how the body plays it.

| # | Food | Power | Eating animation | Swallow, body and effect |
|---|---|---|---|---|
| 1 | Bread Crumb | Crumb Toss | picks up one crumb with tweezers from its wrist | crumbs get into the gears, it rattles, and coughs them out in a golden spray |
| 2 | Taco | Shell Up | measures it with a ruler, nods, bites | takes the taco shape as a blueprint; a brass taco shell snaps shut round it and rings |
| 3 | Banana | Slip Kick | tries to use it as a wrench | the peel goes under its foot, one leg shoots up, it turns full circle and pretends it was a dance |
| 4 | Noodles | Slurp | winds them on its finger like cable | they come out of its ear as neat wiring, and are slurped back in |
| 5 | Ice Cream | Frost Jab | licks, freezes in the middle of the lick | stops dead with ice on its head; one tick, one tock, the ice pops off |
| 6 | Hot Sauce | Pepper Burst | drinks it like oil | the kettle body whistles, steam out of both ears, a flame from the mouth |
| 7 | Sushi | Blade Roll | sorts the pieces by size first | its forearm turns out two shears, cut, cut, and folds away again |
| 8 | Pizza | Cheese Wall | uses it as a gear wheel, it fits, eats it anyway | the cheese runs into its joints and sets as a golden plate |
| 9 | Energy Soda | Sugar Rush | plugs the can into its chest | ticks ten times too fast, a blur with eyes, then has to sit down |
| 10 | Dragon Fruit | Dragon Breath | knocks on it, listens, opens it like a safe | pink fire goes round through its pipes and out of the chimney |

Lucky Taco (from the pack, no power): four-leaf clovers fit together as gears, turn once, and one drops into its chest pocket.

**Combo unlock (45 frames): the foods circle its head 1-14, are hammered together on its palm at 15, go into the furnace while it stands and shakes 16-30, then the chest door flies open with the effect 31-45, a great gear turning behind it.**

| Combo | Foods | What it does | Effect |
|---|---|---|---|
| Street Feast | Taco, Noodles | its chest folds out into a kitchen with a bell | a night market lights up, plates land in a ring |
| Sweet Slip | Banana, Ice Cream | its feet turn into skates | a frozen banana slide carries it round |
| Snack Box | Bread Crumb, Taco, Banana | becomes a vending machine; a coin drops | a box of light bursts open full of snacks |
| Spicy Taco | Taco, Hot Sauce | heats the taco red and hits it off its hand like a ball | a burning taco races round it |
| Fire Roll | Hot Sauce, Sushi | folds into a wheel | a black and red wheel of fire |
| Party Night | Pizza, Energy Soda | the head becomes a mirror ball and turns | coloured spots, notes and confetti on the beat |
| Tropical Inferno | Banana, Dragon Fruit | puts on sunglasses that it made just now | a volcano with palms erupts under it |

**Status effects (animation of the body, then the effect):**

| Status | Body | Effect |
|---|---|---|
| Burn | glows at the edges, fans its own chest door | flames on its back, smoke above |
| Stun | the head turns slowly and does not stop, arms hang | gears circle its head |
| Shield | crosses its arms, plates lock | brass rings turn into a cage of light |
| Heal | takes out an oil can, one drop in the elbow, sighs | plus signs rise in a ring of light |
| Boost | the key winds itself, chest out | arrows climb round it and its core burns |
| Cleanse | shakes, bolts jump and all fall back into place | a clean ring sweeps out and the flames go out |

## 7. How to make the images
Every prompt is complete: paste one, get one image. Save each picture in `images/` with the name in [RESOURCES.md](RESOURCES.md), for example `004_Stage1_Gilded.png`.
1. **Normal look first (section 8).** For the Egg, Baby, Grown and Apex attach your gold golem reference as image 1.
2. Fix one thing per message, for example: "Make the hammer twice as large. Keep everything else identical."
3. **Then the mutations (section 9).** Attach your finished normal picture of the same stage as image 1. This keeps it the same creature in all ten.
4. When you love one, paste this in the same chat to get the picture I build from. Its name ends in `_Clean`:

> Show exactly this creature again as a model sheet for a 3D artist: front three-quarter view, relaxed standing pose, both arms held a little away from the body, the tool hanging free at its side, legs apart. Keep every shape, ornament, colour and surface pattern identical. Show only the solid creature with empty space around it: no detached pieces, particles, beams, smoke or floor effects. Even neutral studio light, plain mid-grey background.

(For an egg, replace the pose words with "upright on a plain floor". The rings on the Apex are attached to its back and stay in the picture.)

## 8. Normal look

**Egg: Cog**
> Design a creature egg for a video game, the egg of the golem in image 1. Use the colours of image 1, moved toward warm brass, pale gold and furnace orange. The shell is polished brass, made of two thick halves screwed together, with fat round rivets and one round teal enamel window at the front like a ship's porthole. Round the middle runs a huge chunky gear band with big square teeth, turning. A large butterfly-shaped winding key stands on top. The egg stands on three round ball feet like an old alarm clock, with two small alarm bells at its shoulders. The top half has begun to unscrew, and hot orange light pours out of the gap, the brightest point. Behind the porthole, one round lamp eye is pressed against the glass, looking straight at us. One bolt has fallen off and lies on the floor. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong furnace orange rim light, dark warm brown background.

*Animation and VFX:* The eye looks left, looks right, sees the bolt on the floor and gets very big. Tick, tock, the gear moves one tooth. The key turns by itself, the alarm bells ring, and the egg jumps with fright at its own noise.

**Baby: Tinker**
> Redesign the golem in image 1 as a baby pet for a video game. Cute and funny. Its body is a round brass kettle with one little furnace door in the belly. The head is big and round like a diving helmet, with two huge round lamp eyes, one a little larger than the other, and a hinged jaw plate with a gap-toothed smile. The top half of its eggshell sits on its head as a hat. The right arm ends in a wrench as big as its whole body; the left ends in a tiny three-fingered hand. Two short legs with flat round feet, and a big winding key in its back. It has just taken off its own left ear, is holding it up, and has clearly no idea where it goes. Spare screws are stuck to its belly like crumbs. The orange fire behind the belly door is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong furnace orange rim light, dark warm brown background.

*Animation and VFX:* It screws the ear on upside down and is delighted. The key runs down: it gets slower, slower, stops in the middle of a wave. One tick. It falls over like a plate, and the bump starts it again.

**Grown: Brasswright**
> Redesign the golem in image 1 as the young, stronger form of a pet for a video game. Cocky and dangerous. The body is wide and stocky like a boiler, dark bronze under thick plates of scratched brass. Two huge riveted shoulder plates with teal enamel stripes. The right arm is a heavy forge arm that ends in a square hammer, its face glowing orange from the last blow; the left hand has three thick fingers and beckons. A short crooked chimney pipe on one shoulder blows a smoke ring. The face is a blacksmith's mask pushed up on the forehead, two hard orange eyes and a jaw plate like a shovel, chewing on a bolt. A leather apron with tools, and a pendulum swinging behind its legs. A half-finished sword lies bent over its shoulder like a toy. Sparks bounce on the floor round its boots. The furnace in its chest, behind an iron grille, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong furnace orange rim light, dark warm brown background.

*Animation and VFX:* It spits out the bolt, hits it in the air with the hammer, and the bolt sticks in the floor, glowing. The chimney blows one ring; it puts its hammer through the ring without looking.

**Apex: Orrery Forgemaster**
> Redesign the golem in image 1 as the key art of a final boss pet for a video game. Huge, calm and overwhelming. It is tall, with gigantic shoulders and a narrow waist of open clockwork, brass and pale gold armour engraved with star maps, dark bronze joints. On its back stand three enormous brass rings, one inside the other, tilted like a machine of the sky, and small glowing planets of teal, orange and cream ride on them. The head is a crowned forge mask with a beard of brass chains and two steady burning eyes. In its chest, in a round open furnace, sits a captured star, the brightest point, and its light shines out through every gap in the armour. In the right hand it rests a hammer longer than itself, the head as large as an anvil, cracked with orange heat. On its open left palm floats one new small planet, still red hot, just finished. The floor under it is a giant clock face, broken where the hammer stands. Only the star, the eyes and the planets glow. Low camera looking up, three-quarter view, whole body, rings and hammer in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong furnace orange rim light, dark warm brown background.

*Animation and VFX:* The rings stop. Silence, everything stops, even the dust. It looks at you, turns the smallest ring one tooth with one finger, and the whole sky machine starts again. One slow blow on the floor, and the sparks go up and stay there as stars.

## 9. Mutations
The creature gets the mutation from its first serving of the food, or from a lucky roll. It keeps the mutation and the power, and the mutation grows with it. Each one has a shared set of moves, colours and a gain moment, and then its own look and its own animation at every stage.

| # | Mutation | Food | Power from that food | Idea |
|---|---|---|---|---|
| 1 | Overgrown | Bread Crumb | Crumb Toss | It stopped in a garden a hundred years ago. The garden found the key. |
| 2 | Gilded | Taco | Shell Up | A royal music box. It knows only one song, and the song is about itself. |
| 3 | Toxic | Banana | Slip Kick | Grandma's soup kettle. It has been cooking for a hundred years and nobody dares to lift the lid. |
| 4 | Ancient | Noodles | Slurp | Before there were clocks there was this one. It tells the time with the sun, and the sun is careful to be punctual. |
| 5 | Frozen | Ice Cream | Frost Jab | It stopped at one second to midnight on the coldest night of the world. It is still that second. |
| 6 | Mecha | Hot Sauce | Pepper Burst | Update installed. It was brass, springs and charm. Now it is version 9000, and it has read the manual aloud to everybody. |
| 7 | Voidtouched | Sushi | Blade Roll | It still ticks. But the ticking does not come from inside it any more. It comes from behind you. |
| 8 | Cosmic | Pizza | Cheese Wall | The brass balls on its rings were only a model. Somebody at the forge used the wrong hammer, and now they are real. |
| 9 | Prismatic | Energy Soda | Sugar Rush | The lamp of a lighthouse, who found out that one colour is boring. |
| 10 | Celestial | Dragon Fruit | Dragon Breath | Somebody has to wake the sun every morning. It is this one, and it has never been late. |

### 9.1 Overgrown (Bread Crumb)
**It stopped in a garden a hundred years ago. The garden found the key.**

**Colours:** leaf green #4FA83A, old wood #6B4527, honey sap #FFC93C, poppy red #E8402F.

**Everyday moves:** Idle: a wooden bird comes out of its chest, says the time, and is wrong. Walk: the gears are sunflowers now and turn to the light with each step. Run: vines pull it along from tree to tree. Eat: a squirrel in its chest takes the food, looks at it, and gives half back.

**Moment it gains the mutation (30 frames):** Roots climb out of the floor and wind into its joints until it cannot move (1-12), it stands there as a tree with two shut eyes (13-18), then somebody turns the key, the bark bursts, and all its flowers open at once (19-30).

**Its powers:** Iron Bash becomes a tree trunk swung sideways, and flowers grow where it hit. Crumb Toss and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its winding key on top, its gear band round the middle and its three feet, and change the rest as described. The shell is a wooden beehive egg of woven bark, split at the front, with thick honey glowing inside. The gear band is a giant sunflower ring, each tooth a yellow petal. The key on top has grown into a two-leaved seedling with a real cuckoo sitting on it, angry. The three feet are fat red toadstools, one crooked. Vines have tied the two halves together with a bow. Honey runs down from the crack, the brightest point, and three round bees are carrying off a bolt. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong bright leaf green rim light, dark forest green background.

*Animation and VFX:* The sunflower turns after the light, tick, tick. The cuckoo opens its beak, a tiny gear falls out. Hatch: the bow comes undone, the hive opens like a bud, honey stretches in long golden strings, and the baby climbs out with bees round its head like a crown.

**Baby**
> Redesign the baby golem in image 1. Keep its round body, big head, two huge round eyes, one oversized tool hand, one small three-fingered hand, two short legs and the key in its back, and change the rest as described. Cute and funny. The body is a round wooden barrel with a little door, and a squirrel is pushing the door shut from inside. The head is a big acorn with a cap and a twig, moss for eyebrows. The tool hand is a branch that has forked into a wrench by accident, with one apple growing on it. It is trying to reach the apple with its small hand, and the arm is too short. Daisies grow out of its ears. The key in its back is a mushroom. Amber sap light shines from the gaps in the barrel, and the seed behind the door is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong bright leaf green rim light, dark forest green background.

*Animation and VFX:* It jumps for the apple; the arm jumps too, so the apple stays just as far away. On the third try it falls, the apple drops on its head, and the squirrel takes it.

**Grown**
> Redesign the young golem in image 1. Keep its wide stocky body, two big shoulder plates, hammer arm, three-fingered hand and two thick legs, and change the rest as described. Cocky and dangerous. The body is a living tree stump in armour, thick bark plates tied on with vines. The two shoulder plates are halves of a fallen log, full of glowing mushrooms, with a small angry owl sitting in one. The hammer is a whole oak block with roots for a handle, iron-hard, and honey-coloured light in its rings. The chimney is a hollow branch that blows pollen. Sunflower gears turn in its open side. Thorns stand on its knuckles, a red poppy is stuck behind its ear, and it wears a grin of split wood. The sap furnace in its chest, behind a grille of roots, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong bright leaf green rim light, dark forest green background.

*Animation and VFX:* It knocks on the ground twice, politely, then once like a cannon. A line of young trees shoots up toward the enemy, and the owl turns its head all the way round to see who did that.

**Apex**
> Redesign the golem in image 1 as the key art of a final boss pet. Keep it readable as the same tall golem with huge shoulders, a core in its chest, three great rings on its back and one gigantic hammer, and change the rest as described. Huge and overwhelming. It is a walking forest clock, taller than trees. The armour is ancient oak with gold sap burning in the rings of the wood, moss like a cloak down its back. The three great rings are living branches bent into circles: the outer one full of white spring blossom, the middle one in summer green, the inner one in burning autumn red, and where planets rode there are lit fruit as large as houses. The hammer is a giant tree torn out whole, roots gripping a glowing boulder. Antlers of branches crown its wooden mask, and birds fly out of its beard. Meadows grow in its footprints and pieces of an old garden wall hang in the roots. The honey-gold sun seed in its open chest is the brightest point. Low camera looking up, three-quarter view, whole body, rings and hammer in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong bright leaf green rim light, dark forest green background.

*Animation and VFX:* The rings turn and the year goes by in three seconds: blossom falls, leaves burn red, snow, blossom again. Then it swings the tree, and a wave of flowers and roots rolls over the whole floor.


### 9.2 Gilded (Taco)
**A royal music box. It knows only one song, and the song is about itself.**

**Colours:** mirror gold #FFC62E, white-hot #FFF6C9, ruby #E3173E, midnight blue enamel #14245C.

**Everyday moves:** Idle: a tiny dancer turns on its head while it admires its reflection in its own arm. Walk: every step is a note, and it bows after eight. Run: it does not run, a golden carpet runs under it. Eat: the food must be served on a plate; it holds out one finger until it is.

**Moment it gains the mutation (30 frames):** A red curtain falls round it from nowhere (1-12), a drum roll behind the curtain, coins shoot out under it (13-18), then the curtain opens and it is standing in full gold with its arms out, waiting for applause (19-30).

**Its powers:** Iron Bash becomes a royal sceptre blow that stamps a gold coin with its own face on the target. Shell Up and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its winding key on top, its gear band round the middle and its three feet, and change the rest as described. The shell is a jewelled golden palace egg covered in raised leaves and suns, with windows of midnight blue enamel. The gear band is a ring of rubies as big as fists set in gold teeth. The key on top is a golden crown with a ruby inside. The three feet are little gold lions, one of them yawning. The front half has swung open on a hinge and inside there is a tiny ballroom full of light, the brightest point, with a small gold robot arm just drawing the curtain shut because it is not ready. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep crimson black background.

*Animation and VFX:* The lions stretch and swap places. The ballroom plays four notes and stops, one note is wrong, and a small knock mends it. Hatch: a fanfare, the palace opens in five petals, and the baby is standing on a turning stage in a pose it has practised.

**Baby**
> Redesign the baby golem in image 1. Keep its round body, big head, two huge round eyes, one oversized tool hand, one small three-fingered hand, two short legs and the key in its back, and change the rest as described. Cute and funny. The body is a round gold music box with a crank, dressed in a red velvet cape far too long for it. It has put on a powdered white wig made of golden springs that bounce. The tool hand is a giant golden key with a ruby in the grip. In its small hand it holds a mirror and it has fallen in love. Its cheeks are polished so bright that the whole room can be seen in them, and there is one fingerprint on its belly that it has not noticed yet. A little paper crown says it is king. The light of the open music box in its belly is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep crimson black background.

*Animation and VFX:* It sees the fingerprint. Horror. It rubs, and rubs, and the crank turns by accident: its own song plays, it forgets everything and dances, steps on the cape, and is gone.

**Grown**
> Redesign the young golem in image 1. Keep its wide stocky body, two big shoulder plates, hammer arm, three-fingered hand and two thick legs, and change the rest as described. Cocky and dangerous. The body is a golden strongbox in armour, engraved with its own portrait, winking. The shoulder plates are two halves of a giant coin with teeth on the edge. The hammer is an enormous royal seal, solid gold, with a crown cut into its white-hot face and melted gold dripping from it. A midnight blue cape hangs from one shoulder only. The mask is a golden beard-and-moustache helmet with ruby eyes, one eyebrow up. Rubies are set in its knuckles so that a punch leaves money. Musical pins stand out of its back like spines. The great ruby in its chest, lit from behind, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep crimson black background.

*Animation and VFX:* It breathes on its hammer, polishes it on the cape, and stamps the air: a golden crown sign as tall as itself hangs there and falls on the enemy like a door.

**Apex**
> Redesign the golem in image 1 as the key art of a final boss pet. Keep it readable as the same tall golem with huge shoulders, a core in its chest, three great rings on its back and one gigantic hammer, and change the rest as described. Huge and overwhelming. It is a golden emperor and also the whole opera house. The body is a tower of gold balconies with red velvet curtains and hundreds of lit candles, and tiny golden figures are standing up to clap. The three great rings on its back are colossal music-box drums covered in shining pins, turning against giant gold teeth, and rubies as large as carriages ride on them where the planets were. The hammer is a sceptre with a burning crown for a head, melted gold pouring from it in curtains. Its face is a calm golden mask with a beard of trumpets, and a second, laughing mask is held up in its left hand. A sea of coins breaks against its feet in waves. The ruby sun in its chest is the brightest point. Low camera looking up, three-quarter view, whole body, rings and hammer in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep crimson black background.

*Animation and VFX:* The drums turn, one huge chord, and all the candles go out. One spotlight. It raises the sceptre very slowly, brings it down on the last note, and the coins jump up into the air in the shape of its face, and fall.


### 9.3 Toxic (Banana)
**Grandma's soup kettle. It has been cooking for a hundred years and nobody dares to lift the lid.**

**Colours:** slime green #9BFF1A, bruise purple #7A2FD0, rust #A4491F, mustard #FFD21A.

**Everyday moves:** Idle: the lid rattles, a bubble looks out and goes back in. Walk: it slops over at each step and the floor smokes. Run: it slides on its own spill with its arms out. Eat: the food goes in the pot, it stirs, tastes, adds a boot, tastes again: perfect.

**Moment it gains the mutation (30 frames):** Its rivets pop one by one and green soup sprays out of the holes (1-12), it swells up as round as a ball with crossed eyes (13-18), then one huge burp, and the wave paints it in its new colours (19-30).

**Its powers:** Iron Bash becomes a soup ladle as big as a door, and the splash goes on bubbling on the target. Slip Kick and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its winding key on top, its gear band round the middle and its three feet, and change the rest as described. The shell is a rusty round cooking pot, patched with plates that do not match, its belly cracked and full of glowing green soup. The gear band is a chewed old bicycle chain with slime hanging from every link. The key on top is a bent soup spoon standing by itself in the thick foam under the lifted lid. The three feet are three odd old boots, one with toes looking out. An eyeball, a fish head and a wedding ring float past the crack. Purple steam curls up in the shape of a warning hand. The soup is the brightest point. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong purple rim light, dark violet black background.

*Animation and VFX:* The spoon stirs round by itself, and the lid lifts: two eyes, sniff, sniff, a very satisfied sigh. Hatch: it boils over, hisses, the pot melts from the bottom up, and the baby sits in the puddle and licks its fingers.

**Baby**
> Redesign the baby golem in image 1. Keep its round body, big head, two huge round eyes, one oversized tool hand, one small three-fingered hand, two short legs and the key in its back, and change the rest as described. Cute and funny. The body is a dented little pot, too full, its lid worn as a hat and jumping. The skin is rust with green spots like measles. The tool hand is a huge sticky ladle, and a small slime with one eye is living in it and is its best friend. Its nose is a tap and it drips. It wears a clothes peg on that nose and offers us a bowl of soup with a proud smile; the bowl has a hole in it, the floor under it is melting. A fly has fainted on its shoulder. The bubbling green light under the lid is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong purple rim light, dark violet black background.

*Animation and VFX:* It takes a spoonful itself to show how good it is. Pause. Its eyes turn purple, its ears smoke, its belly turns once all the way round, and it holds up its thumb.

**Grown**
> Redesign the young golem in image 1. Keep its wide stocky body, two big shoulder plates, hammer arm, three-fingered hand and two thick legs, and change the rest as described. Cocky and dangerous. The body is a cracked still from a bad laboratory, copper coils wrapped round it like muscles. The two shoulder plates are swollen glass tanks full of purple acid with things swimming in them, one sprayed with a skull. The hammer is a solid block of old green slime with a car tyre, a trombone and a street sign stuck in it. The chimney leaks a smell you can see. The mask is a gas mask with one broken eye glass, and a long green tongue hangs out of the filter. Its boots have eaten into the floor. Warning tape holds one arm on. The boiling belly, seen through a burst plate, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong purple rim light, dark violet black background.

*Animation and VFX:* It shakes the left tank like a drink, listens, shakes again, and throws the cork over its shoulder. The hammer lands with a splat, sticks, and has to be pulled off with both hands and a foot.

**Apex**
> Redesign the golem in image 1 as the key art of a final boss pet. Keep it readable as the same tall golem with huge shoulders, a core in its chest, three great rings on its back and one gigantic hammer, and change the rest as described. Huge and overwhelming. It is a poison factory that ate its workers' lunch and then the workers' canteen. The body is a tower of bursting boilers and hanging pipes, held together by slime alone. The three great rings are giant leaking pipelines that spray acid in turning spirals, and the planets are swollen glass balls with green, purple and yellow plagues inside, each with a face pressed on the glass. The hammer is a ship's anchor grown over with bubbling flesh of slime. Under the crown of chimneys the mask has slipped, and a mouth much too wide smiles below it. Green waterfalls pour from its shoulders, and a whole street, lamps and all, floats at its feet. The bubbling green sun in its belly is the brightest point. Low camera looking up, three-quarter view, whole body, rings and hammer in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong purple rim light, dark violet black background.

*Animation and VFX:* Every tap turns off. Silence, one drop, plop. It holds its stomach. Then the pipes swell, one, two, three, and it lets go: three rings of acid fly out, and where they cross a mushroom of purple smoke goes up.


### 9.4 Ancient (Noodles)
**Before there were clocks there was this one. It tells the time with the sun, and the sun is careful to be punctual.**

**Colours:** sandstone #C9A36A, dark basalt #4A4540, sun gold #FFB52E, turquoise #22C3B5.

**Everyday moves:** Idle: its shadow walks round it by itself like a sundial. Walk: each step sounds like a temple door. Run: it stands still and the floor slabs slide under it. Eat: it offers the food to the sun first, waits, shrugs, eats it.

**Moment it gains the mutation (30 frames):** The floor opens in a square and sand runs into the hole, taking it down (1-12), a stone hand with a golden sundial comes up (13-18), its shadow turns to noon, and the whole statue rises and breaks off its crust (19-30).

**Its powers:** Iron Bash becomes an obelisk that falls over on the target, slowly, and then very fast. Slurp and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its winding key on top, its gear band round the middle and its three feet, and change the rest as described. The shell is a round sandstone sun stone with rings of carved pictures: a small robot is born, builds a pyramid, takes a nap. The gear band is a stone calendar wheel with square animal heads for teeth and turquoise inlays. The key on top is a golden sundial with a sharp shadow. The three feet are little stone cats, one of them chipped. A wedge of the shell has slid out like a secret door and golden light stands in the gap, the brightest point, with sand running out and one small stone finger pushing it back in. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong turquoise rim light, dusty dark brown background.

*Animation and VFX:* The shadow on the dial moves although the light does not. The calendar wheel grinds one animal further. Hatch: the cats sit up, the rings turn against each other like a lock, click, and the egg opens with a cloud of dust and a long, dusty sneeze.

**Baby**
> Redesign the baby golem in image 1. Keep its round body, big head, two huge round eyes, one oversized tool hand, one small three-fingered hand, two short legs and the key in its back, and change the rest as described. Cute and funny. The body is a round clay pot with painted stripes, mended with gold. The head is a big stone block head with thick lips, a flat nose and two enormous turquoise eyes, wearing a pharaoh's headcloth that is really a striped towel. The tool hand is a stone club wrapped in bandages, and the bandage has come loose and is wound three times round its own legs. It is trying to walk with great dignity. A scorpion rides on its head and points the way. A little pyramid of building blocks stands beside it, not quite finished. The gold light in the cracks of the pot is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong turquoise rim light, dusty dark brown background.

*Animation and VFX:* It raises one arm to speak a curse, the bandage pulls tight, and it goes round like a top until it is free. The curse comes out as a small puff of sand and a hiccup.

**Grown**
> Redesign the young golem in image 1. Keep its wide stocky body, two big shoulder plates, hammer arm, three-fingered hand and two thick legs, and change the rest as described. Cocky and dangerous. The body is black basalt like a temple guard, with broad gold and turquoise collar plates. The two shoulder plates are carved lion heads with real sand running from their mouths. The hammer is a whole broken pillar with the capital still on it, bound with gold. Burning picture signs crawl up its arm toward the hammer. Half of its royal beard is missing, and it has replaced it with gold and is proud of that. Old arrows and one fairly new sword stick out of its back. Pieces of its armour float a hand's breadth off the body and grind as they turn. The sun disc in its chest is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong turquoise rim light, dusty dark brown background.

*Animation and VFX:* It drags the pillar in a circle round itself, the line in the sand catches fire, and inside the circle its shadow stands up, twice as tall, with the same grin.

**Apex**
> Redesign the golem in image 1 as the key art of a final boss pet. Keep it readable as the same tall golem with huge shoulders, a core in its chest, three great rings on its back and one gigantic hammer, and change the rest as described. Huge and overwhelming. It is a temple that stood up. The legs are gateways with statues, the body is stairs and terraces of sandstone with fires burning on every step, and tiny stone people carry gold up them. The three great rings on its back are colossal calendar stones, thick as houses, turning against each other, with turquoise suns and moons riding on them. The hammer is an obelisk covered in burning signs, its golden tip like a needle of light. The face is a giant calm sun mask, half worn away by wind, and behind the lost half the night sky can be seen. Sandstorms run down its shoulders like a cloak. A caravan is passing its left foot. The blinding noon sun in the gateway of its chest is the brightest point. Low camera looking up, three-quarter view, whole body, rings and hammer in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong turquoise rim light, dusty dark brown background.

*Animation and VFX:* The rings line up: noon. All shadows vanish, everywhere. Then its own shadow falls across the arena, black and endless, and in the dark a hundred golden signs open like eyes, and the obelisk comes down.


### 9.5 Frozen (Ice Cream)
**It stopped at one second to midnight on the coldest night of the world. It is still that second.**

**Colours:** deep ice #1B63C9, pale ice #B9F1FF, snow #F7FDFF, lamp yellow #FFD25A.

**Everyday moves:** Idle: the second hand on its chest tries to jump to twelve, and falls back. Walk: it breaks loose from the floor at every step, crack. Run: its feet stay frozen together, it hops. Eat: it breathes on the food to warm it up and freezes it solid.

**Moment it gains the mutation (30 frames):** The ticking gets slower and slower while frost climbs its legs (1-12), one second before midnight it stops and so does everything round it, even the snowflakes (13-18), then the clock strikes, once, and the ice bursts outward in a star (19-30).

**Its powers:** Iron Bash becomes a frozen church bell: a deep note, and cracks of ice run away from the blow. Frost Jab and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its winding key on top, its gear band round the middle and its three feet, and change the rest as described. The shell is a snow globe of thick clear ice, and inside it a tiny village with yellow windows and a clock tower is in the middle of a storm. The gear band is a frozen mill wheel with icicles as long as arms. The key on top is stuck in a snowball. The three feet are three penguins holding it up, and the third has just noticed how heavy it is. A crack runs down the front with cold blue light smoking out of it, the brightest point, and a small brass hand inside is wiping the frosted glass. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* The hand draws a smiling face on the frosted glass; the penguins look at each other. The village clock strikes and the storm turns round. Hatch: the penguins let go. That is all. It shatters like a chandelier, and the baby sits there with the village on its head.

**Baby**
> Redesign the baby golem in image 1. Keep its round body, big head, two huge round eyes, one oversized tool hand, one small three-fingered hand, two short legs and the key in its back, and change the rest as described. Cute and funny. The body is a big round snowball with a brass kettle frozen inside, and three coal buttons. A long striped scarf is wound round it and frozen stiff to one side as if there was a storm. The nose is a carrot, much too long, and a very small penguin is standing on it, thinking about jumping. The tool hand is an ice cube on a stick as large as the baby, with a goldfish in it, quite happy. Icicles hang from its eyebrows, and its teeth are chattering so hard that they blur. The warm yellow lamp behind the belly door is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* The penguin jumps, dives into the snow, comes up on its head. The baby sneezes: its whole snow body flies off, a tiny brass kettle stands there with bare legs, very embarrassed, and it pulls the snow back on.

**Grown**
> Redesign the young golem in image 1. Keep its wide stocky body, two big shoulder plates, hammer arm, three-fingered hand and two thick legs, and change the rest as described. Cocky and dangerous. The body is a black iron stove inside a coat of ice as thick as a wall, blue light deep in the cracks. The two shoulder plates are frozen waves, caught at the moment they broke. The hammer is a giant block of clear ice with a sword, a sledge and a surprised fish frozen in it. A frost beard down to its belt, fur on its boots, a pipe that blows snowflakes. One arm is bare iron and it is steaming, because it likes it cold. Its shadow on the floor is frost, and it stays where it has been. Eyes like two small lamps in a blizzard. The lamp-yellow fire behind the ice in its chest is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* It knocks the hammer on the floor to get the fish out. No. It shrugs and swings: the air itself freezes along the curve of the blow and hangs there as a blue arch, and then falls.

**Apex**
> Redesign the golem in image 1 as the key art of a final boss pet. Keep it readable as the same tall golem with huge shoulders, a core in its chest, three great rings on its back and one gigantic hammer, and change the rest as described. Huge and overwhelming. It is winter with a hammer. The body is a glacier in the shape of a king, blue and deep, with sunken ships and mammoths visible inside. The three great rings are frozen rivers standing in the air, their waterfalls stopped in mid-fall, and the planets are snow globes, each with its own lit village. The hammer is an iceberg on a mast, the larger half of it under the floor. The head is an iron mask in a crown of upward icicles, breath rolling down like fog. In its chest hangs a giant clock at one second to midnight, a small yellow lamp burning behind its glass, the brightest point. Every snowflake round it hangs perfectly still in the air, and there is a gap in the snow where it has moved its arm. Low camera looking up, three-quarter view, whole body, rings and hammer in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Nothing moves for a moment that is a little too long. Tick. The hand reaches twelve, twelve strokes run into one, and all the rivers in the rings fall at once, roar, and freeze again in the shape of the blow.


### 9.6 Mecha (Hot Sauce)
**Update installed. It was brass, springs and charm. Now it is version 9000, and it has read the manual aloud to everybody.**

**Colours:** ceramic white #F1F5FA, carbon #1E2530, plasma blue #27C7FF, signal red #FF3B30.

**Everyday moves:** Idle: panels open, turn, close; a voice line of light runs over its face. Walk: silent, it floats a hand above the floor and only pretends to step. Run: it folds into a sled with two jets. Eat: scans the food, prints a better one, eats both.

**Moment it gains the mutation (30 frames):** A blue grid is drawn over it from the feet up and the brass goes out like old lamps (1-12), a loading bar over its head stops at 99 for much too long (13-18), then 100, and white armour snaps on in one tenth of a second (19-30).

**Its powers:** Iron Bash becomes a rail hammer: the head flies along a line of light and comes back into the hand. Pepper Burst and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its winding key on top, its gear band round the middle and its three feet, and change the rest as described. The shell is a seamless white capsule with carbon panels and thin plasma blue lines, floating just above a round charging pad. The gear band is a ring of hovering white segments that turn without touching anything. The key on top is a glowing hologram of the old brass key. The three feet are folded landing legs, one of them stuck. The front has slid open a hand's width: cold fog, and a row of small red lights turning green one after the other, the last one blinking and thinking. The plasma light inside is the brightest point. A sticker has been scratched off, badly. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong plasma blue with small red accents rim light, dark steel blue background.

*Animation and VFX:* All lights are green except one. It blinks. It blinks. A small hand comes out and hits the shell. Green. Hatch: the segments fly apart into a perfect ball of pieces and hang there, and the baby drops out of the middle onto its behind.

**Baby**
> Redesign the baby golem in image 1. Keep its round body, big head, two huge round eyes, one oversized tool hand, one small three-fingered hand, two short legs and the key in its back, and change the rest as described. Cute and funny. The body is a smooth white ball like a new kitchen machine, some of the protective film still on it and peeling. The head is a round black glass screen with two huge blue pixel eyes, and at the moment they show a sad face and a tiny loading circle. The tool hand is a white power tool with twelve attachments, all of them out at once: corkscrew, brush, fork, a small umbrella. It has printed fifteen copies of its own hand and does not know how to stop. A cable with a plug drags behind it, looking for a wall. The blue ring light in its belly is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong plasma blue with small red accents rim light, dark steel blue background.

*Animation and VFX:* The eyes change: happy, heart, dollar, error. It turns itself off and on again. For one second it plays the old clock's tick-tock, looks surprised, and hugs itself.

**Grown**
> Redesign the young golem in image 1. Keep its wide stocky body, two big shoulder plates, hammer arm, three-fingered hand and two thick legs, and change the rest as described. Cocky and dangerous. The body is a compact battle frame, white ceramic plates over carbon muscles, red warning marks. The two shoulder plates have unfolded into rocket racks, every rocket with a different painted face. The hammer arm is a massive rail hammer, split down the middle, blue lightning between the halves. The head is a visor with one wide scanning eye, and a small red cap brim that does nothing at all and is there for style. Four thin extra tool arms on its back are screwing, welding and painting it while it fights. Heat makes the air shiver over its vents. The reactor in its chest, behind triangular glass, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong plasma blue with small red accents rim light, dark steel blue background.

*Animation and VFX:* Three red squares lock on the target, beep, beep, beeeep. The hammer splits, charges, and the blow comes first and the sound comes later. One of the small arms polishes the spot where it hit.

**Apex**
> Redesign the golem in image 1 as the key art of a final boss pet. Keep it readable as the same tall golem with huge shoulders, a core in its chest, three great rings on its back and one gigantic hammer, and change the rest as described. Huge and overwhelming. It is a space station that learned to walk. The body is a tower of white armour, docks and launch bays with small ships flying in and out, blue engines in the joints. The three great rings are colossal accelerator rings, light racing round inside them faster and faster, and the planets are armed satellites with folded solar wings. The hammer is an orbital cannon used the wrong way round, as a hammer, its core screaming blue. The head is a narrow visor under a crown of antennas. Holograms of old brass clockwork turn faintly inside the glass of its chest, round a reactor like a blue sun, the brightest point. Drones carry away the parts it has just outgrown. The floor under it is lit up in a landing grid. Low camera looking up, three-quarter view, whole body, rings and hammer in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong plasma blue with small red accents rim light, dark steel blue background.

*Animation and VFX:* The lights go out from the feet up, power down. Three heartbeats. A single brass tick. Then all three rings fire at once, it rises on a pillar of blue, turns the arena into a grid of light, and drops through it, hammer first.


### 9.7 Voidtouched (Sushi)
**It still ticks. But the ticking does not come from inside it any more. It comes from behind you.**

**Colours:** void black #08050F, tarnished silver #8C8AA0, hot magenta #FF2F9E, sick violet #5B1FA8.

**Everyday moves:** Idle: all its gears turn the wrong way. Walk: the sound of the step comes first. Run: it is standing still in each picture, and nearer. Eat: the food gets older, dust, gone; it burps a minute later.

**Moment it gains the mutation (30 frames):** All clocks near it stop, its own gears go on, backwards (1-12), its face plate opens like a door and there is only a long dark corridor with one lit window at the end (13-18), someone in there comes closer, much too fast, and shuts the door from inside (19-30).

**Its powers:** Iron Bash becomes the shadow of a hammer: the shadow falls, the target breaks, and the hammer arrives afterwards. Blade Roll and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its winding key on top, its gear band round the middle and its three feet, and change the rest as described. The shell is a black grandfather clock bent into the shape of an egg, tarnished silver, its glass door cracked. The gear band is a ring of teeth, real ones. The key on top is a long black finger that turns itself. The three feet are three hands standing on their fingertips. The clock face has too many hands and numbers that crawl, and it has a pupil. Through the open door you see a staircase going down with magenta light at the bottom, the brightest point, and wet small footprints that lead out, not in. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Tick. Tick. The pupil turns to the player. No tock. The three hands take one step nearer, stop, and act as if they always stood there. Hatch: the door creaks open, nobody is there, it shuts. The baby is now sitting next to the egg, and has been for a while.

**Baby**
> Redesign the baby golem in image 1. Keep its round body, big head, two huge round eyes, one oversized tool hand, one small three-fingered hand, two short legs and the key in its back, and change the rest as described. Cute and funny. The body is a small black alarm clock with a crooked silver bell for a hat. It has a round pale clock face with two large friendly eyes and a zip for a mouth. The tool hand is a big black pair of scissors made of clock hands. Its shadow on the wall has four arms and is waving, and the baby is waving back, delighted to have a friend. It is dragging a stuffed rabbit with clock keys for ears. A string of magenta light hangs from the zip, where something is trying to look out, and that light is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* It opens the zip a tiny bit, puts its ear to it, giggles and nods. Zip. The shadow hands it a flower; the flower is real. It eats it.

**Grown**
> Redesign the young golem in image 1. Keep its wide stocky body, two big shoulder plates, hammer arm, three-fingered hand and two thick legs, and change the rest as described. Cocky and dangerous. The body is hollow: a suit of black armour like the case of a tall clock, and inside there is nothing but chains, weights and slow magenta mist. The two shoulder plates are cracked clock faces, and each shows how much time you have left, and they disagree. The hammer is a door-sized iron pendulum on a long chain, its edge burning with violet light. Where the head should be, a silver mask hangs in the air a hand too far forward, smiling, and there are finger marks round its edge. A crowd of thin arms holds the back of the armour shut. Its feet do not quite reach the floor. The magenta light where its chest door does not close is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The pendulum swings, once, and everything it passes is grey for a second. The mask turns to look at the player; the body does not. Then the body turns, and the mask has already moved.

**Apex**
> Redesign the golem in image 1 as the key art of a final boss pet. Keep it readable as the same tall golem with huge shoulders, a core in its chest, three great rings on its back and one gigantic hammer, and change the rest as described. Huge and overwhelming. It is the house at the end of time. The body is a leaning black cathedral of clocks, thousands of them, every face an eye, every eye turned to us. The three great rings are torn halves of huge clock faces that turn against each other like jaws, the numbers falling out, and dead grey moons with doors in them ride where the planets were. The hammer is a giant blade-edged pendulum hanging from the sky itself; nothing holds it. A long black mantle of arms spreads behind it, each hand holding a small stopped watch with a name on it. The silver mask is broken, and behind it there is a child's bedroom with the light on. Things fall upward round it. The magenta crack down the middle of its chest, with something enormous looking through, is the brightest point. Low camera looking up, three-quarter view, whole body, rings and hammer in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Every clock stops. The eyes close, row after row, like windows at night. One is left. It blinks. In the dark the pendulum has already swung, and the picture is cut in two halves that slide apart and then, with a click, fit again.


### 9.8 Cosmic (Pizza)
**The brass balls on its rings were only a model. Somebody at the forge used the wrong hammer, and now they are real.**

**Colours:** space blue #0B1450, sun orange #FF8A1F, ring lilac #A58BFF, sea teal #2FE0C8.

**Everyday moves:** Idle: a small moon orbits its head; it follows it with its eyes until it is dizzy. Walk: it weighs almost nothing, each step is a slow long jump. Run: it falls sideways, round the player, in orbit. Eat: the food gets a ring and two moons, and is swallowed with an apology to the people on it.

**Moment it gains the mutation (30 frames):** Its bolts come loose and float up (1-12), its body comes apart into gears that begin to orbit an empty middle (13-18), a spark, a small sun lights there, and gravity slams everything back on (19-30).

**Its powers:** Iron Bash becomes a planet swung on a chain of light, with seas and weather and all. Cheese Wall and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its winding key on top, its gear band round the middle and its three feet, and change the rest as described. The shell is a dark blue globe of glass with a real small solar system inside, planets moving slowly round a tiny burning sun, the brightest point. The gear band is a wide lilac planet ring made of ice and lost bolts. The key on top is a rocket, stuck nose first and still smoking. The three feet are three small moons with craters, one with a flag on it. A piece of the glass has broken out, and stars run out of the hole like sand and float away. Inside, a small brass hand has caught a comet by the tail. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong teal and orange rim light, black navy background.

*Animation and VFX:* The hand lets the comet go, and it flies round, three times, and out. An astronaut as small as an ant plants another flag. Hatch: the sun inside takes a breath, swells, everything goes white and silent, and the baby sits in the middle with a moon in its mouth.

**Baby**
> Redesign the baby golem in image 1. Keep its round body, big head, two huge round eyes, one oversized tool hand, one small three-fingered hand, two short legs and the key in its back, and change the rest as described. Cute and funny. The body is a round little planet with an ocean, a cloud and one very surprised whale. A lilac ring sits on it like a rubber swimming ring. The head is a big astronaut helmet, the glass fogged, two enormous eyes behind it. The tool hand is a butterfly net twice its size, and it has caught a star that is pulling it off its feet. A small moon bumps against the back of its helmet again and again. The key in its back is a satellite dish. Its cheeks are full of glowing stardust, and its breath sparkles. The star in the net is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong teal and orange rim light, black navy background.

*Animation and VFX:* The star wins; the baby flies round the arena behind it like a flag, legs last. It lets go, floats down on its ring, and the moon arrives, bonk, a little later.

**Grown**
> Redesign the young golem in image 1. Keep its wide stocky body, two big shoulder plates, hammer arm, three-fingered hand and two thick legs, and change the rest as described. Cocky and dangerous. The body is dark blue night in the shape of a wrestler, galaxies turning slowly under brass armour. The two shoulder plates are halves of a burst planet, their cores still glowing orange, mountains and small cities on top. The hammer is a moon on a meteor-iron handle, its face full of craters from other people's faces. A belt of asteroids hangs round its hips by its own weight. A comet is tucked behind one ear like a pencil. Its beard is a small lilac nebula with lightning in it. Loose stones and one cow float up round its boots. The young star in its chest is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong teal and orange rim light, black navy background.

*Animation and VFX:* It throws the moon up, and the tide goes out all over the arena; it catches it, and the tide comes in. It spins it on one finger and winks: day, night, day, night.

**Apex**
> Redesign the golem in image 1 as the key art of a final boss pet. Keep it readable as the same tall golem with huge shoulders, a core in its chest, three great rings on its back and one gigantic hammer, and change the rest as described. Huge and overwhelming. It is the smith who made the sky, and he has come to look at his work. The body is open space held in shape by golden armour, whole spiral galaxies turning where muscles would be. The three great rings are the orbits of a living solar system: true planets as large as towers ride on them, with oceans, storms, burning deserts, and lights on their night sides. The hammer is a dying star held in a cage of iron, dripping light. The face is an old kind mask with a beard of nebulas and two suns for eyes, one setting. A black hole is worn as a buckle on its belt, bending all the lines near it. On its palm lies the earth, very small, and it is careful. The newborn sun in its chest is the brightest point. Low camera looking up, three-quarter view, whole body, rings and hammer in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong teal and orange rim light, black navy background.

*Animation and VFX:* It closes its hand and the stars go out, all of them. In the dark, a hammer blow, far away. Then a second, nearer. The third is here: one spark, and out of it the whole sky is thrown again, planets, moons, rings, and they fall into place round it, click, click, click.


### 9.9 Prismatic (Energy Soda)
**The lamp of a lighthouse, who found out that one colour is boring.**

**Colours:** clear glass #F4FBFF, then red #FF3347, orange #FF9320, yellow #FFE63B, green #2FE06E, blue #2F86FF, violet #A145FF.

**Everyday moves:** Idle: its head turns like a lighthouse and paints the floor. Walk: each step lands on a tile of another colour that was not there before. Run: six coloured copies run beside it and fall into one. Eat: chews, and the colours of the food go up its glass belly in layers, like a cocktail.

**Moment it gains the mutation (30 frames):** White light falls on it from above and it goes grey (1-12), it turns clear as glass, you can see each gear in it (13-18), then the light finds the right angle and it breaks into all its colours, and it laughs (19-30).

**Its powers:** Iron Bash becomes six glass hammers in six colours, one after another, and the seventh is white. Sugar Rush and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its winding key on top, its gear band round the middle and its three feet, and change the rest as described. The shell is cut from one giant clear gem with hundreds of flat faces, and the golden clockwork can be seen turning inside. The gear band is six thick glass gears in red, orange, yellow, green, blue and violet, stacked and turning at different speeds, throwing moving bars of colour over the floor. The key on top is a crystal butterfly that opens and closes its wings. The three feet are three glass marbles. A white beam goes in at the back and comes out of the crack at the front as a hard rainbow fan, the brightest point, and a small glass hand is trying on the colours like gloves. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The gears turn until two colours lie over each other and make a third, and the hand claps. Hatch: the six gears stop in line, the light goes straight through, one clean high note, and the gem falls open like an orange, a slice of each colour.

**Baby**
> Redesign the baby golem in image 1. Keep its round body, big head, two huge round eyes, one oversized tool hand, one small three-fingered hand, two short legs and the key in its back, and change the rest as described. Cute and funny. The body is a round glass gumball machine, full of glowing balls in every colour. The head is a big soap bubble of crystal with two huge eyes, the left one blue, the right one orange, changing. The tool hand is a giant paintbrush of glass threads, and it has painted half of itself, the floor, and a very annoyed cat. The key in its back is a windmill of coloured glass. It is holding a grey stone in its small hand and is about to make its day. It has rainbow footprints on its own head, nobody knows how. The white light in its belly, behind the balls, is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* It hiccups, and a ball drops out and hops away; each hop leaves a ring of another colour. It catches it, puts it in the slot, turns its own handle, and is thrilled to win a ball.

**Grown**
> Redesign the young golem in image 1. Keep its wide stocky body, two big shoulder plates, hammer arm, three-fingered hand and two thick legs, and change the rest as described. Cocky and dangerous. The body is black iron holding hundreds of thick panes of coloured glass, like a church window that lifts weights. The two shoulder plates are fans of glass blades, red to yellow on the left, green to violet on the right, open like a peacock. The hammer is a cube of pure crystal with a white line of light trapped in it, bouncing from wall to wall, faster. A mirror mask covers its face, and in it we see ourselves, upside down, in six colours. Hard bright triangles slide over the floor and cut the dark. One pane is cracked and flickers and it does not care. The white lamp in its chest is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* It closes the fans: dark. It opens them with a snap and six beams stand in the air like bars. It plays them like a harp with one finger, then hits them all at once with the hammer.

**Apex**
> Redesign the golem in image 1 as the key art of a final boss pet. Keep it readable as the same tall golem with huge shoulders, a core in its chest, three great rings on its back and one gigantic hammer, and change the rest as described. Huge and overwhelming. It is a cathedral of light with a temper. The body is a tower of crystal, clear as water, golden clockwork turning deep inside. The three great rings are colossal lenses, thick at the middle like those of a lighthouse, and they gather light and throw it across the whole sky in turning beams of six pure colours; where the planets were, cut gems as large as houses burn like coloured suns. The hammer is a mountain of prisms that breaks every beam it meets into a hundred more. The head is a lighthouse lamp in a crown of glass flames with two white eyes. Its shadow is not black: there are six of them, each a different colour, each in a different pose. The floor is a dark mirror and shows it all again. The blinding white lamp in its chest is the brightest point. Low camera looking up, three-quarter view, whole body, rings and hammer in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The rings swing shut in front of the lamp, one, two, three, and it is night. A pin of white light, thin as a hair, comes out and touches the enemy, quite gently. Then the lenses line up. All six colours slam into that one point, and the arena goes white with a rainbow edge.


### 9.10 Celestial (Dragon Fruit)
**Somebody has to wake the sun every morning. It is this one, and it has never been late.**

**Colours:** pearl #FFF9EE, morning gold #FFD36B, dawn pink #FFA9B8, soft blue #A9D8FF.

**Everyday moves:** Idle: feathers fall from it that turn into notes when they land. Walk: it goes on tiptoe, because people are asleep. Run: small doves lift it by the shoulders and hurry. Eat: it breaks the food in two and puts one half down for someone we cannot see; the half is gone when we look again.

**Moment it gains the mutation (30 frames):** A single bell, far off; it looks up and takes off its hat (1-12), a stair of light comes down and it is drawn up it, one step, two (13-18), then a tall golden door opens above, and it comes back down on two wings of light, ringing (19-30).

**Its powers:** Iron Bash becomes a church bell swung in both arms, and the ring of gold it makes goes through everything. Dragon Breath and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its winding key on top, its gear band round the middle and its three feet, and change the rest as described. The shell is a great pearl bell turned upside down into an egg, with raised clouds and doves in soft gold. The gear band is a golden halo with small bells for teeth. The key on top is a weather vane in the shape of a sleeping rooster with a nightcap. The three feet are three cherub robots with puffed cheeks, carrying it, and one has fallen asleep on the job. The shell has opened a little like curtains in the morning, and pink dawn light falls out in long rays, the brightest point. A sign on a string hangs on the front: a drawing of a moon and a finger on lips. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, dusk blue background.

*Animation and VFX:* The rooster snores; one bell rings very softly and all three cherubs say shh. Hatch: the rooster opens one eye. It crows. Light, bells, feathers, the cherubs drop everything, and the baby yawns in the middle of a sunrise and pulls the shell back over its head.

**Baby**
> Redesign the baby golem in image 1. Keep its round body, big head, two huge round eyes, one oversized tool hand, one small three-fingered hand, two short legs and the key in its back, and change the rest as described. Cute and funny. The body is a small round pearl bell with a golden clapper for feet that rings whenever it moves, and it is trying to sneak. It wears a long nightcap and slippers with wings. The tool hand is a golden candle snuffer on a pole, much too tall. Its big eyes are half shut and there are soft pink cheeks under them; a halo hangs from one ear, on a hook. A dove sits in the nightcap with a tiny blanket. It holds a very small lit candle and hides it from the wind with its whole body. That candle is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, dusk blue background.

*Animation and VFX:* Tiptoe, tiptoe, ding. It freezes, one foot up, eyes wide. Tiptoe, ding. It takes the clapper out, holds it tight, sighs, and the halo falls off and rolls round it: diiiing.

**Grown**
> Redesign the young golem in image 1. Keep its wide stocky body, two big shoulder plates, hammer arm, three-fingered hand and two thick legs, and change the rest as described. Cocky and dangerous. The body is a broad pearl and gold bell-ringer in a sleeveless robe of white silk, with arms like bridge cables. The two shoulder plates are folded wings of golden feathers, hard as knives. The hammer is a great golden bell held by its crown and swung as a club, rings of light still running out of its mouth. The mask is calm and handsome, eyes shut, a sun painted on the forehead, and one corner of its mouth knows exactly how good it looks. A thick bell rope is wound round one arm. Its halo is a gear, turning tooth by tooth. White feathers and glowing dust hang in the air where it has been. The dawn behind the open gate of its chest is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, dusk blue background.

*Animation and VFX:* It lets the bell drop, catches it on the rope a finger above the floor, silence. A small tap with one knuckle. The note grows, and grows, and golden rings push everything out of the way.

**Apex**
> Redesign the golem in image 1 as the key art of a final boss pet. Keep it readable as the same tall golem with huge shoulders, a core in its chest, three great rings on its back and one gigantic hammer, and change the rest as described. Huge and overwhelming. It is the morning itself, with a hammer. The body is a white tower with a hundred golden bells swinging in its arches, and stairs of cloud. The three great rings are halos of burning gold, one of bells, one of feathers, one of running light, and where the planets were ride small dawns, noons and sunsets. Six colossal wings of pearl and pink open behind the rings and fill the sky. The hammer is a bell as big as a church on a shaft of pure light. The face is a serene golden mask with a beard of cloud, and tears of light run down it, happy ones. Under its feet the night is rolled up like a carpet, stars and all. The rising sun, held in its open chest like a heart, is the brightest point. Low camera looking up, three-quarter view, whole body, rings and hammer in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, dusk blue background.

*Animation and VFX:* It lifts one finger, and all the bells hold their breath. The arena goes dark blue, a few stars, someone snores. Then it swings, one stroke, and the sun comes up in its chest, over the edge of the floor, and through every wing at once, ring after ring of gold.


## 10. Build notes
- **Order:** normal Egg, Baby, Grown, Apex first, then mutations. No image, no model: I need your picture of each one before I build it.
- **Model:** 3D shape from your `_Clean` image, cleaned in Blender to the triangle limits in section 2, painted texture plus a glow map for eyes, core and planets. Mutation pieces count toward the limit.
- **Metal look:** brass needs something to reflect. Use a `SurfaceAppearance` with metalness high on the plates and low on the enamel, and paint soft light and dark into the colour map, or it turns black in the shade.
- **Hard parts:** give each plate, forearm and boot to one bone only (weight 1), so metal never bends. Elbows, knees and neck are balls that sit half inside the plates, so no gap opens when they turn.
- **Gears and rings:** real teeth only where the outline shows them (egg band, one side gear, the outer ring). Paint the rest. The three Apex rings are one mesh each and turned by script.
- **Hammer:** a separate mesh joined to RightHand, so a mutation can swap it. Test that it does not cut the floor in Ability_AoE.
- **Rig:** `Master_Biped` does not exist yet. It is made once, after your yes to section 1, and then reused by 007, 008, 019, 023, 025, 029 and 030.
- **Effect size:** Egg shows the core only, Baby one funny accident, Grown one floor or tool effect, Apex everything. Lower the particles on phones.
- **Timing:** about half a second of wind-up, brightest in the first quarter, quick fade. The largest flash belongs to evolution, gaining a mutation and the ultimate.
- **Not tested yet:** no image, model or animation has been made from this file. Only the effects in section 11 are built.

## 11. Built VFX for every interaction
These effects exist: 101 for this creature, plus 40 for its 10 mutations. They are in `assets/vfx/creatures/CreatureVfx.rbxm`, and a picture of each is in [vfx/004_VFX.jpg](vfx/004_VFX.jpg) (mutations: [Mutations_VFX.jpg](../_SHARED/Mutations_VFX.jpg)).
17 are made for this creature alone; change them in `LineRecipes.luau`. Names with ^ are shared by Metal creatures and names with * by all creatures, in this creature's colours and shapes; change them in `Recipes.luau`. Shared foods and combos also play this creature's own twist on top. Then run `lune run BuildCreatureVfx`.
Not done yet: the game does not play them (a separate step), nobody has looked at them in Roblox Studio, and the pictures in `sprites/` need uploading, with their ids in `Sprites.luau`.

**Egg**

| Effect | What the player sees |
|---|---|
| EggAura | a gear band ticks round the egg, small sparks |
| EggWobble | the gear jumps one tooth, sparks spray |
| EggTouch * | a soft ring and a few gears answer the hand |
| EggHatch | the gear spins up, the halves unscrew, light pours out |

**Everyday**

| Effect | What the player sees |
|---|---|
| Idle | a gear turns behind it, a spark falls |
| Walk * | its own print glows and fades under each step, gears jump up |
| Run | sparks and steam fly from its feet |
| Jump * | a ring stays where it left the ground |
| Land * | dust ring and a small bounce of gears |
| Happy | it strikes its own chest like a bell, gears jump out |
| Bored * | it blows out a few gears and watches them |
| EatBite * | gears chip off at each bite |

**Growing**

| Effect | What the player sees |
|---|---|
| GainXp * | a few gears fly into its chest |
| LevelUp * | its sign opens on the floor, gears lift it in a pillar of light |
| EvolveBaby | it powers on: rings light one by one |
| EvolveGrown | plates bolt on with showers of sparks |
| EvolveApex | brass rings lock into orbit, then one anvil strike |
| ApexAura | an orrery turns round it, planets on brass rings |
| LearnPower * | gears fly into its head and light up |
| GainMutation * | it goes dark, then bursts out in its new colours |
| EmpoweredGlow * | a bright outline of light and slow gold sparks that stay on |
| FavouriteFood * | hearts burst out with its gears |
| RefuseFood * | a grey puff; the food bounces off |

**Player and base**

| Effect | What the player sees |
|---|---|
| Petted * | hearts float up |
| Placed * | its sign lights up on the floor under it |
| PickedUp * | a short trail of gears from the floor |
| GiveMoney * | coins jump out of it |
| Stolen * | a red alarm ring and sweat drops |
| Saved * | a shield flashes, then hearts |
| Sold * | it turns into light and coins |
| Fused * | light is drawn in, a pause, then a huge flash |

**Swallowing a food**

| Effect | What the player sees |
|---|---|
| FoodBreadCrumb * | golden crumbs hop round its head; gears click round it |
| FoodTaco * | a glowing taco shell snaps shut round it and rings; gears click round it |
| FoodBanana * | it skids, a yellow streak under its feet; gears click round it |
| FoodNoodles * | a noodle whirl winds round it; gears click round it |
| FoodIceCream * | brain freeze: ice snaps shut on its head and pops off; gears click round it |
| FoodHotSauce * | it turns red and fire shoots from its mouth; gears click round it |
| FoodSushi * | two clean cuts cross in the air; gears click round it |
| FoodPizza * | melted cheese drips and sets into a golden plate; gears click round it |
| FoodEnergySoda * | fizz, lightning, and it shakes into a blur; gears click round it |
| FoodDragonFruit * | it burps a curl of pink fire; gears click round it |
| FoodLuckyTaco * | four-leaf clovers spin round it; gears click round it |

**Finding a combo**

| Effect | What the player sees |
|---|---|
| ComboMix * | the foods circle its head and are crushed together; a great gear turns behind it |
| ComboStreetFeast * | a night market lights up, plates land in a ring; a great gear turns behind it |
| ComboSweetSlip * | a frozen banana slide carries it round; a great gear turns behind it |
| ComboSnackBox * | a box of light bursts open full of snacks; a great gear turns behind it |
| ComboSpicyTaco * | a burning taco races round it; a great gear turns behind it |
| ComboFireRoll * | it curls into a black and red wheel of fire; a great gear turns behind it |
| ComboPartyNight * | coloured spots, notes and confetti on the beat; a great gear turns behind it |
| ComboTropicalInferno * | a volcano with palms erupts under it; a great gear turns behind it |

**Own battle powers**

| Effect | What the player sees |
|---|---|
| PowerBasic | a wrench knock, sparks and one loose gear |
| PowerFirst ^ | Iron Bash: one hammer blow, sparks to the sky |
| PowerSecond ^ | Steel Plate: plates slam on, one, two, three |
| UltimateCharge | the whole sky machine turns over its head |
| UltimateStrike | a hammer the size of a house comes down on a glowing anvil |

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
| Enter | it lands, the floor turns like a clock |
| Windup * | light gathers in its chest: the cue to dodge |
| Charging * | rising rings and sparks while it charges |
| DashIn * | speed lines and a ring behind it |
| DashAway * | a puff and a line of gears where it was |
| DodgeStep * | a quick side streak |
| PerfectDodge * | time seems to stop: a bright ring and a clear flash |
| Counter * | it turns the blow round and throws it back as gears |
| Hurt * | a hit star and flying bits |
| StrongHit * | a big gold hit star, cracks in the floor, flying gears |
| WeakHit * | a small dull puff |
| Blocked * | a shield plate lights where it was hit |
| Clash * | two lights push against each other, sparks everywhere |
| SwapOut * | it turns into light and shoots up |
| SwapIn * | light falls down and it stands in it |
| KnockedOut | springs and gears fall out, the light flickers off |
| Win | all its rings open and planets of light rise |
| Lose * | a small grey rain cloud |

**Status effects**

| Effect | What the player sees |
|---|---|
| StatusBurn * | flames sit on its back, smoke above |
| StatusStun * | gears circle its head |
| StatusShield | brass rings turn into a cage of light |
| ShieldBreak ^ | plates fly off and ring on the floor |
| StatusHeal * | plus signs rise in a ring of light |
| StatusBoost * | arrows climb round it and its core burns |
| Cleanse * | a clean ring sweeps out and the flames go out |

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
