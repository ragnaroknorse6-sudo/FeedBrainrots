# 020 Lumimoth: complete creature file

Uncommon, Light. A moth that loves lamps more than anything in the world. It is one itself. Nobody has told it.
Egg: Silklamp. Baby: Glowgrub. Grown: Lanternwing. Apex: Lumimoth.
There is no reference picture of this one in the project folder; the looks here come from docs/DESIGN_BOOK.md. If you have a picture and it differs, the picture wins.

**Contents:** 1 Skeleton, 2 Stages, 3 Everyday animations, 4 Evolution, 5 Powers, 6 Food, combos and status effects, 7 How to make the images, 8 Normal look, 9 Its 10 mutations at all 4 stages, 10 Build notes, 11 Built VFX. The names of all its pictures, models and clips are in [RESOURCES.md](RESOURCES.md).

## 1. Skeleton
**Creature: `Master_Flyer`, the same locked 18 bones as 002, 010, 011 and 015. No new bones, although the Apex has four wings.** The front wings use the wing bones, the back wings use the leg and foot bones, which a flying moth does not need.

```
RootBone                 whole body: hovers, circles, bumps into lamps
└ HipBone                back of the body, foot of the back wings
  ├ SpineBone            chest, thick fur collar
  │ ├ HeadBone           face, two feathery antennae, crown
  │ │ └ JawBone          mouth
  │ ├ LeftWing1     └ LeftWing2       left front wing: base, tip with eye spot
  │ └ RightWing1    └ RightWing2      right front wing: base, tip with eye spot
  ├ LeftArm         └ LeftHand        left arm, small hand
  ├ RightArm        └ RightHand       right arm, small hand
  ├ LeftLeg         └ LeftFoot        left back wing: base, tip with eye spot
  ├ RightLeg        └ RightFoot       right back wing: base, tip with eye spot
  └ TailBone                          round tail with the lamp in it
```

| Stage | Bones it really uses |
|---|---|
| Baby | Root, Hip, Spine, Head, Jaw, both arms and hands, Tail; it is a grub, so its wing and leg bones move nothing |
| Grown | all 18; the back wings are still small and round |
| Apex | all 18; the crown and antennae follow HeadBone |

**Lamp, its signature joke:** it is brave, clever and quick. And then there is a lamp. It stops in the middle of the sentence, its eyes go round, its mouth falls open: ohhh. It flies toward it, bonk, against the glass. And again. The Baby hugs torches. The Grown has fallen in love with a street lamp. The Apex has got the moon on its list.
**It is the lamp:** its tail glows, and all the small moths of the world come flying to it. It turns round to see what they are all looking at. It has never found out.
**Click, its signature cue:** before each attack its light goes out: click, like a switch. Tail, eyes, eye spots, everything dark, for a third of a second. When it goes on again, it strikes. That is the player's cue to dodge: when it goes click and dark, move.
**The eye spots:** the big eyes on its wings are only drawn on. But they are never looking where the real ones are looking.
**Powder:** it leaves golden dust on everything. Whoever has some on them glows until the evening.
**Egg: `Master_Egg`:** RootBone (twig, floor) and ShellBone (cocoon). Loose threads are separate strips moved by script.
**Attachments:** GroundAttachment, ChestAttachment (collar and aura), MouthAttachment, LeftHandAttachment and RightHandAttachment (small hands). The egg has Ground and Chest only. The tail lamp gets its glow by script on TailBone.
**Mutation parts never add bones.** Crowns, hats and glasses follow HeadBone, collars SpineBone, front wing pieces Wing1 and Wing2, back wing pieces the Leg and Foot bones, tools the Hand bones, lamps TailBone. Floating parts are separate small meshes moved by script.

## 2. Stages
| Stage | Model | Levels | Height | Shape | Character | Triangles |
|---|---|---|---|---|---|---|
| 1 Egg, Silklamp | Egg | before hatching | 3 | cream-coloured cocoon of thick silk threads, light inside, hangs on a twig | gets brighter when one speaks kindly to it | under 1,500 |
| 2 Baby, Glowgrub | Stage1 | 1-4 | 2 | plump grub in five rings, two antennae like small feathers, a glowing bottom | has just discovered the light switch | under 4,500 |
| 3 Grown, Lanternwing | Stage2 | 5-8 | 3, wingspan 5 | fluffy moth, two large round wings, two small ones, a lantern as a tail | elegant, until there is a lamp | under 4,500 |
| 4 Apex, Lumimoth | Stage3 | 9-10 | 5, wingspan 9 | four immense wings with four eye spots, feathery crown, thick collar like a queen's | the light that all the others fly to | up to about 10,000 |

Heights are in studs and are my suggestion.
**Normal colours:** lamp gold #FFD977, silk cream #FFF7DC, twilight violet #C9A0FF, cocoa brown #6B4A3A, night plum #2E1F45.
**Uncommon rule:** as with 013, 015, 018 and 019, between Common and Rare: one main feature, the wings, and a few glow spots, here the tail lamp and the eye spots. No armour. The wild effects belong to the mutations.

## 3. Everyday animations (30 frames per second)
Soft, fluffy, a bit dizzy with light. The front wings lead, the back wings follow 4 frames later.

| Clip | Frames | Bones that carry it | Baby | Grown | Apex | Effect |
|---|---|---|---|---|---|---|
| Idle | 60 loop | wings breathe, antennae turn | switches its bottom on; off; on; off | combs its antennae; sees something shiny; forgets the comb | opens and shuts its wings, slowly, like a book | glitter powder sinks from its wings |
| Walk | 30 loop | four wings, Root bobs | crawls like a tiny accordion | flutters, always a bit crooked, toward the nearest lamp | glides; everything it passes gets a golden edge | its own print glows and fades, light moths jump up |
| Run | 20 loop | short quick beats, body stretched | rolls itself up and rolls | zigzag, no one can hit it, not even it itself | one beat, the curtains fly in the whole street | a loop of golden powder |
| Happy | 45 loop | Root circles, wings wide | glows so hard that one sees its lunch | a waltz with a street lamp | all four eye spots smile | a dance round its own light |
| Eat | 50 | hands hold it 1-12, Jaw 13-38, swallow 39-50 | eats a hole in it, looks through, waves | eats the napkin first; it is linen | eats elegantly; the tablecloth is gone too | the food's own effect at frame 39 |
| Egg idle | 40 loop | ShellBone swings | | | | a lamp inside a cocoon, moths of light come to it |
| Egg wobble | 24 | ShellBone | | | | the silk glows and stretches |
| Egg hatch | 30, `TriggerVFX` at 18 | ShellBone | | | | threads unwind one by one, light pours out |

**Battle clips (24 frames each):** in each of them its light goes out at frame 1, click, and on again at frame 6.

| Clip | Motion | Marker |
|---|---|---|
| Ability_Free | dark 1-6, claps its wings together in front of the foe's nose, a cloud of powder 7-11, he sneezes gold 12-24 | `TriggerVFX` at 7 |
| Ability_Melee | dark 1-6, is suddenly behind him, wraps him up in its wings 7-13; one sees only light through them; unwraps him, he is standing the wrong way round 14-24 | at 8 |
| Ability_Ranged | dark 1-6, swings its tail lamp forward under itself like a torch 7-9, beam 10-15, blows on the lamp 16-24 | at 10 |
| Ability_AoE | dark 1-6, all the wings shut 7-10, open 11: all the eyes look at everybody 11-16, folds up again, as if nothing had happened 17-24 | at 11 |

## 4. Evolution
| Change | Animation | Effect |
|---|---|---|
| Egg to Baby (60 frames) | one thread comes loose; it unrolls, on and on, round, round 1-22; the cocoon gets thinner, brighter 23-29; at 30 the last thread falls, and there hangs a grub, curled up; it thinks 31-40; one sees it thinking; click, its bottom goes on 41-46; it turns round to look, it cannot reach it, it chases it 47-60 | threads, light, on it goes |
| Baby to Grown (75) | eats a leaf, the twig, the pot 1-12; gets terribly tired, winds itself up in silk, pulls a small blanket over the top 13-29; swap at 30 inside; silence; snoring; the cocoon gets a bump, a second one 31-48; two wings push it open, still crumpled; it irons them flat with its hands 49-64; flies; bonk, lamp 65-75 | wrapped in silk, two wings push it open |
| Grown to Apex (90) | all the lights go out, everywhere, one after another 1-20; it is completely dark; a small voice: hello? 21-29; swap at 30; one eye opens in the darkness, golden, huge; a second; a third; a fourth 31-52; they are not eyes, they are wings, all four spread, and it gets light like in the morning 53-70; from everywhere the small moths come and sit down on its head in a circle: that is its crown 71-90 | four wings open, every eye spot flashes |

A mutation keeps these moves and swaps in its own material, colours and gain effect.

## 5. Powers
| Power | Stats | Clip | What happens |
|---|---|---|---|
| Bonk (basic) | 30, no cooldown | Ability_Free | a wing clap full of powder; the foe glitters until Friday |
| Bright Beam (element 1) | 100, 8 s | Ability_Ranged | a clean ray, as wide as the creature itself; one sees the foe's skeleton for a moment, and what he has in his pockets (`Torrent_Beam`) |
| Glow Guard (element 2, level 5) | shield, 14 s | Ability_AoE | a globe of light with slowly turning rings; it sits inside like in a lampshade, and is happy (`Aegis_Halo`) |
| Food and combo powers | from the food | Free, Melee, Ranged or AoE | use its colours #FFD977 and #C9A0FF, or its mutation's |
| Ultimate move | clip only, no power uses it yet | Ability_Ultimate 36f | all lamps go out except one 1-12; it stands exactly under it, it is even holding still 13-18; a rustling, from everywhere 19-20; a thousand moths, one light; unfortunately the foe is standing in between 21-29; afterwards his jumper has got holes 30-36 |

Strong against Shadow and Cosmic. Weak to Poison and Mind. A Heatwave helps it, a Rainstorm hurts it.

## 6. Food, combos and status effects
It is Uncommon, so it eats the ten Common and Rare foods. **Legendary food is locked for it (your decision, 2026-12-29)**, and with it Genesis, Supernova, Eclipse, Nebula, Singularity and the combos Cosmic Diner, Starfall and Big Bang.

**What it does with each food. The effect fires on the swallow, frame 39 of Eat.** The built effect is the shared food effect, and its lamp shines through its belly; the last column also says what shadow it throws on the wall then.

| # | Food | Power | Eating animation | Swallow, body and shadow on the wall |
|---|---|---|---|---|
| 1 | Bread Crumb | Crumb Toss | carries it under the lamp first, admires it | golden crumbs hop round its head; shadow: a gigantic loaf |
| 2 | Taco | Shell Up | shuts it, opens it, shuts it: it flies! | a glowing taco shell snaps shut round it, light falls out of the gap; shadow: a taco with antennae |
| 3 | Banana | Slip Kick | thinks it is the moon, gets shy | skids along the ceiling, a yellow streak; shadow: a sickle moon |
| 4 | Noodles | Slurp | excellent thread; knits a small cap of it | a noodle whirl winds round it: a cocoon again; shadow: a ball of wool |
| 5 | Ice Cream | Frost Jab | it melts at its lamp, it licks, it melts, it licks | ice snaps shut on its head and pops off, the lamp shines blue; shadow: a snowman, getting shorter |
| 6 | Hot Sauce | Pepper Burst | a drop on the lamp: tsss | shines red like a darkroom, fire shoots out; shadow: a dragon |
| 7 | Sushi | Blade Roll | unrolls it, wraps itself up in it, sleeps | two clean cuts, a hole in the jumper; shadow: a samurai |
| 8 | Pizza | Cheese Wall | a round yellow warm thing. A lamp! Bonk | cheese sets into a golden plate; shadow: the sun |
| 9 | Energy Soda | Sugar Rush | on, off, on, off, on, off, on | shakes into a blur; eleven shadows, all are dancing |
| 10 | Dragon Fruit | Dragon Breath | polishes it until it shines, hangs it up | a pink cone of fire out of its lamp; shadow: a very small dragon, at last |

