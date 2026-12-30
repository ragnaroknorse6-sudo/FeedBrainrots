# 019 Cindermole: complete creature file

Uncommon, Magma. The best digger in the world. It has never once come up where it wanted to.
Egg: Coalbed. Baby: Sootle. Grown: Furnacepaw. Apex: Cindermole.
There is no reference picture of this one in the project folder; the looks here come from docs/DESIGN_BOOK.md. If you have a picture and it differs, the picture wins.

**Contents:** 1 Skeleton, 2 Stages, 3 Everyday animations, 4 Evolution, 5 Powers, 6 Food, combos and status effects, 7 How to make the images, 8 Normal look, 9 Its 10 mutations at all 4 stages, 10 Build notes, 11 Built VFX. The names of all its pictures, models and clips are in [RESOURCES.md](RESOURCES.md).

## 1. Skeleton
**Creature: `Master_Biped`, the same locked 22 bones as 004, 007, 008 and 011. No new bones.**

```
RootBone                 whole body: dives, pops up, spins like a drill
└ HipBone                round bottom, waddle
  ├ SpineBone            chest, belly glow, apron plate, back armour
  │ ├ HeadBone           face, nose, helmet, lava lamp
  │ │ └ JawBone          mouth
  │ ├ LeftArm     └ LeftForearm   └ LeftHand      shovel hand with claws
  │ ├ RightArm    └ RightForearm  └ RightHand     shovel hand with claws
  │ ├ LeftWing1   └ LeftWing2                     not used, it has no wings
  │ └ RightWing1  └ RightWing2                    not used
  ├ TailBone                                      short stub, at the Apex a drill bit
  ├ LeftLeg       └ LeftShin      └ LeftFoot
  └ RightLeg      └ RightShin     └ RightFoot
```

| Stage | Bones it really uses |
|---|---|
| Baby | all except the wings; legs and shins hardly move, they are too short |
| Grown | all except the wings |
| Apex | all except the wings; the lava lamp follows HeadBone |

**It always comes up wrong, its signature joke:** it cannot see. Its glasses are on its forehead. It digs with all its strength, in the right direction, it is quite sure, and comes up: in a bathtub, in a football match, in a cake, under a hat. Then it takes a look at its map, turns it round, says "ah", and dives again. The Baby comes up under its own egg. The Grown comes up in the wrong battle. The Apex comes up on the wrong continent, and brings some of it along.
**Clack, its signature cue:** before each attack it takes hold of its helmet with one hand and pulls it down over its eyes: clack. From there it takes half a second. That is the player's cue to dodge: when the helmet goes clack, run. It sees nothing at all then, which makes no difference.
**The nose is its eye:** a glowing ember nose. It brightens when it smells something good, goes blue when it is cold, blinks when it is thinking.
**Claws like hot iron:** dark when it is resting, glowing at the tips when it digs. Whatever it touches has got five scorched stripes.
**Do not mix it up with 007:** 007 is a heavy rock gorilla with crystals. This one is round, low, busy, with a helmet, short legs, enormous shovel hands turned outward.
**Egg: `Master_Egg`:** RootBone (bed of coals, floor) and ShellBone (shell).
**Attachments:** GroundAttachment, ChestAttachment (belly glow and aura), MouthAttachment, LeftHandAttachment and RightHandAttachment (shovel hands). The egg has Ground and Chest only.
**Mutation parts never add bones.** Helmets, lamps, hats and glasses follow HeadBone, aprons, shoulder plates and backpacks SpineBone, belts HipBone, claws and tools the two Hand bones, shoes the Foot bones, the drill TailBone. Floating parts are separate small meshes moved by script.

## 2. Stages
| Stage | Model | Levels | Height | Shape | Character | Triangles |
|---|---|---|---|---|---|---|
| 1 Egg, Coalbed | Egg | before hatching | 3 | black charcoal egg on a bed of embers, one round red glow spot | breathes: dark, red, dark, red | under 1,500 |
| 2 Baby, Sootle | Stage1 | 1-4 | 2 | round black mole, ember nose, pan as a helmet, shovel hands as large as its head | digs first, thinks afterwards | under 4,500 |
| 3 Grown, Furnacepaw | Stage2 | 5-8 | 3.5 | stocky mole, glowing claws, apron plate like an oven door, miner's helmet | hard worker, master of the wrong turning | under 4,500 |
| 4 Apex, Cindermole | Stage3 | 9-10 | 5.5 | a mighty armoured digger, shoulders of iron, claws like excavator shovels, a lava lamp on its helmet | knows the whole Earth from inside, and still has to ask the way | up to about 10,000 |

Heights are in studs and are my suggestion.
**Normal colours:** soot black #231C1E, ember orange #FF7A2A, warm gold #FFD27A, hot red #FF3B2E, old iron #7C6A62.
**Uncommon rule:** as with 013, 015 and 018, between Common and Rare: one main feature, the shovel hands, and a few glow spots, here nose, claw tips and belly; at the Apex the lava lamp too. Its iron is work clothing, a helmet and an apron, not a suit of armour with ornaments. The wild effects belong to the mutations.

## 3. Everyday animations (30 frames per second)
It leads with the nose. The hands are always already doing something else.

| Clip | Frames | Bones that carry it | Baby | Grown | Apex | Effect |
|---|---|---|---|---|---|---|
| Idle | 60 loop | nose, both hands, belly breathes | looks for its glasses; pats itself all over; they are on its forehead | polishes one claw with the other; spark; again | the blob in the lava lamp rises, it watches it, has gone cross-eyed | its nose glows, a wisp of smoke |
| Walk | 30 loop | waddle, HipBone left, right, hands swing | bumps into things; excuse me, it says to the lamp post | shovels, even while walking; there is a ditch behind it | each step a small crater, neatly smoothed over | its own print glows and fades, embers jump up |
| Run | 20 loop | Root sinks, only the back can be seen | a small bump with a helmet on races through the floor | a glowing line, zigzag | the ground swells up like a wave | a glowing tunnel line in the floor |
| Happy | 45 loop | Root spins, both hands up | pops up, down, up, elsewhere, hello, hello | dances like a coal miner on a Friday | drums on its helmet, the lamp bubbles over | it digs a circle and pops up in the middle |
| Eat | 50 | hands scoop 1-12, Jaw 13-38, swallow 39-50 | eats what is lying next to it first; that was the plate | toasts it on its belly, turns it over once | opens its apron, puts it in, waits, ping | the food's own effect at frame 39 |
| Egg idle | 40 loop | ShellBone breathes | | | | coals breathe: dark, red, dark, red |
| Egg wobble | 24 | ShellBone | | | | a poke, sparks fly up the chimney |
| Egg hatch | 30, `TriggerVFX` at 18 | ShellBone | | | | the glow spreads and the shell falls to ash |

**Battle clips (24 frames each):** in each of them it takes hold of its helmet in frame 1 and pulls it down in frame 5, clack.

| Clip | Motion | Marker |
|---|---|---|
| Ability_Free | clack 1-6, one short jab with a hot claw 7-11, pushes the helmet up: did I get him? 12-24 | `TriggerVFX` at 7 |
| Ability_Melee | clack 1-6, down into the floor 7, comes up under the foe, he is sitting on its helmet 8-14; it looks for him everywhere 15-24 | at 8 |
| Ability_Ranged | clack 1-6, scoops up a lump of lava behind it with both hands 7-9, throws it over its head 10-14, wipes its hands on its apron 15-24 | at 10 |
| Ability_AoE | clack 1-6, both hands flat on the floor 7-10, heat 11-16: the floor goes soft; it lifts one foot, the shoe stays 17-24 | at 11 |

## 4. Evolution
| Change | Animation | Effect |
|---|---|---|
| Egg to Baby (60 frames) | glow, dark, glow; the red spot spreads to the tip 1-29; at 30 the shell falls to ash, quite quietly; there is nobody in it 31-36; everybody looks at one another; behind us the floor breaks open: up it comes, blink, blink, facing the other way 37-52; it turns round. Ah 53-60 | glow, ash, a hole in the wrong place |
| Baby to Grown (75) | dives 1-8; clang, from below, a bump in the floor; clang, a bigger one; clang, the biggest one 9-29; swap at 30, a claw comes through the floor, white-hot, a second one; it pulls itself up as if out of a swimming pool 31-52; blows on its claws, tsss, looks at them; they are really large now; scratches its ear, very carefully 53-75 | claws on the anvil of the world: clang, clang, clang |
| Grown to Apex (90) | looks at its map, turns it, nods, dives 1-14; a long way off a volcano goes up; wrong; a tower tips over; wrong; closer 15-29; swap at 30, the floor bulges, larger, larger, and it breaks out of a crater, lava up to the ceiling 31-56; it stands there, enormous, steaming; on its helmet sits a glass bulb in which a red blob rises 57-74; it puts the glasses on: oh! There you are 75-90 | the floor swells, it erupts out of a crater |

A mutation keeps these moves and swaps in its own material, colours and gain effect.

## 5. Powers
| Power | Stats | Clip | What happens |
|---|---|---|---|
| Bonk (basic) | 30, no cooldown | Ability_Free | a hot claw jab, tsss |
| Lava Lob (element 1) | 120, 10 s | Ability_Ranged | a glowing lump flies in a high arc, everybody watches it, it lands and splashes fire (`Orb_Comet`) |
| Melt (element 2, level 5) | 80 and burn, 13 s | Ability_AoE | the floor turns to lava under the foe; everybody knows this game; there is no sofa (`Pillar_Nova`) |
| Food and combo powers | from the food | Free, Melee, Ranged or AoE | use its colours #FF7A2A and #FFD27A, or its mutation's |
| Ultimate move | clip only, no power uses it yet | Ability_Ultimate 36f | dives; a glowing bump races through the floor, past the foe, back, past him again, it stops, one hears paper rustle 1-19; ah 20; it comes up exactly under the foe with a volcano on its head 21-28; it is more surprised than he is: it worked! 29-36 |

Strong against Metal and Earth. Weak to Water and Wind. A Heatwave helps it, a Snowstorm hurts it.

## 6. Food, combos and status effects
It is Uncommon, so it eats the ten Common and Rare foods. **Legendary food is locked for it (your decision, 2026-12-29)**, and with it Genesis, Supernova, Eclipse, Nebula, Singularity and the combos Cosmic Diner, Starfall and Big Bang.

**What it does with each food. The effect fires on the swallow, frame 39 of Eat.** The built effect is the shared food effect, and its helmet lamp bubbles over; the last column also says where it comes up afterwards.

| # | Food | Power | Eating animation | Swallow, body and where it comes up |
|---|---|---|---|---|
| 1 | Bread Crumb | Crumb Toss | toasts each crumb individually, on both sides | golden crumbs hop round its head; comes up in: a baker's hat |
| 2 | Taco | Shell Up | thinks it is a helmet, tries it on, mirror? | a glowing taco shell snaps shut round it, it knocks from inside; comes up in: Mexico |
| 3 | Banana | Slip Kick | peels it with ten claws at once | skids across the floor, comes up in: the monkey house, everybody is staring |
| 4 | Noodles | Slurp | follows one of them to its end, underground | a noodle whirl winds round it; comes up in: the plate next door |
| 5 | Ice Cream | Frost Jab | it has melted before it arrives, every time; it has never tasted any | ice snaps shut on its head: so that is it! pops off; comes up in: an igloo, not for long |
| 6 | Hot Sauce | Pepper Burst | drinks it like milk, refreshing | glows up to the ear tips, all relaxed; comes up in: a chimney |
| 7 | Sushi | Blade Roll | now it is grilled fish | two clean cuts, its map is in four pieces; comes up in: a fishing net |
| 8 | Pizza | Cheese Wall | bakes it properly for once, 400 degrees, on its tummy | cheese drips from its claws and sets into a golden plate; comes up in: a pizza oven, feels at home |
| 9 | Energy Soda | Sugar Rush | digs down, up, down, up, down | the whole floor is like a cheese; comes up in: everywhere |
| 10 | Dragon Fruit | Dragon Breath | shovels a bed for it, plants it | a curl of pink fire, its nose lights it again; comes up in: a dragon's cave, says sorry |

