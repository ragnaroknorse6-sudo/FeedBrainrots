# 013 Voltiger: complete creature file

Uncommon, Electric. A tiger that is faster than its own roar. The roar comes later, by itself, and is always a bit out of breath.
Egg: Static. Baby: Zapkit. Grown: Arcprowl. Apex: Voltiger.
There is no reference picture of this one in the project folder; the looks here come from docs/DESIGN_BOOK.md. If you have a picture and it differs, the picture wins.

**Contents:** 1 Skeleton, 2 Stages, 3 Everyday animations, 4 Evolution, 5 Powers, 6 Food, combos and status effects, 7 How to make the images, 8 Normal look, 9 Its 10 mutations at all 4 stages, 10 Build notes, 11 Built VFX. The names of all its pictures, models and clips are in [RESOURCES.md](RESOURCES.md).

## 1. Skeleton
**Creature: `Master_Quadruped`, the same locked 18 bones as 001, 003, 005 and 006. No new bones.**

```
RootBone                 whole body: dashes, pounces, landings
└ HipBone                crouch, wiggle before the jump
  ├ SpineBone            chest, storm core, shoulder stripes
  │ ├ HeadBone           face, ears, whiskers, storm mane
  │ │ └ JawBone          yawn, chew, the silent roar
  │ ├ LeftFrontLeg  └ LeftFrontFoot
  │ ├ RightFrontLeg └ RightFrontFoot
  │ ├ LeftWing1     └ LeftWing2         not used, it has no wings
  │ └ RightWing1    └ RightWing2        not used
  ├ TailBone                            tail with the bolt tip, forked at the Apex
  ├ LeftBackLeg     └ LeftBackFoot
  └ RightBackLeg    └ RightBackFoot
```

**The roar comes later, its signature joke:** light is faster than sound. It opens its mouth, wide, terrible, and one hears nothing. It shuts it again and does something else. A second later, from the place where it was, comes the roar. The Baby looks round every time to see who that was. The Grown has learned to pose for it. The Apex simply nods when it arrives. When it is knocked out, the last roar comes after it has gone.
**The stripes are its battery, and its cue:** before each attack its stripes light up one after another, from the tail forward to the nose. When the nose lights, it strikes. Everybody can read that, like a loading bar: that is the player's cue to dodge.
**It is charged:** fur stands on end when it is excited, small things stick to it (paper, feathers, a sock), and whoever strokes it gets a tiny shock. It is very sorry about that. It would so like to be stroked.
**It is a cat:** it washes itself in the middle of a fight, sits in boxes, pushes things off tables, and acts as if every mistake had been planned.
**Egg: `Master_Egg`:** RootBone (floor plate) and ShellBone (shell). At the hatch the shell is swapped for an upper and a lower half that part along the zigzag, moved by script.
**Attachments:** GroundAttachment, ChestAttachment (storm core and aura), MouthAttachment, LeftHandAttachment and RightHandAttachment (front paws). The egg has Ground and Chest only.
**Mutation parts never add bones.** Hats, masks, whiskers and mane follow HeadBone, collars, backpacks and saddles SpineBone, back pieces HipBone, boots and claws the Foot bones, tail pieces TailBone. Floating parts are separate small meshes moved by script.

## 2. Stages
| Stage | Model | Levels | Height | Shape | Character | Triangles |
|---|---|---|---|---|---|---|
| 1 Egg, Static | Egg | before hatching | 3 | yellow egg, a dark zigzag band round its middle, standing hair on top | crackles, gives you a shock when you touch it | under 1,500 |
| 2 Baby, Zapkit | Stage1 | 1-4 | 2 | striped kitten, a big head, fur standing off like a dandelion, tail tip like a bolt | wants to cuddle, nobody dares | under 4,500 |
| 3 Grown, Arcprowl | Stage2 | 5-8 | 3.5 | sleek cat with long legs, two bolt-shaped whiskers, striped legs | cool, until it sees a box | under 4,500 |
| 4 Apex, Voltiger | Stage3 | 9-10 | 5 | a mighty tiger, a mane like a thundercloud with bolts in it, forked tail, glowing stripes | king of the storm, purrs like a power station | up to about 10,000 |

Heights are in studs and are my suggestion.
**Normal colours:** volt yellow #FFD91A, warm white #FFFBE0, spark blue #4FA8FF, storm black #1B2036, thunder grey #5A6480.
**Uncommon rule:** the roster has no rule for Uncommon, so I put it between Common and Rare: one main feature, the stripes, and a few glow spots, here the stripes, whiskers and tail tip. No armour. The wild effects belong to the mutations.

## 3. Everyday animations (30 frames per second)
Still, still, still, then over there. It has no in-between; that is what makes it look fast. After each dash it sits as though it had been sitting there all along.

| Clip | Frames | Bones that carry it | Baby | Grown | Apex | Effect |
|---|---|---|---|---|---|---|
| Idle | 60 loop | TailBone twitches, HeadBone | chases its tail tip, gets it, zap | washes a paw, stops, stares into an empty corner | lies like a sphinx; far away thunder; it purrs back | static crackles over its stripes |
| Walk | 30 loop | shoulders roll, one foot before the other | tiptoes, a sock stuck to its bottom | prowls, hips swing | heavy, soft; the lamps flicker when it passes | its own print glows and fades, bolts jump up |
| Run | 20 loop | Root low, legs far apart, then together | legs spin on the spot, then it is gone | a zigzag | is simply over there | it is only a yellow line |
| Happy | 45 loop | Root rolls, all paws up | rolls on its back, fur like a brush, glows | arched back, slides along your leg, zzzt, sorry | purrs, and the ground hums along | a figure eight of sparks |
| Eat | 50 | sniff 1-12, Jaw chews 13-38, swallow 39-50 | pounces on it although it is lying still | pushes it off the table first, then eats it down there | one bite; the burp comes a second later | the food's own effect at frame 39 |
| Egg idle | 40 loop | ShellBone trembles | | | | arcs jump round the zigzag band |
| Egg wobble | 24 | ShellBone | | | | a shock, its shell stands on end |
| Egg hatch | 30, `TriggerVFX` at 18 | ShellBone | | | | the zigzag splits with a bang of light |

**Battle clips (24 frames each):** in each of them the stripes light up from tail to nose in frames 1-6.

| Clip | Motion | Marker |
|---|---|---|
| Ability_Free | wiggles its bottom 1-6, one swipe with the paw 7-11, looks at the paw, licks it 12-24 | `TriggerVFX` at 7 |
| Ability_Melee | presses itself flat 1-7, is on the other side of the foe 8, the cut appears only now 9-14, sits down, washes 15-24 | at 8 |
| Ability_Ranged | opens its mouth 1-9, a bolt comes out instead of a roar 10-14, shuts it; the roar arrives 20 | at 10 |
| Ability_AoE | arches its back, every hair up 1-10, stamps with all four paws at the same time 11, the fur falls down again, hair by hair 12-24 | at 11 |

## 4. Evolution
| Change | Animation | Effect |
|---|---|---|
| Egg to Baby (60 frames) | arcs run round the band, faster 1-20, a shock, all its hair stands up 21-29; at 30 the zigzag flies open, bang, light; in the lower half sits a ball of fur, twice as large as the egg, since every hair stands off 31-45; it opens its mouth: nothing; it looks round; then a tiny miaow, from inside the empty shell 46-60 | arcs, bang of light, tiny zap |
| Baby to Grown (75) | sees its own tail tip, chases it, a ring 1-20, an eight 21-29; swap at 30 in the streak; now there are three of it, all sitting, all washing 31-50; the left one goes out, the right one goes out, the middle one looks at us: was there something? 51-75 | a figure eight of sparks, three pictures of it |
| Grown to Apex (90) | the sky goes dark; it looks up, not again 1-29; swap at 30 in the lightning, which hits it exactly; it is standing in smoke, black 31-45; at the tail a stripe lights up, the next, the next, over the back, the shoulders, the nose 46-68; the mane bursts out like a thundercloud 69-75; it opens its mouth, silence 76-84; ROAR, and all the smoke is blown away 85-90 | lightning strike, stripes in order, late roar |

A mutation keeps these moves and swaps in its own material, colours and gain effect.

## 5. Powers
| Power | Stats | Clip | What happens |
|---|---|---|---|
| Bonk (basic) | 30, no cooldown | Ability_Free | a swipe of the paw with a shock in it; the foe's hair stands on end |
| Zap (element 1) | 90, 7 s | Ability_Ranged | one jagged bolt, straight through; the bang comes later (`Torrent_Beam`) |
| Shock (element 2, level 5) | 80 and stun, 15 s | Ability_AoE | lightning falls from the sky and holds the foe; one sees his skeleton for a moment, it waves (`Pillar_Nova`) |
| Food and combo powers | from the food | Free, Melee, Ranged or AoE | use its colours #FFD91A and #4FA8FF, or its mutation's |
| Ultimate move | clip only, no power uses it yet | Ability_Ultimate 36f | thunderheads roll in, every hair is a needle, the stripes load up to the nose 1-14; it is gone; nine strikes from nine sides, soundless 15-26; it is sitting there again, washing a paw; and now all nine thunders arrive at the same time 27-36 |

Strong against Water and Metal. Weak to Earth and Cosmic. Golden Hour helps it, a Snowstorm hurts it.

## 6. Food, combos and status effects
It is Uncommon, so it eats the ten Common and Rare foods. **Legendary food is locked for it (your decision, 2026-12-29)**, and with it Genesis, Supernova, Eclipse, Nebula, Singularity and the combos Cosmic Diner, Starfall and Big Bang.

**What it does with each food. The effect fires on the swallow, frame 39 of Eat.** The built effect is the shared food effect, and its whiskers spark; the last column also says what comes a second later.

| # | Food | Power | Eating animation | Swallow, body and what comes late |
|---|---|---|---|---|
| 1 | Bread Crumb | Crumb Toss | the crumb sticks to its nose by itself, it squints at it | crumbs stand off round its head like fur; then: toast |
| 2 | Taco | Shell Up | hooks out the meat with one claw, leaves the salad, neatly | a golden taco shell snaps shut round it; it fits, it sits, it stays; then the clang |
| 3 | Banana | Slip Kick | plays football with it first | slips, lands on its paws, of course; the scream comes later |
| 4 | Noodles | Slurp | wool! rolls about in them, is tangled up | a noodle whirl, each noodle standing up; then the slurp |
| 5 | Ice Cream | Frost Jab | sticks to it with its tongue, both look away | brain freeze: stiff, falls over sideways like a chair; then the thud |
| 6 | Hot Sauce | Pepper Burst | dips a paw in, licks it, thinks it is fine | three seconds of nothing; then once up the curtain and through all the rooms |
| 7 | Sushi | Blade Roll | fish! its pupils become as big as plates | two clean cuts; all its whiskers are the same length; then the swish |
| 8 | Pizza | Cheese Wall | sits down on it, it is warm | the cheese sets as a wall, with the print of a bottom in it |
| 9 | Energy Soda | Sugar Rush | charges itself: 100 percent, 200 percent | all lamps in the house burst into light; it runs along the wall, round, round |
| 10 | Dragon Fruit | Dragon Breath | hisses at it; it does not hiss back; eats it | a pink cone of fire out of a silent mouth; then the roar, squeaky |

