# 026 Thunderroc: complete creature file

Epic, Electric. A bird as large as a thunderstorm. It would so like to have a hug. Nobody dares to: bzzt.
Egg: Stormcell. Baby: Sparkchick. Grown: Galehawk. Apex: Thunderroc.
There is no reference picture of this one in the project folder; the looks here come from docs/DESIGN_BOOK.md. If you have a picture and it differs, the picture wins.

**Contents:** 1 Skeleton, 2 Stages, 3 Everyday animations, 4 Evolution, 5 Powers, 6 Food, combos and status effects, 7 How to make the images, 8 Normal look, 9 Its 10 mutations at all 4 stages, 10 Build notes, 11 Built VFX. The names of all its pictures, models and clips are in [RESOURCES.md](RESOURCES.md).

## 1. Skeleton
**Creature: `Master_Flyer`, the same locked 18 bones as 002, 010, 011, 015 and 020. No new bones.** This time it is a real bird, with wings that beat and legs that grab.

```
RootBone                 whole body: soars, dives, barrel roll
└ HipBone                back half of the body
  ├ SpineBone            chest, storm core, holder of the drum ring
  │ ├ HeadBone           face, crest of bolts
  │ │ └ JawBone          lower half of the beak
  │ ├ LeftWing1     └ LeftWing2       left wing: inner half, tip with bolt feathers
  │ └ RightWing1    └ RightWing2      right wing: inner half, tip with bolt feathers
  ├ LeftArm         └ LeftHand        left drumstick: a long shoulder feather, knob at the end
  ├ RightArm        └ RightHand       right drumstick: a long shoulder feather, knob at the end
  ├ LeftLeg         └ LeftFoot        left leg, talon
  ├ RightLeg        └ RightFoot       right leg, talon
  └ TailBone                          tail fan
```

| Stage | Bones it really uses |
|---|---|
| Baby | Root, Hip, Spine, Head, Jaw, all wing bones, both legs and feet, Tail; no shoulder feathers yet, so Arm and Hand move nothing |
| Grown | all 18; the shoulder feathers are short and stream backward |
| Apex | all 18; the two long shoulder feathers beat the drums, the drum ring is a separate mesh behind SpineBone |

**It would like a hug, its signature joke:** it has got the largest wings in the world and the softest tummy, and nobody has ever cuddled it for longer than a tenth of a second. Bzzt. Everybody who comes near it gets hair like a dandelion. It has practised with trees. The trees are now charcoal. It gives wonderful hugs, from ten metres away, with its wings wide open, and looks at us, and waits.
**Fluffed up, its signature cue:** before each attack all its feathers stand on end at once: PLOFF. It is suddenly twice as large and looks like a powder puff. That takes half a second. That is the player's cue to dodge: when it goes fluffy, run, although one would like to stroke it.
**Everybody's hair stands up:** near it, hair, whiskers, grass and carpets stand up straight. One can tell from the hedgehog whether it is at home.
**Do not mix up with 013:** the tiger's roar comes too late. This one beats its own thunder on the drums, exactly in time. It is proud of that.
**Egg: `Master_Egg`:** RootBone (cloud, floor) and ShellBone (shell). The small lightning on the shell is a glowing mark.
**Attachments:** GroundAttachment, ChestAttachment (storm core and aura), MouthAttachment, LeftHandAttachment and RightHandAttachment (the knobs of the two drumstick feathers). The egg has Ground and Chest only.
**Mutation parts never add bones.** Crests, hats and masks follow HeadBone, collars SpineBone, wing pieces Wing1 and Wing2, shoes the Foot bones, tail pieces TailBone, sticks the Hand bones. The ring behind it is a separate mesh turned by script.

## 2. Stages
| Stage | Model | Levels | Height | Shape | Character | Triangles |
|---|---|---|---|---|---|---|
| 1 Egg, Stormcell | Egg | before hatching | 3 | grey-blue egg like a storm cloud, a yellow bolt across it, a collar of cloud | rumbles when one says no to it | under 1,500 |
| 2 Baby, Sparkchick | Stage1 | 1-4 | 2 | ball of fluff on two orange feet, a crest like a small bolt | wants to be carried; carries itself | under 4,500 |
| 3 Grown, Galehawk | Stage2 | 5-8 | 3.5, wingspan 7 | slim bird of prey, wing tips like bolts, long swept-back crest | fast, bold, looks round to see if we saw | under 4,500 |
| 4 Apex, Thunderroc | Stage3 | 9-10 | 6, wingspan 11 | gigantic roc, jagged wings, a ring of eight thunder drums behind its back | the storm itself; has a cushion for cuddling | up to about 10,000 |

Heights are in studs and are my suggestion.
**Normal colours:** storm blue #5C8CFF, cloud white #E6F0FF, bolt yellow #FFE23A, thunder grey #39415F, beak orange #FF9B3D.
**Epic rule kept:** as with 006, 007 and 025, one huge crest, here the jagged wings together with the ring of drums, and it gets the budget of glow and movement. The body stays round, soft and calm in blue and white. The wild effects belong to the mutations.

## 3. Everyday animations (30 frames per second)
Large, slow wing beats, in between them small, quick, jerky bird looks. After each landing a tiny spark: zip.

| Clip | Frames | Bones that carry it | Baby | Grown | Apex | Effect |
|---|---|---|---|---|---|---|
| Idle | 60 loop | head jerks, feathers breathe | sits down on something, bzzt, gets up again | combs its crest, it stands up again | opens one wing a bit, so that somebody could come in under it | static between its feathers |
| Walk | 30 loop | legs, head nods | hops, zip, hops, zip | struts like in new shoes | each step a drumbeat, quite quiet, on tiptoe | its own print glows and fades, bolts jump up |
| Run | 20 loop | two wing beats, body long | runs with its wings up, takes off for one metre, is astonished | lies flat, wings back, zigzag | one beat, then it glides | thunder arrives after it |
| Happy | 45 loop | Root turns once lengthwise | falls over backward, kicks its feet | a barrel roll in a ring of arcs | drums a solo | a barrel roll in a ring of arcs |
| Eat | 50 | Jaw 1-38, throws it up and catches it, swallow 39-50 | the food is toasted when it has touched it | catches it in flight | holds it between two feathers for a moment: warm, please | the food's own effect at frame 39 |
| Egg idle | 40 loop | ShellBone trembles | | | | a storm the size of an egg |
| Egg wobble | 24 | ShellBone | | | | rumble, flash |
| Egg hatch | 30, `TriggerVFX` at 18 | ShellBone | | | | rumble, flash, split |

**Battle clips (24 frames each):** in each of them it fluffs up at frame 1, PLOFF, and is smooth again at frame 6.

| Clip | Motion | Marker |
|---|---|---|
| Ability_Free | fluffy 1-6, both talons forward 7-9, grabs the foe's hat, a shock 10, the hat stands up on its own 11-24 | `TriggerVFX` at 7 |
| Ability_Melee | fluffy 1-6, turns lengthwise, the wing tip hits like a wet towel 7-11, zip; it pats him on the back, zip 12-24 | at 8 |
| Ability_Ranged | fluffy 1-6, leans back 7-9, beak open, one jagged bolt 10-14, closes its beak, a last tiny spark comes out: hic 15-24 | at 10 |
| Ability_AoE | fluffy 1-6, wings up as high as they will go 7, claps them together once 8, lightning falls round it 9-16, it holds its ears shut 17-24 | at 8 |

## 4. Evolution
| Change | Animation | Effect |
|---|---|---|
| Egg to Baby (60 frames) | rumble; the shell gets dark; a tiny flash behind it, one sees a chick with its mouth open 1-14; rumble; flash, now it is waving 15-29; swap at 30: crack, a bolt right down the middle; something wet and thin is standing there, not at all nice 31-40; it touches its own nose with its wing, zzzip 41; PLOFF 42; a ball of fluff, twice as large, with round eyes: again! 43-60 | it zaps itself and fluffs up |
| Baby to Grown (75) | it sees a cloud; it runs, flaps, jumps in head first, only its feet are looking out 1-20; the cloud flashes, rumbles, coughs 21-29; swap at 30; it whirls round itself, the feet get longer, talons 31-46; at the other side it comes out, a barrel roll, slim, wing tips like bolts 47-62; the cloud is quite small now and is steaming 63-75 | it rolls through a cloud and comes out charged |
| Grown to Apex (90) | it sits on the highest point and calls; from all sides the clouds come, slowly, curious 1-20; it gets dark 21-29; swap at 30, one thunderclap; for one flash one sees that the wings go from one edge of the storm to the other 31-48; eight clouds get round and firm, line up behind it in a circle: drums 49-66; two feathers drop into its grip; doom; doom; doom doom doom 67-82; it opens its wings: would anybody like to? 83-90 | one thunderclap, and the wings are as wide as the storm |

A mutation keeps these moves and swaps in its own material, colours and gain effect.

## 5. Powers
| Power | Stats | Clip | What happens |
|---|---|---|---|
| Bonk (basic) | 30, no cooldown | Ability_Free | a talon strike with a shock; the foe says a word that he did not know |
| Zap (element 1) | 90, 7 s | Ability_Ranged | one jagged bolt, straight through; behind the foe a lamp goes on, and a radio (`Torrent_Beam`) |
| Shock (element 2, level 5) | 80 and stun, 15 s | Ability_AoE | lightning falls from the sky and holds the foe; one sees him flicker: foe, white outline with hat, foe (`Pillar_Nova`) |
| Food and combo powers | from the food | Free, Melee, Ranged or AoE | use its colours #5C8CFF and #FFE23A, or its mutation's |
| Ultimate move | clip only, no power uses it yet | Ability_Ultimate 36f | it beats the drums of the sky, one after another, all eight 1-16; PLOFF, as large as the sky 17-20; it dives with the whole storm on its back 21-26, impact, quiet 27-29; everything round it stands on end, trees, cats, the foe 30-32; it takes the chance and hugs him; bzzzzt 33-36 |

Strong against Water and Metal. Weak to Earth and Cosmic. Golden Hour helps it, a Snowstorm hurts it.

## 6. Food, combos and status effects
It is Epic, so it eats the ten Common and Rare foods. **Legendary food is locked for it (your decision, 2026-12-29)**, and with it Genesis, Supernova, Eclipse, Nebula, Singularity and the combos Cosmic Diner, Starfall and Big Bang.

**What it does with each food. The effect fires on the swallow, frame 39 of Eat.** The built effect is the shared food effect, and its crest crackles; the last column also says what its hairdo looks like afterwards.

| # | Food | Power | Eating animation | Swallow, body and hairdo |
|---|---|---|---|---|
| 1 | Bread Crumb | Crumb Toss | pecks; it is toast now | golden crumbs hop round its head and stick to it; hairdo: with crumbs, permanently |
| 2 | Taco | Shell Up | cracks it open like a nut | a glowing taco shell snaps shut round it and rings; hairdo: side parting |
| 3 | Banana | Slip Kick | peels it with one claw, goes about it very politely | skids on its tummy like a penguin, leaves a trail of sparks; hairdo: a quiff like a banana |
| 4 | Noodles | Slurp | takes them for worms | a noodle whirl winds round it, every noodle stands on end; hairdo: curls |
| 5 | Ice Cream | Frost Jab | cannot feel its beak | small ice bolts grow on its wing tips; hairdo: a cornet, the wrong way up |
| 6 | Hot Sauce | Pepper Burst | takes a drop, all its feathers go red one by one, from the bottom up | fire shoots out, it flies one lap backward; hairdo: smoking |
| 7 | Sushi | Blade Roll | throws it up, two flashes, lands sliced | two clean cuts cross in the air; hairdo: a severe fringe |
| 8 | Pizza | Cheese Wall | the cheese pulls threads up to the clouds | cheese sets into a golden plate; hairdo: melted cheese, it is quite pleased with it |
| 9 | Energy Soda | Sugar Rush | touches the can: it is empty, it had drunk it with its foot | all eight drums at once; hairdo: out of the picture |
| 10 | Dragon Fruit | Dragon Breath | looks at the spikes; looks at its own | a pink bolt of fire; hairdo: a mohican in pink |

Lucky Taco (from the pack, no power): for a whole day it has got no charge. It walks up to everybody. It stays with each of them for a very long time.

