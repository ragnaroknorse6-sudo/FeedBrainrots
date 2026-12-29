# 007 Meteor Colossus: complete creature file

Epic, Magma. A rock beast that fell from the sky: rough and black on the outside, full of glowing crystal on the inside. It has had hiccups since the day it hatched.
Egg: Geode. Baby: Cragling. Grown: Spineridge. Apex: Meteor Colossus.
The master design is your crystal-backed rock beast reference (it is not in the project folder, so the looks here come from docs/DESIGN_BOOK.md; if your picture differs, the picture wins).

**Contents:** 1 Skeleton, 2 Stages, 3 Everyday animations, 4 Evolution, 5 Powers, 6 Food, combos and status effects, 7 How to make the images, 8 Normal look, 9 Its 10 mutations at all 4 stages, 10 Build notes, 11 Built VFX. The names of all its pictures, models and clips are in [RESOURCES.md](RESOURCES.md).

## 1. Skeleton
**Creature: `Master_Biped`, the 22 bones you approved on 2026-12-29, the same as 004. No new bones.**

```
RootBone                 whole body: stomps, landings, the hiccup
└ HipBone                weight, sway
  ├ SpineBone            chest, shoulders, the big crystals of the crest
  │ ├ HeadBone           flat head, first crystals of the crest
  │ │ └ JawBone          the hooked lower jaw
  │ ├ LeftArm     └ LeftForearm   └ LeftHand      fist of rock
  │ ├ RightArm    └ RightForearm  └ RightHand     fist of rock, the throwing hand
  │ ├ LeftWing1   └ LeftWing2                     not used, it has no wings
  │ └ RightWing1  └ RightWing2                    not used
  ├ TailBone                                      heavy tail, last crystals of the crest
  ├ LeftLeg       └ LeftShin      └ LeftFoot
  └ RightLeg      └ RightShin     └ RightFoot
```

**Its own shape, not a Godzilla:** it is built like a gorilla, not like a dinosaur. Arms longer than its legs, fists on the floor. No neck: the head is broad and flat like an anvil and sits low between the shoulders. The lower jaw sticks out like a shovel, with two hooks that curve up. The crest is not made of plates: it is one row of thick six-sided crystal columns, like in a cave. It never shoots a beam from its mouth; it throws, with its hands.
**The hiccup, its signature:** its cheeks go fat, its eyes go round, it holds its breath, and: HIC. The Baby's hiccup is one ember. The Grown tries to hold it in, and it comes out of the crest. The Apex's hiccup is a small volcano, and it says sorry with its hands.
**The crest is its fuse:** before each attack the crystals light up one after another from the tail to the head. When the last one is lit, it goes off. That is the player's cue.
**The geode:** the chest is two doors of black rock. When it is happy, strong or very angry they open a little, and inside is a cave of violet crystal with its heart of fire.
**Egg: `Master_Egg`:** RootBone (small crater, floor) and ShellBone (shell and three crystals). At the hatch the shell is swapped for two halves moved by script, so it can break open like a geode.
**Attachments:** GroundAttachment, ChestAttachment (geode heart and aura), MouthAttachment, LeftHandAttachment, RightHandAttachment. The egg has Ground and Chest only.
**Mutation parts never add bones.** Head pieces and the first crystals follow HeadBone, crest, shoulders and chest doors SpineBone, fists the Hand bones, tail pieces TailBone, shoes the Foot bones. Floating parts are separate small meshes moved by script.

## 2. Stages
| Stage | Model | Levels | Height | Shape | Character | Triangles |
|---|---|---|---|---|---|---|
| 1 Egg, Geode | Egg | before hatching | 3 | knobbly black rock egg, glowing orange seams, three short crystals on top, sits in its own little crater | rumbles, hic | under 1,500 |
| 2 Baby, Cragling | Stage1 | 1-4 | 2.5 | a round boulder with a face: fat orange glowing belly, hands down to the floor, three small crystals, two tiny hooks on its lower lip | wants to hug everything; everything catches fire | under 4,500 |
| 3 Grown, Spineridge | Stage2 | 5-8 | 4 | heavy fists, a row of nine crystals from forehead to tail, long club of a tail | tries to look cool, holds in a hiccup | under 4,500 |
| 4 Apex, Meteor Colossus | Stage3 | 9-10 | 6 | shoulders like two mountains, crystal crest like a cathedral organ, chest doors, rivers of lava in the cracks | very big, very careful; it knows what happens when it trips | up to about 10,000 |

Heights are in studs and are my suggestion.
**Normal colours:** black basalt #1E1A1F, lava orange #FF5A1F, ember gold #FFC04A, geode violet #B23CFF, ash grey #6B6468.
**Epic rule kept:** one huge crest, here the crystal columns, and it gets the budget of glow. The rock stays dark and dull, so that orange and violet shine. The wild effects belong to the mutations.

## 3. Everyday animations (30 frames per second)
Everything has weight: the fist lands, then the shoulder, then the belly wobbles, then the dust. The crest crackles 6 frames after each step.

| Clip | Frames | Bones that carry it | Baby | Grown | Apex | Effect |
|---|---|---|---|---|---|---|
| Idle | 60 loop | Spine breathes, Head, both fists on the floor | rocks on its fists, sees a flower, bends down to smell it, ash | cracks its knuckles, a piece falls off, it kicks it away | breathes like a furnace; the chest doors open and shut a finger's width | embers rise from its back |
| Walk | 30 loop | fist, foot, fist, foot, Hip rolls | waddles on its fists, belly scraping on the floor, sparks | shoulders left, shoulders right, like the owner of the street | sets each foot down as if there were eggs on the floor | a glowing print under each step, burning rocks jump up |
| Run | 20 loop | Root low, arms pull | trips after two steps, goes on as a rolling ball, faster than before | gallops on fists and feet | one shoulder forward, a landslide | burning footprints and flying stones |
| Happy | 45 loop | drums on the chest, Root hops | drums on its belly like a pot, hiccups, frightens itself | both fists up, the crest sprays sparks | opens its chest doors and lets everybody look | it stomps, small volcanoes puff round it |
| Eat | 50 | fist grabs 1-12, Jaw chews 13-38, swallow 39-50 | throws it up, mouth open, misses, eats it with some floor | cracks it like a nut in its elbow | takes it with two fingertips, chews very quietly, and the house still shakes | the food's own effect at frame 39 |
| Egg idle | 40 loop | ShellBone slow shake | | | | hot seams pulse, embers climb |
| Egg wobble | 24 | ShellBone hop | | | | a seam bursts and spits fire: hic |
| Egg hatch | 30, `TriggerVFX` at 18 | ShellBone | | | | the seams heat to white, it cracks like a geode |

**Battle clips (24 frames each):**

| Clip | Motion | Marker |
|---|---|---|
| Ability_Free | leans on one fist, the other goes back 1-6, short straight punch 7-11, blows on its knuckles 12-24 | `TriggerVFX` at 7 |
| Ability_Melee | both arms wide 1-7, claps them together like two rock doors 8-12, shakes out its hands 13-24 | at 8 |
| Ability_Ranged | reaches into its own chest and takes out a lump of lava 1-9, throws it with a high slow swing like a stone ball 10-14, wipes its hand on its belly 15-24 | at 10 |
| Ability_AoE | rears up, crest lights to the last crystal 1-10, both fists into the floor up to the elbows 11-15, pulls them out one by one, pop, pop 16-24 | at 11 |

## 4. Evolution
| Change | Animation | Effect |
|---|---|---|
| Egg to Baby (60 frames) | hic; the egg hops; hic; it hops higher 1-20; it holds its breath, the seams go orange, yellow, white 21-29; at 30 HIC, and it falls open in two halves full of violet crystal; the baby sits in the left half as in a bath tub, stomps out, and hiccups one big ember 31-60 | glowing rock flies, violet sparkle inside, one ember that floats up and goes pop |
| Baby to Grown (75) | it has hiccups again and holds its nose 1-20; it swells up, round, rounder, cracks run over it 21-29; swap at 30 while fully white; the crystals shoot out of its back one after another, from tail to head, each with a note 31-58; it feels for them behind its back, and grins 59-75 | nine jets of fire in a row, burning stones, a wave of heat |
| Grown to Apex (90) | looks up; its shadow on the floor is getting larger, and there is nothing over it yet 1-20; it spreads its arms: come here 21-29; at 30 the meteor hits it head on, swap; smoke, silence, ash falls 31-55; in the smoke, very high up, two eyes; a violet light opens where the chest is; it steps out, and puts the crater straight behind it 56-90 | the meteor, a ring of fire on the floor, smoke clears to the new form, crystals grow round it |

A mutation keeps these moves and swaps in its own material, colours and gain effect.

## 5. Powers
| Power | Stats | Clip | What happens |
|---|---|---|---|
| Bonk (basic) | 30, no cooldown | Ability_Free | a stone fist and a burst of embers; its own little finger falls off and it puts it back |
| Lava Lob (element 1) | 120, 10 s | Ability_Ranged | a glowing lump out of its own chest, thrown high, lands and splashes fire (`Orb_Comet`) |
| Melt (element 2, level 5) | 80 and Burn, 13 s | Ability_AoE | the floor under the foe turns red, then soft, then it is lava (`Pillar_Nova`) |
| Food and combo powers | from the food | Free, Melee, Ranged or AoE | use its colours #FF5A1F and #B23CFF, or its mutation's |
| Ultimate move | clip only, no power uses it yet | Ability_Ultimate 36f | the crest burns white, the sky turns red 1-12, it points up, then at the foe, then up again, to be quite clear 13-18, it calls its meteor down once more, on the foe 19-24, and catches the last little stone that falls with one hand 25-36 |

Strong against Metal and Earth. Weak to Water and Wind. Heatwave helps it, Snowstorm hurts it.

## 6. Food, combos and status effects
It is Epic, so it eats the ten Common and Rare foods. **Legendary food is locked for it (your decision, 2026-12-29)**, and with it Genesis, Supernova, Eclipse, Nebula, Singularity and the combos Cosmic Diner, Starfall and Big Bang.

**What it does with each food. The effect fires on the swallow, frame 39 of Eat.** The built effect is the shared food effect, and its back seams flare up; the last column is what the hiccup afterwards brings up.