Lucky Taco (from the pack, no power): brings it to you, puts it on your pillow, looks at you proudly.

**Combo unlock (45 frames): the foods circle its head 1-14, its pupils go to and fro, wiggle, wiggle, it jumps and catches them all between its paws at 15, tumbles with the glowing ball, kicks it with its back feet 16-30, lightning strikes into it and the effect comes out 31-45.**

| Combo | Foods | What it does | Effect |
|---|---|---|---|
| Street Feast | Taco, Noodles | sits under the table with the fish stall | a night market lights up, plates land in a ring |
| Sweet Slip | Banana, Ice Cream | claws out all the way down, it does not help | a frozen banana slide carries it round |
| Snack Box | Bread Crumb, Taco, Banana | throws out all the snacks and sits in the box | a box of light bursts open full of snacks |
| Spicy Taco | Taco, Hot Sauce | chases it, gets it, does not know what to do with it | a burning taco races round it |
| Fire Roll | Hot Sauce, Sushi | rolls up asleep, only on fire | a black and red wheel of fire |
| Party Night | Pizza, Energy Soda | is the plug; when it dances, everything is brighter | coloured spots, notes and confetti on the beat |
| Tropical Inferno | Banana, Dragon Fruit | lies down right next to it, it is so lovely and warm | a volcano with palms erupts under it |

**Status effects (animation of the body, then the effect):**

| Status | Body | Effect |
|---|---|---|
| Burn | looks at its burning tail with interest, then runs, the fire always behind it | flames on its back, smoke above |
| Stun | sits, one ear flickers like a broken lamp | bolts circle its head |
| Shield | rolls up, the fur becomes needles | a cage of lightning |
| Heal | puts its tail in a socket, purrs, 20 percent, 60, 100 | plus signs rise in a ring of light |
| Boost | every stripe burns white | arrows climb round it and its core burns |
| Cleanse | shakes itself, all the things that stuck to it fly off: a sock, a menu, a budgie | a clean ring sweeps out and the flames go out |

## 7. How to make the images
Every prompt is complete: paste one, get one image. Save each picture in `images/` with the name in [RESOURCES.md](RESOURCES.md), for example `013_Stage3_Frozen.png`.
1. **Normal look first (section 8).** These prompts need no reference picture. Start with the Apex, choose the one you love, then attach it as image 1 for the Grown, Baby and Egg and add: "The same creature family as image 1."
2. Fix one thing per message, for example: "Make the stripes twice as thick. Keep everything else identical."
3. **Few, thick stripes.** They are its loading bar, so they have to be readable from a distance. If the picture shows many thin ones, write: "Only seven thick zigzag stripes along the body, clearly apart. Keep everything else identical."
4. **Then the mutations (section 9).** Attach your finished normal picture of the same stage as image 1. This keeps it the same creature in all ten.
5. When you love one, paste this in the same chat to get the picture I build from. Its name ends in `_Clean`:

> Show exactly this creature again as a model sheet for a 3D artist: front three-quarter view, standing calmly on all four legs, legs apart, tail raised and away from the body, mouth closed. Keep every shape, ornament, colour, stripe and surface pattern identical. Show only the solid creature with empty space around it: no other animals, no detached pieces, lightning, particles, beams, smoke or floor effects. Even neutral studio light, plain mid-grey background.

(For an egg, replace the pose words with "upright on a plain floor".)

## 8. Normal look

**Egg: Static**
> Design a creature egg for a video game, the egg of a lightning tiger. A plump egg, volt yellow, covered in short fur, and all of the fur is standing on end as if one had rubbed it with a balloon. Round its middle runs a thick zigzag band of storm black, like clenched teeth, and in the middle of it the band has opened a crack, bright blue-white light, the brightest point, and small arcs of electricity jump from tooth to tooth. On top a tuft of warm white hair stands straight up. It stands on a round copper plate. Everything light in the room is stuck to it: a feather, a sock, a shopping list, a very surprised goldfinch. A small brave mouse has stretched out one finger to touch it, and between the finger and the egg there is a gap of one centimetre, and in that gap it is already crackling. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong electric blue rim light, dark thunderstorm blue background.

*Animation and VFX:* The mouse comes nearer. Zzzt. The mouse is black, its fur stands on end, its whiskers smoke. It looks at us. It stretches out its finger again.

**Baby: Zapkit**
> Design a tiger kitten for a video game, a pet that is full of lightning. Cute and funny. A small fluffy ball, volt yellow with thick storm black zigzag stripes, warm white belly, all its fur standing off like a dandelion, so that it is twice as large as it is. A big head, huge blue eyes, tiny fangs, a tail with a tip shaped like a lightning bolt, sparking blue. It is sitting up on its back legs and is stretching out both its little front paws to us: up, please! On a string round its neck hangs a cardboard sign: FREE CUDDLES, and beneath it, small and honest: ZZT. Three sooty animals with their hair standing on end lie next to it, thumbs up, it was worth it. A balloon is stuck to its ear. The blue spark on its tail tip is the brightest point. Eye-level three-quarter view, whole creature and its tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong electric blue rim light, dark thunderstorm blue background.

*Animation and VFX:* It opens its mouth, very wide, very dangerous. Nothing. It closes it, disappointed. It sits down. It scratches itself. Miaow, says the air behind it. It jumps straight up on to the lamp. The lamp goes on.

**Grown: Arcprowl**
> Design a young tiger cat for a video game, a pet that is full of lightning. Clever and dangerous. A sleek, long-legged cat, volt yellow, with few, thick, storm black zigzag stripes with glowing blue edges, warm white chest, two immensely long whiskers like jagged lightning bolts, blue-white, crackling. It is coming out of a corner at such a speed that its own picture is standing there three times: at the back sitting, in the middle leaning, in front already with claws out, right by us. A trail of yellow light in a sharp zigzag, burn marks on the ground, shoes left standing on the spot that belonged to somebody. A cool half-shut look. One of its back feet is stuck in a small cardboard box, it is acting as though that was meant to be so. The sparking tip of its right whisker is the brightest point. Low three-quarter view, dynamic pose, whole body, all four legs and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong electric blue rim light, dark thunderstorm blue background.

*Animation and VFX:* It stops. Silence. Behind it, one after another: swish, crash, clatter, a car alarm, the roar. It sits down in the box, folds its paws under. It fits exactly.

**Apex: Voltiger**
> Design a great tiger for a video game, the key art of a final boss pet that is full of lightning. Huge, noble and wild. A mighty tiger stands on the roof of a stormy night, volt yellow, muscles like a landslide, and over its body run seven thick black zigzag stripes, and in each one of them blue-white lightning is burning, lit in order from the tail to the nose. Its mane is a real thundercloud, dark grey, piled up like a mountain, with bolts running round in it. Two whiskers like cracks in the sky. The tail forks into two bolts that lash the air. Gigantic paws, on each step the puddles jump up and stay hanging in the air. Its mouth is wide open in a tremendous roar, and all round everything is still, no leaf is moving, one bird is looking at it: it has not arrived yet. The lightning that is just striking the nose, white-hot, is the brightest point. Low camera looking up, three-quarter view, whole body, mane and forked tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong electric blue rim light, dark thunderstorm blue background.

*Animation and VFX:* It closes its mouth. It sits down. It lays its tail neatly round its paws. The bird tilts its head. The tiger looks at the bird: wait. It counts with one claw. Twenty-one. Twenty-two. ROAR. The forest lies flat. The bird has no feathers any more, and claps.

## 9. Mutations
The creature gets the mutation from its first serving of the food, or from a lucky roll. It keeps the mutation and the power, and the mutation grows with it. Each one has a shared set of moves, colours and a gain moment, and then its own look and its own animation at every stage.

| # | Mutation | Food | Power from that food | Idea |
|---|---|---|---|---|
| 1 | Overgrown | Bread Crumb | Crumb Toss | Catnip. It is growing out of its own ears. It loves you. It loves the wall. It loves everybody so much. |
| 2 | Gilded | Taco | Shell Up | It waves. When it waves, money comes. It has waved for forty years and cannot stop now. |
| 3 | Toxic | Banana | Slip Kick | The battery out of the remote control. Best before 2009. Somebody forgot it in there, and it has leaked. |
| 4 | Ancient | Noodles | Slurp | For eight hundred years it lay on the floor, woven into a carpet. Every day somebody shuffled over it in socks. Every day it charged up a little. |
| 5 | Frozen | Ice Cream | Frost Jab | It has been standing in the open door since November. In or out? It is still thinking. |
| 6 | Mecha | Hot Sauce | Pepper Burst | It chases a small red dot. The dot comes out of its own eye. It has been that close for years. |
| 7 | Voidtouched | Sushi | Blade Roll | There is a cat in the box. There is no cat in the box. Both of them are looking at you. |
| 8 | Cosmic | Pizza | Cheese Wall | It pushes planets off the edge of the table. It looks at you while it is doing it. |
| 9 | Prismatic | Energy Soda | Sugar Rush | Somebody is sitting on the remote control. It is a different programme every second. It is always the tiger. |
| 10 | Celestial | Dragon Fruit | Dragon Breath | When it thunders, somebody up there is bowling. It is this one. Lightning is a strike. |

### 9.1 Overgrown (Bread Crumb)
**Catnip. It is growing out of its own ears. It loves you. It loves the wall. It loves everybody so much.**

**Colours:** catnip green #4FB05A, flower lilac #B98AF0, glow lime #CBFF3F, tiger orange #FFA52E, leaf dark #16331F.

**Everyday moves:** Idle: rolls over; looks at its paw; what a paw. Walk: in a gentle curve, into the cupboard. Run: suddenly, for no reason, with eyes like saucers, stops, forgets. Eat: rubs it over its face first.