Lucky Taco (from the pack, no power): it finds the switch for the sun. It does not press it. It stands beside it for the whole day, trembling.

**Combo unlock (45 frames): the foods circle its tail lamp like moths 1-14, it folds all its wings round them at 15, one sees their shadows large on the wings, turning, melting together 16-30, click, dark 31-33, the wings open and the effect comes out, moths swirl in to see 34-45.**

| Combo | Foods | What it does | Effect |
|---|---|---|---|
| Street Feast | Taco, Noodles | hangs between the lampions, nobody notices it | a night market lights up, plates land in a ring |
| Sweet Slip | Banana, Ice Cream | rides down on a lampshade | a frozen banana slide carries it round |
| Snack Box | Bread Crumb, Taco, Banana | the lamp in the fridge; opens, shuts, opens | a box of light bursts open full of snacks |
| Spicy Taco | Taco, Hot Sauce | flies behind the burning thing, ohhh | a burning taco races round it |
| Fire Roll | Hot Sauce, Sushi | ohhh | a black and red wheel of fire |
| Party Night | Pizza, Energy Soda | fourteen coloured lamps at once; has to sit down | coloured spots, notes and confetti on the beat |
| Tropical Inferno | Banana, Dragon Fruit | a lamp as large as a mountain; faints from joy | a volcano with palms erupts under it |

**Status effects (animation of the body, then the effect):**

| Status | Body | Effect |
|---|---|---|
| Burn | looks at the flame on its back: how pretty; ow; how pretty | flames on its back, smoke above |
| Stun | flies round a lamp that is not there | light moths circle its head |
| Shield | wings shut, only the eyes look over the top | a paper lantern closes round it |
| Heal | screws in a new bulb, wipes its hands | plus signs rise in a ring of light |
| Boost | somebody turns the dimmer right up | arrows climb round it and its core burns |
| Cleanse | shakes its wings out like a tablecloth | a clean ring sweeps out and the flames go out |

## 7. How to make the images
Every prompt is complete: paste one, get one image. Save each picture in `images/` with the name in [RESOURCES.md](RESOURCES.md), for example `020_Stage3_Frozen.png`.
1. **Normal look first (section 8).** These prompts need no reference picture. Start with the Apex, choose the one you love, then attach it as image 1 for the Grown, Baby and Egg and add: "The same creature family as image 1."
2. Fix one thing per message, for example: "Make the collar twice as thick. Keep everything else identical."
3. **A moth, not a butterfly.** If it is too thin, write: "Make it a moth: thick fluffy round body, wide feathery antennae, a big fur collar, broad heavy wings. Keep everything else identical." If the wings are see-through, write: "Make the wings solid, like thick velvet."
4. **Then the mutations (section 9).** Attach your finished normal picture of the same stage as image 1. This keeps it the same creature in all ten.
5. When you love one, paste this in the same chat to get the picture I build from. Its name ends in `_Clean`:

> Show exactly this creature again as a model sheet for a 3D artist: seen straight from the front, floating upright, all wings spread out flat and symmetrical so that no wing covers another, small arms held a little away from the body, tail hanging straight down, mouth closed. Keep every shape, ornament, colour and surface pattern identical. Show only the solid creature, wings solid and not see-through, with empty space around it: no other animals, nothing in its hands, no detached pieces, floating parts, powder, particles, beams, smoke or floor effects. Even neutral studio light, plain mid-grey background.

(For an egg, replace the pose words with "hanging upright on its short twig". For the Baby, leave out the words about wings.)

## 8. Normal look

**Egg: Silklamp**
> Design a creature egg for a video game, the egg of a light moth. A plump cocoon in the shape of an egg, wound out of thick, glossy, cream-coloured silk strands, finger-thick, neat, layer over layer, hanging by a short golden thread from a dark crooked twig. Inside a lamp is burning, warm and golden, it shines through all the gaps, and in the middle, there where the strands lie the most thinly, stands a soft round glow like a small moon, the brightest point, in front of it the shadow of somebody very chubby, who is curled up and has got a finger on a switch. All round it a night garden. Little moths of light are circling it devotedly. On the twig next to it sits a tiny grey clothes moth in slippers, with a small suitcase, she is really on her way somewhere, she only wanted to have a quick look. That was in spring. Her mouth is open. Ohhh. Eye-level three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold and violet rim light, deep plum night background.

*Animation and VFX:* It gets brighter. Ohhh, go all of them. It gets darker. Ohh. Somebody in there is giggling. The clothes moth unpacks her suitcase.

**Baby: Glowgrub**
> Design a baby light moth for a video game. Cute and funny. A plump little grub in five round, soft, cream-coloured rings, with a big head, gigantic dark shining eyes, two short feathery antennae in violet, two tiny arms, and its last ring glows golden and warm like a light bulb. It has got into a kitchen, in the middle of the night, and has found it: the light switch. It is standing on tiptoe on a pile of pots, one finger on the switch, its other hand over its mouth, and its cheeks are as fat as balls with giggling. Somebody has been here before. On the floor stand five people in nightshirts with frying pans, blinking, in the very moment in which it has gone light again, and all five are just pointing at each other. The golden glow of its bottom, reflected in every one of the pans, is the brightest point. The small grey clothes moth sits on the lampshade, out of breath from flying there and back. Eye-level three-quarter view, whole creature from the antennae to the glowing tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold and violet rim light, deep plum night background.

*Animation and VFX:* Click. Dark. Clang. Click. Light: now they are standing differently. One of them is wearing a saucepan. Click. It has never had such a lovely evening.

**Grown: Lanternwing**
> Design a young light moth for a video game. Clever and dangerous. A fluffy moth with a thick cream-coloured collar and a cocoa-brown velvet body swoops down between the roofs of a town by night, its two large, round, solid wings, golden and plum with violet edges, folded like a fighter's, two small ones behind, on each a big round eye drawn, and these are looking at us, all four, angry, while its real eyes are looking somewhere else entirely. Its tail is a lantern of golden glass, swung far forward under its body, and from it breaks a ray, clean, wide, dazzling golden white, the brightest point, cutting through fog, chimneys and a tower clock. Golden dust draws the long loop of its flight in the air. Its feathery antennae are laid back. And over there, at the edge of the picture, quite harmless, an old street lamp is burning. Its real eyes have already gone round. Its mouth is open just a tiny bit. Three-quarter view from slightly below, dynamic pose, whole body, all wings and the tail lamp in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold and violet rim light, deep plum night background.

*Animation and VFX:* The beam moves on to the enemy, nearer, nearer. He shuts his eyes. Nothing. Bonk, he hears. Bonk. Bonk. He opens one eye. It has put its arms round the lamp post. Give us a moment, says the lamp post.

**Apex: Lumimoth**
> Design a great light moth for a video game, the key art of a final boss pet. Gigantic, gentle and overwhelming. In the darkest night, over a land in which all the lamps have gone out, somebody opens four wings, and it is morning. A moth as large as a cathedral, with a thick fur collar like a queen's, cream and gold, velvet body, four immense, solid wings like tapestries, plum, gold, cocoa brown, violet borders with scales as big as roof tiles, and on each wing one eye spot, round as a lake, golden, with a deep pupil, each of the four is looking at someone else, kindly. On its head a tall, feathery crown and two antennae like ferns of light. Its two small hands are folded. Its tail hangs down below as a lantern of golden glass, as large as a tower, and in it burns the lamp, warm, white-gold, the brightest point, and out of the whole wide darkness they come flying in streams, a million moths, like sparks, from every side. It is looking over its shoulder, a bit embarrassed: what have they all got to look at there? On its collar sits the small grey clothes moth, suitcase in her hand. Low camera looking up, seen almost from the front, all four wings fully spread and completely in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold and violet rim light, deep plum night background.

*Animation and VFX:* She has seen all the lamps in the world by now. She leans forward to its ear. It is you, she says. It looks at her. It laughs: me? No! It looks down at itself. It gets quite quiet. All the wings turn a very slow pink.

## 9. Mutations
The creature gets the mutation from its first serving of the food, or from a lucky roll. It keeps the mutation and the power, and the mutation grows with it. Each one has a shared set of moves, colours and a gain moment, and then its own look and its own animation at every stage.

| # | Mutation | Food | Power from that food | Idea |
|---|---|---|---|---|
| 1 | Overgrown | Bread Crumb | Crumb Toss | It is the Christmas tree. It is the middle of July. Nobody has had the heart to tell it. |
| 2 | Gilded | Taco | Shell Up | It has eaten the queen's coronation dress. The coronation is in ten minutes. Now it is the dress. |
| 3 | Toxic | Banana | Slip Kick | A glow stick. Somebody bent it: crack. Now it will shine until tomorrow at lunchtime, and until then nobody is going home. |
| 4 | Ancient | Noodles | Slurp | The spirit of the lamp. Three thousand years ago it flew in there, of its own free will. Please do not rub. |
| 5 | Frozen | Ice Cream | Frost Jab | No two snowflakes are alike. It cuts every one of them out by hand. It is winter. It is behind with them. |
| 6 | Mecha | Hot Sauce | Pepper Burst | The lamp with the motion sensor. If you do not move, it goes dark. You have been sitting still for a while now. |
| 7 | Voidtouched | Sushi | Blade Roll | A lamp that shines dark. If you switch it on, it is night in here. Do switch it off, please, it is only half past two. |
| 8 | Cosmic | Pizza | Cheese Wall | It flew round the lamp. The lamp was the sun. Now it is officially a planet. |
| 9 | Prismatic | Energy Soda | Sugar Rush | The shiny card. There is only one of it. And it is not for swapping. Not even for eleven others. |
| 10 | Celestial | Dragon Fruit | Dragon Breath | When somebody has an idea, a lamp goes on over his head. Somebody has to go there and switch it on. That is it. |

### 9.1 Overgrown (Bread Crumb)
**It is the Christmas tree. It is the middle of July. Nobody has had the heart to tell it.**

**Colours:** fir green #1F7A45, glow lime #CBFF3F, bauble red #E5283C, candle gold #FFC94D, bark #5A3A26.

**Everyday moves:** Idle: hums; everybody knows the tune. Walk: tinkles; loses needles. Run: the star slips; it straightens it. Eat: chocolate rings; off itself.

**Moment it gains the mutation (30 frames):** It is standing about in the garden; it itches; a needle; a second one; it is quite green all at once (1-12); a string of lights comes round the corner, round, round, round it, a bit tight; red baubles, plop, plop, plop, one on its nose (13-18); a star comes down from above, waits until it has pulled in its tummy, sits down on its head; somebody plugs it in; ohhh, says everybody; ohhh, it says; it is shining from top to bottom; it is thirty degrees in the shade (19-30).

**Its powers:** Bright Beam becomes the fairy lights, all four thousand, straight in the face. With programme seven: hectic. Crumb Toss and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its outline of a plump egg-shaped cocoon wound out of thick strands, hanging on a short holder, with light shining out from inside, and change the rest as described. The cocoon is wound out of thick fir garlands, deep green, dense, with cones, red ribbon goes round it in neat spirals, on it hang baubles, red, golden, shiny, and in each one is the whole room, bent. Lime-green fairy lights are glowing deep between the needles, and one in the middle glows most of all, lime white, the brightest point, it is twinkling, for somebody is tapping it from inside. It hangs on a hook in a loft, in the dust, between suitcases, a fan and an inflatable crocodile, through the skylight burns the midsummer sun. In front of it on a cardboard box marked XMAS, FRAGILE stands an old glass bauble with a crack, little arms, a hook as a hat. She has been in the box for the last eleven years, wrapped up in newspaper, for one does not hang up one with a crack in it. She has heard something. She has got herself out. She is smiling so much that one is afraid for the crack. Eye-level three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* Is it time already? she asks. The cocoon hums, very quietly, two notes. She hums the third. Hatch: all the lights at once, plop, plop, the garland unrolls right across the loft, and the baby sits there with a bow on, arms wide open: happy Christmas! Somebody downstairs turns off the lawn sprinkler.