**Combo unlock (45 frames): the foods circle its head 1-14, it claps its wings over them, dark, at 15; flashes inside, one sees them as shadows, they are dancing 16-30; PLOFF 31-33; the wings fly open and the effect comes out, thunder applauds 34-45.**

| Combo | Foods | What it does | Effect |
|---|---|---|---|
| Street Feast | Taco, Noodles | is the power supply for the stall | a night market lights up, plates land in a ring |
| Sweet Slip | Banana, Ice Cream | slides on its tummy, wings out, calls: wheee | a frozen banana slide carries it round |
| Snack Box | Bread Crumb, Taco, Banana | sits down on it; it hatches out | a box of light bursts open full of snacks |
| Spicy Taco | Taco, Hot Sauce | flies in its slipstream, singed at the front | a burning taco races round it |
| Fire Roll | Hot Sauce, Sushi | barrel rolls through the middle | a black and red wheel of fire |
| Party Night | Pizza, Energy Soda | is on the drums, finally somebody has asked | coloured spots, notes and confetti on the beat |
| Tropical Inferno | Banana, Dragon Fruit | wears a necklace of flowers; they are standing on end | a volcano with palms erupts under it |

**Status effects (animation of the body, then the effect):**

| Status | Body | Effect |
|---|---|---|
| Burn | fans itself, which makes it worse | flames on its back, smoke above |
| Stun | beats the drums in the wrong order | bolts circle its head |
| Shield | pulls a cloud over its head like a blanket | a thunderhead closes round it |
| Heal | somebody has knitted it a plaster out of wool; it is standing on end | plus signs rise in a ring of light |
| Boost | is overcharged, lamps burst in a wide circle | arrows climb round it and its core burns |
| Cleanse | shakes itself, PLOFF, everything flies off | a jolt runs over it and throws the flames off |

## 7. How to make the images
Every prompt is complete: paste one, get one image. Save each picture in `images/` with the name in [RESOURCES.md](RESOURCES.md), for example `026_Stage3_Frozen.png`.
1. **Normal look first (section 8).** These prompts need no reference picture. Start with the Apex, choose the one you love, then attach it as image 1 for the Grown, Baby and Egg and add: "The same creature family as image 1."
2. Fix one thing per message, for example: "Make the ring of drums twice as large. Keep everything else identical."
3. **Feathers like slabs, not like hair.** If there are thousands of thin feathers, write: "Simplify the wings into about twelve large, thick, jagged feathers on each side, like cut-out lightning bolts. Keep everything else identical." Thin feathers cannot be turned into a model.
4. **Do not let it become a phoenix.** 008 is made of fire. If this one gets orange flames, write: "Remove all fire. Use blue-white lightning and storm clouds instead. Keep everything else identical."
5. **Then the mutations (section 9).** Attach your finished normal picture of the same stage as image 1. This keeps it the same creature in all ten.
6. When you love one, paste this in the same chat to get the picture I build from. Its name ends in `_Clean`:

> Show exactly this creature again as a model sheet for a 3D artist: seen straight from the front, standing upright, both wings stretched out flat to the sides and symmetrical, legs apart, tail fan visible between the legs, beak closed. Keep every shape, ornament, colour and surface pattern identical. Show only the solid creature and the ring behind its back, with empty space around it: no other animals, nothing in its claws, no detached pieces, lightning, sparks, clouds, particles, beams or floor effects. Even neutral studio light, plain mid-grey background.

(For an egg, replace the pose words with "upright on a plain floor".) Then ask once more: "Show only the ring from behind its back, seen from the front, plain mid-grey background." It becomes a separate mesh.

## 8. Normal look

**Egg: Stormcell**
> Design a creature egg for a video game, the egg of a thunder bird. A thick egg like a storm cloud that has turned to stone, grey-blue, bulging, darker at the bottom, and right across the front runs a jagged bolt, bright yellow, crackling, the brightest point. It has got a soft collar of white cloud round its foot. It is standing on the roof of a house in a rainy night, next to the chimney, and everything near it is standing on end: the grass in the gutter, a cat on the ridge, who looks like a bottle brush, the washing on the line, straight up. In front of it on the tiles lies a rubber glove. A left one, bright yellow, for washing up, a bit wet still. Her sister has gone down the drain. She has heard somebody rumbling, quite sadly. Everybody who has touched the egg up to now has said: OW. She has only just laid one finger on it. Nothing. She has laid down a second one. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong electric blue and bright yellow rim light, dark storm blue background.

*Animation and VFX:* The rumbling stops. It holds quite still. It has never known that before: that somebody stays. The glove strokes over it once, squeak. The bolt goes pink.

**Baby: Sparkchick**
> Design a baby thunder bird for a video game. Cute and funny. A chick as round as a ball, pale blue, white tummy, so fluffy that it looks like a powder puff, a yellow zigzag crest, orange feet that are much too large, enormous shining eyes. It is standing in the middle of a busy pavement with its stubby wings stretched out as wide as they will go, and has got a cardboard sign hanging round its neck, painted in crayon: FREE HUGS. In front of it there is a queue, quite long, everybody has thought that it was so sweet. At the front end stands somebody who has just had his: a big man with a briefcase, his hair, beard, eyebrows, coat hairs and the fringe of his scarf are all standing straight up, he is smoking a little at the ears, and is smiling as if he had seen something wonderful. All the others in the queue have seen it now, they are taking a step back, every one of them. The yellow rubber glove is sitting on its head like a hat and is waving them on. The spark that is just jumping from the tip of its beak to the man's nose, white and yellow, is the brightest point. Eye-level three-quarter view, whole creature from the crest to the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong electric blue and bright yellow rim light, dark storm blue background.

*Animation and VFX:* Next, please! peeps the chick. Nobody moves. Its wings get a bit lower. Then somebody goes past everybody: a very old lady with a perm. She has been wanting to have a bit more volume for years. She comes every Tuesday now.

**Grown: Galehawk**
> Design a young thunder bird for a video game. Clever and dangerous. A slim bird of prey, storm blue, white at the breast, shoots in a barrel roll through a canyon of black thunderclouds, wings tucked in at an angle, their tips are not feathers any more but yellow bolts, jagged, humming, round its body runs a spiral of blue-white lightning like the stripes on a stick of rock, one arc jumps from cloud to cloud, always there where it has just been. The crest streams behind it like a flash that did not want to stop, the talons are stretched forward, the hooked beak is open, a bold laughing eye is looking directly at us: are you watching? In its beak the next lightning is already being made, white with a yellow rim, dazzling, the brightest point. Far below lies a town, in every street the lamps are going on as it flies over, and all the cats are round. The yellow glove is holding on to one of its toes, she is blown up like a balloon, and is showing five fingers: ten out of ten. Low three-quarter view, dynamic pose in flight, whole body, both wing tips, talons and tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong electric blue and bright yellow rim light, dark storm blue background.

*Animation and VFX:* PLOFF. It is suddenly a gigantic ball of wool with a beak. Oh, says the enemy, how, and has already stretched out a hand. He just wanted to stroke it once. Everybody just wants to stroke it once.

**Apex: Thunderroc**
> Design a great thunder bird for a video game, the key art of a final boss pet. Gigantic, mighty and overwhelming. Out of a tower of clouds over a flat land, in the middle of the night, breaks a bird, so large that its wings reach from one end of the thunderstorm to the other: storm blue, white, each feather as large as a field, thick, jagged like a cut-out bolt, yellow at the edges, crackling. Behind its back turns a ring, as high as the clouds, of eight huge drums, dark hide, golden rims, and two long shoulder feathers with knobs of light are beating them, at each stroke a wave runs through the sky. Its crest stands like a crown of lightning, the beak shines, the talons hold a mountain top. In the middle of its breast, there where it is white and soft like snow, its heart is flashing, white and yellow, dazzling, the brightest point. The eyes are large, round, golden. It has got its wings opened out wide, wider than one would have to for flying. It has been holding them like that for quite a while. Down there on its talon stands a yellow rubber glove, brittle, patched up with bicycle rubber. Low camera looking up, seen almost from the front, both wings fully spread and completely in frame together with the whole ring behind it, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong electric blue and bright yellow rim light, dark storm blue background.

*Animation and VFX:* They are all sitting in their cellars down there. They hear the drums and are afraid. It is only knocking, says the glove, it is terribly polite. But nobody opens. It lowers its wings a little. Then the smallest cellar door creaks. Somebody comes across the field, in red wellington boots, rubber ones, up to her knees, in gloves that are much too large, and leans her whole self against the giant breast. Nothing. No bzzt. It does not dare to breathe. Its feathers stand up, one after another, quite slowly, as far as the horizon: ploff.

## 9. Mutations
The creature gets the mutation from its first serving of the food, or from a lucky roll. It keeps the mutation and the power, and the mutation grows with it. Each one has a shared set of moves, colours and a gain moment, and then its own look and its own animation at every stage.

| # | Mutation | Food | Power from that food | Idea |
|---|---|---|---|---|
| 1 | Overgrown | Bread Crumb | Crumb Toss | A stinging nettle. It only wanted to shake hands. |
| 2 | Gilded | Taco | Shell Up | The golden cockerel on the church tower. It tells everybody which way the wind is blowing. It has never been there itself. |
| 3 | Toxic | Banana | Slip Kick | The highlighter. It was only supposed to mark what is important. It thinks that everything is important. |
| 4 | Ancient | Noodles | Slurp | The great roc from the old stories. It has been sitting on its egg for a thousand years. It is the dome of the observatory. |
| 5 | Frozen | Ice Cream | Frost Jab | They all flew south in October. It only went back quickly to check whether the oven was off. |
| 6 | Mecha | Hot Sauce | Pepper Burst | The alarm clock. Only five more minutes? But of course. It will wait. It is already holding its breath. |
| 7 | Voidtouched | Sushi | Blade Roll | When there is lightning, count. Twenty-one, twenty-two. Then you know how far away it is. Something is counting along. |
| 8 | Cosmic | Pizza | Cheese Wall | The stork. It delivers baby stars. The address was a bit smudged. |
| 9 | Prismatic | Energy Soda | Sugar Rush | A piñata. They have invited it to the birthday party. Everybody is so nice. It wonders what the stick is for. |
| 10 | Celestial | Dragon Fruit | Dragon Breath | Your hands touched for the first time, quite by accident, and it went: zip. That was it. It had been sitting on the lamp all evening, waiting. |

### 9.1 Overgrown (Bread Crumb)
**A stinging nettle. It only wanted to shake hands.**

**Colours:** nettle green #2E8F45, sting lime #CBFF3F, soft violet blossom #B58BD9, hedge brown #6A4B30, butterfly orange #FF9A3C.

**Everyday moves:** Idle: minds its own business. Walk: along the fence; one hears where: ow; ow; ow. Run: after the ball; it has got to it first. Eat: everybody else's jam; there is always some of it on their knees.

**Moment it gains the mutation (30 frames):** It scratches itself; it itches; a small green leaf with teeth comes out of its feathers (1-12); a second one; hundreds; all its down turns to tiny shining needles, each with a lime-green drop at the tip, the wings are leaves now, serrated, as large as doors (13-18); a child comes along in short trousers; it is so pleased; it holds out its wing: good day; ow; oh; I am so sorry; it holds out the other one: let me; ow; its crest droops (19-30).

**Its powers:** Zap becomes one single leaf, brushing past quite lightly, just at the back of the knee. The enemy hops. He is going to be thinking about that until the evening. Crumb Toss and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a thick, slightly bulging egg with one big jagged zigzag mark across the front and a soft collar round its foot, and change the rest as described. The shell is a tight ball of nettle leaves, dark green, serrated edges like little saws, laid over one another like tiles, and all over it stand fine glassy needles, each has got a drop at the tip, lime green, and across the front runs a zigzag crack, glowing lime, the brightest point. It is lying in the corner of a schoolyard behind the shed, there where every ball goes in the end: seven of them are lying round it, a skipping rope, a shoe. Nobody has ever fetched one back. In front of it grows a dock leaf. A broad, soft, dark-red-veined one with a kind face, she always grows there where nettles grow. If somebody comes hopping and crying, she rubs his knee, then it is better. She has been cleaning up behind them for a hundred thousand years, and has never once been cross. She has just seen that there is a new one there, a very small one. She rolls up her sleeves. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* Ow, says somebody inside the egg. It has stung itself. It does not know where. Hatch: the leaves spring open one after another, ow, ow, ow, ow, and in the middle sits the baby and is holding its own foot and has got tears in its eyes. The dock leaf blows on it. It is the first one to thank her.