**Moment it gains the mutation (30 frames):** A small leaf tickles its nose; it sniffs; its pupils go small; its pupils go very, very large (1-12), out of its ears comes a green shoot, a flower, plop, plop, its back is a meadow (13-18), it falls over on to its side, all paws up, purrs so that the leaves shake, and out of the purring grow hearts of light (19-30).

**Its powers:** Zap becomes a cloud of lime pollen with lightning in it. The enemy laughs. He does not know why. He gives it his shoe. Crumb Toss and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the zigzag band round its middle, the tuft of standing hair on top and the round plate it stands on, and change the rest as described. The shell is a fat ball of green catnip leaves in the shape of an egg, soft, velvety, with lilac flower spikes sticking out. The zigzag band is a row of leaf edges, sawn, moving gently like a smile. The tuft on top is a bush that flowers. The plate is a clay flowerpot saucer with a sticker: KEEP AWAY FROM CATS. From the open crack in the band comes glow lime light and warm steam, the brightest point, and in it two enormous black pupils, quite blissful. Round it lie eleven ordinary cats on their backs, paws in the air, one is embracing a shoe, one is licking the wall. A small dog is standing in the middle and does not understand any of it. He sniffs at the leaf. Nothing. He sniffs at himself. He is being hugged by one of the cats. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* The egg purrs. All cats purr. The dog tries it: rrr. It is a bark. All of them look at him, full of love. Hatch: the leaves roll open, a cloud of green, and in it lies the baby on its back and tries to catch its own foot, and the foot is quicker.

**Baby**
> Redesign the kitten in image 1. Keep it a small striped tiger kitten with a big round head, standing fur, huge eyes, short legs and a tail with a zigzag tip, and change the rest as described. Cute and funny. The baby is a small green and orange fluff ball full of leaves, a lilac flower behind each ear, the fur stands off in little leaf points, the zigzag stripes are vines. Its pupils are so large that nearly nothing else of its eyes is left, just a thin lime ring, a blissful grin with the tip of its tongue hanging out, which it has forgotten. It is hugging the small dog. It is hugging him with all four paws and its tail, cheek against cheek, and is rubbing its head on his. The dog is sitting very upright and is looking at us: he has not been trained for that. On his head a flower is already growing. Small hearts of lime light come out of the baby's ears. The glowing ring of its left eye is the brightest point. Eye-level three-quarter view, whole creature and its tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* It lets him go. It sees him. It sees him for the first time in its life. What a beautiful dog! It hugs him. That has been going on for about two hours. The dog has begun to wag his tail.

**Grown**
> Redesign the young tiger cat in image 1. Keep it sleek and long-legged on four paws, with thick zigzag stripes, two very long jagged whiskers and a tail with a zigzag tip, and change the rest as described. Clever and dangerous. Do not be deceived by its cuddliness. It cuddles through walls. A slim cat of leaves and lianas races up a skyscraper, vertically, for no reason, eyes black as night with burning lime rings, wide open, ears flat. Its coat is dark green foliage, tiger orange shining through between the zigzag vines, long whiskers like thorny tendrils, crackling with lime sparks. Everywhere it has rubbed its cheek, jungle bursts out of the wall, windows, balconies, a bus, all covered with lilac blossoms and thorns. Its claws are out, long, green, like sickles, it does not notice, it is kneading, left, right, left, right, and the concrete is getting soft. Behind it, with a lead in his mouth, at the end of the lead nothing, runs the small dog. The lime storm in its pupils is the brightest point. Low three-quarter view, dynamic pose, whole body, all four legs and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* It sees the enemy. It stops. The pupils get bigger, one hears it. The bottom begins to wiggle. The enemy says: nice kitty. That was the wrong thing to say to somebody with so much love.

**Apex**
> Redesign the great tiger in image 1 as the key art of a final boss pet. Keep it readable as the same mighty tiger on four gigantic paws, with thick zigzag stripes, an enormous mane like a cloud, jagged whiskers and a tail that forks into two, and change the rest as described. Huge and overwhelming. When it purrs, the woods grow. It has been purring for a hundred years. A tiger as large as a mountain lies on its back in a valley, half rolled over, all four gigantic paws in the sky, and the valley is lying on it like a blanket: forest, waterfalls, lilac fields of catnip, a railway with a small station: TUMMY. Its mane is a cloud of leaves, pollen and blossom, dark green, inside it runs warm lime lightning. The zigzag stripes are ravines in which rivers glow. Its forked tail is two enormous trees, whipping slowly, with a swing on them. The great round head hangs down toward us, upside down, the grin as wide as a harbour, and the two pupils, black, deep as night, with a ring of lime fire, are looking at us as though nobody had ever been so beautiful, the brightest point. Between its front paws, with great care, it is holding something tiny: a kennel, and in front of it sits a grey old dog, he has got a small lawn on his head, and has long since given up explaining it. Low camera looking up, three-quarter view, whole body, mane and forked tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* The old dog yawns. He turns round three times, lies down on the gigantic nose, and says, quite quietly, so that nobody hears: rrrr. This time it works. The whole mountain holds its breath with happiness. Then the pupils turn to the enemy. One paw stretches out. Come here.


### 9.2 Gilded (Taco)
**It waves. When it waves, money comes. It has waved for forty years and cannot stop now.**

**Colours:** lucky gold #FFC42E, lacquer red #D8232F, coin yellow #FFE27A, porcelain white #FFF8EA, jade #2FB58A.

**Everyday moves:** Idle: waves. Walk: on three legs, the fourth is waving. Run: waves faster. Eat: with the left, for the right one is waving.

**Moment it gains the mutation (30 frames):** A coin falls down; its right paw goes up; it looks at it; it did not do that (1-12), the paw goes down; up; down; up; it holds it with the other one, that one begins too (13-18), it goes ting, it is of porcelain and gold, round like a jug, a red collar, a bell; and from everywhere, rolling, hopping, come coins, in a long queue (19-30).

**Its powers:** Zap becomes one wave, and a hundred coins come flying, from behind the enemy. They all want to get past him. Shell Up and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the zigzag band round its middle, the tuft of standing hair on top and the round plate it stands on, and change the rest as described. The shell is glossy white porcelain, painted with gold, round like a money box, the zigzag band is of red lacquer with golden edges, and in it there is a coin slot, golden light streaming out, the brightest point, and an eye that is following a coin. The tuft on top is one single golden paw, bent, that is waving: tick, tock. The plate is a silk cushion with tassels. Paper lanterns, a small shop shelf, a sign: OPEN. Coins lie round it in towers that lean toward it. A little hamster in a shopkeeper's apron with a duster stands beside it, he has nodded off, and his own little paw is waving along with it, tick, tock, in his sleep. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep lacquer red background.

*Animation and VFX:* Tick, tock. The door bell: a customer. Tick, tock. Another. The queue reaches to the harbour. The hamster wakes up, looks out, faints. Hatch: one coin too many, crick, a crack in the porcelain, it runs along the zigzag, clink, and in the shards and the gold sits the baby and waves.

**Baby**
> Redesign the kitten in image 1. Keep it a small striped tiger kitten with a big round head, standing fur, huge eyes, short legs and a tail with a zigzag tip, and change the rest as described. Cute and funny. The baby is of porcelain, white, shiny, plump, with golden zigzag stripes and red ears, one tooth of gold. Its right paw is waving, up, down, and it has been trying the whole morning to drink milk: each time it bends down, the paw goes down into the saucer, splash, and up again. Its face is full of milk. On its face there is a mixture of despair and politeness, since each person who comes past waves back. Three birds, a postman, the moon. Round it, in spite of everything, there is a growing heap of coins, one is lying in the milk. The hamster has tied a tiny umbrella to its ear. The coin that just hits its nose, golden, is the brightest point. Eye-level three-quarter view, whole creature and its tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep lacquer red background.

*Animation and VFX:* It has an idea. It sits on the paw. Silence. It drinks. The milk is wonderful. Slowly it begins to go up and down, all of it.

**Grown**
> Redesign the young tiger cat in image 1. Keep it sleek and long-legged on four paws, with thick zigzag stripes, two very long jagged whiskers and a tail with a zigzag tip, and change the rest as described. Clever and dangerous. Its right paw brings luck. The left one collects it again. A lean cat of gold plate and white porcelain has leapt off a shop counter and hangs in the air right above us, red silk ribbon, bell, golden claws on the waving paw, long as sabres, and it is swinging this paw, up and down, in the same calm rhythm as ever, and each stroke goes through steel. Gold zigzag stripes, enamel, sharp edges. The whiskers are two strings of old coins with a hole in the middle, whirling, rattling. Behind it a wave of gold is rolling in, higher than the houses, coins, bars, crowns, all of them drawn to it, all of them on their way past the enemy, in the literal sense. The eyes painted, friendly, half shut, they never change. The gleam that runs along its raised claws is the brightest point. Low three-quarter view, dynamic pose, whole body, all four legs and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep lacquer red background.

*Animation and VFX:* Tick: the lamp in two halves. Tock: the table. Tick. It smiles, the way it always smiles. The enemy waves back, out of habit.

**Apex**
> Redesign the great tiger in image 1 as the key art of a final boss pet. Keep it readable as the same mighty tiger on four gigantic paws, with thick zigzag stripes, an enormous mane like a cloud, jagged whiskers and a tail that forks into two, and change the rest as described. Huge and overwhelming. They did not put it in the shop window. The city was built round it as a shop window. A gigantic tiger of gold and porcelain sits above a night full of red lanterns, high as the towers, white and gold, cracks repaired with veins of gold, a red collar as broad as a street with a bell like a cathedral dome. The mane is a cloud of golden smoke, incense, lanterns and streams of coins circling like swarms of fish. Zigzag stripes of polished gold, in which the lights of the city run. The forked tail curls round two temples. The left paw rests on a coin as large as a market place. The right one is raised, gigantic, golden, in front of the moon, and is waving, slowly, down and up, and with every wave the tide comes in, ships, winds, luck, a rainbow; its palm shines like a sunrise, the brightest point. On its shoulder a very small shop, a light is still on. In the window sits a hamster, white whiskers, he has got a cushion on his knees, and he has sewn it himself. Low camera looking up, three-quarter view, whole body, mane and forked tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep lacquer red background.

*Animation and VFX:* The hamster climbs along the arm, all the way up. It takes him the whole night. He lays the little cushion under the gigantic elbow. There. Rest for a bit. The paw stops. For the first time in forty years. The whole city holds its breath. The tiger looks at the paw, and with it, very gently, it strokes the hamster on the head. Then it begins again. In the enemy's direction. With the claws.


### 9.3 Toxic (Banana)
**The battery out of the remote control. Best before 2009. Somebody forgot it in there, and it has leaked.**

