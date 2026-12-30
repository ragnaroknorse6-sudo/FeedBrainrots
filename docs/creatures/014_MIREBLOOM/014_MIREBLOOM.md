# 014 Mirebloom: complete creature file

Common, Poison. A toad that is quite certain it is a prince. It only needs one kiss. So far nobody has wanted to.
Egg: Bogspot. Baby: Puddletot. Grown: Lilyleap. Apex: Mirebloom.
There is no reference picture of this one in the project folder; the looks here come from docs/DESIGN_BOOK.md. If you have a picture and it differs, the picture wins.

**Contents:** 1 Skeleton, 2 Stages, 3 Everyday animations, 4 Evolution, 5 Powers, 6 Food, combos and status effects, 7 How to make the images, 8 Normal look, 9 Its 10 mutations at all 4 stages, 10 Build notes, 11 Built VFX. The names of all its pictures, models and clips are in [RESOURCES.md](RESOURCES.md).

## 1. Skeleton
**Creature: `Master_Hopper`, the same locked 22 bones as 012. No new bones.** A toad has no ears and no wings, so those bones get other jobs.

```
RootBone                 whole body: jumps, splats, puffing up
└ HipBone                broad bottom, the spring
  ├ SpineBone            chest, back, the middle of the flower
  │ ├ HeadBone           wide head, eyes
  │ │ ├ JawBone          enormous mouth, throat pouch
  │ │ ├ LeftEar1       └ LeftEar2       left half of the lily-pad hat: base, rim
  │ │ └ RightEar1      └ RightEar2      right half of the lily-pad hat: base, rim
  │ ├ LeftArm          └ LeftHand       left front leg, hand with round fingertips
  │ ├ RightArm         └ RightHand      right front leg, hand
  │ ├ LeftWing1                         left half of the flower on its back
  │ └ RightWing1                        right half of the flower
  ├ LeftLeg    └ LeftShin    └ LeftFoot      left back leg: thigh, shin, webbed foot
  ├ RightLeg   └ RightShin   └ RightFoot     right back leg: thigh, shin, webbed foot
  └ TailBone                            not used, only the Baby has a stub left over
```

| Stage | Bones it really uses |
|---|---|
| Baby | all except ears and wings; the TailBone moves the last bit of its tadpole tail |
| Grown | all except the wings and tail; the ear bones flap the hat |
| Apex | all except the tail; the ear bones move two lily leaves behind its eyes, the wing bones open the flower on its back |

**The throat pouch, its signature cue:** before each attack it swells up under its chin in three jerks: as large as an apple, as large as a football, larger than its head. Blub, blub, BLUB. After the third one it lets go. Everybody can see it, everybody laughs, and everybody should run: that is the player's cue to dodge.
**It is a prince, its signature joke:** it is waiting for its kiss. It closes its eyes, purses its enormous lips and leans forward. The Baby practises on a mirror. The Grown winks as well. The Apex has only got patience left. In battle it does it to the foe too.
**It has manners:** after each burp it holds a hand before its mouth, shocked, and looks at somebody else.
**Everything on it wobbles:** the belly comes 4 frames after the body, the pouch 6.
**Egg: `Master_Egg`:** RootBone (puddle, floor) and ShellBone (shell and leaf on top).
**Attachments:** GroundAttachment, ChestAttachment (belly and aura), MouthAttachment, LeftHandAttachment and RightHandAttachment. The egg has Ground and Chest only.
**Mutation parts never add bones.** Hats, crowns and glasses follow HeadBone or the ear bones, collars and back pieces SpineBone, things that open the two wing bones, shoes the Foot bones. Floating parts, the tongue and bubbles are separate small meshes moved by script.

## 2. Stages
| Stage | Model | Levels | Height | Shape | Character | Triangles |
|---|---|---|---|---|---|---|
| 1 Egg, Bogspot | Egg | before hatching | 3 | olive egg, soft, with fat purple bumps, a small round leaf on top, sits in a puddle | blub | under 1,500 |
| 2 Baby, Puddletot | Stage1 | 1-4 | 2 | round frog, two purple spots like cheeks, eyes like balls on top, a stub of a tadpole tail | thinks each puddle is the sea | under 4,500 |
| 3 Grown, Lilyleap | Stage2 | 5-8 | 3.5 | long-legged frog with a lily-pad hat, worn at an angle | a charmer, sings under balconies | under 4,500 |
| 4 Apex, Mirebloom | Stage3 | 9-10 | 4.5, and nearly as wide | a broad, heavy toad, an enormous purple flower on its back, a belly like a bean bag | a king without a country, very relaxed, very hopeful | up to about 10,000 |

Heights are in studs and are my suggestion.
**Normal colours:** bog green #8FCF2A, pale lime #E2FF7A, bloom purple #B04FE0, mud brown #5A4326, belly cream #F4F1C4.
**Common rule kept:** the normal look has one simple feature, the leaf that becomes a flower, and at most two glow spots: the heart of the flower and, before an attack, the pouch. The wild effects belong to the mutations.

## 3. Everyday animations (30 frames per second)
Heavy down, elastic up. It never lands, it splats. After each splat everything on it has to arrive as well.

| Clip | Frames | Bones that carry it | Baby | Grown | Apex | Effect |
|---|---|---|---|---|---|---|
| Idle | 60 loop | pouch goes in and out, eyes blink one after the other | blows a bubble out of its nose, is surprised | tips its hat to us, winks with the wrong eye | sits; purses its lips; waits; opens one eye: well? | a bubble grows, wobbles, pops |
| Walk | 30 loop | Root, both back legs | plop, plop, falls into its own puddle | elegant leaps, hat in its hand | shoves itself along on its belly, too lazy to hop | its own print glows and fades, bubbles jump up |
| Run | 20 loop | long stretch, belly flop | bounces off everything | from lily pad to lily pad that nobody else can see | rolls | splat, splat, splat |
| Happy | 45 loop | Root on two legs, belly swings | claps with its feet | dances with its hat | belly wobble, the flower opens and shuts in time | it croaks a bubble as big as itself |
| Eat | 50 | tongue out 1-6, back 7-12, Jaw 13-38, swallow 39-50, both eyes squeeze shut | misses, the tongue sticks to something else | catches it behind its back, without looking | sits there; the food is gone; it chews | the food's own effect at frame 39 |
| Egg idle | 40 loop | ShellBone swells a little | | | | its bumps bubble, swamp mist rolls |
| Egg wobble | 24 | ShellBone | | | | a bump pops: blub |
| Egg hatch | 30, `TriggerVFX` at 18 | ShellBone sinks | | | | the shell melts open and slides away |

**Battle clips (24 frames each):** in each of them the pouch swells in frames 1-6: blub, blub, BLUB.

| Clip | Motion | Marker |
|---|---|---|
| Ability_Free | the tongue shoots out, slap 7-11, comes back with the foe's hat on it, puts it on 12-24 | `TriggerVFX` at 7 |
| Ability_Melee | one leap, belly first, flat on top of the foe 8-12, lies there comfortably 13-18, gets up, the foe sticks to its belly, comes off, pop 19-24 | at 8 |
| Ability_Ranged | leans back, cheeks full, lets go 10-14, hand before its mouth, looks at somebody else 15-24 | at 10 |
| Ability_AoE | jumps high, lands on its bottom 11, a ring of mud runs outward, the belly swings on 12-24 | at 11 |

## 4. Evolution
| Change | Animation | Effect |
|---|---|---|
| Egg to Baby (60 frames) | the bumps swell in turn, blub, blub, like a pan of porridge 1-20, the shell gets soft, sags, runs down on all sides like slime 21-29; at 30 two eyes are left standing in the puddle, they blink 31-40; blub, up comes the rest; it opens its mouth: one bubble, slowly, plop 41-60 | green slime, purple bubbles, one single croak |
| Baby to Grown (75) | crouches; crouches further; its legs get longer while it is crouching 1-29; swap at 30 on take-off; an enormous jump, out of the picture 31-48; rings run over the ground; a round leaf comes sailing down; it comes down, exactly under the leaf: hat 49-62; winks 63-75 | rings over the swamp, a lily pad from above |
| Grown to Apex (90) | takes off its hat, lays it on its back, sits down, shuts its eyes 1-29; swap at 30 behind a wave of mud; there sits a hill; on it a bud 31-50; pouch: blub, blub, BLUB 51-65; the flower breaks open, right and left, breathes out a purple cloud 66-78; it purses its lips, nobody comes; it shrugs its shoulders; it takes a while until it is all the way round 79-90 | mud wave, the flower opens, spore cloud |

A mutation keeps these moves and swaps in its own material, colours and gain effect.

## 5. Powers
| Power | Stats | Clip | What happens |
|---|---|---|---|
| Bonk (basic) | 30, no cooldown | Ability_Free | a tongue flick: slap, a wet one |
| Stink Cloud (element 1) | 90, 7 s | Ability_Ranged | a fat bubbling cloud swallows the foe; one still sees his arm, waving (`Vortex_Rain`) |
| Toxic Sock (element 2, level 5) | 80 and burn, 13 s | Ability_Ranged | a dripping bundle, splat, and it goes on eating; it is its own sock, it has been looking for it (`Orb_Comet`) |
| Food and combo powers | from the food | Free, Melee, Ranged or AoE | use its colours #8FCF2A and #B04FE0, or its mutation's |
| Ultimate move | clip only, no power uses it yet | Ability_Ultimate 36f | it swells, and swells, and swells, it lifts off a little, it is round 1-18, everybody holds on to something; one burp to end them all 19-26; a small, slack toad sails round the arena like a balloon, lands on its bottom: pardon 27-36 |

Strong against Mind and Light. Weak to Wind and Metal. A Rainstorm helps it, Golden Hour hurts it.

## 6. Food, combos and status effects
It is Common, so it eats the ten Common and Rare foods. **Legendary food is locked for it (your decision, 2026-12-29)**, and with it Genesis, Supernova, Eclipse, Nebula, Singularity and the combos Cosmic Diner, Starfall and Big Bang.

**What it does with each food. The effect fires on the swallow, frame 39 of Eat.** The built effect is the shared food effect, and it burps a bubble; the last column says what is in the bubble.

| # | Food | Power | Eating animation | Swallow, body and bubble |
|---|---|---|---|---|
| 1 | Bread Crumb | Crumb Toss | the tongue brings the crumb and also the table | crumbs hop round its head; in the bubble: the table |
| 2 | Taco | Shell Up | in one piece; one sees its shape through the belly | a golden taco shell snaps shut round it, its belly bulges out at the sides; a small, contented tomato |
| 3 | Banana | Slip Kick | bent, so its grin is bent now too | slips, slides on its belly, enjoys it; the peel |
| 4 | Noodles | Slurp | one noodle sticks to its tongue, tongue and noodle cannot be told apart, it slurps itself in | a noodle whirl; its own tongue, tied up in a bow |
| 5 | Ice Cream | Frost Jab | the tongue freezes on to it, it looks at us for help | brain freeze, both eyes sink right in; cold steam in the shape of a cone |
| 6 | Hot Sauce | Pepper Burst | takes it for ketchup | the pouch glows red, the tongue is being fanned with the hat; a small flame, politely |
| 7 | Sushi | Blade Roll | greets the fish first, swamp neighbours | two clean cuts; the fish, alive, swims off |
| 8 | Pizza | Cheese Wall | wears it as a hat, eats the brim | a wall of cheese threads from lip to lip; an olive |
| 9 | Energy Soda | Sugar Rush | bubbles! in a drink! | hops all by itself, hiccups, does not come down any more; four hundred little ones |
| 10 | Dragon Fruit | Dragon Breath | thinks it is a relative | a pink cone of fire; a bubble in the bubble, burning |