**Baby**
> Redesign the chick in image 1. Keep it a round, very fluffy chick with stubby wings, a short beak, huge round eyes, two big feet and a zigzag crest standing up on its head, and change the rest as described. Cute and funny. The baby would like to play too. A chubby little chick of green nettle down, each hair a tiny needle with a lime-coloured drop on it, a zigzag crest of three leaves, wings like small serrated hearts. It is playing tag. It is always it. It is running across a meadow in summer, both wings stretched out in front of it, beaming with happiness, and the entire school class is running away from it, screeching, laughing, with short trousers on, they are going at a speed that there has never been in this school, their teacher has a stopwatch, his mouth is open, there have already been four world records. The very fastest are up in the tree. The dock leaf is hopping along behind with a first-aid bag. There is somebody standing there whom it has caught: a big boy, he is hopping, he holds his knee, he is laughing as well, he has got to say it now. The lime-green shine on the tip of its little outstretched wing is the brightest point. Eye-level three-quarter view, whole creature from the crest to the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* Got you, it peeps. Now you are it. It turns round and runs. Nobody runs after it. It stops and looks round. Then the big boy pulls his sleeves down over his hands, takes a run-up: just you wait!

**Grown**
> Redesign the young bird of prey in image 1. Keep it a slim fast bird with a hooked beak, a long swept-back crest, wings whose tips are jagged like zigzags, two strong talons and a fan tail, and change the rest as described. Clever and dangerous. They wanted to mow it down. In sandals. A slim bird of nettle leaves and thorns whooshes across an allotment in the evening, its wings are leaves as large as sails, edges like saws, with every beat a rain of glassy needles sprays off, lime green, humming, whole swarms, and wherever it flies, it shoots up behind it, higher than houses, a wall of green, garden gnomes, lawn mowers, a greenhouse are hanging in it. Lime-coloured lightning jumps from leaf tip to leaf tip, crackling. In front of it fifty gardeners are running in sandals, scythes, trimmers in the air, hop, hop, hop, everybody is holding himself somewhere different. Its beak is an open thorn, ten thousand orange butterflies are bursting out of its breast like a flame, for they grow up on nettles, nobody ever tells you that. In the zigzag on its forehead it is burning, lime white, dazzling, the brightest point. The dock leaf is flying along as a parachute. Low three-quarter view, dynamic pose in flight, whole body, both wing tips, talons and tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* PLOFF. Every needle is standing up. The enemy has remembered what grandfather used to say: you only have to take hold of it quite firmly, then it does not sting. He takes hold of it quite firmly. Grandfather, he says after a while. Grandfather, that is not true.

**Apex**
> Redesign the great bird in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic bird with immense jagged wings of a few thick feathers, a hooked beak, a tall crest, a soft round chest, mighty talons and a ring of eight round discs floating behind its back, and change the rest as described. Huge and overwhelming. It grows where somebody once lived. They always do. One can tell by the nettles that there was a house here. A bird as large as a hill sits in the middle of a wood, green, still, its wings are two whole slopes of leaves, serrated, silver on the undersides, violet blossoms hang down like chains, dew on them, each needle has got a drop, and the moon is in every one of them. The crest is three mighty tall stems. Behind it turns a ring, slowly, of eight old millstones, moss on them, that is what they have left behind here. Its great claws hold a doorstep. No house: only a step, three walls as high as knees, an apple tree gone wild. Nobody has got through here for a hundred years, whoever has tried has got burning hands. It is not being nasty. It is keeping watch. In the middle of its breast, very deep in between the leaves, there where it does not sting at all, a small light is shining, lime white, the brightest point: a tin box, a doll in it, a school exercise book, a name. At the edge sits a dock leaf, large, old, brown at the edge. Low camera looking up, seen almost from the front, both wings fully spread and completely in frame together with the whole ring behind it, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* Somebody is coming, says the leaf. An old woman with a stick is coming through the wood. She has got thin stockings on. She stops. It must have been here somewhere, she says. All the needles stand up. Then it recognises it: the walk, one foot turned in slightly. It was only a little plant when she used to jump over it. It lays its needles down flat, all of them, millions, all in one direction, like fur, that takes it a long time and hurts. She walks along it. She draws her hand over it, quite absent-mindedly. It is like velvet. Oh, she says. The dock leaf has not been needed today for the first time. She has got something in her eye. The enemy is hopping about somewhere: ow.


### 9.2 Gilded (Taco)
**The golden cockerel on the church tower. It tells everybody which way the wind is blowing. It has never been there itself.**

**Colours:** weathercock gold #F7C948, copper patina #58A58F, slate #37405A, bell bronze #A8702E, evening cream #FFEFC9.

**Everyday moves:** Idle: squeaks; north-east. Walk: turns; that is all there is. Run: a gale; it is going round like a top; it is seeing everything, several times. Eat: rain; a bit of sky.

**Moment it gains the mutation (30 frames):** It wants to go to the left; the wind wants to go to the right; it goes to the right (1-12); it goes stiff; gold leaf runs over it, flat as a sheet, polished, a comb with points, a tail like a harp; a rod pushes up under its feet, clang, four letters grow out of it, N, E, S, W (13-18); it is standing up on top, very high; it can see everything; the sea, there at the back; it would only have to; squeak; it turns away again (19-30).

**Its powers:** Zap becomes the lightning that has struck it for four hundred years. It has collected every one. The enemy gets the one from 1788. Shell Up and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a thick, slightly bulging egg with one big jagged zigzag mark across the front and a soft collar round its foot, and change the rest as described. The shell is of beaten gold, thick, dented, green copper at the seams, a big zigzag crack across it, soldered together, and out of the crack it is glowing warm and golden, the brightest point. It is sitting right at the top of a church tower, on the tip, on an iron rod with a ball, the four letters of the winds under it, far below lies a small town in the evening light like a toy, swifts, smoke, bells, fields, a river, and quite far away, as thin as a thread, silver, is the sea. In front of it on the letter S sits a swallow. She is a tiny one, black and blue, a white bib, a travelling bag, sand still in her shoes. She has come eleven thousand kilometres. She comes here every spring, always to this letter. This time somebody is sitting there. She has got to get her breath back first. Then she wants to tell somebody about it. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet blue background.

*Animation and VFX:* What is it like there? asks the egg. Warm, says the swallow. There are elephants there. The rod squeaks; the wind has turned, the egg with it; it has got to ask with its back to her: what is an elephant? Hatch: a gust, a golden clang, the halves of the shell fly off to the north and to the south, the baby is standing there on one leg, flat as a biscuit seen from the front, and gigantic from the side.

**Baby**
> Redesign the chick in image 1. Keep it a round, very fluffy chick with stubby wings, a short beak, huge round eyes, two big feet and a zigzag crest standing up on its head, and change the rest as described. Cute and funny. The baby is giving the weather forecast. It is doing it as well as it can. A chubby little cockerel of gold, a comb that is too big and hangs over one eye, green copper freckles, its feet are screwed tight to an iron rod, it is standing on a chimney. It is squinting, it has stuck out its tongue and is testing the air with it, it has stretched one wing out to the left, the other one to the right, its tail is pointing upward. On the market square below stands the whole town with their heads back, umbrellas in one hand, sun hats in the other, one man is wearing swimming trunks and a scarf, they have been waiting since this morning for what they are supposed to put on. A sailing ship has turned round on the river three times. The swallow is hanging on to its beak with both feet and is flapping like mad in order to turn it to the right side, for she has just come from there. The golden light of the sun on its tummy is the brightest point. Eye-level three-quarter view, whole creature from the crest to the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet blue background.

*Animation and VFX:* Weather! it calls, quite proudly. There will be weather! All of them applaud. It is right. It rains on the left, the sun shines on the right, it snows on the man with the swimming trunks. He had a feeling about that.

**Grown**
> Redesign the young bird of prey in image 1. Keep it a slim fast bird with a hooked beak, a long swept-back crest, wings whose tips are jagged like zigzags, two strong talons and a fan tail, and change the rest as described. Clever and dangerous. Four hundred years long it was screwed on tight. Tonight the storm has loosened the screw. A slim golden cockerel tears off the top of a tower, slates, sparks, the iron rod is still hanging from its talon, its wings are beaten sheets of gold, flat, sharp as scythes, ringing at every beat like a peal of bells, green copper lightning runs along the edges. For the very first time it is flying where it wants to, and the wind has got to go along: it pulls it behind it on a rein, a whole hurricane, with roofs, haystacks, a cow, hats, hundreds of other cockerels have torn themselves free from towers and barns, a golden squadron, flat, whirling, sharp-edged, singing. Bells are flying in between, tolling. The four letters circle round its neck. Its comb takes in every lightning that there is, it stands as a crown of light, white gold, the brightest point. The swallow is flying right in front of its beak, she looks round: this way! Low three-quarter view, dynamic pose in flight, whole body, both wing tips, talons and tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet blue background.

*Animation and VFX:* PLOFF does not work with gold. There is a sound like forty dustbins. The enemy holds up a damp finger to find out where it is coming from. From in front, he says. He is right, one has to give him that.

**Apex**
> Redesign the great bird in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic bird with immense jagged wings of a few thick feathers, a hooked beak, a tall crest, a soft round chest, mighty talons and a ring of eight round discs floating behind its back, and change the rest as described. Huge and overwhelming. It always knew where everything was going. It has pointed it out to everybody: that is the way. A bird of gold, as large as the town that it stands over, sits on the highest tower of the world, its wings are open, immense, flat beaten sheets, dented by four hundred years of hail, green as a lake in the hollows, the evening sun stands in them so that one has to shield one's eyes. The comb is a mountain ridge of gold. Behind it turns a ring of eight bells, bronze, large as houses, they are silent. The claws are holding on to the iron cross-piece, N, E, S, W, one no longer knows whether it is holding them or they are holding it. It is looking to the south, where the sea is, thin as a thread, and it is shining over there. In its breast sits a light like a lamp in a window, golden, warm, the brightest point: that has shown the way home to ships, herdsmen, storks. On the S sits a swallow, she is very old, the travelling bag is empty. This autumn she is not going to fly any more. The others left yesterday. She has not told it. Low camera looking up, seen almost from the front, both wings fully spread and completely in frame together with the whole ring behind it, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet blue background.

*Animation and VFX:* You are late, it says. I am staying here this year, she says, I would like to see what winter is like. It has heard her heart, it is going very fast. It cannot leave, it is screwed on. It has never been able to do anything but turn. Then it turns. Not with the wind: against it. It squeaks so loudly that the bells hum. Its wing comes round, right round, as large as a roof, until it is standing between her and the north, and there it stays, for the whole winter. All the weather in the country is wrong. Tell me, it says, about the elephants. She leans against the gold. It has saved up the sun of the whole day. The enemy has gone out without a coat. It had been pointing to summer.


### 9.3 Toxic (Banana)
**The highlighter. It was only supposed to mark what is important. It thinks that everything is important.**

**Colours:** marker lime #D4FF1F, violet ink #8A34DD, paper white #FAFAF5, pink felt #FF4FA8, cap black #17131D.

**Everyday moves:** Idle: squeaks. Walk: a line, two fingers wide. Run: three pages at once. Eat: the cap; everybody chews the cap.

**Moment it gains the mutation (30 frames):** A book is lying there; nine hundred pages; exam: tomorrow (1-12); it reads the first sentence; that is important; squeak; the second one too; its feathers are turning lime green from the tips up, so bright that it hums, violet fumes, felt feet; its beak goes slanting, broad, soaking wet (13-18); squeak, squeak, SQUEAK; the page is lime, the table is lime, the cat is important; it takes a step back; everything glows; now one cannot find anything any more; perfect (19-30).