| # | Food | Power | Eating animation | Swallow, body and effect |
|---|---|---|---|---|
| 1 | Bread Crumb | Crumb Toss | tries to pick the crumb up with its huge fingers, seven times | crumbs hop round its head; hic: a perfect slice of toast |
| 2 | Taco | Shell Up | holds it like a baby bird, forgets how strong it is | a golden taco shell snaps shut round it; hic: the shell jumps up and lands again |
| 3 | Banana | Slip Kick | eats it whole, thinks, the peel comes out | slips, and the whole arena jumps when it lands; hic: grilled banana |
| 4 | Noodles | Slurp | boils them in its own belly first | noodles whirl round it and hang from its hooks like a beard; hic: steam from both ears |
| 5 | Ice Cream | Frost Jab | opens its mouth; it has melted; looks sad; the next one it swallows quickly | brain freeze: the whole crest goes blue, then hisses; hic: one snowflake |
| 6 | Hot Sauce | Pepper Burst | gargles with it; mild, sweet | for the first time in its life it is hot; it fans itself; hic: a flame as high as a house |
| 7 | Sushi | Blade Roll | holds it over its crest, now it is grilled fish | two clean cuts, and its crest has a neat step haircut; hic: a small fish made of smoke |
| 8 | Pizza | Cheese Wall | bakes it on its belly, turns it, perfect | the cheese runs into all its cracks and glows, golden seams; hic: a cheese bubble |
| 9 | Energy Soda | Sugar Rush | presses the can flat with the soda still in it, licks its hand | it shakes so much that all its small stones float; hic, hic, hic, hic |
| 10 | Dragon Fruit | Dragon Breath | thinks it is a crystal, tries to stick it on its crest, then eats it | pink fire out of its nose; hic: a tiny pink dragon, as surprised as it is |

Lucky Taco (from the pack, no power): a clover grows on its head and, for once, does not burn; it is moved to tears.

**Combo unlock (45 frames): the foods circle its head 1-14, it opens its chest doors and claps them all in at 15, holds the doors shut with both hands while it rumbles and glows 16-30, then a hiccup throws them open and the effect comes out 31-45, small meteors coming down round it.**

| Combo | Foods | What it does | Effect |
|---|---|---|---|
| Street Feast | Taco, Noodles | is the grill; everybody cooks on its back | a night market lights up, plates land in a ring |
| Sweet Slip | Banana, Ice Cream | belly flop on to the slide, the slide sags | a frozen banana slide carries it round |
| Snack Box | Bread Crumb, Taco, Banana | tries to be very careful with the bow, tears the box in half | a box of light bursts open full of snacks |
| Spicy Taco | Taco, Hot Sauce | spins the burning taco on one finger | a burning taco races round it |
| Fire Roll | Hot Sauce, Sushi | rolls up into a boulder, crest outside, like a saw | a black and red wheel of fire |
| Party Night | Pizza, Energy Soda | stomps the beat; it is the bass | coloured spots, notes and confetti on the beat |
| Tropical Inferno | Banana, Dragon Fruit | hugs the volcano: family | a volcano with palms erupts under it |

**Status effects (animation of the body, then the effect):**

| Status | Body | Effect |
|---|---|---|
| Burn | does not notice, warms its hands on itself, then: ow | flames on its back, smoke above |
| Stun | sits down with a boom, eyes going round separately | burning rocks circle its head |
| Shield | arms crossed over its chest doors, head in | a wall of crystal grows round it |
| Heal | the doors open, new crystals grow in the cave | plus signs rise in a ring of light |
| Boost | drums on its chest, the crest lights to the top | arrows climb round it and its core burns |
| Cleanse | scrapes its back on an invisible tree, old crust falls off, new rock shines | a clean ring sweeps out and the flames go out |

## 7. How to make the images
Every prompt is complete: paste one, get one image. Save each picture in `images/` with the name in [RESOURCES.md](RESOURCES.md), for example `007_Stage2_Prismatic.png`.
1. **Normal look first (section 8).** For the Egg, Baby, Grown and Apex attach your crystal-backed beast reference as image 1.
2. Fix one thing per message, for example: "Make the arms longer than the legs. Keep everything else identical."
3. If a picture looks like a dinosaur or like Godzilla, write: "Lower the head between the shoulders, remove the neck, put both fists on the floor like a gorilla, and make the crest thick six-sided crystal columns, not plates. Keep everything else identical."
4. **Then the mutations (section 9).** Attach your finished normal picture of the same stage as image 1. This keeps it the same creature in all ten.
5. When you love one, paste this in the same chat to get the picture I build from. Its name ends in `_Clean`:

> Show exactly this creature again as a model sheet for a 3D artist: front three-quarter view, standing upright and relaxed on both legs, both arms held a little away from the body, hands open, mouth closed, legs apart, tail visible. Keep every shape, ornament, colour and surface pattern identical, also the whole crest along its back. Show only the solid creature with empty space around it: no detached pieces, particles, beams, smoke or floor effects. Even neutral studio light, plain mid-grey background.

(For an egg, replace the pose words with "upright on a plain floor".)

## 8. Normal look

**Egg: Geode**
> Design a creature egg for a video game, the egg of the crystal-backed rock beast in image 1. Use the colours of image 1, moved toward black basalt, lava orange and deep violet. The shell is rough, knobbly black rock like a cannonball that has been through the sky, still smoking on one side. Thick jagged seams of glowing orange lava run across its front, and one of them has burst open wide like a geode: inside it glitters a deep cave of violet crystals with white-hot light behind them, the brightest point. Three short thick six-sided crystals stick up on top, orange at the foot, violet at the tip. It sits in its own small crater of cracked, glowing floor, with a tiny burnt road sign and a very surprised little lizard at the edge. Two round eyes are looking out from between the crystals, cheeks fat, holding their breath. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark ash red background.

*Animation and VFX:* Everything is quiet. The seams swell. HIC: the egg hops, a flame shoots out of the seam, and the lizard is black with white eyes. It moves one step to the left. HIC. The left was wrong.

**Baby: Cragling**
> Redesign the crystal-backed rock beast in image 1 as a baby pet for a video game. Cute and funny. A round black boulder with a face: no neck, a broad flat head, two huge round golden eyes, a lower lip that sticks out like a drawer with two tiny hooks on it, and fat cheeks. Its big belly glows orange like an oven window. The arms are far too long, with fists like bowling balls that drag on the floor, and the legs are two short stumps. Three small crystals stand on its back, orange to violet, one is lit like a candle. It has just hiccuped: one single fat ember is floating in front of its mouth, and it is reaching for it with both hands, enchanted. Behind it a trail of hugged things, a small tree, a teddy bear, a letter box, all of them black and smoking, each with a loving handprint. The glowing belly is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark ash red background.

*Animation and VFX:* It catches the ember. Hot? No. Its. It puts it carefully on its head as a hat, looks round to see who has noticed, hiccups, and now there are two.

**Grown: Spineridge**
> Redesign the crystal-backed rock beast in image 1 as the young, stronger form of a pet for a video game. Cocky and dangerous. Built like a gorilla of black basalt, leaning forward on one gigantic fist, the other one raised and glowing at the knuckles. The head is broad and flat like an anvil, set low between the shoulders, brow like a cliff, small burning golden eyes, a heavy lower jaw like a digger's shovel with two hooks curving up past its nose. From its forehead, over its back, down to the end of the heavy tail, runs one row of nine thick six-sided crystal columns, not plates, tallest between the shoulders, burning orange at the foot and violet at the points, and they are lighting up one after another from the back to the front like a fuse. Cracks of lava over the arms like tattoos. The floor under its fist has sunk in and throws up slabs. It is pressing its lips together and its cheeks are fat: it is holding something in. The last crystal over its brow, white-hot, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark ash red background.

*Animation and VFX:* The fuse runs along its back: tail, back, shoulders, neck. It grins. Its eyes go round. HIC. It goes off three seconds too early, and it acts as if that was the plan.

**Apex: Meteor Colossus**
> Redesign the crystal-backed rock beast in image 1 as the key art of a final boss pet for a video game. Huge and overwhelming. A colossus built like a gorilla made out of a mountain, standing in the crater that it made itself, one fist like a house on the rim. Shoulders like two volcanoes, smoke and glowing rivers of lava running down from them over black basalt. The anvil head lies low between them, small calm golden eyes under a cliff of a brow, and a mighty hooked lower jaw with two horns curving up. Along its back, from the forehead on, rises a crest of gigantic six-sided crystal columns like the pipes of a cathedral organ, dozens, orange fire at the foot, violet at the top, the tallest breaking through the red clouds. The black rock of its chest stands open like two gates, and inside is a whole cave of glittering violet crystal with a white-hot heart hanging in it, the brightest point, light pouring out between the doors. Burning stones circle it. In its other hand, held out with great care, stands one small white flower that has survived. Low camera looking up, three-quarter view, whole body, fists and crest in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark ash red background.

*Animation and VFX:* The sky gets a red spot, and the spot gets larger. It looks up, moves the flower a little to the side, spreads its arms, and lets the meteor hit it. Smoke. In the smoke two gates of rock open, and violet light comes toward you, step by step.

## 9. Mutations
The creature gets the mutation from its first serving of the food, or from a lucky roll. It keeps the mutation and the power, and the mutation grows with it. Each one has a shared set of moves, colours and a gain moment, and then its own look and its own animation at every stage.

| # | Mutation | Food | Power from that food | Idea |
|---|---|---|---|---|
| 1 | Overgrown | Bread Crumb | Crumb Toss | After the fire come the mushrooms. They looked at the volcano, and they liked it. |
| 2 | Gilded | Taco | Shell Up | World champion of everything. It has not yet had an opponent, but it has the belt. |
| 3 | Toxic | Banana | Slip Kick | It was a volcano made of paper for the school science fair. It got a bad mark, and it has never forgotten that. |
| 4 | Ancient | Noodles | Slurp | Exhibit 7, hall 3. Please do not touch. At night it touches back. |
| 5 | Frozen | Ice Cream | Frost Jab | It wanted to conquer the world. Then six snow monkeys got into its hot spring, and now it may not move. |
| 6 | Mecha | Hot Sauce | Pepper Burst | Building site. Keep out. Parents are liable for their children, and for this one nobody has come yet. |
| 7 | Voidtouched | Sushi | Blade Roll | It is the monster under the bed. It has looked under its own bed too, and since then it sleeps with the light on. |
| 8 | Cosmic | Pizza | Cheese Wall | Sixty-six million years ago one of them hit. This is the one that missed. It has turned round. |
| 9 | Prismatic | Energy Soda | Sugar Rush | A fireworks factory with hiccups. The insurance has moved to another country. |
| 10 | Celestial | Dragon Fruit | Dragon Breath | Somebody has to hold up the sky. It does it with one hand, so that it can wave with the other. |