Lucky Taco (from the pack, no power): it is so happy that it gives us a kiss. A wet one. Nobody turns into anything.

**Combo unlock (45 frames): the foods circle its head 1-14, the tongue goes round once and brings all of them in at 15, the belly glows, one sees them through it, tumbling 16-30, blub, blub, BLUB, out it comes, and the swamp boils over with joy 31-45.**

| Combo | Foods | What it does | Effect |
|---|---|---|---|
| Street Feast | Taco, Noodles | sits on the counter; the cook believes that it is part of the order | a night market lights up, plates land in a ring |
| Sweet Slip | Banana, Ice Cream | on its belly, head first, mouth open | a frozen banana slide carries it round |
| Snack Box | Bread Crumb, Taco, Banana | eats the box, then opens it from inside | a box of light bursts open full of snacks |
| Spicy Taco | Taco, Hot Sauce | hits it with its tongue like in tennis | a burning taco races round it |
| Fire Roll | Hot Sauce, Sushi | tucks in arms and legs, is a ball anyway | a black and red wheel of fire |
| Party Night | Pizza, Energy Soda | is the bass, with its pouch | coloured spots, notes and confetti on the beat |
| Tropical Inferno | Banana, Dragon Fruit | sits in the crater as in a hot tub, arms on the edge | a volcano with palms erupts under it |

**Status effects (animation of the body, then the effect):**

| Status | Body | Effect |
|---|---|---|
| Burn | sits down; hiss; it is always wet at the back | flames on its back, smoke above |
| Stun | both eyes look at each other | bubbles circle its head |
| Shield | blows a bubble, climbs into it | a thick bubble of slime |
| Heal | a mud mask, two slices of cucumber on its eyes | plus signs rise in a ring of light |
| Boost | the pouch glows, the flower stands wide open | arrows climb round it and its core burns |
| Cleanse | pulls off its old skin like a jumper, new, shiny, folds it up neatly | a clean ring sweeps out and the flames go out |

## 7. How to make the images
Every prompt is complete: paste one, get one image. Save each picture in `images/` with the name in [RESOURCES.md](RESOURCES.md), for example `014_Stage3_Frozen.png`.
1. **Normal look first (section 8).** These prompts need no reference picture. Start with the Apex, choose the one you love, then attach it as image 1 for the Grown, Baby and Egg and add: "The same creature family as image 1."
2. Fix one thing per message, for example: "Make the mouth twice as wide. Keep everything else identical."
3. **Cute, not disgusting.** If it looks slimy in an ugly way, write: "Smooth, clean, shiny skin like a sweet, no warts except the big round purple bumps. Keep everything else identical."
4. **Then the mutations (section 9).** Attach your finished normal picture of the same stage as image 1. This keeps it the same creature in all ten.
5. When you love one, paste this in the same chat to get the picture I build from. Its name ends in `_Clean`:

> Show exactly this creature again as a model sheet for a 3D artist: front three-quarter view, sitting relaxed on its folded back legs, front legs held a little away from the belly, mouth closed, throat not blown up. Keep every shape, ornament, colour and surface pattern identical. Show only the solid creature with empty space around it: no other animals, no detached pieces, bubbles, particles, beams, smoke or floor effects. Even neutral studio light, plain mid-grey background.

(For an egg, replace the pose words with "upright on a plain floor".)

## 8. Normal look

**Egg: Bogspot**
> Design a creature egg for a video game, the egg of a cheerful poison toad. A plump, slightly sagging egg, bog green, smooth and shiny as a sweet, with fat round purple bumps, each of which is just turning into a bubble. On top a small round leaf like a cap. It sits in a puddle of green slime in which it is reflected. The biggest bump in front is half see-through, pale lime light in it, the brightest point, and in the light one can see two little ball eyes and very big pursed lips pressed against it from inside. Purple mist creeps round it. In front of it stands a tiny dragonfly with a clothes peg on her nose, holding a small mirror up to it, for the lips have asked for one. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong purple and lime rim light, misty dark green swamp background.

*Animation and VFX:* The lips come nearer to the pane. Smack. The bump bursts, blub. The dragonfly has slime on her face, she wipes the mirror, not herself.

**Baby: Puddletot**
> Design a baby frog for a video game, a poison pet. Cute and funny. Round as a dumpling, bog green, shiny and smooth, cream belly, two round purple spots on its cheeks, two gigantic ball eyes on top of its head, looking in two directions, a mouth from one side to the other. At the back it still has a stub of its tadpole tail, and is hiding it with one hand. It is sitting in a puddle hardly larger than itself, with a swimming ring round its belly, a snorkel, and is looking out over the water like a captain. From its mouth comes a purple shimmering bubble, larger than its head, it is squinting at it, does not dare to breathe; in the bubble hangs a word: BLUB. A tiny paper crown lies slipped over one eye. The shine on the big bubble is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong purple and lime rim light, misty dark green swamp background.

*Animation and VFX:* The bubble gets larger. It lifts it up, out of the puddle, one can see its little legs kicking. It is flying! It is so happy that it croaks. Plop. Splat. The puddle is empty, it is all on us.

**Grown: Lilyleap**
> Design a young frog for a video game, a poison pet. Clever and dangerous. A slim, elegant frog, shiny bog green with purple markings along its sides, extremely long back legs, webbed feet, round fingertips, and on its head, tilted deep over one eye, a broad round lily pad like the hat of a musketeer, with a small white flower on it as a feather. It is in the middle of an enormous leap over a moonlit pond, one hand on the brim of its hat, the other one stretched out to us, palm up: may I? Under it rings run over the water, and from each ring a purple bubble rises. It is winking. Its throat pouch is blown up to a glowing pale lime ball, the brightest point, and behind it, on the shore, lies a whole army of knights, sleeping, with green faces, little purple hearts over them, and pegs on their noses, too late. Low three-quarter view, dynamic pose, whole body, hat and both back feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong purple and lime rim light, misty dark green swamp background.

*Animation and VFX:* It lands on one knee before the enemy, hat off, purses its lips. The enemy says no. Blub. The enemy says no, really not. Blub. It opens one eye. It sighs. BLUB.

**Apex: Mirebloom**
> Design a great toad for a video game, the key art of a final boss pet, a poison pet. Mighty, broad and strangely majestic. A toad as large as a hill sits in a steaming swamp, bog green, shiny as polished jade, fat purple bumps along its sides like jewels, a cream belly that lies on the ground like a gigantic bean bag. The mouth is as wide as a gate, with the most contented smile in the world. Two lily leaves lie behind its eyes. Out of its back grows an enormous flower, purple, fleshy, each petal as large as a sail, wide open, and in the middle of it glows a pale lime heart, the brightest point, from which spores rise like sparks. The throat pouch is half swollen, drum-tight, shimmering. The swamp bubbles round it, trees lean away from it. On its head, between its eyes, sits a very small paper crown from its childhood, faded and stuck together. Its eyes are shut. Its lips are pursed. In front of them, on a reed, stands a tiny dragonfly, with a peg on her nose, and is thinking about it. Low camera looking up, three-quarter view, whole body and the flower on its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong purple and lime rim light, misty dark green swamp background.

*Animation and VFX:* She takes off the peg. She takes a run-up. She thinks better of it. She takes a run-up. Smack, on the tip of its nose. Silence. It opens one eye, looks at its hands. Green. It looks at her. Never mind, says its look. Then it sees the enemy, and purses its lips again.

## 9. Mutations
The creature gets the mutation from its first serving of the food, or from a lucky roll. It keeps the mutation and the power, and the mutation grows with it. Each one has a shared set of moves, colours and a gain moment, and then its own look and its own animation at every stage.

| # | Mutation | Food | Power from that food | Idea |
|---|---|---|---|---|
| 1 | Overgrown | Bread Crumb | Crumb Toss | They had always told it: if you swallow the pips, a melon will grow in your tummy. It said: excellent. |
| 2 | Gilded | Taco | Shell Up | Somebody did kiss it. Now it is a prince. The prince is still a toad, but look at the shoes. |
| 3 | Toxic | Banana | Slip Kick | Eau de Toad. The scent of the season. Nine hundred a bottle. They faint in rows for it. |
| 4 | Ancient | Noodles | Slurp | For seven hundred years it has been sitting at the top of the cathedral, spitting rain on people. It is not evil. It is a gutter. |
| 5 | Frozen | Ice Cream | Frost Jab | It is cold-blooded. It is minus twenty. It is wearing everything it has got. |
| 6 | Mecha | Hot Sauce | Pepper Burst | A coffee machine. Please do not speak to it before the first cup. It is on the ninetieth. |
| 7 | Voidtouched | Sushi | Blade Roll | There is a toad in the toad. In that one there is one too. The smallest one is not a toad. |
| 8 | Cosmic | Pizza | Cheese Wall | It thought they were fireflies. Now the night is a bit darker, and its tummy glows. |
| 9 | Prismatic | Energy Soda | Sugar Rush | It only wanted to croak. But it had eaten the soap. |
| 10 | Celestial | Dragon Fruit | Dragon Breath | The weather frog. If it climbs up the ladder, the sun shines. Not because it knows. Because it does it. |

### 9.1 Overgrown (Bread Crumb)
**They had always told it: if you swallow the pips, a melon will grow in your tummy. It said: excellent.**

**Colours:** melon green #2FA84A, stripe dark #14502A, flesh red #FF4358, glow lime #CBFF3F, pip black #17120F.

**Everyday moves:** Idle: a pip in its cheek; aims. Walk: rolls and holds its belly. Run: rolls; no longer holds it. Eat: spits; all pips hit the same tin.

**Moment it gains the mutation (30 frames):** Gulp; that was a pip; it looks at us in horror; it looks at its tummy (1-12), rumble; the tummy gets round, rounder, dark green stripes run over it like over a ball; out of its ear comes a vine with a yellow flower (13-18), it knocks on itself: tock, tock; it sounds ripe; in its mouth everything is red, sweet and full of pips (19-30).