**Colours:** acid lime #B2FF1C, rust violet #7A2FC4, battery black #14121C, warning yellow #FFD60A, crust white #E9F5D0.

**Everyday moves:** Idle: 1 percent; blinks red. Walk: drips; there is a hole; it goes round it. Run: backward, somebody put it in the wrong way round. Eat: licks at it: tingles.

**Moment it gains the mutation (30 frames):** A click; a small flap opens in its back; two batteries in it, one is swollen; it has been in there for a very long time (1-12), a drop comes out of it, lime, bubbling, zzzsch, a second one, the fur goes crusty and white, a plus on the one ear, a minus on the other (13-18), it blinks: 1 percent; 0; and then 9999 (19-30).

**Its powers:** Zap becomes a jet of battery acid with a current in it. It fizzes. The enemy's belt buckle is gone, and so is the thing that it was holding up. Slip Kick and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the zigzag band round its middle, the tuft of standing hair on top and the round plate it stands on, and change the rest as described. The shell is a fat old battery, bulged out into an egg, black below, yellow above, scratched label, a big plus on top, a big minus below. The zigzag band is a tear in the metal in which acid lime is bubbling, glowing, the brightest point, running down the side in thick drips, and a half-shut, badly rested eye looks out. The tuft on top is a crust of white crystals, like coral. The plate is an open battery compartment with a rusty spring. Everything it has dripped on has holes: the table, the floor, the cellar under it. A tiny beetle in yellow rubber gloves, safety goggles and wellington boots stands before it holding a label far away from him: DO NOT PUT IN HOUSEHOLD WASTE. He only came to change the batteries. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* The beetle turns the egg round, like one does. It goes brighter. He turns it again. He rolls it to and fro a bit with his foot: that always works. Hatch: it swells, the beetle takes three steps back, he counts, pfffsch, a fountain in lime, and in the foam sits the baby, plus at the front, minus at the back.

**Baby**
> Redesign the kitten in image 1. Keep it a small striped tiger kitten with a big round head, standing fur, huge eyes, short legs and a tail with a zigzag tip, and change the rest as described. Cute and funny. The baby is a tired little fluff ball, yellow above, black below, a crust of white crystals round its ears like a badly fitting nightcap, and on its belly glows a battery symbol with one single, thin red bar. It is so tired. It moves in slow motion, one paw has been in the air since lunch, its huge lime eyes with the lids sliding down; round it a puddle of glowing acid, in which a rubber duck is already only a rubber beak. From its mouth hangs one last bubble. The beetle in his rubber gloves is standing next to it with a charging cable, looking for the socket. He has already tried the nose. Its tail has a plug on it. He has not looked at the tail. The lime glow where the drop hangs from its chin is the brightest point. Eye-level three-quarter view, whole creature and its tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* The beetle gives up, sits down, leans on the tail, the tail slides into the socket. The bar goes yellow, green, purple, off the scale. One hears the beetle say: oh. Then one hears only the kitten, from every room at the same time.

**Grown**
> Redesign the young tiger cat in image 1. Keep it sleek and long-legged on four paws, with thick zigzag stripes, two very long jagged whiskers and a tail with a zigzag tip, and change the rest as described. Clever and dangerous. Recall campaign. If you own this model, step away from it slowly. A slim cat, burst metal and black plastic, out of whose seams acid is pressing under high pressure, comes along the wall, and its paw prints are eating themselves through to the other side. The zigzag stripes are open cracks, violet at the edge with rust, inside boiling lime. Over its shoulder blades stand a plus and a minus, two poles, red-hot, between them hisses an arc of electricity, green-white, thick as an arm, the brightest point. The whiskers two frayed copper wires that lash about. White crystals grow over its back like spines. A yellow triangle sits on its forehead with an exclamation mark that has itself got a very worried face. Street lamps bend away from it. The beetle in full protective gear is laying a ring of sand round it, and it is stepping over it. Low three-quarter view, dynamic pose, whole body, all four legs and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* It blinks, slowly: 3 percent, 2 percent. The enemy sees that and grins, he only has to wait. 1 percent. It lies down. He goes closer. 1 percent. 1 percent. 1 percent. It has been at 1 percent since 2009.

**Apex**
> Redesign the great tiger in image 1 as the key art of a final boss pet. Keep it readable as the same mighty tiger on four gigantic paws, with thick zigzag stripes, an enormous mane like a cloud, jagged whiskers and a tail that forks into two, and change the rest as described. Huge and overwhelming. Somewhere there is a drawer with the old batteries in it, about which nobody knows whether they still work. They work. A colossal tiger rises out of a mountain range of electrical scrap, television sets, phones, toys that sing more and more slowly, thousands of cables have grown into its fur like veins. Its body of a hundred thousand batteries, burst, bulging, crusted over with white coral, seven zigzag ravines run through it, full of boiling acid lime, violet rust smoke over them. The mane is a poisonous thundercloud, green, violet, in it whirl bolts and lost remote controls. The forked tail ends in a gigantic plus and a gigantic minus, and between them, across the entire sky, howls an arc of white-lime lightning, the brightest point. Its eyes are two charge displays: one says EMPTY, the other one says YOU WISH. From its chin a drop falls into a lake which was a town once. In front of its paw, on a stack of pallets, stands an old beetle, his gloves patched, and has in his hand a very small, brand new battery with a bow round it. Low camera looking up, three-quarter view, whole body, mane and forked tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* The tiger opens the little flap in its chest, there, where the first one is, swollen, from 2009. It hesitates. That one was with it for the whole time. The beetle takes it out, quite carefully, wraps it up in a cloth, puts it into his breast pocket: I'll look after it. Click, the new one. The tiger breathes in. All the toys in the mountain start to sing at once. Then it looks at the enemy: 100 percent.


### 9.4 Ancient (Noodles)
**For eight hundred years it lay on the floor, woven into a carpet. Every day somebody shuffled over it in socks. Every day it charged up a little.**

**Colours:** carpet red #B5262E, old gold thread #D8A540, indigo wool #24305E, spirit aqua #45F2DA, sand #E6CFA2.

**Everyday moves:** Idle: lies flat; is a carpet; one eye open. Walk: the fringes walk along. Run: rolls itself up, rolls, unrolls. Eat: shakes itself out afterwards.

**Moment it gains the mutation (30 frames):** Shuffle, shuffle, somebody in socks goes over it, zzt (1-12), a pattern grows over its fur, red, indigo, golden knots, fringes on its paws; it gets flat, flatter, whoosh, a carpet on the floor, very pretty (13-18), shuffle, shuffle, shuffle; aqua sparks in the wool; and with a jerk it sits up, first the head, then the whole tiger, and somebody in socks is sitting on the chandelier (19-30).

**Its powers:** Zap becomes eight hundred years of socks on wool, all in one touch of the nose. Slurp and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the zigzag band round its middle, the tuft of standing hair on top and the round plate it stands on, and change the rest as described. The shell is a tightly rolled carpet, tied up into an egg, deep red, indigo and gold, full of tiny woven tigers, camels, palm trees and stars. The zigzag band is its border pattern, and one thread has come loose there, spirit aqua light comes out of the hole, the brightest point, and a woven eye that has moved a bit since just now. The tuft on top is a bundle of golden fringes, standing up straight with static. The plate is a round brass tray with mint tea. An oil lamp, dust in the light. Next to it stands a tiny camel, he too is out of wool, he is flat, he comes from the same carpet, bottom left, and he has got out early to put the kettle on. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* The camel pours tea, very high, not a drop beside it. The egg sniffs. He walks round it once in his socks, he does that on purpose. Zzt. The fringes stand up. Hatch: the cord comes undone, the carpet rolls out, over the table, down the stairs, through the bazaar, and right at the end, as its last corner, the baby rolls out and is dizzy.

**Baby**
> Redesign the kitten in image 1. Keep it a small striped tiger kitten with a big round head, standing fur, huge eyes, short legs and a tail with a zigzag tip, and change the rest as described. Cute and funny. The baby is a small tiger made of carpet, and it has not yet quite understood that one has got to be thick: from the front it is a round, fluffy kitten of red wool with golden zigzag stripes, enormous aqua eyes and fringes round its paws, and from the side, as one sees in the mirror beside it, it is as thin as a slice of cheese. It is trying to sit down and is folding up. It has a label hanging on its ear: HAND WASH ONLY. The small flat camel is showing it how one does it: he breathes in, puffs up, goes round, holds his breath, his cheeks are red. The kitten breathes in too, a lot, too much, it is lifting off, by one corner. The aqua spark on its nose is the brightest point. Eye-level three-quarter view, whole creature and its tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* It floats! It is up at the ceiling. It is so proud. It breathes out. Pfff, one sees it going down, to the left, to the right, like a leaf. It lands on the table, flat, precisely, there is a coffee cup standing on it already.

**Grown**
> Redesign the young tiger cat in image 1. Keep it sleek and long-legged on four paws, with thick zigzag stripes, two very long jagged whiskers and a tail with a zigzag tip, and change the rest as described. Clever and dangerous. Whoever wipes his shoes on it had better have clean ones. A long, flat shape shoots over the roofs of an old city by night, red, golden, rippling, a flying carpet, and in the middle of it, still half woven, half already round and strong, a tiger is rising out of the pattern: head, shoulders, one front leg with golden claws, spirit aqua burning along every thread, the brightest point, while its back legs are still flat ornament. The whiskers are two golden threads, pulled taut, singing. The border lashes like a whip with a hundred fringes. The threads undo themselves behind it and tie themselves together again as snakes, scorpions, falcons, all in the pattern, all with aqua eyes. In front, at the corner, in goggles, sits the small flat camel and steers. Low three-quarter view, dynamic pose, whole body, all four legs and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* The enemy is standing on something soft. He looks down. What a beautiful carpet. He wipes his feet. The pattern has got a tail there. There is a pause in which everybody thinks it over once more. Then the carpet rolls itself up.