### 9.1 Overgrown (Bread Crumb)
**After the fire come the mushrooms. They looked at the volcano, and they liked it.**

**Colours:** toadstool red #F0302E, moss green #3FA34A, spore turquoise #2CF2C0, glow lime #C8FF3D, cream #FFF3D6.

**Everyday moves:** Idle: a new mushroom pops up, it presses it down, another one pops up. Walk: plop, plop, plop, a fairy ring behind it. Run: a cloud of spores with fists. Eat: puts it aside, waits until something grows on it, eats that.

**Moment it gains the mutation (30 frames):** It hiccups, and no fire comes, only a small puff of glowing dust (1-12), it looks at its hand, a mushroom is growing on its thumb, on its nose, its knee (13-18), then a gigantic red toadstool cap opens over its head like an umbrella, whump, and all the spots light up (19-30).

**Its powers:** Lava Lob becomes a puffball as large as a sofa that bursts into glowing spores, and something grows on the target. Crumb Toss and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its knobbly egg outline and the places of its three points on top, the glowing jagged seams across its front and the small crater it sits in, and change the rest as described. The shell is a fat closed mushroom, cream and moss, with a skirt of lace round the middle. The three points on top are three toadstools with red caps and white spots, in the order big, middle, rude. The glowing seams are long gills full of turquoise and lime light, blowing out glowing spores, the brightest point. The crater is a perfect fairy ring of small mushrooms with faces, singing. Soft moss, a fern that is just unrolling, a slug in a hammock. A tiny mushroom house has been built on to its side, with a letter box, a chimney and a very short person at the door who had not ordered an egg. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* The ring sings in four voices, the smallest one a bit late. The egg hums the bass. Hic: a cloud of glowing dust, and where it lands there are nine more singers. Hatch: the skirt lifts, the cap goes up like an umbrella, and the baby hangs on to the stem and floats down.

**Baby**
> Redesign the baby rock beast in image 1. Keep its round body without a neck, big round belly, long arms with big fists on the floor, two short legs, three small points on its back and a lower jaw that sticks out with two tiny hooks, and change the rest as described. Cute and funny. The baby is wearing a gigantic red toadstool cap with white spots like a hat that has slipped over its eyes; only the glowing lower lip with the two hooks and its tongue can be seen. The body is a soft cream-coloured mushroom stalk with a belly of moss, moss mittens on its fists. The three points on its back are three little mushrooms with faces: one laughs, one sleeps, one is telling tales. It has just hiccuped, a ring of turquoise spores hangs in the air, and everything it touched has grown a mushroom: the ball, a frog, its own big toe. It holds up the toe to us, delighted. The lime glow under the hat, coming out through the gills, is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* It lifts the hat with one finger. Another small hat. It lifts it. A frog. The frog puts the hat back down again.

**Grown**
> Redesign the young rock beast in image 1. Keep its gorilla build with long arms and heavy fists, flat broad head low between the shoulders, lower jaw with two hooks, one row of thick columns from forehead to tail and its heavy tail, and change the rest as described. Cocky and dangerous. Rotten, tough, and there are more of it every day. The body is black tree root and wet bark wound into muscles, shelves of bracket fungus as shoulder plates, edged like axes. The crest from forehead to tail is a row of toadstools as thick as barrels, red with burning white spots, puffing like chimneys, and turquoise fire running from cap to cap. A mushroom cap like a helmet pulled low over two lime eyes, moss beard, roots hanging from the two hooks. Its raised fist is a giant puffball with cracks, ready to burst. The other fist has dug into the floor, and white threads run out from it under the ground, glowing, right up to our feet, and something is already growing there. Small mushroom people ride on its tail with acorn helmets. The boiling lime light behind the gills in its chest is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* It hits the floor. Nothing. It holds up a finger: wait. Plop. Plop. Ploploploplop, in a line, faster, toward the enemy, and the last one is the size of a house.

**Apex**
> Redesign the rock beast in image 1 as the key art of a final boss pet. Keep it readable as the same giant with a gorilla build, gigantic shoulders, flat head low between them, hooked lower jaw, a towering crest along its back and a chest that opens like two doors, and change the rest as described. Huge and overwhelming. The whole forest floor stood up. A giant as high as a mountain: on its shoulders grows a kingdom of colossal toadstools, red, white-spotted, violet underneath, tier over tier up into the mist, with thousands of lit windows, rope ladders, little boats sailing on glowing mist, and in the middle of the crest one mushroom as big as a stadium whose underside burns like a sky of lime and turquoise light. Curtains of glowing spores fall from it like snow. The body is ancient root, bark and moss, a waterfall in its elbow. The anvil head is a fallen trunk, two eyes like lamps in a hollow, long lichen on the hooked jaw. The chest stands open like the doors of a hollow tree, inside it a hall of glowing threads runs together into one pulsing lime heart, the brightest point. On its open hand a tiny mushroom king holds a speech, and everybody is asleep. Low camera looking up, three-quarter view, whole body, fists and crest in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* All the windows go out. The mist sinks. Very slowly every cap on it tips back, thousands, like people looking up, and under each one there is light. It takes a deep breath, cheeks fat. Oh no, says the king. HIC.


### 9.2 Gilded (Taco)
**World champion of everything. It has not yet had an opponent, but it has the belt.**

**Colours:** champion gold #FFBE1A, velvet red #C8102E, ribbon blue #2456E6, spotlight white #FFF8E0.

**Everyday moves:** Idle: kisses its left biceps, then its right one, so that it is not jealous. Walk: entrance music from nowhere, a cape. Run: a lap of honour. Eat: bites the medal first, to see whether it is real.

**Moment it gains the mutation (30 frames):** A bell, ding ding ding, a spotlight hits it (1-12), a tiny referee climbs up and holds up its arm, gold runs down from the fist (13-18), the belt snaps on with a bang, confetti, and it cries a little, all in gold (19-30).

**Its powers:** Lava Lob becomes a golden cup thrown like a shot put. The engraving on it is already the opponent's name: second place. Shell Up and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its knobbly egg outline and the places of its three points on top, the glowing jagged seams across its front and the small crater it sits in, and change the rest as described. The shell is a solid golden trophy cup in the shape of an egg, with two big handles like ears, polished until it hurts. The three points on top are three small golden statues of the baby, flexing, first, second and third place, and the one in third place is offended. The glowing seams are cracks through which hot golden light pushes out from under the gold, the brightest point, and small muscles have been drawn round them with a felt pen. The crater is a boxing ring with red velvet ropes. A championship belt round its middle, much too large, with a plate that says EGG. A tiny referee has laid its ear against the shell and is counting. A towel and a bucket stand ready. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet black background.

*Animation and VFX:* One, two, three... at nine the egg jumps up again. The referee holds up a handle. Cheers from very small loudspeakers. Hatch: ding, the shell bursts from flexing, and the baby stands in the light with both arms up and falls over backward, still smiling.

**Baby**
> Redesign the baby rock beast in image 1. Keep its round body without a neck, big round belly, long arms with big fists on the floor, two short legs, three small points on its back and a lower jaw that sticks out with two tiny hooks, and change the rest as described. Cute and funny. The baby wears the champion's belt, and it is so big that it stands inside it as in a paddling pool. Golden rock, polished, belly shining like a bell, a red cape that is a tablecloth with gravy on it. Two red boxing gloves, larger than its head, one of them on the wrong hand. The three points on its back are three golden medals on ribbons that it has made itself: for breathing, for sitting, and for the medal. It is flexing with all its strength, cheeks fat, face red, and on its arm a tiny bump has appeared, with a star of light on it, the brightest point. It has seen it and cannot believe it. The tiny referee fans it with a towel. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet black background.

*Animation and VFX:* It shows the bump to the left audience. To the right audience. It kisses it. It hiccups, the bump is gone; it is on the belly now. It flexes the belly.

**Grown**
> Redesign the young rock beast in image 1. Keep its gorilla build with long arms and heavy fists, flat broad head low between the shoulders, lower jaw with two hooks, one row of thick columns from forehead to tail and its heavy tail, and change the rest as described. Cocky and dangerous. Undefeated, because nobody dares, and shining, because it oils itself. A gorilla of hammered gold with muscles upon muscles, veins of white-hot gold between them. The crest is a row of golden cups, each larger than the next, flames burning in them like Olympic fires. A golden wrestler's mask over the anvil head with red flames round the eyes, a gold tooth on one of the hooks, a flat nose. A red velvet cape with ermine, thrown off one shoulder. A champion's belt with a plate like a shield, a roaring copy of itself on it. One fist holds the broken corner post of a ring like a club, ropes still on it, the other points at the opponent and then down to the floor. Flash bulbs burst all round. The blazing gem in the middle of the belt is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet black background.

*Animation and VFX:* It takes off its cape, folds it, lays it on a small chair, pats it. It rolls its shoulders, crack, crack. It lifts one eyebrow under the mask, for a long time. The chair is scared, too.

**Apex**
> Redesign the rock beast in image 1 as the key art of a final boss pet. Keep it readable as the same giant with a gorilla build, gigantic shoulders, flat head low between them, hooked lower jaw, a towering crest along its back and a chest that opens like two doors, and change the rest as described. Huge and overwhelming. The final. A stadium has been built round it, because it did not fit into one. A colossus of pure gold stands under a hundred spotlights, both fists in the air, and its muscles are mountain ranges with goats on them. The crest behind it is a wall of gigantic cups, medals as large as mill wheels, laurels and burning Olympic bowls, tier over tier up to the roof, polished, flaming, fireworks of golden confetti raining through it. A cape of red velvet as large as a battlefield flies behind it. The golden mask with a crown of spikes, eyes like flood lights, a smile full of gold between the two horned hooks. The chest stands open like the doors of a treasury, inside a hall of fame with its own statues, and in the middle, on a red cushion, the golden heart, blazing like a sun, the brightest point. Round its waist the belt of the universe, planets as jewels. In the front row, tiny, sits its mother, a small brown rock with a flag. Low camera looking up, three-quarter view, whole body, fists and crest in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet black background.

*Animation and VFX:* The hall goes dark, a single spotlight. It holds up one finger. Two hundred thousand tiny throats go quiet. It bends down to the microphone, very close, breathes in, and says: hic. The crowd goes mad, and then the fist comes.


