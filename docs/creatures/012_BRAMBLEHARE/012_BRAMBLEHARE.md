# 012 Bramblehare: complete creature file

Common, Nature. A hare that grows like a hedge and is luckier than anybody has a right to be.
Egg: Clover. Baby: Sproutkit. Grown: Ferndash. Apex: Bramblehare.
There is no reference picture of this one in the project folder; the looks here come from docs/DESIGN_BOOK.md. If you have a picture and it differs, the picture wins.

**Contents:** 1 Skeleton, 2 Stages, 3 Everyday animations, 4 Evolution, 5 Powers, 6 Food, combos and status effects, 7 How to make the images, 8 Normal look, 9 Its 10 mutations at all 4 stages, 10 Build notes, 11 Built VFX. The names of all its pictures, models and clips are in [RESOURCES.md](RESOURCES.md).

## 1. Skeleton
**Creature: `Master_Hopper`, 22 bones. Names approved by you on 2026-12-30 and now locked:** never rename or add bones. 014 Mirebloom and 018 Fluffnimbus will use it too.

```
RootBone                 whole body: hops, leans, landings
└ HipBone                strong back half, the spring
  ├ SpineBone            chest, flower collar
  │ ├ HeadBone           head, antlers
  │ │ ├ JawBone          mouth and the two front teeth
  │ │ ├ LeftEar1       └ LeftEar2       left ear: base, tip
  │ │ └ RightEar1      └ RightEar2      right ear: base, tip
  │ ├ LeftArm          └ LeftHand       left front leg, paw
  │ ├ RightArm         └ RightHand      right front leg, paw
  │ ├ LeftWing1                         left wing, one piece
  │ └ RightWing1                        right wing, one piece
  ├ LeftLeg    └ LeftShin    └ LeftFoot      left back leg: thigh, shin, long foot
  ├ RightLeg   └ RightShin   └ RightFoot     right back leg: thigh, shin, long foot
  └ TailBone                            leaf tail
```

| Stage | Bones it really uses |
|---|---|
| Baby | all except the wings; the shins hardly move, its legs are too short |
| Grown | all except the wings |
| Apex | all except the wings; the antlers follow HeadBone |

**The wings:** this creature has none. The two wing bones are for the small wings of 018. Here they stay still, except in the Celestial mutation, which grows two small ones.
**The hop is a spring:** squash (HipBone down, legs folded), stretch (legs long, ears flat on the back), land (front paws first, ears fly forward over the eyes). Roblox animations move and turn bones and do not scale them, so the squash comes from folding the legs.
**Hop, hop, HOP, its signature cue:** it never attacks straight away. It hops twice, small, on the spot, thump, thump. The third hop is the big one, and that is the attack. Everybody understands it at once: that is the player's cue to dodge. The Baby sometimes forgets that it has already counted to two.
**It is lucky, its signature joke:** whatever goes wrong goes right. It trips, and the arrow flies over it. It falls into a hole, and there is a carrot in it. It has never noticed. It believes that life is like this for everyone.
**The ears talk:** up means happy, flat means fear, one up and one down means that it is thinking, and that takes time.
**Egg: `Master_Egg`:** RootBone (grass tuft, floor) and ShellBone (shell and clover on top).
**Attachments:** GroundAttachment, ChestAttachment (flower collar and aura), MouthAttachment, LeftHandAttachment and RightHandAttachment (front paws). The egg has Ground and Chest only.
**Mutation parts never add bones.** Hats, antlers and masks follow HeadBone, ear pieces the four ear bones, saddles and backpacks SpineBone, back pieces HipBone, boots and skates the Foot bones. Floating parts are separate small meshes moved by script.

## 2. Stages
| Stage | Model | Levels | Height | Shape | Character | Triangles |
|---|---|---|---|---|---|---|
| 1 Egg, Clover | Egg | before hatching | 3 | green speckled egg, a clover on top, sits in a tuft of grass | wiggles its clover when nobody looks | under 1,500 |
| 2 Baby, Sproutkit | Stage1 | 1-4 | 2 | round like a bun, two leaves for ears, huge eyes, tiny feet | falls over, is thrilled about it | under 4,500 |
| 3 Grown, Ferndash | Stage2 | 5-8 | 3.5 | long legs, long rolled fern ears, leaf tail like a rudder | cannot sit still, wins races that nobody else is in | under 4,500 |
| 4 Apex, Bramblehare | Stage3 | 9-10 | 5 without antlers | powerful hare, branch antlers, collar of flowers, two glowing buds | the kindest in the forest, and nobody has ever hit it | up to about 10,000 |

Heights are in studs and are my suggestion.
**Normal colours:** clover green #5CCB4E, young lime #D9F78C, blossom pink #FF8FB8, bark brown #7A4E2D, cream belly #FFF6DC.
**Common rule kept:** the normal look has one simple feature (it grows: ears, tail and antlers are plant) and at most two glow spots, the two buds. The wild effects belong to the mutations.

## 3. Everyday animations (30 frames per second)
Everything is a hop. Big feet down, short squash, long stretch, ears always 4 frames late.

| Clip | Frames | Bones that carry it | Baby | Grown | Apex | Effect |
|---|---|---|---|---|---|---|
| Idle | 60 loop | nose, ears, one foot | nods off, tips forward, wakes on the way down | drums with one back foot, cannot help it | chews a stalk; a bird lands on an antler, moves in | a leaf lands, a leaf leaves |
| Walk | 30 loop | Root, both legs together | three tiny hops and one stumble | loose hops, looks round after each one | slow, heavy, soft hops | its own print glows and fades, clovers jump up |
| Run | 20 loop | legs far through under the body, ears flat | rolls more than it runs | zigzag, tail as a rudder | leaps as long as a bus | each hop throws up grass |
| Happy | 45 loop | Root jumps, half twist, legs kick out | jumps, turns in the air, lands facing the wrong way | kicks its heels together twice | spins on one foot, antlers full of birds, all dizzy | flowers pop open wherever it lands |
| Eat | 50 | paws hold it 1-12, Jaw nibbles very fast 13-38, swallow 39-50 | cheeks so full that it cannot see | nibbles along the food like a typewriter, ting, next line | shares with the birds, eats what they drop | the food's own effect at frame 39 |
| Egg idle | 40 loop | ShellBone rocks | | | | a clover turns on top, pollen floats |
| Egg wobble | 24 | ShellBone hops once | | | | leaves shake loose |
| Egg hatch | 30, `TriggerVFX` at 18 | ShellBone | | | | the clover spins, the shell peels off like leaves |

**Battle clips (24 frames each):** each starts with the two small hops in frames 1-6.

| Clip | Motion | Marker |
|---|---|---|
| Ability_Free | hop, hop, turns round in the air and kicks with both feet 7-11, lands, looks back: did I hit it? 12-24 | `TriggerVFX` at 7 |
| Ability_Melee | hop, hop, a leap over the foe 8-12, ears cut to left and right like whips, lands behind it, chews 13-24 | at 8 |
| Ability_Ranged | hop, hop, scoops with both back feet like a digger 9-14, a load of whatever its element is flies at the foe, shakes its feet 15-24 | at 10 |
| Ability_AoE | hop, hop, comes down on both feet as hard as it can 11, a ring runs out through the ground, ears flap over its face 12-24 | at 11 |

## 4. Evolution
| Change | Animation | Effect |
|---|---|---|
| Egg to Baby (60 frames) | the clover on top turns like a propeller, the egg lifts off a little, tips over 1-20, the shell peels down in long green leaves, like a banana 21-29; at 30 the baby hops out, much too far, out of the picture; comes back 31-45; a single leaf comes down from above, slowly, everybody watches it, on to its nose; sneeze; sits down 46-60 | spinning clover, leaf petals, one leaf |
| Baby to Grown (75) | runs after its own leaf tail, faster, a green ring 1-29; swap at 30 inside the whirl; long ears unroll like party blowers, frrrt, out of the top 31-50; it shoots out, lands on one foot, wobbles, wobbles, a butterfly lands on it, falls over 51-75 | a whirl of leaves, landing ring |
| Grown to Apex (90) | hop, thump, a ring of grass 1-14; hop, thump, a ring of flowers 15-28; HOP, very high, out of the picture 29-45; swap up there; a shadow on the ground, getting bigger; lands, the whole meadow jumps 46-60; out of its head two branches grow, crack, leaf, blossom, a bird is already sitting there 61-80; it shakes itself, the bird stays 81-90 | flowers in a ring, a crown of branches |

A mutation keeps these moves and swaps in its own material, colours and gain effect.

## 5. Powers
| Power | Stats | Clip | What happens |
|---|---|---|---|
| Bonk (basic) | 30, no cooldown | Ability_Free | a two-foot kick, clover everywhere |
| Leaf Whip (element 1) | 100, 8 s | Ability_Melee | green lashes cut from both sides, in the shape of its own ears (`Blitz_Slash`) |
| Regrow (element 2, level 5) | heal, 15 s | Ability_AoE | a garden opens under it and life flows back; it has a nibble of it (`Aegis_Halo`) |
| Food and combo powers | from the food | Free, Melee, Ranged or AoE | use its colours #5CCB4E and #D9F78C, or its mutation's |
| Ultimate move | clip only, no power uses it yet | Ability_Ultimate 36f | hop, the roots under the arena light up 1-8; hop, they all run toward the foe 9-16; HOP 17-20, a forest of brambles bursts up under it, as high as a house, and flowers 21-26; it holds up one berry to the foe: want one? 27-36 |

Strong against Water and Earth. Weak to Fire and Ice. A Rainstorm helps it, a Heatwave hurts it.

## 6. Food, combos and status effects
It is Common, so it eats the ten Common and Rare foods. **Legendary food is locked for it (your decision, 2026-12-29)**, and with it Genesis, Supernova, Eclipse, Nebula, Singularity and the combos Cosmic Diner, Starfall and Big Bang.

**What it does with each food. The effect fires on the swallow, frame 39 of Eat.** The built effect is the shared food effect, and flowers open on its ears; the last column also says which piece of luck it has.