**Its powers:** Zap becomes a line, two fingers wide, straight across the enemy. He is important now. He will be coming up in the exam. Slip Kick and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a thick, slightly bulging egg with one big jagged zigzag mark across the front and a soft collar round its foot, and change the rest as described. The shell is of glossy hard plastic, lime green, so bright that one has to blink, a black cap sits on it at a slant, a zigzag line goes round it in violet, and where the cap does not quite close, it is leaking, lime light, dripping, the brightest point, small violet vapours are rising from there and pulling faces. It is lying on a desk at three o'clock in the morning, between towers of books, six cups, a clock, somebody has fallen asleep on page four, his cheek is lime. In front of it on a white sheet of paper stands a full stop. He is tiny, black, round, two legs. He stands at the end. He is always there, in every sentence, and nobody has ever looked at him, or even marked him. They always stop just before. He does an important job, he thinks: otherwise it would all just go on and on. He has never told anybody. He is not that kind. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* Squeak? asks the egg and stretches out a drop toward him. The full stop looks behind him. There is nothing there after him. Hatch: plop, the cap flies into a cup, a jet, a spiral, the entire desk is glowing, and in the middle of it the baby is standing on a clean lime-coloured circle, and it has drawn it carefully round something very small.

**Baby**
> Redesign the chick in image 1. Keep it a round, very fluffy chick with stubby wings, a short beak, huge round eyes, two big feet and a zigzag crest standing up on its head, and change the rest as described. Cute and funny. The baby has done the homework of the whole street. A chubby little chick of felt, soaked through, lime green, violet toes, a black cap as a helmet, it drips and glows. It is standing on a chair in a classroom, behind it is the blackboard: lime. The map of the world: lime. The hamster: lime, he is running in his wheel like a lamp. The headmaster is standing in the doorway, he has got a lime-coloured stripe exactly from his left ear over his nose to his right ear, he had bent down to it. It is holding out the school report book to him, open, all the marks have been highlighted, the bad ones as well, those twice, with an exclamation mark, so beautiful did it find them. The children are sitting there without a sound, they all have sunglasses on. The full stop is sitting on its shoulder and at the end of every line jumps off, plip, and gets back on again. The lime light of the wet tip of its beak, exactly in front of the headmaster's tie, is the brightest point. Eye-level three-quarter view, whole creature from the crest to the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* The headmaster looks in the mirror. He breathes in. It holds its breath. I have been at this school for thirty years, he says very slowly, and nobody has ever. He strokes along the stripe. He leaves it on. He has got it renewed on Fridays.

**Grown**
> Redesign the young bird of prey in image 1. Keep it a slim fast bird with a hooked beak, a long swept-back crest, wings whose tips are jagged like zigzags, two strong talons and a fan tail, and change the rest as described. Clever and dangerous. Please note the following. All of it. Now. A slim bird of glowing lime green shoots through a gigantic library, right through the shelves, pages whirl like a snowstorm, its wings are broad slanting blades of felt, dripping, and what they touch burns lime: words leap off the paper, large, black, with a luminous edge, IMPORTANT, NEVER, BECAUSE, they rush along beside it like a pack of dogs, a sentence as long as a train is winding round pillars, exclamation marks hit the floor like bolts, violet fumes hang under the ceiling with faces. Librarians with torches, fingers on their lips, are being dragged along. Its crest is a black cap, opened wide, the jet from its beak, two fingers wide at the front and as wide as a motorway at the back, cuts through three floors, lime white, dazzling, perfectly straight, the brightest point. The full stop is running along at the very front of it, as fast as he can, for wherever he stops, there it is over. Low three-quarter view, dynamic pose in flight, whole body, both wing tips, talons and tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* PLOFF. The whole of the felt stands on end, it smells like the first day at school. The enemy has drawn up a contract, with small print, very small, grey on grey. It bends down over it. Squeak. Oh, says the enemy. Now one can read it.

**Apex**
> Redesign the great bird in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic bird with immense jagged wings of a few thick feathers, a hooked beak, a tall crest, a soft round chest, mighty talons and a ring of eight round discs floating behind its back, and change the rest as described. Huge and overwhelming. When everything is highlighted, nothing is. It has only just noticed. A bird as large as a night stands over a world that it has marked, from end to end, mountains, cities, faces, everything is glowing in the same lime green, so bright that nobody finds anyone any more, its wings are two mighty slanting surfaces of light, torn at the edges, it is dripping from them more and more slowly. Its breast is felt, matted. The ring behind it is made of eight empty caps, clacking. It is getting paler, at the tips it is already white, dry, it squeaks when it moves. In its beak it has got still one stroke, only one, lime white, trembling, the brightest point. It is looking along the entire world to see what it is for. There were so many large words there. LOVE has already got four layers on. On a white margin that it had overlooked somehow stands a full stop. He is still quite black. He has stood at the end of everything that there has ever been. Low camera looking up, seen almost from the front, both wings fully spread and completely in frame together with the whole ring behind it, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* I have got it now, says the full stop, I can go on standing here, I do not need anything. Behind you there is nothing, it says. No, he says, that is just it. After me one may breathe. It thinks about that for a long time. The whole world has not breathed for a long time, it was all so important. It lays its beak on the paper, very lightly, and does not draw a line. It draws a circle, small, round him. Squeak. It is empty. It is quite white now, like snow. It is quiet, everywhere. One can see him from the very end of the world. He is glowing. There, says everybody, and sits down. The enemy has got one more thing to add.


### 9.4 Ancient (Noodles)
**The great roc from the old stories. It has been sitting on its egg for a thousand years. It is the dome of the observatory.**

**Colours:** dusty turquoise #3F8F96, sandstone #D9B27C, dome ivory #F4E6C6, old copper #9C5A35, tale aqua #4AF0DD.

**Everyday moves:** Idle: broods. Walk: one minute; then quickly back; it will get cold. Run: somebody has said that it is not an egg. Eat: ships; it used to; now dates.

**Moment it gains the mutation (30 frames):** It lands; it is so tired; there is something round there, white, warm from the sun (1-12); oh; it looks round; nobody; it sits down on it, wriggles until it fits; its feathers get long, sandy, turquoise, with patterns like on tiles, rings of copper, a turban of cloud, stories stick to it like burrs (13-18); below it a door opens, an astronomer steps out, looks up; a very large tummy; he looks through his telescope: feathers; it looks down with one eye: shh; it moved just now (19-30).

**Its powers:** Zap becomes the shadow. First it gets dark, then windy, then there is a ship missing. The enemy was on the ship. He is sitting in the nest now and gets fed. Slurp and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a thick, slightly bulging egg with one big jagged zigzag mark across the front and a soft collar round its foot, and change the rest as described. The shell is ivory white, as smooth as a dome, with turquoise tiles in a star pattern round the foot, fine cracks, a jagged bolt of copper goes across it, and there, where it has split, aqua light is shining, the brightest point. It is lying in a nest on the highest cliff of a desert coast, the nest is woven out of whole palm trees, ships' masts, a caravan's carpets, a minaret is stuck in at the edge. Far down there sail ships, no larger than nutshells. In front of the egg stands an elephant. He is grey, wrinkled, quite small in comparison with everything, with a gold fringe on his forehead. He was meant to be lunch. That was on Wednesday. The parents flew off to get some salt, and have not come back so far. He has looked about in here. There is a good view. He has already tidied up the carpets by colour. He has knocked on the shell with his trunk, quite politely. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* Knock, knock, comes the answer. The elephant is startled. He knocks three times. Four times, comes back. Hatch: the copper bolt bursts, wind, sand, a caravan falls over far down there, and the baby falls straight on top of him, as large as a house, wet, looks at the first thing that it sees in the world, for a long time. Mama, it says. The elephant looks behind him.

**Baby**
> Redesign the chick in image 1. Keep it a round, very fluffy chick with stubby wings, a short beak, huge round eyes, two big feet and a zigzag crest standing up on its head, and change the rest as described. Cute and funny. The baby has brought something. It is for mama. A chubby little chick, turquoise, sandy down, copper rings on its feet, a crooked crest, as large as a palace, but it is nevertheless a chick. It is sitting in its nest and is looking so proud that it is almost bursting, and has laid a present down in front of the elephant's feet, there is even a bow on it: it is a harbour. A complete one. With a jetty, a lighthouse, forty ships, a fish market, the fishmongers are still weighing, only they are doing it more slowly now, and are looking over the edge, down. The elephant is standing in front of it in an apron with a ladle in his trunk, he has gone a bit pale round the ears. He knows that expression. One cannot be cross then. He has already had from it this week: a hill, a wedding, a very surprised sultan with his bath. The sultan is sitting there still, he is on washing-up duty. The aqua light of the small lighthouse is the brightest point. Eye-level three-quarter view, whole creature from the crest to the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* That is very lovely, says the elephant, but where did you get it from? It points with its wing: down there. And what do we do now? It looks at its toes. It takes the harbour in its beak. It puts it back. It is almost the right place. There has been a sea in the mountains there since then.

**Grown**
> Redesign the young bird of prey in image 1. Keep it a slim fast bird with a hooked beak, a long swept-back crest, wings whose tips are jagged like zigzags, two strong talons and a fan tail, and change the rest as described. Clever and dangerous. Sailors tell that a white dome stands on an island. One must not knock on it. They knocked on it. A slim, gigantic bird of turquoise and sandstone plunges out of the sun on to a fleet, its wings darken the sea, patterns of stars and tiles run over them, copper lightning flares between the feathers, its talons are holding rocks as large as cathedrals, it lets the first one go, a mountain of water. The storm that its wings are making has everything in it out of the old stories: flying carpets, tumbling, a horse of ebony, forty very squashed robbers in one jar, a palace with the lights still on, a djinn who is holding his turban. Its crest is a flame of aqua light, its beak like the bow of a ship, open, and in its throat, dazzling, white and aqua, a whole thousand and first night is shining, the brightest point. On its neck in the wind, ears like sails, rides an elephant, his trunk raised high, trumpeting, he has got armour on, he hemmed it himself. Low three-quarter view, dynamic pose in flight, whole body, both wing tips, talons and tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* PLOFF. It is getting dark, says the enemy. He lights a lamp. There is no more sky, there is only a tummy. He knocks on it. It looks down. The elephant looks down too. He did that once, he says, and look at me now, I have never regretted it.

**Apex**
> Redesign the great bird in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic bird with immense jagged wings of a few thick feathers, a hooked beak, a tall crest, a soft round chest, mighty talons and a ring of eight round discs floating behind its back, and change the rest as described. Huge and overwhelming. Everybody in the town knows it is a dome. They built it themselves. Nobody has had the heart to tell it. A bird as large as an old legend sits over a city at night, turquoise, dusty, sandstone, its wings are lowered round the roofs like two long walls, on which jasmine is growing, copper rings, tiles missing here and there. It is sitting on a round, white dome, the observatory, it has been warming it for a thousand years. Behind it turns a ring of eight discs of brass, engraved with constellations, an old star clock. The scholars have got used to it: they look at the sky through a gap under its left wing. Its great face is thin, with grey round the beak, every evening it lays its ear against the plaster. There, it said, it moved just now. Out of the slit in the dome shines light, aqua, soft, the brightest point, it is only a lamp, somebody is calculating down there. Beside it on the roof terrace lies an elephant. He is so old. One of his ears has got a hole. He was supposed to be lunch. Low camera looking up, seen almost from the front, both wings fully spread and completely in frame together with the whole ring behind it, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* Tell me if you think that I am silly, it says. He has known it for nine hundred and ninety-nine years. He has always said: any day now. He takes a breath with his whole trunk. Then somebody opens the little door under the tummy. It is the astronomer's daughter, eleven years old, she has fallen asleep over the stars, her hair is standing on end, blinking, she has got ink on her nose. She looks up. It looks down. It is perfectly quiet. Good morning, says the girl. OH, says the bird. The elephant shuts his mouth again. She has got its eyes, it whispers. He looks at her. Yes, he says, she does have. She calls it Grandma. She is going to fly before she can do long division. The enemy has explained it all to it, with a drawing. It has eaten the drawing.


### 9.5 Frozen (Ice Cream)
**They all flew south in October. It only went back quickly to check whether the oven was off.**

**Colours:** frost blue #86C8F7, snow #F6FBFF, scarf cherry #E3414F, ice cyan #62EFFF, winter branch #4A4F6B.

**Everyday moves:** Idle: was it off? Walk: once more to the kitchen. Run: to the airport; it is in October. Eat: fat balls; hung on the balcony for others.