**Its powers:** Stink Cloud becomes three hundred pips, rat-a-tat, in a cloud of juice. The enemy is sticky. The wasps know. Crumb Toss and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the fat round bumps, the small round leaf on top and the puddle it sits in, and change the rest as described. The shell is a small round watermelon in the shape of an egg, shiny green with dark zigzag stripes, the bumps are smaller melons that are only just growing out of it. The leaf on top is a dried stalk with a curly vine. The puddle is of red juice with black pips in it. In front a neat triangle has been cut out to test it, and leans next to it; from the red hole comes warm glow lime light, the brightest point, and two lips that are pursed, not for a kiss this time: they are aiming. In the distance stands a row of tins, all of them already hit. A small wasp in a gardener's apron, a straw hat, a watering can, is knocking on the shell and listening with a stethoscope, she takes this very seriously. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* Tock, tock, knocks the wasp. Tock, tock, comes the answer. She knocks: tocketi-tock. Tock, tock. She is moved. Hatch: the melon splits from top to bottom, crrrack, the way it does when it is quite ripe, juice up to the ceiling, and in the half sits the baby like in a boat, with a slice of it in its mouth.

**Baby**
> Redesign the baby frog in image 1. Keep it round, with two ball-shaped eyes on top of its head, a very wide mouth, two round cheek spots, short arms, webbed feet and a stub of a tail, and change the rest as described. Cute and funny. The baby is so round that its feet do not reach the ground. A little melon frog, green with dark stripes, its cream belly has turned red, juicy, with a few pips shining through. The eyes on top sit on it like two grapes. A tiny vine on its head with a yellow flower. It has lain down on its back to rest and now cannot get up again, arms and legs are rowing in the air, and it is slowly beginning to roll down the hill. It is grinning, a melon slice from ear to ear, for it has two big cheeks full of pips. A snail, a mole and a tin can are waiting further down with helmets on. The wasp is flying behind it with an umbrella, against the sun. The lime sparkle on the juice on its lip is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* Pft. The tin falls over. Pft. The mole's helmet: ping. Pft. It thinks. One pip is left. It takes it out of its mouth, digs a small hole next to itself, puts it in, pats it. It pats its own belly: you too, one day.

**Grown**
> Redesign the young frog in image 1. Keep it slim, with very long folded back legs, webbed feet, round fingertips, a very wide mouth and a broad round flat hat worn at an angle, and change the rest as described. Clever and dangerous. Seedless, it said on the label. That was a lie, and there are forty rounds per cheek. A slim frog of green striped rind, hard as a helmet, red juicy muscles shining out at the joints, races along a fence, hat a gigantic melon slice cut across, green rim, red inside, spinning like a discus, its edge as sharp as a saw. The cheeks are blown up, two drums, and out of the pointed lips comes a stream of black pips, smoking, glowing lime at the tip, whole planks fly out of the fence, a tractor has got forty holes in it, in the pattern of a heart. Where a pip hits the ground, a vine shoots up at once, bang, a melon swells up on it, bang, and rolls off after the enemy. The wasp flies next to it with a new belt of pips. The glow in front of its lips is lime, white-hot, the brightest point. Low three-quarter view, dynamic pose, whole body, hat and both back feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* The enemy hides behind a wall. Silence. It leans back, sucks its cheeks in, thinks, licks one finger, holds it in the wind. Pft. One single pip. Up. One can watch it for a long time. Behind the wall somebody says: ow.

**Apex**
> Redesign the great toad in image 1 as the key art of a final boss pet. Keep it readable as the same broad, heavy toad with an enormous mouth, a round belly, a huge throat pouch, two flat leaves behind its eyes and one gigantic opened flower shape on its back, and change the rest as described. Huge and overwhelming. At harvest festival they wanted to weigh it. Now they are weighing the village, on it. A toad as large as a hill has flopped down across the fields, green with dark stripes like forests on it, polished by the sun, and it has a crack across its middle which goes from one side of the horizon to the other: in it, as if in a canyon, the flesh is glowing red, wet, sweet, with black pips as large as houses, waterfalls of juice, children with spoons. The great flower on its back is a wreath of melon slices, opened out like a peacock's tail, and in their centre glows a lime green blossom, ringed by bees, the brightest point. The pouch is swollen and rattles with ten thousand pips. The vines are climbing up the church tower, with melons hanging from the clock. Its mouth is smiling, red, full of juice. On its nose, on a tiny deckchair, sits an old wasp with a straw hat and has a small wooden box on her knees: in it, in cotton wool, lies one single pip. From back then. From the hill. Low camera looking up, three-quarter view, whole body and the flower on its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* She shows it to it. The toad goes cross-eyed. That is where I come from? It opens a claw, very carefully, she lays it in, it shuts it. It looks at the enormous field, looks for the right place, for a long time. Between its feet, there it is warm. Then it fills its cheeks, for the enemy is standing in the flower bed.


### 9.2 Gilded (Taco)
**Somebody did kiss it. Now it is a prince. The prince is still a toad, but look at the shoes.**

**Colours:** crown gold #FFC83A, royal purple #7A32B8, pond green #6FBF3C, ermine white #FFF9EC, ruby #E0264B.

**Everyday moves:** Idle: poses for a coin. Walk: a carpet unrolls before it; it is its tongue. Run: one does not run; one is carried. Eat: with a little fork; the tongue has already finished.

**Moment it gains the mutation (30 frames):** It purses its lips, as always, without hope; and there it comes: a real one, smack (1-12); it opens its eyes very wide; golden dust, trumpets, it is lifted up, it turns, a cloak, buckled shoes, white tights, a crown (13-18), the light goes out; it holds up a mirror; it is green; it is broad; it looks at the shoes: perfect (19-30).

**Its powers:** Stink Cloud becomes a burp behind a lace handkerchief. Golden, with trumpets. The enemy bows down. He has to. Shell Up and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the fat round bumps, the small round leaf on top and the puddle it sits in, and change the rest as described. The shell is a golden ball, smooth and heavy like the one in the fairy tale, pulled into an egg, polished, the bumps are round amethysts in fine settings. The leaf on top is a golden lily pad with a tiny crown on it. The puddle is a round marble well with coins at the bottom. In the middle of the largest amethyst a warm golden light has gone on, the brightest point, and in it two lips, pursed, with a neatly combed moustache of slime above them. A satin cushion, a rose, a sign: PLEASE KISS HERE, with an arrow. A small mouse princess in a dress with a pointed hat stands in front of it, holding up her skirt, with a wet wipe in her other hand, and is reading the small print in the contract with a magnifying glass. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet purple background.

*Animation and VFX:* She has read it. She sighs. She wipes the amethyst clean. Smack. Nothing. She wipes off her mouth. Hatch: ding, ding, ding, all bells, the ball opens up like a jewel case, golden velvet, and in it lies the baby like a brooch, takes her paw and kisses it back. A little too long.

**Baby**
> Redesign the baby frog in image 1. Keep it round, with two ball-shaped eyes on top of its head, a very wide mouth, two round cheek spots, short arms, webbed feet and a stub of a tail, and change the rest as described. Cute and funny. The baby has a crown that has slipped down as far as its mouth, so that it is wearing it like braces. A little round green frog in a purple velvet cloak with an ermine collar, the cloak is four metres long, and it has just hopped from the one end of it to the other, underneath, one can see the bump. Its purple cheek spots are of gold leaf. White tights, one is wrinkled. It is giving out orders to its people: a flower pot, a teapot, a duck; the duck is new. On its outstretched finger sits a ring that is a biscuit. The mouse princess is holding the hem of the cloak and is looking at us: she had imagined it differently, but she is staying. A golden glint on the crown between its teeth is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet purple background.

*Animation and VFX:* It wants to sit down on the throne. The throne is too high. It hops. Bonk. It hops. Bonk. The princess pushes from below. It is up there! It looks down. It is very high up. It wants to come down again.

**Grown**
> Redesign the young frog in image 1. Keep it slim, with very long folded back legs, webbed feet, round fingertips, a very wide mouth and a broad round flat hat worn at an angle, and change the rest as described. Clever and dangerous. He leaves the ball at midnight. Whoever has danced with him is still turning. A slim frog prince leaps from the great staircase, over the heads of all the guests, a purple tailcoat with golden embroidery, white tights, shoes with ruby buckles, a hat of pure gold, broad as a cartwheel, with a white plume; and the rim is cut to a blade. In his right hand he has a rapier, so thin that one sees only the light on it, it is his tongue, rolled up, gilded, hard as steel, thirty metres of it, straight through the chandeliers, the brightest point is its tip with the ruby gleam. Golden bubbles follow him with whole small waltzing couples in them. Behind him a hall full of noble guards who are all bowing, because he has cut through their belts. The mouse princess is playing the violin on the banister. Low three-quarter view, dynamic pose, whole body, hat and both back feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet purple background.

*Animation and VFX:* May I have this dance? asks the prince. The enemy looks round. One, two, three, one, two, three, the prince leads. He is a superb dancer. At three he lets go.

**Apex**
> Redesign the great toad in image 1 as the key art of a final boss pet. Keep it readable as the same broad, heavy toad with an enormous mouth, a round belly, a huge throat pouch, two flat leaves behind its eyes and one gigantic opened flower shape on its back, and change the rest as described. Huge and overwhelming. Once upon a time there was a kiss, and one had really counted on more. A king of toads sits upon a hill of golden balls, as broad as his palace, for he is sitting in it, it looks like a cuff on him: jade green, polished, ruby bumps, an ermine cloak that covers whole provinces, white tights as tall as towers, buckled shoes in which ponds have formed. The great flower on his back is a throne of gold, purple velvet petals like curtains, wide open, and in the middle hangs a chandelier as large as a sun, the brightest point. The throat pouch wears a bow tie. On his head the crown, seven points, on each of them a bell tower. His mouth is smiling from one county to the next. Thousands come every day and purse their lips: since word has got round, everybody would like to be something. He kisses them all. They all stay what they are, and all of them go home with a straighter back. In front of the gigantic lips, on a stool, stands an old mouse with a pointed hat, and is holding a wet wipe. Low camera looking up, three-quarter view, whole body and the flower on its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet purple background.

*Animation and VFX:* Is it true, he asks her quietly, that you were disappointed? She folds the cloth. Only by the shoes, she says. I had wanted some like that myself. He looks at his feet. He claps his hands. The next day there are two very tiny ones there, with ruby buckles. Now he looks down at the enemy, leans forward, shuts his eyes. Everybody gets one.


### 9.3 Toxic (Banana)
**Eau de Toad. The scent of the season. Nine hundred a bottle. They faint in rows for it.**

**Colours:** perfume lime #B8F53A, orchid violet #9A3FE0, crystal lilac #E4C9FF, night black #160E22, atomiser gold #EBC25A.

**Everyday moves:** Idle: sprays itself; coughs, elegantly. Walk: like on a catwalk, turn, look, off. Run: in heels; slowly. Eat: nibbles; one has to think of one's figure; eats the lot.

**Moment it gains the mutation (30 frames):** A tiny glass bottle rolls up, it sniffs at the stopper; its eyes water; it is love (1-12), it puts it on like a dress, crystal up to its neck, a stopper as a hat, a rubber ball with tassels at the back (13-18), pfft, a cloud, violet; a drum beat; it walks out of the cloud in slow motion; in the front row somebody falls off a chair (19-30).