| # | Food | Power | Eating animation | Swallow, body and luck |
|---|---|---|---|---|
| 1 | Bread Crumb | Crumb Toss | buries it, for the winter, digs it up at once: it is winter | crumbs hop round its head; one has grown into a loaf in the ground |
| 2 | Taco | Shell Up | eats only the salad, then notices the rest | a golden taco shell snaps shut round it, the ears look out; something heavy falls on it from above, bonk, nothing happened |
| 3 | Banana | Slip Kick | looks for the carrot in it | slips, flies, lands sitting down on a cushion that nobody had put there |
| 4 | Noodles | Slurp | one noodle per tooth, both at the same time | a noodle whirl; its ears are tied in a bow afterwards, it suits it |
| 5 | Ice Cream | Frost Jab | drops it; it lands upright | brain freeze, both ears stand up stiff, icicles on the tips |
| 6 | Hot Sauce | Pepper Burst | thinks it is tomato | drums so fast with its foot that it takes off; steam from both ears |
| 7 | Sushi | Blade Roll | takes off the seaweed, wears it as a moustache | two clean cuts, its fringe is trimmed, a perfect cut |
| 8 | Pizza | Cheese Wall | starts with the crust, all the way round | the cheese sets as a wall in front of it, exactly as something hits it |
| 9 | Energy Soda | Sugar Rush | one sip | there are five of it; four are only dust clouds; it wins a race against itself |
| 10 | Dragon Fruit | Dragon Breath | pats it first, it has ears like its own | a pink cone of fire; it toasts the bread from no. 1 |

Lucky Taco (from the pack, no power): its favourite. A clover grows on it that has seven leaves. It eats that as well.

**Combo unlock (45 frames): the foods circle its head 1-14, it hops up and claps them together between its two feet at 15, lands sitting on the glowing ball like a hen on an egg, is lifted higher and higher 16-30, then the ball bursts and the effect comes out, clover raining down for luck 31-45.**

| Combo | Foods | What it does | Effect |
|---|---|---|---|
| Street Feast | Taco, Noodles | is the hundredth customer, everything is free | a night market lights up, plates land in a ring |
| Sweet Slip | Banana, Ice Cream | slides on its tail, ears in the air, screams the whole way, again! | a frozen banana slide carries it round |
| Snack Box | Bread Crumb, Taco, Banana | dives in head first, only its feet kick | a box of light bursts open full of snacks |
| Spicy Taco | Taco, Hot Sauce | hops over it like over a skipping rope | a burning taco races round it |
| Fire Roll | Hot Sauce, Sushi | rolls up, back feet over its ears | a black and red wheel of fire |
| Party Night | Pizza, Energy Soda | drums on the box with its feet, the birds are the brass section | coloured spots, notes and confetti on the beat |
| Tropical Inferno | Banana, Dragon Fruit | is shot out of it, lands in a hammock | a volcano with palms erupts under it |

**Status effects (animation of the body, then the effect):**

| Status | Body | Effect |
|---|---|---|
| Burn | hops into a puddle that has only just appeared | flames on its back, smoke above |
| Stun | the ears go round like the hands of a clock | clovers circle its head |
| Shield | rolls up; the brambles grow outward | a ball of brambles with flowers in it |
| Heal | chews a leaf; a plaster of moss on its knee | plus signs rise in a ring of light |
| Boost | drums with both feet, the two buds light up | arrows climb round it and its core burns |
| Cleanse | shakes itself from the nose to the tail, twigs, burrs and somebody's key fly out | a clean ring sweeps out and the flames go out |

## 7. How to make the images
Every prompt is complete: paste one, get one image. Save each picture in `images/` with the name in [RESOURCES.md](RESOURCES.md), for example `012_Stage3_Frozen.png`.
1. **Normal look first (section 8).** These prompts need no reference picture. Start with the Apex, choose the one you love, then attach it as image 1 for the Baby, Grown and Egg and add: "The same creature family as image 1."
2. Fix one thing per message, for example: "Make the back feet twice as large. Keep everything else identical."
3. **Watch the back legs.** They have to be long and strong, with very large feet, or it will not look like a hopper.
4. **Then the mutations (section 9).** Attach your finished normal picture of the same stage as image 1. This keeps it the same creature in all ten.
5. When you love one, paste this in the same chat to get the picture I build from. Its name ends in `_Clean`:

> Show exactly this creature again as a model sheet for a 3D artist: front three-quarter view, sitting upright and relaxed on its large back feet, front legs held a little away from the body, both ears up and apart. Keep every shape, ornament, colour and surface pattern identical. Show only the solid creature with empty space around it: no other animals, no detached pieces, particles, beams, smoke or floor effects. Even neutral studio light, plain mid-grey background.

(For an egg, replace the pose words with "upright on a plain floor".)

## 8. Normal look

**Egg: Clover**
> Design a creature egg for a video game, the egg of a lucky hare that is made of plants. A plump egg, clover green with large round lime spots, the surface like a thick smooth leaf with fine veins. On top grows one fat four-leaved clover on a short stalk, like a little propeller, one leaf a bit bitten. The shell is made of long overlapping leaves, like a bud, and at one place the tip of a leaf has folded back, and warm lime light comes out, the brightest point, with a pink nose in it that is sniffing. It sits in a tuft of grass with small pink blossoms. All round it, in a circle, lie things that have missed it: a fallen branch, a flower pot, a horseshoe, an apple. A tiny ladybird looks up to see what is coming next, and is wearing a saucepan on its head. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm lime rim light, sunny deep green meadow background.

*Animation and VFX:* The clover turns to the left. The egg tips to the left. Where it was, a coconut lands, bonk. The egg tips back. The ladybird: there is not one palm tree in this forest.

**Baby: Sproutkit**
> Design a baby hare for a video game, a pet that is made of plants. Cute and funny. Round as a bun, soft clover green fluff, cream belly, two broad fresh leaves for ears, one up, one down over its eye, gigantic shining dark eyes, two small front teeth, pink cheeks, a stub of a tail like a bud. Its back feet are much too large for it, and it is standing on one of them with the other. It is holding a four-leaved clover in its tiny front paws, as big as its head, and it has already bitten off three of the leaves, cheeks full, thrilled. Behind it, unnoticed, a bowling ball has stopped one centimetre from its tail, against a daisy. A single leaf is just landing on its nose, and it is going cross-eyed. The light in its huge eyes is the brightest point. Eye-level three-quarter view, whole creature and both ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm lime rim light, sunny deep green meadow background.

*Animation and VFX:* The leaf tickles. It holds its breath. Achoo! It flies backward over the bowling ball, turns over, lands sitting on it, rolls out of the picture. Beaming. Both ears up.

**Grown: Ferndash**
> Design a young hare for a video game, a pet that is made of plants. Clever and dangerous. Slender and fast, clover green with lime stripes along the sides like racing stripes, cream chest, very long fern ears, rolled up in spirals at the tips, a flat leaf tail held like a rudder. Immense back legs with bark brown soles are just tearing the ground open: it is in the middle of a leap over us, stretched out long, a trail of leaves and grass spraying behind it, front paws tucked in, a grin with two front teeth, a stalk of grass in the corner of its mouth. Behind it three hunters' arrows have hit each other in the air. On its chest it has a home-made race number: 1. The finishing ribbon that it is just tearing is woven from daisies. Its narrowed lime eye, sparkling with cheek, is the brightest point. Low three-quarter view, dynamic pose, whole body, both ears and both back feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm lime rim light, sunny deep green meadow background.

*Animation and VFX:* It brakes, a long furrow, looks at the stop watch. First! It puts itself on the podium. It gives itself flowers. It eats the flowers. In place two and three stand a stone and a snail, both very fair about it.

**Apex: Bramblehare**
> Design a great hare for a video game, the key art of a final boss pet that is made of plants. Mighty and kind. A hare as large as a hill, standing up on immense back legs in a spring meadow, clover green fur like thick moss, cream chest, long broad leaf ears with pink insides. Out of its forehead grow two mighty branch antlers of bark brown wood, full of young leaves and pink blossom, and birds have built nests in them. Round its neck lies a thick collar of pink and white flowers and bramble vines, and in it left and right sit two round buds, large as lanterns, glowing lime from inside, the brightest point. The feet are as large as rowing boats, moss-covered, and wherever they stand, flowers shoot out of the ground in rings. In its front paw, very carefully, between two claws, it holds a ladybird with a saucepan on its head. Behind it, in a wide curve, stick all the spears, arrows, rocks and one piano that have ever missed it, overgrown with ivy a long time ago. Low camera looking up, three-quarter view, whole body, antlers and ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm lime rim light, sunny deep green meadow background.

*Animation and VFX:* It sniffs. It bends down to a daisy. The lightning strikes where its head was. It has picked the daisy, holds it up to us. Hop. Hop. The ladybird pulls down the saucepan.

## 9. Mutations
The creature gets the mutation from its first serving of the food, or from a lucky roll. It keeps the mutation and the power, and the mutation grows with it. Each one has a shared set of moves, colours and a gain moment, and then its own look and its own animation at every stage.

| # | Mutation | Food | Power from that food | Idea |
|---|---|---|---|---|
| 1 | Overgrown | Bread Crumb | Crumb Toss | It has eaten so many carrots that it has turned into one. Now it smells delicious, and it is afraid of itself. |
| 2 | Gilded | Taco | Shell Up | A chocolate bunny in golden foil, with a little bell. It would like to know who had its left ear. |
| 3 | Toxic | Banana | Slip Kick | Cheese. It was only supposed to ripen for two weeks. Then somebody forgot the cellar. |
| 4 | Ancient | Noodles | Slurp | The hare. The one with the tortoise. It lost two thousand six hundred years ago, and it wants a rematch. |
| 5 | Frozen | Ice Cream | Frost Jab | Ladies and gentlemen: hop, hop, and now the quadruple. Nobody has ever landed it. It has not either, but look at that smile. |
| 6 | Mecha | Hot Sauce | Pepper Burst | Your parcel was delivered yesterday. Through the window. It was closed. Please rate us. |
| 7 | Voidtouched | Sushi | Blade Roll | The rabbit hole. It waited for a rabbit for so long. In the end it came out and went to look for one. |
| 8 | Cosmic | Pizza | Cheese Wall | There is a hare in the moon. Look closely. It has got a hammer, it is making dumplings, and every blow is a star. |
| 9 | Prismatic | Energy Soda | Sugar Rush | A bouncy ball. Somebody threw it once, on a Monday, rather hard, indoors. |
| 10 | Celestial | Dragon Fruit | Dragon Breath | You found a coin. The bus waited for you. It did not rain. That was all its work, and it would like you to know that it was a pleasure. |

### 9.1 Overgrown (Bread Crumb)
**It has eaten so many carrots that it has turned into one. Now it smells delicious, and it is afraid of itself.**

**Colours:** carrot orange #FF8A1F, leaf green #3FA63A, glow lime #CBFF3F, garden soil #4A2C1A, cream root #FFE2B0.

**Everyday moves:** Idle: sniffs its own foot; no; sniffs again. Walk: leaves neat holes in the ground. Run: pulls itself out of the earth, plop, at every hop. Eat: bites, checks whether it hurts anywhere.

**Moment it gains the mutation (30 frames):** It bites into a carrot, crunch, one more, a hundred, the cheeks are full (1-12), hiccup, its nose goes orange; it rubs it, now the paw is orange too; it runs from the toes to the ears (13-18), plop, it sits up to its neck in the ground, only a tuft of green is looking out; somebody pulls: and it is so much bigger down there than one had thought (19-30).