### 9.3 Toxic (Banana)
**It was a volcano made of paper for the school science fair. It got a bad mark, and it has never forgotten that.**

**Colours:** acid green #9DFF2B, papier-mache brown #8A5A34, fizz violet #A347FF, poster-paint red #FF4B3E.

**Everyday moves:** Idle: bubbles, bubbles over, wipes the table. Walk: leaves a wet trail with glitter in it. Run: fizz pushes it from behind. Eat: writes down the result: tasty.

**Moment it gains the mutation (30 frames):** Somebody pours a spoon of white powder into its crest (1-12), nothing, somebody adds vinegar, plink (13-18), it looks at us, we should not have done that, and violet and green foam shoots out of all its openings, up to the ceiling (19-30).

**Its powers:** Lava Lob becomes a big round flask that is thrown with safety goggles on. It says DO NOT SHAKE on it, and it has been shaken. Slip Kick and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its knobbly egg outline and the places of its three points on top, the glowing jagged seams across its front and the small crater it sits in, and change the rest as described. The shell is a papier-mache volcano in the shape of an egg, with newspaper showing through, brown poster paint, thumbprints and glitter. The three points on top are three test tubes in green, violet and red, bubbling over. The glowing seams have burst and thick acid-green foam pushes out with bright light behind it, the brightest point, eating a hole in the table. The crater is a school desk with a cloth, with warning signs drawn in crayon: DANGERUS, one letter missing. A red rosette hangs on it with a bad mark crossed out and a better one written over it in other handwriting. A lab mouse in a white coat with a burnt fringe holds up a clipboard. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* Bubble. The mouse writes: bubble. Bubble. It writes: bubble. A long pause. The mouse bends over the test tube with a magnifying glass. Hatch: FOOOM. The mouse, now green, writes: baby.

**Baby**
> Redesign the baby rock beast in image 1. Keep its round body without a neck, big round belly, long arms with big fists on the floor, two short legs, three small points on its back and a lower jaw that sticks out with two tiny hooks, and change the rest as described. Cute and funny. A papier-mache baby made by itself: lumpy, brown paint not quite dry, a bit of newspaper with a crossword on its bottom, googly eyes glued on, one of them rolling. The big belly is a round glass flask with acid-green liquid that boils and lights it up from inside, the brightest point. The three points on its back are a funnel, a bent straw and a spoon. It wears safety goggles on its forehead, not over its eyes, and rubber gloves up to its shoulders. It is just adding one more drop from a pipette, tongue out, all concentration, and its hand is trembling because it feels a hiccup. A long row of failed experiments behind it: a frog with a moustache, a floating shoe, a sandwich with legs that is quite happy. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* One drop. The belly goes green, blue, violet, pink. It holds its ears. Nothing. It shrugs, sits down, and from below: pffffffft. It takes off.

**Grown**
> Redesign the young rock beast in image 1. Keep its gorilla build with long arms and heavy fists, flat broad head low between the shoulders, lower jaw with two hooks, one row of thick columns from forehead to tail and its heavy tail, and change the rest as described. Cocky and dangerous. Out of control, on purpose. The body is tough brown papier-mache with armour of smashed lab tables, wire and duct tape, torn open at the shoulders, and green foam wells out of it like muscles. The crest is a row of enormous flasks and tubes, all boiling, green, violet and red, joined by glass spirals in which something is swimming. The anvil head wears cracked welding goggles with one lens burning green, hair of sparks, a mad grin between the two hooks, foam on its lips. One hand holds a fuming flask between two fingers like fine wine, the other fist is a boiling lump of foam and glass, as large as a car, dripping holes. A lab coat in rags, on the pocket: a very bad mark, framed. The table it stands on is melting. The green reactor flask in its chest, cracked from top to bottom, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* It pours the green into the violet. It looks at us over the goggles. It pours the violet into the green. It takes one step back. It takes one more step back. It opens an umbrella.

**Apex**
> Redesign the rock beast in image 1 as the key art of a final boss pet. Keep it readable as the same giant with a gorilla build, gigantic shoulders, flat head low between them, hooked lower jaw, a towering crest along its back and a chest that opens like two doors, and change the rest as described. Huge and overwhelming. The school is gone. There is a crater there, and it is standing in it, getting its mark checked. A mountain of papier-mache, foam and fury, as high as the clouds: chicken wire ribs, layers of newspaper with giant headlines, poster paint running down in rivers, and out of its shoulders erupt two endless columns of acid-green and violet foam that roll over the horizon like a sea, glitter by the ton, rubber gloves, desks, a whole gymnasium floating in it. The crest is a skyline of gigantic flasks, spirals, burners and glass towers, lightning jumping between them, all boiling over at once. Two goggles as large as ponds, one eye tiny, one huge. A grin full of broken test tubes behind the great hooks. The gates of its chest hang open, and in there turns a glass globe as large as a church with a green sun of boiling acid, the brightest point, and small mice in white coats run round it turning wheels, very much in favour of all this. A giant red pen, as long as a tree, sticks in its fist like a spear. Low camera looking up, three-quarter view, whole body, fists and crest in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* It becomes quiet and lifts the red pen. It writes on the arena floor, in large letters, slowly, with a squeak: MORE. The mice put on their goggles, all at the same time, click.


### 9.4 Ancient (Noodles)
**Exhibit 7, hall 3. Please do not touch. At night it touches back.**

**Colours:** fossil bone #EADBB5, amber #FF9E1B, slate #3C3A40, museum green #1F5B4A, ghost teal #5BF0DC.

**Everyday moves:** Idle: stands still in its museum pose; you look away; it scratches. Walk: bones click, one is always in the wrong order. Run: the head arrives first, the tail catches the next one. Eat: it falls straight through, it picks it up and tries again.

**Moment it gains the mutation (30 frames):** It turns to grey stone, layer by layer, a million years in a second (1-12), a small brush sweeps over it, carefully, a hammer, tick tick, a bone comes free (13-18), the stone falls away, a giant skeleton stands there with amber light where the flesh was, and a sign: closed (19-30).

**Its powers:** Lava Lob becomes a ball of amber with a very old mosquito in it, which has waited for this for a long time. Slurp and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its knobbly egg outline and the places of its three points on top, the glowing jagged seams across its front and the small crater it sits in, and change the rest as described. The shell is a grey stone egg, split into layers, half dug out of a block of rock, with ribs and a curled-up little fossil skeleton on it like a relief, thumb in its mouth. The three points on top are three old bones tied together with string and a label. The glowing seams are filled with thick clear amber, warm light behind it, the brightest point, and in the amber a prehistoric fern, a dragonfly and a playing card. The crater is a dig: square holes, little flags, brushes, a sieve. Red museum ropes on brass stands round it, a brass sign with the number 7 and a question mark. A tiny museum guard with a big torch and a big moustache sits next to it on a folding chair, asleep. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong amber rim light, dusty dark brown background.

*Animation and VFX:* The fossil takes its thumb out of its mouth, turns over, puts the other one in. The guard wakes up, shines at it: everything as always. He marks a tick. Hatch: the layers open like a book, page after page, the last page is empty, and the guard has a skeleton on his cap.

**Baby**
> Redesign the baby rock beast in image 1. Keep its round body without a neck, big round belly, long arms with big fists on the floor, two short legs, three small points on its back and a lower jaw that sticks out with two tiny hooks, and change the rest as described. Cute and funny. A baby skeleton of thick creamy fossil bone, chunky and round like a toy, with a warm amber glow inside its ribs instead of a belly, the brightest point, and a dragonfly buzzing about in it. It has put itself together from memory: the tail is where an arm should be, it is wearing its own hip as a hat, and holds one bone left over, looks at it, licks it: good. Big dark eye sockets with two small teal lights that follow everything. Two tiny hooks on the jaw, and the jaw is on back to front. The three points on its back are three museum labels: FRAGILE, FRAGILE, BITES. A small dog that is by no means a museum exhibit sits in front of it and looks at all these bones with shining eyes. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong amber rim light, dusty dark brown background.

*Animation and VFX:* The dog takes one bone, politely, and goes. The baby looks after it, counts itself, looks at us. It runs after the dog, and with each step it leaves a bit more of itself behind.

**Grown**
> Redesign the young rock beast in image 1. Keep its gorilla build with long arms and heavy fists, flat broad head low between the shoulders, lower jaw with two hooks, one row of thick columns from forehead to tail and its heavy tail, and change the rest as described. Cocky and dangerous. Dug up, put together by experts, and all the experts have left. A gorilla skeleton of dark fossil bone as thick as tree trunks, half still in slate, which it wears like armour with ammonites and shells on it. Between the ribs, in the joints and eye sockets burns liquid amber like honey on fire, and whole insects as long as an arm whirr about in it. The crest is a row of giant six-sided amber columns, and in every one something is frozen with its mouth open: a claw, a wing, a fern, one glove. The skull is broad and flat like an anvil, with cracks held together by brass screws, two horned hooks on the jaw. It swings its own museum plinth on a steel cable. Torn red ropes hang from its shoulders. Ghost teal outlines show where the muscles used to be. The amber heart in the ribcage, with a little sleeping skull in it, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong amber rim light, dusty dark brown background.

*Animation and VFX:* The torch beam goes over an empty plinth. Back. An empty plinth. A sound like dominoes, behind us. The beam turns round, slowly, and lights up a foot. It goes up. It goes up for quite some time.

**Apex**
> Redesign the rock beast in image 1 as the key art of a final boss pet. Keep it readable as the same giant with a gorilla build, gigantic shoulders, flat head low between them, hooked lower jaw, a towering crest along its back and a chest that opens like two doors, and change the rest as described. Huge and overwhelming. It lay under the city, and the city was built out of its ribs without anybody noticing. A titan of ancient bone rises out of a gigantic quarry, layer upon layer of rock breaking off it with whole ages in them: shells, giant ferns, lost knights, a coach. A skeleton as large as a mountain chain, black slate for skin in places, golden amber running through all its bones like lava, dripping, and hardening into columns. The crest is a cathedral of amber, columns as high as towers with entire prehistoric beasts asleep in them, lit from inside, and one of them has just opened its eyes. The anvil skull with its hooks and its ghost-teal eyes looks down with the patience of stone. The ribs open like two gates of a museum with columns and stairs, and inside, under a glass dome, hangs a sun of amber with the last day of the old world preserved in it, tiny, complete, waving, the brightest point. Pterosaurs of ghost light circle it. Far below the tiny guard with his moustache looks up and says: we are closed. Low camera looking up, three-quarter view, whole body, fists and crest in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong amber rim light, dusty dark brown background.