Lucky Taco (from the pack, no power): for once it comes up exactly in the right place. It does not believe it, and dives again.

**Combo unlock (45 frames): it digs a hole, throws the foods in, one after another 1-14, stamps the earth down at 15, sits down on top; there is a rumbling under its bottom 16-30, it looks down; looks at us 31-33; the floor cracks and glows with joy, it flies up, and the effect comes out 34-45.**

| Combo | Foods | What it does | Effect |
|---|---|---|---|
| Street Feast | Taco, Noodles | is the grill; everybody lays something on it | a night market lights up, plates land in a ring |
| Sweet Slip | Banana, Ice Cream | melts its way down the slide | a frozen banana slide carries it round |
| Snack Box | Bread Crumb, Taco, Banana | comes up in it | a box of light bursts open full of snacks |
| Spicy Taco | Taco, Hot Sauce | feeds coal, faster, faster | a burning taco races round it |
| Fire Roll | Hot Sauce, Sushi | rolls into its tunnel, comes out of another one | a black and red wheel of fire |
| Party Night | Pizza, Energy Soda | its lava lamp is the lighting | coloured spots, notes and confetti on the beat |
| Tropical Inferno | Banana, Dragon Fruit | it was supposed to be a swimming pool | a volcano with palms erupts under it |

**Status effects (animation of the body, then the effect):**

| Status | Body | Effect |
|---|---|---|
| Burn | holds a sausage over its own back | flames on its back, smoke above |
| Stun | its helmet turns, its head does not | embers circle its head |
| Shield | shuts its apron like an oven door, ping | its apron plate glows, a wall of coals |
| Heal | puts one more coal in its tummy, sighs | plus signs rise in a ring of light |
| Boost | rubs its claws together until they are white | arrows climb round it and its core burns |
| Cleanse | knocks the ash out of its helmet | a clean ring sweeps out and the flames go out |

## 7. How to make the images
Every prompt is complete: paste one, get one image. Save each picture in `images/` with the name in [RESOURCES.md](RESOURCES.md), for example `019_Stage3_Frozen.png`.
1. **Normal look first (section 8).** These prompts need no reference picture. Start with the Apex, choose the one you love, then attach it as image 1 for the Grown, Baby and Egg and add: "The same creature family as image 1."
2. Fix one thing per message, for example: "Make the shovel hands twice as large. Keep everything else identical."
3. **It is a mole.** If it looks like a bear or a badger, write: "Make it a mole: long pointed snout with a round glowing nose, tiny eyes under glasses, no visible ears, smooth short fur, very short legs, huge shovel hands turned outward. Keep everything else identical."
4. **Then the mutations (section 9).** Attach your finished normal picture of the same stage as image 1. This keeps it the same creature in all ten.
5. When you love one, paste this in the same chat to get the picture I build from. Its name ends in `_Clean`:

> Show exactly this creature again as a model sheet for a 3D artist: front three-quarter view, standing upright and relaxed on both short legs, both arms held well away from the body, shovel hands open with the claws apart, mouth closed, helmet pushed up so that the face can be seen. Keep every shape, ornament, colour and surface pattern identical. Show only the solid creature with empty space around it: no other animals, no hole in the ground, nothing in its hands, no detached pieces, sparks, particles, beams, smoke or floor effects. Even neutral studio light, plain mid-grey background.

(For an egg, replace the pose words with "upright on a plain floor".)

## 8. Normal look

**Egg: Coalbed**
> Design a creature egg for a video game, the egg of a magma mole. An egg of black charcoal, with facets like a freshly broken piece of coal, glossy at the edges, resting on a round bed of glowing embers in an old iron pan with three feet. In the middle of the front it has one round spot, as large as a plate, glowing red-orange, warm, the brightest point, and it is breathing: one sees fine cracks running out from it like from a sun. In the glow the shadow of a very long nose, and two enormous hands, that are already trying where it goes out. In front of it, as close as it can, sits a firefly beetle in a woolly scarf on a folding stool, a sausage on a stick, his feet stretched out: he only came to warm himself. He has already been here for three weeks. He has brought a small carpet along. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong ember orange rim light, dark smoky cave background.

*Animation and VFX:* Dark. Red. Dark. Red. The beetle turns his sausage. Dark. It stays dark. He looks up. From under his carpet comes a red glow. He lifts it up at one corner.

**Baby: Sootle**
> Design a baby magma mole for a video game. Cute and funny. A round, soot-black little mole with short velvet fur, a long pointed snout, and at the end of it a nose like a glowing ember, orange, gigantic pink shovel hands with small glowing claw tips, two tiny legs, an old frying pan upside down on its head as a helmet, far too large, and on its forehead a pair of thick round glasses, which it is looking for. It has dug very hard. It wanted to go to the kitchen. It has come up in the middle of a wedding cake, right at the top, between the little sugar bride and the little sugar groom, cream on its nose, arms wide, beaming: here I am! All of the guests have stopped in the middle of the song. It is holding a map in one hand, upside down. The orange light of its nose in all that white is the brightest point. Eye-level three-quarter view, whole creature and both big hands in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong ember orange rim light, dark smoky cave background.

*Animation and VFX:* Blink. Blink. It feels the sugar groom all over. Grandma? It turns its map round. Ah. It sinks back into the cake. It gets quiet. A bump travels through the buffet.

**Grown: Furnacepaw**
> Design a young magma mole for a video game. Clever and dangerous. A stocky, strong, soot-black mole breaks through a wall of rock, shoulder first, in a shower of glowing splinters, a dented miner's helmet with a lamp on its head, before its chest hangs a thick iron plate like the door of a stove, with bars, behind which it is burning. Its arms are short and as thick as logs, and the shovel hands are gigantic, five claws on each like red-hot chisels, yellow at the tips, five molten stripes run through the rock where it has just reached. Its tiny eyes are narrowed to slits, its ember nose is blazing, it has got the scent. One hand is on the edge of the helmet, it is just pulling it down. The white-hot tip of its longest claw is the brightest point. Behind it one sees its tunnel, dead straight for a hundred metres, then a bend, then a sign with four arrows, all of them scratched out. Low three-quarter view, dynamic pose, whole body, both arms and all claws in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong ember orange rim light, dark smoky cave background.

*Animation and VFX:* Clack. The enemy crosses his arms in front of his face. The claws strike! Next to him. A very old, very thick wall falls over. Behind it is a treasure chamber. Not again, says its look.

**Apex: Cindermole**
> Design a great magma mole for a video game, the key art of a final boss pet. Gigantic, good-natured and overwhelming. A volcano has just opened, and what is climbing out of it has got a helmet on. A soot-black mole as large as a mountain, shoulders plated with old, riveted iron, pressed out of ship hulls and boilers, lava runs down over them in slow golden threads. The colossal shovel hands are clutching the edge of the crater, each claw as long as a train, glowing red, orange, golden toward the tip. Before its chest an iron gate with bars, behind which the heart of the Earth is burning. The snout is long and wise, the nose a round glowing coal, tiny kind eyes behind thick round glasses. And on its helmet sits a huge lava lamp, a tall glass bulb in golden iron, in which one fat red blob rises slowly through orange light, dazzling, the brightest point. Behind it, clutched under its arm like a newspaper, is a rolled-up map as long as a street. On the rim of the helmet sits a small beetle with a scarf, a sausage on a stick, held against the lamp. Low camera looking up, three-quarter view, whole body, both giant hands and the lamp on its head in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong ember orange rim light, dark smoky cave background.

*Animation and VFX:* It looks round. Sea. Palm trees. Penguins. Ah, it says. It unfolds the map, all of the forests disappear underneath. The beetle climbs down, walks across it for a long time, and puts his foot down: here. We are here. It moves its glasses. They have got the same map. It is the first time that he is allowed to look at it.

## 9. Mutations
The creature gets the mutation from its first serving of the food, or from a lucky roll. It keeps the mutation and the power, and the mutation grows with it. Each one has a shared set of moves, colours and a gain moment, and then its own look and its own animation at every stage.

| # | Mutation | Food | Power from that food | Idea |
|---|---|---|---|---|
| 1 | Overgrown | Bread Crumb | Crumb Toss | An onion. It has never done anything to anybody. As soon as it comes in, they all start to cry. |
| 2 | Gilded | Taco | Shell Up | The bakery. It has been up since two in the morning. When it is finished, the sun may come out as well. |
| 3 | Toxic | Banana | Slip Kick | Hot glue. Somebody was doing handicrafts. Now the scissors, the cat and the table are one thing. |
| 4 | Ancient | Noodles | Slurp | It built the labyrinth. For the king, with the best dead ends in the world. It has been looking for the way out ever since. |
| 5 | Frozen | Ice Cream | Frost Jab | Never lick a lamp post in winter. It wanted to know why. |
| 6 | Mecha | Hot Sauce | Pepper Burst | The underground. Please stand clear of the doors. The doors do not stand clear of you. |
| 7 | Voidtouched | Sushi | Blade Roll | It was digging, deeper than ever before. It knocked on the ground. Something knocked back. |
| 8 | Cosmic | Pizza | Cheese Wall | The stars are holes. It dug them. It only wanted to know what is behind the night. |
| 9 | Prismatic | Energy Soda | Sugar Rush | The sweet factory. The floor is not lava. The floor is boiling raspberry sugar, 160 degrees, and it is on offer. |
| 10 | Celestial | Dragon Fruit | Dragon Breath | The light at the end of the tunnel. That is it, with its helmet on. It is coming toward you. |

### 9.1 Overgrown (Bread Crumb)
**An onion. It has never done anything to anybody. As soon as it comes in, they all start to cry.**

**Colours:** onion gold #D99A45, shoot green #57B947, glow lime #CBFF3F, skin violet #8C3F6E, juice white #F4F7E1.

**Everyday moves:** Idle: takes a layer off; underneath is another one. Walk: everybody it passes sniffs. Run: waah, waah, waah. Eat: with a clothes peg on its own nose.

**Moment it gains the mutation (30 frames):** It comes up in a vegetable patch; somebody pulls it up by its hair: oh, a fine one (1-12), plop, roots on its feet, earth, a green shoot out of its helmet; golden brown skins lay themselves round it, rustling, one, two, seven (13-18); it scratches its tummy with a claw, only quite lightly; a small white crack; everybody looks at it; their chins start to tremble; what have I done, it asks; it cries too now (19-30).