**Its powers:** Leaf Whip becomes two bundles of carrot leaves, smack, left and right. The enemy smells of soup. Crumb Toss and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the four-leaved shape on top, the round spots on the shell and the small nest it sits in, and change the rest as described. The shell is a short, thick, round carrot in the shape of an egg, bright orange with fine rings and little root hairs, the round spots are slices one can see into, with a star in the middle. The four-leaved shape on top is a wild tuft of carrot green, tied together with a ribbon. The nest is garden soil, dark, crumbly, in it a small wooden sign: CARROTS, and beneath it, scratched in: NOT THIS ONE. In one ring a crack has opened, glow lime light shines out, the brightest point, and two front teeth are looking out, and they have just taken a small bite from the edge of the crack, tasted, and been horrified. A tiny earthworm in a straw hat with a wheelbarrow stops beside it. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* Crunch, from inside. Pause. Ow. Pause. Crunch. The worm shakes his head and wheels on. Hatch: it eats its way out, all the way round, like an apple, and sits there, on the last bit, full to the ears, and burps orange.

**Baby**
> Redesign the baby hare in image 1. Keep it round as a bun, with two broad ears, huge eyes, two small front teeth, tiny front paws, big back feet and a short tail, and change the rest as described. Cute and funny. The baby is a round, fat little carrot with two leaf-green ears, orange all over, fine rings round its belly like a jumper, a thin little root for a tail. Its eyes are as large as plates, for it has just discovered its own foot. It is a beautiful foot. It is orange. It is crisp. It has got it in both paws right in front of its mouth, a drop is running from the corner of its mouth, and its left ear is already holding its eyes shut, while its right ear is putting a napkin round its neck. In front of it stands the earthworm in his straw hat, holding up a completely ordinary turnip, with great patience, and is waving it to and fro. Bite marks on its own ear show that it is not the first time today. The lime light in its huge pupils is the brightest point. Eye-level three-quarter view, whole creature and both ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* It looks at the turnip. It looks at the foot. The turnip. The foot. It licks it. Hm. It bites into the turnip, eyes shut, thinks about the foot.

**Grown**
> Redesign the young hare in image 1. Keep it slender and fast, with very long ears rolled up at the tips, long powerful back legs with very large feet, short front legs and a flat tail like a rudder, and change the rest as described. Clever and dangerous. It has only one rule: whoever pulls it out of the ground, it is allowed to pull too. A young hare of carrot, long, pointed, hard as wood, shoots head first out of a field, and the field flies apart, clods of earth, roots, a scarecrow. Body orange with dark grooves like muscles, long ears of feathery carrot leaves, cutting, trails of glow lime in them. The immense back legs are two twisted double carrots, the feet drill into the earth, spinning. In its mouth, across, like a pirate's dagger, a sharpened carrot, its own colour, it does not want to know who that was. Three moles in helmets run behind it out of the holes. A greengrocer's price tag is flapping on its ear, crossed out: NOT FOR SALE. The lime fire in its narrowed eye is the brightest point. Low three-quarter view, dynamic pose, whole body, both ears and both back feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* It dives into the ground. Silence. A tuft of green runs across the field, zigzag, toward the enemy. It stops in front of his feet. It looks like a completely normal carrot. He is hungry. He pulls.

**Apex**
> Redesign the great hare in image 1 as the key art of a final boss pet. Keep it readable as the same mighty hare with long ears, two branching antlers, a thick collar round its neck, two glowing round buds on the collar, gigantic back legs and feet, and change the rest as described. Huge and overwhelming. The gardener had put up a fence so that nothing could get in. A mountain of a hare rises out of a vegetable field as large as a county, earth is still falling from its shoulders, whole hedges, a tractor, the driver waves. The body is one gigantic orange carrot root with rings like years, roots as thick as trees for whiskers, ears like two fields of green in the wind. The antlers are branches of parsley, dill and runner beans, heavy with pods, peas roll out of them like cannon balls. The collar is of cabbages, radishes and pumpkins, and the two buds in it are two onions of lime-coloured light, humming, the brightest point. The gigantic feet stand in two ponds that they have made themselves. It is holding its tummy: the pattern of bite marks round it is a perfect belt. In the shadow of its ear, on a small folding chair, sits an earthworm in a straw hat, reading the newspaper, and without looking up he holds out a turnip to it. Low camera looking up, three-quarter view, whole body, antlers and ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* It takes the turnip. It is as small as a crumb. It chews it for a long time. It thinks of its foot. It smells it, all of the valley smells it, even the enemy: his stomach rumbles. It turns its head very slowly to him. What was that?


### 9.2 Gilded (Taco)
**A chocolate bunny in golden foil, with a little bell. It would like to know who had its left ear.**

**Colours:** foil gold #FFC52E, milk chocolate #7A4322, ribbon red #E01F3D, cream white #FFF1D8.

**Everyday moves:** Idle: rustles. Walk: tinkle, tinkle; no surprise has ever worked. Run: stays out of the sun. Eat: rolls the foil up to its nose, eats, rolls it down again.

**Moment it gains the mutation (30 frames):** A sheet of gold floats down like a leaf (1-12), folds itself round it, smooths itself down with an invisible thumbnail, zzzip, it fits, a red ribbon runs round its neck, a bow (13-18), a bell, ting; it feels its ears: one, two; it feels again; one; behind it somebody is swallowing (19-30).

**Its powers:** Leaf Whip becomes two strips of foil, sharp, shining, whirring. The bell rings for each of them. It is very festive. Shell Up and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the four-leaved shape on top, the round spots on the shell and the small nest it sits in, and change the rest as described. The shell is an egg of milk chocolate in thick, crumpled, shining golden foil, the round spots are embossed stars. The four-leaved shape on top is a huge red bow with four loops. The nest is of green paper grass in a small golden basket. In front a corner of the foil has been folded back, very neatly, and there is a bite missing, chocolate edges, and out of the hollow comes hot golden light, the brightest point, and a brown nose sniffing. A red bell on a ribbon. In front of it stands a small bear in dungarees, his hands behind his back, and he is looking up at the sky and whistling, his entire snout is brown up to his eyebrows. He has no idea where it could have come from. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet red brown background.

*Animation and VFX:* The egg looks at the bear. The bear looks at the egg. A small piece of golden foil falls out of the bear's sleeve, ting. Hatch: the foil comes undone in one spiral, crack, two halves of chocolate, and between them sits the baby, counts its ears, right away: one, two. Phew. The bear counts too.

**Baby**
> Redesign the baby hare in image 1. Keep it round as a bun, with two broad ears, huge eyes, two small front teeth, tiny front paws, big back feet and a short tail, and change the rest as described. Cute and funny. The baby is a little hollow chocolate bunny, round, shining in golden foil that is a bit too big for it, wrinkles at the tummy like pyjamas. A red bow, a bell as large as its head. One golden ear is up, of the other one there is only half, with a clean, round bite edge, chocolate brown, and it has a plaster on it. It is sitting in the sun and has just noticed that it is getting soft: its left foot is already a puddle, it has got its big eyes fixed on it, and in a tiny panic it is fanning itself with a paper plate. The small bear in dungarees is holding a parasol over it, brave, trembling, not looking, his tongue hanging out down to his knees. A golden glint on its bell is the brightest point. Eye-level three-quarter view, whole creature and both ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet red brown background.

*Animation and VFX:* It is quiet. A drop falls from its foot. The bear looks at the drop. The bear looks at us. Ting, goes the bell. The bear closes his eyes and puts it in the fridge.

**Grown**
> Redesign the young hare in image 1. Keep it slender and fast, with very long ears rolled up at the tips, long powerful back legs with very large feet, short front legs and a flat tail like a rudder, and change the rest as described. Clever and dangerous. It is hollow. That makes it so fast. A slim young hare of dark chocolate and golden foil leaps over a table laid for a feast, and everything flies: cups, eggs, candles, a cake. The foil is torn at the sides and flutters like golden wings of knives, chocolate muscles shine underneath. Immense back legs, golden, pressed as in a mould, one can see the seam. The right ear long, shining, pointed like a sword, the left one bitten off short, and it wears that like a boxer his nose. Between its teeth it is holding a red ribbon, at the end the bell whirls round like a flail, golden rings of sound flying out of it, solid, sharp, the brightest point. On its flank are embossed: 500 G, and beneath it, scratched in: OF RAGE. Nibbled brothers of milk chocolate storm along behind it, one without a head, he is running into the curtain. Low three-quarter view, dynamic pose, whole body, both ears and both back feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet red brown background.

*Animation and VFX:* It lands before the enemy. Ting. It sniffs at his mouth. It has got a paw full of chocolate, holds it next to it: compares the colour. The enemy wipes his mouth. He should not have done that.

**Apex**
> Redesign the great hare in image 1 as the key art of a final boss pet. Keep it readable as the same mighty hare with long ears, two branching antlers, a thick collar round its neck, two glowing round buds on the collar, gigantic back legs and feet, and change the rest as described. Huge and overwhelming. They gave it a golden palace for its birthday. It said it was a wrapper. A gigantic hare stands above a city in red velvet, as high as a cathedral, golden foil in mighty folds like a king's cloak, embossed with suns, clovers and little chicks, and where it has burst, you see walls of dark chocolate as thick as houses. The antlers are of spun caramel and golden twigs, hung with thousands of small foil eggs, stars and bells. The collar is a red silk bow as large as a square, in it the two buds, two golden bells, molten gold ringing inside them, the brightest point. One ear reaches into the clouds. The other one is bitten off, quite high up, a round bite, as large as a gate. The immense golden feet have melted a little at the edges into a chocolate lake, children are going round on it in boats. On its paw stands a small bear in dungarees, a bit bigger now, and is holding a golden parcel out to it, very long, badly wrapped. He has saved up for it for a year. Low camera looking up, three-quarter view, whole body, antlers and ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet red brown background.

*Animation and VFX:* It opens the parcel. An ear. White chocolate, home-made, crooked. The great eyes get dangerously warm. It puts it on. It is the wrong way round. Nobody says anything. Ting, ting, ting, all the bells in the city. Then it smells the air: somebody here has nuts on his breath.


### 9.3 Toxic (Banana)
**Cheese. It was only supposed to ripen for two weeks. Then somebody forgot the cellar.**

**Colours:** mould lime #A9F028, cheese yellow #FFD545, rind violet #8B3FE0, blue vein #3E4BD1, cellar black #15101F.

**Everyday moves:** Idle: a bubble rises, plop, flies fall off the ceiling. Walk: leaves footprints that go on walking. Run: the smell is there first, says hello. Eat: it gets better if it stands a while.