*Animation and VFX:* Dust falls. Grain by grain, all the bones in all the museums of the world turn their heads in one direction. In the amber the last day begins to move again, birds rise. A shadow falls over it. It knows what comes now. It holds its hand over it this time.


### 9.5 Frozen (Ice Cream)
**It wanted to conquer the world. Then six snow monkeys got into its hot spring, and now it may not move.**

**Colours:** snow white #F7FBFF, hot-spring turquoise #37D9E8, winter blue #2C5FB8, monkey-face red #F2545B, lantern amber #FFB84D.

**Everyday moves:** Idle: holds perfectly still; a monkey asks for more hot water; it hiccups; ahh. Walk: as if it was carrying a full bowl, and it is. Run: waves, screaming, towels. Eat: gets it handed up on a small wooden tray.

**Moment it gains the mutation (30 frames):** Snow falls on it, it hisses, more snow, it stops hissing (1-12), it is a white hill, very quiet, one small bubble in the middle, then steam (13-18), a red-faced monkey walks up with a towel on its head, tests the water with a toe, sits down, sighs, and the giant opens its eyes and dares not move (19-30).

**Its powers:** Lava Lob becomes a snowball with boiling water inside. The monkeys throw it, it only holds still. Frost Jab and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its knobbly egg outline and the places of its three points on top, the glowing jagged seams across its front and the small crater it sits in, and change the rest as described. The shell is a round snow-covered rock, blue ice underneath, wearing thick pillows of snow with icicles like a fringe. The three points on top are three small icy pine trees, and on the middle one hangs a wet towel. The glowing seams are cracks from which hot turquoise water steams and glows, the brightest point, with duck and soap. The crater is a small round hot-spring pool, laid with smooth stones, and round the foot of the egg in the hot water sit three small snow monkeys with red faces, snow on their heads, eyes closed, completely happy, leaning against the warm shell. A small wooden sign, a small amber lantern, six pairs of tiny sandals, neatly side by side. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Snow falls on a monkey's nose. It does not care. Hic: the water jumps, the monkeys go up and come down again, ahh. Hatch: the shell cracks, the monkeys open one eye, lift the baby out by its feet, wash it, put a towel on its head, and close the eye.

**Baby**
> Redesign the baby rock beast in image 1. Keep its round body without a neck, big round belly, long arms with big fists on the floor, two short legs, three small points on its back and a lower jaw that sticks out with two tiny hooks, and change the rest as described. Cute and funny. The baby is up to its belly in snow and holds a wooden bath tub with hot turquoise water on its head, with both hands, arms shaking, because a baby monkey is sitting in the tub with a rubber duck and is shampooing its own head and, by mistake, the big one's as well. White snow fur over blue ice, snowball fists, a red nose, a foam beard on its two tiny hooks. The three points on its back are three icicles, each with a towel hung up to dry. Its cheeks are fat, its eyes are round and full of tears: it feels a hiccup coming, and it must not. The baby monkey looks down at it over the edge of the tub, one finger on its lips. The steaming, glowing water is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* It holds it in. It goes red, violet, blue. The monkey pats it on the head, good. It breathes out, relieved, and hiccups. A geyser. A small monkey voice, high above: wheee.

**Grown**
> Redesign the young rock beast in image 1. Keep its gorilla build with long arms and heavy fists, flat broad head low between the shoulders, lower jaw with two hooks, one row of thick columns from forehead to tail and its heavy tail, and change the rest as described. Cocky and dangerous. A bouncer for a bathhouse. A mountain gorilla of blue-black ice with a thick mane of snow, frost steaming off its shoulders, arms folded as thick as tree trunks. The crest is a row of frozen geysers: ice columns with boiling turquoise water shooting out of them in turn, freezing in the air to glass feathers. The anvil head wears a folded towel, as a sign of its office, under it two icy, unfriendly eyes; icicles on both hooks, a scar like a crack in a lake. Its fists are lumps of glacier with steaming cracks, and one of them has already come down: a star of ice shoots across the floor. A wooden board on a rope round its neck: NO RUNNING. NO SPLASHING. On its shoulders sit three snow monkeys in the steam, with red faces and slippers, and point out who it was. The turquoise boiler in its chest behind bars of ice is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* A monkey whispers in its ear. It nods. It puts the slippers aside, tidily. It goes up to the opponent, bends down, very near, breath like January, and points at the sign.

**Apex**
> Redesign the rock beast in image 1 as the key art of a final boss pet. Keep it readable as the same giant with a gorilla build, gigantic shoulders, flat head low between them, hooked lower jaw, a towering crest along its back and a chest that opens like two doors, and change the rest as described. Huge and overwhelming. The holy mountain in the far north, where no wind blows, because it has told the wind to be quiet. A giant of snow and ancient blue ice sits like a gorilla in meditation, as high as the sky, its eyes closed, and hardly dares to breathe. Over its shoulders and arms, terrace under terrace, steaming hot springs run down, hundreds of pools glowing turquoise like jewels in the snow, joined by waterfalls, little bridges, wooden bathhouses with amber lanterns, and in every pool sit monkeys, dozens, hundreds, with snow on their heads, in bliss. The crest is a mountain chain of frozen geysers, glass columns as tall as towers with rose and turquoise light in them, steam rising from them into a whole sky of mist and stars. Its anvil face is stern, wrinkled, wise, frost beard down to its belly, icicles as long as ships on the hooks, and one single drop of sweat. The chest gates of ice stand open: inside the first spring boils, white and turquoise, the brightest point, and the oldest monkey of all sits in it, tiny, with eyebrows down to its chin, and has never paid. Low camera looking up, three-quarter view, whole body, fists and crest in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* The oldest monkey lifts one finger. All pools go smooth. The snow stops in the air. Then he looks at the opponent, sighs, and pulls out the plug.


### 9.6 Mecha (Hot Sauce)
**Building site. Keep out. Parents are liable for their children, and for this one nobody has come yet.**

**Colours:** digger yellow #FFC20E, hazard black #17181C, weld cyan #35E3FF, hot steel orange #FF6B1A, concrete grey #9AA0A6.

**Everyday moves:** Idle: beep, beep, beep, although it is standing still. Walk: rubber cones go first and make way. Run: it goes through the wall, not round it, it is entered in the plan like that. Eat: digger shovel, one load, two loads, tips it in.

**Moment it gains the mutation (30 frames):** A whistle, six tiny workers mark it out with chalk and argue over the plan (1-12), they hold the plan the other way up, ahh, a crane lifts its arm off, a bigger one on (13-18), sparks, a hydraulic hiss, a drill as large as its body starts turning, and a sign lights up: 0 DAYS WITHOUT AN ACCIDENT (19-30).

**Its powers:** Lava Lob becomes a full load of hot asphalt. Behind it comes the roller. Pepper Burst and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its knobbly egg outline and the places of its three points on top, the glowing jagged seams across its front and the small crater it sits in, and change the rest as described. The shell is a concrete mixer drum in the shape of an egg, yellow with black hazard stripes, turning slowly, dents, dried concrete. The three points on top are three yellow warning lamps, flashing in turn. The glowing seams are weld seams, white-cyan and still hot, throwing sparks, the brightest point, and one of them is just being welded shut by a tiny worker while another tiny worker is cutting it open again on the other side. The crater is a hole in the road with cones, a barrier, red and white tape and a steaming pipe. Six tiny workers with yellow helmets stand round it: one works, five look into the hole. A sign with an arrow points up and says DOWN. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with orange sparks rim light, dark steel blue background.

*Animation and VFX:* The five nod. One points. The five shake their heads. Lunch break: ding, all are gone at the same moment. Hatch: the drum tips, a slide folds out, rumble, a load of gravel, and at the very end the baby, with a helmet on, and it wants a break as well.

**Baby**
> Redesign the baby rock beast in image 1. Keep its round body without a neck, big round belly, long arms with big fists on the floor, two short legs, three small points on its back and a lower jaw that sticks out with two tiny hooks, and change the rest as described. Cute and funny. The baby is a digger that has not been allowed to dig yet. Round yellow steel body with a hazard-striped bib, a round window in the belly with a little orange furnace, a yellow helmet that is a size too small and keeps going plop. One arm ends in a huge shovel with a sandpit bucket in it, the other in a small electric drill with a plaster on it. Rubber tracks for feet, one has come off and is being pulled along. The three points on its back are three traffic cones. It has built a sandcastle, with foundations, a crane and planning permission, and is just putting the little flag on top, tongue between its two hooks, and behind it, unnoticed, its own backside is flattening the whole village. The weld light at the tip of the drill is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with orange sparks rim light, dark steel blue background.

*Animation and VFX:* Beep, beep, beep, it reverses to look at its work. Crunch. It looks underneath. It looks at us. It puts up a sign: UNDER REPAIR.

**Grown**
> Redesign the young rock beast in image 1. Keep its gorilla build with long arms and heavy fists, flat broad head low between the shoulders, lower jaw with two hooks, one row of thick columns from forehead to tail and its heavy tail, and change the rest as described. Cocky and dangerous. Five tonnes of overtime. A steel gorilla in chipped digger yellow and black, hydraulic pistons as muscles, hoses as veins, steaming. The right arm is a gigantic tunnel drill, three rings of teeth turning against one another, tip glowing orange, the left one a wrecking claw that has just bitten the corner off the picture. The crest is a row of piledrivers that slam down one after the other, bang, bang, bang, with a blue flash at each. A flat bulldozer blade as its lower jaw with two hooks from a crane, a cracked helmet, searchlight eyes, a stub of a pencil behind its ear. Tracks on its feet tear up the road like paper. Six tiny workers hang on to it with ropes, and one is holding up a coffee and not spilling any. The furnace with a turning turbine in its chest, behind a grille marked CAUTION HOT, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with orange sparks rim light, dark steel blue background.

*Animation and VFX:* It holds a spirit level against the opponent. Tilts its head. Not straight. The drill starts up: slowly, then faster, then that sound.