**Its powers:** Lava Lob becomes half an onion, freshly cut. The enemy is not hit. He is crying all the same, and phoning his mother. Crumb Toss and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline, one round glowing spot in the middle of the front and the low round bed it rests on, and change the rest as described. The shell is a big golden-brown onion, glossy skins one over the other, with fine violet veins, one of them has peeled off a little and rustles. A lush green shoot at the tip, pale roots spread at the foot, it sits in a bed of dark earth like in a nest. In the middle, there where a layer has a window, a round lime-green light is glowing, the brightest point, it is damp round about it. All round stands a circle of mourners, a frog, a rake, a scarecrow, all are sobbing without restraint, holding each other. Nobody has got any idea why. In front of it sits a crocodile, a small one, with a hanky and a very black top hat. She is an actress. She has played tears in four hundred performances, and not one of them was real. She lifts a claw to the corner of her eye. It is wet. She looks at it with great amazement. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* A layer rustles, slips down. All of them: waaah! Another one. WAAAH! The crocodile is sobbing into the scarecrow. Hatch: seven skins open like a flower, and the baby sits in the middle, sees them all crying, and its lip begins to tremble.

**Baby**
> Redesign the baby mole in image 1. Keep it a round little mole on two very short legs, with a pointed snout, a big round glowing nose, tiny eyes, glasses pushed up on its forehead, a helmet that is too large and shovel hands as big as its head, and change the rest as described. Cute and funny. The baby would like to cheer them all up. It is making it worse. A chubby little mole of golden onion skins, a tuft of green shoots sticks out of its frying pan, its nose glows lime green, pale fine roots for a beard. It has got up on a flower pot as a stage and is performing: it is juggling with three tomatoes, it has a red clown's nose on over its own, it is doing the splits. In front of it sits an audience in floods of tears, in boats, for the water is already up to the seats, a little fish is swimming through row three. They are clapping, sobbing. In the front row the small crocodile with a top hat, mascara right down to her chin, is waving a handkerchief: it is so good! It does not understand this. It is trying the funniest thing it can do. It is taking its hat off, and with it a layer. The lime light under it, fresh, sharp, is the brightest point. Eye-level three-quarter view, whole creature and both big hands in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* There is no holding them now. The hall floats out of the door, over the fields, everybody waves. The next morning, for the first time in years, everything is in bloom there. It sits on its flower pot, all alone, claps for itself, quietly.

**Grown**
> Redesign the young mole in image 1. Keep it a stocky mole standing on two short strong legs, with a pointed snout, a glowing nose, a helmet, a broad plate as an apron and huge shovel hands with five long claws each, and change the rest as described. Clever and dangerous. Seven skins. You will not want to know what is under the seventh. A stocky mole breaks up through a cutting board as large as a square, golden brown, the onion skins on its shoulders and arms are hard as shields, sharp at the edges, some of them are already coming off and slicing through the air like discs. Green shoots, as thick as spears, burst from its helmet. Its claws are ten kitchen knives, juice-white, dripping, and it is running them over one another: shhhk, shhhk. Round it hangs a cloud, one hardly sees it, only everything behind it goes blurred, knights are lying on their knees with their visors up, howling, one is hugging his horse. The stove door on its chest is open, violet ring lies in violet ring, and right in the middle burns the heart, glow lime, the brightest point. The crocodile stands next to it with diving goggles on, she has got the leading role now. Low three-quarter view, dynamic pose, whole body, both arms and all claws in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* Clack. The enemy has got a swimming mask, he has prepared himself. He is grinning. The knives go down: chop, chop, chop. Quite fine. The mask fills up from the inside.

**Apex**
> Redesign the great mole in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic mole on two short mighty legs, with a pointed snout, a glowing nose, massive shoulders, colossal shovel hands with five claws each, a short tail and one big lamp on its helmet, and change the rest as described. Huge and overwhelming. Everybody carries something about that has never come out. Then this one digs its way up beside you, and you may. A mole as large as a hill, of golden shining skins, layer on layer like the domes of an old town, violet veins, light shimmers through them. Out of its helmet grows a forest of green stems, on their tips giant round white blossoms like fireworks, for nobody ever lets an onion get that far, bees, a high wind. The colossal hands are folded in its lap, earth between the claws. Its beard is of silver roots, down to the valley. The iron on its chest has sprung open, and one can look right inside, ring within ring, whiter and whiter, down to the smallest one, which glows lime green like the first shoot in spring, the brightest point. And before it, along the river which has formed there, they are all sitting: kings, bus drivers, a dragon, shoulder to shoulder, and are having a good cry. Afterwards they always look so much younger. Next to its foot stands a crocodile, old now, her top hat in her hands. Low camera looking up, three-quarter view, whole body, both giant hands and the lamp on its head in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* I never knew what it was good for, she says. On the stage I only ever pretended. She leans on it. It takes off a layer, the last one, it is quite thin, gives it to her: as a handkerchief. She blows her nose. They both have to laugh. And because it is an onion, nobody has ever thought of asking it. And you? she asks. Then the enemy comes along. He has never cried, he says. Everybody makes room for him.


### 9.2 Gilded (Taco)
**The bakery. It has been up since two in the morning. When it is finished, the sun may come out as well.**

**Colours:** crust gold #F4B23C, flour cream #FFF4DA, oven velvet #54181A, sugar white #FFFFFF, honey #D9821F.

**Everyday moves:** Idle: knocks on its tummy; sounds hollow; done. Walk: leaves footprints of flour. Run: something is burning. Eat: the ends; the ends are the best.

**Moment it gains the mutation (30 frames):** It is still night; something white snows down on it; flour (1-12); it sneezes, a cloud; its own hands begin to knead, it is itself the dough; it is being folded, turned, slapped; ouch; aah; it goes on kneading (13-18); it lies down on its tummy oven; it is rising; it gets golden, shining, a pattern of ears of corn runs over it, crack, crust; ping, goes something; the entire street lifts its nose out of the pillow (19-30).

**Its powers:** Lava Lob becomes a loaf, straight from the oven, one kilo and a half. The crust is excellent. The enemy hears it first. Shell Up and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline, one round glowing spot in the middle of the front and the low round bed it rests on, and change the rest as described. The shell is a big loaf with a golden shining crust, dusted with flour, on it a rich relief of ears of corn, a crown, plaited borders, polished with honey like a piece of jewellery. It rests in a round basket on a red cloth, on a golden baker's shovel. On the front, where the crust has split open in a cross, warm golden light is steaming out, the brightest point, one smells it. The street round it is dark, blue, all the shutters are shut, only over the bakery door hangs a golden pretzel with a crown: BY ROYAL APPOINTMENT. Beside it stands a large preserving jar with a cloth on as a cap, and in it lives something: a sourdough, grey, bubbly, with two friendly old eyes. He has been fed every evening for a hundred and forty years. Everything here comes from him. He has never yet been outside. He presses himself flat against the glass. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet brown red background.

*Animation and VFX:* Blop, goes the sourdough. It is time. The crust crackles, very finely, like rain. Hatch: ping! A cloud of flour, golden, up to the first floor; one by one all the shutters open, noses; and in the basket sits the baby, crust in its hair, and has already eaten the handle.

**Baby**
> Redesign the baby mole in image 1. Keep it a round little mole on two very short legs, with a pointed snout, a big round glowing nose, tiny eyes, glasses pushed up on its forehead, a helmet that is too large and shovel hands as big as its head, and change the rest as described. Cute and funny. The baby has made its first bread roll. A chubby little mole of golden brown crust, powdered white all over, its nose glows golden, on its head sits a baker's hat, risen, much too tall, its claws are stuck together with dough. It is holding out both its huge hands to us, and in the middle of them, on all this palm, lies a bread roll. It is very small. It is black on one side, and white on the other, it has got a dent in it, and something is sticking out: that is the timer. It is so proud that it is steaming. It has been standing in front of the oven all night long and has spoken to it. Behind it is the bakery, or what one can still see of it: dough on the ceiling, dough on the lamp, dough has just closed the door. The sourdough in his jar is holding up a number: 10. The golden shine of the oven on its nose is the brightest point. Eye-level three-quarter view, whole creature and both big hands in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet brown red background.

*Animation and VFX:* We bite into it. Crack. That was a tooth. It looks at us. We chew. It looks at us so much. Ping, goes the bread roll. Mmmh, we say, and we even mean it a little.

**Grown**
> Redesign the young mole in image 1. Keep it a stocky mole standing on two short strong legs, with a pointed snout, a glowing nose, a helmet, a broad plate as an apron and huge shovel hands with five long claws each, and change the rest as described. Clever and dangerous. The king ordered his breakfast for seven. It is six fifty-nine. Get out of the way. A stocky mole with a golden crust charges through a palace gate, crumbs, splinters, guards flying, on its shoulders plates of glossy plaited loaf, hard as shields, with corn-ear patterns, on its chest the oven door, wide open, embers, and out of it one after another shoot baguettes, golden, as long as spears, whistling. Its claws are ten bread knives, saw-edged, flashing. Flour is hanging in the air, thick, white, and in it glows every spark. On the raised left hand it is balancing, without spilling a drop, a silver tray: a boiled egg, a small pot of jam, a rose. The red carpet is coming to a boil behind its feet. The flame deep inside the oven, white gold, is the brightest point. The sourdough jar is strapped to its back and is foaming over in the bends. Low three-quarter view, dynamic pose, whole body, both arms and all claws in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet brown red background.

*Animation and VFX:* The enemy blocks the door. Nobody gets through here, he says. Clack. It looks at the egg. Four and a half minutes. In thirty seconds it will be hard. One sees in its eyes what that means.

**Apex**
> Redesign the great mole in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic mole on two short mighty legs, with a pointed snout, a glowing nose, massive shoulders, colossal shovel hands with five claws each, a short tail and one big lamp on its helmet, and change the rest as described. Huge and overwhelming. There are towns that know that they are towns only because it smells of it in the morning. A mole as great as a cathedral square stands over a sleeping country, and is baking the day. Its body is of golden crust, ornamented, glossy with honey: ears of corn, vines, suns, crowns, whole coats of arms are raised on its shoulders, cracks run over it in which it is glowing. The baker's hat is a cloud, and on it as its lamp stands a tall golden glass dome in which a red-gold dough is rising, slowly, round, like a sun. The gate on its chest is as high as a castle, wide open, and with a golden shovel as long as a bridge it is just pulling it out, round, dazzling, warm, steaming, the brightest point: the sun. It is ready. There is a cross on top of it, with a bit of flour. Far below, in the last dark street, on a window sill, stands an old preserving jar with a cloth on. He has got hardly any bubbles left. For a hundred and forty years a bit has been taken out of him each night, and put back. Last night someone forgot. Low camera looking up, three-quarter view, whole body, both giant hands and the lamp on its head in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet brown red background.

*Animation and VFX:* It stops in the middle of the movement. The day has to wait. It gets down on its knees, all the roof tiles rattle, and with its claw, larger than the church, it takes a pinch of flour, a drop of water, stirs, as slowly as one can. It is quiet. Blop. It is one single small bubble. It begins to cry, crumbs. Blop, blop. Today the sun has risen seven minutes late. No one has noticed it, only the smell was especially good. The enemy wants his without a crust.


### 9.3 Toxic (Banana)
**Hot glue. Somebody was doing handicrafts. Now the scissors, the cat and the table are one thing.**

**Colours:** glue lime #BDFF2A, glitter violet #A04BFF, paper white #F6F3E4, slime olive #5F6F2C, craft-table black #18151E.

**Everyday moves:** Idle: pulls threads. Walk: the carpet comes along. Run: so does the hall. Eat: it cannot open its mouth any more; hmmf.

**Moment it gains the mutation (30 frames):** A small tap on its nose: something is hanging there, lime green, warm; it touches it (1-12); now it is on its finger; it wipes it on its tummy; now its finger is on its tummy; it takes its foot to help, very good; glitter snows down, violet, on everything, for ever (13-18), macaroni, feathers, two googly eyes, one of them on its elbow; it is a work of art; for Mum, it says; it gives us its hand; it does not get it back (19-30).