**Moment it gains the mutation (30 frames):** A small lime spot appears on its nose; it wipes; now there are two (1-12), fluff grows, holes open, plop, plop, plop, straight through it, one can look through its tummy (13-18), a rind closes round it, violet, wrinkled; a wave of green air goes out; all the flowers near it lay themselves down; it sniffs at itself: mmmh (19-30).

**Its powers:** Leaf Whip becomes two strings of melted cheese, left, right. The smell is a second attack. It lasts until Friday. Slip Kick and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the four-leaved shape on top, the round spots on the shell and the small nest it sits in, and change the rest as described. The shell is an old round cheese in the shape of an egg, violet waxy rind, burst open, yellow underneath with blue veins, the round spots are holes, and out of each of them something is looking, one is waving. The four-leaved shape on top is a tuft of lime-green mould, fluffy like a poodle. The nest is a cheese dome that did not hold, broken glass, a label: 14 DAYS, with a cross, 14 YEARS. From the largest hole, bubbling, comes lime green light and a greenish cloud with the shape of a skull, no bigger than a cup, smiling, the brightest point. In a cellar with cobwebs. A tiny mouse stands in front of it, a knife and fork in her paws, a bib, a wooden peg on her nose, tears are running down her face. She has been waiting for that her whole life. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* She takes the peg off, only a bit. She puts it on again. She sways. She takes it off. Hatch: the rind bursts, pfffff, a green wave, the mouse flies backward against the wall, slides down, thumb up. And out of the hole hops the baby, and takes the hole along.

**Baby**
> Redesign the baby hare in image 1. Keep it round as a bun, with two broad ears, huge eyes, two small front teeth, tiny front paws, big back feet and a short tail, and change the rest as described. Cute and funny. The baby is a bun of soft, runny, yellow cheese with holes in it, it is slowly flowing apart and has to scoop itself up again every now and then. Two ears of violet rind, one has curled up. Lime fluff on its head like a quiff, large innocent eyes, a little higher and a little lower, since one of them has just slid. It loves everybody. It hugs everybody. It is hugging a flower, and the flower has turned round to us with a look. A cloud of green breath with tiny hearts in it is coming out of its mouth: hello! Round it there is a perfect empty circle, on its edge stand birds, a badger and a skunk, the skunk is holding his nose. Only the mouse with the peg on her nose is standing right next to it and has already dunked a cracker in its foot. The lime bubble that is swelling on its head is the brightest point. Eye-level three-quarter view, whole creature and both ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* It has noticed the empty circle. It hops to the left. The circle hops to the left. It hops to the right. The skunk faints. The mouse takes its paw. It has a cracker sticking in it. That is all right.

**Grown**
> Redesign the young hare in image 1. Keep it slender and fast, with very long ears rolled up at the tips, long powerful back legs with very large feet, short front legs and a flat tail like a rudder, and change the rest as described. Clever and dangerous. There is a red line on the cellar floor. The smell has drawn it. A lean hare of old hard cheese, cracked, yellow and violet, shot through with blue veins like lightning, in which lime juice glows, leaps out of the dark, trailing long threads, and right through the middle of its body there are holes, one can see the moon through them, and an arrow that has just gone through. Long ears of rind, grated sharp at the edges like cheese graters. The immense back legs have stamped, and out of the holes shoot, whistling like from organ pipes, jets of poisonous green steam. Wallpaper comes off the walls in strips. On its shoulders sits mould like a fur collar, violet, with small eyes. Behind it, in military gear, gas mask, headlamp, on a lead made of string cheese, runs the mouse. The boiling lime in its chest hole is the brightest point. Low three-quarter view, dynamic pose, whole body, both ears and both back feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* It breathes in through all its holes, a deep whistle, like an accordion. The enemy pinches his nose. He pinches it tightly. It waits. It has time. He is getting red. He is getting blue. He has to breathe in some time.

**Apex**
> Redesign the great hare in image 1 as the key art of a final boss pet. Keep it readable as the same mighty hare with long ears, two branching antlers, a thick collar round its neck, two glowing round buds on the collar, gigantic back legs and feet, and change the rest as described. Huge and overwhelming. On the map there is only a white spot there, with the word: phew. A colossus of melted, bubbling cheese rises over a valley from which everyone has moved away, yellow lava with blue rivers in it, waxy violet rind like plates of rock, burst open, holes as large as caves in which moon-pale toadstools shine and mice have built a city, thousands of windows, washing lines, a funicular. The antlers are old grey vines, hung with grapes, long since raisins, and with mould like glowing lime Spanish moss. The collar of herbs and nettles, in it the two buds, two round bubbles full of boiling green light, the brightest point. Long threads of cheese drip from its chin into the valley, with bells of green steam on them. The gigantic feet have already half melted into the hills. A planet above it holds its nose. On the highest hole, on a small balcony with geraniums, stands an old mouse with a crown, a peg of gold on her nose, and is playing the national anthem on a grater. Low camera looking up, three-quarter view, whole body, antlers and ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* The anthem is over. The old mouse takes off the golden peg. The entire city stops. She breathes in, right down to her toes. A tear. Perfect, she says. Fourteen years, to the day. It breathes out, happy, and everything between here and the enemy turns green.


### 9.4 Ancient (Noodles)
**The hare. The one with the tortoise. It lost two thousand six hundred years ago, and it wants a rematch.**

**Colours:** old marble #EFE6D2, vase clay #C8622D, vase black #1B1412, laurel aqua #4FF0D2, bronze #A97B3A.

**Everyday moves:** Idle: warms up; has been warming up since antiquity. Walk: grinding of stone. Run: that is what this is all about. Eat: no nap afterwards. Never again a nap.

**Moment it gains the mutation (30 frames):** It lies down in the grass, only for a moment, eyes shut, it snores (1-12), moss, dust, two thousand six hundred autumns fly over it, it is made of stone (13-18), somewhere far away, very slowly, somebody walks past, tap, tap, tap: one marble eye flies open; it jumps up, the ground shakes, a laurel wreath falls over one of its ears: WHERE IS IT? (19-30).

**Its powers:** Leaf Whip becomes two bands of laurel in stone. It hits, looks round, is it coming? It is not coming yet. Slurp and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the four-leaved shape on top, the round spots on the shell and the small nest it sits in, and change the rest as described. The shell is an egg-shaped ancient vase of clay, orange, with black figures, going right round: a hare running, a hare laughing, a hare lying down, a hare asleep, a tortoise, a tortoise, a tortoise. The round spots are the wreaths in between. The four-leaved shape on top is a laurel twig in bronze. The nest is a broken marble column. One piece has jumped out of it, exactly there where the finishing line was, aqua light is falling out of it, the brightest point, and an insulted eye looks out. In front of it a white line has been drawn on the ground: START. On it, already in position, stands a tortoise, very old, with a gold medal round her neck, half as large as she is, a bit scratched. She is polishing it. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* On your marks, says somebody. The tortoise goes. The egg wobbles, wobbles, it hasn't got any legs! It wobbles faster. The tortoise is already half a metre away. Hatch: it bursts out of the vase out of pure ambition, shoots past her, shoots past the finish, shoots past Greece.

**Baby**
> Redesign the baby hare in image 1. Keep it round as a bun, with two broad ears, huge eyes, two small front teeth, tiny front paws, big back feet and a short tail, and change the rest as described. Cute and funny. The baby is a round little hare of white marble, polished, with golden cracks, one ear glued on, not quite straight. It has tied a much too long headband round its forehead, on it is written in very old letters NOW FOR REAL. It is in the starting position, tiny stone bottom in the air, enormous determined eyes, chin on the ground, and it is trembling with tension. It has been standing like this for a while: a spider has woven a web between its ears, and a small clump of moss is growing on its nose. It would only have needed to look up: the race began yesterday. Far in the background, over the hill, one sees a tortoise's shell disappearing, in no hurry. A sundial is its stopwatch. The aqua fire in its determined eyes is the brightest point. Eye-level three-quarter view, whole creature and both ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* Its eyes get heavy. No! It slaps itself with an ear, clink. Its eyes get heavy. No! Clink. Its eyes. One hears it snoring, a very small stone snore. The tortoise comes past for the second time.

**Grown**
> Redesign the young hare in image 1. Keep it slender and fast, with very long ears rolled up at the tips, long powerful back legs with very large feet, short front legs and a flat tail like a rudder, and change the rest as described. Clever and dangerous. It has been training. For two thousand six hundred years it has done nothing else. A young hare of marble leaps along an antique race track, half statue, half storm, muscles as though cut with a chisel, bronze greaves on its immense back legs, bronze wings on the heels. Long ears with broken edges, repaired with gold. Black figures from the vases run along beside it on the walls and out of the walls. Pillars, triumphal arches, a referee are falling over behind it, blown down by the wind of its passing. Every stamp of its feet strikes aqua sparks out of the stone. In its paw a discus of bronze with the picture of a tortoise on it, seen from behind, it is always seen from behind. On its flank all the dates of all rematches that nobody had turned up to are scratched in. The aqua flame on the bronze torch between its ears is the brightest point. Low three-quarter view, dynamic pose, whole body, both ears and both back feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* It stops in front of the enemy, stone splinters. Are you the tortoise? No, says the enemy. It looks at him from all sides. That is exactly what a tortoise would say.

**Apex**
> Redesign the great hare in image 1 as the key art of a final boss pet. Keep it readable as the same mighty hare with long ears, two branching antlers, a thick collar round its neck, two glowing round buds on the collar, gigantic back legs and feet, and change the rest as described. Huge and overwhelming. They set up a temple to the fastest being in the world. It is not for the hare. Before a ruined temple as large as a mountain, on whose gable there is a tortoise, stands the hare as a colossal statue, that has come to life, marble, veined with aqua light in every crack, weathered, birds, fig trees, half a village between its shoulders. The antlers are the branches of a stone olive tree with bronze leaves, fallen off here and there and mended with gold. The collar is a wreath of laurel, second place, silver, gone black, and in it the two buds shine, two oil lamps with aqua flames, which have not gone out for two thousand six hundred years, the brightest point. One of the gigantic back feet stands on the starting line, the marble is worn away to a hollow there. Along the horizon a race track runs round the entire Earth. And before it, on the line, so small that one nearly does not see her, stands a tortoise. She is so old now. She has taken off the medal. She has only come to say it. Low camera looking up, three-quarter view, whole body, antlers and ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* I only won, she says, because you were asleep. I have known it the whole time. You are faster. It is so quiet that one hears the marble. The hare looks at the medal. Then it lies down in the grass, very slowly, shuts one eye, and winks with the other. Off you go. The tortoise goes. Later it looks at the enemy: you are not a tortoise. You get no head start.


### 9.5 Frozen (Ice Cream)
**Ladies and gentlemen: hop, hop, and now the quadruple. Nobody has ever landed it. It has not either, but look at that smile.**