**Apex**
> Redesign the great tiger in image 1 as the key art of a final boss pet. Keep it readable as the same mighty tiger on four gigantic paws, with thick zigzag stripes, an enormous mane like a cloud, jagged whiskers and a tail that forks into two, and change the rest as described. Huge and overwhelming. A king once ordered a carpet as large as his empire. It was finished one evening. By the morning it had noticed how large it was. A tiger of a thousand million knots rises up out of the desert, and with it the desert rises, for it had been the carpet: dunes slide off its back, caravans, a well, a wedding party that goes on dancing. The coat deep red, indigo, old gold, in it moves the whole of history, woven, battles, gardens, lovers, the seven zigzag stripes are rivers of aqua light on which tiny woven ships are sailing. The mane is a cloud of wool and sandstorm with golden threads flashing in it. The forked tail runs out into fringes as long as streets. On each step of the gigantic paws eight hundred years' worth of socks discharge themselves, aqua, white, from horizon to horizon. Its eye alone, a woven moon in spirit aqua, is larger than the palace, the brightest point. Where the carpet has a hole, very small, bottom left, sits a wool camel, thin at the knees, with a pot of tea, and looks at the empty spot where he used to be. Low camera looking up, three-quarter view, whole body, mane and forked tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* The gigantic face comes down. It looks at the empty spot. It takes a golden thread between two claws, the last one, and it is very bad at sewing. It takes a very long time. Where the hole was, now there is a small oasis. With a chair. The camel sits down in it, just to try it. Then the tiger looks to see who is standing on the fringes.


### 9.5 Frozen (Ice Cream)
**It has been standing in the open door since November. In or out? It is still thinking.**

**Colours:** door frost #A9E2FF, deep blue #14316E, snow #FFFFFF, warm hall amber #FFB84D, door red #C43A3A.

**Everyday moves:** Idle: stands in the door. Walk: out; in; out. Run: scratches at the door, as if there were nothing more important in the world; sits down. Eat: wants what is on the other side of the door.

**Moment it gains the mutation (30 frames):** In front of it stands a door, a red one, in the middle of nothing; it miaows; the door goes open (1-12), it stands on the threshold, front paws outside, back paws inside, and looks; it is winter out there; the wind blows in; the snow blows in; somebody calls: shut the door! (13-18), it sits down. It is ice from its nose to its middle; its bottom is still warm (19-30).

**Its powers:** Zap becomes a door that flies open behind the enemy. Out of it comes all of January. Frost Jab and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the zigzag band round its middle, the tuft of standing hair on top and the round plate it stands on, and change the rest as described. The shell is half and half: the lower half cosy striped wool, warm amber light, the upper half solid blue ice with icicles, and between them the zigzag band is a gap, a door on a chain, open just a little, and from it, side by side, come snow and the light of the hall, the brightest point, and one eye that is looking outside and has not made up its mind. The tuft on top is a frozen wisp of hair, blown by the wind, stiff. The plate is a doormat: WELL?. It stands exactly on a threshold, in a red door, half on the carpet, half in the snow. A tiny old dormouse in a dressing gown, slippers and a nightcap is holding the door open, with both arms; he has got an icicle on his nose; the calendar behind him says: MARCH. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* The egg moves! The dormouse gets hopeful. It moves out by one centimetre. It moves in by one centimetre. The dormouse closes his eyes. Hatch: the chain breaks, the storm goes through the house, the lamp, the pictures, the cat flap spins; and there is the baby, half in the cat flap, and it is stuck, and it is content.

**Baby**
> Redesign the kitten in image 1. Keep it a small striped tiger kitten with a big round head, standing fur, huge eyes, short legs and a tail with a zigzag tip, and change the rest as described. Cute and funny. The baby has got stuck in the cat flap, with full intent. A small round fluff ball, the front half is outside, white-blue, frosted over, snow on its huge eyelashes, icicles on its whiskers, the nose blue; the back half is inside, one sees it through the pane, tiger yellow, warm, fluffy, its tail with the zigzag tip is wagging by the fireplace, on it hangs a small sock to dry. At the front it is looking out with great longing. At the back its feet are running toward the inside. The old dormouse is outside in the snow, in his slippers, for he had pushed from the inside, and it popped out, and then in again. Now the door is shut. He is looking for his key. The amber light that falls round the kitten's belly out of the flap is the brightest point. Eye-level three-quarter view, whole creature and its tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* The dormouse knocks. The kitten looks at him. It would open the door for him. For that it would have to go in. Or out. It thinks. It snows on both of them. He sits down beside it.

**Grown**
> Redesign the young tiger cat in image 1. Keep it sleek and long-legged on four paws, with thick zigzag stripes, two very long jagged whiskers and a tail with a zigzag tip, and change the rest as described. Clever and dangerous. The door is open. You did not open it. Now you cannot shut it either. A slim cat of blue ice stands on a threshold, high as a gate, and behind it it is blowing: a snowstorm as solid as a wall, with wolves of wind, broken fir trees, somebody's sledge. Its front half is made of frost blades, transparent, with cyan zigzag cracks, icicles for whiskers, each as long as a lance. The back half smoulders in amber, warm, striped, like a fire in a hearth seen from outside, and where the two meet, steam hisses, thunder cracks. On its paws all is winter, one step to the front, and the whole street has frozen, right into the kitchens, right into the soup. The cold blue eye, half shut, has got only a small amber spot left, the brightest point. Low three-quarter view, dynamic pose, whole body, all four legs and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Come in or stay out, calls the enemy, but shut that door! It looks at him. For a long time. It sits down. It lays its tail neatly round its paws. It gets ten degrees colder. Slowly it lifts one paw, and knocks the thermometer off the wall.

**Apex**
> Redesign the great tiger in image 1 as the key art of a final boss pet. Keep it readable as the same mighty tiger on four gigantic paws, with thick zigzag stripes, an enormous mane like a cloud, jagged whiskers and a tail that forks into two, and change the rest as described. Huge and overwhelming. There is a door between summer and winter. It is lying on the threshold, and that is why we have weather. A gigantic tiger lies across the world in a red doorway as high as the sky, chin on its front paws. The front paws lie in the winter: glaciers, northern lights, a frozen sea with ships; the ice has run up to its shoulders, clear blue, cyan lightning in seven zigzag cracks. The back paws are lying in summer: corn, crickets, evening sun, children who are playing on its tail; one half of the forked tail is a bolt of ice, the other one a bolt of fire. Its mane is where the two of them meet, a thundercloud as large as a continent, snow and warm rain in it, lightning, two rainbows. The one eye blue as January, the other one, amber, is a sun that is setting very slowly, the brightest point. The gigantic door is leaning on its back, for a very long time now, there is moss growing on the handle. And there, by the handle, with a scarf, his slippers, on a tiny stool, sits the old dormouse, holding on to the door, although it has been standing by itself for years. Low camera looking up, three-quarter view, whole body, mane and forked tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* The dormouse says: take your time. He has never said that before. The great ear turns. It gets up. All the seasons hold their breath. It goes out. It stands there. It looks at it all. Then it turns round, comes back in, lies down again, exactly as before, but its head is on his feet. They were cold. Then somebody bangs a door somewhere. It was the enemy.


### 9.6 Mecha (Hot Sauce)
**It chases a small red dot. The dot comes out of its own eye. It has been that close for years.**

**Colours:** laser red #FF2436, gunmetal #39424F, neon cyan #27E8FF, hazard yellow #FFD21C, panel white #EAF1F6.

**Everyday moves:** Idle: a red dot on the floor; it freezes. Walk: stalks it. Run: stalks it faster; the dot is just as fast; strange. Eat: a dot on the food; it flattens the food; the dot is on the wall.

**Moment it gains the mutation (30 frames):** A tiny red dot appears on the floor; its head goes down; its bottom goes up (1-12), it leaps, the dot is gone, it is on its paw, on its tail, on its nose; click, click, armour closes over it, joints, turbines, a visor (13-18), it looks at the dot, blinks; the dot blinks; behind it a wall falls over with a round hole in it; it did not see that, it has to catch the dot (19-30).

**Its powers:** Zap becomes a red dot on the enemy's forehead. It has nothing against the enemy. It is after the dot. Pepper Burst and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the zigzag band round its middle, the tuft of standing hair on top and the round plate it stands on, and change the rest as described. The shell is a smooth gunmetal capsule in the shape of an egg, bolted, hazard yellow stripes, the zigzag band is a gear-toothed gate, standing open by a crack, cyan light in it, and in the middle one single lens with a red laser, the brightest point, from which a thin beam runs right across the room and ends in a small, round, red dot. The tuft on top is a brush of cable ends and antennas. The plate is a landing pad. The dot sits on the wall, on a photograph, on the forehead of a stone bust. Everything on which it has already sat has a clean, smoking hole. And here, at the front, on the floor, very small, is a second dot, a red one, one with two tiny eyes and short legs, a real one, and he is looking at the thing on the wall: Dad? Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong neon cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* The lens turns, the beam wanders, the real little dot runs after it, with his short legs. The lens sees him. It is so excited that it shakes. Now there are two! Hatch: the gate grates open, a small steel paw comes out, slap, on to the floor. It lifts it up carefully. Nothing. He is sitting on top of it.

**Baby**
> Redesign the kitten in image 1. Keep it a small striped tiger kitten with a big round head, standing fur, huge eyes, short legs and a tail with a zigzag tip, and change the rest as described. Cute and funny. The baby is a round little robot kitten, white panels, hazard yellow zigzag stripes, antennas for ears, one is blinking, huge round camera eyes. From between its eyes comes a thin red laser beam, ends on its own bottom, there is a dot on it, and it has just discovered it over its shoulder. It is lying flat, the back in the air, it is wiggling, all its little engines are humming, it is the greatest hunter of all time. Around it one sees how it has been going up to now: a circle of burnt fluff, bigger, a circle of toppled furniture, bigger, a ring road. The small real dot with eyes and legs is sitting on its head, holding on to an antenna, is cheering it on, and is not telling it anything. The glowing red tip on its steel bottom is the brightest point. Eye-level three-quarter view, whole creature and its tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong neon cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* It leaps! It has got it! It has got its bottom in both paws, it opens them, very slowly. Gone. It looks at us. The dot is on us. It begins to wiggle.

**Grown**
> Redesign the young tiger cat in image 1. Keep it sleek and long-legged on four paws, with thick zigzag stripes, two very long jagged whiskers and a tail with a zigzag tip, and change the rest as described. Clever and dangerous. Target acquired. Target is on the ceiling. Target is on the general. A lean predator of gunmetal and carbon tears through a hangar, neon cyan at every joint, jet nozzles on its shoulder blades, the claws of plasma are cutting through the floor like butter, zigzag stripes of cooling slits open and shut. Its visor is one single narrow band with a red eye running in it to and fro, and from it falls the laser beam, thin, exact, and at its end sits the dot on the enemy's chest, red, calm. Behind it a trail of destruction, precisely where the dot was in the last ten seconds: straight through a tank, up a lamp post, along a flight of stairs, twice round a pillar. Over its shoulder two rockets have opened their eyes, and are following the dot too. The laser eye in its visor is the brightest point. Low three-quarter view, dynamic pose, whole body, all four legs and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong neon cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* The enemy stands quite still. The dot stands quite still. The enemy has a clever idea: he takes out a mirror. The dot flies away, over there, on to its own forehead. It looks up at it. It gets very, very quiet in there. Then it switches on all of its engines.