**Its powers:** Stink Cloud becomes: pfft. One dab, behind the enemy's ears. He will still smell of it at his wedding. Slip Kick and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the fat round bumps, the small round leaf on top and the puddle it sits in, and change the rest as described. The shell is a perfume bottle in the shape of an egg, faceted crystal, lilac and violet, half full of glowing lime liquid, the bumps are ground crystal knobs. The leaf on top is a crystal stopper like a flat leaf. The puddle is a spilled drop that has eaten its way through the dressing table, the carpet and the cellar. From a small golden nozzle comes a cloud, violet, in the shape of two lips, lime light in its midst, the brightest point. An elegant label: EAU DE TOAD, in gold, and very small: KEEP AWAY FROM NOSES. Flies in tiny sunglasses are queuing up behind a velvet cord. Before it stands a skunk in a black polo neck, a glass wand in his hand, eyes shut, tears are running down his face, he has worked on this for thirty years: this is it. This is it. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* He adds one more drop, holds his breath. Pfft. All the flies faint, on to each other, at exactly the same time. He makes a note: perfect. Hatch: the stopper shoots off, plopp, through the ceiling, like at a party, the bottle tips over, and in the violet foam the baby sits and holds its cheek out to him: dab, dab?

**Baby**
> Redesign the baby frog in image 1. Keep it round, with two ball-shaped eyes on top of its head, a very wide mouth, two round cheek spots, short arms, webbed feet and a stub of a tail, and change the rest as described. Cute and funny. The baby has got into the bathroom. A little round frog, shimmering lilac like glass, one sees the lime liquid slopping to and fro in its belly when it wobbles, a golden cap on its head and behind it a small rubber ball with a tassel, and if one presses on it, something happens; it has just sat down on it. A violet cloud is standing round it. Lipstick on its lips, on its cheeks, on the mirror, on the cat; false lashes, one is sticking to its belly. Pearls round its neck, three rows, and round its left foot. It looks at us over its shoulder with half shut eyes: well? In front of it, laid out in neat rows, everything that has tried it: a rubber plant, two moths, a policeman. The skunk is kneeling next to it with a feather in his paw and is powdering its nose, deeply moved. The lime shimmer inside its tummy is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* It gets a tickle in its nose. It holds its breath. The skunk ducks. Achoo. Pfft, from behind, at the same moment. Now the wallpaper has fainted too.

**Grown**
> Redesign the young frog in image 1. Keep it slim, with very long folded back legs, webbed feet, round fingertips, a very wide mouth and a broad round flat hat worn at an angle, and change the rest as described. Clever and dangerous. It wears one drop of itself, and that is already too much. The street has been cordoned off. A slim frog of cut crystal strides toward us along a catwalk, every step on spiked heels goes through the glass floor, long legs of facets in which violet lightning breaks, a hat like a huge flat crystal stopper, tilted, a feather boa of heavy purple fog that crawls over the front row like an animal and puts one after the other to sleep. In its hand it is holding an atomiser of gold as others hold a microphone, a tassel swings on it, from the nozzle comes a jet, thin, hissing, perfume lime, the brightest point, and where it hits, stone goes soft. Flashlights freeze in the haze. On its shoulders two flies in evening dress. The skunk stands at the end, in black, arms folded, and nods: just so. Low three-quarter view, dynamic pose, whole body, hat and both back feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* It stops in front of the enemy, one hand on its hip. It looks him up, looks him down. It says nothing. It sprays once, over his shoulder, as if at somebody better. The enemy smells it. His knees. He would like to buy it, he whispers, and tips over.

**Apex**
> Redesign the great toad in image 1 as the key art of a final boss pet. Keep it readable as the same broad, heavy toad with an enormous mouth, a round belly, a huge throat pouch, two flat leaves behind its eyes and one gigantic opened flower shape on its back, and change the rest as described. Huge and overwhelming. From today, the wind has a brand name. A gigantic toad of crystal, facets as large as squares, sits above a city of glass and fashion, violet, lilac, and in its transparent belly there is a sea of shining lime perfume with waves, on them small yachts. Fat purple bumps ground like jewels. The great flower on its back is an orchid, as big as a stadium, spotted, velvet, outrageously expensive, wide open, and from its throat rises a pillar of violet fragrance, glowing lime in the middle, the brightest point, up to the clouds, and there it spreads out: it is raining perfume on three countries. Birds fly backward. Statues pinch their noses. The throat pouch is a gigantic rubber ball of dark silk net with a tassel like a church bell on it. On the lips a kiss mouth in gold. In the front row, on the only chair that is still standing, sits a skunk, silver at the temples, black polo neck, and he holds a very small, quite plain bottle in his paws, no label on it. Low camera looking up, three-quarter view, whole body and the flower on its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* He opens it for the toad. It smells of nothing at all at first. Then: of a puddle. Of mud after rain, in the evening, when one was little and somebody called that it was time for supper. The gigantic eyes get wet. It does not spray that one on anybody. That one it keeps. Then it takes hold of the tassel. The enemy gets the other one.


### 9.4 Ancient (Noodles)
**For seven hundred years it has been sitting at the top of the cathedral, spitting rain on people. It is not evil. It is a gutter.**

**Colours:** cathedral stone #B9B2A0, moss #6E8B4A, rain aqua #46F0DC, lead grey #4A4D55, old copper #5FA68C.

**Everyday moves:** Idle: does not move at all, as long as somebody is looking. Walk: krrk, krrk; stops when we turn round. Run: falls; from very high up. Eat: gargles.

**Moment it gains the mutation (30 frames):** It starts to rain, on it, only on it; it opens its mouth, drinks, it gets heavy, grey (1-12), it does not move any more; it is stone; seven hundred years, a bell, a bell, a bell, moss, a nest (13-18), somebody walks past down below with a new umbrella, without looking up; slowly, with a crunch, one eye turns; and it leans over the edge (19-30).

**Its powers:** Stink Cloud becomes a jet of seven hundred years of rain water out of its mouth. With leaves in it. And a tennis ball. Slurp and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the fat round bumps, the small round leaf on top and the puddle it sits in, and change the rest as described. The shell is grey, weathered cathedral stone in the shape of an egg, carved with leaves and funny faces, the bumps are stone rosettes, one of them is sticking its tongue out. The leaf on top is a flat lead rain-gutter leaf. The puddle is rain, ringing. A crack goes through a stone mouth in front, open wide like a spout, and out of it comes a stream of water, shining aqua, the brightest point, and it falls right over the edge: for the egg stands up there, on the highest ledge of the cathedral, below it small streets, and umbrellas. One can still see an ink-stained piece of paper stuck to it: DUE TO BE REPAIRED 1387. In the mouth, in the dry corner of it, there lives a tiny sparrow, he has a chair in there and a picture on the wall, and he has just opened the shutters. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* The bell strikes. The entire ledge jumps. The sparrow straightens the picture. The egg moves one millimetre nearer to the edge. He feels for a stone, wedges it in, every hour. Hatch: at twelve he has only eleven stones. It falls. He looks after it. A long time. Far below, a splash, in the fountain, and two eyes come up and look up at him: again!

**Baby**
> Redesign the baby frog in image 1. Keep it round, with two ball-shaped eyes on top of its head, a very wide mouth, two round cheek spots, short arms, webbed feet and a stub of a tail, and change the rest as described. Cute and funny. The baby is a stone frog and has only one duty, and it is just doing it very badly: it is to look terrifying. It is squatting on a ledge between two real gargoyles with fangs, small, round, grey, moss on its head like a woolly hat, and is pulling a face, with all its might, both fingers in the corners of its mouth, tongue out, eyes squinting. Pigeons have settled down on it. One of them has laid an egg on it. From its mouth runs a thin trickle of aqua shining water, and falls down on to a bald man, who is holding out a hand and looking up, and there everyone is made of stone. Its little foot is trembling, for it has got to laugh. The sparrow in its mouth corner has a small umbrella up. The aqua trickle on its tongue is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* The man goes on. It giggles, stone dust falls. The gargoyle on the left looks at it, severely. The gargoyle on the right as well. It pulls itself together. Trickle. The man stops. All stone.

**Grown**
> Redesign the young frog in image 1. Keep it slim, with very long folded back legs, webbed feet, round fingertips, a very wide mouth and a broad round flat hat worn at an angle, and change the rest as described. Clever and dangerous. At night the ledges are empty. In the morning they are all back again, with wet feet. A slim frog of grey stone leaps across the abyss between two cathedral towers, against the moon, tiles spraying from its feet, muscles with chisel marks, moss in the cracks, long back legs like flying buttresses. Its hat is a broad round disc of lead, a piece of the roof, it folds down over its eyes. Its mouth is wide open like a dragon's, a stone channel, and out of it comes a jet of water, aqua, thin and hard as a lance, it saws through a bell rope, a weathercock, the corner of the tower. Behind it from every niche, every arch, others are coming loose, winged, horned, grinning, with ivy on them. Lightning stands in the sky, still. The sparrow has tied his chair down. The jet right in its throat, aqua white, is the brightest point. Low three-quarter view, dynamic pose, whole body, hat and both back feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* The enemy looks up at the tower. There sat a toad just now. He looks at the ledge. He counts. He looks behind him. There sits a toad, of stone, very old, moss on it. It must always have been there. A drop falls on his neck.

**Apex**
> Redesign the great toad in image 1 as the key art of a final boss pet. Keep it readable as the same broad, heavy toad with an enormous mouth, a round belly, a huge throat pouch, two flat leaves behind its eyes and one gigantic opened flower shape on its back, and change the rest as described. Huge and overwhelming. They built it for a hundred years, and it is not a cathedral at all, it is an umbrella stand, but nobody dared to say so. A cathedral has stood up. It is a toad: towers for shoulders, buttresses for legs, a roof of lead and copper green, pointed windows, dark, and in the middle, where the great door was, its mouth, as wide as a square, with rows of saints for teeth, all of them holding on to their hats. Moss, ivy, rowan trees in all cracks, a thousand gargoyles sit on it like bumps and are laughing. The great flower on its back is the rose window, stone petals, as large as the sky, turned toward us, lit from inside, aqua, blue, deep, the brightest point, and rain is running off all of it, in thousands of threads, all of the rain of seven hundred years. The pouch is a bell of bronze under its chin, it swings. The town sits down below in the only dry spot: exactly under its belly. In the corner of its mouth a tiny window is lit, a chair, a picture on the wall, and a sparrow, he has put on the kettle. Low camera looking up, three-quarter view, whole body and the flower on its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* The mouth opens to spit, one of the great ones, everything is trembling. The sparrow lifts one wing: just a moment, my tea. It waits, cheeks full, a flood behind its teeth. One can hear him stir. He drinks. He nods. Then he shuts the shutters. The enemy has a new umbrella.


### 9.5 Frozen (Ice Cream)
**It is cold-blooded. It is minus twenty. It is wearing everything it has got.**