**Colours:** rink ice #BDEBFF, deep blue #14306B, sequin white #FFFFFF, costume rose #FF7FB6, silver #CBD8E6.

**Everyday moves:** Idle: bows. Walk: glides on one leg, the other one up behind. Run: backward, smiling at us, does not see the wall. Eat: elegantly, little paw out.

**Moment it gains the mutation (30 frames):** It treads on a puddle; the puddle freezes under it; its feet go off in different directions (1-12), it paddles, it whirls, faster, arms over its head, it is a pirouette, a white column of ice dust (13-18), stop: skates of ice, a costume with sequins, one leg up behind, music, a rose lands beside it; for a moment it is perfect; then not (19-30).

**Its powers:** Leaf Whip becomes two blades of ice in a pirouette. For artistic impression there are extra points. Frost Jab and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the four-leaved shape on top, the round spots on the shell and the small nest it sits in, and change the rest as described. The shell is an egg of clear blue ice, polished like a rink, with tracks scratched on it, loops, eights, one that ends very suddenly, the round spots are snow crystals like sequins. The four-leaved shape on top is a small fur bobble with four silver ribbons. The nest is a heap of snow from the skates. Between two scratches a slit has opened, cyan-white floodlight, the brightest point, and in it a nose, powdered. Roses, cuddly toys and a glove lie round it on the ice. Behind it, at a small desk, sit three judges, a walrus, a walrus and a very small walrus, in fur coats, with empty score cards and a pencil. The very small one has already written down a 10, he has to hide it. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* The spotlight. The egg turns, on its tip, slowly, quicker, a blur. The walruses lean forward. It staggers. The very small one can no longer look. Hatch: it bursts into a thousand crystals in the middle of the spin, and the baby stands there, paws up, on one leg. For one second. Two. Plop.

**Baby**
> Redesign the baby hare in image 1. Keep it round as a bun, with two broad ears, huge eyes, two small front teeth, tiny front paws, big back feet and a short tail, and change the rest as described. Cute and funny. The baby has a costume. That is the most important thing. A little white-blue ball of fur in a rose-coloured skirt with sequins, a tiny feather between its broad ears, skates of ice on its too large feet, laces everywhere. It is standing on the ice for the very first time, and the ice does not want that: its legs have moved off to the left and right, further and further, it is almost doing the splits, and it is looking at us with enormous eyes and with a professional smile that is trembling at the edges. It has got hold of a chair, and pushes it along before it. On the chair sits the smallest walrus and holds up a 10. Its bottom has already left a row of round dents in the ice, eleven of them, all the way across. A star of light on its front tooth is the brightest point. Eye-level three-quarter view, whole creature and both ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* It lets go of the chair. One second. It is standing! It is standing! It is so surprised that it claps. That is dent number twelve. 10, holds up the walrus.

**Grown**
> Redesign the young hare in image 1. Keep it slender and fast, with very long ears rolled up at the tips, long powerful back legs with very large feet, short front legs and a flat tail like a rudder, and change the rest as described. Clever and dangerous. Music: a storm. A slim young hare, white-blue, silver sequins like scales, sweeps over a frozen lake at night so fast that it leans nearly flat, one paw lightly on the ice, and behind it the lake is cut open, a wall of splinters rises like a wave. On its immense back legs it wears skates, blades as long as scythes, blue-white, singing. The long ears lie along its back with ice feathers. A rose between its teeth. It has written its name on the ice, in one stroke, with flourishes, and the enemy is standing in the middle of the B, and the ice there is just beginning to come away in the form of a B. The spotlights of a whole stadium behind it. All the judges have their pencils up. Its left blade, white-hot with cold where it cuts, is the brightest point. Low three-quarter view, dynamic pose, whole body, both ears and both back feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Hop. The hall holds its breath. Hop. It pulls in its ears. Up, once, twice, three times, four times, it has got it! It lands: on the enemy. The walruses whisper together. That is not in the rules. It is not forbidden either.

**Apex**
> Redesign the great hare in image 1 as the key art of a final boss pet. Keep it readable as the same mighty hare with long ears, two branching antlers, a thick collar round its neck, two glowing round buds on the collar, gigantic back legs and feet, and change the rest as described. Huge and overwhelming. Tonight is the grand final, and the winter has come to see it. A gigantic hare of glacier ice and new snow stands on the tip of one blade on a frozen ocean, the other back leg raised in a perfect line up to the stars, white-blue fur like falling snow, a costume of northern lights, rose, cyan, silver, embroidered with frozen drops like diamonds. The antlers are two ice sculptures, swans, feathers, crowns, as fine as lace, icicles ringing on them. The collar is a stole of snow with frozen roses, in it the two buds, two spotlights of blue-white ice, their beams going right across the sky, the brightest point. Both blades are as long as bridges, under them the ocean cracks in the pattern of a snowflake from horizon to horizon. Mountains sit round it like a crowd, with scarves. At the edge of the ice, tiny, on a chair, sits a walrus, no longer so small, with grey whiskers, and has only one card. It is quite worn. He has not needed another one in his whole life. Low camera looking up, three-quarter view, whole body, antlers and ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Hop. Hop. It jumps. One turn. Two. Three. Four. The northern lights wrap themselves round it. Five, nobody has counted on that. It comes down. It wobbles. The blade. The ears. The whole winter leans over to the left with it. It stands. Silence. 10, holds up the walrus. Then it falls on the enemy.


### 9.6 Mecha (Hot Sauce)
**Your parcel was delivered yesterday. Through the window. It was closed. Please rate us.**

**Colours:** courier orange #FF7A1A, steel grey #8C98A8, scanner cyan #29E6FF, cardboard #C89B62, asphalt black #15181E.

**Everyday moves:** Idle: scans us: not at home. Walk: beep, beep, reverses. Run: the shortest way is straight through. Eat: signs for it first.

**Moment it gains the mutation (30 frames):** A parcel lands before it, PLEASE ASSEMBLE YOURSELF (1-12), it opens it, there are only screws in it, and one leg; more parcels, from all sides, bam, bam, they burst open, steel, pistons, a helmet (13-18), a barcode burns itself on to its bottom, beep; a rucksack with rockets; in its paw a list with nine million addresses; it looks at the clock (19-30).

**Its powers:** Leaf Whip becomes two parcel tapes, rrrrratsch, left and right. The enemy is well packed. This way up. Pepper Burst and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the four-leaved shape on top, the round spots on the shell and the small nest it sits in, and change the rest as described. The shell is a parcel, the shape of an egg, which nobody had a box for: cardboard, stuck together out of a hundred strips, rolled round with tape, dented on every side. The round spots are stamps and stickers: FRAGILE, on it a footprint. The four-leaved shape on top is an orange propeller with four blades. The nest is a mountain of packing peanuts. In a scanner slit in front a cyan line runs to and fro, the brightest point, and an eye behind it is looking for us on the list. It says THIS WAY UP, with the arrow pointing down. A small elderly pigeon in a postman's cap with a leather satchel stands next to it, one single letter under his wing. He has been doing this for forty years. He is on foot. He gives the egg a long, hard look. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small orange accents rim light, dark steel blue background.

*Animation and VFX:* The egg beeps. The propeller starts, it lifts off, hits the ceiling, the lamp, the cupboard, lands. Delivered. The pigeon rings at the door, wipes his feet, hands over the letter, tips his cap. Hatch: rrratsch, the tape comes off in one go, bubble wrap, pop, pop, pop, and in it, upside down, sits the baby, with a bill.

**Baby**
> Redesign the baby hare in image 1. Keep it round as a bun, with two broad ears, huge eyes, two small front teeth, tiny front paws, big back feet and a short tail, and change the rest as described. Cute and funny. The baby is on its trial day. A round little robot hare, courier orange, riveted, two radio antennas for ears, one bent over, huge round screen eyes with a loading bar in them, a cap that has slipped down. On its back it has a parcel, five times larger than it is, tied on with string; its feet no longer touch the ground, it is hanging behind on the parcel and paddling. It has already rung. It has already run away. It has come back because it had forgotten to leave the parcel. Now it is holding out a tiny scanner to us, with both paws, and a card: WE DID NOT FIND YOU, and we are standing before it. In the parcel somebody is snoring. The cyan of the scanner in its paws is the brightest point. Eye-level three-quarter view, whole creature and both ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small orange accents rim light, dark steel blue background.

*Animation and VFX:* Beep. It is so glad! It gives us the card, gives us the parcel, gives us the scanner, gives us its cap. It waves. It hops off. It is much lighter now. The parcel opens. In it is the pigeon. He had only wanted to sit down for a moment.

**Grown**
> Redesign the young hare in image 1. Keep it slender and fast, with very long ears rolled up at the tips, long powerful back legs with very large feet, short front legs and a flat tail like a rudder, and change the rest as described. Clever and dangerous. There are nine million addresses, and it is one minute to midnight. A lean machine of orange steel and black carbon breaks through a wall, bricks hang in the air round it, in the wall behind it one can see the hole in the exact shape of a hare with long ears, and behind that a second one, and a third, all in a straight line. The immense back legs are steam hammers with pistons, the soles glow, asphalt boils under them. Two turbines on the back, blue fire. Long antenna ears with rotating blades at the tips. One shoulder has opened: a launcher in which parcels lie in a row, neatly labelled, with pretty ribbon. In its visor runs a cyan line with a target cross, and next to the enemy's head stands: DELIVER TO HAND ONLY, the brightest point. Behind it, far behind, out of breath, on a moped, the pigeon. Low three-quarter view, dynamic pose, whole body, both ears and both back feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small orange accents rim light, dark steel blue background.

*Animation and VFX:* Hop, it scans his face. Hop, it scans his house. HOP: here, a parcel for you. It weighs four tons. Would you sign for it, please? The enemy looks for a pen. It has got one. The pen weighs four tons as well.

**Apex**
> Redesign the great hare in image 1 as the key art of a final boss pet. Keep it readable as the same mighty hare with long ears, two branching antlers, a thick collar round its neck, two glowing round buds on the collar, gigantic back legs and feet, and change the rest as described. Huge and overwhelming. From today, it delivers before you have ordered. A titan of steel stands with one foot in the harbour, the other one on the motorway, orange plates, black cables, pistons as high as towers, between its shoulders the largest warehouse in the world, thousands of lit gates, conveyor belts running through its ribs like veins, parcels, parcels, parcels. The antlers are cranes, radio masts and landing strips, hundreds of small drones swarm in them like birds. The collar is a ring of runways with flashing lights, in it the two buds, reactors, cyan-white, howling, the brightest point. Its visor writes routes on the clouds. Whole streets have been folded over so that they are shorter. The gigantic feet have flattened a mountain, it was in the way of the satnav. On its little front paw, right at the front, it is holding a small old pigeon in a postman's cap. In his satchel there is one single letter, handwritten, with a stamp stuck on crooked. The address is smudged. No scanner in the world can read it. Low camera looking up, three-quarter view, whole body, antlers and ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small orange accents rim light, dark steel blue background.