**Baby**
> Redesign the grub in image 1. Keep it a plump little grub in five round rings, with a big round head, huge eyes, two feathery antennae, two tiny arms and a glowing round tail end, and change the rest as described. Cute and funny. The baby has been so good. A chubby little grub of five round fir wreaths, its bottom is a glowing lime-green bauble, its antennae are two candy canes, a red bobble cap with a white edge. It is lying on the beach. All round it are parasols, sunburnt people, ice cream, a volleyball in the air, everybody has stopped in the middle of a movement. It has rolled out a small red carpet, has put out a plate of biscuits and a glass of milk, has hung a sock on somebody's foot, he is still in it, and now it is lying beside it with both eyes squeezed shut, terribly asleep, so that he can come. One eye is not quite shut. The cracked bauble is hanging on its antenna, she has been hung up, at the front, there where one can see her. She is holding quite still from happiness. The lime light of its bottom, blinking with excitement, is the brightest point. Eye-level three-quarter view, whole creature from the antennae to the glowing tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* It hears steps in the sand. It snores louder. A child puts something on to the plate: a shell. A lifeguard: half a bread roll. In the end a whole mountain is lying there. The lifeguard hums something. Everybody hums. It is thirty-four degrees.

**Grown**
> Redesign the young moth in image 1. Keep it a fluffy flying moth with two large round front wings, two small back wings, a thick collar, two feathery antennae, two small arms and a lantern as its tail, and change the rest as described. Clever and dangerous. They wanted to take the tree down on the sixth of January. They never came back out of the living room. A young moth of dense fir branches breaks through a front window, sash, curtains, glass flying, its large round wings two fir hedges with needles like steel nails, red ribbon cracks round it like whips, on every branch a bauble, red, golden, and it is firing them: they burst like thunder and glitter remains. The antennae are two candy canes sharpened to points. A string of lights a hundred metres long is whirling round it, lime green, sparking, has already tied up a car, a removal man and a vacuum cleaner with a bow. The eye spots on its wings are gingerbread hearts with icing: YOU WERE NAUGHTY, it says there. Its tail is a lantern with a star in it, lime white, spitting sparks, the brightest point. The bauble with a crack in it is swinging at the very front, a tiny helmet on. Three-quarter view from slightly below, dynamic pose, whole body, all wings and the tail lamp in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* Click. All the lights off. The enemy is standing in the dark, and he smells it: oranges, cinnamon. It has got a list with it. It goes down it with one finger. It stops at a place. It looks at him. It gets longer, the list.

**Apex**
> Redesign the great moth in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic moth with four immense wings, one big round eye spot on each wing, a tall feathery crown and antennae, a mighty collar, two arms and a glowing lamp as its tail, and change the rest as described. Huge and overwhelming. There is one that is never taken down. It stands where nobody has got anybody who would put one up. A moth as large as a mountain wood in the summer night, for it is one: thousands of firs are the fur of its collar, its four giant wings are of dense dark-green branches, hung to the edges with lights, lime, golden, like a town seen from above, red baubles as large as houses, and in every one there is a room with a table laid. The four eye spots are four wreaths, with four candles, all of them lit. The crown is a tall, slightly crooked star of straw. On its fluffy arms it is carrying parcels, small ones, big ones, clumsily wrapped, it has done it itself. The lamp of its tail is a fat bauble of old glass, in it burns a light, lime white, warm, soft, the brightest point, it falls down on a very small house at the edge of a field of rye. The crickets are chirping. On its uppermost branch hangs an old bauble. The crack goes all the way round by now. A bit of sticky tape is holding her. Low camera looking up, seen almost from the front, all four wings fully spread and completely in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* In the house someone is sitting on his bed, a very old man, he has not been able to sleep for a long time. He looks out of the window. It is the third of August. He puts his slippers on. There is a chair out there, he sits down. The bauble leans forward a little, so that he can see himself in her: with the crack across his face he looks like a boy who is laughing. Oh, he says, are you all here already? They hum. He knows the text. Then someone rustles at the back, by the parcels: the enemy has already opened his.


### 9.2 Gilded (Taco)
**It has eaten the queen's coronation dress. The coronation is in ten minutes. Now it is the dress.**

**Colours:** brocade gold #F6BE3B, ermine cream #FFF5DC, royal velvet #6E1231, sapphire #2C4FC4, pearl #FFFFFF.

**Everyday moves:** Idle: let us be admired. Walk: with a train; eleven metres; four pages. Run: in these shoes? Eat: one glove; before dinner.

**Moment it gains the mutation (30 frames):** There is a dress on a stand, golden; it only wants to look; nibble, quite at the bottom, where nobody sees it (1-12); hm; silk; nibble; the hem, the sleeves, pearls crunch; it looks up; there stands an empty stand; it hears steps on the stairs; oh, oh, oh (13-18); it swallows, and it comes back out of it on all sides: brocade, ermine, lace, a train that unrolls through the whole hall; it gets up on to the stand; it does not move; the door opens (19-30).

**Its powers:** Bright Beam becomes the train. Eleven metres of brocade, one swing. The enemy curtsies. He does not know what has come over him. Shell Up and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its outline of a plump egg-shaped cocoon wound out of thick strands, hanging on a short holder, with light shining out from inside, and change the rest as described. The cocoon is wound out of golden brocade, with raised lilies, layer over layer, laced up at the front with silk ribbon like a bodice, an edge of cream-coloured ermine, pearls like dewdrops. It is hanging on a padded golden clothes hanger on a hook with a crown on it. There where the lacing gapes open a little, warm golden light breaks out, the brightest point, and one sees somebody in there chewing. A tailor's workshop by candlelight, bales of cloth, scissors, everything has got small round holes in it, also the curtain, also the chair, also the measuring tape. In front of it on a stool stands a pincushion, a round red velvet one with little legs, she has all her pins in her and has been sewing for four years without sleeping. She is holding one single golden thread. It was a dress when she looked down to thread the needle. Eye-level three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet red background.

*Animation and VFX:* She looks at the hanger. She looks at the thread. Burp, goes the cocoon, a button rolls out. She picks it up. Hatch: the lacing flies open, zip zip zip, brocade blossoms up to the ceiling like a rose, and in the middle of it sits the baby, in a small collar of lace, and picks its teeth with a needle. It fits, says the pincushion faintly.

**Baby**
> Redesign the grub in image 1. Keep it a plump little grub in five round rings, with a big round head, huge eyes, two feathery antennae, two tiny arms and a glowing round tail end, and change the rest as described. Cute and funny. The baby has been allowed to carry the ring. A chubby little grub of five golden, quilted rings, on each of them another pattern, ermine round its neck, a crown on its head that has slid down to its nose, its bottom glows golden through the lace. It is standing in the middle of a gigantic cathedral, on a red carpet, ten thousand people to the left and to the right, the organ is playing, and it is holding out a velvet cushion with both its little arms. There is a ring on it. That is to say: there was one. Its cheeks are very round. It has got its lips pressed tight together and is looking straight ahead, a bead of sweat is running down. The carpet behind it is missing from the door up to its feet. The pincushion is walking next to it, stiff, her smile sewn on. The golden light in its tummy, in which one sees, clear and round, the outline of a ring, is the brightest point. Eye-level three-quarter view, whole creature from the antennae to the glowing tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet red background.

*Animation and VFX:* With this ring, says the bishop, and reaches out. He reaches on to the cushion. The organ stops. Hic. It rolls down the nave, ting, ting, ting, right to the feet of the bride. She puts it on. It is still warm. All applaud. In the meantime the bishop's hat has gone.

**Grown**
> Redesign the young moth in image 1. Keep it a fluffy flying moth with two large round front wings, two small back wings, a thick collar, two feathery antennae, two small arms and a lantern as its tail, and change the rest as described. Clever and dangerous. Fashion week. Whoever is wearing the same as it goes home now. A young moth in flying golden brocade stalks along a catwalk in a storm of flash bulbs, hips, shoulders, that look, and at each step something is cut off: the wings are two cloaks with hems like scythes, ermine, sapphires in the eye spots, sparkling cold, the small back wings a bow that snaps shut. Its antennae are two pairs of tailor's scissors, snip, snip, the collar is a ruff of a hundred golden blades, turning. From its arms measuring tapes shoot out like snakes, they have already taken the measurements of everybody in row one. Every fabric in the hall is flying to it, jackets, curtains, trousers, everybody is standing there in striped pyjamas. The tail is a lantern on a pearl chain and blazes golden white, the brightest point. The pincushion stands on its shoulder and is throwing, two needles at a time, without looking. Three-quarter view from slightly below, dynamic pose, whole body, all wings and the tail lamp in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet red background.

*Animation and VFX:* Click. Dark. In the darkness, quite near, somebody is feeling the enemy's sleeve between two fingers. Hm, says a voice. Polyester.

**Apex**
> Redesign the great moth in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic moth with four immense wings, one big round eye spot on each wing, a tall feathery crown and antennae, a mighty collar, two arms and a glowing lamp as its tail, and change the rest as described. Huge and overwhelming. It was never finished. That is the secret of all the great things. A moth of gold, taller than the palace, with a train over the entire capital: brocade, velvet, silk, the four immense wings are four tapestries as large as fields, and in them, stitch by stitch, is everything that ever happened there, battles, harvests, weddings, a small dog that fell into the river and was fished out again, the four eye spots are of sapphires, pearls round about them like stars. The collar is ermine, high as snow on a mountain, the crown grows out of a hundred golden needles. On its fingers it wears thimbles. The lamp on its tail is a round glowing reel, from it runs one thread of pure light, white-gold, the brightest point, runs down, and through the eye of a tiny needle. There, on the edge of the train, sits a pincushion, faded, worn flat, there are hardly any pins left in her. She has been sewing on it for sixty years. Every night, after everybody has gone, a hole is nibbled in it. Every morning she darns it. Low camera looking up, seen almost from the front, all four wings fully spread and completely in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet red background.

*Animation and VFX:* I know that it is you, she says without looking up. The great one goes red under all that gold. I thought, it says, if it gets finished, you will leave. The needle stops. It is so quiet that one hears the velvet. She bites off the thread. There is a tiny empty patch, right in the middle. She sews something into it: something round, red, and beside it something with wings. So, she says, now it needs a second sleeve. That will take until spring. Then the enemy steps on the train.


### 9.3 Toxic (Banana)
**A glow stick. Somebody bent it: crack. Now it will shine until tomorrow at lunchtime, and until then nobody is going home.**

**Colours:** neon lime #B4FF1A, ultraviolet #8A2BFF, hot pink #FF3DA6, plastic white #F0F7E8, warehouse black #120F1A.

**Everyday moves:** Idle: nods; there is no music playing. Walk: on the beat. Run: where is the after-party? Eat: a lollipop; for the last nine hours.

**Moment it gains the mutation (30 frames):** It is standing there quite normally; somebody takes hold of it at the top and bottom (1-12); it bends; further; it looks at us: what are you do; CRACK, everything in it flows together; dark; then, from below, slowly, like in a glass: neon lime (13-18); its eyes; its antennae; BOOM goes something, far away, BOOM, BOOM; it nods; it nods harder; seven bracelets, sunglasses; the last bus has gone; it does not mind (19-30).