**Colours:** frost blue #AEE4FF, midnight blue #14306A, wool red #E23A48, wool mustard #F2B632, snow #FFFFFF.

**Everyday moves:** Idle: its teeth chatter; it has not got any teeth. Walk: cannot get its arms down. Run: rolls; at the bottom it is a snowball. Eat: through three scarves.

**Moment it gains the mutation (30 frames):** A single snowflake lands on its nose; its eyes get big; it goes off like an alarm clock: brrrrr (1-12), it puts on a jumper, one more, one more, a scarf, a cap over the cap, it gets rounder and rounder, now it is a ball of wool with two eyes (13-18), it is still cold; frost grows over the wool; it breathes out, and what comes out is winter (19-30).

**Its powers:** Stink Cloud becomes an ice-cold fog from under fourteen jumpers. They have not been washed since autumn. Frost Jab and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the fat round bumps, the small round leaf on top and the puddle it sits in, and change the rest as described. The shell cannot be seen, for the egg is wearing a jumper, over it another one, over that a cardigan, red, mustard, blue, all with snowflake patterns, on it frost, the bumps are fat bobbles, each on its own string. The leaf on top is a bobble hat, frozen stiff, at an angle. The puddle has frozen into a mirror. Between two buttons, there where the wool is stretched, ice-white light is shining out, the brightest point, and a small, blue nose, with a drop on it, long since an icicle. All round lies snow, silence, stars. An old hot-water bottle with a face, a rubbery, kindly one, in a crocheted cover, is leaning against it and hugging it with her two flaps; steam is rising out of her head. She has already refilled herself twice. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* The egg shivers, all the little bobbles hop. She squeezes a bit closer. It stops shivering. She shivers. It pulls one jumper over her too. Hatch: buttons fly off, ping, ping, ping, cardigan, jumper, jumper, jumper, jumper, one gets quite worried whether there is anything in it at all; right at the bottom, tiny, quite blue: hello. Back in with it, quickly!

**Baby**
> Redesign the baby frog in image 1. Keep it round, with two ball-shaped eyes on top of its head, a very wide mouth, two round cheek spots, short arms, webbed feet and a stub of a tail, and change the rest as described. Cute and funny. The baby is dressed so warmly that it is a ball. Of the frog one sees two gigantic eyes with frost on their lashes, above a scarf that has been wound round nine times, red and mustard yellow, and at the side two mittens on a string that stick out stiffly, because of the jumpers it cannot bend its arms. One webbed foot in a fat sock is showing, the other one has not touched the ground for a while. It would like to scratch its nose. It has been trying for some time. With the mitten it reaches as far as its cheek. With great concentration it is now trying it with its tongue, and the tongue has got as far as the lamp post, a metal one. Oh. The hot-water bottle has already turned round and comes hopping with herself. A little ice flower on its eyelash, glittering cyan-white, is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Mmmh, says the baby to the lamp post. The hot-water bottle leans on the post. She gets paler. The post gets warmer. Plop. It falls over backward, rolls, rolls, rolls. She hops along behind it, half as fat.

**Grown**
> Redesign the young frog in image 1. Keep it slim, with very long folded back legs, webbed feet, round fingertips, a very wide mouth and a broad round flat hat worn at an angle, and change the rest as described. Clever and dangerous. You ought to have put on a scarf. A slim frog shoots down a frozen waterfall, on skis, they are its own feet, long, iced over to blades, crackling cyan. Fourteen jumpers, the ends of the wool have come undone and trail behind it in the storm as long, red and mustard-coloured strips, frozen hard, edges like saws, a scarf thirty metres long lashes round the trees and pulls them out. The hat is a broad round disc of ice, it was a pond. Over the edge of the scarf only its eyes, narrowed, ice blue. With each breath a white cloud bursts out of the wool, and in it needles of frost as long as arms, icy fire inside it, cyan-white, the brightest point. Behind it the whole mountain comes along: an avalanche with a bobble hat. On its back, strapped on tightly like a rocket, the hot-water bottle, steaming, is steering. Low three-quarter view, dynamic pose, whole body, hat and both back feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Zip. It pulls the zip down, by one tooth. It gets ten degrees colder. The enemy's sword sticks to his hand. Zip, one more. His no freezes, falls down, breaks. It looks at him, kindly, takes off its scarf and winds it round him. Round and round and round. Pull.

**Apex**
> Redesign the great toad in image 1 as the key art of a final boss pet. Keep it readable as the same broad, heavy toad with an enormous mouth, a round belly, a huge throat pouch, two flat leaves behind its eyes and one gigantic opened flower shape on its back, and change the rest as described. Huge and overwhelming. It only gets winter because it looks for its other glove. A toad as large as a mountain range sits in the polar night, and it is wearing the mountain range: jumpers of glacier, snow and wool, one over the other like layers of rock, red, blue, mustard, knitted patterns with deer in them, and real deer are walking on it. Buttons like frozen lakes, one is open, people are skating on another one. The great flower on its back is a gigantic snow crystal, six-sided, as large as a cathedral, and in its heart the light burns cyan-white, the brightest point, and draws northern lights as thin as threads across the sky, and two needles of ice, held by the wind, are knitting them into a new one, sleeves already finished. The throat pouch is wearing its own bobble hat. Two gigantic tired eyes over the edge of a scarf that goes three times round the Earth. And there, where it opens at the top, in the very innermost jumper, the first, the smallest one, which has not fitted for a very long time, and which it is still wearing round its neck, sits an old hot-water bottle, patched, no longer quite tight, with a face. Low camera looking up, three-quarter view, whole body and the flower on its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* She is only lukewarm now. She is a bit embarrassed about it. The great toad looks at her. It opens all the buttons, one after another, it takes a night, the storm goes in, everything goes in; and right inside there it is warm after all. There it puts her. It does up the buttons. She sleeps. Now it is cold. It looks round for someone who is still wearing a jacket.


### 9.6 Mecha (Hot Sauce)
**A coffee machine. Please do not speak to it before the first cup. It is on the ninetieth.**

**Colours:** chrome #DDE6EC, espresso #4A2A1A, neon cyan #23E8FF, signal red #FF3A2F, enamel green #3E9E63.

**Everyday moves:** Idle: hisses; drips; looks at the clock. Walk: rattles like a cupboard. Run: under pressure. Eat: grinds it first; loudly; while we are talking.

**Moment it gains the mutation (30 frames):** It is morning; it is not a morning person; one eye is open (1-12), a bean falls into its mouth, crunch; the other eye flies open; valves turn, chrome flaps over it, a pressure gauge on its belly climbs: green, yellow, red (13-18), ffffffffff, steam from both ears; its pupils are the size of pin heads; now it has got time for you; now it has got time for everything, all at once (19-30).

**Its powers:** Stink Cloud becomes a jet of steam, ninety-six degrees, fine-pored. The enemy has a small foam hat, with cocoa on it. Pepper Burst and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the fat round bumps, the small round leaf on top and the puddle it sits in, and change the rest as described. The shell is a round old espresso machine in the shape of an egg, chrome and green enamel, with rivets, the bumps are rotary knobs, gauges, buttons, on one of them it says: NO. The leaf on top is a warming plate with one small cup upside down. The puddle is coffee. The needle on the main gauge trembles in the red, behind the glass burns neon cyan light, the brightest point, and an eye behind it, the pupil tiny, the eyelid twitches. From a pipe comes a drop. It has been hanging there for quite a while. Round it stand forty office workers with empty cups, very quiet, nobody moves. Before it, on a crate, a newt in a barista's apron, with a moustache, is just putting out his finger to the button and has got his other arm in front of his face. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* Click. Nothing. The newt breathes out. GRRRRRRRAAAAAAK. All forty throw themselves on the floor. The drop falls, pling, into a cup. One. Hatch: the needle goes once round, the rivets fly off, tick, tack, tock, a white cloud, and in it, on the milk-frothing nozzle, hangs the baby and has a moustache of foam.

**Baby**
> Redesign the baby frog in image 1. Keep it round, with two ball-shaped eyes on top of its head, a very wide mouth, two round cheek spots, short arms, webbed feet and a stub of a tail, and change the rest as described. Cute and funny. The baby has had one sip. It was not supposed to. A little chrome frog, round as a pot, a handle on its back, a lid on its head that is clattering up and down, steam puffing out from underneath, two huge glass eyes with pin-prick pupils, it is vibrating so quickly that one sees it three times. In the last four seconds it has: sorted the spoons, sorted the cups, painted the door, learned Italian, repaired the clock, built a second clock. It holds out a tiny cup to us with both hands, and of course nothing is left in it. On its belly the gauge is in the red, the glass has already got a crack. The newt stands behind it with a cushion. He knows what is coming now. The cyan of the glowing glass on its belly is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* AndthenandthenandTHEN. It stops. The lid falls shut. The pupils get large, larger. The needle drops. It tips over forward. The newt has the cushion there. Shh. He turns down the light.

**Grown**
> Redesign the young frog in image 1. Keep it slim, with very long folded back legs, webbed feet, round fingertips, a very wide mouth and a broad round flat hat worn at an angle, and change the rest as described. Clever and dangerous. It has not slept since Monday, and it has made a list. A slim frog of chrome pipes, pistons, copper lines, black boilers, shoots along the wall of a skyscraper, long hydraulic back legs that hiss at each jump and knock dents in the concrete, on its head a broad round disc of polished steel, on it cups are standing, not one of them spills. The mouth is a sieve holder, turned shut with a jerk, and on the left and right of it jets of boiling steam cut through the fog like swords. Its throat pouch is a glass boiler, bulging out, in it it is raging, neon cyan, the pressure gauge is on the other side of red, on a figure that has been added in pencil, the brightest point. Behind it the windows are springing open, people are leaning out with cups. On its shoulder the newt, moustache blowing in the wind, calls out orders. Low three-quarter view, dynamic pose, whole body, hat and both back feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* One small one, one large one, one with oat milk, one for him over there. It looks at the enemy. The enemy has put his hand up: a tea, please. All steam stops. The newt takes off his cap. Somewhere a spoon falls.

**Apex**
> Redesign the great toad in image 1 as the key art of a final boss pet. Keep it readable as the same broad, heavy toad with an enormous mouth, a round belly, a huge throat pouch, two flat leaves behind its eyes and one gigantic opened flower shape on its back, and change the rest as described. Huge and overwhelming. The city never sleeps. That is not because of the lights. In the middle of the city by night there sits a machine as high as all of it, chrome, enamel green, copper, in the form of a toad, steaming from a thousand valves, trains run into it on one side full of beans and come out on the other one very much faster. Its back legs are pumping stations, its arms are pouring into two rivers, one black, one with milk. Gauges as large as church clocks down its belly, all in the red, workers in helmets hold their ears. The great flower on its back is a ring of gigantic steel petals, it is the funnel, the grinder, opened to the sky, sparks and cyan-white fire inside, the brightest point, and it is grinding stars, one hears it as far as the sea. The throat pouch is a boiler with a skin of glass, the whole storm of a week swirling in it. Two spotlights for eyes, pin-prick pupils, wide open, for years. On the one, small, wooden stool in front of it sits an old newt with a white moustache, he has pushed his cap back, and in his hands he has a mug, chipped, with something in it that does not steam very much. Low camera looking up, three-quarter view, whole body and the flower on its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* Warm milk, says the newt. With honey. It looks at the mug. It does not know that. It is not on the list. It takes it between two claws. It drinks. One hears a valve close. Then a second one. In the whole city the windows go dark, one after the other. Its lids come down. One hour, says the newt, nobody makes a sound. Then the enemy orders a double one.