*Animation and VFX:* Beep, not found. Beep, not found. Nine million conveyor belts stand still. The pigeon puts on his glasses. He knows the handwriting. Second on the left, he says, by the lime tree, grandma lives there. The titan kneels down. They go together, on foot. It rings the bell. It wipes its feet. Then it remembers the enemy. He was not at home for him this morning either.


### 9.7 Voidtouched (Sushi)
**The rabbit hole. It waited for a rabbit for so long. In the end it came out and went to look for one.**

**Colours:** hole black #06050A, earth violet #3A1E4F, eye magenta #FF2A93, root pale #D9CBE6, lost-sock rose #E88BB8.

**Everyday moves:** Idle: a stone rolls in; one listens; one listens for a long time. Walk: slides over the floor like a shadow, gets up, sits. Run: is simply over there, too. Eat: it falls in. It is not swallowed. It is falling still.

**Moment it gains the mutation (30 frames):** There is a small round hole in the ground beside it; it looks in, hello?; hello, says the hole, a bit too late (1-12), it takes a step back; the hole takes a step forward, it is under its feet now; the ears are the last thing one sees (13-18), quiet; then the hole pulls its edges up, high, like a sack, folds two long corners in it, for ears; opens two eyes: hello, it says, this time first (19-30).

**Its powers:** Leaf Whip becomes two edges of a hole that snap shut from left and right. The enemy falls for a moment, and comes from above. Blade Roll and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the four-leaved shape on top, the round spots on the shell and the small nest it sits in, and change the rest as described. The shell is no shell, it is a round hole standing up, egg-shaped, black, its rim is turf, torn earth and pale roots, and everything round it slopes a little toward it. The round spots are smaller holes in the big one. The four-leaved shape on top is a clover with four leaves, black, upside down. The nest is a molehill of violet earth. Deep, deep in it, very far down, two magenta lights stand side by side, the brightest point, looking up, and they are coming nearer. From the depths things are drifting upward: a pocket watch, a teacup, a small shoe. At the edge squats a tiny rabbit with a lantern on a string, he has already let down forty metres of string. It is his burrow, he believes, he is only just moving in. He has flowers in a pot with him and a doormat. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The string goes tight. It is pulled, twice, friendly. The rabbit pulls twice. From below come up: flowers in a pot, a doormat, WELCOME. Hatch: the hole blinks. It pulls in its rim, crumples up like a paper bag, hops. Behind it, where it was, lies lawn. The rabbit stands on it, with his doormat.

**Baby**
> Redesign the baby hare in image 1. Keep it round as a bun, with two broad ears, huge eyes, two small front teeth, tiny front paws, big back feet and a short tail, and change the rest as described. Cute and funny. The baby is a small hole that wants to be a hare, so much. It has pulled up its edge of turf and earth to a little ball, two flaps of grass as ears, one keeps falling down, a dandelion as a tail, stuck on. Where the face should be, it is black and goes down a long way, and in there float two large, hopeful, hot magenta eyes, the brightest point, and two front teeth, they are two small milk-white stones. It has made itself a list: HOP. SNIFF. CARROT. Behind HOP there is a tick. It is just trying carrot: it has thrown it in, and now it is listening, with its head to one side, and it has a good long wait. The tiny rabbit with the lantern is standing in front of it and is showing it how one wiggles one's nose. It has not got one. It wiggles its eyes. Eye-level three-quarter view, whole creature and both ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Very quietly, from far below: plop. It beams. CARROT, tick. It looks at the list. The next thing on it is FRIEND. It looks at the rabbit. The rabbit goes one step back. Then two steps forward. He holds his hat tight.

**Grown**
> Redesign the young hare in image 1. Keep it slender and fast, with very long ears rolled up at the tips, long powerful back legs with very large feet, short front legs and a flat tail like a rudder, and change the rest as described. Clever and dangerous. Do not look down. Down is looking for you. A young hare of nothing leaps across a night-dark meadow, and it has no body, only an outline: a hem of torn turf, clods of earth and pale, clutching roots, and inside it shaft after shaft leads down, stairs, doors in the walls of the shaft, lamps still lit, an armchair, falling. Long ears like two torn-off strips of meadow, burrows in them, magenta eyes blink in there. The immense back feet stamp, and wherever they come down, a round hole stays behind in the ground, black, and out of each of these holes in the same second the same foot is stretched upward from below. The enemy is standing between eleven of them. His hat is already missing; it has just come out of the hole behind him, a bit older. The magenta eye far down in its chest, wide open, is the brightest point. Low three-quarter view, dynamic pose, whole body, both ears and both back feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* It leaps up and is gone. The meadow is quiet. There is one hole more than before. The enemy counts them again. Eleven. Twelve. He lifts his foot. Under it is the thirteenth.

**Apex**
> Redesign the great hare in image 1 as the key art of a final boss pet. Keep it readable as the same mighty hare with long ears, two branching antlers, a thick collar round its neck, two glowing round buds on the collar, gigantic back legs and feet, and change the rest as described. Huge and overwhelming. At the bottom of every hole there is another one, and at the bottom of the last one it sits and has listened to all of us. A gigantic hare rises against the night, and one understands only slowly that it is not standing there, but that the landscape has a hole there: hills bend up at its rim, meadows hang from it like fringes, a road breaks off with its lamps, rivers run into it without a sound. The antlers are roots, pale, endlessly branched, they are growing upside down into the sky, with small burrows hanging on them like nests, and in each a light goes on. The collar is a wreath of torn earth and black clover, and in it the two buds are two burning eyes of magenta, round, sleepless, the brightest point, and behind them, down, down, down, hundreds of pairs just like them, smaller and smaller. In the depths of its chest slowly fall: a tea table, laid, an entire train, last winter. Its gigantic feet are not there, there one only sees stars, and they are underneath us. On the edge of the abyss, on a doormat, WELCOME, sits a tiny rabbit with a lantern, legs dangling, and has made two cups of tea. Low camera looking up, three-quarter view, whole body, antlers and ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The rabbit throws a lump of sugar into it. They wait. It takes a whole night. Plop. The great magenta eyes shut for a moment. Nobody has ever stayed until the plop. Then it pulls in all its edges very quietly, so that the rabbit does not slip. The enemy, however, it lets go of.


### 9.8 Cosmic (Pizza)
**There is a hare in the moon. Look closely. It has got a hammer, it is making dumplings, and every blow is a star.**

**Colours:** moon white #F4F1FF, night violet #2B1E66, star cyan #5FE4FF, dumpling pink #FFB3D1, lantern gold #FFD166.

**Everyday moves:** Idle: kneads something. Walk: long slow leaps, it weighs less than others. Run: from crater to crater. Eat: rolls it into a ball first, all food is a dumpling if you want it to be.

**Moment it gains the mutation (30 frames):** It is night, the moon is full; it looks up; up there somebody is looking down; the somebody waves with a hammer (1-12), a beam of silver, it is drawn up, small, smaller, a dot on the moon (13-18), dong; dong; DONG: the whole sky lights up, new stars jump out in all directions; it comes back down, white all over with flour, and the flour glitters (19-30).

**Its powers:** Leaf Whip becomes two swings of a wooden hammer. Stars fly off, cyan and white, and the enemy is a good deal flatter. Cheese Wall and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the four-leaved shape on top, the round spots on the shell and the small nest it sits in, and change the rest as described. The shell is a small round moon, pulled into an egg, white and silver, the round spots are craters, one of them with a tea light in it. The four-leaved shape on top is a wooden four-leaf windmill with a paper lantern. The nest is a big wooden tub, a mortar with golden bands, in it violet night like dough with stars in it. In the largest crater a round door has gone up, star-white and cyan light, the brightest point, and in it one sees the shadow of two ears, and an arm that is swinging a hammer. Dong. It smells of sweet rice. A round pink dumpling with a face, tiny legs and a leaf for a skirt is standing in front of it on tiptoe and has brought along a friend, a green one. They want to see where they come from. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Dong, from inside; both dumplings hop up a little. Dong. The green one takes the pink one by the hand. DONG. A new star flies out of the crater, up, and stays there. Hatch: the moon opens like a bun, steaming, and in it sits the baby and has flour on its nose, ears, everywhere.

**Baby**
> Redesign the baby hare in image 1. Keep it round as a bun, with two broad ears, huge eyes, two small front teeth, tiny front paws, big back feet and a short tail, and change the rest as described. Cute and funny. The baby is as round as a dumpling, for it once fell asleep in the dough. A snow-white fluffy moon ball, a glimmer of cyan in its fur, violet night eyes, very large, with real stars in them, two broad silver ears, dusted with flour. It is wearing an apron right down to its feet and has got a wooden hammer that is three times as heavy as it is. It has just swung it up, with all its strength, and now the hammer is up there, and it is hanging on it, its feet are no longer on the moon, it is a very small moon. In the tub in front of it is the dough, in the dough there is a print, exactly like its face. Little stars that have turned out crooked lie to cool on a cloth: one has six points, one has two, one is a heart. The pink dumpling with the face gives it a push. The cyan-white star on its hammer is the brightest point. Eye-level three-quarter view, whole creature and both ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Dong! The hammer comes down, the moon wobbles, down on Earth all the seas slop over a little. It holds up the star. It is a potato. It is so proud. It hangs it up, on the spot, next to the others.

**Grown**
> Redesign the young hare in image 1. Keep it slender and fast, with very long ears rolled up at the tips, long powerful back legs with very large feet, short front legs and a flat tail like a rudder, and change the rest as described. Clever and dangerous. At full moon it comes down, for down here there are things that have not been flattened enough yet. A slim silver-white hare leaps in an enormous, slow arc, from the moon right down to us, one can see its whole path as a trail of star dust, and above it the moon has an empty patch, exactly in its shape. Midnight violet marks on its flanks like constellations, joined up in cyan. A headband, sleeves tied up like a cook's. With both front paws it swings a colossal hammer of moon wood, golden bands, craters on the striking face, high over its head, and space curls round it like dough. Its immense back legs are stretched out in front, its soles leave a glowing print even in the air. Seven star dumplings on a stick on its back, like arrows. The striking face of the hammer, cyan-white, is the brightest point. Low three-quarter view, dynamic pose, whole body, both ears and both back feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Hop: dong, the valley is flat. Hop: dong, the hill is flat. It dusts the enemy with flour, front and back, so that he does not stick. HOP.