**Its powers:** Lava Lob becomes a dollop of hot glue. It misses. The enemy laughs, wants to go, and hears his shoes stay behind. Slip Kick and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline, one round glowing spot in the middle of the front and the low round bed it rests on, and change the rest as described. The shell is of hardened lime-green glue, glossy, dripped over again and again, in thick runs, and into it everything has been stuck: buttons, macaroni, corks, half a paper plate, feathers, a set of false teeth, violet glitter in all the cracks. In the middle of the front sits a large googly eye, crooked, round it still runny, hot glue glows lime, bubbling, the brightest point, and the eye is slowly sliding down. It is resting on a nest of cotton-wool balls and pipe cleaners. A table, a whole school class full of tiny chairs. In front of it, on a toilet-roll tube, sits a butterfly made of paper. A child has cut him out. One wing is larger than the other, he has seven legs, and on his back it says in crooked letters: BUTERFLI. He cannot fly. He goes in circles. He is the best one in the class, somebody told him, and he believes it. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* The eye arrives at the bottom. It looks at the butterfly from there. He turns half a circle, he bows. Hatch: threads, threads, threads; the shell will not come apart, it is long already, it is as wide as the room, it goes boing; and out of the middle, both hands stuck together, is hanging the baby, and it is dripping with glitter.

**Baby**
> Redesign the baby mole in image 1. Keep it a round little mole on two very short legs, with a pointed snout, a big round glowing nose, tiny eyes, glasses pushed up on its forehead, a helmet that is too large and shovel hands as big as its head, and change the rest as described. Cute and funny. The baby has made us something. A chubby little mole of soft lime-green glue, glitter violet up to its ears, its nose glows lime, one googly eye on its frying pan, a scrap of wallpaper on its bottom. It is standing before us, arms behind its back, swaying to and fro. Then it holds it out. It is mostly macaroni. There is a cork in it, and a doorknob, a sock, half a sandwich, and right on top, a bit squashed, but alive, the cat. It has been doing it for three days. It is looking at us, with its huge real eyes, and holds its breath. The present is stuck to its hands, there is no getting it off, so we have now got to take the baby as well. The paper butterfly is stuck to its forehead by one wing and is flapping proudly. The lime drop at the end of its claw, stretching, is the brightest point. Eye-level three-quarter view, whole creature and both big hands in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* It is a vase, it says. It is beautiful, we say, and stroke it over the head. Our hand is still there now. That was on Tuesday. We are getting along very well.

**Grown**
> Redesign the young mole in image 1. Keep it a stocky mole standing on two short strong legs, with a pointed snout, a glowing nose, a helmet, a broad plate as an apron and huge shovel hands with five long claws each, and change the rest as described. Clever and dangerous. Please do not touch anything. Please do not touch anything. Please do not. A stocky mole of seething lime glue bursts out of a school building, and the school building is on it: windows, desks, a blackboard, a map, coat hooks with satchels are stuck to its shoulders as plates, a radiator, half a bicycle, a caretaker, the wrong way up, still sweeping. Every step pulls threads, thick as ropes, whole houses bend forward. The claws are ten glowing nozzles, steaming, and from each shoots a jet, lime, thin as wire, draws a net across the street in which everything is hanging already: cars, pigeons, an aeroplane, it has got a very surprised face. Violet glitter whirls round it like a sandstorm, one never gets rid of it again. The stove door on its chest is boiling over, lime green, white in the middle, the brightest point. On the helmet, on a wire, wobbles the paper butterfly, his eyes drawn on angrily. Low three-quarter view, dynamic pose, whole body, both arms and all claws in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* Clack. The helmet is stuck. The enemy has seen it, he runs, he runs really well! He is on the spot. He looks down. He is wearing slippers. He does not own any slippers.

**Apex**
> Redesign the great mole in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic mole on two short mighty legs, with a pointed snout, a glowing nose, massive shoulders, colossal shovel hands with five claws each, a short tail and one big lamp on its helmet, and change the rest as described. Huge and overwhelming. Whatever is broken, bring it here. It will not get as it was before. But it will hold. A mole as large as a city, and it is one: put together from everything that ever broke, cups, bridges, violins, a ship, a cathedral window, two halves of a moon, thick shining seams of lime glue run through it everywhere like veins of light, and it has glittered them, violet, generously. The shoulders are walls of a hundred thousand mended plates. In its colossal hands, with claw tips as fine as needles, it is holding a little teacup against the light and puts the last splinter in, holds its breath. Its tongue is out. On the helmet stands the lamp, a preserving jar, in which a thick glowing lime drop is rising, white at the core, the brightest point. Feathers, macaroni, googly eyes, one the size of a stadium. On its nose, on the glasses, sits a paper butterfly. He is yellowed. The sticky tape on him has let go. One wing is missing. BUTE is all one can still read. Low camera looking up, three-quarter view, whole body, both giant hands and the lamp on its head in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* There was a child once, he says, but it is big now, it can cut out properly. The great one rummages about in itself. A long time, something clinks. Then it has got it: quite at the bottom, neatly kept, between two pages: a wing. A wrong one, much too large. In crooked letters it says: RFLI. It had kept the practice one. It dabs, it blows. He goes in a circle. He goes in two circles. He flies. The enemy says: that is not a real butterfly. Oh dear, his chair.


### 9.4 Ancient (Noodles)
**It built the labyrinth. For the king, with the best dead ends in the world. It has been looking for the way out ever since.**

**Colours:** sandstone #E3C08A, terracotta #C2603A, old bronze #8C7A3E, torch aqua #47F0DC, thread red #D8323C.

**Everyday moves:** Idle: left or right? Walk: left. Run: it was right. Eat: lays the crumbs behind it as a trail; eats them.

**Moment it gains the mutation (30 frames):** It turns a corner; wall; it turns round; wall (1-12); there was no wall there just now; stone after stone closes round it, neatly, an old pattern runs over it, square spirals, bronze horns grow out of its helmet (13-18), torches light up one after another along a corridor, aqua, up to a corner; it knows this corner; there it had once scratched something into the wall: I WAS HERE; under it: ME TOO; under it: AGAIN; it takes out a claw (19-30).

**Its powers:** Lava Lob becomes a corridor. It is thrown, it lands round the enemy. In three days one hears him shouting: hello? Slurp and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline, one round glowing spot in the middle of the front and the low round bed it rests on, and change the rest as described. The shell is of smooth sandstone, and all round it, deeply carved, runs a labyrinth, corridors, corners, stairs, tiny doors, up to the tip, in the cracks aqua torchlight, only it does not stop anywhere. In the middle of the front is a round square, and in it the light glows the most, the brightest point, a snout is poking round a corner there, sniffs, goes back. The egg stands on a mosaic with a bull in terracotta. At its foot is the only entrance, as large as a thumb. A ball of thread is standing there, a red one, small, round, with sandals on, and is holding the beginning of itself in its hand. It has been asked to help. It is quite simple: one goes in and unrolls. It has already explained it to a great many heroes. It has tied its end to a nail. It takes a deep breath. It is a bit smaller than it was yesterday. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* It goes in. It goes left, right, right. One hears it: hello? Its end at the nail goes tight. Tug, tug. Somebody inside has taken hold of the other end and is pulling, happy. Hatch: all the walls move by one place, clack, clack, clack, the egg opens like a puzzle box, and in the middle sits the baby, completely wound up in red.

**Baby**
> Redesign the baby mole in image 1. Keep it a round little mole on two very short legs, with a pointed snout, a big round glowing nose, tiny eyes, glasses pushed up on its forehead, a helmet that is too large and shovel hands as big as its head, and change the rest as described. Cute and funny. The baby is playing hide-and-seek, and nobody has found it yet, not even itself. A chubby little mole of warm sandstone, two tiny bronze horns on its frying pan, square spirals on its tummy, its nose glows aqua. It is standing at a crossing with nine corridors, a torch in one hand, in the other a map that it has drawn itself: it is a scribble with a house on it. It is terribly brave. All along the walls it has scratched arrows, hundreds, one over the other, they are pointing in all directions, also at each other, also at the ceiling. The red ball of thread is waiting beside it, arms crossed: the thread runs past behind them, out of corridor one, into corridor two, out of corridor three, round the baby, twice, and into a knot at its own foot. The aqua light of its nose at the darkest one of the nine entrances is the brightest point. Eye-level three-quarter view, whole creature and both big hands in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* This one! It marches off, very sure. The torchlight wanders away, goes round a corner, gets smaller. It is quiet. A snout pushes out of corridor eight. Oh, good, says the baby, there is somebody here! Hello, says the thread.

**Grown**
> Redesign the young mole in image 1. Keep it a stocky mole standing on two short strong legs, with a pointed snout, a glowing nose, a helmet, a broad plate as an apron and huge shovel hands with five long claws each, and change the rest as described. Clever and dangerous. They were afraid of what lives in the middle. Nothing lives in the middle. It is everywhere, and it is in a hurry. A stocky mole of sandstone and bronze rams through one wall after another of a gigantic maze, two mighty bronze horns forward on its helmet, dust, blocks, mosaics are flying, and behind it the walls are closing again, in a different place, grinding, with teeth. Its claws are ten bronze chisels, leaving glowing aqua lines, and where a line closes, a corridor shoots up out of the ground, as high as a tower, with stairs that hang down from above. On its shoulders sit two towers with doors, one sees heroes running about in them, with little lamps, for years. The stove door is a bull's mask, and in its jaws burns aqua fire, the brightest point. The red thread streams from its fist like a whip, the ball is running along behind it, thin, out of breath. Low three-quarter view, dynamic pose, whole body, both arms and all claws in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* Clack. The enemy stands with his back to a wall. Left is a wall. Right is a wall. A moment ago there was a door here. From far away, steps, faster, faster. They stop right beside him, behind the stone. Excuse me, asks a deep voice, do you know your way round here?

**Apex**
> Redesign the great mole in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic mole on two short mighty legs, with a pointed snout, a glowing nose, massive shoulders, colossal shovel hands with five claws each, a short tail and one big lamp on its helmet, and change the rest as described. Huge and overwhelming. It did it too well. That is the entire story. A mole of sandstone, as large as an island, sits in the middle of a labyrinth that covers the whole island, walls up to the horizon, terraces, stairs, squares, the evening lies in the corridors like water, and the walls are its body: they grow out of its shoulders, run down over its arms, and in the palms of its colossal hands is a small garden with a fig tree. Two gigantic bronze horns, green with age, curve up from the helmet, and between them, in a bowl, burns its lamp, a tall aqua flame, the brightest point, it can be seen from every corridor in there, so that nobody has got to be afraid. The tired eyes behind its glasses are looking at a plan of clay, broken, stuck together, broken. The snout is grey. In front of it lies the ball of thread. It is no longer a ball. It is only an end, as long as a finger, red, in tiny sandals. Everything else of it is lying out there, through all the corridors, for three thousand years. Low camera looking up, three-quarter view, whole body, both giant hands and the lamp on its head in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* It only has to go along it, says the end quietly. That was the idea. One always only had to go along me. The great one looks at the thread, which leads into the dark. It follows it with its claw. Left. Right. Right. It has got up, for the first time, all the walls sink down in front of it. At the nail hangs a door. The sea. It stands there for a long time. Then it goes back in and fetches the others, one by one, all of the heroes. It winds the thread up while it is doing that. It is quite round again. Only the enemy said that he did not need any help.


### 9.5 Frozen (Ice Cream)
**Never lick a lamp post in winter. It wanted to know why.**