### 9.7 Voidtouched (Sushi)
**There is a toad in the toad. In that one there is one too. The smallest one is not a toad.**

**Colours:** doll black #0A0810, lacquer violet #45205F, eye magenta #FF2A93, painted bone #E8DDEB, faded rose #B56A8C.

**Everyday moves:** Idle: something knocks from inside; it knocks back. Walk: tock, tock, each step twice. Run: the outer one stays where it is; the others run. Eat: passes it on inward; at the very end somebody says thank you.

**Moment it gains the mutation (30 frames):** It wants to yawn; it opens its mouth; in its mouth a mouth is yawning (1-12), it shuts it, startled; a fine line runs round its belly, like on a wooden doll; it takes hold of its own head, turns it, squeak, lifts it off (13-18), in it sits a smaller one, it turns its head, lifts it off; in it a smaller one; and in it something is looking up at us, and pulls the lid shut again from inside (19-30).

**Its powers:** Stink Cloud becomes a mouth that opens, and in it a mouth opens, and in it a mouth opens. The last one whispers something. One should not listen. Blade Roll and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the fat round bumps, the small round leaf on top and the puddle it sits in, and change the rest as described. The shell is a wooden nesting doll in the shape of an egg, black and violet lacquer, painted with a friendly toad with an apron and bone-white flowers, the paint is peeling, the bumps are painted, and they still move. The leaf on top is a turned knob. The puddle is spilled ink. Round its middle runs the seam, and there it stands open, only by a finger, hot magenta light is seeping out, the brightest point, and in the crack one sees the next one, the same face, the same apron, and in it the crack stands open as well, and the painted eyes of the second one are looking more to the left than those of the first. Beside it lie five lids, arranged by size. A tiny woodlouse in a caretaker's coat with a drop of glue on a brush is about to stick it shut. It is his third brush. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Squeak, goes the seam, it turns a little. The woodlouse turns it back. Squeak. He sits down on it. Squeak: he goes round with it. Hatch: plop, plop, plop, plop, plop, all lids off, one after the other. The last one is as large as a pea. It is empty. The woodlouse looks into it. Behind him somebody screws himself together.

**Baby**
> Redesign the baby frog in image 1. Keep it round, with two ball-shaped eyes on top of its head, a very wide mouth, two round cheek spots, short arms, webbed feet and a stub of a tail, and change the rest as described. Cute and funny. The baby has a little brother. It is so proud. A round wooden little frog, lacquered black and violet, with painted cheeks, has taken its own upper half off, like a hat, holds it politely in its hand, and out of its lower half, like out of an egg cup, looks a smaller one, just the same, and he is lifting his hat too, and in it one can see an even smaller one, he is waving. Three times the same grin. Three times the same big eyes. But where there ought to be a fourth, right at the bottom, there is only a black, deep hole, and in it are two tiny magenta points, the brightest point, and one very long, thin finger, laid across the edge, tapping. The woodlouse in his caretaker's coat has got out his list and is counting them. He has got one too many each time. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Hats on! The small one, the next one, the next one, clack, clack, clack. The baby gives itself a shake. It rattles. It listens. It shakes itself again. It does not rattle any more. It looks at the woodlouse. The woodlouse looks behind himself.

**Grown**
> Redesign the young frog in image 1. Keep it slim, with very long folded back legs, webbed feet, round fingertips, a very wide mouth and a broad round flat hat worn at an angle, and change the rest as described. Clever and dangerous. The one you have hit was only the packaging. A slim, tall frog of black lacquer crouches on an old bureau, and it has just been cut in two, clean, across its middle, and from the cut there is already jumping the next one, slimmer, more angular, the varnish more scratched, and its jaw has sprung off, and out of its mouth comes the arm of the third, and it has too many joints. The hat is a broad flat lid, painted with bone-white flowers, all of them turned toward us. The painted smiles stay the same with each one, only the eyes are getting more and more real. All around empty halves are lying on the floor, rocking, dozens, and each one casts a shadow, and the shadows are still whole. The seam in its chest is open a crack, magenta, hot, breathing, the brightest point. Low three-quarter view, dynamic pose, whole body, hat and both back feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The enemy strikes: clack, two halves. He strikes again: clack. Again: clack. They are getting smaller, he laughs. The last one is like a thimble. He bends down to it, puts it to his ear, for it is saying something. Turn round, it says. You are standing in the lid.

**Apex**
> Redesign the great toad in image 1 as the key art of a final boss pet. Keep it readable as the same broad, heavy toad with an enormous mouth, a round belly, a huge throat pouch, two flat leaves behind its eyes and one gigantic opened flower shape on its back, and change the rest as described. Huge and overwhelming. Now think for a moment: what if the sky is only the lid. A mighty toad of black violet lacquer stands in the night, as large as the night, painted with bone-white meadows on which small painted people are fleeing, slowly, only when one looks away. It is unscrewed: its upper half hangs high up like a dome, stars stuck on the inside, moon stuck on, and beneath it stands the next one, open too, and in it the next, ring in ring in ring like an amphitheatre into the depths, each with the same kind face and the same apron, and each one's mouth opened a bit wider. The great flower on its back is made of lids, opened up like petals, painted, turning. The pouch is a drum, somebody is beating on it from the inside. And right at the bottom, in the smallest, there where all the lines run to, there is no more wood, there it is hot and magenta, and there an eye is looking up, wide awake, old, the brightest point. It does not look evil. It looks like somebody who has been in there for a very long time. On the outermost rim, tiny, with a brush, sits a woodlouse, grey, in a caretaker's coat, and lets down a very long string. Low camera looking up, three-quarter view, whole body and the flower on its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* On the string there hangs a slip of paper: IS EVERYTHING ALL RIGHT DOWN THERE? It takes three nights to get to the bottom. Three nights until it is up again. It has got very small, very careful writing on it: yes. thank you. nobody has ever asked. it is only a bit draughty. The woodlouse climbs down, with his glue. He leaves one crack open, for the light. All the lids close, very softly, one over the other. The enemy is standing inside.


### 9.8 Cosmic (Pizza)
**It thought they were fireflies. Now the night is a bit darker, and its tummy glows.**

**Colours:** night blue #101642, firefly gold #FFE27A, star white #FFFFFF, comet cyan #58E0FF, galaxy violet #7B4DFF.

**Everyday moves:** Idle: looks up; its tongue comes out a little. Walk: floats a bit; it is full. Run: a shooting star in reverse. Eat: only twinkling things; the rest it keeps for later.

**Moment it gains the mutation (30 frames):** It is a clear night, a small light blinks up there; its pupils follow it (1-12), slap, the tongue goes up, and up, and up, one waits a while, slap, back again; gulp; it goes dark in one spot up there (13-18), and in its tummy a light goes on; mmmh; slap, slap, slap, slap, faster and faster; the sky is empty, and it is glowing like a lampshade (19-30).

**Its powers:** Stink Cloud becomes a burp full of swallowed stars. They are quite dizzy. They are quite cross. Cheese Wall and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the fat round bumps, the small round leaf on top and the puddle it sits in, and change the rest as described. The shell is dark blue and clear as a night sky, a thin skin, and behind it float hundreds of little golden and white stars, one sees them press their noses against it, the bumps are full moons, one of them has a bite missing. The leaf on top is a small cloud. The puddle is a piece of night, black, without a single star reflected in it. From the largest bump, where they are all crowding together, comes star-white light with a cyan edge, the brightest point, and between them two lips, and a tongue which is just being drawn in, with something wriggling on it. Above it the sky is quite empty, only nails are left, on which the stars had hung. Before it, very small, stands the last one: the evening star, with tiny legs and a suitcase. She has come to talk to it. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* She clears her throat. The tongue comes out, slowly, past the left of her, past the right. She takes a step back. It blinks. It thinks she is a biscuit. Hatch: everybody in there takes a run-up, together, bang, a firework, stars everywhere, all of them away home! And down in the dark sits the baby, and has a last one in its cheek, and swallows quickly.

**Baby**
> Redesign the baby frog in image 1. Keep it round, with two ball-shaped eyes on top of its head, a very wide mouth, two round cheek spots, short arms, webbed feet and a stub of a tail, and change the rest as described. Cute and funny. The baby cannot sleep, because its tummy is too bright. A little round frog, night blue, its skin thin as a lantern, and in its belly seven small stars are having a party, one can see their shadows dancing on the wall. It has pulled a blanket over its belly: it shines through. It has a cushion on it: it shines through. Its enormous eyes with galaxies in them, rings under them, it looks at us, its tongue is still hanging out, and right on the tip there sits the evening star with her suitcase, arms crossed, and is telling it off. She is the size of a thimble. It is listening very carefully, its cheeks are red. One tiny foot is already tapping to the music. The warm star-white light in its belly is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Hic. A star comes out, ping, sticks to the ceiling. It is lovely. Hic. Ping. Hic. Ping. Soon it is a real sky up there. Its tummy gets dark. Its eyes fall shut. The evening star shuts her suitcase. She stays till it is asleep.

**Grown**
> Redesign the young frog in image 1. Keep it slim, with very long folded back legs, webbed feet, round fingertips, a very wide mouth and a broad round flat hat worn at an angle, and change the rest as described. Clever and dangerous. It has a tongue as long as the way to the moon, and it has never yet missed. A slim frog, transparent and dark as space, leaps from asteroid to asteroid, long back legs of violet star fog, webbed feet that leave rings in the emptiness. Its hat is the ring of a planet; the planet is still looking for it. Its mouth is wide open, and out of it shoots the tongue, a beam of glowing rose, white hot, straight across the entire picture, wound twice round a sun, and is just tearing it off the sky, one sees the root of it, the brightest point. Constellations are fleeing: the bear is carrying the little bear, the scales are holding on to the archer. In its belly it is raging, blue giants, comets, a black hole, which is very quiet and would like to get out. On its shoulder, tied on tightly with string, the evening star with her suitcase is holding a red flag. Low three-quarter view, dynamic pose, whole body, hat and both back feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* The enemy has a torch. That was not clever. It goes on, for a second. In the dark, far away, two eyes turn round. He switches it off, quickly. Slap.