**Moment it gains the mutation (30 frames):** It has got a suitcase in its claw, sunglasses, a straw hat; all of the others are already in the air, in a V (1-12); it takes off; it stops; the oven; it goes back; it is off; it knew that; it goes out again: the sky is empty; one single feather is falling; it is snow (13-18); its crest freezes, crack, wing tips like icicles, a bobble hat, three scarves, the sunglasses have got frost flowers; it sits down on the suitcase; is the front door locked, actually? (19-30).

**Its powers:** Zap becomes one icicle, falling from the gutter. The enemy had just looked up to see whether any were still hanging there. Frost Jab and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a thick, slightly bulging egg with one big jagged zigzag mark across the front and a soft collar round its foot, and change the rest as described. The shell is of thick ice-blue ice, snowed over, with a zigzag crack across it, out of which cyan-white light is falling, the brightest point, it has got a small red scarf round it, and a luggage label: SOUTH. It is lying all by itself in a large, empty nest on a snowy branch, in a snowy winter wood, and one sees from the nest that a large family lived here: beds made in a hurry, a forgotten sandal, a sun cream, a list on the wall: LILO, HAT, EGG, everything has been ticked except the last thing. In front of it stands a postcard. She has come today, a small, creased one with a palm tree on the front, a stamp with a flamingo. She has walked the last bit herself, through the snow. She has got to deliver what is written on her. It is only one line. She has read it a hundred times on the way so that she will say it properly. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* DID WE FORGET ANYTHING? reads the postcard out loud. There is a pause in the egg. Hatch: crack, a cloud of snow, the baby comes out with a bobble of ice on its head and looks at the palm tree for a very long time. Is that far? it asks. The card turns round. Her back is still half empty. There would be room there for an answer.

**Baby**
> Redesign the chick in image 1. Keep it a round, very fluffy chick with stubby wings, a short beak, huge round eyes, two big feet and a zigzag crest standing up on its head, and change the rest as described. Cute and funny. The baby has made itself some south. A chubby little chick, pale blue, fluffed up as round as a snowball, frost on its crest, swimming goggles, a flower necklace of paper. It is lying on a deckchair in the snow, a metre high all round, its feet up, an icicle in a glass with a paper umbrella. It has painted a sun on cardboard, very large, with sunglasses, and has nailed it to a fir tree. It has drawn palms on the snowmen, one of them is wearing a grass skirt. A deer is lying next to it on a towel, a squirrel is rubbing her back with sun cream, an owl is reading a thick book, they all have their lips blue, and they are all sighing: ahh. It is trembling so much that the deckchair is walking, slowly, toward the edge of the hill, it has already covered four metres. The postcard is standing next to it as a windbreak. The cyan light of an ice crystal on the tip of its beak, through which the cardboard sun is shining, is the brightest point. Eye-level three-quarter view, whole creature from the crest to the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Shall I put some more cream on you? asks the squirrel. Yes, please, it says, before I get burnt. A drop runs down the cardboard sun: the real one has come out from behind a cloud, for one minute. All of them stop breathing. It was the nicest holiday.

**Grown**
> Redesign the young bird of prey in image 1. Keep it a slim fast bird with a hooked beak, a long swept-back crest, wings whose tips are jagged like zigzags, two strong talons and a fan tail, and change the rest as described. Clever and dangerous. Then the south has just got to come here. It has gone to get it. A slim bird of blue ice shoots over a palm beach, and behind it the winter is breaking in, a white wall as high as the clouds, hotels freeze to crystal, waves stop with surfers in them, palms burst into frost, flamingos put their second leg down. Its wings are fans of icicles as long as masts, humming, tinkling, with each beat a hundred of them come off and drill whistling into the sand: a perfect ski slope. The scarf cracks behind it, cherry red, as long as a street. In its talons it is dragging the suitcase, it has burst, out of it are pouring blizzards, sledges, a whole Christmas market, two polar bears with an air bed. Over there on a sunbed lie fourteen birds in sunglasses, a big family, the father has just raised his head. Out of its beak breaks a ray of frost, cyan white, dazzling, the brightest point. The postcard is stuck to its breast like a badge. Low three-quarter view, dynamic pose in flight, whole body, both wing tips, talons and tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* PLOFF, all of the ice stands up, it jingles. The enemy is lying there in his swimming trunks. He says that they have reserved the sunbeds, with a towel. It looks at the towel. It is a board now.

**Apex**
> Redesign the great bird in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic bird with immense jagged wings of a few thick feathers, a hooked beak, a tall crest, a soft round chest, mighty talons and a ring of eight round discs floating behind its back, and change the rest as described. Huge and overwhelming. It has kept the light on for them, all winter. In case they come back earlier. A bird of snow and blue ice, as large as the wood it is sitting on, has laid its wings round a valley, white, deep, icicles hang from every feather like organ pipes, the wind is playing on them, very softly. The crest is a frozen waterfall. The red scarf has been knitted on to, year by year, it runs down the hillside and through the village, everybody has wound a piece round his neck. The ring behind it is eight discs of ice from eight frozen lakes, the moon goes through them. In its lap, in the hollow of its breast, is the nest, tiny, tidied up, fifteen beds made, slippers in front of each. And in the window of this nest burns a lamp, cyan white, warm, the brightest point. It is looking to the south. The whole sky is stars. On the wall above the little table hang the postcards, a hundred, they have sent one every winter. In front of it stands the first one, faded, one can hardly see the palm tree any more. Low camera looking up, seen almost from the front, both wings fully spread and completely in frame together with the whole ring behind it, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* They will be coming in April, says the card. Yes, it says. It knows by now what winter is like: that at five o'clock it goes blue. That snow makes a noise when nobody is walking on it. Who feeds the small ones that stay. It has never told them. Write it down, says the card, on my back, there is still room there. It takes one claw. It writes for the whole night, small, right up to the edge. In April they land, tired, brown, all fourteen, and they find one single card on the table, and read it, they read it standing up, still with their suitcases in their hands. That autumn there is a V in the sky, like always. Then it stops. It has a think. And it turns round. All fourteen. We just wanted to see, says the father, whether the oven is off. The enemy has reserved a branch, with a towel.


### 9.6 Mecha (Hot Sauce)
**The alarm clock. Only five more minutes? But of course. It will wait. It is already holding its breath.**

**Colours:** clock steel #A9B6C4, dial black #14181F, digit cyan #2BE8FF, alarm red #FF3240, bell brass #D9A441.

**Everyday moves:** Idle: tick; looks at us; tick. Walk: round the bed. Run: under the bed; one has to catch it. Eat: a dream; it was just getting good.

**Moment it gains the mutation (30 frames):** It yawns; it looks at the time: 06:59 (1-12); it stands quite still; two bells of steel fold up out of its head, clack, clack, a hammer between them, feathers become plates, on its tummy digits, cyan, trembling (13-18); it lifts one foot; it creeps up to the bed; it bends down, quite close, one can feel its breath; somebody is lying there with his mouth open; 06:59 and fifty-eight; fifty-nine; it breathes in; it is so looking forward to this (19-30).

**Its powers:** Zap becomes 7:00. The enemy sits upright in bed. It is Sunday. It is so sorry. It is not sorry. Pepper Burst and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a thick, slightly bulging egg with one big jagged zigzag mark across the front and a soft collar round its foot, and change the rest as described. The shell is of grey steel, bulging, with two polished brass bells on top like ears, a little hammer between them, a zigzag line of cyan light runs across it, and in the middle glows a display, digits in cyan, the brightest point: 3:12. It is standing on a bedside table in the dark, next to a glass of water, spectacles, a book, somebody is lying in bed next to it, one sees only a tuft of hair and a foot. In front of it stands a pillow. She is white, very soft, crumpled, there is the print of a cheek on her, she is still warm. She has got one single wish: that they sleep. She has done everything right tonight, she is cool on the one side, she has kept quiet. She has seen the digits. In three hours and forty-eight minutes it is going to do it again. Every morning somebody then throws her at the egg. She has nothing against it. She would only like it to stop. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* Could you, whispers the pillow, not perhaps, just this once? The digits look at her. I will have a look at what I can do, it says. 3:12, it says. 3:12. 3:12. Hatch: the bells fly up, RRR, but it has clapped its own wings over its own beak, the baby is standing there, trembling all over, bright red, with tears in its eyes, and is ringing only inwardly.

**Baby**
> Redesign the chick in image 1. Keep it a round, very fluffy chick with stubby wings, a short beak, huge round eyes, two big feet and a zigzag crest standing up on its head, and change the rest as described. Cute and funny. The baby has woken everybody. Now nobody knows what for. A chubby little robot chick, round, steel, two much too large bells on its head, cyan digits on its tummy: 03:00, a little hammer as a crest, a wide-awake grin. It is standing on the church square on an upturned bucket, wings in the air, it has rung, it was so excited: the first time! And they have all come: a thousand people, in pyjamas, with sticking-up hair, a baker, a fireman who is only wearing one leg of his trousers, a bride, somebody has brought his bed, they are standing there in the moonlight, blinking, and are all looking at it. It is looking back. It has got a small piece of paper in its wing, it has turned it over. There is nothing on it. It had not got as far as that. The pillow is standing behind the bucket and has pulled her corners over her eyes. The cyan light of the digits on all of the sleepy faces is the brightest point. Eye-level three-quarter view, whole creature from the crest to the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* Ehm, it says. Then somebody at the back, very small, points upward: ohh. A shooting star. One more. The whole sky is full. Nobody had known. They lie down on the cobbles, all thousand, next to each other. That was what I wanted to say, it says.

**Grown**
> Redesign the young bird of prey in image 1. Keep it a slim fast bird with a hooked beak, a long swept-back crest, wings whose tips are jagged like zigzags, two strong talons and a fan tail, and change the rest as described. Clever and dangerous. You have pressed snooze nine times. It has come in person. A slim robot bird of steel bursts through a bedroom wall as if through paper, plaster, bricks, a wardrobe, at its shoulders, on its crest, on its wings are bells, brass, hundreds, all of them are ringing, the air is standing in rings, window panes jump in the entire street, slippers run by themselves. Its wings are the hands of a tower clock, long, black, pointed, they are cutting the night away like a curtain, behind it is glaring Monday. Out of the beds shoot people, upright, toothbrushes find mouths, coffee flies in an arc into cups, a bus has already come up to the third floor and is hooting. On its breast the digits are racing, 07:41, 07:52, 08:03, red, red, and in its open beak there stands a sun, cyan white, ice cold, the brightest point: GOOD MORNING. The pillow is flying straight toward it, somebody has thrown her, her arms are open, she is going to hug it, she has thought of something new. Low three-quarter view, dynamic pose in flight, whole body, both wing tips, talons and tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* PLOFF: all the bells stand on end. It is quiet. For one second it is quite wonderfully quiet. The enemy has pulled the blanket over his head. He has turned it off, he believes. He opens one eye. It is lying next to him. It is looking at him. Tick, it says.

**Apex**
> Redesign the great bird in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic bird with immense jagged wings of a few thick feathers, a hooked beak, a tall crest, a soft round chest, mighty talons and a ring of eight round discs floating behind its back, and change the rest as described. Huge and overwhelming. Everybody has been angry with it, every morning. And every morning they have all got there on time. A bird of steel, as large as the tower blocks, sits over the city in the hour in which it is no longer night and not yet day, blue, everything still, its wings are the four hands of two gigantic clocks, folded down, along its flanks run a million little windows of digits, cyan, each one is somebody: the nurse 4:50, the baker 2:15, a child who has got a birthday, he has set it himself, 5:00. Its crest is two bells, dented by all the pillows. The ring behind it is eight dials for eight times of day. Its great face is close to a window on the ninth floor, and in the middle of its breast there is one number, cyan white, brighter than all, the brightest point: 6:59. In there lies a man on his side. He has got a new job, his first in three years. He has laid out his shirt. He has only fallen asleep at five. On the sill sits a pillow, thin, the feathers are clumped. Low camera looking up, seen almost from the front, both wings fully spread and completely in frame together with the whole ring behind it, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* He is dreaming that everything is good, says the pillow. I can feel it, he is lying on it right now. She does not ask. She has asked every morning. It looks at him. It could give him five. He would be too late, and nobody would be cross with it, for once. 6:59 and fifty. It bends down through the window, very carefully, and does something that it was not built for. It hums. Quite quietly, on one bell, with the tip of one feather: ding. Ding. Like sun on a spoon. He opens his eyes. He is smiling. He does not know why. Good, he says, and gets up. The pillow is speechless. He gives her a pat. Then he turns round in the doorway, goes back, and pats the clock as well. The enemy has set three of them, to be on the safe side. He has slept through all three.