**Apex**
> Redesign the rock beast in image 1 as the key art of a final boss pet. Keep it readable as the same giant with a gorilla build, gigantic shoulders, flat head low between them, hooked lower jaw, a towering crest along its back and a chest that opens like two doors, and change the rest as described. Huge and overwhelming. They wanted to build a tunnel through it. Now it is building one through everything. A titan of yellow and black steel, higher than every crane, and the cranes are part of it: dozens of them grow out of its shoulders and back as a crest of towers, booms, hooks and girders, all swinging at once, building further on it all the time, with thousands of cyan weld sparks falling down it like rain. Its right arm is the largest drill in the world, a mountain of turning steel teeth, red-hot, spitting out rock, its left hand holds a motorway bridge like a baton. Shoulders like steelworks with rivers of liquid iron running from them. The bulldozer jaw with its two giant hooks grinds, a row of floodlights for eyes. The chest is two steel gates with hazard stripes, they stand open: inside a fusion reactor turns, ring in ring in ring, white and cyan, the brightest point, with a tiny foreman in front of it who has his hands on his hips and shakes his head. The ground splits. A yellow sign as large as a house: WE ARE BUILDING HERE FOR YOU. Low camera looking up, three-quarter view, whole body, fists and crest in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with orange sparks rim light, dark steel blue background.

*Animation and VFX:* The siren. All tiny workers put their fingers in their ears. The foreman blows out a match, looks at his watch, holds up five fingers, four, three, and goes to lunch. The drill does not.


### 9.7 Voidtouched (Sushi)
**It is the monster under the bed. It has looked under its own bed too, and since then it sleeps with the light on.**

**Colours:** cupboard black #0B090F, eye magenta #FF2F8F, dust violet #4C3370, night-light yellow #FFE08A.

**Everyday moves:** Idle: a door in its back opens, creak; it shuts it with its elbow, without looking. Walk: the floorboards creak one step ahead of it. Run: it goes in at one door and comes out of the one beside you. Eat: it holds it out to the dark behind it; chewing; it was not itself that ate.

**Moment it gains the mutation (30 frames):** A floorboard creaks, it looks under itself (1-12), there is a little door in the floor that was never there, it knocks, somebody knocks back (13-18), it opens it a crack, two long arms pull it in, slam; then the door opens again, it comes out, slightly larger, and leaves the door ajar (19-30).

**Its powers:** Lava Lob becomes a dusty old toy chest. It lands gently in front of the target. The lid opens by itself. Blade Roll and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its knobbly egg outline and the places of its three points on top, the glowing jagged seams across its front and the small crater it sits in, and change the rest as described. The shell is a small round black wooden cupboard in the shape of an egg, old, scratched, on it a height chart with pencil marks that goes up much too far. The three points on top are three coat hooks, on one hangs a small coat that is breathing. The glowing seams are gaps between crooked doors, large ones, tiny ones, one upside down, and in every gap burns hot magenta light, the brightest point, with a pair of eyes in it, all looking at us, all politely lowered as soon as you look back. The crater is a hole in the floorboards with a blanket hanging into it, and a long thin hand is just feeling for the edge and finds a sock. A small mushroom night light stands beside it, and has been turned with its face to the wall. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The coat straightens its collar. The smallest door opens: a sock is handed out, washed and folded. It closes. Hatch: all the doors open at once, and in every one there is only wall. The baby is already in your bed.

**Baby**
> Redesign the baby rock beast in image 1. Keep its round body without a neck, big round belly, long arms with big fists on the floor, two short legs, three small points on its back and a lower jaw that sticks out with two tiny hooks, and change the rest as described. Cute and funny. A round, soft, shaggy black monster, made of dust and night, that is badly afraid of the dark. It has pulled a child's blanket over its head and round its shoulders, and only two enormous magenta eyes shine out, and the lower lip with two tiny hooks, trembling. In its long arms it holds a teddy bear, and the teddy has too many teeth and is stroking the baby's head, because it is the calmer of the two. The three points on its back are three little crooked doors; from one a small shadow hand holds out a glass of water. Lost things stick in its fur: socks, a sandwich, someone's homework, a dentist. The small yellow night light, which it is holding up before it with stretched arm, is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* It looks under the bed. Under the bed somebody is looking under the bed. Both scream. Both come out, sit down side by side, and share the blanket.

**Grown**
> Redesign the young rock beast in image 1. Keep its gorilla build with long arms and heavy fists, flat broad head low between the shoulders, lower jaw with two hooks, one row of thick columns from forehead to tail and its heavy tail, and change the rest as described. Cocky and dangerous. It has stopped waiting for you to fall asleep. A gorilla of matted black shadow fur, and in the fur floorboards, bed legs, broken banisters. The arms are too long, with one elbow too many, and end in huge soft hands, silent, with fingers that go on. The crest from forehead to tail is a row of tall narrow wardrobes and doors, leaning, each one a different height, all ajar, all with magenta light behind them and something just stepping back. The anvil head is a big old chest with a lid for an upper jaw, two brass hooks, coats hanging out of it like tongues. No eyes, until the lid opens. It squats on the end of a very small bed that is bending, and holds a finger to the place where its mouth will be. A mobile with stars turns above it, without wind. The keyhole in its chest, as tall as a person, blazing magenta, with an eye on the other side of it, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The first door closes, click. The second, click, click, toward us, along the whole row. The last one stays open. It is the one behind you. You do not have a door there.

**Apex**
> Redesign the rock beast in image 1 as the key art of a final boss pet. Keep it readable as the same giant with a gorilla build, gigantic shoulders, flat head low between them, hooked lower jaw, a towering crest along its back and a chest that opens like two doors, and change the rest as described. Huge and overwhelming. When you are small, the wardrobe is this big. A giant stands in the dark of a room that has no ceiling, black, shaggy, endless, and the blanket of a bed the size of a football pitch hangs over its shoulders like a king's cloak. Its crest is an entire old house grown wild: hundreds of doors, stairs, crooked landings, attic windows, wardrobes on wardrobes, twisting up into the night, and behind every door burns magenta light and in every light stands a figure and waits to be asked in. Its arms come down from above on both sides of the picture, ten fingers round the edges, as if we were standing in the doll's house. The anvil head, a gigantic chest with brass hooks, opens slowly, and in it, very deep, a long corridor with one more door. The chest is two tall wardrobe doors, wide open, coats moving aside, and between the coats glows an enormous magenta eye, wide awake, the brightest point. In the middle of the big bed, tiny, stands one small yellow night light, burning, and all the thousand hands keep exactly one step away from it. Low camera looking up, three-quarter view, whole body, fists and crest in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The little light flickers. A thousand doors open a finger's width further. It flickers. The giant bends down, enormous, dreadful, takes a new battery between two fingers, and puts it in, quickly, because it is scared itself. It looks at the enemy. The enemy has no light.


### 9.8 Cosmic (Pizza)
**Sixty-six million years ago one of them hit. This is the one that missed. It has turned round.**

**Colours:** asteroid black #191426, entry orange #FF7A1A, plasma blue #3FA9FF, star white #F6F4FF, dino green #57C785.

**Everyday moves:** Idle: hovers a hand above the floor; it does not like to touch the ground any more, it is saving it up. Walk: a small crater each time, it says sorry. Run: burning in the atmosphere, and the tiny dinosaurs on its back hold up marshmallows. Eat: draws it into orbit first, three times round, gulp.

**Moment it gains the mutation (30 frames):** A small bright point in the sky, a tiny dinosaur looks up, sighs, puts on a helmet (1-12), the point is a ball, is a sun, everything is white (13-18), silence; the smoke clears; it is standing on one leg, with great care, a centimetre next to the dinosaur, who strokes its toe (19-30).

**Its powers:** Lava Lob becomes a real meteor, with a date on it: this time. Cheese Wall and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its knobbly egg outline and the places of its three points on top, the glowing jagged seams across its front and the small crater it sits in, and change the rest as described. The shell is a pitted iron-black asteroid in the shape of an egg, glowing orange at the bottom from its fall, frosty with stardust on the other side. The three points on top are three shards of blue space crystal bent back by the speed. The glowing seams burn white and plasma blue, as if a piece of sun was trapped in it, the brightest point. The crater is real, large, steaming, with a wave of earth at the edge, stopped exactly in front of a nest with one other, small, green, completely ordinary egg. Three tiny dinosaurs stand at the edge: one with an umbrella, one with a cardboard sign, THE END, and one who is crossing out THE END and writing A VISITOR. Small moons circle it. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong plasma blue and orange rim light, black navy background.

*Animation and VFX:* The umbrella dinosaur knocks. From inside: knock knock. It makes notes. The ordinary egg next door hatches: a chick, it sits down on the asteroid, warm. Hatch: a countdown, everybody ducks, it breaks open very gently, and out comes the baby with both hands in the air: nobody hurt?

**Baby**
> Redesign the baby rock beast in image 1. Keep its round body without a neck, big round belly, long arms with big fists on the floor, two short legs, three small points on its back and a lower jaw that sticks out with two tiny hooks, and change the rest as described. Cute and funny. The baby is a round black asteroid with craters like dimples and a tail of small flames on its bottom that it cannot turn off. It floats, legs drawn up, because it has been told not to touch the Earth, and it is holding its breath for it. Huge eyes with tiny galaxies, blue space dust like freckles, two tiny hooks on the lip. The three points on its back are three little rocket fins made of crystal. On its head sits a very small green dinosaur with a motorbike helmet, reins in its hand, eyes shut. On its belly a big round sticker, put on by the dinosaurs: MISSED, with a smiley. It is reaching down with one toe, terribly slowly, because the grass looks so soft. The burning blue-white flame behind it is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong plasma blue and orange rim light, black navy background.

*Animation and VFX:* The toe touches the grass. Nothing happens. It touches it with the whole foot. It is so happy that it jumps up. High. Higher. Very high. The small dinosaur looks at the player and does up its strap.

**Grown**
> Redesign the young rock beast in image 1. Keep its gorilla build with long arms and heavy fists, flat broad head low between the shoulders, lower jaw with two hooks, one row of thick columns from forehead to tail and its heavy tail, and change the rest as described. Cocky and dangerous. It is late, and it is fast. A gorilla of black meteor iron in mid-fall, fist first, the air in front of it burning in a white and orange shield, plasma blue at the edges. The surface is melted and rippled like thumbprints in clay, veins of white star metal. The crest is a row of space crystals like shark fins, bent back by the speed, trailing blue fire for a hundred metres. The anvil head has a nose cone burnt smooth, eyes like two rocket engines, the two hooks glow. Craters on its shoulders, in one of them a small flag, in another a small dinosaur with goggles holding on to its hat, thumb up. The second fist drags a chain of smaller asteroids. Below it the clouds have already opened into a ring, and the floor is bending away in advance. The star fragment in its cracked chest, blue-white, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong plasma blue and orange rim light, black navy background.