**Its powers:** Bright Beam becomes the bass. One does not hear it. One is it. The enemy's pudding has started to dance. Slip Kick and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its outline of a plump egg-shaped cocoon wound out of thick strands, hanging on a short holder, with light shining out from inside, and change the rest as described. The cocoon is wound out of glowing plastic tubes, neon lime, ultraviolet, hot pink, finger-thick, bent round and round, liquid light is flowing in them, bubbling. It hangs on a hook in an old warehouse, over a puddle, on concrete, posters peel off the wall, behind it hang loudspeakers like cupboards. At the front one tube has just snapped, there the light runs together in a knot, lime, dazzling, the brightest point, something behind it is bobbing up and down. BOOM, one sees it: the puddle has rings. In front of it stands a small orange earplug of foam, short legs, a dressing gown over his arm. He lives next door. It is four in the morning. He has got to be up at six. He has come over to ask, quite politely, whether one could perhaps turn it down a bit. He has written it down in case he does not get it out. Eye-level three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* Excuse me, he says. BOOM. Excuse me! BOOM. He holds up the note. Hatch: CRACK, all the tubes break at once, lime rain, smoke, a drop, everything stops for one second, and into the silence, quite small, says the baby: what? Then the beat comes in.

**Baby**
> Redesign the grub in image 1. Keep it a plump little grub in five round rings, with a big round head, huge eyes, two feathery antennae, two tiny arms and a glowing round tail end, and change the rest as described. Cute and funny. The baby is at its first concert. It is the concert. A chubby little grub, see-through rings full of glowing lime, a pink one, a violet one, its bottom is pounding with light, headphones as large as its head, bracelets up to its shoulders. It is standing on a loudspeaker which is ten times as big as it is, and with each beat it is lifted into the air, its cheeks fly up, its eyes too, it comes down half a beat later. It has got a whistle in its mouth. It has been awake for fifteen hours and has never felt better, there is only one eye that has already gone to bed. In front of the stage dances everything that was asleep a moment ago: a bin, two pigeons, a grandma in a nightie, she can really do it. Next to it, arms up, the small orange earplug has been carried on to the stage, he does not want to be here, his left foot has just twitched. The lime light in its tummy, exactly on the beat, is the brightest point. Eye-level three-quarter view, whole creature from the antennae to the glowing tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* The earplug looks at his foot. He holds it still with both hands. Now it is the other one. The baby has seen it. It takes off its headphones and puts them on him. Ah, he says. Then: louder!

**Grown**
> Redesign the young moth in image 1. Keep it a fluffy flying moth with two large round front wings, two small back wings, a thick collar, two feathery antennae, two small arms and a lantern as its tail, and change the rest as described. Clever and dangerous. Neighbours have complained. The neighbours have been turned up. A young moth of neon tubes and black smoke crashes through the roof of a power station, its large round wings are two bent, buzzing neon signs, lime and violet, they flicker, bang, the eye spots are loudspeakers, black funnels, pounding, with each beat a ring runs through the air that bends lamp posts. The antennae are two whips of hot-pink light, drawing burning signs that stay there. The collar is a wreath of glow sticks, splintering, spurting. Under it a street full of people is being thrown into the air in time, cars as well, a tram, everything comes down again at the same moment, BOOM. Its sunglasses are cracked, behind them two lime eyes turn like fans. The laser from its tail lamp, thin, lime white, cuts the clouds into strips, the brightest point. The earplug hangs from its ear on a string and is conducting. Three-quarter view from slightly below, dynamic pose, whole body, all wings and the tail lamp in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* Click. Off. The silence before the drop. The enemy hears his own blinking. His knee twitches. Do not do it, he says to his knee. Do. Not.

**Apex**
> Redesign the great moth in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic moth with four immense wings, one big round eye spot on each wing, a tall feathery crown and antennae, a mighty collar, two arms and a glowing lamp as its tail, and change the rest as described. Huge and overwhelming. The party that has gone on for so long that nobody knows any more whose birthday it was. A moth of light hangs in the smoke over an old empty industrial town, and the town is dancing: cranes swing, chimneys nod, windows light up in rows. Its four giant wings are of thousands of glass tubes, neon lime, ultraviolet, pink, running as waves from the inside to the outside, in the eye spots turn four gigantic loudspeaker cones, slowly now. The crown is a mohican of antennas and lasers, the collar a bank of fog, glowing from inside. On its arms bracelets clink, a hundred thousand of them, from everybody who was ever there. The lamp at its tail is a single big glow stick, as tall as a tower, lime white, the brightest point. Only at the bottom, one has to look very closely, it has already gone a bit darker. A glow stick gets one night. The sky at the edge is getting grey. On the desk stands an earplug, grey, squashed flat, a dressing gown over his arm. He never did get up at six. He has been here for forty years. Low camera looking up, seen almost from the front, all four wings fully spread and completely in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* It has seen the grey too. One more? it asks. Its voice is so quiet. He looks at all the records. He takes out one that he has never played, a piano, quite slow. All of them down there put their arms round each other, the pigeons, the grandma, the cranes. It gets darker, tube by tube, violet, pink. It does not even notice, it has got its head on his shoulder. He pulls the dressing gown over it. So, he says, now we are quiet. In the freezer it will keep until Saturday. Then the enemy comes in with a megaphone: IS IT OVER YET?


### 9.4 Ancient (Noodles)
**The spirit of the lamp. Three thousand years ago it flew in there, of its own free will. Please do not rub.**

**Colours:** old brass #B8893A, desert rose #D98E6A, smoke aqua #46F0DE, lapis #274B9C, sand #EBD3A2.

**Everyday moves:** Idle: only its feet look out of the lamp. Walk: carries the lamp on its back; like a snail. Run: somebody has got a cloth. Eat: in the lamp; door shut.

**Moment it gains the mutation (30 frames):** It is flying through a desert; there is something lying in the sand; it glints; it is a lamp; ohhh (1-12); it lands; it goes round it once; it looks in through the spout; it is so beautiful in there; it presses its head in; its shoulders; plop, gone (13-18); silence, sand, three thousand years; somebody rubs it with his sleeve; aqua smoke shoots out, a turban, crossed arms, a mighty voice: WHO; oh, it says, you want something; and it was just so cosy (19-30).

**Its powers:** Bright Beam becomes a wish that is granted at once, so that there is peace. The enemy had said that he wished he were somewhere else. Slurp and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its outline of a plump egg-shaped cocoon wound out of thick strands, hanging on a short holder, with light shining out from inside, and change the rest as described. The cocoon is wound out of old brass wire and strips of cloth with worn lapis-blue patterns, bellied like an oil lamp, at the top a little pointed lid, on the side a curved spout, a handle like an ear. It is lying half sunk in the sand of a cave full of treasures, and is the only thing there that has not been dusted. From the spout curls smoke, thin, aqua, and there where it comes out burns a small steady flame, aqua white, the brightest point, and if one bends down, one sees through the spout a tiny living room: a carpet, cushions, a samovar, somebody in slippers with his legs up. A door sign hangs out: PLEASE DO NOT RUB. In front of it stands a gerbil, a small merchant with a fez and a cart full of odds and ends, and he is holding a cloth in his paw. He would like to sell it. One gets twice as much if it shines. He cannot read. Eye-level three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* He breathes on it. He rubs. Only a little spot. Two eyes look out of the spout. The spout is shut, from inside. He rubs harder. Hatch: PFFFF, smoke up to the roof of the cave, thunder, lightning, a giant shadow; and when it clears, a baby in a bathrobe is standing there, hands on its hips, and says, very sleepily: what.

**Baby**
> Redesign the grub in image 1. Keep it a plump little grub in five round rings, with a big round head, huge eyes, two feathery antennae, two tiny arms and a glowing round tail end, and change the rest as described. Cute and funny. The baby has three wishes to give away and would like to get it over with. A chubby little grub in five brass rings with fine patterns, a much too large turban with an aqua feather, a tiny waistcoat, its tail end turns into smoke, which goes into the lamp like into a sleeping bag. It is yawning. Its arms are crossed, one eye is shut. In front of it stands the gerbil, very excited, he has written a list, it is as long as he is. He has already said: oh, I would so like a coffee. That was one. He has said: no, wait, that did not count! That was two, now it did not count. He is standing there with his cup, now an empty one, and he is pressing both paws on to his mouth, his eyes are gigantic, he has one left. He must not say a thing now. Nothing at all. The aqua flame on the tip of the spout is the brightest point. Eye-level three-quarter view, whole creature from the antennae to the glowing tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* The baby waits. It looks at a very small sundial. The gerbil thinks. His face goes red. He would like. He would so like. I wish, he says, I could make up my mind. Pling. It is back in the lamp.

**Grown**
> Redesign the young moth in image 1. Keep it a fluffy flying moth with two large round front wings, two small back wings, a thick collar, two feathery antennae, two small arms and a lantern as its tail, and change the rest as described. Clever and dangerous. Whoever rubs the lamp gets what he has coming to him. A young moth of living brass shoots out of a tiny lamp, getting bigger and bigger, smoke, aqua, thick as ropes, pulls it out behind it, its large wings are two swinging gates from an old palace, engraved with stars, camels, warnings, their edges curved like sabres. The eye spots are lapis-blue amulets, they are looking to all sides. Its collar is a necklace of coins and seals, all of them broken. Round it whirls a sandstorm in which whole markets are flying, carpets, pots, minarets, a very surprised elephant. In its crossed arms it is holding three burning signs: 1, 2, 3, two of them have gone out. Its tail is the lamp itself, red-hot, and in its spout burns aqua-white light, the brightest point. The gerbil is sitting on his cart in the middle of the storm, the only one with a cup of coffee. Three-quarter view from slightly below, dynamic pose, whole body, all wings and the tail lamp in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* Click. The enemy has thought of something very clever. I wish, he says, for a thousand more wishes! The third sign burns up. It smiles, for the first time. Granted. You have to grant them, it says, and hands him the lamp.

**Apex**
> Redesign the great moth in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic moth with four immense wings, one big round eye spot on each wing, a tall feathery crown and antennae, a mighty collar, two arms and a glowing lamp as its tail, and change the rest as described. Huge and overwhelming. Three thousand years long, everybody wished for something. The palace, the princess, the gold. They all went away with it, and it did up the lid again from inside. Over a sea of dunes in the moonlight rises a moth of brass and smoke, as high as a storm front, green with age in the grooves, its four gigantic wings are domes, gates, lattice windows with light behind them, a whole city of a thousand and one nights opened out flat, the four eye spots are lapis-blue courtyards with a fountain in each. The turban is a tower of cloth with an aqua plume for a crown. The arms are crossed, its look goes a long way over everything. Its body becomes smoke below, aqua, long, thinner and thinner, turning, and at the end, in the sand, stands a lamp as small as a shoe, and in its spout burns the flame, calm, aqua and white, the brightest point. Next to it sits a gerbil. His fez has no tassel any more. He has got one wish left. He had never been able to make up his mind. Low camera looking up, seen almost from the front, all four wings fully spread and completely in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* I have got it now, he says. The storm goes quiet. He is a bit embarrassed. What would you wish for? The giant looks at him. Nobody has ever asked that. It has been looking for the answer for so long that the moon has moved on. Visitors, it says. Not ones with a cloth. The gerbil nods: I wish that. The lid goes open. It is much larger inside than one thinks. Two cushions. He takes his shoes off. On the door there is now: PLEASE KNOCK. It is the enemy. He is rubbing.


### 9.5 Frozen (Ice Cream)
**No two snowflakes are alike. It cuts every one of them out by hand. It is winter. It is behind with them.**