**Colours:** frost blue #A8E3FF, polar night #0E2560, tongue pink #FF7FA6, lamp white #FFFFFF, scarf red #E8384F.

**Everyday moves:** Idle: mmmh, mm-mmh. Walk: as far as it goes; back again. Run: round the post. Eat: anything but ice lollies; it has got a bad feeling about it.

**Moment it gains the mutation (30 frames):** It is snowing; a lamp post stands there; it is all sparkling (1-12); it looks to the left; it looks to the right; somebody once said that one is not allowed to; its tongue comes out, very slowly; there; it is quite normal; it wants to go (13-18); it does not go; it pulls; its tongue gets long; frost runs along it, over the nose, over its whole body, crack, crack, crack, blue; it is frozen fast in the most embarrassing moment of its life; ath thu, it says to us (19-30).

**Its powers:** Lava Lob becomes the lamp post. It has not let go of it. It is still hanging on it, and lands as well. Frost Jab and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline, one round glowing spot in the middle of the front and the low round bed it rests on, and change the rest as described. The shell is of thick blue ice, frosted white, with crystals like feathers, and it stands on a round heap of snow. In its middle is a round hole that has been thawed out by a warm nose, cyan-white light glows in it, the brightest point, and out of it hangs a tongue, long, pink, and its tip is stuck to the lamp post next to it. It is an old iron one, thickly covered in frost, glittering terribly invitingly. On it hangs a sign: PLEASE DO NOT. Below it a second one: WE MEAN IT. Beneath these one sees a row of tongue-sized marks, at different heights. In front of it stands a small penguin in a red scarf with a teapot of lukewarm water. She is on duty here. She has a certificate. She has got a list, she makes a tick on it, she sighs. That was the fourth one this morning, and this one is not even hatched yet. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Hol' still, says the penguin, everybody says it like that here. She pours, very slowly, it is steaming. Hatch: plop, the tongue springs back, the whole egg flies backward with it, bursts on a snowdrift, and there sits the baby, holds its tongue with both hands, looks at the lamp post. It looks at it for a very long time.

**Baby**
> Redesign the baby mole in image 1. Keep it a round little mole on two very short legs, with a pointed snout, a big round glowing nose, tiny eyes, glasses pushed up on its forehead, a helmet that is too large and shovel hands as big as its head, and change the rest as described. Cute and funny. The baby has done it again. A chubby little mole, blue with frost, icicles on its frying pan, nose shining cyan with cold, scarf, mittens on its huge hands, one is missing. This time it is a swing. Before that it was the letter box. The slide. The bell of the bicycle. It is standing on tiptoe, tongue stretched long and stuck to the ice-cold iron chain, both hands behind its back, it wants to look as if it were nothing at all, it is whistling, that does not work. It is swinging a little. Behind it in the snow is a queue: a small elk, a postman, a snowman, all of them have got a plaster on their tongue, and are looking the other way in embarrassment. The penguin is coming with her teapot, she is on skates now. The sparkling frost on the chain, white and cyan, exactly there where it had looked so nice, is the brightest point. Eye-level three-quarter view, whole creature and both big hands in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Why? asks the penguin. It thinks about it, honestly. It ooked tho good, it says. She looks at the chain. It does glitter. She looks to the left. She looks to the right.

**Grown**
> Redesign the young mole in image 1. Keep it a stocky mole standing on two short strong legs, with a pointed snout, a glowing nose, a helmet, a broad plate as an apron and huge shovel hands with five long claws each, and change the rest as described. Clever and dangerous. It has been standing at the bus stop since the ice age. You ought not to have grinned. A stocky mole of blue-black ice and frost tears itself out of a glacier, and the lamp post comes too: it is swinging it with its tongue, a long, pink, frozen, steel-hard one, like a flail, round its head, the lantern whirls, still burning, draws a white ring of light in the snowstorm, buses, traffic lights, a kiosk are cut off by it at the same height. Its claws are ten icicles, blue, as long as skis. The iron plate on its chest is a frozen window with ice flowers, behind it, small, defiant, embers. Everything that it breathes on glitters, so beautifully, and all round there stand men, polar bears, knights, a postman, with their tongues out, stuck. The lantern at the furthest point of its swing, dazzling white with a cyan ring, is the brightest point. The penguin slides through between them, pouring. Low three-quarter view, dynamic pose, whole body, both arms and all claws in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Clack. The enemy bites his teeth together. His lips are a line. In front of his nose hangs an icicle, clear as glass, the light breaks in it, a small rainbow. It smells of raspberries. Mmh, he goes, through his nose. His eyes begin to water.

**Apex**
> Redesign the great mole in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic mole on two short mighty legs, with a pointed snout, a glowing nose, massive shoulders, colossal shovel hands with five claws each, a short tail and one big lamp on its helmet, and change the rest as described. Huge and overwhelming. Everybody asks why the Earth turns. Nobody asks what is at the top. At the very top stands an iron pole, thickly frosted, glittering under the polar star. And with its tongue on it, for four and a half billion years, stands it. A mole of ice as large as the cap of the world, its feet against the planet, back bent, claws in the glacier, and it is pulling. It walks round the pole, one step, one more, always round, trying to get loose, and beneath its feet the entire Earth is turning. Ice sheets are its shoulders, polar lights blow from them, green and pink. The scarf is as long as a sea. The stove on its chest glows behind blue ice, and on its helmet stands the lamp, a mighty lantern, frosted, in it burns, white with a cyan edge, the brightest point, that by which the ships find their way. Its eyes are a little crossed. Before it, on the tip of its toe, stands an old penguin with a dented teapot. She has come on foot. It has taken her sixty years, the water is still lukewarm. She has kept it under her feathers. Low camera looking up, three-quarter view, whole body, both giant hands and the lamp on its head in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* So, she says, hold still. She lifts the pot. It looks at her. It looks down: over there it is just getting morning, over there somebody is just being put to bed. It shakes its head, only a tiny bit. If I thtop, it says. Oh, says the penguin. She thinks about it. Then she pours the tea over its poor cold tongue, only so that it is warm, not so that it comes off. She walks along beside it. One step. One more. The enemy asks whether this could go a bit faster. He is feeling sick now.


### 9.6 Mecha (Hot Sauce)
**The underground. Please stand clear of the doors. The doors do not stand clear of you.**

**Colours:** tunnel steel #3E4856, line cyan #29E4FF, signal red #FF3444, tile white #EFF4F6, brake black #13161B.

**Everyday moves:** Idle: waits at the red light; between two stations; for no reason. Walk: next stop. Run: rush hour. Eat: at platform two; stands on the right.

**Moment it gains the mutation (30 frames):** A draught in the tunnel, warm, it smells of iron; far back two lights (1-12); it holds up a hand politely; the lights do not stop; clack, clack, clack, plates, windows, doors lock on to it, rails shoot out of its claws, a number on its forehead, line 9 (13-18), a voice out of its tummy, a lady: this train terminates here; it shakes its head, it is only just starting; it does not know where to; nobody asks; everybody gets in (19-30).

**Its powers:** Lava Lob becomes the 17:42. It is late, it is full, and it is not stopping at the enemy. Pepper Burst and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline, one round glowing spot in the middle of the front and the low round bed it rests on, and change the rest as described. The shell is of riveted steel with a round front like a train coming out of a tunnel, white tiles run round it like in an old station, a coloured network of lines is wound over it, cyan, red, violet, with small white dots, up to the tip, where they all cross. It is standing on a round platform with a yellow edge. In the middle one single big headlamp is glowing, cyan-white, the brightest point, coming closer, in it a snout pressed flat. A display: 1 MIN. It has said that for ten years. All round newspapers, chewing gum, an umbrella. In front of it, on the bench, sits a ticket, a small one of old cardboard, with a hole in it, a hat and a little suitcase. SINGLE is printed on him, and the date, and where from. The place where he is going has been rubbed off with holding on tight. He lets one train after another pass. He would recognise it if he saw it, he says. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* Wind. The newspapers lift. The ticket stands up, straightens his hat. 1 MIN. The wind stops. He sits down. Hatch: 0 MIN! He cannot believe it; brakes, light, the egg slides open, in the middle, psssh, and in the doorway stands the baby, very serious, cap, a whistle, and looks at him: are you getting in?

**Baby**
> Redesign the baby mole in image 1. Keep it a round little mole on two very short legs, with a pointed snout, a big round glowing nose, tiny eyes, glasses pushed up on its forehead, a helmet that is too large and shovel hands as big as its head, and change the rest as described. Cute and funny. The baby is playing trains, and there are already four hundred people in it. A chubby little robot mole, steel grey with white tiles on its tummy, a conductor's cap, its nose is a cyan headlamp, on its back sits a single tiny carriage, and it is so full that arms, hats, a tuba, one leg and a dog are sticking out of the windows. It is standing in front of the doors, back against them, both huge hands braced to left and right, feet slipping, tongue out, and it is pressing: one more will fit in, breathe in, please! On the platform one small, thin gentleman with a newspaper is still standing. He is not at all sure whether he still wants to. The ticket is clamped behind its ear, he is calling out the stops, he is making them all up: Banana Square! Behind You! Next to Where It Smells! The lamp on its nose, cyan-white, is the brightest point. Eye-level three-quarter view, whole creature and both big hands in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* The doors shut. Psssh. It gives a thumbs up. It blows its whistle, it takes a run-up. It is not moving by a millimetre. After a while all four hundred of them get out and push.

**Grown**
> Redesign the young mole in image 1. Keep it a stocky mole standing on two short strong legs, with a pointed snout, a glowing nose, a helmet, a broad plate as an apron and huge shovel hands with five long claws each, and change the rest as described. Clever and dangerous. Mind the gap. The gap minds you, too. A stocky mole of tunnel steel breaks through the end wall of a station, white tiles fly in all directions like hail, a head like the front of an underground train, one single round light in it, two more on its shoulders, red ones. Its body bends round the corner in six carriages, wheels along the walls, screeching, showers of cyan sparks from the third rail, which it is wearing across its back like a bar of light. The claws are rotating tunnel drills, five to each hand, the rock runs away like butter. Behind the windows, steamed up, all the faces are turned to us at the same time, hands on the straps, they swing in step. Boards flip over, clackclackclack, and everywhere stands the name of the enemy, and: NOW ARRIVING. The headlamp, cyan and white, the size of the tunnel, is the brightest point. The ticket is hanging on to the emergency brake, hat gone. Low three-quarter view, dynamic pose, whole body, both arms and all claws in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* Clack. The enemy has jumped to the side, on to the other track. He breathes out, he laughs. He feels a draught on his neck. Warm. It smells of iron. This is the ring line, says the lady in its tummy.

**Apex**
> Redesign the great mole in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic mole on two short mighty legs, with a pointed snout, a glowing nose, massive shoulders, colossal shovel hands with five claws each, a short tail and one big lamp on its helmet, and change the rest as described. Huge and overwhelming. Under each city there is a second one that never sleeps, so that the first one can. A mole of steel and tiles carries a whole metropolis on its back, skyscrapers, bridges, a million windows in the evening, and below the ground, where it is, one sees it for the first time: gigantic, shoulder to shoulder with the rock, and through it, through arms, chest, throat, run the lines, glowing tubes, cyan, red, white, trains glide in them like drops of light, stations hang as lanterns between its iron beams, escalators run up to its shoulders. The colossal claws hold up the foundations. Its helmet is the great dome of the central station, and there stands the lamp, a clock as large as a house, glowing cyan-white, the brightest point, all of them meet under it. Its snout is resting on the last rail, there where the line stops. There the tiles are cracked, the light flickers. There is one single bench. On it sits a ticket, soft as cloth by now, he has ridden all the lines, each one, right to the end, for fifty years. Low camera looking up, three-quarter view, whole body, both giant hands and the lamp on its head in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* I do not think it exists any more, he says. He turns himself over. There, very faintly, the pencil of a girl: HOME. That was all that had stood there. The great one is quiet. All its trains stop, everywhere, for one moment, people look up. Then it begins to dig. Itself, with its claws, for the first time in a hundred years. A small tunnel. It comes up in a hall, a coat stand, it smells of soup. Somebody old turns round. Terminus, says the lady in its tummy. She has got something in her voice. The enemy pulls the emergency brake. He only wanted to see what it does.