### 9.7 Voidtouched (Sushi)
**When there is lightning, count. Twenty-one, twenty-two. Then you know how far away it is. Something is counting along.**

**Colours:** storm black #07080E, bruise violet #43276B, flash magenta #FF2F98, rain bone #DCD6E8, wet slate #5F6482.

**Everyday moves:** Idle: one, it says. Walk: two. Run: there was no three. Eat: when the light is off; one hears it putting the plate back.

**Moment it gains the mutation (30 frames):** A flash; far away; twenty-one, twenty-two, twenty-three, twenty-four: boom (1-12); four; a flash; twenty-one, twenty-two: boom; two; it stops combing its feathers; they are black, wet, violet at the edges, the drums behind it have got no hide, only holes (13-18); a flash, magenta; one sees it: large, in the doorway; dark; twenty-one, says somebody; that was not us; a flash; there is nobody in the doorway; oh good; the bed goes down a little bit at the foot end (19-30).

**Its powers:** Zap becomes the flash alone. The thunder does not come. The enemy waits for it. He has been waiting since Thursday, with his shoulders pulled up. Blade Roll and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a thick, slightly bulging egg with one big jagged zigzag mark across the front and a soft collar round its foot, and change the rest as described. The shell is black like a wet night, bulging clouds of dark violet move over it, slowly, although it is of stone, across it runs a zigzag crack, and in it, each time for only a moment, it is flashing hot magenta, the brightest point, and then one sees that there is somebody in there who is much too large for this egg. It is standing at the end of a corridor in an old country house in which the electricity has failed, rain is running down the windows, a clock has stopped, wallpaper, a row of doors. In front of it on the carpet stands a torch. A small red one with a loop, his battery is almost flat, his light is yellow and only as large as a plate. He was sent to look at the fuse box. He has got only one job: showing that there is nothing there. He has pointed at the egg. He is trembling, the circle of light is trembling with him. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Flash. Twenty-one, counts the torch, under his breath, twenty-two. Three, says the egg. That does not go on from there, one starts with twenty-one. Four, it says. It has started without him. Hatch: he goes out, only for a moment; he shakes himself; he goes on again: the shell is lying there, neatly, in two halves; the circle of light goes along the wall, over a door, a picture, a beak, a door.

**Baby**
> Redesign the chick in image 1. Keep it a round, very fluffy chick with stubby wings, a short beak, huge round eyes, two big feet and a zigzag crest standing up on its head, and change the rest as described. Cute and funny. The baby is so afraid of thunderstorms. It is allowed to come into your bed. A chubby little chick, black, down like soot, wet, a violet crest, huge round magenta eyes, it has got its blanket with it, dragging it behind it, and a cuddly toy, one does not quite see what of. It is standing next to a big bed by night, rain, a flash is standing in the window, everything is glaring, and it is looking up at somebody who has lifted his blanket a bit, sleepily, eyes closed: come on, then. It has already got one foot in. In the bright light one sees the bed, one sees that there is somebody lying in it already, on the other side, very close to the wall, with the blanket up to its beak, large. And on the floor, sticking out from under the bed, are a few more tail feathers. The red torch lies on the bedside table and has shut his eye. The magenta shine in its two round grateful eyes is the brightest point. Eye-level three-quarter view, whole creature from the crest to the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Is it still far away? asks the baby. Twenty-one, murmurs the sleeper, twenty-two. Boom. Two, he says, that is far. Mm, says somebody by the wall. It is quite warm there with three of them. In the morning there are black feathers on the pillow, and somebody has made breakfast. For five.

**Grown**
> Redesign the young bird of prey in image 1. Keep it a slim fast bird with a hooked beak, a long swept-back crest, wings whose tips are jagged like zigzags, two strong talons and a fan tail, and change the rest as described. Clever and dangerous. Flash: it is above the wood. Flash: it is above the field. Flash. A slim black bird shoots along under a violet sky, and one never sees it fly, one sees it only in the lightning, each time in a different place, nearer, larger, wings like torn umbrellas, wet, long, jagged, its crest a crack in the night, and in between there is darkness, in which one hears something flapping. The rain is standing still in the air, every drop is a tiny eye. Its claws are too long, they are trailing on the roofs, tiles clatter. Behind it the telegraph poles are bending down, all of them, and on the wires they are sitting, thousands, black, small, quite still, and they are all looking in the same direction, to us, and all of them are moving their beaks, in time: twenty-one, twenty-two. In its wide-open beak there is not a tongue, there stands the next flash, hot magenta, white in the middle, dazzling, frozen, the brightest point. The torch is running across the ploughed field in zigzags. Low three-quarter view, dynamic pose in flight, whole body, both wing tips, talons and tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* PLOFF. One does not see it, one only feels that suddenly there is no more room. The enemy is counting. Twenty-one, twenty-two, twenty-three. He gets to a hundred. It must be very far away, he says, relieved. A hundred and one, it says into his ear.

**Apex**
> Redesign the great bird in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic bird with immense jagged wings of a few thick feathers, a hooked beak, a tall crest, a soft round chest, mighty talons and a ring of eight round discs floating behind its back, and change the rest as described. Huge and overwhelming. It has been counting ever since there have been thunderstorms. It has never got to the end. There was always somebody who cried. A bird stands in the middle of the storm, there where it is quite still, black, as high as the clouds, its wings are two long walls of rain and night, violet, torn, they hang down to the ground all the way round, nothing gets through. The crest is quite straight and wet. The ring behind it is eight drums without a hide, one can look through them, and in there it is only night. Its claws are lying round a house like a fence. A small wooden house, one window, in it burns a tiny yellow light, no larger than a plate. The storm outside flashes and flashes, and one sees that it is not the storm that is coming nearer: it is standing with its back to it. It has had it all along its spine, all of the lightning, for hours, they are running down it, hot magenta, the brightest point at the nape of its neck, there where the last one has struck. In the window stands a red torch. His loop is torn. He is shining in its face, he is not trembling now. Low camera looking up, seen almost from the front, both wings fully spread and completely in frame together with the whole ring behind it, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* It was you, says the torch. The counting. It bends its head down, water is running off its beak. If one counts along, it says, one does not feel so on one's own. I only never knew how one starts. It is a voice like wet wood. I believed that you were coming nearer. I was, it says. So that I would be there when it gets loud. Behind the torch a child is sitting under a table with her hands over her ears. She has listened. She takes one hand away. Flash. Twenty-one, says the child, quite quietly. It has shut its eyes. Twenty-two, it says. They count together. Twenty-three, twenty-four, it gets more and more every time, up to thirty, up to forty. At fifty she has fallen asleep. It stays standing there. Its back is steaming. The enemy has not dared to come out until now. He asks if it is over. One, it says.


### 9.8 Cosmic (Pizza)
**The stork. It delivers baby stars. The address was a bit smudged.**

**Colours:** midnight navy #121A58, swaddling white #FFFFFF, comet cyan #61E5FF, beak apricot #FFA45C, nursery rose #F9A8CB.

**Everyday moves:** Idle: on one leg; on nothing. Walk: with a bundle; careful. Run: it has just started to cry. Eat: with one wing; it has got the bottle in the other one.

**Moment it gains the mutation (30 frames):** A bell rings; it opens the door; on the mat is a cap with a peak (1-12); it puts it on; its beak gets long, apricot-coloured, its legs too, much too long, galaxies run over its wings, navy, white at the tips; a bundle is hanging from its beak, in a cloth with stars on it, warm (13-18); it wriggles; one looks in: something tiny, round, blazing, with a dummy; the note says: to the third on the left; behind the big cloud; or it could be a seven; it flies off; it looks again (19-30).

**Its powers:** Zap becomes a shooting star, express, by hand. The enemy has to sign for it. Congratulations, it is a small sun. It is hungry. Cheese Wall and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a thick, slightly bulging egg with one big jagged zigzag mark across the front and a soft collar round its foot, and change the rest as described. The shell is deep navy, full of tiny points of light, wrapped up in a white cloth that is knotted at the top into two ears, a zigzag line of cyan goes across it, and through a gap in the cloth white light is falling with a cyan ring, the brightest point, and one hears somebody hiccuping. It is lying on a doorstep in the universe, in front of a door that is standing all alone on a small moon, a doormat, a letterbox, a bottle of milk next to it. It is the wrong door. In front of it sits a moon. A very small, grey, bumpy one, no larger than a pumpkin, with one big crater like a mouth. He has got a label round his neck as well. RETURN TO SENDER is written on it. He has already been to forty doors. Everybody had ordered something else: something with rings, something with water. He knows the way to the depot by heart now. He has bent over the cloth. Hello, you, he says. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Hic, goes the light. The little moon rocks the shell a bit, he has seen how one does that. It stops. He stops. Hic. He goes on rocking. Hatch: the cloth unknots itself, white, the baby pokes its beak out, it is longer than all of the rest, falls over it, and looks at the moon: did you order me? The moon thinks about it for exactly one second. Yes, he says.

**Baby**
> Redesign the chick in image 1. Keep it a round, very fluffy chick with stubby wings, a short beak, huge round eyes, two big feet and a zigzag crest standing up on its head, and change the rest as described. Cute and funny. The baby has got its first round. It is taking them all at once. A chubby little stork chick in navy with a white tummy, legs like two drinking straws, a beak much too long, a postman's cap over both eyes. It is flying between the stars, crooked, tongue out, and has got hanging from its beak, one below another like on a washing line, nineteen bundles, out of each somebody is looking: a tiny red giant, twins, who are arguing, a nebula with a bib, a comet who cannot be kept in, and all of them are crying, the smallest one the loudest. It is trying to give a dummy to every one of them at the same time, with both wings and one foot. On the big round planet beneath it sits a couple in dressing gowns in front of their house, they had ordered one single small star for over the garden. The first seven are already sitting in their apple tree. The little bumpy moon is pushing from behind with all his strength. The white-cyan light of the smallest, who has got his mouth open the widest, is the brightest point. Eye-level three-quarter view, whole creature from the crest to the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Sign here, please, says the baby, out of breath. Have you also got a. It has fallen asleep on the doormat. The two of them look at it. They look at the apple tree. They fetch blankets. It has never got so light so early there.

**Grown**
> Redesign the young bird of prey in image 1. Keep it a slim fast bird with a hooked beak, a long swept-back crest, wings whose tips are jagged like zigzags, two strong talons and a fan tail, and change the rest as described. Clever and dangerous. A birth, twins, in the middle of a meteor storm, and the bag with the bottles is still on the bus. A slim stork of deep navy shoots through a field of bursting rocks, cap back to front, wings laid against its body, their edges are cyan and cut a path, stars streak past in lines, its long legs steer like rudders, the long beak clacks like a drum, and in it, on a white cloth, so carefully that not even a corner is trembling, it is carrying a bundle, and everything is hurtling after that: black holes with tongues, a dragon of gas, a whole fleet with nets, for a baby sun is worth more than an empire. With one foot it is playing table tennis with asteroids, with the other it is holding a warm bottle. The bundle has opened a little bit, a very small fist is looking out of it, and round this fist light is exploding, star white with cyan rings, dazzling, the brightest point, the dragon is saying: ohh. The bumpy moon is hanging from the cloth, he is the rattle. Low three-quarter view, dynamic pose in flight, whole body, both wing tips, talons and tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* PLOFF. It is twice as large and has put itself all round the bundle. The enemy stops in front of it, net raised. Shhh, it says. She has only just gone off. The enemy looks. He lowers the net. He bends down. She has got his finger. He says that he is not crying.