**Colours:** paper ice #DDF3FF, cut blue #7CC8FF, midnight #12296B, glue-pot red #F2475A, silver #FFFFFF.

**Everyday moves:** Idle: snip, snip, snip. Walk: through the clippings; up to its knees. Run: it is snowing in Norway already; they are not finished! Eat: with the scissors in its hand; peas; one at a time.

**Moment it gains the mutation (30 frames):** One flake lands on its nose; it looks at it, cross-eyed; six points, stars in it, tiny hooks; ohhh (1-12); who makes something like that; a slip of paper falls from the sky: WE ARE LOOKING FOR STAFF; it has already got the scissors in its hand; frost runs along its wings, folds them, once, twice, snip, snip, snip (13-18), it unfolds them: a pattern, as fine as lace, all white; ohhh; good, says a voice, seven billion more by tomorrow morning, please, and none of them twice (19-30).

**Its powers:** Bright Beam becomes a flurry, all of them with six sharp points. Each one is unique. The enemy has got no time to appreciate it. Frost Jab and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its outline of a plump egg-shaped cocoon wound out of thick strands, hanging on a short holder, with light shining out from inside, and change the rest as described. The cocoon is folded out of ice-thin, stiff, white-blue paper, layer on layer, and has been cut out everywhere, hundreds of small stars, hearts, zigzags, so that it is one single lace, and through it light is falling, cyan white, throwing patterns on to all the walls. In the middle is a round window, a snowflake as large as a plate, there it is lightest, the brightest point, and behind it one hears: snip, snip. It hangs in a workshop in a cloud, on a line with pegs, next to a thousand others drying there. Mountains of paper scraps, a pot of glue, a clock, a calendar on which there is a big red cross: TODAY. In front of it stands a small snowflake with a satchel. She is looking for work. She is crooked. She has got five points. In every place where she has asked, somebody has counted, very politely, and has then looked a bit sad. Eye-level three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* She knocks. Snip, goes something, and stops. An eye in the window. It counts. One, two, three, four, five. It counts again. Hatch: snip, right round, the front falls out like a paper door, light, a thousand flakes, and the baby stands there, scissors in its fist, glue in its hair, out of breath: can you hold this?

**Baby**
> Redesign the grub in image 1. Keep it a plump little grub in five round rings, with a big round head, huge eyes, two feathery antennae, two tiny arms and a glowing round tail end, and change the rest as described. Cute and funny. The baby has made its first one, all by itself! A chubby little grub of five folded paper lanterns, white and ice blue, small antennae of paper lace, glue on its cheeks, its bottom glows cyan through a pattern of hearts. Its scissors have got rounded tips, they are red, it needs both hands and one foot for them. All round it the workshop is under scraps up to the window. It has folded, cut, stuck out its tongue, for three days. Now it is unfolding it, very slowly, and holding it up, higher, eyes shining: it is a hole. It is one very large hole with a bit of paper round it. It was the tablecloth. It is looking through it at us: look! Beside it sits the snowflake with five points, on the glue pot, and is holding the ladder, the plans, the tea. The cyan light that falls through the hole on to both of them is the brightest point. Eye-level three-quarter view, whole creature from the antennae to the glowing tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* It hangs it out. It is snowing, over a village, one single flake, as large as a football pitch. It sinks down very slowly, lays itself round the church tower. All the people are standing in the hole. It is the only place where it is not snowing. They are applauding.

**Grown**
> Redesign the young moth in image 1. Keep it a fluffy flying moth with two large round front wings, two small back wings, a thick collar, two feathery antennae, two small arms and a lantern as its tail, and change the rest as described. Clever and dangerous. Delivery time: midnight. It is a quarter to. Whoever gets in its way now will be folded. A young moth of knife-sharp paper ice shoots along through a night sky, its large round wings are two snowflakes, five metres across, six points each, serrated, turning, whirring like saws, and whatever they touch is cut into a pattern: a cloud is lace, an iron bridge a garland, a row of lamp posts are holding hands. The antennae are two long pairs of scissors, open, shut. The collar is a flurry of clippings, sparkling. Behind it on a hundred strings it pulls sacks, bulging, marked: ALPS. CANADA. YOUR SCHOOL. Its tail is a lantern of cut-out ice, and the light throws, dazzling, white and cyan, the brightest point, a gigantic star over the whole valley. Five-Points is riding on the first sack, a list in her hand, a pencil behind one of her points, shouting out the places. Three-quarter view from slightly below, dynamic pose, whole body, all wings and the tail lamp in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Click. Snip. Snip, snip. The light goes on again. The enemy is standing there. He looks down at himself. He has got a fringe. He has got eleven arms, they are all holding hands. He unfolds.

**Apex**
> Redesign the great moth in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic moth with four immense wings, one big round eye spot on each wing, a tall feathery crown and antennae, a mighty collar, two arms and a glowing lamp as its tail, and change the rest as described. Huge and overwhelming. It has never sent out two that were alike. It has kept a list, since the first winter. It could prove it. Over a world that is waiting, dark, brown, quite quiet, with noses against the windows, a moth of paper ice spreads its wings, so large that they go from one horizon to the other: four gigantic, cut-out stars, white, cyan, blue behind, fine as frost at the edges, solid like glass, and in the pattern of each wing, if one looks for long enough, there are woods, stags, children on sledges, a small house with smoke. The four eye spots are four perfect snow crystals. The crown is of icicles and paper lace, the collar a mountain range of scraps. Its fingers are full of plasters. It is holding the scissors, silver, worn thin, and has not cut for an hour, for the lamp on its tail, white and cyan, the brightest point, is shining on an empty table: it cannot think of one any more. It has done them all. Every shape there is. On the edge of the table sits a snowflake with a satchel. She has swept up here for a thousand winters. Low camera looking up, seen almost from the front, all four wings fully spread and completely in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* It is not going to snow, it says, and lays its head on the table. She puts away the broom. She gets up on to the white paper and lies down on it, arms out, all five. She has always been a bit ashamed of them. Draw round me, she says. It looks at her. It counts. It has gone right through the list: six, six, six, six. Snip. That night the children stand out there with their tongues out, and one of them holds up a glove: look, a star. The enemy has got one just like it. That cannot be. It gets out the list.


### 9.6 Mecha (Hot Sauce)
**The lamp with the motion sensor. If you do not move, it goes dark. You have been sitting still for a while now.**

**Colours:** housing grey #48525F, sensor cyan #2DE6FF, status red #FF3645, floodlight #FFFFFF, asphalt #14181D.

**Everyday moves:** Idle: goes out. Walk: goes on. Run: on, on, on, on, on. Eat: chews; if it chews too slowly, it is in the dark.

**Moment it gains the mutation (30 frames):** It holds quite still; click, dark; hey; it lifts an arm; click, light (1-12); it puts the arm down; it waits; click, dark; it waves with both arms; light; aha; steel plates fold over its wings, a round white glass eye in the middle of its forehead, red dot (13-18), cyan rings feel their way through the room; a leaf falls: LIGHT; a cat: LIGHT; it turns its head round to us; we are not moving; it is not moving; a long time; our nose is itching (19-30).

**Its powers:** Bright Beam becomes the floodlight over the garage. The enemy had only wanted to go to the bins, in his dressing gown. Pepper Burst and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its outline of a plump egg-shaped cocoon wound out of thick strands, hanging on a short holder, with light shining out from inside, and change the rest as described. The cocoon is wound out of thick grey cable, neat like on a drum, bolted with steel straps to the wall over a garage door. In the middle sits a white glass dome like a fly's eye with a hundred facets, behind it cyan light, waiting, the brightest point, and in it a pupil that has just moved to the left. A little red lamp: ready. It is night, a yard, dustbins, a bicycle. All round it lie sleeping things in the half-dark. In front of it, exactly in the middle of the yard, stands a small duck. She is made of concrete. Somebody put her there in 1987 and has forgotten about her. She is looking straight ahead, with a chip in her beak. She cannot move. Each evening somebody goes past, it gets light, for forty seconds, she sees everything then: the wall, the rhubarb, her shadow, long. Then it is dark again. She counts along. Eye-level three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* Thirty-eight. Thirty-nine. Forty. Click. The pupil looks for something in the yard. There is only a duck. A moth flies past: light! The duck is happy, one cannot see that. Hatch: the straps burst, the cable whirls off, the baby drops on its head, floodlight on, it has seen her, it waves. She does not wave back. Click. It waves again.

**Baby**
> Redesign the grub in image 1. Keep it a plump little grub in five round rings, with a big round head, huge eyes, two feathery antennae, two tiny arms and a glowing round tail end, and change the rest as described. Cute and funny. The baby is playing statues with somebody who is very good at it. A chubby little robot grub in five grey steel rings, two small radar dishes for antennae, one big cyan sensor eye and one small one, its bottom is a floodlight with a grille, red dot. It is standing in the yard on one leg, arms out, mouth open, exactly like it was when the music stopped, and is trembling all over with holding still. In front of it stands the little concrete duck. She is not trembling. She is not blinking. For three hours. It has never met anybody who is so good. It has already lost eleven times and has put a dandelion chain round her neck every time as a prize, only the beak still looks out. Its lamp is flickering: if it does not move at once, it goes dark. A drop of sweat, cyan white in the floodlight, on the tip of its nose, is the brightest point. Eye-level three-quarter view, whole creature from the antennae to the glowing tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* The drop falls. Plip. LIGHT! Oh no. It has lost. It picks a dandelion. It sits down beside her, breathes out, leans against her, a tiny bit. She is still warm from the sun. Click. It leaves it dark, this time.

**Grown**
> Redesign the young moth in image 1. Keep it a fluffy flying moth with two large round front wings, two small back wings, a thick collar, two feathery antennae, two small arms and a lantern as its tail, and change the rest as described. Clever and dangerous. It does not see you. It sees that you are moving. So please, now: do not. A young moth of steel hovers in a pitch-black hangar, housing grey, two mighty round wings of hinged floodlights, each with a hundred glass eyes, all of them dark, only on its forehead one lens turns, cyan, humming, and lays a fan of thin rays through the darkness, one sees them creeping over crates, chains, an aeroplane, higher, toward us. Red dots are gathering in the depth, dozens, dancing, looking for something. Its antennae are two radar dishes, the collar a wreath of security cameras, their necks stretched out like geese. One wing has caught something: there it stands in full light, a mouse with cheese, both hands up, and over her head hangs a siren. The beam that is holding her, white with a cyan edge, is the brightest point. On its back sits the concrete duck, she is as calm as ever, she is its chief. Three-quarter view from slightly below, dynamic pose, whole body, all wings and the tail lamp in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* Click. Dark. The enemy is a clever one, he is standing there like a pillar. One minute. Two. It hovers in front of his face, he feels its fan on his cheeks. It is quite sure that there is nobody here. It turns to go. Hatschi, says the duck. She cannot actually do that.

**Apex**
> Redesign the great moth in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic moth with four immense wings, one big round eye spot on each wing, a tall feathery crown and antennae, a mighty collar, two arms and a glowing lamp as its tail, and change the rest as described. Huge and overwhelming. The light only ever went on for those who were on their way to somewhere. It did not know that somebody was there all the time. A moth of steel as large as the night over a town, and it is the light of the town: its four gigantic wings are made of street lamps, stadium floodlights, headlights, windows, ten thousand of them, all of them asleep, only where somebody is walking down there, a late nurse, a cat, a baker, a lamp goes on, moves along with him, goes out behind him, one sees their paths run across its wings like shooting stars. The four eye spots are lenses as wide as squares, cyan, attentive. The crown is of aerials, red lights on their tips. The lamp on its tail is an old one, a round one with a wire grille, out of the first yard in which it ever hung, white and cyan, the brightest point, it is shining on one single spot, and it has not gone out for a long time. In the light stands a duck of concrete. Moss on one wing. The chip in her beak has got bigger. Weeds have grown up all round her. The house has been empty for years. Low camera looking up, seen almost from the front, all four wings fully spread and completely in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* The programme says: forty seconds. Nobody moves. The programme says: off. It has pulled out that wire itself. It knows how long the night is: it has counted along with her. Snow falls on her head; it warms it away. And one morning, nobody knows how, a small child is standing there, with a sucked thumb, looks at her, lays its arms round her neck, and carries her home. She is heavy. It lights the way for them, lamp by lamp. In the hall, behind the door, for one moment, in the dark, a concrete tail wags. LIGHT! The enemy is waving at a taxi.