**Apex**
> Redesign the great tiger in image 1 as the key art of a final boss pet. Keep it readable as the same mighty tiger on four gigantic paws, with thick zigzag stripes, an enormous mane like a cloud, jagged whiskers and a tail that forks into two, and change the rest as described. Huge and overwhelming. They built it to protect the planet. It is not its fault that there is a dot on the moon. A gigantic war tiger of gunmetal, white panels and yellow warning stripes stands with one paw on a skyscraper, crouched, the entire city beneath its belly, its bottom high above the clouds is starting to wiggle, windows are falling out. Along its flanks seven zigzag gates have opened, reactors in cyan behind them, whole decks with tiny technicians who are holding on. The mane is a storm of antennas, radar dishes, smoke and lightning. The forked tail carries two turbines. The great visor glows, and out of its middle the beam goes, red, straight as a die, thick as a tower, up through the night, the brightest point, and up there, on the moon, on the sea of tranquillity, sits a small, round, red dot. On its nose, right in front of the visor, on short legs, with tiny binoculars, grey round the edge, stands the old little dot. He has never told it. This evening he has made up his mind. Low camera looking up, three-quarter view, whole body, mane and forked tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong neon cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* He walks out in front of the lens. The beam goes out: he has put a hand in front of it. The dot on the moon has gone. The gigantic eye goes wide. It looks at the small one. He is red. He is round. He has been there the whole time. It lifts its colossal paw, slowly, slowly, and puts it next to him, quite softly. Got you, it says. He nods. Then he points at the enemy: he has got one on his forehead.


### 9.7 Voidtouched (Sushi)
**There is a cat in the box. There is no cat in the box. Both of them are looking at you.**

**Colours:** box black #08070D, not-there violet #42215E, eye magenta #FF2A93, cardboard dusk #6B4F5C, outline white #EDE4F5.

**Everyday moves:** Idle: is there; is not there. Walk: only its left half. Run: has already been here. Eat: the food has gone. The cat was not there. The cat is full.

**Moment it gains the mutation (30 frames):** A cardboard box is standing there; it is a cat; it cannot help it; it gets in (1-12), the flap closes, from inside; quiet; somebody writes on it with a pen: CAT? (13-18), the flap opens: empty; it closes; it opens: magenta eyes, two, four, two, none; it closes. Behind you somebody is purring (19-30).

**Its powers:** Zap becomes a box over the enemy. In it he is hit and not hit. One has to look. It is always the first one. Blade Roll and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the zigzag band round its middle, the tuft of standing hair on top and the round plate it stands on, and change the rest as described. The shell is a cardboard box in the shape of an egg, nobody knows how, dark, dented, taped up with violet tape, stamped: DO NOT LOOK. The zigzag band is the place where the flaps meet, not quite shut, hot magenta light in the gap, the brightest point, and in it a pair of eyes, and a bit further to the left a second pair, which belongs to the same cat. Two pointed ears of cardboard stick up. The tuft on top is a bit of black smoke in the form of fur. The plate is a pair of old kitchen scales, whose needle is trembling to and fro between CAT and 0. A tiny scientist, a mouse in a white coat with a clipboard, is standing in front of it, two columns: THERE, NOT THERE, and in both of them he has ticks, and he is chewing his pencil. He would only have to look. He knows that he would only have to look. He is a mouse. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* He takes hold of the flap. It is quiet. He lets go. He writes: tomorrow. Hatch: the flap opens by itself. Empty. Relief. He turns the box over, shakes it. Out of it falls another box. Out of that one, two ears.

**Baby**
> Redesign the kitten in image 1. Keep it a small striped tiger kitten with a big round head, standing fur, huge eyes, short legs and a tail with a zigzag tip, and change the rest as described. Cute and funny. The baby is so happy: a box! It is sitting in it up to its chin, a small fluff ball of black smoke with white outline, zigzag stripes that sometimes are there, ears too large, huge magenta eyes, one paw over the edge, purring. The box is too small for it by far, it fits exactly. In front, someone has cut a round hole in the box, and through that hole one sees into it, and in there it is empty, quite empty, one sees through to the cardboard at the back. The shadow of the box on the wall has not got a kitten in it either. But there is a second box, next to it, shut, and from its handle hole hangs the tail with the zigzag tip and is wagging. The mouse in the white coat has fetched a very long stick in order to touch it, for science, and he has shut his eyes. The magenta eye that is winking at us is the brightest point. Eye-level three-quarter view, whole creature and its tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The stick goes through the kitten. The kitten looks at the stick. It looks at the mouse. It gets hold of the stick, plays with it, bites on it. It really bites on it. The mouse draws a third column: BOTH.

**Grown**
> Redesign the young tiger cat in image 1. Keep it sleek and long-legged on four paws, with thick zigzag stripes, two very long jagged whiskers and a tail with a zigzag tip, and change the rest as described. Clever and dangerous. It is in this room. You have looked everywhere. It was behind you each time. A dark hall full of cardboard boxes, large, small, up to the ceiling, all of them shut, and between them leaps a slim cat that is only being drawn at this moment: the head there, dark, sharp, with a wide-open mouth, the front paws there, claws like white pen strokes, the middle is missing, one sees the boxes through it, the back legs come out of a different box five metres further away. Zigzag stripes of nothing, the edge magenta, sparking. The whiskers are two cracks in the picture. In each of the handle holes in all of the boxes is an eye. On the floor a chalk line, a dotted one, in the shape of the enemy, and it is lying exactly where he will be standing in a moment. The one burning magenta eye at the front, wide, delighted, is the brightest point. Low three-quarter view, dynamic pose, whole body, all four legs and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The enemy opens a box: empty. The next one: empty. He opens the largest one. In it stands he himself, his back to us, opening a box. He turns round quickly. So does the one behind him.

**Apex**
> Redesign the great tiger in image 1 as the key art of a final boss pet. Keep it readable as the same mighty tiger on four gigantic paws, with thick zigzag stripes, an enormous mane like a cloud, jagged whiskers and a tail that forks into two, and change the rest as described. Huge and overwhelming. They did open the box in the end. They ought to have asked first which side of it they were on. A gigantic box of dark cardboard stands open, its four flaps are the four points of the compass, the sky has been stuck on to them with tape, stars, a moon, badly, one is peeling off; and in the box is the world, a small street, a lamp, us. And over the edge, with both gigantic paws on it, looks the tiger. A mane of black violet cloud which is there and is not there, in it silent magenta lightning; half of its face is drawn, sharp, white outlined, mighty, the other half is just missing, there the night goes on. Seven zigzag stripes are windows through which one sees seven other tigers, and each of them is looking into its own box. The forked tail: the one half is wagging, the other one says that it is not here. Two eyes like magenta moons, round, wide awake, fond, as one looks at something that one has been given as a present, the brightest point. On the edge of the box, tiny, his legs dangling, white coat, grey whiskers, sits the mouse, an old professor, he has laid his clipboard aside. He is no longer making ticks. Low camera looking up, three-quarter view, whole body, mane and forked tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Are you there? he asks. The tiger thinks it over. It leans its enormous head against him, very lightly. He can feel it. He can hear it purr. That is enough for him. He gives the box a pat. Then a flap slowly folds down over the enemy, then the second, the third. Somebody writes on it: ENEMY?


### 9.8 Cosmic (Pizza)
**It pushes planets off the edge of the table. It looks at you while it is doing it.**

**Colours:** space velvet #1A1246, planet teal #37C9D6, ring peach #FFB48A, star white #FFFFFF, comet violet #8C5BFF.

**Everyday moves:** Idle: a planet stands at the edge; one paw stands next to it. Walk: across your keyboard. Run: at three in the morning, once round the galaxy. Eat: pushes the bowl over the edge first.

**Moment it gains the mutation (30 frames):** A small planet floats past, with a ring, spinning; it looks at it; it looks at us (1-12), it stretches out one paw, tap; the planet stops; it looks at us; tap; it rocks at the edge of something one cannot see; stop, calls somebody; tap (13-18), it falls; one hears it falling for a long time; it looks after it, its pupils become galaxies; it looks round: what else is there? (19-30).

**Its powers:** Zap becomes a comet that falls off the table. The enemy was underneath. It had looked at him the whole time. Cheese Wall and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the zigzag band round its middle, the tuft of standing hair on top and the round plate it stands on, and change the rest as described. The shell is a planet in the shape of an egg, teal and peach, with storm bands, craters and a small sea, which is always slopping over a little on one side, since the egg stands on the very edge. The zigzag band is a crack in its crust, star-white light, the brightest point, and an eye in it that is looking down over the edge, interested. The tuft on top is a small cloud with a flagpole. The plate is a round table top of dark velvet full of stars, and beyond the edge there is nothing at all. Two moons have already gone; one sees their dust rings and the gap where they were. A goldfish in an astronaut's helmet, which is his bowl, floats next to it, both fins spread, holding against it with all his strength. He used to live on a shelf. He knows what is coming. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* The egg moves. One millimetre. The goldfish pushes back. It waits until he takes a breath. One millimetre. It looks at him. Hatch: it falls. Very long. A tiny crash. The goldfish looks over the edge. Beside him sits the baby and is looking over the edge too.

**Baby**
> Redesign the kitten in image 1. Keep it a small striped tiger kitten with a big round head, standing fur, huge eyes, short legs and a tail with a zigzag tip, and change the rest as described. Cute and funny. The baby is a round fluff ball of night sky, violet, teal, stars in its fur that change places when one strokes it, zigzag stripes like the Milky Way, two huge eyes full of galaxies, the picture of innocence. It is sitting next to a small blue-green planet with a cloud, and on it stand very tiny houses with their lights on. One little paw is lying on it, quite softly, quite by chance. It is not looking at the paw. It is looking at us. Straight at us. Its head is at an angle. Behind it the entire row is already empty: Mercury, Venus, a price tag, a flower pot. The goldfish in his helmet is holding a sign up behind it, with both fins: PLEASE NO. Down on the planet somebody has gone out on the balcony, and is looking up at a very big pink pad. The white star in its pupil is the brightest point. Eye-level three-quarter view, whole creature and its tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Tap. It is still looking at us. Tap. It looks quite sad that it has to do this. Tap. The goldfish swims underneath with a cushion. It has seen the cushion. It takes away the paw. It pushes the cushion off.