**Apex**
> Redesign the great toad in image 1 as the key art of a final boss pet. Keep it readable as the same broad, heavy toad with an enormous mouth, a round belly, a huge throat pouch, two flat leaves behind its eyes and one gigantic opened flower shape on its back, and change the rest as described. Huge and overwhelming. In the beginning it was light everywhere. Then it had supper. It is the darkest night that has ever been. Only one thing in it is shining, and it is sitting: a toad, as large as the night, with skin like dark blue glass, and in its belly, there is no other word for it, is everything: galaxies turning one around the other like fish in a bowl, violet, cyan, gold, comets, a hundred billion suns, squeezed up against the wall of its tummy, so bright that the rest of the universe is a shadow on the wall. The great flower on its back is a lily of star fog, six petals, light years long, wide open, white fire in its throat, the brightest point, for there they escape, one by one, as pollen. The pouch swells, a new-born sun in it. It is holding its tummy with both hands, its mouth is shut, its cheeks are full, its eyes are very round. It has overdone it. In front of its nose, all alone in the enormous dark, floats a tiny evening star with a suitcase, and is patting it on the back. Low camera looking up, three-quarter view, whole body and the flower on its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* All right, she says. Slowly. Breathe. Blub. It looks at her. Blub. She puts up a very, very small umbrella. BLUB. They fly past her, all of them, a roaring, golden, back to their nails, and no one is in the right place, and it is more beautiful than before. A tiny one stays, she is hanging on its lip. Can I stay? she asks. Then something lights up, back there, by the enemy: his watch.


### 9.9 Prismatic (Energy Soda)
**It only wanted to croak. But it had eaten the soap.**

**Colours:** bubble white #FFFFFF, red #FF2F48, orange #FF8F1F, yellow #FFE628, green #1FDD6A, blue #2590FF, violet #A636FF.

**Everyday moves:** Idle: a bubble comes out of its nose; it follows it with its eyes. Walk: squeak, slip, squeak. Run: slides; brakes with its lips. Eat: foams.

**Moment it gains the mutation (30 frames):** It finds a pretty pink piece of cake, it smells of roses, gulp (1-12), hm; it chews; it looks at us; foam comes from the corners of its mouth, out of its nose, it is not a cake (13-18), it wants to complain, opens its mouth, and instead of a croak comes a bubble, as large as a house, in all the colours, and it is so beautiful that it forgets what it was going to say (19-30).

**Its powers:** Stink Cloud becomes a storm of soap bubbles. The enemy is in one of them. He is hammering on the wall. One hears nothing. It looks pretty. Sugar Rush and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the fat round bumps, the small round leaf on top and the puddle it sits in, and change the rest as described. The shell is a single thick soap bubble in the shape of an egg, over its skin run red, orange, yellow, green, blue and violet in slow swirls, the bumps are smaller bubbles that are stuck to it. The leaf on top is a flat wooden bath brush. The puddle is of white foam, up to the knees. In its middle floats a round bright light, pure white, the brightest point, and in it the baby's outline, asleep, upside down. A bathroom, tiles, an empty soap dish with small teeth marks. In front of it, one step away, and he is not coming any nearer, stands a small porcupine. He has his spines tied together tightly with a ribbon. On every spine there is a cork. He loves bubbles more than anything in the world. He has never had one for longer than a second. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The bubble drifts closer to him. He stands on tiptoe, holds his breath, makes himself quite thin. It touches his nose. It stays! His eyes. A cork falls down, tock. Hatch: pip. He shuts his eyes. When he opens them, the baby is sitting on his head. It does not burst.

**Baby**
> Redesign the baby frog in image 1. Keep it round, with two ball-shaped eyes on top of its head, a very wide mouth, two round cheek spots, short arms, webbed feet and a stub of a tail, and change the rest as described. Cute and funny. The baby has the hiccups. A little round frog, white and shimmering, with swirls of pure colours, like a drop of oil in a puddle, foam on its head like a wig, eyes streaming a little, since it got in there as well. Each time it hiccups, a bubble comes out, at the front, one from its ear, and one behind, and that last one it is very embarrassed about. The whole bathroom is full: a toothbrush is floating in one, a slipper in one, the bath mat, in one a small, very surprised plumber. In its hand it has the bar of soap, or did have, it has just shot out from between its fingers, and is flying in a high arc, and everybody in the picture is looking after it. The porcupine with his corks is running underneath with a towel. The white star of light on the largest bubble is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Hic: a red one. Hic: a blue one. It has discovered that one can choose! It presses its eyes tightly shut, thinks as hard as it can. Hic. It is in the shape of a heart. It floats across to the porcupine. He takes a step back, shakes his head quickly. It bursts of its own accord. He has not touched it.

**Grown**
> Redesign the young frog in image 1. Keep it slim, with very long folded back legs, webbed feet, round fingertips, a very wide mouth and a broad round flat hat worn at an angle, and change the rest as described. Clever and dangerous. Hard as glass, thin as nothing, and it comes from all sides. A slim frog, sleek and wet, slides on a trail of foam down a banister as long as a street, on its side, one leg in the air, colours running over it like over a puddle after rain: red, orange, yellow, green, blue, violet. Its hat is a gigantic, flat, spinning soap bubble, sharp at the edge like a buzz saw of glass. In front of its pursed lips it is holding a ring, it is a hoop, and through it it is blowing a snake of bubbles, hundreds, drum-tight, and each one that bursts goes off like a pane of glass, a ring of splinters in one pure colour. In some there are already prisoners: a tank, a horse, a fountain, standing still in mid-air. The one that is just forming in front of its mouth, dazzling white with rainbow edges, is the brightest point. On its tail of foam sits the porcupine, eyes shut, blissful. Low three-quarter view, dynamic pose, whole body, hat and both back feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The enemy has drawn his sword: go on, then. One drifts toward him, slowly, trembling, very pretty. He pokes it. Pip. The one behind it has been in it. He pokes. Pip. He is sliding a little. He looks down. He is standing on one.

**Apex**
> Redesign the great toad in image 1 as the key art of a final boss pet. Keep it readable as the same broad, heavy toad with an enormous mouth, a round belly, a huge throat pouch, two flat leaves behind its eyes and one gigantic opened flower shape on its back, and change the rest as described. Huge and overwhelming. The world had been hanging a bit crooked. It had to be taken down and washed. An enormous toad sits in the bathtub, the bathtub is a bay, mountains of white foam pile up along the coast, and over its smooth wet skin, larger than fields, race all pure colours, red, orange, yellow, green, blue, violet, like northern lights in a storm. The great flower on its back is made of soap bubbles, petals as thin as breath, as high as clouds, and in the innermost one a white light, round, blinding, the brightest point, and it is throwing a rainbow over each city. Its pouch is a bubble too, and it is filling half the sky. And in all the bubbles that are rising out of its mouth, gently, into the evening, there are things that have been cleaned: a market square, a school with bells ringing, a herd of cows, astonished, an entire Tuesday. On the edge of the bath sits an old porcupine. The ribbon is grey, most of his corks have been lost, he has moved right to the far end, so that nothing happens, as he always does. Low camera looking up, three-quarter view, whole body and the flower on its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* It has seen him. It has practised this for so long. It does not breathe, not for a whole minute. Then it blows: one, a tiny one, quite thick, with no colour at all. It drifts over to him, down, on to the longest of his spines. And stays there. Turns a little. One second. Two. Ten. He does not move until it is dark. He is smiling the entire time. The enemy says out loud: pip.


### 9.10 Celestial (Dragon Fruit)
**The weather frog. If it climbs up the ladder, the sun shines. Not because it knows. Because it does it.**

**Colours:** morning gold #FFD86B, cloud white #FFFDF5, sky blue #9FD2F8, rain silver #CBD9E6, dawn rose #FFC2CE.

**Everyday moves:** Idle: half way up; cloudy with sunny spells. Walk: carries its ladder under its arm; turns round; bonk, somebody. Run: down; quickly; hail. Eat: sits down on the top rung for it, so that it is nice out.

**Moment it gains the mutation (30 frames):** A small wooden ladder stands there, leaning on nothing; it puts one foot on it, a sunbeam; it takes it off, drizzle; on; off (1-12), it understands; it climbs, rung by rung, it gets light, warm, birds (13-18), at the very top it meets a cloud with a door in it; a cap is put on its head, a list pressed into its hand: Monday sun, Tuesday sun, Wednesday please finally some rain for the lettuce; it salutes; it slips (19-30).

**Its powers:** Stink Cloud becomes a cloud, a small one, of its own, over the enemy. It goes along with him. It will be there at his birthday. Dragon Breath and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the fat round bumps, the small round leaf on top and the puddle it sits in, and change the rest as described. The shell is a round preserving jar in the shape of an egg, shining glass, warm golden light, in it swim small clouds, blue sky below, a tiny sun, the bumps are raised weather signs in the glass: sun, cloud, umbrella, lightning. The leaf on top is a golden lid with air holes. The puddle is a puddle, a rainbow lies in it. In the jar stands a little ladder of light wood, and on its topmost rung there is a warm glow, white-gold, the brightest point, somebody is sitting there with dangling legs, only an outline. In front of it stands a village with umbrellas, wellingtons, sun hats, and everybody is looking up at it, tensely: well? A very small, grey cloud floats next to it, holding its hat in front of it, she would like to apply for a job. She is a bit shy. She drips when she is nervous. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* The outline puts one foot down, one rung lower. All umbrellas open. It takes the foot back. All umbrellas shut. Down. Up. Down. Up. One hears giggling. Hatch: a rung breaks. Sun, rain, snow, hail, sun, everything within one second, the lid flies off, and the baby hangs on the little cloud by one foot. She has got the job.

**Baby**
> Redesign the baby frog in image 1. Keep it round, with two ball-shaped eyes on top of its head, a very wide mouth, two round cheek spots, short arms, webbed feet and a stub of a tail, and change the rest as described. Cute and funny. The baby has its first shift, and it has got as far as rung number two. A small round golden-green frog, white wings no bigger than two leaves, a cap with a sun on it down over its eyes, a drop of dew on its nose, has both arms and both legs wrapped tightly round a ladder of light, and is looking down: it is ten centimetres. It is holding on very, very tightly. Above it the sky is changing with every tremble: on the left it is snowing, on the right there is a rainbow, in the middle hangs a very confused swallow with a suitcase, is it summer now or not? The little grey cloud is underneath it, spread out as broadly as she can, like a jumping sheet. She is raining a little, from excitement. The warm golden light of the next rung above it, which it is reaching for, is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* One hand. The other one. A foot. It is there! Number three! It looks up at us, it is shining, and it is shining everywhere, in the entire country people are taking off their jackets. It waves. That was the hand it was holding on with. A shower, says the radio.