### 9.7 Voidtouched (Sushi)
**A lamp that shines dark. If you switch it on, it is night in here. Do switch it off, please, it is only half past two.**

**Colours:** unlight black #05050B, violet dusk #3C2063, eye magenta #FF2F9E, negative cream #EDE3F2, ash #837A94.

**Everyday moves:** Idle: a dark patch by the window; it is warm there. Walk: the day goes out in front of it and on again behind it. Run: a cloud passes the sun; there are not any clouds. Eat: only the shine off things.

**Moment it gains the mutation (30 frames):** It finds a lamp it does not know; it is switched off; so how can it be glowing? (1-12); it pulls the little chain, click; out of the bulb falls darkness, a neat round cone, on to the table, on to its hands; they are gone; it pulls again: hands (13-18); click, ohhh; click; it climbs into the cone, turns round in it as if under a shower, black runs down its wings like ink; in the dark four eyes go open that it did not have before; it comes out; it has kept it on (19-30).

**Its powers:** Bright Beam becomes a ray of night, sharp at the edges. Where it hits, one sees stars. The enemy as well. Blade Roll and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its outline of a plump egg-shaped cocoon wound out of thick strands, hanging on a short holder, with light shining out from inside, and change the rest as described. The cocoon is wound out of threads of pure black, smooth, silky, they swallow every light, one sees only the violet edges. It hangs on a cord from the ceiling like a lamp, in a bright, sunny nursery at midday, and round it is evening: a round cone of darkness falls from it, sharp as if cut out, on to the carpet, and in it, only in it, it is night, with a small moon, a cricket and fog. A little chain hangs down. Between the threads there is a gap, in it burns a hot magenta ring, the brightest point, its middle is black: somebody is looking out who is just getting up. At the edge of the dark patch stands a match. A thin one, with a red head, a little coat, a handkerchief. She has one single light in her, and she has saved it for fifty years for an emergency. She is standing with the tips of her toes exactly on the line. Half past two, says her left foot. Midnight, says the right one. Eye-level three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* She puts her foot back. She puts it in again. Something in there puts a foot next to it. Hatch: the little chain pulls itself, click; the sun goes out, everywhere; one hears silk rustling; click; sun; the cocoon is empty; the match is holding somebody's hand.

**Baby**
> Redesign the grub in image 1. Keep it a plump little grub in five round rings, with a big round head, huge eyes, two feathery antennae, two tiny arms and a glowing round tail end, and change the rest as described. Cute and funny. The baby is afraid of the light. Mum always has to leave the dark on. A chubby little grub, black as velvet, violet shimmer in its folds, two antennae like soot, enormous magenta eyes, and its bottom is a lamp that shines black. It is lying in a cot in a sunny room at midday, the blanket up to its nose, everything is dazzlingly bright, a teddy, building bricks, a jolly yellow sun on the wallpaper, and it is looking under the bed, very worried: something bright could be there. On the bedside table stands its night light. It is casting a small, round, soft, cosy patch of night across the pillow, there is a star in it. The match in her little coat is sitting on the edge of the bed, she is reading it a story, the kind with a nice cave. The magenta gleam in its large damp eyes is the brightest point. Eye-level three-quarter view, whole creature from the antennae to the glowing tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* And if the sun comes in? it asks. Then I will be there, says the match. She draws the curtain. It gets dark. Ahh. It pulls her in under the blanket. Do not switch on, will you? it mumbles. She holds her red head very still.

**Grown**
> Redesign the young moth in image 1. Keep it a fluffy flying moth with two large round front wings, two small back wings, a thick collar, two feathery antennae, two small arms and a lantern as its tail, and change the rest as described. Clever and dangerous. Close your eyes. Now open them. It has not helped. A young moth of unlight flies through a sunny town at midday, and behind it is night: a broad, sharp-edged track of it runs across houses, squares, people, on the left side of the street they are eating ice cream, on the right side they have got nightshirts on. Its large round wings are cut out of the day like holes, violet at the edge, in them the eye spots, hot magenta, wide open, each with an eyelid, and they are blinking one after another. The collar is of soot, falling upward. The antennae are two cracks in the air. All the shadows in the town have got up from the ground, thin, long, polite, and are walking to it, and the people without a shadow look at their feet. Its tail is a lamp with a black bulb, and round it stands a burning magenta rim like round a sun that somebody is standing in front of, the brightest point. The match runs along the line between day and night, her head held in both hands. Three-quarter view from slightly below, dynamic pose, whole body, all wings and the tail lamp in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Click. The enemy knows this one: now it gets dark! He grins, he has got a torch, he switches it on. Out of the torch comes something black. It is getting longer. It bends round the corner, taps him on the shoulder from behind.

**Apex**
> Redesign the great moth in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic moth with four immense wings, one big round eye spot on each wing, a tall feathery crown and antennae, a mighty collar, two arms and a glowing lamp as its tail, and change the rest as described. Huge and overwhelming. Somebody has to look after the dark. They have put so many lamps in it. There is hardly any left. Over a city that never goes out, billboards, headlights, windows, white up to the sky, sinks down a moth, so black that it looks as if there were a piece missing, four gigantic wings, violet along the edges like the last strip after sunset, and wherever its shade falls, neon goes out, and one sees for the first time: stars, thousands, they are in its wings, they had always been there. The four eye spots are four quiet magenta moons with half-closed lids. The crown is of night fog and feathers of soot, owls live in it, the collar is full of bats, hedgehogs, everything that no longer knew where to go. In front of its chest its hands are holding a small lamp with a little chain, its bulb shines black and soft, a magenta ring round it, the brightest point. On its thumb sits a match. Her coat is patched, her head has gone pale. Fifty years more. She still has got it. Low camera looking up, seen almost from the front, all four wings fully spread and completely in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* It is not doing well. It has a hole in one wing, there is an advertisement showing through. They always switch something on again, it says. I do not find my way any more. She looks at it, she who has only the one. She has saved it for an emergency. She has always thought that that would be something for herself. She strikes herself on the edge of the lamp: tshhh. So small, so golden. Not to drive it away: only so that it can see where home is. All the owls look. In the town somebody goes to the window, sees a tiny light in so much night, and switches off his own, to see it better. Then the next one. She blows herself out, just in time. She has got half left. The enemy presses the switch. He presses it again.


### 9.8 Cosmic (Pizza)
**It flew round the lamp. The lamp was the sun. Now it is officially a planet.**

**Colours:** orbit navy #11174E, sun white #FFFFFF, ring cyan #63E2FF, storm rose #F28BC4, moon cream #F5E9C8.

**Everyday moves:** Idle: turns; it is Tuesday on its back. Walk: round; three hundred and sixty-five days. Run: leap year. Eat: small moons; dunks them in the ring.

**Moment it gains the mutation (30 frames):** It sees a light, a really big one, a long way off; ohhh (1-12); it flies there; it flies for four million years; it is so lovely and warm; it wants to go right up to it; it always goes past it by a bit; round; again; round (13-18); it goes blue, clouds collect on its back, a storm as large as a sea, a ring lays itself round its tummy, two moons come along, are they yours? Somebody looks through a telescope, writes something down: number nine; it has got a certificate; it has got gravity (19-30).

**Its powers:** Bright Beam becomes a sunrise. All of it, in one second, from close up. The enemy has not had breakfast yet. Cheese Wall and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its outline of a plump egg-shaped cocoon wound out of thick strands, hanging on a short holder, with light shining out from inside, and change the rest as described. The cocoon is wound out of bands of cloud like a gas planet, navy, rose, cream, in slow stripes, in them a round red-pink storm is turning, and round its middle floats a thin, shining cyan ring of ice crumbs. It does not hang on anything, it is floating in space, tilted slightly, and two tiny moons are going round it, one of them is pulling a face. From the storm in the middle breaks light, white, cyan, the brightest point, like from a peephole, somebody is breathing on it from inside and wiping it. Far behind burns the sun, one sees which way the thing would like to go. In front of it hovers a very small, grey-brown, bumpy planet with a heart-shaped patch, no larger than a football, with a face, a woolly hat and a cardboard sign: EX. It used to be the ninth. They sent it a letter. It has remained in the queue, in its old place, right at the back. It is so cold there. Eye-level three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Is this place free? asks something out of the cloud. The little one moves up a bit. It had been keeping it free. Hatch: the stripes whirl faster, the ring gets wider, PLOP, light over half of space, and the baby wobbles out, drops straight down into an orbit, whee, and the two moons run behind it: wait for us!

**Baby**
> Redesign the grub in image 1. Keep it a plump little grub in five round rings, with a big round head, huge eyes, two feathery antennae, two tiny arms and a glowing round tail end, and change the rest as described. Cute and funny. The baby has got a moon and is so proud of it. A chubby little grub, five rings in five colours of cloud, navy, rose, cream, violet, blue, with tiny storms on them, a cyan ring round the tummy like a swimming ring, slightly askew, its antennae are two comet tails. It is flying round the sun with its tongue out, at full tilt. Its moon is a potato. It is a real one, somebody lost it. It has painted a face on it, given it a name, and is looking round after it with every turn, to see whether it is still coming. On its back live eleven people. They are standing there with umbrellas, sunglasses, skis, for on it there is winter, summer and winter again every four seconds, they are waving. The small, grey ex-planet with the woolly hat is flying along next to it on the outside, puffing, he is showing it how one takes the bends. The white-cyan sunlight on its nose is the brightest point. Eye-level three-quarter view, whole creature from the antennae to the glowing tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Look, it shouts, no hands! It lets go of gravity. The potato is off. The eleven people are off. The little one sighs, goes and collects them all in his hat. He used to have a moon himself. He still has. It is hiding behind him, shy.

**Grown**
> Redesign the young moth in image 1. Keep it a fluffy flying moth with two large round front wings, two small back wings, a thick collar, two feathery antennae, two small arms and a lantern as its tail, and change the rest as described. Clever and dangerous. Whoever comes too close stays for ever. It has got four hundred of them now. A young moth, as large as a world, comes round the edge of the sun, dark at the front, a burning line of light round its fur, two mighty round wings of storm, bands of cloud, rose, navy, cream, in them the eye spots are whirling, two hurricanes, each could swallow the Earth, and are looking. Its ring is a disc of ice and rock, cyan, razor-sharp, whirring, tilted for the strike, and has just cut a rocket into very neat slices. Round it hurtles everything that it has caught: moons, comets, satellites, a sofa, half a ship, the enemy's shoes, all in good order, in lanes. The antennae are two tails of comets. Behind it flares the sun, dazzling, white with a cyan ring, the brightest point, at the very edge, just at this moment. The small ex-planet is swinging round it like a stone in a sling, hat down over his ears. Three-quarter view from slightly below, dynamic pose, whole body, all wings and the tail lamp in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Click. Eclipse. It has moved in front of the sun. It gets cold. In the darkness the enemy feels that he is getting lighter. First his hair. Then his feet. Oh, he says. He is going round. It is a very beautiful view. In fourteen years he will be coming past here again.