**Grown**
> Redesign the young tiger cat in image 1. Keep it sleek and long-legged on four paws, with thick zigzag stripes, two very long jagged whiskers and a tail with a zigzag tip, and change the rest as described. Clever and dangerous. Gravity is something for others. It is only there so that things fall properly. A slim cat of space velvet balances along the edge of Saturn's ring, one foot before the other, tail high, and wherever it passes, moons, satellites, a space station are tipping over the edge, one after the other, without haste, a long, shining chain, all falling in the same direction, down, toward the enemy. Zigzag stripes of comet light, the whiskers two long comet tails, white and violet, crackling. It is looking into the camera, with half-shut eyes. Its right front paw, stretched out, claws just appearing, is resting against something very large, a planet in peach and teal, with storms on it, and it is already rolling. The ground under us has begun to tilt. The white glow under its paw, there where it is pushing, is the brightest point. Low three-quarter view, dynamic pose, whole body, all four legs and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Do not dare, says the enemy. It stops. It looks at him. It takes back its paw. It licks it. Everybody breathes out. It looks at him. Tap.

**Apex**
> Redesign the great tiger in image 1 as the key art of a final boss pet. Keep it readable as the same mighty tiger on four gigantic paws, with thick zigzag stripes, an enormous mane like a cloud, jagged whiskers and a tail that forks into two, and change the rest as described. Huge and overwhelming. At the beginning there was a table with everything on it, neatly sorted. Then it jumped up. A tiger as large as the night lies stretched out across the top of the universe, its coat space velvet, violet, black, full of slowly turning galaxies, the mane a mighty nebula, teal, peach, with thunderstorms in it in which suns ignite. Seven zigzag stripes, seven Milky Ways. One half of the forked tail is hanging down over the edge and is sweeping stars off the shelf without its noticing, or so it says. In front of it, on the edge of everything, in a row, stand the last ones: a red sun, a ringed giant, a black hole in a flower pot, and quite in front, blue, small, with a crack that has been stuck together with a plaster, our own. Its gigantic paw lies beside it, the claws in, the pads shine soft white, the brightest point. Its eyes, two entire galaxies, are not looking at the planet. They are looking at us. Beneath the table, far down, stands a goldfish, old, in a scratched helmet, and round about him, in rows on small cushions, stands everything that has ever fallen down. He has caught every single one. Low camera looking up, three-quarter view, whole body, mane and forked tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* The paw moves. The goldfish spreads his fins, far below, tired, ready. The tiger looks over the edge. It sees him. It sees the cushions. It looks at the blue one for a long time. It pushes it, very slowly, with its nose, away from the edge, right to the middle, where it is safe. It looks at us: what? Then it finds the enemy. On the table. Near the edge.


### 9.9 Prismatic (Energy Soda)
**Somebody is sitting on the remote control. It is a different programme every second. It is always the tiger.**

**Colours:** test card white #FFFFFF, red #FF2030, yellow #FFE900, green #12DB55, cyan-blue #1C9BFF, violet #A32BFF, orange #FF8712.

**Everyday moves:** Idle: sits on the television, its tail hangs over the picture. Walk: zap, a western; zap, a cookery programme. Run: fast forward. Eat: a commercial break.

**Moment it gains the mutation (30 frames):** Click; it is suddenly in black and white; it looks at its paw; click; it is a cartoon; click; it is the weather (1-12), it runs, a bar with a number runs along with it, 13, click, 14, click, somebody is laughing in the background who is not there (13-18), snow, hissing, a long beep; and then the test card, all the colours, pure and in stripes, and they stay on its fur (19-30).

**Its powers:** Zap becomes: zap. The enemy is on another channel. It is the quiz. He does not know the answer. Sugar Rush and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the zigzag band round its middle, the tuft of standing hair on top and the round plate it stands on, and change the rest as described. The shell is an old, big-bellied television set in the shape of an egg, wooden case, two knobs, a bent aerial on top for a tuft. The zigzag band is an interference stripe that is running across the curved screen, the picture has slipped, and in the gap burns pure white light, the brightest point, an eye in it, made out of red, green and blue dots. On the screen the test card in full stripes, white, yellow, cyan-blue, green, violet, red. The plate is a crocheted doily. A sofa, and on the sofa sits a potato, a real one, with little legs, in a vest, crisps on his belly, and he is holding the remote control toward the egg and pressing, and pressing, and shaking it. The batteries are missing. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The potato gets up. That happens seldom. He gives the egg a slap on the side, with the flat of his hand, like his father used to. The picture is sharp! He sits down. The picture is gone. Hatch: click, a dot in the middle, small, white, quite quiet; it comes nearer; it has paws; it presses its nose flat on the pane from inside, and climbs out.

**Baby**
> Redesign the kitten in image 1. Keep it a small striped tiger kitten with a big round head, standing fur, huge eyes, short legs and a tail with a zigzag tip, and change the rest as described. Cute and funny. The baby has sat down on the remote control. It is warm, it is small, it has buttons that tickle. A fluffy ball with stripes like a test card, red, yellow, green, blue, violet, orange, white, each with an edge as if cut, aerials for ears, huge eyes, on each of them there is something different going on: on the left a football match, on the right a love story. It is purring, and with each breath it changes the channel, and itself with it: its left front paw is just in a cowboy boot, its right one in a diver's flipper, on its head there is half a chef's hat, it has a moustache of static snow. It has not noticed any of this. The potato on the sofa has given up, he is looking at the kitten; it is much better than what is on. The small red REC light on its nose is the brightest point. Eye-level three-quarter view, whole creature and its tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* It turns over. Button 7. It is a news reader, tie, serious. Miaow, it says, gravely. In other news: miaow. And now the weather. It licks its bottom.

**Grown**
> Redesign the young tiger cat in image 1. Keep it sleek and long-legged on four paws, with thick zigzag stripes, two very long jagged whiskers and a tail with a zigzag tip, and change the rest as described. Clever and dangerous. We interrupt this programme. A slim tiger cat is just leaping out of a wall of a hundred television sets, straight through the screen, splinters of pure colour, and with each metre it is something else: its hind legs are still in black and white, grainy, an old film, its belly is a cartoon with thick outlines, its shoulders are pixels, large as dice, and the head, there in front of us, is so razor-sharp that one can count the hairs. The zigzag stripes are interference, red, green, blue, shifted against one another. Long aerial whiskers, sparking white. Behind it, in all of the sets, one sees the same enemy, from a hundred angles, and in one of them it has already hit him, that is a repeat. One paw presses a button in the empty air: at the enemy's side stands PAUSE, and he is standing on one leg. The white sparking tip of its aerial whisker is the brightest point. Low three-quarter view, dynamic pose, whole body, all four legs and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* It walks round him, at its ease. It adjusts his hat. It puts a banana skin under his foot. It draws a moustache on him. It sits down on the sofa next to the potato, takes a crisp. PLAY.

**Apex**
> Redesign the great tiger in image 1 as the key art of a final boss pet. Keep it readable as the same mighty tiger on four gigantic paws, with thick zigzag stripes, an enormous mane like a cloud, jagged whiskers and a tail that forks into two, and change the rest as described. Huge and overwhelming. Tonight at a quarter past eight, on all channels, whether you have a set or not. The night sky is switched off. In its place a screen as large as the world flickers on, and in it, half out of it already, both front paws on the skyline, stands the gigantic tiger, body of clean, glowing stripes, white, yellow, blue, green, violet, red, orange, like a test card that has learned to breathe. In each stripe another programme is running: a gold rush, a moon landing, a kiss, a penalty, a cake is collapsing, millions of small pictures. The mane is a storm of static snow, black and white, roaring, lightning in all pure colours. The forked tail, two mighty roof aerials, picks up stations from the future. Its eyes are two screens, white with brightness, on them one single line, OK, the brightest point. All the windows of the city are glowing in the same rhythm. On a hill, in front of everything, stands a small sofa with a hollow in it, in the hollow sits an old potato with a few sprouts, he has a blanket over his knees, and next to him, on the free seat, lies a cushion, as always, for the kitten. Low camera looking up, three-quarter view, whole body, mane and forked tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The tiger looks at the sofa. All programmes stop, in every stripe everyone is turning round. It gets small. It climbs out of the picture, no larger than it used to be, turns round twice on the cushion, lies down on the remote control. What shall we watch? asks the potato. Click. It is a programme about the enemy. It is the last episode.


### 9.10 Celestial (Dragon Fruit)
**When it thunders, somebody up there is bowling. It is this one. Lightning is a strike.**

**Colours:** cloud pearl #FFFDF4, halo gold #FFD564, sky blue #A3D4FA, bowling rose #FFB3C7, storm lilac #BBAEF0.

**Everyday moves:** Idle: polishes a ball on its belly. Walk: in borrowed shoes. Run: three steps and slide. Eat: chips, between two throws; wipes its paws on a cloud.

**Moment it gains the mutation (30 frames):** A deep rolling, far away, from left to right, above it; it looks up; crash; bright light (1-12), something comes rolling down over the clouds, large, round, golden, right to its paws; three holes; its claws fit in exactly (13-18), a voice: could we have our ball back, please? A staircase of light, two small wings, a team shirt with its name on; it is one of them now. It takes a run-up (19-30).

**Its powers:** Zap becomes a golden ball on a lane of cloud. Rumble, rumble, rumble. The enemy is standing there so nicely with his arms at his sides. Dragon Breath and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the zigzag band round its middle, the tuft of standing hair on top and the round plate it stands on, and change the rest as described. The shell is a bowling ball in the shape of an egg, pearl white with golden veins like marble, three holes in front, two eyes and an open mouth. The zigzag band is a golden inlay in the form of a bolt, and it has sprung open, warm white-gold light bursts out, the brightest point. The tuft on top is a tiny cloud with a halo stuck in it. The plate is the ball return, of polished gold, with a little fan which is blowing its fur dry. Behind it a bowling alley made of evening cloud runs to the horizon, in the gutters flows warm rain. At its side stands one single pin, white, with a red collar and a worried face. He is number 10. He is the one at the back on the right who always stays standing, all on his own, and then has to look at them all. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* The egg rolls. Rumble. It goes down the lane, past everything, into the gutter. Down on Earth it drizzles. It comes back up through the ball return. Number 10 pats it: next time. Hatch: rumble, rumble, right down the middle, CRASH, white light, all nine fall over, and in the middle the baby is standing where number five was.