**Apex**
> Redesign the great hare in image 1 as the key art of a final boss pet. Keep it readable as the same mighty hare with long ears, two branching antlers, a thick collar round its neck, two glowing round buds on the collar, gigantic back legs and feet, and change the rest as described. Huge and overwhelming. When there is a new moon, that is because it has had to go out for more rice. The night is a bakery without walls. A gigantic hare of moonlight kneels over the Earth, which in front of it is a mortar with a golden rim, full of violet dough, in which whole nebulas are being kneaded. White-silver fur, craters like dimples, soft as flour, the Milky Way as an apron round its middle. The antlers are branches of a silver cassia tree with thousands of paper lanterns in gold, swaying, small moths of light round them. The collar is a twisted rope of rice straw with pink dumplings, in it the two buds, two full moons, star-white with a cyan edge, the brightest point. It has raised the hammer up into the top edge of the universe, a tree trunk of a thousand years, and around the hammer the stars from the last blow are still flying. Behind its gigantic feet stand trays up to the horizon, with constellations to cool down. In the middle of a very small tray sit two dumplings, a pink one and a green one, with little legs, they have got old, a bit cracked, arms round one another, and are watching. Low camera looking up, three-quarter view, whole body, antlers and ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Every evening it makes one star too many. Nobody knows why. It rolls it very small between two paws, blows on it, and sets it down between the two on the tray. It is still warm. They edge closer. Then it takes the hammer in both paws. Dong. Dong. The enemy looks up.


### 9.9 Prismatic (Energy Soda)
**A bouncy ball. Somebody threw it once, on a Monday, rather hard, indoors.**

**Colours:** white #FFFFFF, red #FF2340, orange #FF8A00, yellow #FFE600, green #18E060, blue #1E90FF, violet #A02BFF.

**Everyday moves:** Idle: does not exist; boing. Walk: boing. Run: boing boing boing boing, vase. Eat: catches it on the way past.

**Moment it gains the mutation (30 frames):** A tiny rubber ball falls on the floor beside it, boing; it looks after it, up, down (1-12), higher each time, faster, red, yellow, blue, its head goes along, it gets quite dizzy, it hops after it, swallows it by mistake (13-18), silence; its left foot twitches; boing, says its tummy; and then it goes off, against the wall, the ceiling, us, every impact in a new colour (19-30).

**Its powers:** Leaf Whip becomes boing, boing: left wall, enemy, right wall, enemy. It had not even aimed. Sugar Rush and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the four-leaved shape on top, the round spots on the shell and the small nest it sits in, and change the rest as described. The shell is a rubber ball in the shape of an egg, glossy, transparent, with wild swirls of pure red, orange, yellow, green, blue and violet deep inside, glitter floating in it. The round spots are bubbles. The four-leaved shape on top is a splash of paint that has frozen with four drops. The nest is a coil spring under tension, squashed flat, trembling, a brick on top of it, holding it down, for now. Where the light goes through it, a star of white light stands in its middle, the brightest point, and an eye behind it that is looking at the brick, and only at the brick. Round it an entirely white, extremely tidy living room full of vases. A black cat with a dustpan and brush sits on the sofa arm, and he looks at us: do not do that. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The brick slips, one millimetre. The cat stretches out a paw, pushes it back. Two millimetres. Back. A fly lands on the brick. The cat looks at the fly. Hatch: BOING. Through the ceiling. One hears it going upstairs, vase, vase, vase, and then coming down again, and it has burst, and the baby is in it, and goes straight on up.

**Baby**
> Redesign the baby hare in image 1. Keep it round as a bun, with two broad ears, huge eyes, two small front teeth, tiny front paws, big back feet and a short tail, and change the rest as described. Cute and funny. The baby has been in the air since breakfast. A round ball of shiny rubber with short broad ears that flap behind it, swirls in all pure colours like a lollipop, huge eyes, both of them spinning in spirals, two front teeth, cheeks pressed by the wind. In the picture one sees all its last six positions at the same time, each in another colour, red on the floor, orange on the lamp, yellow in the fruit, green on the TV, blue on the ceiling, violet in the cat. It would very much like to stop. It waves to us each time it comes past, politely: good morning. Good evening. All round it, in the air, at the same height: a vase, an apple, the goldfish with its bowl, the cat. White impact stars, the largest one at its squashed foot, the brightest point. Eye-level three-quarter view, whole creature and both ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Boing. It gets lower. Boing. Lower still. Boing. It rolls. It rolls to a stop against a slipper. Silence. It breathes out. The cat breathes out. The goldfish falls into the bowl. It gets hiccups.

**Grown**
> Redesign the young hare in image 1. Keep it slender and fast, with very long ears rolled up at the tips, long powerful back legs with very large feet, short front legs and a flat tail like a rudder, and change the rest as described. Clever and dangerous. It has done the sums on it: eighteen walls, one floor, and you. A slim young hare of transparent hard rubber shoots through a dark hall from wall to wall, and its path hangs behind it in the air like a drawing of light, straight lines, sharp angles, each in another pure colour, red, orange, yellow, green, blue, violet, and wherever it has touched the wall, there is a dent like from a cannonball with rings of colour. Its immense back legs are squashed flat against the last wall, a spring made of light, tensed to the utmost, the wall is bulging outward. Long ears streaming back, stretched thin like rubber bands. Its grin is wider than its head. The enemy in the middle is standing already in a cage of coloured lines, and does not know it yet: the last one that is missing goes through the place where he is standing. The white-hot flash between the wall and its soles is the brightest point. Low three-quarter view, dynamic pose, whole body, both ears and both back feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Everything stops for a moment, and one can follow the line with one's eyes: wall, lamp, wall, ceiling, wall. Oh, says the enemy. Boing, boing, boing, boing, boing. It lands on its feet, licks its finger, draws a small white chalk mark.

**Apex**
> Redesign the great hare in image 1 as the key art of a final boss pet. Keep it readable as the same mighty hare with long ears, two branching antlers, a thick collar round its neck, two glowing round buds on the collar, gigantic back legs and feet, and change the rest as described. Huge and overwhelming. They have put up nets round the Earth, for its sake. A gigantic hare, clear as glass, soft as rubber, in its body swirls of all pure colours roll like storms on a giant planet, squats, squashed down to a mighty, trembling spring, on a continent, and the continent is bending beneath it like a trampoline, cities on its edge are sliding down in their armchairs. The antlers are splashes of colour, thrown up and frozen in the air, red, orange, yellow, green, blue, violet, with drops like balls on the tips. The ears are pressed flat, stretched back beyond the horizon. The collar of thousands of small bouncy balls, all trembling, and in it the two buds, two spheres of pure white light in which every colour turns, the brightest point. Above it, in the sky, one sees where it was before: a round dent in the moon, a dent in the sun, a very embarrassed Saturn. In front of it, in the midst of a white, completely tidy living room without walls, on the arm of a sofa, sits an old black cat with a dustpan. Beside him stands one single vase. The last one. Low camera looking up, three-quarter view, whole body, antlers and ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The cat looks at it. It looks at the vase. It trembles, all the oceans tremble. It would so like to. It holds on to itself with both paws. It bends forward, quite slowly, and gives the vase a kiss, without a sound. The cat gets something in his eye. Hop. Hop. It turns round to the enemy. He is not a vase.


### 9.10 Celestial (Dragon Fruit)
**You found a coin. The bus waited for you. It did not rain. That was all its work, and it would like you to know that it was a pleasure.**

**Colours:** luck white #FFFDF2, halo gold #FFD76A, spring sky #AEE0F7, clover mint #A8EBC0, blush pink #FFC6D6.

**Everyday moves:** Idle: goes through its notes; oh, that one has a maths test. Walk: leaves four-leaved clovers behind; for others. Run: late for the bus, so that the bus can wait. Eat: gives away the bigger half.

**Moment it gains the mutation (30 frames):** It finds a clover: one, two, three, four leaves; it looks round; behind it somebody is sitting there and is sad; it holds it out to them (1-12), the somebody smiles; and now a small light goes on up in the clouds, a door, a golden staircase, each step is a clover leaf (13-18), two small wings pop out of its back, pop, pop, a halo comes rolling after it, hop, over one ear, and a very long list unrolls itself (19-30).

**Its powers:** Leaf Whip becomes two swings of golden clover. The enemy has bad luck now, but only until teatime. Dragon Breath and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the four-leaved shape on top, the round spots on the shell and the small nest it sits in, and change the rest as described. The shell is mother-of-pearl, white and gold, softly shining, the round spots are small golden coins, all of them heads up. The four-leaved shape on top is a golden four-leaved clover with a tiny halo. The nest is a cloud with a post box in it: WISHES, PLEASE NO PONIES, and a pony is looking out. In front a small golden flap has gone up, like on an advent calendar, warm white-golden light, the brightest point, and in it a wink. Round it things happen: a slice of bread is just falling, butter side up, a ladder stands there, and nobody goes under it, a black kitten sits there and everybody strokes it. A tiny ladybird is counting his spots, there are only six, he is quite downhearted, and he has not looked behind him yet. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* From the flap comes a small paw with a tiny brush, dab. The ladybird counts again. Four, five, six: seven! He looks round. The flap is shut. The egg is whistling. Hatch: a rainbow, a small one, ends exactly on it, ding, and it opens, and in it instead of a pot sits the baby and is already waving.

**Baby**
> Redesign the baby hare in image 1. Keep it round as a bun, with two broad ears, huge eyes, two small front teeth, tiny front paws, big back feet and a short tail, and change the rest as described. Cute and funny. The baby is on duty for the first time, and it has a uniform: a halo, which is slipping, and two tiny downy wings. A small creamy-white fluff ball, golden clover pattern on its cheeks, enormous kind eyes, broad ears, blush pink inside. It has a wish on a slip of paper: PLEASE LET ME NOT DROP MY ICE CREAM. It is taking this very seriously. It is lying stretched out on the pavement, all paws spread, eyes squeezed shut, and exactly above it, in the air, upside down, hangs a scoop of strawberry ice cream. Behind it one sees a very small boot, stumbling. The ladybird with the seven spots is standing at the side and is giving directions: a bit to the left. The golden shimmer on its tilted halo is the brightest point. Eye-level three-quarter view, whole creature and both ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* Splat. Right on its head, upright, perfect. It opens one eye. It lifts it off, puts it back on the cone, blows a bit of fluff off it. A small hand takes it, a small voice says: that was lucky. It can hardly stand still for joy.