**Apex**
> Redesign the great moth in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic moth with four immense wings, one big round eye spot on each wing, a tall feathery crown and antennae, a mighty collar, two arms and a glowing lamp as its tail, and change the rest as described. Huge and overwhelming. They all only ever wanted to get to the light. It is the only one that has asked who is at the back, where it does not reach. In the black depth stands a moth, larger than all the giants there, and it has spread out its four wings round a whole solar system, like round a candle in the wind: navy with bands of cloud, rose, cream, seas of storm, on their edges the auroras burn, cyan, whole fleets of moons run over them like beads. The four eye spots are four planets that live there, one with rings. The crown is a comb of comets, the collar a belt of a million asteroids, soft as fur from far away. Between its two hands, quite small now, warm, hovers the sun, white, golden inside, cyan at the edge, the brightest point. All the planets are sitting round it in order, their faces lit up. Only at the outermost edge, where the light is thin as milk with water, there is a grey dot with a woolly hat. It has got a sign. One cannot read it any more. Low camera looking up, seen almost from the front, all four wings fully spread and completely in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* It has seen him. It could bend the sun toward him, but then all the others would tumble. So it does something else: it holds its wing askew. The eye spot on it is as shiny as a mirror. It catches a bit of the light, only a little, sends it round the corner, all the way there. It falls on his nose. He opens his eyes. He turns, slowly, first the one side, then the other, like somebody at a stove. The heart on his tummy gets quite clear. Ninth, says the moth. It says it so that everybody can hear it. Nobody says anything against it. Only the enemy raises a finger: strictly speaking, he says.


### 9.9 Prismatic (Energy Soda)
**The shiny card. There is only one of it. And it is not for swapping. Not even for eleven others.**

**Colours:** red #FF2B3F, orange #FF8E1A, yellow #FFE420, green #17DA68, blue #1D8CFF, violet #A43BFF, white #FFFFFF.

**Everyday moves:** Idle: tilts itself; shines. Walk: only in its sleeve. Run: somebody has got sticky fingers. Eat: bubble gum; the flat one from the packet.

**Moment it gains the mutation (30 frames):** A packet is lying there, shut, silver; rustle; it shakes it; it smells at it; it is not allowed to look (1-12); it tears it open: seven commons; again; it is already looking away, and then, behind the last one, something flashes (13-18); it pulls it out, by the edge, very carefully; red, yellow, blue run across it; it is on it itself, with stars, with numbers, attack 9999; it tilts it; it tilts itself; the glitter goes along with it; the entire school yard comes running (19-30).

**Its powers:** Bright Beam becomes the big glitter: one tilt, and all the colours hit one after another. The enemy asks if he may hold it for a moment. He may not. Sugar Rush and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its outline of a plump egg-shaped cocoon wound out of thick strands, hanging on a short holder, with light shining out from inside, and change the rest as described. The cocoon is made of folded foil, silver, crackling, hard, sealed at the top and bottom with a zigzag edge like a packet of trading cards, and over it, when one moves, run pure bands of red, orange, yellow, green, blue, violet, stars, diamonds. On the front a jagged shape: 1 IN 10,000. It has been torn open a tiny bit at the corner, and out of it breaks white light, the brightest point, that splits up in the air into all the colours. It hangs on a hook in a kiosk, quite at the back, behind the other packets. In front of it stands a trading card. A quite normal one, matt, a bit bent. SOCK SNAIL, it says on him, power 10, and a picture on which he is just blinking. There are eleven thousand of him. Everybody has got him, some use him to stop a table from wobbling. He is looking at the light with his mouth open. He would only like to know what one looks like when somebody is pleased. Eye-level three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* A child's finger comes. It feels its way along the packets, stops. The sock snail gets behind it and pushes, with all his strength. The packet drops. Hatch: ratsch, silver flies, a fanfare, all colours up to the ceiling, and the baby stands in the middle, holds itself up in the air with both hands: IT IS ME!

**Baby**
> Redesign the grub in image 1. Keep it a plump little grub in five round rings, with a big round head, huge eyes, two feathery antennae, two tiny arms and a glowing round tail end, and change the rest as described. Cute and funny. The baby is in mint condition and would like to stay that way. A chubby little grub of five glossy rings, red, orange, yellow, green, blue, its bottom violet with stars, everything on it glitters with every breath in clean pure colours. It is sitting in a clear plastic sleeve. That is in a hard case. That is in a second one. Round it is a ring binder with a lock. Only its nose has pushed the film out into a small bump. It is looking out: there outside all the others are playing in the mud, common ones, bent, one has got jam on him, they are making a slide of rulers, they are laughing so much. A sign hangs over it: DO NOT TOUCH. The sock snail is standing in front of it, he is dirty up to his feelers, he has pressed his flat hand against the plastic from outside. The white star of light, exactly between their two hands, is the brightest point. Eye-level three-quarter view, whole creature from the antennae to the glowing tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* It looks at the lock. It looks at the sock snail. It thinks of its value. Four thousand, says a sticker. It breathes on the film and draws a slide on it. Two minutes later: SPLASH. It has got a crease now. Right at the front. It shows it to everybody. It is shining as never before.

**Grown**
> Redesign the young moth in image 1. Keep it a fluffy flying moth with two large round front wings, two small back wings, a thick collar, two feathery antennae, two small arms and a lantern as its tail, and change the rest as described. Clever and dangerous. It has got 9999 attack points. It says so there. In glitter. A young moth of hard shining foil shoots out of a trading card, large as life, the frame splinters, letters, stars, numbers are flying, two mighty round wings, on which red, orange, yellow, green, blue, violet race in sharp clean bands, changing with every movement, the edges like freshly cut card, whirring. The eye spots are holographic: on the left one sees a dragon, now a pirate with a hat, now a unicorn. The antennae are two lightning flashes. Behind it from the split card, in a whirl, comes the entire deck, thousands, spinning like frisbees, each with a monster that is just climbing out, claws, tentacles, a very big hamster. Round it burns a jagged star, white, all the colours at its tips, the brightest point, and in it, in giant letters: SUPER EFFECTIVE. The sock snail stands on its shoulder, arms crossed, power 10. Three-quarter view from slightly below, dynamic pose, whole body, all wings and the tail lamp in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Click. The enemy puts down his strongest one: a golden giant, 9998. He leans back, he grins. It thinks. It could. It turns over a card instead. Sock Snail? asks the enemy. Read the small print, says the light: if somebody grins, his shoes are gone.

**Apex**
> Redesign the great moth in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic moth with four immense wings, one big round eye spot on each wing, a tall feathery crown and antennae, a mighty collar, two arms and a glowing lamp as its tail, and change the rest as described. Huge and overwhelming. Everybody was looking for it. Nobody ever asked the card who it would like to be with. A moth of light and foil fills the night over a town, as large as a dream, its four gigantic wings are unfolded albums, thousands of pages, in every pocket glows a picture, red, orange, yellow, green, blue, violet, pure and clear, and all of them move: they fight, wave, sleep, one is picking its nose. The four eye spots are holograms as deep as wells, when one goes past, they look after one. Its crown is of jagged golden rays, stars burst from the collar. Over it stands, dazzling, like a sun, a white shine, and out of it all of the colours fall over the roofs, the brightest point. It is worth more than the entire town. It is hanging in a safe, behind glass, behind a laser, for forty years, that up here is only what it is dreaming. And in its hand, there where the most valuable thing belongs, it is holding a common one. SOCK SNAIL. Bent, washed, one corner is missing. He was in somebody's trouser pocket the whole time, every day, he knows the sea, two schools and a wedding. Low camera looking up, seen almost from the front, all four wings fully spread and completely in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* You are worth so much, he says. And how often did somebody take you out? it asks. He counts. He cannot count that far. It is quiet for a while. The safe goes open. An old person is standing there, somebody who once tore open a packet at the kiosk, and has grey hair now. They take the shiny one out of the glass. Out of the case. Out of the sleeve. It gets thumbprints, warm ones. Then the grey one bends down to somebody small: here. That was my best one. But look after this other one, too. The two of them go into the same trouser pocket. The enemy offers eleven.


### 9.10 Celestial (Dragon Fruit)
**When somebody has an idea, a lamp goes on over his head. Somebody has to go there and switch it on. That is it.**

**Colours:** idea gold #FFE07A, bulb white #FFFEF4, soft blue #B0D6F7, blush #FFCBD3, honey wood #D8B184.

**Everyday moves:** Idle: listens; somebody is thinking. Walk: on tiptoe; one must not disturb them. Run: a very good one, in Australia! Eat: breakfast; the best ones come in the shower.

**Moment it gains the mutation (30 frames):** It is quite quiet; somewhere somebody is chewing on a pencil (1-12); its antennae turn; there is a tiny crackling in the air; somebody has nearly got it; nearly; it holds its breath; a ladder of light, a box full of bulbs, a golden cap with a badge (13-18), two white wings more, a ring of light; it screws, one turn, another one; it takes hold of the little cord; it looks at us; it is so looking forward to it; click: OH, says somebody very far away, now I know (19-30).

**Its powers:** Bright Beam becomes an idea. A big one. It hits the enemy right in the middle of the forehead. For a moment he really has got one. Dragon Breath and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its outline of a plump egg-shaped cocoon wound out of thick strands, hanging on a short holder, with light shining out from inside, and change the rest as described. The cocoon is wound out of golden thread like the glowing wire in a light bulb, and round it lies a skin of clear, warm, solid glass, bulb-shaped, below a thread like for screwing it in, two small folded wings. It hangs from the sky on a cloth-covered cord. A golden ring hovers over it. In the middle the wire is glowing in a small curly loop, white-gold, the brightest point, it is getting lighter, then darker, lighter: it has nearly got it. A meadow in the evening, a wooden gate. Directly underneath stands a donkey. A small, grey one with a straw hat with two holes, hay is hanging out of his mouth. He is standing there as he always stands there. He is looking at the gate. It is shut. He would like to go through it. For four years. He has got his head on one side. In all his life there has never been a lamp over his head. Eye-level three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* The wire crackles. The donkey chews more slowly. Something is there. In the head. Quite at the back. He stops chewing. The wire gets brighter, brighter! The donkey opens his mouth. Eee. It has gone. He chews. The wire sinks. Hatch: tock, against the glass from within; the thread turns, squeak, squeak, a ladder falls down, and then the baby, straight on to his hat, box in its arms: nearly! That was really nearly!

**Baby**
> Redesign the grub in image 1. Keep it a plump little grub in five round rings, with a big round head, huge eyes, two feathery antennae, two tiny arms and a glowing round tail end, and change the rest as described. Cute and funny. The baby is doing an apprenticeship and has got the wrong address. A chubby little grub, five rings of warm frosted glass, golden wire curls glow in them, tiny white wings, a halo with a switch, a golden cap with a badge that has slipped down over its left eye. It is standing on a very wobbly ladder of light, on tiptoe, and it is just screwing a bulb in over the head of a hen. The hen had not ordered anything. The hen has got very big eyes now. It is one of the really good ideas: it was meant for a professor, three houses further along, he is just banging his head against the blackboard. The donkey is holding the ladder at the bottom with his teeth and is looking up, full of admiration. All round the chicken run is already full of drawings, a wheel, a rocket, that was the hen before. The bulb over the hen, just switched on, white gold, is the brightest point. Eye-level three-quarter view, whole creature from the antennae to the glowing tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* Aha, says the hen. It is a voice that one has not heard from her before. She takes the chalk out of the baby's hand. By the evening the hens have reached the moon. The professor looks out of the window. He has had an idea as well: he tries to lay an egg.