### 9.7 Voidtouched (Sushi)
**It was digging, deeper than ever before. It knocked on the ground. Something knocked back.**

**Colours:** deep black #060509, shaft violet #3B2160, eye magenta #FF2C98, lantern brass #A8843F, dust grey #857C90.

**Everyday moves:** Idle: tock; listens; tock. Walk: something is walking directly beneath it; foot to foot. Run: not downward; anywhere but downward. Eat: throws half into the hole; something says thank you.

**Moment it gains the mutation (30 frames):** It is digging; it is getting dark, it is a mole, it does not mind (1-12); it is getting darker than dark; its lamp goes out; it knocks on the ground with one claw, is it hollow there? Tock, tock; quiet; tock, tock, tock; that was not it (13-18); out of the hole beneath it comes a hand, just the same as its own, black, larger; it feels for its hand; it shakes it; it does not pull; it only holds on; it pushes it up a second lamp from below, a magenta one: you had lost this (19-30).

**Its powers:** Lava Lob becomes a knock. From below, at the soles of the enemy's feet. He ought not to have knocked back. Blade Roll and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline, one round glowing spot in the middle of the front and the low round bed it rests on, and change the rest as described. The shell is black, of a stone that reflects nothing, one sees only its edge, violet like the evening in a shaft. It is not standing on the ground, it is standing in it: round it a round hole has been dug, very neat, very deep, and it is floating exactly over the middle. Old props, a rail that bends down into it, a brass bell on a rope that goes down. The one round spot in the middle of the shell is a small hatch, open by a crack, hot magenta light behind it, the brightest point, and out of it a single, very long finger is feeling along the edge, and is tapping: tock, tock. A cage of brass wire hangs there on a hook. In it sits a canary, a small yellow one with a helmet. She is here to sing. As long as she is singing, everything is all right, the miners said. They have gone up some time ago. She is still singing. A bit fast. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Tock, tock. The canary leaves out a note. Tock? She sings on, high, thin. Something sings along. From below. Second voice, very deep, quite in tune. Hatch: the rope goes tight, the bell rings, once: that means pull up. She has not pulled. Up comes the baby, all by itself, sits on the edge, and looks down and waves to somebody.

**Baby**
> Redesign the baby mole in image 1. Keep it a round little mole on two very short legs, with a pointed snout, a big round glowing nose, tiny eyes, glasses pushed up on its forehead, a helmet that is too large and shovel hands as big as its head, and change the rest as described. Cute and funny. The baby has got an imaginary friend. We have stopped saying that. A chubby black little mole, violet at the edges, big round magenta eyes behind thick glasses, its frying pan has a crack in it. It is sitting at the edge of a hole and is dangling its legs, and it is having a picnic: a chequered cloth, a small cup for itself, and a second one, gigantic, like a bathtub. It is just holding half a jam sandwich over the hole. Out of the dark comes a hand, as large as a cart, black, with five long claws, and takes it, with two fingertips, so carefully that not a crumb falls. On one of its claws, it can be seen clearly, is a ring made of daisies. The canary is sitting on the picnic basket, the feathers all on end, is singing with her eyes shut and is hitting the high C. The magenta light from down there on its happy tummy is the brightest point. Eye-level three-quarter view, whole creature and both big hands in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* What is your friend called? we ask. It leans forward, asks something down the hole. It listens for a long time. It nods. It says it is you, says the baby.

**Grown**
> Redesign the young mole in image 1. Keep it a stocky mole standing on two short strong legs, with a pointed snout, a glowing nose, a helmet, a broad plate as an apron and huge shovel hands with five long claws each, and change the rest as described. Clever and dangerous. They filled the shaft in with concrete. It asked very politely what they wanted that for. A stocky mole, black as a shaft at night, comes up out of a floor, and one does not see where it stops, the hole comes along with it, round, bottomless, it is wearing it round its waist like a skirt, houses slide in, silently. Its claws are ten pieces of darkness, with edges of violet, and behind them, in the air, in its own movement, come ten more, larger ones, from somebody else, who is doing everything just the same. The miner's helmet is cracked, no lamp on it, but beneath it magenta eyes blaze, a pair, and beneath these, further down, a second pair, a third, all the way down to the bottom. The stove door is open. Inside it there is a staircase, going down, with a light on the last step, magenta, the brightest point, and it has just gone up by one step. The canary has stopped singing. Low three-quarter view, dynamic pose, whole body, both arms and all claws in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Clack. It is so quiet. The enemy hears his heart: tock, tock. Tock, tock. He holds it with both hands, he holds his breath. Tock, tock, says the floor.

**Apex**
> Redesign the great mole in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic mole on two short mighty legs, with a pointed snout, a glowing nose, massive shoulders, colossal shovel hands with five claws each, a short tail and one big lamp on its helmet, and change the rest as described. Huge and overwhelming. At the bottom of everything, when no more goes down, there is a floor. And it is somebody's ceiling. A mole larger than the mountains above it is kneeling in the deepest cave of the world, black, violet, dust like snow on its shoulders, iron plates out of an age when nobody had iron, props are standing round it like a wood. Its colossal hands lie flat on the ground, its ear on it, its eyes, two calm magenta lamps, are half shut: it is listening. The ground is black glass, and under it, foot to foot with it, knee to knee, kneels a second one, just as large, upside down, ear to the ground. Between their two brows, there where they touch each other, glows a light, magenta, white, the brightest point. They have been digging toward each other for a million years, and there is only this much left, a finger's breadth. Neither of them dares to. On its helmet, where the lamp ought to be, hangs a small brass cage, its door open. A canary sits in it, old, almost white. She could have flown long ago. Low camera looking up, three-quarter view, whole body, both giant hands and the lamp on its head in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The miners said I should stop if it gets dangerous, she says. I have never stopped. She hops down on to the glass, tiny, looks through. Below, on the other helmet, there is a cage. A black bird with a white beak is sitting in it, and looks up. Tock, she goes with her beak. Tock. The one of them starts to sing, the other one joins in, and nobody knows any more which is the echo. A crack runs through the glass, very fine: ting. The two giants draw in their breath. The enemy is standing on it, he is jumping up and down: will it hold?


### 9.8 Cosmic (Pizza)
**The stars are holes. It dug them. It only wanted to know what is behind the night.**

**Colours:** night velvet #121244, star white #FFFFFF, beam cyan #5FE4FF, comet orange #FFA44E, thread silver #C9D2F2.

**Everyday moves:** Idle: looks through a hole; closes one eye. Walk: overhead; upside down. Run: a shooting star; that was its claw slipping. Eat: cheese; because of the holes; it feels understood.

**Moment it gains the mutation (30 frames):** It is digging upward this time; it wants to get out in the garden; it is digging for quite a while (1-12); it comes out; it is dark; it is standing on nothing; it knocks on the night: it is quite thin, like cloth; it is not allowed to; it takes one claw, only quite a small one, pling (13-18): light, white, a tiny ray, falls on its nose; oh; it makes a second one next to it; pling, pling, pling, pling, it cannot stop, its fur is full of them; down there somebody says: look, stars (19-30).

**Its powers:** Lava Lob becomes a hole in the sky. What is behind it comes out: only light. But a great deal of it. Cheese Wall and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline, one round glowing spot in the middle of the front and the low round bed it rests on, and change the rest as described. The shell is a piece of night, velvet, dark blue, stretched tightly over an egg, and there are holes in it, many small round ones, neat, out of each falls a thin white ray, they cross in the dark like needles of light. One of them is large, in the middle of the front, as large as a plate, cyan at the edge, out of it breaks white light, the brightest point, and one sees a claw there, which is just widening it with care. The egg rests on a round hill of blue dust: that is what has been dug out. All round the sky, still quite black, unfinished. A little spider hangs there on a thread, reading glasses, a thimble as a hat, needle and silver thread in her eight hands. She is employed here. She mends the night. She was as good as finished: four billion years, one single hole left. She has only just turned round. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Pling. She sees it. She sighs, threads her needle, three stitches, closed. Pling, next to it. Three stitches. Pling, pling. She looks over her glasses. Hatch: RRRATSCH, right across; it is so bright that the shadows get a shadow; the baby has fallen through, hangs head down out of the night, and says: hello. She lets the needle drop.

**Baby**
> Redesign the baby mole in image 1. Keep it a round little mole on two very short legs, with a pointed snout, a big round glowing nose, tiny eyes, glasses pushed up on its forehead, a helmet that is too large and shovel hands as big as its head, and change the rest as described. Cute and funny. The baby has done a picture. A chubby little mole of night-blue velvet, all over with small white dots of light that shine out of it, its nose a cyan star, comet orange claw tips, glasses with a star-shaped hole in one lens. It is hanging on the sky from below like a bat, by its feet, the tongue between its teeth, and is poking, with one claw, very carefully, one hole after another. It has already got four. It would like to do a bear. It has practised on paper. One sees it from here: it is a saucepan. Beside it a second one, smaller: that is the child of the bear, also a saucepan. The spider hangs next to it with the needle at the ready, she only has to pull the thread through. She has put her head on one side. She is looking at the saucepan. She has not got the heart. The newest hole, white, cyan, still warm at the edges, is the brightest point. Eye-level three-quarter view, whole creature and both big hands in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Do you see it? it asks. She takes off her glasses, breathes on them, puts them on again. Clearly, she says, a bear. It is so happy that it slips. RRRATSCH. That is the Milky Way.

**Grown**
> Redesign the young mole in image 1. Keep it a stocky mole standing on two short strong legs, with a pointed snout, a glowing nose, a helmet, a broad plate as an apron and huge shovel hands with five long claws each, and change the rest as described. Clever and dangerous. The night is thin there. Please do not lean on it. A stocky mole of night velvet tears through the sky from behind, both arms first, the claws draw ten glowing slits behind them, comet orange at the edges, and out of the slits light is pouring like from a burst dam, white, solid, it cuts planets in half, clean, like cheese. Its fur is black-blue, and in it a thousand holes, sharp rays shoot out of it in all directions, when it turns they sweep over everything like searchlights. Scraps of the sky flutter round it, big as countries, with stars still in them. On its helmet the lamp is a caught sun, on its chest the stove door is a gate through which one can see to the other side, it is so bright there that the enemy only sees his own hands. This one gap, dazzling white with a cyan edge, is the brightest point. The spider runs along the slit at a gallop, sewing with eight hands, the thread between her teeth. Low three-quarter view, dynamic pose, whole body, both arms and all claws in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Clack. It pulls the helmet down, not because of us: because of the light. The enemy has got no helmet. He has got sunglasses, very smart ones. It taps against the left lens with one claw. Pling.