**Apex**
> Redesign the great bird in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic bird with immense jagged wings of a few thick feathers, a hooked beak, a tall crest, a soft round chest, mighty talons and a ring of eight round discs floating behind its back, and change the rest as described. Huge and overwhelming. It has brought each one of them. The sun as well. She did not want to sleep through the night either. A stork, as large as the night, navy, with whole galaxies in its feathers like snow, stands on one leg in the middle of the universe, its wings are half open, the way one holds one's arms out to somebody who is just learning to walk. Its beak is long and worn thin by all the cloth. The crest is a tuft of comets, a bit dishevelled, it has not slept since the beginning. Behind it turns a ring of eight discs, cradles, they are swinging gently. Far below, all round it, they are blazing, its stars, billions, all of them have grown up, have got planets, worries, one of them has got a beard. They never write. That is all right. The bag is empty, that was the last one, the depot has closed down. On the nail in front of the door there is only one cloth still hanging, white, washed soft, and through it a light is falling, star white, cyan at the edge, the brightest point. On the step sits a small moon, bumpy, his label has faded: RETURN TO SENDER. He has always carried the bag. Low camera looking up, seen almost from the front, both wings fully spread and completely in frame together with the whole ring behind it, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* There is somebody in there, says the moon. It is the last one, it says, I could not find anybody. They all had enough. It looks at the note. It is quite blank, washed out. It turns it over. It looks at him, for a very long time: how he had carried that bag for thirteen billion years, how he has always been the one who rocked. Smudged, it says, but I believe that it says you. The moon goes quite still. I am only a moon, he says. I have got nothing. It lays the bundle in his crater. It fits exactly. A hand comes out, very small, and holds on to a bump. It is a tiny sun. She goes round him. That has never happened before, the astronomers have thrown away their books. He tells everybody: she has got my nose. The enemy has rung the bell by the depot. He would like one as well.


### 9.9 Prismatic (Energy Soda)
**A piñata. They have invited it to the birthday party. Everybody is so nice. It wonders what the stick is for.**

**Colours:** red #FF2B3E, orange #FF9018, yellow #FFE423, green #19D967, blue #1D8BFF, violet #A53CFF, white #FFFFFF.

**Everyday moves:** Idle: rustles; rattles a bit. Walk: on a string. Run: it has understood what the stick is for. Eat: sweets; it has got room; it is hollow.

**Moment it gains the mutation (30 frames):** It is trying on a paper hat; it looks good; a paper streamer sticks to it (1-12); one more; all its feathers turn to fringes of tissue paper, row over row, red, orange, yellow, green, blue, violet, cut with scissors, rustling; its tummy gets round and hollow, clack, clack, something in there is rolling about (13-18); a string goes down, hooks itself on, up it goes; it is hanging in the garden, turning; so many children! One of them is getting his eyes tied up; oh, a game, it says (19-30).

**Its powers:** Zap becomes the hit that it has just been given. It gives it back, with caramels. The enemy is standing up to his knees in sweets. He says sorry. His mouth is full. Sugar Rush and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a thick, slightly bulging egg with one big jagged zigzag mark across the front and a soft collar round its foot, and change the rest as described. The shell is stuck together out of cardboard and paste, and over it lie fringes of tissue paper, ring after ring, red, orange, yellow, green, blue, violet, cut in small zigzags, rustling, pure and bright, a silver zigzag strip goes across it, and at the bottom there is a small flap that is held shut with a sweet wrapper, white light is glowing out of there, with every colour at its edge, the brightest point, and one hears it rattle when somebody in there turns round. It is hanging by a string from a branch, over a garden table with paper plates, balloons, a cake with a seven on it. The party is starting at three. In front of it on the branch sits a sweet. A black one, liquorice, salty, twisted, wrapped in brown paper. He was in the packet as well. They always sort him out, he lies in the bowl until Christmas, and then in a drawer. Somebody has put him out here. He does not want to go in there. He wants to warn it. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* You are hollow, says the liquorice, and there is a boy with a very long stick. Is he nice? asks the egg. The liquorice looks at him: he is seven, he is hopping from one leg to the other, he has not slept all night. Yes, he says, he is, actually. Hatch: the string tears by itself, bump, on to the cake, confetti, and the baby with a seven on its head rattles all over: surprise! It had been looking forward to it as well.

**Baby**
> Redesign the chick in image 1. Keep it a round, very fluffy chick with stubby wings, a short beak, huge round eyes, two big feet and a zigzag crest standing up on its head, and change the rest as described. Cute and funny. The baby has organised its own piñata. A chubby little chick of cardboard and tissue-paper fringes, in rings of red, orange, yellow, green, blue, violet, two googly eyes that look in two directions, a paper crown. It has got the blindfold on, it is holding the stick in both wings, a foam one, much too long. The children have spun it round eleven times, now it is staggering across the lawn, tongue out, wildly determined, and hits out: whoosh, the hedge, whoosh, the washing, bonk, a lamp shade, whoosh, Uncle Bernard has already got onto the garage. The children are lying in the grass, and cannot breathe any more for laughing. For above it, on the string on the branch where it ought to be, somebody else is swinging, so that it has got something to aim at: the liquorice sweet, tiny, holding on with both hands, his eyes shut tight, very brave. Out of the crack in its tummy rays are falling, white, with every pure colour, the brightest point. Eye-level three-quarter view, whole creature from the crest to the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Warm! shout the children, hot! Colder! It turns round once and hits itself on the tummy. POFF. Sweets, up to the roof gutter. It takes off the blindfold. It is standing in it, empty, light, beaming: have I won? They stuff it full again. They do that seven times.

**Grown**
> Redesign the young bird of prey in image 1. Keep it a slim fast bird with a hooked beak, a long swept-back crest, wings whose tips are jagged like zigzags, two strong talons and a fan tail, and change the rest as described. Clever and dangerous. Now it is its turn with the blindfold. A slim bird of paper fringes bursts out of a gigantic birthday cake, candles like rockets, cream up to the horizon, its wings are thousands of strips of paper in red, orange, yellow, green, blue, violet, hard, clean, humming like a fan, with every beat they shed a hurricane of confetti, sharp as hail. In its talons it is whirling a stick, striped, as long as a bridge, and everything that it hits bursts open and is full of sweets: a bank, POFF, chocolate coins, a cloud, POFF, candy floss, a very stern statue, POFF, jelly babies. It has a silk scarf round its eyes, it is laughing wildly. A hundred other paper creatures have torn themselves loose from their strings, a donkey, a star, a unicorn, a cactus, they are galloping along with it, rattling. In its breast there is a crack, and light is shooting out of it like out of a mirror ball, white, every pure colour in rays, dazzling, the brightest point. The liquorice sits between its eyes: further to the left! Low three-quarter view, dynamic pose in flight, whole body, both wing tips, talons and tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* PLOFF: four million paper fringes. It turns round eleven times. Everybody shouts: colder! Colder! Warm! The enemy keeps quite quiet. He is standing behind a very thin tree. HOT! shouts the tree. It is full of toffees and has got no nerves.

**Apex**
> Redesign the great bird in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic bird with immense jagged wings of a few thick feathers, a hooked beak, a tall crest, a soft round chest, mighty talons and a ring of eight round discs floating behind its back, and change the rest as described. Huge and overwhelming. Everybody only ever wants what is inside. Once they have got it, they no longer look up. A bird of paper and light hangs in the evening over a garden as large as a country, its wings spread out, fringe over fringe, red, orange, yellow, green, blue, violet, each row pure and clear, a million, the wind goes through them, it sounds like rain. The crest is a crown of gold foil. The ring behind it is eight tambourines, with ribbons. It is hanging from a rope that comes down from the first star. And it has got a hole in it. A big one, jagged, in the middle of its breast, cardboard, one can see right into it, it is quite empty, light is only falling through there from behind, the evening sun, white, broken into every pure colour at the edge, the brightest point. The party is over. Down on the lawn stand the chairs, paper cups, everybody has gone home with their bags. It has still got its party face on, that is painted. In the grass, right underneath it, lies a sweet. Black, salty, trodden on once. They have left him lying there. Low camera looking up, seen almost from the front, both wings fully spread and completely in frame together with the whole ring behind it, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* It was lovely, it says. Everybody had enough. It rustles. It is only a bit draughty. The liquorice climbs up the rope. That takes him half the night. He sits down in the hole. He is far too small for it. Do not say anything, he says, I know that nobody wanted me. It holds quite still, so as to feel it: clack, against the side. There is something in it. It is not empty. Then the garden gate creaks. The birthday boy is standing there in his pyjamas, with sticky tape, he has not been able to sleep. He has got a chair. He sticks it together again, crooked, eleven layers, and just before he shuts the last corner, he looks in and sees him. Oh, he whispers, liquorice, I like those best. He thinks. He leaves him in there. He hangs it up over his bed. When there is a wind, it goes clack. The enemy has found the stick. It is broken. He says that it was like that.


### 9.10 Celestial (Dragon Fruit)
**Your hands touched for the first time, quite by accident, and it went: zip. That was it. It had been sitting on the lamp all evening, waiting.**

**Colours:** spark gold #FFDC80, down white #FFFDF6, shy rose #FFB9C8, evening blue #A5C6F2, hallway honey #CF9B62.

**Everyday moves:** Idle: sits on the lamp; looks at two people. Walk: pushes a chair a bit closer. Run: they have both reached for the same biscuit! Eat: the third slice; somebody has got to, or it will never be cosy.

**Moment it gains the mutation (30 frames):** Two people are sitting on a bench; an arm's length between them; they are both looking straight ahead (1-12); it is sitting in the tree above them; it cannot bear it; its feathers turn to white down, gold, a bit of pink at the tips, a halo, tilted, eager; eight small gold bells hang behind it in a ring (13-18); it rubs its feet on the carpet of the cloud, quite fast, sst, sst, sst; it is charged; it comes down very quietly; it stretches out one single feather, exactly between the two hands; zip (19-30).

**Its powers:** Zap becomes the spark, quite a small one. The enemy drops everything. He has met somebody's eye. It is his opponent's. He asks whether they would like an ice cream some time. Dragon Breath and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a thick, slightly bulging egg with one big jagged zigzag mark across the front and a soft collar round its foot, and change the rest as described. The shell is of white down and warm gold, soft as a powder puff, a fine zigzag crack goes across it, and it is glowing through there, white gold, the brightest point, small sparks are hopping off it like fleas. Two tiny wings, a halo that is on askew. It is lying in the stairwell of an old house, on the doormat between two doors that are opposite each other, name plates, umbrella stands, evening light. At the left door hangs a door handle. Brass, cold, worn. In dry weather people get a shock from him, they pull their hand away and say ow, then they look at him so crossly. He had always only wanted to say good evening. He knows them both: the one on the left plays the piano, always when the one on the right comes home. The one on the right takes his shoes off in front of the door and listens, for a very long time. They have been doing that for two years. They have never seen each other. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* Somebody would only have to, says the door handle. The egg has begun to tremble with excitement. Hatch: zip, zip, zip, a thousand little sparks, the down whirls through the whole stairwell, and in the middle of it the baby is sitting on the letterbox, its hair standing on end: WHEN are they coming? At six, says the handle. It is four. It cannot stand that.

**Baby**
> Redesign the chick in image 1. Keep it a round, very fluffy chick with stubby wings, a short beak, huge round eyes, two big feet and a zigzag crest standing up on its head, and change the rest as described. Cute and funny. The baby is doing its very first couple. It is being completely inconspicuous. A chubby little chick of white down, gold at the tips, rosy cheeks, a halo, two leaves in its beak as camouflage, it has pulled a potted plant over itself. It is standing under a table in a café, up there are sitting a hedgehog and a balloon. It is their first date. It is a bit difficult. The baby has thought of everything: it has pushed the chairs together, it has strewn rose petals, a whole wheelbarrow full, one can see only their heads still, it has engaged a violinist, he is playing right into the ear of the hedgehog, and now it is stretching out its small wing from under the tablecloth, a spark is already dancing on the tip, tongue out, trembling, a bit further. The hedgehog has put corks on every single quill. The balloon has seen it. She is leaning forward a bit. The door handle is sitting beside it, as a teaspoon in disguise. The white-gold spark is the brightest point. Eye-level three-quarter view, whole creature from the crest to the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* Zip. The hedgehog's corks fly off, all at once, plop, plop, plop, through the whole café. Everybody holds their breath. The balloon has shut her eyes. Not a single one has hit her. He had turned every one of them away before. That was not me, whispers the baby. That was all him.