**Grown**
> Redesign the young moth in image 1. Keep it a fluffy flying moth with two large round front wings, two small back wings, a thick collar, two feathery antennae, two small arms and a lantern as its tail, and change the rest as described. Clever and dangerous. It does not hurt. You will only never be able to un-think it again. A young moth of glass and gold shoots across the night over a city, and behind it one window after another is going on, thousands, like a fire that is running: in every one of them somebody is sitting bolt upright in bed: I HAVE GOT IT! Its large round wings are of clear, thick glass, golden wires glow in them in curls, letters, formulas, wheels, their edges are humming, white hot. The eye spots are two gigantic bulbs, on. The collar is a wreath of sparks, the antennae are two rods from which lightning jumps. In its hands it holds a lamp cord like a lasso. And its tail, swung far forward, is one single big bulb, so full that it is singing, and out of it breaks a beam, white gold, the brightest point, right across everything that is dull and grey and has always been done like that, and it goes pop. The donkey is galloping along below with the box, spare bulbs clinking, he has got a helmet on. Three-quarter view from slightly below, dynamic pose, whole body, all wings and the tail lamp in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* Click. It is dark. The enemy stands there, his club in the air. In the dark, over his head, he hears it squeaking: somebody is screwing something in. Oh, he thinks. He has never thought before. Why, actually, he thinks, am I hitting people? He puts the club down. He sits down on it. His head hurts.

**Apex**
> Redesign the great moth in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic moth with four immense wings, one big round eye spot on each wing, a tall feathery crown and antennae, a mighty collar, two arms and a glowing lamp as its tail, and change the rest as described. Huge and overwhelming. All that you have ever thought of was lit by somebody who stood on a ladder and was pleased along with you. A moth of warm light rests above the sleeping Earth, golden, white, its four gigantic wings of glass and cloud reach over all the countries, and in them they are hanging, on fine golden threads, a billion bulbs, one for everybody, small, large, some are dusty, many are flickering, and now here, now there one goes on, for a second, one can see it from up there: a song, a wheel, a joke, somebody has found his keys. The four eye spots are four big old lamps with golden shades like over a kitchen table. The crown is of feathers and glowing wire, a ring of light rests on it. It is holding the great cord in its hand and the box is on its knees. It is quite empty. Except for one. It is lying in cotton wool, has been in there since the first day, a small one, round, not lit, only one glint is on it, white gold, the brightest point. On it hangs a slip of paper, written by hand, for whom it is. On the meadow, by the gate, stands a donkey. His face has gone white, his hat consists almost only of the holes. Low camera looking up, seen almost from the front, all four wings fully spread and completely in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* It has sat up there every evening and waited. One must not simply switch it on, that does not count. He has to do the crackling himself. This evening it comes down, very tired, it can hardly fly now. It lies down next to him. There is a cold wind. The donkey looks at it. He chews. He stops chewing. There is something. At the very back. He looks at the gate. The gate opens toward the inside. It would keep the wind off. He takes it between his teeth. He pulls. Click. It has not even got hold of the cord. The bulb has gone on all on its own. Eee, says the donkey, and then, very quietly: ooh. It is crying so much that it is raining gold. The enemy pushes at the gate. He pushes.


## 10. Build notes
- **Order:** normal Apex, Grown, Baby, Egg first, then mutations. No image, no model: I need your picture of each one before I build it.
- **Rig:** the same `Master_Flyer` as 002, 010, 011 and 015. Nothing new to make. The back wings hang on the Leg and Foot bones: LeftLeg is the base, LeftFoot the tip, the same on the right. That is why it has no legs; small feet are painted on or left out.
- **Four wings, one beat:** front wings lead, back wings follow 4 frames later with half the angle. At the end of the beat they must not cut through one another: keep a gap of a hand's breadth between them in the model.
- **Wings are solid:** two-sided, about 0.1 studs thick, painted, no see-through. Put the triangles on the outline.
- **The switch, click:** all glow of the creature is turned off for 5 frames by script: glow map, tail light, eye spots. The arena itself stays light. On a dark arena one still has to see it: leave the thin rim light on. In every mutation the same click, also in Voidtouched, where its dark cone goes off instead. A click sound belongs to it. It is not made yet.
- **Eye spots:** painted. If there is time, a small flat pupil each that is moved by script and looks at the wrong player.
- **Model:** 3D shape from your `_Clean` image, cleaned in Blender to the triangle limits in section 2, painted texture plus a glow map. Mutation pieces count toward the limit.
- **Lamps:** it may only look at lamps that belong to the game. It never flies off in battle; the lamp jokes are for Idle, Happy and the base.
- **Real things:** the card in Prismatic, the holiday tree in Overgrown and the little planet in Cosmic are ideas of our own. Do not copy the layout, name or logo of any real card game.
- **Words in the pictures:** image tools often spell badly. If the writing on a sign goes wrong, write: "Remove the text from the sign. Keep everything else identical."
- **Swarms:** moths, cards, snowflakes and baubles are at most 12 small pieces at the same time, half of that on phones. The rest is painted on.
- **Black mutation:** Voidtouched needs a bright edge on the texture or a `Highlight`, or the shape is lost on a dark arena.
- **Effect size:** Egg shows the core only, Baby one funny accident, Grown one floor or drawing effect, Apex everything. Lower the particles on phones.
- **Bright light, very important with this one:** its joke is switching light on and off, and quick flashing can be dangerous for some players. Never more than one click per second, no full-screen white longer than a quarter of a second, no strobe with Toxic, Mecha, Prismatic or the soda. The flickering in the pictures is only for the pictures.
- **Timing:** about half a second of wind-up, brightest in the first quarter, quick fade. The largest flash belongs to evolution, gaining a mutation and the ultimate.
- **Not tested yet:** no image, model, sound or animation has been made from this file. The click as a cue and the back wings on the leg bones are ideas that have to be built. Only the effects in section 11 are built.

## 11. Built VFX for every interaction
These effects exist: 101 for this creature, plus 40 for its 10 mutations. They are in `assets/vfx/creatures/CreatureVfx.rbxm`, and a picture of each is in [vfx/020_VFX.jpg](vfx/020_VFX.jpg) (mutations: [Mutations_VFX.jpg](../_SHARED/Mutations_VFX.jpg)).
17 are made for this creature alone; change them in `LineRecipes.luau`. Names with ^ are shared by Light creatures and names with * by all creatures, in this creature's colours and shapes; change them in `Recipes.luau`. Shared foods and combos also play this creature's own twist on top. Then run `lune run BuildCreatureVfx`.
Not done yet: the game does not play them (a separate step), nobody has looked at them in Roblox Studio, and the pictures in `sprites/` need uploading, with their ids in `Sprites.luau`.

**Egg**

| Effect | What the player sees |
|---|---|
| EggAura | a lamp inside a cocoon, moths of light come to it |
| EggWobble | the silk glows and stretches |
| EggTouch * | a soft ring and a few light moths answer the hand |
| EggHatch | threads unwind one by one, light pours out |

**Everyday**

| Effect | What the player sees |
|---|---|
| Idle | glitter powder sinks from its wings |
| Walk * | its own print glows and fades under each step, light moths jump up |
| Run | a loop of golden powder |
| Jump * | a ring stays where it left the ground |
| Land * | dust ring and a small bounce of light moths |
| Happy | a dance round its own light |
| Bored * | it blows out a few light moths and watches them |
| EatBite * | light moths chip off at each bite |

**Growing**

| Effect | What the player sees |
|---|---|
| GainXp * | a few light moths fly into its chest |
| LevelUp * | its sign opens on the floor, light moths lift it in a pillar of light |
| EvolveBaby | it curls up, thinks, and switches on |
| EvolveGrown | wrapped in silk, then two wings push it open |
| EvolveApex | four wings open, and every eye spot flashes |
| ApexAura | a lantern in the dark, moths come from everywhere |
| LearnPower * | light moths fly into its head and light up |
| GainMutation * | it goes dark, then bursts out in its new colours |
| EmpoweredGlow * | a bright outline of light and slow gold sparks that stay on |
| FavouriteFood * | hearts burst out with its light moths |
| RefuseFood * | a grey puff; the food bounces off |

**Player and base**

| Effect | What the player sees |
|---|---|
| Petted * | hearts float up |
| Placed * | its sign lights up on the floor under it |
| PickedUp * | a short trail of light moths from the floor |
| GiveMoney * | coins jump out of it |
| Stolen * | a red alarm ring and sweat drops |
| Saved * | a shield flashes, then hearts |
| Sold * | it turns into light and coins |
| Fused * | light is drawn in, a pause, then a huge flash |

**Swallowing a food**

| Effect | What the player sees |
|---|---|
| FoodBreadCrumb * | golden crumbs hop round its head; its lamp shines through its belly |
| FoodTaco * | a glowing taco shell snaps shut round it and rings; its lamp shines through its belly |
| FoodBanana * | it skids, a yellow streak under its feet; its lamp shines through its belly |
| FoodNoodles * | a noodle whirl winds round it; its lamp shines through its belly |
| FoodIceCream * | brain freeze: ice snaps shut on its head and pops off; its lamp shines through its belly |
| FoodHotSauce * | it turns red and fire shoots from its mouth; its lamp shines through its belly |
| FoodSushi * | two clean cuts cross in the air; its lamp shines through its belly |
| FoodPizza * | melted cheese drips and sets into a golden plate; its lamp shines through its belly |
| FoodEnergySoda * | fizz, lightning, and it shakes into a blur; its lamp shines through its belly |
| FoodDragonFruit * | it burps a curl of pink fire; its lamp shines through its belly |
| FoodLuckyTaco * | four-leaf clovers spin round it; its lamp shines through its belly |

**Finding a combo**

| Effect | What the player sees |
|---|---|
| ComboMix * | the foods circle its head and are crushed together; moths swirl in to see |
| ComboStreetFeast * | a night market lights up, plates land in a ring; moths swirl in to see |
| ComboSweetSlip * | a frozen banana slide carries it round; moths swirl in to see |
| ComboSnackBox * | a box of light bursts open full of snacks; moths swirl in to see |
| ComboSpicyTaco * | a burning taco races round it; moths swirl in to see |
| ComboFireRoll * | it curls into a black and red wheel of fire; moths swirl in to see |
| ComboPartyNight * | coloured spots, notes and confetti on the beat; moths swirl in to see |
| ComboTropicalInferno * | a volcano with palms erupts under it; moths swirl in to see |

**Own battle powers**

| Effect | What the player sees |
|---|---|
| PowerBasic | a wing clap full of powder |
| PowerFirst ^ | Bright Beam: a clean ray, wide as the creature |
| PowerSecond ^ | Glow Guard: a globe of light with slow turning rings |
| UltimateCharge | all lamps go out except one |
| UltimateStrike | a thousand moths, one light |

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
| Enter | a spotlight, and it flies into it, of course |
| Windup * | light gathers in its chest: the cue to dodge |
| Charging * | rising rings and sparks while it charges |
| DashIn * | speed lines and a ring behind it |
| DashAway * | a puff and a line of light moths where it was |
| DodgeStep * | a quick side streak |
| PerfectDodge * | time seems to stop: a bright ring and a clear flash |
| Counter * | it turns the blow round and throws it back as light moths |
| Hurt * | a hit star and flying bits |
| StrongHit * | a big gold hit star, cracks in the floor, flying light moths |
| WeakHit * | a small dull puff |
| Blocked * | a shield plate lights where it was hit |
| Clash * | two lights push against each other, sparks everywhere |
| SwapOut * | it turns into light and shoots up |
| SwapIn * | light falls down and it stands in it |
| KnockedOut | its lamp flickers, once, twice, out |
| Win | it writes its name in light |
| Lose * | a small grey rain cloud |

**Status effects**

| Effect | What the player sees |
|---|---|
| StatusBurn * | flames sit on its back, smoke above |
| StatusStun * | light moths circle its head |
| StatusShield | a paper lantern closes round it |
| ShieldBreak * | the shield cracks and falls as light moths |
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