**Apex**
> Redesign the great mole in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic mole on two short mighty legs, with a pointed snout, a glowing nose, massive shoulders, colossal shovel hands with five claws each, a short tail and one big lamp on its helmet, and change the rest as described. Huge and overwhelming. If you cannot sleep, look up: someone has left on a light for you, and somebody else has taken care that it does not get too bright. A mole as large as the night lies on its back in it, like under a blanket which it is holding up with its feet, star velvet, navy, endless, its paws are folded on its tummy, the claws glow like comets that are resting. The whole of the firmament is over it: a billion holes, tiny, big ones, in bears, in swans, in saucepans, and through all of them, fine as hairs, falls the light from behind. The lamp on its helmet is a tall glass in which a galaxy rises, turning, slow as a blob. Right in front of its nose is a hole, a single one, it is larger than the others, white, soft, cyan, the brightest point, it is not finished yet. It is holding its claw in front of it. It is not digging. For in the hole hangs a spider, a very old one, the glasses are thick as bottoms of bottles, the thimble worn through. She is asleep. The needle is still in her hand. Low camera looking up, three-quarter view, whole body, both giant hands and the lamp on its head in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* She has always sewn up exactly so many that it stayed beautiful. Nobody has ever noticed it, one only sees those that are there. It takes the needle out of her hand. It has got claws like towers. It takes four hundred years to get the thread through. One stitch, crooked. Two. It is a bit of a mess. She opens one eye. Hm, she says. She looks at the stitches. She looks at it for a long time. Clearly, she says, a spider. Then somebody from down there shines up with a very strong torch, the enemy: he wants to add one of his own.


### 9.9 Prismatic (Energy Soda)
**The sweet factory. The floor is not lava. The floor is boiling raspberry sugar, 160 degrees, and it is on offer.**

**Colours:** raspberry red #FF2743, orange #FF8C18, lemon yellow #FFE41E, apple green #18D868, blueberry #1F86FF, grape violet #A237FF, sugar white #FFFFFF.

**Everyday moves:** Idle: crackles; one of them has popped. Walk: click, click, click over glass. Run: on a conveyor belt; in the wrong direction. Eat: one only; one only; one only.

**Moment it gains the mutation (30 frames):** It licks its own claw; hm, raspberry? (1-12); it licks the other one: lemon; it is breaking through a floor; copper kettles, steam, red, yellow, green, blue, bubbling; it slips; it had really wanted to slip (13-18); blop; it comes up, glazed all over, shining, clear as glass, each claw is another colour, a stripe twisted round its tummy; it holds an arm against the light; it bites off a bit; it grows back; that was it; now it will never get out of here again of its own free will (19-30).

**Its powers:** Lava Lob becomes a boiled sweet as large as a car, unwrapped. The enemy has got it in his cheek now. It is going to take four years. Sugar Rush and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline, one round glowing spot in the middle of the front and the low round bed it rests on, and change the rest as described. The shell is a giant boiled sweet, clear as glass, with twisted stripes in pure red, orange, yellow, green, blue, violet, round and round to the tip, at the sides two huge ruffles of transparent wrapper are sticking out, rustling. It rests on a round bed of coarse sugar crystals. In the middle of the front it is pure white and hot, there it is still boiling, the brightest point, one sees a snout behind it that is licking the shell from the inside: the wall is already quite thin there. Copper pipes, valves, a conveyor belt with a thousand small ones that look exactly the same. In front of it stands a toothbrush. Blue and white, her bristles stand up straight, she has got a small case with her, and in it an hourglass: three minutes. She has read the sign over the gate: SWEET FACTORY. She has swallowed hard. She has gone in all the same. Somebody must. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Good evening, she says. Twice a day, she says. It is licking. Three minutes, she says, in small circles. Lick, lick, crack. Hatch: a rainbow of splinters, chinkle, chinkle, the baby shoots out, sticky, hugs her with everything it has got. She now has got sugar on. In between the bristles. She trembles. It tastes, well.

**Baby**
> Redesign the baby mole in image 1. Keep it a round little mole on two very short legs, with a pointed snout, a big round glowing nose, tiny eyes, glasses pushed up on its forehead, a helmet that is too large and shovel hands as big as its head, and change the rest as described. Cute and funny. The baby has got a tooth. The one there. It would like to keep it. A chubby little mole of clear shining sugar, belly red like raspberry, arms yellow and green, helmet orange, feet blue, snout violet, one can look through it a little, and in its tummy there are eleven lollipops lying about, and a toy car. It is sitting on a stool in front of a mirror, mouth wide open, and in it gleams, quite alone, white as snow, very small, a tooth, its first, dazzling, the brightest point. The toothbrush is standing on the edge of the wash basin, sleeves rolled up, and is brushing as she has never brushed in her life: in small circles. Foam in every colour hangs from the lamp. With one hand, behind its back, where it thinks that she cannot see it, it is just feeling along the shelf for the caramels. Eye-level three-quarter view, whole creature and both big hands in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Without turning round, she says: I can see that. The hand stops. The hand puts one back. Three minutes. She holds up the mirror for it: ting. It looks at itself. It gives itself a wave. It gives her the other caramel.

**Grown**
> Redesign the young mole in image 1. Keep it a stocky mole standing on two short strong legs, with a pointed snout, a glowing nose, a helmet, a broad plate as an apron and huge shovel hands with five long claws each, and change the rest as described. Clever and dangerous. Closing time was at six. It is five to midnight, and the kettles are still running. A stocky mole of coloured glassy sugar bursts out of a factory hall on a wave of boiling syrup, and the wave is striped: red, orange, yellow, green, blue, violet, not one runs into the other, in it whirl kettles, belts, foremen with paper hats. It has got ten claws like freshly broken rock candy, long, clear, sharp as glass, each a pure colour. Its shoulders are two humbugs as large as wagons, spinning, threads of hot sugar shoot out of them, get hard in the air, and there it is raining spears, strawberry, lemon, apple. Lollipops as big as traffic signs chop off chimneys. The stove door is wide open, and it is white in there, boiling, all of the colours at once, the brightest point. In front of all of it, on a little box, stands the toothbrush, helmet on, bristles forward, and she is standing her ground. Low three-quarter view, dynamic pose, whole body, both arms and all claws in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Clack. The enemy has got a sweet tooth. It hurts already, just from looking. He holds his cheek. Quite slowly, he cannot help it, he opens his mouth. Aaah, says the toothbrush, and shines a light in. Oh dear.

**Apex**
> Redesign the great mole in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic mole on two short mighty legs, with a pointed snout, a glowing nose, massive shoulders, colossal shovel hands with five claws each, a short tail and one big lamp on its helmet, and change the rest as described. Huge and overwhelming. You only got one when you had been brave. It has been saving up all the others. A mole of sugar, as clear as glass, taller than all the chimneys, stands in the morning light, and through it the sun is falling and throws colours over the whole city as wide as streets: a red one, an orange, a yellow, a green, a blue, a violet one, everybody goes out of doors in their dressing gowns and stands in their favourite one. Its shoulders are domes of twisted candy, its beard is of spun sugar, the colossal claws are resting on the roofs, one hears it: ting. On its helmet stands the lamp, a tall sweet jar with a glass lid, like in the old shops, where one had to stand on tiptoe, and in it, slowly, rises one single white drop, dazzling, the brightest point, every colour comes from it. It has got a mouth full of teeth, all of them, thirty-six, white like piano keys, not one hole. In front of it on a window ledge stands a toothbrush. Her handle is worn. Of her bristles there are only seven left, they are pointing in all directions. Low camera looking up, three-quarter view, whole body, both giant hands and the lamp on its head in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Every evening, for seventy years, three minutes. In small circles. On each side. Now I have to go in the bin, she says. That is how one does that. After three months, actually. It opens the jar. It takes out the white one, the only one, it has never given it to anyone. That was for being brave, it says. She: I do not eat sweets. She turns it over. It is made of peppermint. She laughs with all of her seven bristles. The enemy has bitten his sweet. One does not bite. Crack.


### 9.10 Celestial (Dragon Fruit)
**The light at the end of the tunnel. That is it, with its helmet on. It is coming toward you.**

**Colours:** lamp gold #FFDC82, warm white #FFFDF2, dusk blue #A9CFF3, hand rose #FFC7C4, old rock #CDBFA8.

**Everyday moves:** Idle: waits; the lamp is on. Walk: in front, so that you can see the ground. Run: somebody has called; quite softly. Eat: divides it in half; the larger one is for you.

**Moment it gains the mutation (30 frames):** It is dark; darker; it does not know the way any more; for a mole that means something (1-12); it sits down; it is quite quiet; then, far ahead, a dot; it gets up; it goes toward it, step by step; it is warm; it is a lamp; it is hanging there on a nail, and nobody is wearing it (13-18); it looks round; behind it, in the dark, somebody is crying; it puts the lamp on its helmet; two small wings, a ring of light; it turns round; it goes back (19-30).

**Its powers:** Lava Lob becomes a light that is thrown. It does not burn. The enemy only sees for the first time where he is. Dragon Breath and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline, one round glowing spot in the middle of the front and the low round bed it rests on, and change the rest as described. The shell is of pale old rock, round, worn by hands, warm like a stone which has been lying in the sun, and in the middle a small round window has been let in, like in a door, golden light falls out of it, soft, white-gold, the brightest point. Two small folded wings lie against it, a golden ring hangs over the tip. It rests on a round step of light, at the very end of a long, long tunnel: one looks at it from out of the dark, black walls to the left and to the right, wet, and quite far off, small, that one round shine. A tiny bat is hanging in the foreground on the wall, her wings wrapped tight round her, her eyes gigantic. She is afraid of the dark. She has not told anyone, for how would that look. She has let go with one foot. She is looking toward the light. It is so far. She counts her steps: one. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* Two. She stands still. Behind her something drips. The light goes out for a moment, on again: a wink. Three, four, she is running. Hatch: she is there! The window opens, warm, it opens like a front door, and there stands the baby, a helmet on, its lamp on, and it is just as frightened as she is: did you see it too, it asks, back there?

**Baby**
> Redesign the baby mole in image 1. Keep it a round little mole on two very short legs, with a pointed snout, a big round glowing nose, tiny eyes, glasses pushed up on its forehead, a helmet that is too large and shovel hands as big as its head, and change the rest as described. Cute and funny. The baby is seeing somebody home. A chubby little mole of warm pale stone, golden shimmer, two downy wings, the frying pan on its head shines like a halo, there is a candle stuck to it with wax, which is dripping on its nose. It is holding the little bat by the wing tip, or she is holding it, one cannot quite tell. They are in a corridor which is so dark that the picture stops there. It is walking in front. Its knees are knocking together, one hears it: clack, clack, clack. It is singing, very loudly, in order that whoever is there knows that there are a great many of them. In the round golden shine that is as large as a blanket everything is quite harmless: that is only a root, that is only a stone, that there was a monster, it is holding its hand over its eyes, because it is dazzled, and says sorry. The candle flame, golden and white, is the brightest point. Eye-level three-quarter view, whole creature and both big hands in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* There is the door. So, says the baby, in you go. The bat goes in. The door shuts. It is standing there. It turns round. The corridor is very long. It holds on tight to its own hand. Then the door opens again, a crack. Wait, says a small voice, I will bring you back.