**Grown**
> Redesign the young bird of prey in image 1. Keep it a slim fast bird with a hooked beak, a long swept-back crest, wings whose tips are jagged like zigzags, two strong talons and a fan tail, and change the rest as described. Clever and dangerous. There was nearly a war there. Now there is a dance floor there. A slim bird of white and gold dives from an evening sky into the middle of a battlefield, two armies are just rushing toward each other, flags, roaring, and between them there are still ten metres, and it is flying exactly along through there, right on its side, one wing up, one down, and from the tips of its feathers thousands of tiny golden sparks are jumping, left, right, zip, zip, zip, from glove to glove, from nose to nose, and behind it the helmets are coming off, faces have gone red, a knight is holding a gigantic troll's hand and has forgotten how one lets go, clubs burst into blossom, horses are leaning against each other. The eight golden bells whirl round it, pealing. Its crest is a laughing bolt. At the point of its beak the big one is jumping across, the arc between the two generals, white gold, dazzling, the brightest point, she has got a moustache, he has not. The door handle is hanging from its foot, ringing like a bell. Low three-quarter view, dynamic pose in flight, whole body, both wing tips, talons and tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* PLOFF. It looks like a dandelion clock with a beak. The enemy raises his fist. Zip. He looks at his fist. It has met another fist, at the same height, quite by chance. Do you come here often? he asks.

**Apex**
> Redesign the great bird in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic bird with immense jagged wings of a few thick feathers, a hooked beak, a tall crest, a soft round chest, mighty talons and a ring of eight round discs floating behind its back, and change the rest as described. Huge and overwhelming. It has brought everybody together. It has never been able to hold anybody's hand itself. A bird of light and down spreads its wings over a city in the evening, as large as the sky, white, gold, rose-coloured where the sun is just going, below it the windows are coming on, and from each to some other window a thread is running, fine as hair, golden, it has spun every one of them, grandparents, friends, a dog and a postman, they cross each other, they hum, it is holding them all in its feathers, so that none tears. Behind it the eight golden bells turn. The halo has got a dent. If it comes down to somebody itself, it goes bzzt, it is much too much for one alone, it has got it for everybody. So it stays up there. In the middle of its breast it is still glowing, one spark, the very first, white gold, warm, the brightest point: that was left over at the time. On its claw hangs a door handle of brass, worn as thin as a finger. In the house down there both of the doors are standing open now, they have been for forty years. There is piano music. Low camera looking up, seen almost from the front, both wings fully spread and completely in frame together with the whole ring behind it, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* I have never understood, says the door handle, why they were cross with me. I only ever said good evening. It looks at him. With me too, it says. He is cold, he is of metal, he hangs there, and everybody lets go of him again. He thinks. If one is of metal, he says slowly, it goes right through and out again. One does not feel it at all. He has never told anybody that: it does not hurt me. It is quiet. It bends its head down, so very carefully. It lays the tip of one feather in him, as one takes hold of a handle. Zzzip, all of it, the whole sky goes white and gold, in every window the lamps are burning brighter. He does not let go. He is quite warm. Good evening, he says. It has got its eyes shut tight. So that is what that is like, it says. The enemy has been standing for an hour in front of somebody's door. He has got flowers. He does not dare to touch the handle.


## 10. Build notes
- **Order:** normal Apex, Grown, Baby, Egg first, then mutations. No image, no model: I need your picture of each one before I build it.
- **Rig:** the same `Master_Flyer` as 002, 010, 011, 015 and 020. Nothing new to make. Wing1 is the inner half of the wing, Wing2 the tip. A beat takes 20 frames at the Apex, 10 at the Grown, 5 at the Baby; Wing2 follows 3 frames later.
- **Feathers are slabs:** about twelve thick jagged feathers a side for the Apex, eight for the Grown, one stubby mesh for the Baby, solid, two-sided, about 0.15 studs thick. No see-through cards with hairs.
- **The drum ring:** one separate mesh of eight drums, Apex only, about 1,500 triangles, 1.5 studs behind SpineBone, turned slowly by script. In each mutation it is swapped: millstones, bells, caps, brass discs, ice, dials, holes, cradles, tambourines, golden bells.
- **The drumsticks:** the two long shoulder feathers on the Arm and Hand bones. Only the clip Ability_Ultimate and the Apex Happy lead them to the ring. Otherwise they lie back along the neck.
- **The cue, PLOFF:** animations cannot make a mesh larger. So there is a second, simple fluff mesh, a ball of thick points under 800 triangles, that a script shows for frames 1 to 6 and lets pop up from 80 to 130 percent. In mutations it gets the other colour and material: needles, felt, paper, ice. It has to be seen from every side.
- **Hug:** never moves or holds the player's own character. It only opens its wings and waits.
- **Model:** 3D shape from your `_Clean` image, cleaned in Blender to the triangle limits in section 2, painted texture plus a glow map. Mutation pieces count toward the limit.
- **Do not mix up:** 008 is of fire and has a long tail, 013 is a tiger with lightning, 026 is a round soft bird with zigzag wings and drums.
- **Everybody stays unhurt:** shocks only make hair stand up. Never show sockets, cables or people touching electricity as something funny to copy: this one is charged like a jumper, not like a power line.
- **Real things:** the giant bird and the flying carpets come from very old tales. The paper bird for birthdays is a custom in many countries: show it as cheerful and beautiful.
- **Words in the pictures:** image tools often spell badly. If the writing on a sign goes wrong, write: "Remove the text from the sign. Keep everything else identical."
- **Swarms:** sparks, feathers, postcards, bundles and sweets are at most 12 small pieces at the same time, half of that on phones. The rest is painted on.
- **Black mutation:** Voidtouched needs a bright edge on the texture or a `Highlight`, or the shape is lost on a dark arena.
- **Bright light, very important with this one:** lightning is quick flashing, and that can be dangerous for some players. Every bolt is one single flash that fades softly, at least one second apart, never full-screen white, no strobe. The flashing in the Voidtouched texts is only for the pictures.
- **Effect size:** Egg shows the core only, Baby one funny accident, Grown one floor or drawing effect, Apex everything. Lower the particles on phones.
- **Sounds that are missing:** a soft PLOFF with a crackle, and the eight drums. Neither is made yet.
- **Timing:** about half a second of wind-up, brightest in the first quarter, quick fade. The largest flash belongs to evolution, gaining a mutation and the ultimate.
- **Not tested yet:** no image, model, sound or animation has been made from this file. The fluff ball as a cue and the drumsticks on the arm bones are ideas that have to be built. Only the effects in section 11 are built.

## 11. Built VFX for every interaction
These effects exist: 101 for this creature, plus 40 for its 10 mutations. They are in `assets/vfx/creatures/CreatureVfx.rbxm`, and a picture of each is in [vfx/026_VFX.jpg](vfx/026_VFX.jpg) (mutations: [Mutations_VFX.jpg](../_SHARED/Mutations_VFX.jpg)).
17 are made for this creature alone; change them in `LineRecipes.luau`. Names with ^ are shared by Electric creatures and names with * by all creatures, in this creature's colours and shapes; change them in `Recipes.luau`. Shared foods and combos also play this creature's own twist on top. Then run `lune run BuildCreatureVfx`.
Not done yet: the game does not play them (a separate step), nobody has looked at them in Roblox Studio, and the pictures in `sprites/` need uploading, with their ids in `Sprites.luau`.

**Egg**

| Effect | What the player sees |
|---|---|
| EggAura | a storm the size of an egg |
| EggWobble | rumble, flash |
| EggTouch * | a soft ring and a few bolts answer the hand |
| EggHatch | rumble, flash, split |

**Everyday**

| Effect | What the player sees |
|---|---|
| Idle | static between its feathers |
| Walk * | its own print glows and fades under each step, bolts jump up |
| Run | thunder arrives after it |
| Jump * | a ring stays where it left the ground |
| Land * | dust ring and a small bounce of bolts |
| Happy | a barrel roll in a ring of arcs |
| Bored * | it blows out a few bolts and watches them |
| EatBite * | bolts chip off at each bite |

**Growing**

| Effect | What the player sees |
|---|---|
| GainXp * | a few bolts fly into its chest |
| LevelUp * | its sign opens on the floor, bolts lift it in a pillar of light |
| EvolveBaby | it zaps itself and fluffs up |
| EvolveGrown | it rolls through a cloud and comes out charged |
| EvolveApex | one thunderclap, and the wings are as wide as the storm |
| ApexAura | a ring of thunder drums turns behind it |
| LearnPower * | bolts fly into its head and light up |
| GainMutation * | it goes dark, then bursts out in its new colours |
| EmpoweredGlow * | a bright outline of light and slow gold sparks that stay on |
| FavouriteFood * | hearts burst out with its bolts |
| RefuseFood * | a grey puff; the food bounces off |

**Player and base**

| Effect | What the player sees |
|---|---|
| Petted * | hearts float up |
| Placed * | its sign lights up on the floor under it |
| PickedUp * | a short trail of bolts from the floor |
| GiveMoney * | coins jump out of it |
| Stolen * | a red alarm ring and sweat drops |
| Saved * | a shield flashes, then hearts |
| Sold * | it turns into light and coins |
| Fused * | light is drawn in, a pause, then a huge flash |

**Swallowing a food**

| Effect | What the player sees |
|---|---|
| FoodBreadCrumb * | golden crumbs hop round its head; its crest crackles |
| FoodTaco * | a glowing taco shell snaps shut round it and rings; its crest crackles |
| FoodBanana * | it skids, a yellow streak under its feet; its crest crackles |
| FoodNoodles * | a noodle whirl winds round it; its crest crackles |
| FoodIceCream * | brain freeze: ice snaps shut on its head and pops off; its crest crackles |
| FoodHotSauce * | it turns red and fire shoots from its mouth; its crest crackles |
| FoodSushi * | two clean cuts cross in the air; its crest crackles |
| FoodPizza * | melted cheese drips and sets into a golden plate; its crest crackles |
| FoodEnergySoda * | fizz, lightning, and it shakes into a blur; its crest crackles |
| FoodDragonFruit * | it burps a curl of pink fire; its crest crackles |
| FoodLuckyTaco * | four-leaf clovers spin round it; its crest crackles |

**Finding a combo**

| Effect | What the player sees |
|---|---|
| ComboMix * | the foods circle its head and are crushed together; thunder applauds |
| ComboStreetFeast * | a night market lights up, plates land in a ring; thunder applauds |
| ComboSweetSlip * | a frozen banana slide carries it round; thunder applauds |
| ComboSnackBox * | a box of light bursts open full of snacks; thunder applauds |
| ComboSpicyTaco * | a burning taco races round it; thunder applauds |
| ComboFireRoll * | it curls into a black and red wheel of fire; thunder applauds |
| ComboPartyNight * | coloured spots, notes and confetti on the beat; thunder applauds |
| ComboTropicalInferno * | a volcano with palms erupts under it; thunder applauds |

**Own battle powers**

| Effect | What the player sees |
|---|---|
| PowerBasic | a talon strike with a shock |
| PowerFirst ^ | Zap: one jagged bolt, straight through |
| PowerSecond ^ | Shock: lightning falls from the sky and holds the foe |
| UltimateCharge | it beats the drums of the sky |
| UltimateStrike | it dives with the whole storm on its back |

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
| Enter | a shadow, a boom, a landing |
| Windup * | light gathers in its chest: the cue to dodge |
| Charging * | rising rings and sparks while it charges |
| DashIn * | speed lines and a ring behind it |
| DashAway * | a puff and a line of bolts where it was |
| DodgeStep * | a quick side streak |
| PerfectDodge * | time seems to stop: a bright ring and a clear flash |
| Counter * | it turns the blow round and throws it back as bolts |
| Hurt * | a hit star and flying bits |
| StrongHit * | a big gold hit star, cracks in the floor, flying bolts |
| WeakHit * | a small dull puff |
| Blocked * | a shield plate lights where it was hit |
| Clash * | two lights push against each other, sparks everywhere |
| SwapOut * | it turns into light and shoots up |
| SwapIn * | light falls down and it stands in it |
| KnockedOut | smoking feathers, one last spark |
| Win | lightning on both sides, wings wide |
| Lose * | a small grey rain cloud |

**Status effects**

| Effect | What the player sees |
|---|---|
| StatusBurn * | flames sit on its back, smoke above |
| StatusStun * | bolts circle its head |
| StatusShield | a thunderhead closes round it |
| ShieldBreak * | the shield cracks and falls as bolts |
| StatusHeal * | plus signs rise in a ring of light |
| StatusBoost * | arrows climb round it and its core burns |
| Cleanse ^ | a jolt runs over it and throws the flames off |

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