**Grown**
> Redesign the young hare in image 1. Keep it slender and fast, with very long ears rolled up at the tips, long powerful back legs with very large feet, short front legs and a flat tail like a rudder, and change the rest as described. Clever and dangerous. Nothing against you, but the other one had asked for it so nicely. A slim, shining young hare, pearl white with golden stripes, races across a dusk-blue sky, over clouds, telegraph wires, umbrellas, two small wings beating very fast behind its shoulders, a messenger bag full of golden letters, the long ears laid back, clover-shaped sparks flying off its immense back feet with each jump. In front of it hovers, turning, a golden coin as large as a shield, it has just kicked it up into the air, and on its two sides one can see: on the one LUCK, on the other one OH DEAR. The enemy is standing underneath and looks up. All round him little things are already beginning: a shoelace opens, a banana skin wanders up, a pigeon takes aim, a small cloud all of his own is arriving. The turning edge of the golden coin, blazing white, is the brightest point. Low three-quarter view, dynamic pose, whole body, both ears and both back feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* The coin turns, turns, turns. It lands on its edge. Both look at it. It rolls away, slowly, in a curve, round the enemy, between his feet, plink, against a small stone. It falls. Oh dear.

**Apex**
> Redesign the great hare in image 1 as the key art of a final boss pet. Keep it readable as the same mighty hare with long ears, two branching antlers, a thick collar round its neck, two glowing round buds on the collar, gigantic back legs and feet, and change the rest as described. Huge and overwhelming. Somebody has to be lucky. It has made sure of that, each single time, since there have been people who cross their fingers. A gigantic gentle hare of light stands behind the evening, one paw on the roofs, fur of white-golden cloud, two small wings, much too small for it, they beat all the same. The antlers are a tree of gold, on it hang by threads all the things that anyone has ever called lucky: horseshoes, coins with a hole, a very worn teddy, a football sock, never washed, thousands, tinkling. The ears stand like two sails in the last sun. The collar of clover, mint green, all with four leaves, all picked with love, in it the two buds, two warm golden lanterns, the brightest point. From its gigantic foot, white as snow, flowers and small coincidences fall over the city: two people take the same umbrella, a letter turns up, a train is late, and somebody just catches it. Before it, on the tip of its claw, sits an old ladybird with seven spots, he has a slip of paper with him, and has written it himself. He has never wished for anything before. Low camera looking up, three-quarter view, whole body, antlers and ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* It puts on its glasses. On it stands: I WISH IT SOME LUCK TOO. It reads it twice. Nobody has ever thought of that. A small cloud moves to one side, a leaf falls, quite slowly, from all the way up there, seven leaves, golden, lands on its nose. It sneezes, and the whole sky says: bless you. Then it turns the page. Ah. The enemy. Today is not his day.


## 10. Build notes
- **Order:** normal Apex, Grown, Baby, Egg first, then mutations. No image, no model: I need your picture of each one before I build it.
- **This is the first `Master_Hopper`.** Build the armature here once, with exactly the 22 names in section 1, test it in Roblox, then reuse it for 014 and 018. After that the names can no longer change.
- **What the other two do with it:** 014 is a toad without long ears; its ear bones can carry the lily-pad hat, later the flower. 018 uses the two wing bones.
- **Model:** 3D shape from your `_Clean` image, cleaned in Blender to the triangle limits in section 2, painted texture plus a glow map for the two buds and the eyes. Mutation pieces count toward the limit.
- **Back legs:** three parts, and they fold like a Z. Put enough loops round knee and heel, or it creases when it crouches. The foot stays flat until the last 2 frames before take-off.
- **Ears:** two bones each, soft weights in the middle. They come 4 frames late, and they swing past and back once. That does more for it than any effect.
- **Antlers:** hard, weight 1 on HeadBone. Leaves as a few solid tufts, not single flat cards. The bird is a separate small mesh and may be left out on phones.
- **Hops and the game:** the clips hop on the spot; the game moves the pet. Time the walk so that the feet are on the ground when they should be, or it slides.
- **The third hop:** in every battle clip the two small hops are in frames 1-6. Never leave them out; they are what the player learns.
- **Luck is only acting.** The things that miss it are little props in the idle and gain clips. It has no real dodge chance; its numbers are the same as for every other Common.
- **Holes:** Toxic and Voidtouched must not have real holes through the body. Paint them dark with a lit edge; a round sunken dent is enough.
- **Black mutation:** Voidtouched needs a bright edge on the texture or a `Highlight`, or the shape is lost on a dark arena.
- **Effect size:** Egg shows the core only, Baby one funny accident, Grown one floor or drawing effect, Apex everything. Lower the particles on phones.
- **Bright light:** keep full-screen white under a quarter of a second and never flash quickly several times in a row, above all with Prismatic; it can be dangerous for some players.
- **Timing:** about half a second of wind-up, brightest in the first quarter, quick fade. The largest flash belongs to evolution, gaining a mutation and the ultimate.
- **Not tested yet:** no image, model or animation has been made from this file. Only the effects in section 11 are built.

## 11. Built VFX for every interaction
These effects exist: 101 for this creature, plus 40 for its 10 mutations. They are in `assets/vfx/creatures/CreatureVfx.rbxm`, and a picture of each is in [vfx/012_VFX.jpg](vfx/012_VFX.jpg) (mutations: [Mutations_VFX.jpg](../_SHARED/Mutations_VFX.jpg)).
17 are made for this creature alone; change them in `LineRecipes.luau`. Names with ^ are shared by Nature creatures and names with * by all creatures, in this creature's colours and shapes; change them in `Recipes.luau`. Shared foods and combos also play this creature's own twist on top. Then run `lune run BuildCreatureVfx`.
Not done yet: the game does not play them (a separate step), nobody has looked at them in Roblox Studio, and the pictures in `sprites/` need uploading, with their ids in `Sprites.luau`.

**Egg**

| Effect | What the player sees |
|---|---|
| EggAura | a clover turns on top, pollen floats |
| EggWobble | leaves shake loose |
| EggTouch * | a soft ring and a few clovers answer the hand |
| EggHatch | the clover spins, the shell peels off like leaves |

**Everyday**

| Effect | What the player sees |
|---|---|
| Idle | a leaf lands, a leaf leaves |
| Walk * | its own print glows and fades under each step, clovers jump up |
| Run | each hop throws up grass |
| Jump * | a ring stays where it left the ground |
| Land * | dust ring and a small bounce of clovers |
| Happy | flowers pop open wherever it lands |
| Bored * | it blows out a few clovers and watches them |
| EatBite * | clovers chip off at each bite |

**Growing**

| Effect | What the player sees |
|---|---|
| GainXp * | a few clovers fly into its chest |
| LevelUp * | its sign opens on the floor, clovers lift it in a pillar of light |
| EvolveBaby | out it hops, one leaf falls on its nose |
| EvolveGrown | a whirl of leaves, it lands on one foot |
| EvolveApex | flowers bloom in a ring, a crown of branches grows |
| ApexAura | a garden grows round its feet |
| LearnPower * | clovers fly into its head and light up |
| GainMutation * | it goes dark, then bursts out in its new colours |
| EmpoweredGlow * | a bright outline of light and slow gold sparks that stay on |
| FavouriteFood * | hearts burst out with its clovers |
| RefuseFood * | a grey puff; the food bounces off |

**Player and base**

| Effect | What the player sees |
|---|---|
| Petted * | hearts float up |
| Placed * | its sign lights up on the floor under it |
| PickedUp * | a short trail of clovers from the floor |
| GiveMoney * | coins jump out of it |
| Stolen * | a red alarm ring and sweat drops |
| Saved * | a shield flashes, then hearts |
| Sold * | it turns into light and coins |
| Fused * | light is drawn in, a pause, then a huge flash |

**Swallowing a food**

| Effect | What the player sees |
|---|---|
| FoodBreadCrumb * | golden crumbs hop round its head; flowers open on its ears |
| FoodTaco * | a glowing taco shell snaps shut round it and rings; flowers open on its ears |
| FoodBanana * | it skids, a yellow streak under its feet; flowers open on its ears |
| FoodNoodles * | a noodle whirl winds round it; flowers open on its ears |
| FoodIceCream * | brain freeze: ice snaps shut on its head and pops off; flowers open on its ears |
| FoodHotSauce * | it turns red and fire shoots from its mouth; flowers open on its ears |
| FoodSushi * | two clean cuts cross in the air; flowers open on its ears |
| FoodPizza * | melted cheese drips and sets into a golden plate; flowers open on its ears |
| FoodEnergySoda * | fizz, lightning, and it shakes into a blur; flowers open on its ears |
| FoodDragonFruit * | it burps a curl of pink fire; flowers open on its ears |
| FoodLuckyTaco * | four-leaf clovers spin round it; flowers open on its ears |

**Finding a combo**

| Effect | What the player sees |
|---|---|
| ComboMix * | the foods circle its head and are crushed together; clover rains down for luck |
| ComboStreetFeast * | a night market lights up, plates land in a ring; clover rains down for luck |
| ComboSweetSlip * | a frozen banana slide carries it round; clover rains down for luck |
| ComboSnackBox * | a box of light bursts open full of snacks; clover rains down for luck |
| ComboSpicyTaco * | a burning taco races round it; clover rains down for luck |
| ComboFireRoll * | it curls into a black and red wheel of fire; clover rains down for luck |
| ComboPartyNight * | coloured spots, notes and confetti on the beat; clover rains down for luck |
| ComboTropicalInferno * | a volcano with palms erupts under it; clover rains down for luck |

**Own battle powers**

| Effect | What the player sees |
|---|---|
| PowerBasic | a two-foot kick, clover everywhere |
| PowerFirst ^ | Leaf Whip: green lashes cut from both sides |
| PowerSecond ^ | Regrow: a garden opens under it and life flows back |
| UltimateCharge | it thumps the ground, roots light up under the arena |
| UltimateStrike | a bramble forest bursts up under the foe and flowers |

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
| Enter | three hops, three flowers, there it is |
| Windup * | light gathers in its chest: the cue to dodge |
| Charging * | rising rings and sparks while it charges |
| DashIn * | speed lines and a ring behind it |
| DashAway * | a puff and a line of clovers where it was |
| DodgeStep * | a quick side streak |
| PerfectDodge * | time seems to stop: a bright ring and a clear flash |
| Counter * | it turns the blow round and throws it back as clovers |
| Hurt * | a hit star and flying bits |
| StrongHit * | a big gold hit star, cracks in the floor, flying clovers |
| WeakHit * | a small dull puff |
| Blocked * | a shield plate lights where it was hit |
| Clash * | two lights push against each other, sparks everywhere |
| SwapOut * | it turns into light and shoots up |
| SwapIn * | light falls down and it stands in it |
| KnockedOut | it curls up under a blanket of leaves |
| Win | a meadow, a rainbow of petals, one lucky clover |
| Lose * | a small grey rain cloud |

**Status effects**

| Effect | What the player sees |
|---|---|
| StatusBurn * | flames sit on its back, smoke above |
| StatusStun * | clovers circle its head |
| StatusShield | a ball of brambles with flowers in it |
| ShieldBreak * | the shield cracks and falls as clovers |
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