*Animation and VFX:* The shadow comes first. A small round shadow at the opponent's feet. It grows. The opponent steps to the left. The shadow steps to the left.

**Apex**
> Redesign the rock beast in image 1 as the key art of a final boss pet. Keep it readable as the same giant with a gorilla build, gigantic shoulders, flat head low between them, hooked lower jaw, a towering crest along its back and a chest that opens like two doors, and change the rest as described. Huge and overwhelming. The sky has a new moon, and it has fists. An asteroid as large as a country has taken the shape of a giant and is bending down over the curve of the Earth, one hand already in the ocean, steam rising to space, the clouds torn open in rings round its fingers. Black iron, whole mountain ranges and craters on its shoulders, glowing rivers of entry fire flowing round it, orange, white, plasma blue. The crest is a field of gigantic space crystals and broken moons that it carries behind it on burning tails like a cloak of meteors across the entire starry sky. The anvil face, scarred by a billion years, comes quite close: two eyes like suns behind smoke, the great hooks like headlands, and an expression of terrible shyness. The gates of its chest have cracked open, and inside burns the star that threw it, white and blue, the brightest point. On the last hilltop on Earth, quite tiny against it, stands one small green dinosaur, holds out its arms, and is not afraid at all. Low camera looking up, three-quarter view, whole body, fists and crest in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong plasma blue and orange rim light, black navy background.

*Animation and VFX:* Everything is on fire and silent. The gigantic fingertip comes down out of the sky, slowly, as large as the horizon, and stops at the small dinosaur's nose. Boop. The shock wave of that goes round the Earth twice, and the enemy was standing on the way.


### 9.9 Prismatic (Energy Soda)
**A fireworks factory with hiccups. The insurance has moved to another country.**

**Colours:** night card black #15131C, then red #FF2D45, orange #FF8A1C, yellow #FFE22E, green #25E070, blue #2A8CFF, violet #A03BFF.

**Everyday moves:** Idle: a fuse on it is burning; it blows it out; another one is burning. Walk: a banger under every step, it jumps each time. Run: a Catherine wheel. Eat: puts it in a rocket first; oooh; aaah; eats what comes down.

**Moment it gains the mutation (30 frames):** A sparkler is put into its crest, fizz, how pretty (1-12), the spark hops on to the next column, the next one, it turns round to see it, and so does the spark (13-18), it says one very small word, and then it is new year, all of it, at the same time (19-30).

**Its powers:** Lava Lob becomes a round black bomb with a smile and a fuse. It bursts into the word BANG in six colours, and then bursts properly. Sugar Rush and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its knobbly egg outline and the places of its three points on top, the glowing jagged seams across its front and the small crater it sits in, and change the rest as described. The shell is a fat round firework shell wrapped in shiny striped paper in all six colours, with stars, gold edges and a big bow. The three points on top are three fuses, crackling with white sparks, the shortest one is very short, and a tiny fire-mouse in a silver suit is running up with a bucket, and the bucket is full of confetti. The glowing seams have burst and shoot out fountains of coloured sparks, white in the middle, the brightest point. The crater is a cardboard box of fireworks: rockets, wheels, one single, suspiciously big one with a tarpaulin over it. A sign: NO SMOKING, slightly burnt. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The fuse burns down, down, everybody ducks, pffft: a small paper flag comes out. Everybody gets up. BANG. Hatch: whistle, the egg rises straight up, a dot, silence, and then the whole sky is the baby's face, and the baby itself comes down after it on a tiny parachute.

**Baby**
> Redesign the baby rock beast in image 1. Keep its round body without a neck, big round belly, long arms with big fists on the floor, two short legs, three small points on its back and a lower jaw that sticks out with two tiny hooks, and change the rest as described. Cute and funny. The baby is a small round firework that is not allowed near candles. Body of shiny black card with rainbow stars, a belly like a glass ball in which coloured sparks chase one another, paper frills round wrists and ankles. The three points on its back are three little rockets, the left one has already been lit. It has not noticed. It is holding a sparkler in each fist and is writing its name in the air with light, spelt wrong, eyes like two exploding stars, tongue between its two hooks, the happiest creature in the world. Its cheeks are getting fat. Beside it a small fire-mouse in a silver suit with a visor holds a fire extinguisher, has seen everything already, and pulls down the visor. The white burst of the sparklers is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Hic. The left rocket goes off, takes the middle one with it, and the baby. A big coloured heart in the sky, slightly crooked. Somewhere up there: again!

**Grown**
> Redesign the young rock beast in image 1. Keep its gorilla build with long arms and heavy fists, flat broad head low between the shoulders, lower jaw with two hooks, one row of thick columns from forehead to tail and its heavy tail, and change the rest as described. Cocky and dangerous. All fuses lit. A gorilla of black card armour and mirror foil, wrapped in belts full of rockets, with stripes and stars in six burning colours, and every joint sprays sparks. The crest from forehead to tail is a battery of mortar tubes, thick as oil drums, each a different colour, firing one after another from back to front, trails of light in red, orange, yellow, green, blue, violet standing in the air like a peacock's tail. The fists are two giant Catherine wheels at full speed, wheels of white and coloured fire that burn circles into the darkness. The anvil head has a grin like a string of bangers, one of them missing, eyes like sparklers, scorched eyebrows. Smoke in every colour. Fire-mice in silver suits run over its shoulders with torches and are part of the problem. The white-hot ball in its chest behind cracked foil is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* It lights the last fuse with its own thumb, folds its arms, turns its back on the enemy, and walks toward us, slowly, coolly, without looking round. Behind it everything explodes. It is on fire at the back. It does not know.

**Apex**
> Redesign the rock beast in image 1 as the key art of a final boss pet. Keep it readable as the same giant with a gorilla build, gigantic shoulders, flat head low between them, hooked lower jaw, a towering crest along its back and a chest that opens like two doors, and change the rest as described. Huge and overwhelming. Midnight, new year, everywhere at once, and this is where it comes from. A titan of black foil and paper dragons, as high as the sky is dark, stands in a sea of coloured smoke, arms wide open, and the whole heavens burst out of its back: a crest of a thousand rockets, mortars and roaring fountains that opens above it into gigantic chrysanthemums of light, sphere over sphere, red, orange, yellow, green, blue, violet, every pure colour, sharp against the black, falling down round it in glowing willows down to the horizon, and reflected in the still water below, all of it, twice. Paper dragons with burning whiskers wind through it. Its shoulders are two factories with chimneys that shoot stars. The anvil face laughs, golden sparks running from the great hooks, two eyes like Catherine wheels turning in opposite directions. In its chest the gates have blown off, and there sits the great one, the one they never dared to light, a white star about to burst, the brightest point, with a fuse one centimetre long. A thousand tiny fire-mice in silver suits hold hands. Low camera looking up, three-quarter view, whole body, fists and crest in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The smoke drifts off. Dark. One last little spark climbs up, all alone, wobbling, higher, higher, and goes out. Oh. Silence. It holds its breath. Its cheeks get fat. The mice pull down their visors, all of them. HIC.


### 9.10 Celestial (Dragon Fruit)
**Somebody has to hold up the sky. It does it with one hand, so that it can wave with the other.**

**Colours:** marble white #F7F2EA, heaven gold #FFCF5C, sky blue #7FC4FF, dawn rose #F7A8B8.

**Everyday moves:** Idle: changes hands; the sky dips a little; it lifts it up again. Walk: very straight, like someone with a full tray. Run: it does not run; think what would happen. Eat: asks us to hold the sky for a moment; we cannot; it eats fast.

**Moment it gains the mutation (30 frames):** A piece of blue breaks off the sky and falls (1-12), it catches it with one hand, looks at it, looks up at the hole, stands on tiptoe, cannot reach (13-18), it turns to white marble and grows, grows, clicks the piece in, and the sky says thank you with one golden ray, just for it (19-30).

**Its powers:** Lava Lob becomes a small white cloud, thrown with a smile. Clouds weigh five hundred tonnes; most people do not know that. Dragon Breath and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its knobbly egg outline and the places of its three points on top, the glowing jagged seams across its front and the small crater it sits in, and change the rest as described. The shell is polished white marble with golden veins like fine lightning, on it a relief: a very small person carrying a very large ball, and it is laughing. The three points on top are three small white columns, and on them rests a small round piece of real sky, blue, with one cloud and a swallow. The glowing seams are filled with liquid gold, shining, with warm light pouring out of the widest, the brightest point. The crater is a soft hollow in a cloud with a golden edge. A tiny builder angel with a trowel, a paper hat and dusty wings is mending a crack in the sky with a plaster. A golden label hangs on the egg: THIS WAY UP. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, dusk blue background.

*Animation and VFX:* The piece of sky slips a bit. The egg tilts, balances it out, phew. The swallow has not noticed anything. The angel wipes its forehead. Hatch: the little columns lift up, underneath are two hands, and the baby pushes itself out of the egg with the sky on its palms, legs shaking.

**Baby**
> Redesign the baby rock beast in image 1. Keep its round body without a neck, big round belly, long arms with big fists on the floor, two short legs, three small points on its back and a lower jaw that sticks out with two tiny hooks, and change the rest as described. Cute and funny. The baby has got a piece of sky to practise with. It is made of round white marble with golden veins and pink cheeks, and it is holding up over its head, with both shaking arms, one small, blue, puffy square of sky with a sun in it as large as an orange, the brightest point. It is raining out of the little sky, only on it, and it is pretending not to mind. A golden weightlifter's belt, a sweatband, a laurel wreath that has slipped. The three points on its back are three small golden wings, and all of them are helping, in different directions. On the edge of the sky sits a tiny builder angel, legs dangling, eating a sandwich, which makes it exactly one sandwich too heavy. Cheeks fat, eyes round: please not now. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, dusk blue background.

*Animation and VFX:* Hic. The little sky jumps up, the sun falls out, it catches it with its mouth. It glows through its cheeks. It looks left, right, and spits it out again, quite clean.