**Baby**
> Redesign the kitten in image 1. Keep it a small striped tiger kitten with a big round head, standing fur, huge eyes, short legs and a tail with a zigzag tip, and change the rest as described. Cute and funny. The baby would so like to play along, and the ball is heavier than it is. A small fluffy ball of cloud, pearl white with soft golden zigzag stripes, tiny downy wings, a team shirt that trails along behind it, on it MIAOW, and four red and blue bowling shoes, all much too big, laces undone. It has got its claws stuck in the three holes of the golden ball, it has thrown with all its strength, and the ball has been thrown, and it with it: they are rolling down the cloudy lane together, kitten on top, kitten underneath, kitten on top, eyes like plates, ears back. In front, at the end, stands number 10, all alone, and has two little chalk arms spread out to catch it. He has drawn them on himself, for this moment. The golden sparkle of the ball is the brightest point. Eye-level three-quarter view, whole creature and its tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* Rumble, squeak, rumble, squeak. Tock. He falls over, for its sake, quite slowly, on to his back. It lies on top of him. Down there on Earth somebody says: that was close by. Number 10 smiles. It was his first strike.

**Grown**
> Redesign the young tiger cat in image 1. Keep it sleek and long-legged on four paws, with thick zigzag stripes, two very long jagged whiskers and a tail with a zigzag tip, and change the rest as described. Clever and dangerous. Three throws. You are standing at the end of the lane, and somebody has painted a red collar on you. A slim tiger cat of pearl white and gold slides down an alley of storm clouds in the last step of its run-up, low, one front leg stretched far back, two wings opened for balance, the zigzag stripes blaze golden, on its paw a glove with a wrist support of light. The ball that it is just letting go is a ball of thunder: storm lilac and gold, with lightning locked up in it, spinning, humming, clouds part before it, it is leaving a glowing furrow, the brightest point. The whiskers, two golden bolts, tremble with concentration. All round in heaven's stand sit little clouds with foam fingers. Over it a scoreboard of stars: X, X, X, and beneath it, in another column, the enemy's name, with a question mark. Low three-quarter view, dynamic pose, whole body, all four legs and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* The ball is on its way. It is no longer looking. It has turned round, one paw in the air, eyes shut, it hears it. Rumble. Rumble. The enemy jumps to the left. It moves one hip, only a little. The ball goes to the left.

**Apex**
> Redesign the great tiger in image 1 as the key art of a final boss pet. Keep it readable as the same mighty tiger on four gigantic paws, with thick zigzag stripes, an enormous mane like a cloud, jagged whiskers and a tail that forks into two, and change the rest as described. Huge and overwhelming. Sit down quietly, count the seconds between the lightning and the thunder: so many lanes further along it is playing. Over an entire continent stands the thunderstorm, a hall of clouds, pillars, balconies, chandeliers of ice crystals, and in it plays the great tiger, white-gold, so large that its shadow is the night. The mane is a mountain of cloud, golden on the inside with sheet lightning, two mighty gentle wings, the seven zigzag stripes strike down as lightning from its flank to the earth, and where they hit, it gets light in a child's room. The forked tail holds two brushes and is sweeping the lane. The gigantic paw is raised, far back, and on its claws hangs the ball, a full moon, pearl, rose, gold, so bright that the rain begins to shine, the brightest point. Under it runs the lane, from here to the sea, and right at the end stands one pin, white, a red collar, many small dents. He has been standing there alone for so many years. Down on Earth, in a window, a small child has pulled the blanket up to its nose. Low camera looking up, three-quarter view, whole body, mane and forked tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* The great head turns. It has seen the child. It stops in the middle of the throw. It puts the ball down, with both paws, quite softly, nothing is heard but a purr, a deep one, from horizon to horizon. That was not thunder at all, thinks the child. It falls asleep. The tiger tiptoes over to number 10, sits down next to him. Then, very quietly, to the enemy: we are going to play this one without a sound.


## 10. Build notes
- **Order:** normal Apex, Grown, Baby, Egg first, then mutations. No image, no model: I need your picture of each one before I build it.
- **Rig:** the same `Master_Quadruped` as 001, 003, 005 and 006. Nothing new to make; the four wing bones stay still. The small wings in Celestial are fixed to SpineBone or may use the wing bones.
- **Stripes are the most important thing.** Seven thick ones: tail tip, hip, back, middle, shoulder, neck, nose. In the glow map each stripe gets its own grey value, from dark at the tail to bright at the nose. Then one script can light them one after the other.
- **If that is too much for phones:** seven thin separate glow meshes on the body, switched on one after another. Test it with one before building all.
- **Late sound:** the roar is played about 1 second after JawBone opens, from the place where the creature was standing. In battle the hit itself keeps its normal hit sound on time, otherwise the player thinks that the game lags. Only the roar comes late.
- **Fast without lag:** the dash is done with two poses and a streak, not with a long run. Do not move the hitbox faster than the game does it today.
- **Three pictures of it:** in the evolution and the Run show at most two transparent copies, for 6 frames, none on phones.
- **Model:** 3D shape from your `_Clean` image, cleaned in Blender to the triangle limits in section 2, painted texture plus a glow map. Standing fur as a few big solid tufts, never as single hairs. Mutation pieces count toward the limit.
- **Mane:** one solid cloud shape, 4 to 6 big lumps, weight mostly on HeadBone, the lower edge on SpineBone. The bolts in it are effects, not mesh.
- **Forked tail:** both tips on the one TailBone; they move together.
- **Holes and missing halves:** Voidtouched looks incomplete, but the mesh is complete. The missing parts are painted black, with a bright edge.
- **Black mutation:** Voidtouched needs a bright edge on the texture or a `Highlight`, or the shape is lost on a dark arena.
- **Effect size:** Egg shows the core only, Baby one funny accident, Grown one floor or drawing effect, Apex everything. Lower the particles on phones.
- **Bright light, extra important here:** lightning tempts one to flicker. Every bolt is one flash, under a quarter of a second, then a soft fade, never several quickly one after another. For the nine strikes of the ultimate draw nine lines, with a single flash. The channel changes in Prismatic change the pattern, not the brightness. Flicker can be dangerous for some players.
- **Timing:** about half a second of wind-up, brightest in the first quarter, quick fade. The largest flash belongs to evolution, gaining a mutation and the ultimate.
- **Not tested yet:** no image, model or animation has been made from this file. The stripes that light up in order and the late roar are ideas that have to be built. Only the effects in section 11 are built.

## 11. Built VFX for every interaction
These effects exist: 101 for this creature, plus 40 for its 10 mutations. They are in `assets/vfx/creatures/CreatureVfx.rbxm`, and a picture of each is in [vfx/013_VFX.jpg](vfx/013_VFX.jpg) (mutations: [Mutations_VFX.jpg](../_SHARED/Mutations_VFX.jpg)).
17 are made for this creature alone; change them in `LineRecipes.luau`. Names with ^ are shared by Electric creatures and names with * by all creatures, in this creature's colours and shapes; change them in `Recipes.luau`. Shared foods and combos also play this creature's own twist on top. Then run `lune run BuildCreatureVfx`.
Not done yet: the game does not play them (a separate step), nobody has looked at them in Roblox Studio, and the pictures in `sprites/` need uploading, with their ids in `Sprites.luau`.

**Egg**

| Effect | What the player sees |
|---|---|
| EggAura | arcs jump round the zigzag band |
| EggWobble | a shock, its shell stands on end |
| EggTouch * | a soft ring and a few bolts answer the hand |
| EggHatch | the zigzag splits with a bang of light |

**Everyday**

| Effect | What the player sees |
|---|---|
| Idle | static crackles over its stripes |
| Walk * | its own print glows and fades under each step, bolts jump up |
| Run | it is only a yellow line |
| Jump * | a ring stays where it left the ground |
| Land * | dust ring and a small bounce of bolts |
| Happy | a figure eight of sparks |
| Bored * | it blows out a few bolts and watches them |
| EatBite * | bolts chip off at each bite |

**Growing**

| Effect | What the player sees |
|---|---|
| GainXp * | a few bolts fly into its chest |
| LevelUp * | its sign opens on the floor, bolts lift it in a pillar of light |
| EvolveBaby | its fur stands up, tiny zap |
| EvolveGrown | it dashes so fast that there are three of it |
| EvolveApex | lightning strikes it, and its stripes light up in order |
| ApexAura | a storm mane: bolts run round it |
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
| FoodBreadCrumb * | golden crumbs hop round its head; its whiskers spark |
| FoodTaco * | a glowing taco shell snaps shut round it and rings; its whiskers spark |
| FoodBanana * | it skids, a yellow streak under its feet; its whiskers spark |
| FoodNoodles * | a noodle whirl winds round it; its whiskers spark |
| FoodIceCream * | brain freeze: ice snaps shut on its head and pops off; its whiskers spark |
| FoodHotSauce * | it turns red and fire shoots from its mouth; its whiskers spark |
| FoodSushi * | two clean cuts cross in the air; its whiskers spark |
| FoodPizza * | melted cheese drips and sets into a golden plate; its whiskers spark |
| FoodEnergySoda * | fizz, lightning, and it shakes into a blur; its whiskers spark |
| FoodDragonFruit * | it burps a curl of pink fire; its whiskers spark |
| FoodLuckyTaco * | four-leaf clovers spin round it; its whiskers spark |

**Finding a combo**

| Effect | What the player sees |
|---|---|
| ComboMix * | the foods circle its head and are crushed together; lightning joins in |
| ComboStreetFeast * | a night market lights up, plates land in a ring; lightning joins in |
| ComboSweetSlip * | a frozen banana slide carries it round; lightning joins in |
| ComboSnackBox * | a box of light bursts open full of snacks; lightning joins in |
| ComboSpicyTaco * | a burning taco races round it; lightning joins in |
| ComboFireRoll * | it curls into a black and red wheel of fire; lightning joins in |
| ComboPartyNight * | coloured spots, notes and confetti on the beat; lightning joins in |
| ComboTropicalInferno * | a volcano with palms erupts under it; lightning joins in |

**Own battle powers**

| Effect | What the player sees |
|---|---|
| PowerBasic | a claw swipe with a shock in it |
| PowerFirst ^ | Zap: one jagged bolt, straight through |
| PowerSecond ^ | Shock: lightning falls from the sky and holds the foe |
| UltimateCharge | thunderheads roll in, every hair is a needle |
| UltimateStrike | it becomes the lightning: nine strikes, one roar |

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
| Enter | one bolt, and it is standing in the smoke |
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
| KnockedOut | its battery is flat: fizz, fizz, nothing |
| Win | it roars and lightning answers |
| Lose * | a small grey rain cloud |

**Status effects**

| Effect | What the player sees |
|---|---|
| StatusBurn * | flames sit on its back, smoke above |
| StatusStun * | bolts circle its head |
| StatusShield | a cage of lightning |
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