**Grown**
> Redesign the young frog in image 1. Keep it slim, with very long folded back legs, webbed feet, round fingertips, a very wide mouth and a broad round flat hat worn at an angle, and change the rest as described. Clever and dangerous. Yesterday it was sunny. Then somebody did not say good morning. A slim frog of gold and cloud white leaps from rung to rung of a ladder that is falling, straight up through a tower of thunderclouds, long back legs, each push a clap of thunder, wings wide open, short, golden, on its head a broad flat hat of polished brass, the sun disc from a weather house, spinning, throwing burning beams like a lighthouse. With one hand it has torn a lightning bolt out of the cloud like an icicle, in the other it has a rolled-up storm on a string. Half the picture burns in noon light, the other half is black hail, big as eggs, and it is leaping exactly along the dividing line. The bolt in its fist, white-gold, is the brightest point. The little grey cloud, a helmet, a tiny drum, is right beside it, and is trying with all her strength to look dark. Low three-quarter view, dynamic pose, whole body, hat and both back feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* What would you like? it asks the enemy, licks a finger, holds it up. The enemy says: sunny? It looks at its list. It turns over. It turns over again. It shows it to him: today, from now on, only where you are standing, everything. The little cloud goes: boo. A drop falls on his shoe.

**Apex**
> Redesign the great toad in image 1 as the key art of a final boss pet. Keep it readable as the same broad, heavy toad with an enormous mouth, a round belly, a huge throat pouch, two flat leaves behind its eyes and one gigantic opened flower shape on its back, and change the rest as described. Huge and overwhelming. Each morning somebody goes up the stairs up there, a bit heavily, with a hand on his back. The stairs are a ladder of light, from the edge of the sea to the end of the sky, and on it, half in the night yet, half already in gold, climbs a tremendous toad, soft as clouds, cloud-white belly, on its shoulders snow is still lying, on its feet there is fog. Small, wide golden wings, they do not carry it, they only help it to hope. The great flower on its back is the sun. It really is: petals of dawn, rose, gold, white, they are just unfolding, and as they open, over the fields, over the harbours, into every kitchen, comes the light, the brightest point. Its pouch is a full rain cloud, silver, with a rainbow inside. All the weather is hanging on its belt: a coil of wind, a bag of snow, thunder, in a tin. Far below the roosters are taking a breath. On the rung above it, waiting, sits a small, grey, very old cloud with a cap. She has gone ahead every morning, to feel whether the rungs are slippery. Low camera looking up, three-quarter view, whole body and the flower on its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* This morning the foot stops. It is tired. It has never been late. The village is still dark. The little cloud looks down at it. Then she takes it by one finger. Together. One more. And one more. There. It gets light. Nobody down there knows how close it was. Only the lettuce looks up. Good morning, says everybody. The enemy has said nothing. The gigantic toad takes the tin off its belt.


## 10. Build notes
- **Order:** normal Apex, Grown, Baby, Egg first, then mutations. No image, no model: I need your picture of each one before I build it.
- **Rig:** the same `Master_Hopper` as 012. The rig is made once. The bones LeftEar1, LeftEar2, RightEar1 and RightEar2 carry the hat, LeftWing1 and RightWing1 the flower halves. That only changes the skin weights, never a bone or its name.
- **The Baby's empty bones:** ears and wings are in the rig but carry nothing. Leave them there, otherwise the shared clips do not fit.
- **Throat pouch:** a separate smooth ball mesh, attached to JawBone and made larger and smaller by script in three steps. Bones cannot scale, so it must not be part of the body mesh. Before each attack it always goes through all three sizes, at frames 2, 4 and 6; the player learns that.
- **Tongue:** a separate thin mesh, stretched by script between MouthAttachment and its target. Nothing in the rig.
- **Flower on the back:** two halves, one on each wing bone. They swing apart to open. The glowing heart is fixed to SpineBone.
- **Wobble:** no soft body. The belly gets its own weight between HipBone and SpineBone, and HipBone swings 4 frames later. That is enough.
- **Model:** 3D shape from your `_Clean` image, cleaned in Blender to the triangle limits in section 2, painted texture plus a glow map. Shine comes from smooth surfaces and painted highlights, not from real transparency. Mutation pieces count toward the limit.
- **See-through bellies:** Toxic, Cosmic and Prismatic look like glass. Paint the inside on to the belly. If you want real glass: one transparent ball over a painted one, only at the Apex, never several over one another.
- **Opened dolls:** Voidtouched opens only in clips that need it, with a mesh swap. The normal model is closed, with a painted seam.
- **Black mutation:** Voidtouched needs a bright edge on the texture or a `Highlight`, or the shape is lost on a dark arena.
- **Burps and stink:** funny, never disgusting. Round purple clouds, bubbles, a hand before its mouth. No slime on the player's screen for longer than a second.
- **Effect size:** Egg shows the core only, Baby one funny accident, Grown one floor or drawing effect, Apex everything. Lower the particles on phones; at most 12 bubbles at the same time.
- **Bright light:** keep full-screen white under a quarter of a second and never flash quickly several times in a row; it can be dangerous for some players.
- **Timing:** about half a second of wind-up, brightest in the first quarter, quick fade. The largest flash belongs to evolution, gaining a mutation and the ultimate.
- **Not tested yet:** no image, model or animation has been made from this file. The pouch, the tongue and the hat on the ear bones are ideas that have to be built. Only the effects in section 11 are built.

## 11. Built VFX for every interaction
These effects exist: 101 for this creature, plus 40 for its 10 mutations. They are in `assets/vfx/creatures/CreatureVfx.rbxm`, and a picture of each is in [vfx/014_VFX.jpg](vfx/014_VFX.jpg) (mutations: [Mutations_VFX.jpg](../_SHARED/Mutations_VFX.jpg)).
17 are made for this creature alone; change them in `LineRecipes.luau`. Names with ^ are shared by Poison creatures and names with * by all creatures, in this creature's colours and shapes; change them in `Recipes.luau`. Shared foods and combos also play this creature's own twist on top. Then run `lune run BuildCreatureVfx`.
Not done yet: the game does not play them (a separate step), nobody has looked at them in Roblox Studio, and the pictures in `sprites/` need uploading, with their ids in `Sprites.luau`.

**Egg**

| Effect | What the player sees |
|---|---|
| EggAura | its bumps bubble, swamp mist rolls |
| EggWobble | a bump pops: blub |
| EggTouch * | a soft ring and a few bubbles answer the hand |
| EggHatch | the shell melts open and slides away |

**Everyday**

| Effect | What the player sees |
|---|---|
| Idle | a bubble grows, wobbles, pops |
| Walk * | its own print glows and fades under each step, bubbles jump up |
| Run | splat, splat, splat |
| Jump * | a ring stays where it left the ground |
| Land * | dust ring and a small bounce of bubbles |
| Happy | it croaks a bubble as big as itself |
| Bored * | it blows out a few bubbles and watches them |
| EatBite * | bubbles chip off at each bite |

**Growing**

| Effect | What the player sees |
|---|---|
| GainXp * | a few bubbles fly into its chest |
| LevelUp * | its sign opens on the floor, bubbles lift it in a pillar of light |
| EvolveBaby | one croak, one bubble, plop |
| EvolveGrown | a great jump, and rings run over the swamp |
| EvolveApex | the flower on its back opens and breathes out a cloud |
| ApexAura | spores glow in purple mist, lilies turn |
| LearnPower * | bubbles fly into its head and light up |
| GainMutation * | it goes dark, then bursts out in its new colours |
| EmpoweredGlow * | a bright outline of light and slow gold sparks that stay on |
| FavouriteFood * | hearts burst out with its bubbles |
| RefuseFood * | a grey puff; the food bounces off |

**Player and base**

| Effect | What the player sees |
|---|---|
| Petted * | hearts float up |
| Placed * | its sign lights up on the floor under it |
| PickedUp * | a short trail of bubbles from the floor |
| GiveMoney * | coins jump out of it |
| Stolen * | a red alarm ring and sweat drops |
| Saved * | a shield flashes, then hearts |
| Sold * | it turns into light and coins |
| Fused * | light is drawn in, a pause, then a huge flash |

**Swallowing a food**

| Effect | What the player sees |
|---|---|
| FoodBreadCrumb * | golden crumbs hop round its head; it burps a bubble |
| FoodTaco * | a glowing taco shell snaps shut round it and rings; it burps a bubble |
| FoodBanana * | it skids, a yellow streak under its feet; it burps a bubble |
| FoodNoodles * | a noodle whirl winds round it; it burps a bubble |
| FoodIceCream * | brain freeze: ice snaps shut on its head and pops off; it burps a bubble |
| FoodHotSauce * | it turns red and fire shoots from its mouth; it burps a bubble |
| FoodSushi * | two clean cuts cross in the air; it burps a bubble |
| FoodPizza * | melted cheese drips and sets into a golden plate; it burps a bubble |
| FoodEnergySoda * | fizz, lightning, and it shakes into a blur; it burps a bubble |
| FoodDragonFruit * | it burps a curl of pink fire; it burps a bubble |
| FoodLuckyTaco * | four-leaf clovers spin round it; it burps a bubble |

**Finding a combo**

| Effect | What the player sees |
|---|---|
| ComboMix * | the foods circle its head and are crushed together; the swamp boils over with joy |
| ComboStreetFeast * | a night market lights up, plates land in a ring; the swamp boils over with joy |
| ComboSweetSlip * | a frozen banana slide carries it round; the swamp boils over with joy |
| ComboSnackBox * | a box of light bursts open full of snacks; the swamp boils over with joy |
| ComboSpicyTaco * | a burning taco races round it; the swamp boils over with joy |
| ComboFireRoll * | it curls into a black and red wheel of fire; the swamp boils over with joy |
| ComboPartyNight * | coloured spots, notes and confetti on the beat; the swamp boils over with joy |
| ComboTropicalInferno * | a volcano with palms erupts under it; the swamp boils over with joy |

**Own battle powers**

| Effect | What the player sees |
|---|---|
| PowerBasic | a tongue flick: slap |
| PowerFirst ^ | Stink Cloud: a fat bubbling cloud swallows the foe |
| PowerSecond ^ | Toxic Sock: a dripping bundle splats and keeps eating |
| UltimateCharge | it swells, and swells, and swells |
| UltimateStrike | one burp to end them all |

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
| Enter | a lily pad opens in the floor, up it comes |
| Windup * | light gathers in its chest: the cue to dodge |
| Charging * | rising rings and sparks while it charges |
| DashIn * | speed lines and a ring behind it |
| DashAway * | a puff and a line of bubbles where it was |
| DodgeStep * | a quick side streak |
| PerfectDodge * | time seems to stop: a bright ring and a clear flash |
| Counter * | it turns the blow round and throws it back as bubbles |
| Hurt * | a hit star and flying bits |
| StrongHit * | a big gold hit star, cracks in the floor, flying bubbles |
| WeakHit * | a small dull puff |
| Blocked * | a shield plate lights where it was hit |
| Clash * | two lights push against each other, sparks everywhere |
| SwapOut * | it turns into light and shoots up |
| SwapIn * | light falls down and it stands in it |
| KnockedOut | it goes flat like a balloon |
| Win | a swamp choir of bubbles, a flower in the sky |
| Lose * | a small grey rain cloud |

**Status effects**

| Effect | What the player sees |
|---|---|
| StatusBurn * | flames sit on its back, smoke above |
| StatusStun * | bubbles circle its head |
| StatusShield | a thick bubble of slime |
| ShieldBreak * | the shield cracks and falls as bubbles |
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