**Grown**
> Redesign the young rock beast in image 1. Keep its gorilla build with long arms and heavy fists, flat broad head low between the shoulders, lower jaw with two hooks, one row of thick columns from forehead to tail and its heavy tail, and change the rest as described. Cocky and dangerous. It lifts what others pray to. A gorilla of white marble, chiselled muscles, cracks mended with gold, each one from a day when it was heavy. On one raised hand it balances a gigantic disc of blue sky with thunderclouds, eagles and a golden sun chariot, turning like a pizza on a finger. The other fist, wrapped in golden bands, is pulled back to strike, and a ring of white cloud bursts round it. The crest is a row of marble columns, from small to mighty, golden capitals, burning with holy white fire, and pieces of an old temple between them. The anvil head wears a golden band, brows like a cliff, a boxer's nose of marble, a smile between two golden hooks. A white and gold cloth flies round its hips. The step it stands on has broken under the weight. The golden sun in its chest behind the cracked marble is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, dusk blue background.

*Animation and VFX:* It throws the sky up. It has time now. A left, a right, one more left, it dusts off its hands, looks up, takes one step to the side, holds up one finger, and catches it.

**Apex**
> Redesign the rock beast in image 1 as the key art of a final boss pet. Keep it readable as the same giant with a gorilla build, gigantic shoulders, flat head low between them, hooked lower jaw, a towering crest along its back and a chest that opens like two doors, and change the rest as described. Huge and overwhelming. Look up. That is its hand. A titan of white marble and gold stands at the edge of the world, up to its knees in clouds, and on its shoulders and its raised arm rests the whole of heaven: a gigantic turning dome of deep blue with golden circles, stars, moon, storms, sunrise on one side and night on the other, held up by a single open palm. Its crest is a row of the greatest columns there ever were, white, golden, each as high as a mountain, on which temples, hanging gardens and staircases stand, with waterfalls of light falling between them. Muscles like mountain ranges, golden seams running through them like rivers at sunrise. The anvil face, calm, friendly, a little tired, with swallows nesting in its brows and golden hooks. In its chest the two gates of heaven stand open, bright, a warm golden sun inside, the brightest point, tiny angels go in and out with ladders and buckets of blue paint. And its other hand, gigantic, is waving to somebody quite small, far below. To us. Low camera looking up, three-quarter view, whole body, fists and crest in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, dusk blue background.

*Animation and VFX:* A crack runs across the sky. Everything holds its breath. It gives the enemy a sorry look, says: could you hold this for a second? And lets go.


## 10. Build notes
- **Order:** normal Egg, Baby, Grown, Apex first, then mutations. No image, no model: I need your picture of each one before I build it.
- **Check the shape first:** gorilla build, no neck, hooked lower jaw, crystal columns instead of plates. If the black outline alone could be Godzilla, the picture is not finished.
- **Model:** 3D shape from your `_Clean` image, cleaned in Blender to the triangle limits in section 2, painted texture plus a glow map for lava cracks, crystals, belly and chest. Mutation pieces count toward the limit.
- **Crest:** each column is a simple six-sided shape of 20 to 40 triangles, solid, not see-through; the depth is painted. Baby 3, Grown 9, Apex about 24. The columns stay hard: HeadBone, SpineBone or TailBone only, weight 1.
- **The fuse:** the light that runs from tail to head needs the crest in 4 to 6 separate mesh parts, whose `Neon` or glow is switched on one after another by script.
- **Chest doors:** two separate meshes with a hinge moved by script, no bones. Behind them a shallow bowl with painted violet crystals is enough; no real cave.
- **Hard parts:** give each rock plate, forearm and fist to one bone only, so stone never bends. Shoulders, elbows, hips and knees are round rocks that sit half inside the next one.
- **Fists on the floor:** the walk uses the arms like front legs. Build the arms long enough (hand reaches the ankle when it stands), and check in Studio that the fists do not sink into slopes.
- **Rig:** `Master_Biped` does not exist yet. It is built once with 004 or 007, whichever model comes first, and then used by both.
- **Effect size:** Egg shows the core only, Baby one funny accident, Grown one floor or crest effect, Apex everything. Lower the particles on phones.
- **Bright light:** keep full-screen white under a quarter of a second and never flash quickly several times in a row, above all with the Prismatic fireworks; it can be dangerous for some players.
- **Timing:** about half a second of wind-up, brightest in the first quarter, quick fade. The largest flash belongs to evolution, gaining a mutation and the ultimate.
- **Not tested yet:** no image, model or animation has been made from this file. The hiccup, the running fuse and the chest doors are ideas that have to be built. Only the effects in section 11 are built.

## 11. Built VFX for every interaction
These effects exist: 101 for this creature, plus 40 for its 10 mutations. They are in `assets/vfx/creatures/CreatureVfx.rbxm`, and a picture of each is in [vfx/007_VFX.jpg](vfx/007_VFX.jpg) (mutations: [Mutations_VFX.jpg](../_SHARED/Mutations_VFX.jpg)).
17 are made for this creature alone; change them in `LineRecipes.luau`. Names with ^ are shared by Magma creatures and names with * by all creatures, in this creature's colours and shapes; change them in `Recipes.luau`. Shared foods and combos also play this creature's own twist on top. Then run `lune run BuildCreatureVfx`.
Not done yet: the game does not play them (a separate step), nobody has looked at them in Roblox Studio, and the pictures in `sprites/` need uploading, with their ids in `Sprites.luau`.

**Egg**

| Effect | What the player sees |
|---|---|
| EggAura | hot seams pulse, embers climb |
| EggWobble | a seam bursts and spits fire |
| EggTouch * | a soft ring and a few burning rocks answer the hand |
| EggHatch | the seams heat to white, it cracks like a geode |

**Everyday**

| Effect | What the player sees |
|---|---|
| Idle | embers rise from its back |
| Walk * | its own print glows and fades under each step, burning rocks jump up |
| Run | burning footprints and flying stones |
| Jump * | a ring stays where it left the ground |
| Land * | dust ring and a small bounce of burning rocks |
| Happy | it stomps, small volcanoes puff round it |
| Bored * | it blows out a few burning rocks and watches them |
| EatBite * | burning rocks chip off at each bite |

**Growing**

| Effect | What the player sees |
|---|---|
| GainXp * | a few burning rocks fly into its chest |
| LevelUp * | its sign opens on the floor, burning rocks lift it in a pillar of light |
| EvolveBaby | it stomps out and hiccups one big ember |
| EvolveGrown | its spines ignite one after another |
| EvolveApex | a meteor hits it head on; the smoke clears and it stands there, twice the size |
| ApexAura | lava cracks glow under it, burning rocks circle |
| LearnPower * | burning rocks fly into its head and light up |
| GainMutation * | it goes dark, then bursts out in its new colours |
| EmpoweredGlow * | a bright outline of light and slow gold sparks that stay on |
| FavouriteFood * | hearts burst out with its burning rocks |
| RefuseFood * | a grey puff; the food bounces off |

**Player and base**

| Effect | What the player sees |
|---|---|
| Petted * | hearts float up |
| Placed * | its sign lights up on the floor under it |
| PickedUp * | a short trail of burning rocks from the floor |
| GiveMoney * | coins jump out of it |
| Stolen * | a red alarm ring and sweat drops |
| Saved * | a shield flashes, then hearts |
| Sold * | it turns into light and coins |
| Fused * | light is drawn in, a pause, then a huge flash |

**Swallowing a food**

| Effect | What the player sees |
|---|---|
| FoodBreadCrumb * | golden crumbs hop round its head; its back seams flare up |
| FoodTaco * | a glowing taco shell snaps shut round it and rings; its back seams flare up |
| FoodBanana * | it skids, a yellow streak under its feet; its back seams flare up |
| FoodNoodles * | a noodle whirl winds round it; its back seams flare up |
| FoodIceCream * | brain freeze: ice snaps shut on its head and pops off; its back seams flare up |
| FoodHotSauce * | it turns red and fire shoots from its mouth; its back seams flare up |
| FoodSushi * | two clean cuts cross in the air; its back seams flare up |
| FoodPizza * | melted cheese drips and sets into a golden plate; its back seams flare up |
| FoodEnergySoda * | fizz, lightning, and it shakes into a blur; its back seams flare up |
| FoodDragonFruit * | it burps a curl of pink fire; its back seams flare up |
| FoodLuckyTaco * | four-leaf clovers spin round it; its back seams flare up |

**Finding a combo**

| Effect | What the player sees |
|---|---|
| ComboMix * | the foods circle its head and are crushed together; small meteors come down round it |
| ComboStreetFeast * | a night market lights up, plates land in a ring; small meteors come down round it |
| ComboSweetSlip * | a frozen banana slide carries it round; small meteors come down round it |
| ComboSnackBox * | a box of light bursts open full of snacks; small meteors come down round it |
| ComboSpicyTaco * | a burning taco races round it; small meteors come down round it |
| ComboFireRoll * | it curls into a black and red wheel of fire; small meteors come down round it |
| ComboPartyNight * | coloured spots, notes and confetti on the beat; small meteors come down round it |
| ComboTropicalInferno * | a volcano with palms erupts under it; small meteors come down round it |

**Own battle powers**

| Effect | What the player sees |
|---|---|
| PowerBasic | a stone fist, a burst of embers |
| PowerFirst ^ | Lava Lob: a glowing lump lands and splashes fire |
| PowerSecond ^ | Melt: the floor turns to lava under the foe |
| UltimateCharge | its crest burns white, the sky turns red |
| UltimateStrike | it calls the meteor down again, on the foe |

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
| Enter | it drops in on fire and the floor breaks |
| Windup * | light gathers in its chest: the cue to dodge |
| Charging * | rising rings and sparks while it charges |
| DashIn * | speed lines and a ring behind it |
| DashAway * | a puff and a line of burning rocks where it was |
| DodgeStep * | a quick side streak |
| PerfectDodge * | time seems to stop: a bright ring and a clear flash |
| Counter * | it turns the blow round and throws it back as burning rocks |
| Hurt * | a hit star and flying bits |
| StrongHit * | a big gold hit star, cracks in the floor, flying burning rocks |
| WeakHit * | a small dull puff |
| Blocked * | a shield plate lights where it was hit |
| Clash * | two lights push against each other, sparks everywhere |
| SwapOut * | it turns into light and shoots up |
| SwapIn * | light falls down and it stands in it |
| KnockedOut | it cools to black stone, one seam still glows |
| Win | it erupts: a fountain of fire and crystal |
| Lose * | a small grey rain cloud |

**Status effects**

| Effect | What the player sees |
|---|---|
| StatusBurn * | flames sit on its back, smoke above |
| StatusStun * | burning rocks circle its head |
| StatusShield | a wall of crystal grows round it |
| ShieldBreak * | the shield cracks and falls as burning rocks |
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