**Grown**
> Redesign the young mole in image 1. Keep it a stocky mole standing on two short strong legs, with a pointed snout, a glowing nose, a helmet, a broad plate as an apron and huge shovel hands with five long claws each, and change the rest as described. Clever and dangerous. If it is dark round somebody, it will come through anything to get to him. Rock is the least of it. A stocky mole of white-gold stone breaks through the wall of a black dungeon, blocks, chains, iron doors fly apart, and behind it the tunnel lies in full light like a street on a summer's morning. Two strong white wings, ring of rays round the helmet, the claws glow golden, ten of them, spread wide, tender and terrible, the shadows are peeling off the walls and are running, one sees them, they have got feet. On its chest the little door is open, a fireside, an armchair, a cup. Its lamp throws a beam, broad, solid, white gold, the brightest point, across the entire picture into the furthest corner, and there, very small, with its face to its knees, sits somebody. In front of him, wings spread as wide as they will go, stands a bat as large as a mitten, and shows the dark her teeth. Low three-quarter view, dynamic pose, whole body, both arms and all claws in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* Clack. It is not pulling the helmet down over its eyes. It is taking it off, puts it on the small one's head, it is much too large. Now it cannot see anything itself any more. It turns round to the enemy. It has never needed to.

**Apex**
> Redesign the great mole in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic mole on two short mighty legs, with a pointed snout, a glowing nose, massive shoulders, colossal shovel hands with five claws each, a short tail and one big lamp on its helmet, and change the rest as described. Huge and overwhelming. Everybody has got to go through it once. Many think that nobody is there. A mole, as large as the mountain, sits at the end of the longest of all tunnels, there where it opens on to a wide land in the first light, white, golden, meadows, sea. Its shoulders are pale rock with small flowers in the cracks, the wings lie folded behind it like two snowy peaks, the great shovel hands, old, worn smooth, are held open on its knees like two benches. Its helmet hangs over its knee, and in it stands the lamp, a tall quiet flame, golden white, the brightest point, it shines back into the dark, as far as light can go. It is looking in there over the edge of its glasses. It has got time. One after another they come out, quite slowly at first, a hand in front of their eyes, a fireman, a grandmother, a very tired doctor, it nods to everybody. On its shoulder hangs a bat. She has gone grey, she can hardly fly now. She has gone in there a hundred thousand times. She was always the one who went to meet them. Low camera looking up, three-quarter view, whole body, both giant hands and the lamp on its head in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* One is still missing, she says. It has heard it too: very far back somebody has sat down. He does not see the light any more, there is a bend. She wants to go off. Her wings do not want to. It looks at her. Then it takes the lamp, puts it in her lap, gets up, all the mountain creaks, it has not walked for a thousand years. And goes in. Into the dark. Without a lamp. She sees it no longer, she only hears it. It is singing, very loudly, and quite wrong. She holds the light up as high as she can. Two are coming out. The second one is the enemy. He had only not said anything.


## 10. Build notes
- **Order:** normal Apex, Grown, Baby, Egg first, then mutations. No image, no model: I need your picture of each one before I build it.
- **Rig:** the same `Master_Biped` as 004, 007, 008 and 011. Nothing new to make; the four wing bones stay still. In Celestial the small wings may use them.
- **Proportions:** short legs, long arms, no neck. The rig bends in the same places as with 004 and 007, only the points lie closer together at the legs. Check the bent knee at the Baby first.
- **Shovel hands:** all five claws of a hand are one piece on the Hand bone, weight 1. There are no finger bones. Open and closed is done by turning the hand.
- **Fur:** painted, short velvet. No single hairs.
- **Model:** 3D shape from your `_Clean` image, cleaned in Blender to the triangle limits in section 2, painted texture plus a glow map for nose, claw tips and belly. Mutation pieces count toward the limit.
- **Helmet:** a separate mesh on HeadBone, turned by script by 35 degrees for the clack: up is normal, down is attack. In each mutation the hat, pan or lamp has to do the same, or the cue is lost. A sound belongs to it, dry and short. It is not made yet.
- **Lava lamp of the Apex:** a glass bulb with one blob moved up and down by script, no see-through layers one behind another. On phones a painted picture is enough.
- **Digging:** the creature does not really go through the floor. Root sinks by its own height while a ring of flat stones (one small mesh) hides the edge, plus a bump that moves. In battle it comes up where the game puts it, only in the pictures and in the evolution does it come up wrong.
- **Do not mix up:** 007 is large and heavy with crystals and fists on the floor; 019 is round and busy with claws, helmet, glasses.
- **Words in the pictures:** image tools often spell badly. If the writing on a sign goes wrong, write: "Remove the text from the sign. Keep everything else identical." The misspelt name on the paper butterfly is intended.
- **Swarms:** sweets, plates, tiles and sparks are at most 12 small pieces at the same time, half of that on phones. The rest is painted on.
- **Black mutation:** Voidtouched needs a bright edge on the texture or a `Highlight`, or the shape is lost on a dark arena. Whatever is down there is friendly.
- **Effect size:** Egg shows the core only, Baby one funny accident, Grown one floor or drawing effect, Apex everything. Lower the particles on phones.
- **Bright light:** keep full-screen white under a quarter of a second and never flash quickly several times in a row, above all with Mecha (train lamp), Cosmic and Prismatic; it can be dangerous for some players.
- **Timing:** about half a second of wind-up, brightest in the first quarter, quick fade. The largest flash belongs to evolution, gaining a mutation and the ultimate.
- **Not tested yet:** no image, model, sound or animation has been made from this file. The clack as a cue and coming up in the wrong place are ideas that have to be built. Only the effects in section 11 are built.

## 11. Built VFX for every interaction
These effects exist: 101 for this creature, plus 40 for its 10 mutations. They are in `assets/vfx/creatures/CreatureVfx.rbxm`, and a picture of each is in [vfx/019_VFX.jpg](vfx/019_VFX.jpg) (mutations: [Mutations_VFX.jpg](../_SHARED/Mutations_VFX.jpg)).
17 are made for this creature alone; change them in `LineRecipes.luau`. Names with ^ are shared by Magma creatures and names with * by all creatures, in this creature's colours and shapes; change them in `Recipes.luau`. Shared foods and combos also play this creature's own twist on top. Then run `lune run BuildCreatureVfx`.
Not done yet: the game does not play them (a separate step), nobody has looked at them in Roblox Studio, and the pictures in `sprites/` need uploading, with their ids in `Sprites.luau`.

**Egg**

| Effect | What the player sees |
|---|---|
| EggAura | coals breathe: dark, red, dark, red |
| EggWobble | a poke, sparks fly up the chimney |
| EggTouch * | a soft ring and a few embers answer the hand |
| EggHatch | the glow spreads and the shell falls to ash |

**Everyday**

| Effect | What the player sees |
|---|---|
| Idle | its nose glows, a wisp of smoke |
| Walk * | its own print glows and fades under each step, embers jump up |
| Run | a glowing tunnel line in the floor |
| Jump * | a ring stays where it left the ground |
| Land * | dust ring and a small bounce of embers |
| Happy | it digs a circle and pops up in the middle |
| Bored * | it blows out a few embers and watches them |
| EatBite * | embers chip off at each bite |

**Growing**

| Effect | What the player sees |
|---|---|
| GainXp * | a few embers fly into its chest |
| LevelUp * | its sign opens on the floor, embers lift it in a pillar of light |
| EvolveBaby | up through the floor, blink, blink |
| EvolveGrown | claws strike the anvil of the world: clang, clang, clang |
| EvolveApex | the floor swells, bulges, and it erupts out of a crater |
| ApexAura | a lava lamp on its head, coals round its feet |
| LearnPower * | embers fly into its head and light up |
| GainMutation * | it goes dark, then bursts out in its new colours |
| EmpoweredGlow * | a bright outline of light and slow gold sparks that stay on |
| FavouriteFood * | hearts burst out with its embers |
| RefuseFood * | a grey puff; the food bounces off |

**Player and base**

| Effect | What the player sees |
|---|---|
| Petted * | hearts float up |
| Placed * | its sign lights up on the floor under it |
| PickedUp * | a short trail of embers from the floor |
| GiveMoney * | coins jump out of it |
| Stolen * | a red alarm ring and sweat drops |
| Saved * | a shield flashes, then hearts |
| Sold * | it turns into light and coins |
| Fused * | light is drawn in, a pause, then a huge flash |

**Swallowing a food**

| Effect | What the player sees |
|---|---|
| FoodBreadCrumb * | golden crumbs hop round its head; its helmet lamp bubbles over |
| FoodTaco * | a glowing taco shell snaps shut round it and rings; its helmet lamp bubbles over |
| FoodBanana * | it skids, a yellow streak under its feet; its helmet lamp bubbles over |
| FoodNoodles * | a noodle whirl winds round it; its helmet lamp bubbles over |
| FoodIceCream * | brain freeze: ice snaps shut on its head and pops off; its helmet lamp bubbles over |
| FoodHotSauce * | it turns red and fire shoots from its mouth; its helmet lamp bubbles over |
| FoodSushi * | two clean cuts cross in the air; its helmet lamp bubbles over |
| FoodPizza * | melted cheese drips and sets into a golden plate; its helmet lamp bubbles over |
| FoodEnergySoda * | fizz, lightning, and it shakes into a blur; its helmet lamp bubbles over |
| FoodDragonFruit * | it burps a curl of pink fire; its helmet lamp bubbles over |
| FoodLuckyTaco * | four-leaf clovers spin round it; its helmet lamp bubbles over |

**Finding a combo**

| Effect | What the player sees |
|---|---|
| ComboMix * | the foods circle its head and are crushed together; the floor cracks and glows with joy |
| ComboStreetFeast * | a night market lights up, plates land in a ring; the floor cracks and glows with joy |
| ComboSweetSlip * | a frozen banana slide carries it round; the floor cracks and glows with joy |
| ComboSnackBox * | a box of light bursts open full of snacks; the floor cracks and glows with joy |
| ComboSpicyTaco * | a burning taco races round it; the floor cracks and glows with joy |
| ComboFireRoll * | it curls into a black and red wheel of fire; the floor cracks and glows with joy |
| ComboPartyNight * | coloured spots, notes and confetti on the beat; the floor cracks and glows with joy |
| ComboTropicalInferno * | a volcano with palms erupts under it; the floor cracks and glows with joy |

**Own battle powers**

| Effect | What the player sees |
|---|---|
| PowerBasic | a hot claw jab |
| PowerFirst ^ | Lava Lob: a glowing lump lands and splashes fire |
| PowerSecond ^ | Melt: the floor turns to lava under the foe |
| UltimateCharge | it dives; a glowing bump races through the floor |
| UltimateStrike | it comes up under the foe with a volcano on its head |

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
| Enter | a drill of sparks out of the ground |
| Windup * | light gathers in its chest: the cue to dodge |
| Charging * | rising rings and sparks while it charges |
| DashIn * | speed lines and a ring behind it |
| DashAway * | a puff and a line of embers where it was |
| DodgeStep * | a quick side streak |
| PerfectDodge * | time seems to stop: a bright ring and a clear flash |
| Counter * | it turns the blow round and throws it back as embers |
| Hurt * | a hit star and flying bits |
| StrongHit * | a big gold hit star, cracks in the floor, flying embers |
| WeakHit * | a small dull puff |
| Blocked * | a shield plate lights where it was hit |
| Clash * | two lights push against each other, sparks everywhere |
| SwapOut * | it turns into light and shoots up |
| SwapIn * | light falls down and it stands in it |
| KnockedOut | it digs itself in, only smoke comes out |
| Win | fireworks from its helmet |
| Lose * | a small grey rain cloud |

**Status effects**

| Effect | What the player sees |
|---|---|
| StatusBurn * | flames sit on its back, smoke above |
| StatusStun * | embers circle its head |
| StatusShield | its apron plate glows, a wall of coals |
| ShieldBreak * | the shield cracks and falls as embers |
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
