# 016 Pebblepup: complete creature file

Common, Earth. A dog made of stone. Throw a stick for it and it brings you back the forest.
Egg: Cobble. Baby: Nubble. Grown: Flintfang. Apex: Bouldercrest.
There is no reference picture of this one in the project folder; the looks here come from docs/DESIGN_BOOK.md. If you have a picture and it differs, the picture wins.

**Contents:** 1 Skeleton, 2 Stages, 3 Everyday animations, 4 Evolution, 5 Powers, 6 Food, combos and status effects, 7 How to make the images, 8 Normal look, 9 Its 10 mutations at all 4 stages, 10 Build notes, 11 Built VFX. The names of all its pictures, models and clips are in [RESOURCES.md](RESOURCES.md).

## 1. Skeleton
**Creature: `Master_Quadruped`, the same locked 18 bones as 001, 003, 005, 006 and 013. No new bones.**

```
RootBone                 whole body: jumps, rolls, shakes
└ HipBone                bottom: wags along with the tail
  ├ SpineBone            chest, stone collar, the back half of the mane
  │ ├ HeadBone           face, ears, the front half of the mane
  │ │ └ JawBone          mouth: carries, chews, pants
  │ ├ LeftFrontLeg  └ LeftFrontFoot
  │ ├ RightFrontLeg └ RightFrontFoot
  │ ├ LeftWing1     └ LeftWing2         not used, it has no wings
  │ └ RightWing1    └ RightWing2        not used
  ├ TailBone                            the tail, its most important part
  ├ LeftBackLeg     └ LeftBackFoot
  └ RightBackLeg    └ RightBackFoot
```

**The ears:** they follow HeadBone, as one solid piece with the head. The wing bones hang on the chest, not on the head, so they cannot carry ears well while the head turns. Leave them still, as with 003, 006 and 013. A little wobble of the ears is done with two separate small meshes and a script.
**The tail is its face, and its cue:** it wags always. When it eats, when it sleeps, when it loses. Only once it does not: just before each attack the tail stands still, straight up, like an exclamation mark. Half a second. Then it attacks. That is the player's cue to dodge: no wagging, run.
**It fetches, its signature joke:** you throw something, it runs off, and brings something back. It is never the same thing, and it is always bigger. You throw a pebble: a rock. You throw a stick: a tree. You throw nothing at all, only pretend: it brings it back anyway. It lays it at your feet, bump, and looks at you: again!
**It is heavy and does not know it:** it believes that it is a lap dog.
**It is made of pieces:** when it shakes itself, one or two stones fly off. They hop back by themselves.
**Egg: `Master_Egg`:** RootBone (floor) and ShellBone (the stone stack). At the hatch the shell is swapped for 6 loose stones moved by script.
**Attachments:** GroundAttachment, ChestAttachment (core and aura), MouthAttachment (also for the thing it is carrying), LeftHandAttachment and RightHandAttachment (front paws). The egg has Ground and Chest only.
**Mutation parts never add bones.** Hats, masks and the front of the mane follow HeadBone, collars, backpacks and barrels SpineBone, back pieces HipBone, shoes the Foot bones, tail pieces TailBone. Floating parts are separate small meshes moved by script.

## 2. Stages
| Stage | Model | Levels | Height | Shape | Character | Triangles |
|---|---|---|---|---|---|---|
| 1 Egg, Cobble | Egg | before hatching | 3 | round sandy stones stacked up to an egg, a bit crooked | wags; one sees it on the topmost stone | under 1,500 |
| 2 Baby, Nubble | Stage1 | 1-4 | 2 | stone puppy, one large round pebble as a head, floppy ears of slate, paws too big | loves everybody, trips over itself | under 4,500 |
| 3 Grown, Flintfang | Stage2 | 5-8 | 3.5 | sturdy hound with a collar of stones, flint teeth, a broad chest | on duty; guards things that nobody wants to steal | under 4,500 |
| 4 Apex, Bouldercrest | Stage3 | 9-10 | 5.5 | a gigantic mastiff, a mane of boulders round its neck, paws like foundations | a mountain that wants to be scratched behind the ear | up to about 10,000 |

Heights are in studs and are my suggestion.
**Normal colours:** sandstone #C98F55, warm sand #F2D9A8, ember orange #FF9A3C, slate #4C4A55, moss dot #7FA653.
**Common rule kept:** the normal look has one simple feature, the stacked stones, and at most two glow spots: the eyes and a warm glow between the stones of the chest. The wild effects belong to the mutations.

## 3. Everyday animations (30 frames per second)
The head goes first, the bottom overtakes it. Whatever it does, the tail is doing it too.

| Clip | Frames | Bones that carry it | Baby | Grown | Apex | Effect |
|---|---|---|---|---|---|---|
| Idle | 60 loop | TailBone, HipBone, head to one side | scratches itself, falls over while doing so | sits very straight, sneaks a look at your pocket | lies on your feet; you are not going anywhere now | a little dust, a wag, a pebble |
| Walk | 30 loop | heavy trot, bottom swings | paws cross each other | nose on the ground, following a trail; it is its own | the ground sinks a little at each step | its own print glows and fades, stones jump up |
| Run | 20 loop | long leaps, ears back | brakes too late, every time | flat gallop, turns, skids round the bend | an avalanche with a tongue | gravel sprays from four paws |
| Happy | 45 loop | the whole body shakes, starting at the nose | runs in circles round you, round itself | front paws down, bottom up: play! | rolls on its back; that was a house | the dust takes the shape of a paw |
| Eat | 50 | 1-12 looks at us: may I?; Jaw 13-38, swallow 39-50 | pushes the bowl through the whole room | gone in one go; looks into the bowl again | eats the bowl | the food's own effect at frame 39 |
| Egg idle | 40 loop | ShellBone sways | | | | stones shift, dust trickles |
| Egg wobble | 24 | ShellBone | | | | a stone falls off and hops back on |
| Egg hatch | 30, `TriggerVFX` at 18 | ShellBone | | | | the stones tumble down, a tail wags in the dust |

**Battle clips (24 frames each):** in each of them the tail stands still and straight up in frames 1-6.

| Clip | Motion | Marker |
|---|---|---|
| Ability_Free | tail still 1-6, headbutt, stone on stone 7-11, shakes its head, a pebble falls out of its ear 12-24 | `TriggerVFX` at 7 |
| Ability_Melee | tail still, crouch 1-7, jumps up at the foe to say hello, he is lying underneath 8-13, licks his face 14-24 | at 8 |
| Ability_Ranged | tail still, digs with both front paws 1-9, throws whatever it has dug up backward between its legs 10-14, turns round: did it arrive? 15-24 | at 10 |
| Ability_AoE | tail still, sits down with all its weight 11, everything jumps up by a metre 12-16, it wags 17-24 | at 11 |

## 4. Evolution
| Change | Animation | Effect |
|---|---|---|
| Egg to Baby (60 frames) | the topmost stone begins to wag 1-12; the whole pile wags along, clack, clack 13-24, falls over 25-29; at 30 a heap of rubble, dust, silence 31-36; one pebble has got eyes; it shakes itself, all the others fall off, sneeze; the sneeze throws it over backward 37-60 | rubble, dust, one sneeze |
| Baby to Grown (75) | somebody throws a stick, off it goes, out of the picture 1-20; comes back with a slightly larger stone, gone again; larger 21-29; swap at 30 behind the largest one, bump; a different dog is looking over it 31-45; one stomp, pillars of stone shoot up all round it 46-58; it lays a paw on the largest one, chest out, wags, the pillar falls over 59-75 | one stomp, stone pillars |
| Grown to Apex (90) | digs; deeper; only its bottom can be seen; then not even that 1-25; quiet; the ground cracks in a star, light in the cracks 26-29; swap at 30 under the earth; a hill rises; it is a head 31-52; boulders come rolling from all sides, uphill, jump on to its neck, clack, clack, clack, a mane 53-72; it has got something in its mouth: the stick, from back then 73-90 | the ground cracks in a star, boulders lock on |

A mutation keeps these moves and swaps in its own material, colours and gain effect.

## 5. Powers
| Power | Stats | Clip | What happens |
|---|---|---|---|
| Bonk (basic) | 30, no cooldown | Ability_Free | a headbutt, stone on stone |
| Rock Toss (element 1) | 110, 9 s | Ability_Ranged | tears a boulder out of the floor and throws it; and then runs after it, to fetch it (`Orb_Comet`) |
| Stone Skin (element 2, level 5) | raises its defence, 13 s | Ability_AoE | slabs come flying and lock on; the last one is on upside down (`Aegis_Halo`) |
| Food and combo powers | from the food | Free, Melee, Ranged or AoE | use its colours #C98F55 and #FF9A3C, or its mutation's |
| Ultimate move | clip only, no power uses it yet | Ability_Ultimate 36f | it digs, faster and faster, the arena trembles 1-14; stops, tail straight up 15-18; pulls out the bone of a mountain, as long as a street, and throws it, over its shoulder 19-26; it lands; the dog has already set off to fetch it 27-36 |

Strong against Fire and Electric. Weak to Nature and Magma. A Rainstorm helps it, Rainbow Night hurts it.

## 6. Food, combos and status effects
It is Common, so it eats the ten Common and Rare foods. **Legendary food is locked for it (your decision, 2026-12-29)**, and with it Genesis, Supernova, Eclipse, Nebula, Singularity and the combos Cosmic Diner, Starfall and Big Bang.

**What it does with each food. The effect fires on the swallow, frame 39 of Eat.** The built effect is the shared food effect, and its tail drums up pebbles; the last column also says what it brings you afterwards as thanks.

| # | Food | Power | Eating animation | Swallow, body and thank-you present |
|---|---|---|---|---|
| 1 | Bread Crumb | Crumb Toss | hoovers it up with its nose, and the carpet | crumbs hop round its head; brings: a baker |
| 2 | Taco | Shell Up | buries it, digs it up, forgot that it was open | a golden taco shell snaps shut round it, the tail looks out, wags; brings: a tortoise, by mistake |
| 3 | Banana | Slip Kick | shakes it, quite sure that it is a rope | slips, all four paws in four directions; brings: the peel, over and over again |
| 4 | Noodles | Slurp | two ends, one noodle, you have got the other end | a noodle whirl, wags so hard that it winds them up on its tail; brings: a scarf |
| 5 | Ice Cream | Frost Jab | one lick, gone, the cone, the hand | brain freeze: sits, blinks one eye after the other; brings: a snowman's nose |
| 6 | Hot Sauce | Pepper Burst | licks its nose, licks its nose, licks its nose | glows red between all its stones, runs to the bowl, the bowl steams; brings: the fire brigade |
| 7 | Sushi | Blade Roll | rolls in it first | two clean cuts, its fringe is out of its eyes, it had never seen us properly; brings: a boat |
| 8 | Pizza | Cheese Wall | was a whole one a moment ago; it does not know anything about it | the cheese sets as a wall between its stones; brings: the box, empty, proudly |
| 9 | Energy Soda | Sugar Rush | the can opens on its tooth, pssst | five times round the house, through the house; brings: four other dogs |
| 10 | Dragon Fruit | Dragon Breath | squeaks when one bites on it! | a pink cone of fire, out of the front, and a surprised tail; brings: a dragon, a small one |

Lucky Taco (from the pack, no power): does not eat it. Carries it round all day, sleeps with it, growls when somebody comes near.

**Combo unlock (45 frames): the foods circle its head 1-14, its eyes follow them, its head goes round, it snaps, got them all at 15, shakes them to and fro like a soft toy, it glows from between its teeth 16-30, lays the glowing ball at your feet, bump, and the effect comes out, stones jumping in time 31-45.**

| Combo | Foods | What it does | Effect |
|---|---|---|---|
| Street Feast | Taco, Noodles | sits next to the grill, very well-behaved, for three hours | a night market lights up, plates land in a ring |
| Sweet Slip | Banana, Ice Cream | goes down with its head out in front, ears flying | a frozen banana slide carries it round |
| Snack Box | Bread Crumb, Taco, Banana | tears it into a thousand pieces, it was not me | a box of light bursts open full of snacks |
| Spicy Taco | Taco, Hot Sauce | chases it like a car; catches it; and now? | a burning taco races round it |
| Fire Roll | Hot Sauce, Sushi | rolls over, on command, on fire | a black and red wheel of fire |
| Party Night | Pizza, Energy Soda | howls along with every song | coloured spots, notes and confetti on the beat |
| Tropical Inferno | Banana, Dragon Fruit | wants to dig a hole; that is how it came about | a volcano with palms erupts under it |

**Status effects (animation of the body, then the effect):**

| Status | Body | Effect |
|---|---|---|
| Burn | drags its bottom across the floor, both front paws pulling | flames on its back, smoke above |
| Stun | sits; the tail wags the wrong way round | stones circle its head |
| Shield | turns round three times and lies down behind it | a dry stone wall stacks itself |
| Heal | a cone round its neck, looks at us reproachfully | plus signs rise in a ring of light |
| Boost | the glow between its stones runs from paw to paw | arrows climb round it and its core burns |
| Cleanse | shakes itself, from the nose to the tail, everything flies off, on to us | a clean ring sweeps out and the flames go out |

## 7. How to make the images
Every prompt is complete: paste one, get one image. Save each picture in `images/` with the name in [RESOURCES.md](RESOURCES.md), for example `016_Stage3_Frozen.png`.
1. **Normal look first (section 8).** These prompts need no reference picture. Start with the Apex, choose the one you love, then attach it as image 1 for the Grown, Baby and Egg and add: "The same creature family as image 1."
2. Fix one thing per message, for example: "Make the paws twice as large. Keep everything else identical."
3. **Few, large, round stones.** If the picture shows hundreds of small ones, write: "Build the body from about twenty large, smooth, rounded stones. Keep everything else identical." Many small stones cost too many triangles.
4. **Then the mutations (section 9).** Attach your finished normal picture of the same stage as image 1. This keeps it the same creature in all ten.
5. When you love one, paste this in the same chat to get the picture I build from. Its name ends in `_Clean`:

> Show exactly this creature again as a model sheet for a 3D artist: front three-quarter view, standing calmly on all four legs, legs apart, tail raised and clearly away from the body, mouth closed and empty. Keep every shape, ornament, colour and surface pattern identical. Show only the solid creature with empty space around it: no other animals, nothing in its mouth, no detached stones or pieces, particles, dust, beams, smoke or floor effects. Even neutral studio light, plain mid-grey background.

(For an egg, replace the pose words with "upright on a plain floor".)

## 8. Normal look

**Egg: Cobble**
> Design a creature egg for a video game, the egg of a dog made of stone. Eight large, smooth, round stones in sandstone and slate, stacked up to an egg, a bit crooked, as on a beach, with gaps between them out of which falls warm orange light, the brightest point. On the very top sits one small round pebble, and it is wagging, one sees it from the curved lines in the dust. Soft moss dots, a paw print in the sand in front of it. Next to it, just as high, stands a tiny lizard on a ladder with a level and a pencil behind his ear: he has built it, he is very proud, and he is just about to lay the last little stone on top, which has already moved to one side for him, in a friendly way. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm orange rim light, dusky slate canyon background.

*Animation and VFX:* He lays it down. Perfect. The pebble wags. Clack, one stone further down shifts. The lizard looks at it. The entire pile wags. He folds up his ladder, quickly, but in good order.

**Baby: Nubble**
> Design a puppy for a video game, a pet that is made of stone. Cute and funny. Chubby, built out of a few round smooth sandstones like a snowman, a big round pebble for a head, two floppy ears of thin slate, one turned inside out, paws like four large cobbles, far too heavy for it. Huge glowing amber eyes, a stone tongue hanging out at the side, a dot of moss on its nose. It is sitting in front of us, so excited that its whole back half is blurred with wagging, and has just laid something at our feet. Somebody had thrown a small ball. What is lying there is a garden gate, with the post, the letter box, and a hedgehog on the post. It is looking up at us: well? Again? The amber light in its eyes is the brightest point. Eye-level three-quarter view, whole creature and its tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm orange rim light, dusky slate canyon background.

*Animation and VFX:* We point at the ball, over there. It looks at our finger. It licks it. It runs off. It comes back with the finger post.

**Grown: Flintfang**
> Design a young hound for a video game, a pet that is made of stone. Clever and dangerous. A sturdy hound of sandstone and dark slate, muscles like stacked boulders, a broad chest, round its neck a thick collar of rough flints, long floppy slate ears flying, two glinting flint fangs that strike sparks. It is just breaking through a wall at full gallop, stones are whirling round it, and between its jaws, across, wider than the hole, it is carrying a whole castle gate, chains, portcullis and a guard included, he is still holding on to his spear and is looking at us. Orange light glows between the stones of its chest, the brightest point. Its tail is up in the air, stiff and straight, it is not wagging. The ground behind it is one long, deep furrow. Low three-quarter view, dynamic pose, whole body, all four paws and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm orange rim light, dusky slate canyon background.

*Animation and VFX:* Bump. It lays down the gate. It sits. It looks at the guard: good? The guard strokes it, very carefully. The tail starts again. Behind them the castle falls down.

**Apex: Bouldercrest**
> Design a great mastiff for a video game, the key art of a final boss pet that is made of stone. Gigantic, faithful and overwhelming. A mastiff as large as a mountain stands with its front paws on two hills, sandstone, slate, layers and veins in it, moss on its back, a pine wood between its shoulders. Round its neck lies an immense mane of round boulders, each as large as a house, locked into one another, and in the gaps glows hot orange light like embers, the brightest point. Its heavy head is a cliff, with folds, soft slate ears as large as sails, honest amber eyes. The ground has split under it in a star. Its tail, a stone pillar, is raised, and clouds are swirling round it from the wagging. In its mouth it is holding something, very gently, so as not to break it: a tiny stick. In front of it, on its paw, stands a lizard with a ladder and a white beard, and stretches out his hand for it. Low camera looking up, three-quarter view, whole body, mane and tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm orange rim light, dusky slate canyon background.

*Animation and VFX:* The lizard takes it. He weighs it in his hand. All the birds go quiet. The entire mountain lies down on its front paws, bottom up. He throws it as far as he can. It is two metres. The Earth shakes.

## 9. Mutations
The creature gets the mutation from its first serving of the food, or from a lucky roll. It keeps the mutation and the power, and the mutation grows with it. Each one has a shared set of moves, colours and a gain moment, and then its own look and its own animation at every stage.

| # | Mutation | Food | Power from that food | Idea |
|---|---|---|---|---|
| 1 | Overgrown | Bread Crumb | Crumb Toss | It was only meant to fetch the stick. It has brought the tree. The tree was not finished with what it was doing. |
| 2 | Gilded | Taco | Shell Up | Best in show. It has had its hair done. Do not laugh. The last one who laughed is the plinth. |
| 3 | Toxic | Banana | Slip Kick | It has rolled in something. It does not want to say in what. It is very happy with it. |
| 4 | Ancient | Noodles | Slurp | Five thousand years ago it buried a bone. It marked the place with big stones, in a circle. It still cannot find it. |
| 5 | Frozen | Ice Cream | Frost Jab | The rescue dog. It finds everybody who has got lost in the snow. Also those who had not got lost. |
| 6 | Mecha | Hot Sauce | Pepper Burst | Security check. Did you pack this sandwich yourself? |
| 7 | Voidtouched | Sushi | Blade Roll | Somebody is taking it for a walk. The lead goes up into the dark. Do not look at who is holding it. |
| 8 | Cosmic | Pizza | Cheese Wall | It howls at the moon every night. Tonight the moon has come down to ask what it wants. |
| 9 | Prismatic | Energy Soda | Sugar Rush | It has been in the paint shop. It is still wet. And now it is going to shake itself. |
| 10 | Celestial | Dragon Fruit | Dragon Breath | Stay, somebody said, a thousand years ago. It stays. Nobody has come back yet to say okay. |

### 9.1 Overgrown (Bread Crumb)
**It was only meant to fetch the stick. It has brought the tree. The tree was not finished with what it was doing.**

**Colours:** oak brown #7A4E2A, leaf green #4FAE3F, glow lime #CBFF3F, acorn gold #D9A441, bark dark #2B1B12.

**Everyday moves:** Idle: scratches itself on itself. Walk: a stick in its mouth, across; does not get through any door. Run: takes the door frame along. Eat: chews on its own tail; it is a stick after all.

**Moment it gains the mutation (30 frames):** A stick lies there; it takes it into its mouth; it pulls; it is stuck in something (1-12), it pulls, it growls, it braces all its paws; the ground bends upward, roots, whole roots, crrrack (13-18), it has got it! There is an oak on it. It will not let go of it now; the bark is already growing over its nose; somebody up in the branches says: excuse me? (19-30).

**Its powers:** Rock Toss becomes an oak. With roots, with a nest. It goes and gets it again afterwards. Crumb Toss and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and that it is stacked from a few large rounded pieces with gaps between them and one small piece on the very top, and change the rest as described. The shell is stacked from round slices of logs and thick chunks of bark, with annual rings like targets, moss in the gaps. The small piece on top is an acorn in its cup, wagging. Out of the gaps glow lime sap light is pouring, the brightest point, and one chewed end of a stick is looking out, and every now and then it is pulled in a bit and then pushed out again. It lies in a hollow between two roots, on last year's leaves. All round it, in rows, sorted by size, stand sticks, there is a sign: MINE. A small squirrel in a waistcoat with a pocket watch has got hold of the end of the stick and is pulling with both feet against the shell. It was part of his staircase. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* He pulls. It gives way! He has got it, a whole metre! He looks proud. Then he notices that he has been pulled in up to his waistcoat. Hatch: a jerk, the slices of wood fly apart, and the baby and the squirrel are sitting in the leaves, each with one end of the stick in his mouth, and neither lets go.

**Baby**
> Redesign the puppy in image 1. Keep it a chubby puppy built from a few large rounded pieces, with a big round head, two floppy ears, huge eyes, paws that are too large and a short raised tail, and change the rest as described. Cute and funny. The baby is a bundle of kindling with a heart. A chubby puppy of round log slices and bark, twigs for whiskers, two floppy ears of big oak leaves, on its bottom a little branch as a tail, a green leaf on it, that whirs when it wags. In its mouth it is holding a stick. The stick is eleven metres long. It wants to come in with it. The door is one metre wide. It has already tried it: straight ahead, bonk; a run-up, bonk; backward, bonk; it has laid its head at an angle and is thinking, one sees the smoke. On both sides of the door the wall has two round dents. The squirrel is standing inside, holding the door open politely, and has been looking at his watch for some time. The lime light of an idea in its left eye is the brightest point. Eye-level three-quarter view, whole creature and its tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* It has got it. It lays the stick down. It goes in. It is so proud. It turns round, takes hold of the stick from inside, pulls: bonk. Now it is a door with a lock.

**Grown**
> Redesign the young hound in image 1. Keep it a sturdy hound on four strong legs, with a broad chest, floppy ears, strong jaws, a thick collar of large pieces and a raised tail, and change the rest as described. Clever and dangerous. Do not say fetch. Whatever you do, do not say fetch. A sturdy hound of oak and bark, muscles like twisted trunks, a collar of thick stumps with roots, burst out of a wood that is no longer there: behind it runs a bare lane, and all of it, the whole avenue of trees, it has crossways in its mouth, forty oaks, roots still full of earth, crowns sweeping the ground, owls, a tree house, a pair of lovers' initials. Splinters like arrows. Between the bark plates of its chest glows lime sap. The acorns in its mane are dropping, and each one that hits the ground explodes up into a sapling, thorny, twisted, grabbing. The squirrel is standing right at the front on its forehead, legs apart, on his little waistcoat a badge, and is pointing at the enemy with a twig. The lime light in its throat behind all the wood is the brightest point. Low three-quarter view, dynamic pose, whole body, all four paws and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* The enemy is holding a stick. He notices it at the same moment as the dog. Quickly he hides it behind his back. The tail stands still. All forty trees fall out of its mouth at once. It has seen something much better.

**Apex**
> Redesign the great mastiff in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic mastiff on four colossal paws, with a massive head, floppy ears, an enormous mane of large pieces round its neck and a raised tail, and change the rest as described. Huge and overwhelming. They have been looking for the forest for three days. Then it came home, wagging. A mastiff as large as a mountain range, of living wood, oak trunks thick as towers for legs, bark like cliffs, leaves, ferns, deer trails on its back. The mane is a real forest, a thousand crowns in the wind, green, golden, lights in it, tree houses, rope ladders, mist, and deep between the trunks shines glow lime, the sap of a thousand years, the brightest point. The ears are two slopes of beech, turning in the breeze. The great head is laid on its paws, a birch wood hangs out of the corner of its mouth, like a toothpick. Its tail is the very oldest oak, and when it wags, it rains acorns over three valleys, and they are all already sprouting. On the tip of its nose, on a small terrace with a banister, sits an old squirrel in a waistcoat, a cup of tea, feet up. A short, much-chewed stick is lying over the fireplace, framed. Low camera looking up, three-quarter view, whole body, mane and tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* Shall we? asks the squirrel. He takes it down from the wall. The mountain range stops breathing. He throws it. It is not a long throw any more. The great head stretches a little and picks it up, very carefully, lays it before him, and pretends to be out of breath. The tail wags. Then it hears the enemy tread on a twig.


### 9.2 Gilded (Taco)
**Best in show. It has had its hair done. Do not laugh. The last one who laughed is the plinth.**

**Colours:** champion gold #FFC637, rosette red #E2294A, powder pink #FFD3DF, marble white #FBF5EA, satin purple #6D35A8.

**Everyday moves:** Idle: stands; chin up; hold it. Walk: at a trot, in a circle, past the judges. Run: only its legs; the hairdo does not move. Eat: with a hair net; little by little.

**Moment it gains the mutation (30 frames):** Snip; a lock falls (1-12), snip, snip, a cloud of powder, a hair dryer, forty golden curlers, it cannot see anything, someone hums; pfft, spray (13-18), the cloud settles: pompoms, golden, round, on its feet, on its tail, on its head a tower; it looks into the mirror; a very long time; it lifts one paw; camera flashes, a red rosette flies on to its chest, by itself (19-30).

**Its powers:** Rock Toss becomes a trophy, solid gold, thrown on the turn, without looking. It has four hundred and twelve of them. Shell Up and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and that it is stacked from a few large rounded pieces with gaps between them and one small piece on the very top, and change the rest as described. The shell is stacked from golden pompoms, round, polished, with fine grooves as if combed, a pink satin bow between each of them. The small piece on top is a golden curler with a wisp in it. The gaps give off a warm golden light like a dressing table with bulbs, the brightest point, and an eye with very long lashes is looking out sideways, to see whether we are looking. It stands on a turntable of white marble with a red rosette: 1ST PLACE, although nothing has taken place yet. A curtain, a mirror, a wall full of brushes. On the edge of a powder box stands a flea in a pink smock, a very elegant flea, moustache twirled, holding scissors as large as himself. He has taken the topmost curl between two fingers. It is a hair too long. A hair. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet purple background.

*Animation and VFX:* Snip. He leans back. He tilts his head. He walks round it. He begins to cry, it is that beautiful. Hatch: it sneezes from the powder, all the pompoms fly off in all directions, plop, plop, plop, and in the middle stands the baby, smooth and golden, with one single curl. The flea looks at the curl. Good, he says. We begin again.

**Baby**
> Redesign the puppy in image 1. Keep it a chubby puppy built from a few large rounded pieces, with a big round head, two floppy ears, huge eyes, paws that are too large and a short raised tail, and change the rest as described. Cute and funny. The baby has to stand still, and that is the hardest thing in the world. A chubby golden puppy, on each paw a round pompom, on the tail a round pompom, on its head a tower of golden curls with a bow, powdered pink, it looks like four lampshades and a cake. It is standing on a little box in front of three very serious judges, chin up, chest out, and it is trembling all over, for beside the box lies a ball. A red one. It is looking straight ahead. Only the eyes have gone all the way over to the left. The pompom on its tail has begun, all on its own, to twitch. The flea in his smock is hanging on it with all his strength. On its chest the first ribbon is already pinned, crooked: TOOK PART. The golden light on its bow is the brightest point. Eye-level three-quarter view, whole creature and its tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet purple background.

*Animation and VFX:* One judge writes something down. The pencil falls. It rolls. It rolls against the ball. The ball rolls. The baby closes its eyes. One more second. All three judges look at each other. The first one kneels down. Go on, he says, get it.

**Grown**
> Redesign the young hound in image 1. Keep it a sturdy hound on four strong legs, with a broad chest, floppy ears, strong jaws, a thick collar of large pieces and a raised tail, and change the rest as described. Clever and dangerous. It never sweats. It is only polished more. A sturdy hound of gold and white marble storms along a red carpet, head high, trimmed into perfect round shapes, and each of the pompoms on its paws is a mace, with gold ridges, that breaks up the floor, on the tail swings the fourth one, as large as a wrecking ball, on a neck like a swan's. The collar is of trophies, handles, lids, clanging. The tower of curls has a gleam as hard as a helmet; an axe has just broken on it. The satin purple ribbons are streaming behind it with razor-sharp edges, one has cut a pillar in half, at an angle, elegantly. Flashlights freeze in the air. Behind it a second place, a third place, both of them lie there with bows on. The flea rides on its brow in a pink smock, comb between his teeth, and is spraying. The golden gleam on its teeth, a star, is the brightest point. Low three-quarter view, dynamic pose, whole body, all four paws and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet purple background.

*Animation and VFX:* It stops before the enemy. It turns slowly on the spot. Left side. Right side. It lifts its lip: teeth. Its tail stands still. The enemy, for reasons he cannot explain, holds up a card: 9. Nine? the flea asks quietly.

**Apex**
> Redesign the great mastiff in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic mastiff on four colossal paws, with a massive head, floppy ears, an enormous mane of large pieces round its neck and a raised tail, and change the rest as described. Huge and overwhelming. There is no second place any more. They have given up having one. A mastiff of gold, as large as a palace, and it is one: domes instead of pompoms, on its paws, on its back, on its tail, golden, ribbed, with flags on their tops, windows, balconies on which people wave; round the neck the mane, a mighty baroque tower of curls, volutes and shells, as high as the clouds, pink powder drifts from it like snow in the evening light. The rosette on its chest is as large as a square, red silk, in its middle a golden medal like a sun, the brightest point. Its marble head is raised, noble, eyes half shut, a hundred spotlights cross. Around it, up to the horizon, trophies, stacked up into mountains. It stands on a podium, all three steps, it needs them. Between its front paws, tiny, on the red carpet, lies a red ball, quite scuffed, with a tooth mark. And next to it, on a powder box, stands an old flea with a grey moustache and a pair of scissors that he has not opened for a long time. Low camera looking up, three-quarter view, whole body, mane and tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet purple background.

*Animation and VFX:* It is looking straight ahead. Only the eyes. The flea has seen it. He has always seen it. He sighs, puts down the scissors, pulls out the pin, and the entire hairdo, forty years of work, comes down like a golden waterfall: ears, dog, tongue. Run, he says. The trophies fly in all directions. The red ball rolls and rolls, until it bumps against the enemy's foot.


### 9.3 Toxic (Banana)
**It has rolled in something. It does not want to say in what. It is very happy with it.**

**Colours:** stink lime #B2F01E, bin violet #7C35C9, sludge #5A6B2A, fish silver #C6D4C8, midnight mud #17131C.

**Everyday moves:** Idle: smells at itself; closes its eyes; mmmh. Walk: is met with open windows; they shut. Run: comes for a cuddle. Eat: finds it under the bush; you had better not ask.

**Moment it gains the mutation (30 frames):** It smells something; its nose twitches; it follows it, on tiptoe; there; oh; there it lies (1-12), it puts its shoulder down first, quite slowly, then the neck, the back, all four paws in the air, it wriggles, with relish, squelch (13-18), it stands up, lime green, dripping, a fish skeleton behind its ear like a flower, a cloud with a face round it; it looks at us, beaming: guess what I have got! (19-30).

**Its powers:** Rock Toss becomes a bag of rubbish. Violet, tied up. It ticks. In the end it is only a very old lunch box, and that is worse. Slip Kick and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and that it is stacked from a few large rounded pieces with gaps between them and one small piece on the very top, and change the rest as described. The shell is stacked from violet rubbish bags, shiny, bulging, tied at the top, with something moving in them. The small piece on top is an apple core, wagging. In the gaps it bubbles lime green, warm light, the brightest point, and thick lazy clouds come out of it, in the form of small hearts. A fish skeleton, a sock, an empty tin, a crown of potato peel, all arranged with a lot of love. On the lamp post beside it hangs a notice: WAS NOT ME. All round it the flowers have turned to face the wall. Before it stands a bar of soap, small, pink, with very thin arms and rolled-up sleeves, a scrubbing brush on her shoulder, a shower cap on. She is looking up at it. She is very small. She has got smaller since this morning. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* The soap takes a step forward. The egg burps. She takes three back. She ties a second shower cap over the first one. Hatch: the bag that was at the bottom bursts first, everything slides, a flood of lime, and on it, on a tray, surfs the baby, straight into her arms. She gets another centimetre smaller.

**Baby**
> Redesign the puppy in image 1. Keep it a chubby puppy built from a few large rounded pieces, with a big round head, two floppy ears, huge eyes, paws that are too large and a short raised tail, and change the rest as described. Cute and funny. The baby has found a perfume that suits it. A chubby puppy, from the head to the tail in shining lime slime with violet stains, a banana skin between its ears like a parting, a fish skeleton for a collar, two flies are kissing over its head. It is sitting in front of a shiny white bathtub, and has made itself heavy: all four paws are braced against the edge, ears flat, eyes gigantic, wet, the saddest eyes that there have ever been, one single tear, a clean one, leaves a track. Behind it the pink soap is pushing with all her might with her shoulder against its bottom, her feet slipping. A trail runs through the whole house: across the white sofa, over the bed, through the cake, round the bride. The lime gleam on the drop on its nose is the brightest point. Eye-level three-quarter view, whole creature and its tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* It gives in. It lets one paw into the water. The water gets out.

**Grown**
> Redesign the young hound in image 1. Keep it a sturdy hound on four strong legs, with a broad chest, floppy ears, strong jaws, a thick collar of large pieces and a raised tail, and change the rest as described. Clever and dangerous. It wants to give you a hug, and the wind is behind it. A sturdy hound rises from a landfill, dripping, black mud and stink lime, plates of old iron, tyres, a fridge door on its flanks, glued on by slime, a collar of burst bin bags. Its paws leave holes from which it smokes. The cloud over it is violet, thick, as high as a house, has got shoulders, has got a face, and grins, it is the dog's own smell, it walks beside it like a big brother. Birds come down, pack their suitcases, and move away. Its tail is stiff in the air, and from it a long thread of lime is whirling, hissing where it hits. Behind it, on a skateboard, armed with two brushes, foam at the ready, in full gear, the soap, thinner now, with a look of steel. The boiling lime light behind its teeth is the brightest point. Low three-quarter view, dynamic pose, whole body, all four paws and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* The enemy holds his breath. It sits down in front of him. It has got time. It puts a wet paw on his knee. Then the second one. The enemy goes blue, purple, breathes in. The entire arena sees how his moustache curls up.

**Apex**
> Redesign the great mastiff in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic mastiff on four colossal paws, with a massive head, floppy ears, an enormous mane of large pieces round its neck and a raised tail, and change the rest as described. Huge and overwhelming. The wind has been asked to blow elsewhere. The wind has moved. A mastiff rises over a city at whose gates all the signs have been turned round, as large as the rubbish mountain it had been, bin bags by the million, violet, glistening like fish scales, shipwrecks, sofas, rusty trains, everything held together by stink lime that is running over it in slow rivers. The mane is a storm of vapours, violet, lime, in it swim fish skeletons and umbrellas, and it glows from inside, seething, the brightest point. Its great kind eyes look out from under a hood of banana skins. The flies round it have an airport. Its tongue hangs out, it is so glad to see us all, and all along the horizon the shutters are closing like a wave. In front of its paw stands, on the edge of a drinking bowl as big as a lake, the soap. There is not much of her left. She is as thin as a leaf, one can see the evening through her. She has tied her shower cap on tightly. Low camera looking up, three-quarter view, whole body, mane and tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* Come on then, she says. One last time. The mountain looks at her. It looks at the lake. It is so afraid of water. It gets in. All the way, on its own, in order that she does not have to rub. The lake foams, up to the stars. A white, fluffy, entirely unknown dog climbs out. On its nose, in a small dish, lies a new, big, pink piece of soap. And then it discovers the enemy. He smells wonderful.


### 9.4 Ancient (Noodles)
**Five thousand years ago it buried a bone. It marked the place with big stones, in a circle. It still cannot find it.**

**Colours:** megalith grey #A9A08C, lichen #A7B35A, rune aqua #46F3DA, turf #4E6B35, old bone #F0E4C6.

**Everyday moves:** Idle: sniffs at a stone; no. Walk: nose down; it was here; it was here. Run: it has remembered; it has not. Eat: buries half; sets up a stone; for later.

**Moment it gains the mutation (30 frames):** It has a bone; the best one it has ever had; it looks left, it looks right (1-12), digs, puts it in, pats down the earth; so that it can find it again, it fetches a large stone; and a second one, to be on the safe side; thirty; one across the top (13-18), the sun rises exactly in between; moss; druids; tourists; it is five thousand years later; it is standing in the middle: now where (19-30).

**Its powers:** Rock Toss becomes a megalith, forty tons, from very far away. It lands upright. The sun rises behind it, precisely. Slurp and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and that it is stacked from a few large rounded pieces with gaps between them and one small piece on the very top, and change the rest as described. The shell is stacked from huge, weathered standing stones, grey with yellow lichen, leaning on one another, one lies across the top as a lintel. The small piece on top is a pebble with a rune on it, wagging. Aqua light falls out of the gaps, in straight beams, as though the sun were rising in there, the brightest point, and one sees an eye that is looking along the beam on to the ground: there? The beams have drawn a pattern in the turf, with small crosses, DUG ALREADY, DUG ALREADY. Fog, dawn, cold dew. Before it stands a shrew in a long white robe with an oak-leaf wreath and a stick as a staff, raising both arms, the way his father did it and his father before him. He has no idea what for either. He does it very solemnly. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* The sun comes. The beam falls through the gap, exactly on to a stone in the grass. The shrew bows. The egg holds its breath. A mole looks out from there: no. Hatch: the lintel falls, the stones go over, one after the other, all the way round, like dominoes; the last one hits the first one; and in the middle the baby is digging already.

**Baby**
> Redesign the puppy in image 1. Keep it a chubby puppy built from a few large rounded pieces, with a big round head, two floppy ears, huge eyes, paws that are too large and a short raised tail, and change the rest as described. Cute and funny. The baby has a plan, and it is on parchment, and it has eaten part of it. A chubby puppy of round grey field stones, lichen on its nose, grass between its toes, floppy slate ears with a spiral carved on each, its eyes aqua, clever, for one moment. It is standing up to its tummy in a hole. Round it are more holes, a hundred, a thousand, as far as the hills, and beside each there is a neat heap and a small stone set up on it. It has found something! It is holding it up, trembling all over with happiness: it is a golden crown of a king, with jewels. It is so disappointed. Behind it, on a rubbish heap, lie the others: a sword in a stone, a chariot, a treasure chest, a round table. The shrew in his robe holds the lantern for it and has written on a list: NOT BONE. The aqua gleam from its next hole is the brightest point. Eye-level three-quarter view, whole creature and its tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* It throws the crown over its shoulder. The crown lands on the shrew. He grows ten centimetres. The baby has only just seen: he is standing on something soft. It looks at his feet. He moves to one side. Slowly.

**Grown**
> Redesign the young hound in image 1. Keep it a sturdy hound on four strong legs, with a broad chest, floppy ears, strong jaws, a thick collar of large pieces and a raised tail, and change the rest as described. Clever and dangerous. Whoever moves one of the stones, it will know. It has got a system. A sturdy hound of megaliths, the blocks grey, rough, rune lines cut in them glowing aqua, shoots between the pillars of a stone circle at night, turf flying, fog tearing, the collar is a ring of standing stones, with lintels, turning like a crown wheel. Wherever a paw lands, a menhir shoots up out of the ground, bang, bang, bang, in a straight line toward the enemy. The jaws are wide open, teeth like small standing stones, moss, between them a beam of aqua light, straight as the first ray of midsummer morning, burning a line into the hills. Its eyes are fixed on something behind the enemy. White hooded figures the size of mice are running about with torches, singing out of tune, holding on to their hoods. The beam at its origin, aqua white, is the brightest point. Low three-quarter view, dynamic pose, whole body, all four paws and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* It stops. It sniffs. It walks round the enemy once. It looks at the ground where he is standing. It looks at him. It looks at the ground. It starts to dig. In a circle. Round him. The enemy is getting lower.

**Apex**
> Redesign the great mastiff in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic mastiff on four colossal paws, with a massive head, floppy ears, an enormous mane of large pieces round its neck and a raised tail, and change the rest as described. Huge and overwhelming. The hills there are not hills. Those are the places where it has already looked. In the first light of the longest day there stands a mastiff, older than the languages, of moor, turf and mighty blocks, lichen like gold on its shoulders, sheep are grazing on its back, a lane leads over it with a small church. The mane is the greatest of all stone circles, three rings one within another, gigantic, lintels like bridges, ravens on them, and exactly in the gap, behind its head, the sun is rising, aqua and white, through all the gates at once, the brightest point. Its paws lie in two valleys that they have scraped out themselves. The runes along its flank tell the story, five thousand years long, and it always says the same thing: NOT HERE EITHER. The enormous eyes look down, tired, clouded, very patient. In front of its nose, on the smallest and crookedest of all the stones, one that nobody has ever paid any attention to, stands a shrew, old as they come, in a robe that is darned, with his staff, and he is knocking with it on the stone, and is listening. It sounds hollow. Low camera looking up, three-quarter view, whole body, mane and tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* He steps down. The great nose comes, pushes, quite gently. The stone tips over. There it is. It has got quite small. It is only a small bone. It had been a small dog, back then. It lies down round it, with the whole landscape, and shuts its eyes. The shrew cancels tomorrow's sunrise ceremony. Then it lifts one eyelid: the enemy has got a spade with him.


### 9.5 Frozen (Ice Cream)
**The rescue dog. It finds everybody who has got lost in the snow. Also those who had not got lost.**

**Colours:** glacier blue #9EDCFF, night blue #153170, rescue red #E8323C, snow #FFFFFF, cocoa #8A4B2A.

**Everyday moves:** Idle: listens; somebody sneezed, three valleys away. Walk: through snow up to its chin. Run: it is an avalanche, only friendly. Eat: only once everybody else has had something.

**Moment it gains the mutation (30 frames):** It snows; more and more; only its nose looks out, then not even that (1-12), silence; a small bell; it breaks through the crust, white with frost, ice in its beard, as large as a sledge (13-18), a red blanket with a cross unrolls over its back, a little barrel clicks on to its collar; it opens the tap: cocoa, with marshmallows; it looks round, very seriously: who needs help? (19-30).

**Its powers:** Rock Toss becomes a snowball as large as a hut. There is somebody in it. He had been skiing. Frost Jab and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and that it is stacked from a few large rounded pieces with gaps between them and one small piece on the very top, and change the rest as described. The shell is stacked from round snowballs and blocks of blue ice, like a snowman who is an egg, thickly iced over. The small piece on top is a red woolly bobble, wagging. Out of the gaps comes warm light like out of a mountain hut, ice white and cyan at the edge, the brightest point, and steam that smells of cocoa. A small barrel hangs on it on a leather strap. All round lies deep snow, night, mountains; a signpost with five arms, all of them pointing at the egg. In front of it, on a deckchair in the snow, lies a marmot with sunglasses, a book, a small table, a drink with a paper umbrella. He is on holiday. He has booked this. He is not lost. He looks over the edge of his glasses, since the egg has just turned toward him. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* The marmot turns over a page. The egg moves nearer. He moves his deckchair. It moves nearer. I am very well, thank you, says the marmot. Hatch: crack, the snowballs fall apart, a wet nose, a red blanket falls over him, he is lifted up, he is saved. The book lies in the snow.

**Baby**
> Redesign the puppy in image 1. Keep it a chubby puppy built from a few large rounded pieces, with a big round head, two floppy ears, huge eyes, paws that are too large and a short raised tail, and change the rest as described. Cute and funny. The baby has saved somebody! A chubby puppy of round snowballs, icy blue in the shadows, floppy ears with fringes of icicles, a much too large red neckerchief with a white paw on it, on its collar a tiny barrel that knocks against its knees. It has dug in the snow with all its strength, until only its wagging bottom was looking out, and has pulled, and has pulled out: a snowman. It is so happy to have found him! It has wrapped him in a blanket, it has put a hot-water bottle on his tummy, it is just giving him hot cocoa, with a spoon, and he has already got a good deal shorter and is looking at us with his two bits of coal. Next to it the marmot is sitting under eleven blankets, his sunglasses misted over, thermometer in his mouth. He has given up. The steaming cup, warm and white against the cyan ice, is the brightest point. Eye-level three-quarter view, whole creature and its tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* There is only a puddle left with a carrot in it. It looks at the puddle. It looks at the spoon. It digs very quickly. It pulls out the next one. This time it blows on it first, till it is cold.

**Grown**
> Redesign the young hound in image 1. Keep it a sturdy hound on four strong legs, with a broad chest, floppy ears, strong jaws, a thick collar of large pieces and a raised tail, and change the rest as described. Clever and dangerous. You can run from an avalanche. But not from one that has picked up your scent. A sturdy hound of blue glacier ice and packed snow shoots down a mountainside, and the mountainside comes too: a white wall, a hundred metres high, with fir trees, huts, a cable car, and it is running right in front, its paws have snowshoes of ice blades, its collar is of frozen boulders with a red strap, on it the barrel, iced over, steaming. The red blanket flies behind it like a cape. Its breath is a jet of cyan frost that builds a bridge over a gorge while it is running. One huge paw is already stretched out toward the enemy, and it is looking so worried, so warm, there is no escape from that look. Two headlamps of light in its eyes cut through the storm, white, the brightest point. The marmot, wrapped up like a parcel, is lashed to its back, his little umbrella up. Low three-quarter view, dynamic pose, whole body, all four paws and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* I do not need any help! shouts the enemy, and runs. He is in shock, says its look. It gets quicker. I am completely all right! It throws itself on to him, all of it, the mountain as well. It is very quiet. A muffled voice: now I do.

**Apex**
> Redesign the great mastiff in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic mastiff on four colossal paws, with a massive head, floppy ears, an enormous mane of large pieces round its neck and a raised tail, and change the rest as described. Huge and overwhelming. If you are so tired that you only want to sit down for a moment in the snow, look up. It has already set off. A mastiff as large as the mountains stands in the blizzard, and it is so quiet in its lee that the flakes come straight down. Glacier blue, snow as deep as forests on its back, ice falls as hair hanging down to the valley. The mane is of blocks of ice as large as cathedrals, in each a small lamp is burning, and they are huts, hundreds, with smoke, there everybody is sleeping whom it has found. On its neck, on a red leather strap as wide as a pass road, hangs the barrel, as large as a station, and from its tap a warm, steaming, cocoa-brown waterfall is running down into the dark valley. Its eyes are two lighthouses, white with a cyan edge, their beams travel slowly over the whole winter, the brightest point. Its great paw has shut itself round something, like a cave. In it, by a tiny fire, sits an old marmot in his sunglasses with a book. He is not reading. He is looking at the cold nose which has been leaning on the entrance for so long. Low camera looking up, three-quarter view, whole body, mane and tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* The marmot puts the book down. Tell me, he says, who comes when it is you that is cold? It does not understand the question. It thinks about it all night. The marmot takes his deckchair blanket, it is not a big one, climbs up, and lays it across the very tip of the nose. The lighthouses go out for a moment. All of the people come out of the huts with their blankets. By the morning it is warm. Then it hears someone sneeze: the enemy.


### 9.6 Mecha (Hot Sauce)
**Security check. Did you pack this sandwich yourself?**

**Colours:** scanner cyan #2BE7FF, gate grey #4A5563, alarm red #FF3340, tray white #EEF3F6, belt black #14171C.

**Everyday moves:** Idle: sits; stares at your bag. Walk: next, please; next, please. Run: somebody has a water bottle. Eat: confiscated.

**Moment it gains the mutation (30 frames):** It sniffs at our pocket, only a bit; its nose starts to beep; beep; beep (1-12), a cyan ring runs through it from the nose to the tail, one sees its skeleton, and in the skeleton a sausage (13-18), belts roll out, gates, arms with gloves, a cap with a badge; its nose is now a sensor with forty programmes; it goes red; it looks at us; it knows about the biscuit (19-30).

**Its powers:** Rock Toss becomes a suitcase. Unattended. Twenty-three kilos over the limit. The enemy has to pay extra. Pepper Burst and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and that it is stacked from a few large rounded pieces with gaps between them and one small piece on the very top, and change the rest as described. The shell is stacked from hard-shell suitcases, grey, black, white, buckled up with straps, stickers from everywhere, bulging. The small piece on top is a luggage tag, wagging. A scanner line, cyan, travels from below to above through all of the gaps, the brightest point, and lets one see for a moment what is inside: a skeleton, a small one, a round one, sitting, tail like a spring, and in its mouth a sausage. The egg stands on a conveyor belt just in front of the curtain of rubber strips. A gate, a red lamp, a sign with things that are not allowed, all of them edible. In front of it, in the queue, with a tiny suitcase and a hat pulled down low over his face, stands a cheese sandwich. He is sweating. He has a passport on which it says: BOOK. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* The belt goes on by one place. Beep. The sandwich looks straight ahead. The egg turns round to him. Beep. He whistles. A slice of cucumber falls out of his trouser leg. Hatch: red light, sirens, all the suitcases spring open at the same time, shirts, shirts, shirts, and out of the last one the baby is looking, nose on, with a rubber stamp, and says: and what have we here?

**Baby**
> Redesign the puppy in image 1. Keep it a chubby puppy built from a few large rounded pieces, with a big round head, two floppy ears, huge eyes, paws that are too large and a short raised tail, and change the rest as described. Cute and funny. The baby is taking it very seriously. A chubby little robot puppy, tray white and grey, its floppy ears are two small signal paddles, eyes round and cyan, a cap that is only held up by its nose, and the nose is a large shiny red button that glows. It has stopped a grandma. It has got her bag on its lap, half its body is in it, the wagging bottom looks out. In a neat row lie next to it, each in its own tray: a cough sweet, licked, a knitting needle, a photo of a grandson, a second grandma, a tin of biscuits, open, empty, now it is just saying with its mouth full that everything is in order. Crumbs, all over the uniform. Behind it the cheese sandwich with his hat slips by on tiptoe, hugging the wall. The glowing red nose with a white gleam in it is the brightest point. Eye-level three-quarter view, whole creature and its tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* The nose goes: beep. It lifts its head out of the bag. The sandwich freezes, one leg in the air. They look at each other. The baby looks at the grandma. It looks at the sandwich. It stamps his passport. It is a very good boy. Later it will cry about it.

**Grown**
> Redesign the young hound in image 1. Keep it a sturdy hound on four strong legs, with a broad chest, floppy ears, strong jaws, a thick collar of large pieces and a raised tail, and change the rest as described. Clever and dangerous. Please take off your shoes, your belt and your armour. Step through. Slowly. A sturdy hound of steel and black rubber, hydraulic pistons in its legs, conveyor belts running along its flanks, the collar is a ring of scanner gates, turning, humming, stands in a hall that has turned red in a moment, shutters crash down, and it is walking through the crowd without touching anybody. Its nose, a many-sided sensor full of small moving glass eyes, throws a fan of cyan light, and whatever it touches becomes transparent: suitcases, walls, people, one sees keys, a tooth of gold, a lie. And there in the enemy's skeleton, on the left, under the ribs, glows a red dot in the shape of a doughnut. The tail stands still. Two arms with blue gloves unfold out of its shoulders, and one goes snap. The fan of light in front of its nose, blinding cyan, is the brightest point. In the background a cheese sandwich, dressed up as a pot plant. Low three-quarter view, dynamic pose, whole body, all four paws and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* Is that yours? The enemy says no. The dog looks at him. It has got honest eyes. It lays its heavy head on his knee. The enemy starts to cry and tells it everything, back to nursery school. The doughnut too. It eats while it listens.

**Apex**
> Redesign the great mastiff in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic mastiff on four colossal paws, with a massive head, floppy ears, an enormous mane of large pieces round its neck and a raised tail, and change the rest as described. Huge and overwhelming. Final call. Everybody who wants to leave this world has to go past here once. A mastiff of steel, glass and light, as large as an airport, for it is one: its back is a runway with two rows of lamps, planes land on it, small as swallows, its flanks are halls with escalators, crowds, clocks, the legs are towers with rotating radar dishes. The mane is a colossal ring of security gates, one behind the other, cyan, humming, red lamps on them, and in between circle suitcases, millions, round and round, those that nobody has ever picked up. The enormous head lies on the entrance ramp, the nose, a wet black glass dome as large as a stadium, sends out a cyan-white beam over the queue which goes three times round the world, the brightest point. Before it, as the very last one in the queue, with a hat, a coat with its collar turned up, stands a cheese sandwich. He is quite dry by now. His corners are curling up. He has been fleeing for so many years. Low camera looking up, three-quarter view, whole body, mane and tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* He puts down his little suitcase. He takes off his hat. It's me, he says. The gigantic nose bends down, sniffs at him, from top to bottom. All the lamps wait. The lamp goes green. It has known it since the first day. It always looked the other way. Gate 7, it says. He runs. He turns round once more, waves. Its stomach rumbles all over the world. Then somebody steps up who has a sausage in his boot: the enemy.


### 9.7 Voidtouched (Sushi)
**Somebody is taking it for a walk. The lead goes up into the dark. Do not look at who is holding it.**

**Colours:** park black #08070C, lamp violet #4A2A63, eye magenta #FF2A93, lead red #8E1232, fog grey #8D869C.

**Everyday moves:** Idle: sits; the lead moves. Walk: always a step behind something. Run: it does not run; it is pulled. Eat: looks up first; waits for the nod.

**Moment it gains the mutation (30 frames):** It finds a lead on the ground, old, red; nobody is on it; it takes the end into its mouth; it loves going for walks (1-12), a click on its neck; the lead goes tight; it goes up, into the fog, further up than anything is (13-18), a whistle, quite low, from very high; the lamps go out, one after the other, along the path, toward us; it wags; at the other end somebody is standing up (19-30).

**Its powers:** Rock Toss becomes a ball that somebody throws from up there. One does not see the hand. One sees the shadow of the hand. Blade Roll and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and that it is stacked from a few large rounded pieces with gaps between them and one small piece on the very top, and change the rest as described. The shell is stacked from black, wet cobblestones as in a park at night, moss, fog between them. The small piece on top is an old brass bell, wagging without a sound. Hot magenta light in the gaps, the brightest point, and an eye, loyal, looking up. From between the stones comes a lead, dark red, leather, worn by a hand, a very large one, and it rises straight up, past the lamp, past the tree tops, into the violet fog, and it is taut. It sways a little, as though somebody up there were shifting his weight from one foot to the other. A gravel path, a bench, a lamp. On the bench sits a tiny glow-worm in a park keeper's cap, his lantern in his hand, his watch says midnight; the park is closed; he has got to tell somebody. He is following the lead with his eyes. Up. Up. Up. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* He clears his throat. The lead stops swaying. He says, very quietly: good evening. It is quiet for a long time. Then somebody very high up takes off a hat. Hatch: a jerk on the lead, the stones roll apart, and the baby stands there on its legs, shakes itself; a second jerk: heel.

**Baby**
> Redesign the puppy in image 1. Keep it a chubby puppy built from a few large rounded pieces, with a big round head, two floppy ears, huge eyes, paws that are too large and a short raised tail, and change the rest as described. Cute and funny. The baby is so well-behaved. A chubby puppy of black round stones, fog coming out between them, floppy ears, big round magenta eyes, a red collar with a tag; on it is a name, but not its own. It is sitting on the path under the only lamp and gives us its paw, the left one, the right one, tongue out, all happy. Up there somebody very large is rustling with a bag of treats. The red lead goes up from its collar, out of the picture. On the ground, where the light falls, one sees its shadow, small, round, ears; and behind it a second shadow, which does not stop at the edge of the path, or at the wood behind it, long coat, no head to be seen, one hand held out: as if to say, do stroke it, it likes that. The glow-worm in his cap has lit us the way out, he is pointing at it with both hands. The magenta eyes, happy, are the brightest point. Eye-level three-quarter view, whole creature and its tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* We stroke it. It is quite warm. It wags. High up somebody laughs, friendly, like far-off thunder. It likes you, says the fog. The lead gets a bit longer. The other end has a second collar on it.

**Grown**
> Redesign the young hound in image 1. Keep it a sturdy hound on four strong legs, with a broad chest, floppy ears, strong jaws, a thick collar of large pieces and a raised tail, and change the rest as described. Clever and dangerous. The lead has broken. Whoever was holding it is worried as well. A sturdy hound of black stone and tatters of fog races through a night park, jaws wide open, no throat in them, only depth and magenta light, the collar of cobbles is grinding, and behind it whips the red lead, a hundred metres of it, torn off at the end, cutting trees, lamps, statues in half. Its paws make no noise. All the lamps it passes go out. But the most terrible thing is behind it: out of the fog above the wood a hand is coming down, long, grey, in a leather glove, as large as the pond, feeling for the lead, and one sees that it is trembling. The magenta glow deep in its mouth is the brightest point. The glow-worm holds up his lamp at the park gate, he is keeping the gate open for the enemy, but he cannot hold it much longer. Low three-quarter view, dynamic pose, whole body, all four paws and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* It has got him. It throws him over, stands on top of him, breathes on him, its mouth gets larger, larger. Drop it, says a voice from the clouds. It stops. It looks up. It looks at the enemy. Drop. It. One can see how hard that is for it.

**Apex**
> Redesign the great mastiff in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic mastiff on four colossal paws, with a massive head, floppy ears, an enormous mane of large pieces round its neck and a raised tail, and change the rest as described. Huge and overwhelming. At a certain hour the paths in the park are longer than the park. There you meet them both. In violet fog, which reaches up to the stars, stands a mastiff, black, as high as the trees, as high as the towers behind the trees, of wet cobbles and night, the mane is of park lamps, hundreds, bent, torn out, wreathed about its neck like a ruff, and all of them are burning magenta. Its eyes are quiet and gentle, two pink moons, the brightest point. The red lead runs from its collar up, over its back, and there, behind it, one had taken it for the sky, stands somebody. A coat, buttons like dark planets. A scarf. A hat that touches the clouds. Where a face would be, there is fog, but it is bent down toward the dog, and one sees by the shoulders that he is old. The gloved hand holds the lead very loosely. On the bench under them, on the backrest, sits a glow-worm in a park keeper's cap, a grey one, his lantern beside him, and he has moved over. Low camera looking up, three-quarter view, whole body, mane and tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The great one sits down, very slowly, the wood creaks. For a while nobody says anything. He was here before me, he says finally, and strokes the dog. At the beginning it was so dark, and I was afraid. The dog lays its head in his lap. The glow-worm holds the lantern a little higher, so that he can see it better. Good boy, says the night. Then it hears steps. The lead is taken off.


### 9.8 Cosmic (Pizza)
**It howls at the moon every night. Tonight the moon has come down to ask what it wants.**

**Colours:** moon silver #EAF0FF, night indigo #1A1C5C, star cyan #5CE3FF, crater lilac #A99AE8, comet gold #FFDD85.

**Everyday moves:** Idle: looks up; sighs. Walk: with its nose in the air; lamp post. Run: after a shooting star; barks at it. Eat: leaves the last bit, for up there.

**Moment it gains the mutation (30 frames):** It is night; it sits down on a hill; it lifts its nose: awoooo (1-12), up there something stops; the moon turns round, slowly; it leans down; it gets larger, larger, one sees it has got its slippers on: yes? (13-18), it has forgotten what it wanted; its ears go down; the moon looks at it; then it lays a hand on its head, a silver one, and where it touches it, there it is night now, with stars, and it glows (19-30).

**Its powers:** Rock Toss becomes a moon. A small one, borrowed. It has to be back before the tide. Cheese Wall and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and that it is stacked from a few large rounded pieces with gaps between them and one small piece on the very top, and change the rest as described. The shell is stacked from small round moons, silver, lilac, with craters, a full one, a half one, one that is only a sickle. The small piece on top is a star with a tail, wagging. Out of the gaps comes cool star-white light with a cyan edge, the brightest point, and a howl, quite quiet, still practising, one sees it as a thin silver ring. A hill, night-blue grass, no wind. In the sky there is a hole, round, exactly as large as the moon, there it is missing: for it is sitting here, in front of the egg, on the grass, round, silver, in a nightshirt and slippers, a candle in its hand, a bit cross and terribly curious. It has had to get up specially. Nobody has ever called it. People have only ever looked. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* The moon clears its throat: did somebody call? The egg is quite quiet, from shyness. The moon gets up again, brushes the grass off. Awoo, very quietly. It sits down again. Hatch: AWOOO, the little moons spring apart and hang themselves up in the air, and the baby sees it for the first time from near by, and there are no words, there is only its tail.

**Baby**
> Redesign the puppy in image 1. Keep it a chubby puppy built from a few large rounded pieces, with a big round head, two floppy ears, huge eyes, paws that are too large and a short raised tail, and change the rest as described. Cute and funny. The baby has got a visitor and has put out everything it owns. A chubby puppy of night-blue round stones, in which stars twinkle, floppy ears with silver edges, enormous shining eyes, in each of them stands a small full moon. In front of it sits the moon itself, large, round, silver, in slippers, on a stool that is much too small, a cup in its hand. On the ground lies everything: a ball, chewed, half a slipper, a bone, a second bone, a stone that looks like a stone, and it is just bringing the best one as well, backward, dragging it with all its strength: its basket. It would like it to stay. In the sky the hole is getting a bit lighter at the edges. The moon has noticed that. The star-white shine that falls from the moon on to its little face is the brightest point. Eye-level three-quarter view, whole creature and its tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* The moon looks at its watch. The puppy lies down on its slippers. The moon does not move. The tide waits. All over the world owls look at each other. Only five minutes, says the moon.

**Grown**
> Redesign the young hound in image 1. Keep it a sturdy hound on four strong legs, with a broad chest, floppy ears, strong jaws, a thick collar of large pieces and a raised tail, and change the rest as described. Clever and dangerous. They only howl along with it because they want to be there when somebody up there answers. A sturdy hound of night stones, indigo, star dust in the seams, a collar of small moons, turning, tears across a frozen sky, constellations fly apart under its paws like splinters of ice. Its head is flung back in a howl, and out of it comes a wave of silver, rings and rings, each as wide as a valley, star white, cyan at the edge, and the moon is hanging on it: it has come down on it like on a rope, it is hanging there gigantic, close, with all its craters, over the arena, and all the seas are climbing up to it, as crooked walls of water with ships in them. The tail stands stiff, like the hand of a clock. Behind it, on every hill, on every roof, sit others, thousands, muzzles up. The heart of the howl in its throat, white, is the brightest point. Low three-quarter view, dynamic pose, whole body, all four paws and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* It stops. Silence. The moon looks down at it, it knows it well. Who? it asks. The dog looks at the enemy. It does not even need to point. The moon rolls up its sleeves.

**Apex**
> Redesign the great mastiff in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic mastiff on four colossal paws, with a massive head, floppy ears, an enormous mane of large pieces round its neck and a raised tail, and change the rest as described. Huge and overwhelming. Everybody has somebody up there. It just happened to be the first one that called. The night, as large as it is, has lain down, and it is a dog: a mastiff of indigo and stone, as long as the horizon, galaxies in its flanks like veins of silver, meteorites, frost of stars. The mane is of planets and moons, dozens, rolling slowly against each other, ringed, striped, silver, gold, there is a low rumbling, a contented one. Its great head is laid back, eyes shut, it is not howling now. For on it, between its ears, sits the moon. It is sitting there like a child on a wall, in a nightshirt, its slippers dangling, and shines, round and full and calm, star white, the brightest point, over all of the lands, and nobody down there knows why it is so close tonight. In the sky, where it otherwise hangs, a small sign has been hung up: BACK SOON. It is quite worn at the edges. The candle is burning beside it. Low camera looking up, three-quarter view, whole body, mane and tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* I always thought, says the moon, that they were howling because something was wrong. The dog's tail wags once, a comet comes loose. So you only wanted to say hello. They look at the Earth for a long time. Awoo, says the moon, a bit embarrassed, it has never done it before. And from everywhere, from each hill, it comes back. Then it stands up: the enemy has shone a torch in its face.


### 9.9 Prismatic (Energy Soda)
**It has been in the paint shop. It is still wet. And now it is going to shake itself.**

**Colours:** red #FF2438, orange #FF8512, yellow #FFE116, green #14D65C, blue #1C86FF, violet #9E2FFF, white #FFFFFF.

**Everyday moves:** Idle: drips; seven puddles. Walk: seven paw prints; it has only got four. Run: along the white wall. Eat: the bowl is red now; and we are.

**Moment it gains the mutation (30 frames):** There stands a bucket of paint; it only wants to have a quick sniff; clang, it has got it on its head (1-12), it runs, blind, against the shelf: red, orange, yellow, green, blue, violet, one after another, splash, splash, splash, splash, splash, splash (13-18), quiet; it is standing there, dripping, beautiful; in front of it is everybody in white; its nose twitches; the shaking begins at the nose; oh no; it runs to the back; NO (19-30).

**Its powers:** Rock Toss becomes a bucket of paint. Without the lid. The enemy is a work of art now, and may no longer be touched. Sugar Rush and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and that it is stacked from a few large rounded pieces with gaps between them and one small piece on the very top, and change the rest as described. The shell is stacked from round tins of paint and thick drops of it, red, orange, yellow, green, blue, violet, each in its own pure colour, glossy, still running, on each lid a fat brush. The small piece on top is a white paint roller, wagging, tack, tack, and it is dripping. Where the runs meet in a gap, white light bursts out, the brightest point, and a nose, quite blue. The floor is white. The walls are white. The curtains, the piano, the cake, the carpet, all white, for this is the house of a hen, a snow-white one, with a white apron and white rubber gloves, and she is standing in front of it with a tiny white cloth, and has just wiped away the first drop. There is a second one. She has not seen it yet. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Tack. She wipes. Tack, tack. She wipes. Tack, tack, tack. She looks at her cloth. It is violet. Her eyelid twitches. Hatch: all the lids fly off at the same time. It is terribly quiet. One hears it running down the walls. In the middle the baby is standing, seven colours, and shakes itself.

**Baby**
> Redesign the puppy in image 1. Keep it a chubby puppy built from a few large rounded pieces, with a big round head, two floppy ears, huge eyes, paws that are too large and a short raised tail, and change the rest as described. Cute and funny. The baby has discovered that it can make things more beautiful. A chubby puppy, red at the front, blue at the back, one yellow ear and one green, orange tummy, violet tail, everything pure and shining and wet, enormous happy eyes in all of it. It has jumped up at somebody. It is the bride. On the white dress are now two paws in red, two in blue, right at the front, and a nose in green, with a kiss. It has already said hello to the groom, he is striped. The grandpa is polka-dotted. On the tail, that is whirring to and fro, a rainbow is being drawn across the wall, across the guests, across the choir. The snow-white hen is lying behind it on her back, wings out, she had put herself in front of the cake. The cake is white. She is not. The white star of light on its wet nose is the brightest point. Eye-level three-quarter view, whole creature and its tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The bride looks down at herself. Nobody breathes. She bends down. She dips a finger in its tummy, orange. She dabs it on her own nose. The baby's tail knocks over the cake.

**Grown**
> Redesign the young hound in image 1. Keep it a sturdy hound on four strong legs, with a broad chest, floppy ears, strong jaws, a thick collar of large pieces and a raised tail, and change the rest as described. Clever and dangerous. A hound that comes in every colour at the same time, and none of them washes out. A sturdy hound skids round a corner through a white city, on two paws, leaning over, and out of its coat spray sheets of paint, sharp and flat as blades, one red, one orange, one yellow, one green, one blue, one violet, each clean, none mixing, straight through columns, cars, statues, and where they hit, everything is that colour and has been cut through. Its collar is of dented paint tins, clanging, open, swirling. The slate ears whirl like brushes. The jaws grin, in there it is white. It has just begun to shake itself: the nose is quite blurred, a ring of pure white light, the brightest point, and the wave is moving backward through its body, and when it arrives at the tail, that will be it. All the pigeons have umbrellas up. The hen has got a pressure washer and a very determined look. Low three-quarter view, dynamic pose, whole body, all four paws and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The enemy is wearing white. He has only just had it cleaned. He raises both hands: easy now. Good dog. Stay. Its tail stands still. The shaking has got as far as the shoulders.

**Apex**
> Redesign the great mastiff in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic mastiff on four colossal paws, with a massive head, floppy ears, an enormous mane of large pieces round its neck and a raised tail, and change the rest as described. Huge and overwhelming. Before that the world was black and white. One can still see it in old photographs. A gigantic mastiff stands above a grey, colourless land of paper, and is wet from the biggest of all puddles. Its body is of round rocks of pure paint, red, orange, yellow, green, blue, violet, glossy, wet, running, waterfalls of colour pour over its flanks, and where they arrive below, rivers are blue for the first time, meadows green, a letter box red. The mane is of thousands of drops, as large as houses, they are already leaving it, they hang in the air in a ring as wide as the sky, trembling, for it has shut its eyes, and has started to shake itself: its head is a blur, white, blinding, all of the colours in one, the brightest point. In front of it, on the last white spot of the entire earth, a small round one, stands an old hen in a white apron. She has got a tiny cloth. She has kept this spot clean for all her life. Low camera looking up, three-quarter view, whole body, mane and tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* It has seen her. It stops, in the middle, half shaken. It holds in everything, one sees how hard it is, a drop is hanging on the end of its nose. The hen looks at the world, all the way round. She looks at her white spot. She folds the cloth, lays it down. Well, she says, and opens her wings. Go on, then. It shakes itself. Afterwards she has got a green comb and is laughing. The enemy had only just been coming round the corner.


### 9.10 Celestial (Dragon Fruit)
**Stay, somebody said, a thousand years ago. It stays. Nobody has come back yet to say okay.**

**Colours:** faithful gold #FFD772, cloud white #FFFDF6, evening blue #A7D3F7, rose dawn #FFC8CF, old stone #D9CDB8.

**Everyday moves:** Idle: sits. Walk: only a bit, when nobody is looking; back again. Run: that is for when they come. Eat: does not go to the bowl; the bowl has to come to it.

**Moment it gains the mutation (30 frames):** Stay, says a voice; it sits down; steps, a door, quiet (1-12), snow falls on it, blossom, snow, blossom; it does not move; its tail lies flat; its ears turn at each step out there; candles stand round it, somebody has laid a flower down (13-18), it gets light; two small white wings lie down on its back like a blanket, a golden ring over its ears; it does not look round; it might miss the door (19-30).

**Its powers:** Rock Toss becomes a golden ball. It has kept it for somebody. You can throw it, but only once, and bring it back. Dragon Breath and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and that it is stacked from a few large rounded pieces with gaps between them and one small piece on the very top, and change the rest as described. The shell is stacked from round pale stones, worn smooth, warm, golden at the edges, as if they had been stroked by very many hands. The small piece on top is a golden bell, wagging only a very little. From the gaps shines soft white-golden light, like a lamp that somebody has left on, the brightest point, and an eye that is looking past us, at the door. A front step made of cloud, a tall door, ajar, an umbrella stand, a hook, an old lead hanging on it. Flowers, letters, a bowl, always freshly filled, nobody knows by whom. Very far down on the garden path, one hardly sees it, there comes a snail with a small bag round her neck with an envelope in it. On the envelope it says: OKAY. She has been on her way for a thousand years. She is going as fast as she can. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* Steps outside! The bell stands up. They go past. The bell lies down again. Hatch: it is not allowed to break open, somebody has said stay. So the stones go to one side very quietly, by themselves, one after the other; and there it is sitting, exactly in the same place, very straight.

**Baby**
> Redesign the puppy in image 1. Keep it a chubby puppy built from a few large rounded pieces, with a big round head, two floppy ears, huge eyes, paws that are too large and a short raised tail, and change the rest as described. Cute and funny. The baby is staying. It is being so good. A chubby puppy of round pale stones with a golden shine, tiny downy wings, a halo that has slid down round its neck like a collar, is sitting on a door mat, bolt upright, chest out, front paws exactly next to each other, and it is not moving. Only the tail, that is sweeping to and fro behind it, and has already swept a half circle clean of stars. On its nose lies a biscuit. A golden one. Somebody has laid it there and said: wait. Its eyes are squinting at it, crossed, a thread of drool is hanging from the corner of its mouth, right down to the floor and along it, down the stairs. Round it on the clouds sit the angels, chins in their hands, not breathing, some have got their fists clenched. Right at the bottom of the stairs is the snail. She has seen it. She is running. The golden glow of the biscuit is the brightest point. Eye-level three-quarter view, whole creature and its tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* A leaf falls on its nose, next to the biscuit. It does not move. A cat walks past. It does not move. It sneezes. The biscuit flies up, turns over, all the angels stand up: and lands on its nose again. It has stayed.

**Grown**
> Redesign the young hound in image 1. Keep it a sturdy hound on four strong legs, with a broad chest, floppy ears, strong jaws, a thick collar of large pieces and a raised tail, and change the rest as described. Clever and dangerous. Do as you like. But not over this doorstep. A sturdy hound of pale stone and gold stands in a gateway of light, wide-legged, head low, two white wings half open like shields, and has not moved from the spot, and round it the storm is raging: a whole army has broken on it, broken spears, ladders, a battering ram is lying in two halves to its left and right. The collar is of worn golden stones, on each one there is a paw print and a year. Its shadow reaches far out in front of the gate, enormous, with teeth. Between its paws, on the mat, lies a slipper, chewed, old, a very small one, and it is standing over it in such a way that not a single raindrop falls on it. Its eyes burn white-gold, wide awake for a thousand years, the brightest point. The tail stands still. The snail has got as far as the first of the three steps, with a helmet on, dodging arrows, slowly. Low three-quarter view, dynamic pose, whole body, all four paws and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* The enemy says: nobody is coming any more. It looks at him. It is not cross. It hears that every day. It only growls, quite deep, so that all the stars rattle in their holders. Say that again, but without the slipper in your hand.

**Apex**
> Redesign the great mastiff in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic mastiff on four colossal paws, with a massive head, floppy ears, an enormous mane of large pieces round its neck and a raised tail, and change the rest as described. Huge and overwhelming. They built heaven round it, because it would not come away from the door. A gigantic mastiff sits before the highest gate, still as a mountain, for so long that it has become one: pale stone, golden in the evening light, swallows in the folds, on its paws meadows and small benches, two mighty wings laid round the house so that there is no draught. The mane is of round, stroked stones, as large as chapels, and at the front between them thousands of small candles are burning, everybody who comes by lights one. Its head is raised, the ears forward. Between its eyes there is a line, it has listened so hard. The gate behind it stands ajar, as it always has done, and out of the gap falls a strip of warm white-golden light across its back, the brightest point. And on its nose, on the very tip, having climbed the last bit too, a whole winter long, sits a snail, old, out of breath, and takes an envelope out of her bag. Her feelers are trembling. Low camera looking up, three-quarter view, whole body, mane and tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* She unfolds it. She clears her throat. The great eyes look at her, crossed. Okay, says the snail. Nothing happens. It has forgotten how. Then, behind it, the door opens, and there is a small person standing in one slipper: there you are, I was only looking for my shoe. The tail. The entire heaven wags. It is fifteen minutes later when it notices that the enemy is there. Stay, says somebody small, and points at him.


## 10. Build notes
- **Order:** normal Apex, Grown, Baby, Egg first, then mutations. No image, no model: I need your picture of each one before I build it.
- **Rig:** the same `Master_Quadruped` as 001, 003, 005, 006 and 013. Nothing new to make; the four wing bones stay still. In Celestial the small wings may use them.
- **Stone is hard:** each stone belongs to one bone, weight 1. Nothing bends inside a stone; the joints are the gaps between them. That is easy to rig and looks right. Let neighbouring stones overlap a little so that no hole opens when it moves.
- **Number of stones:** about 20 for the Apex, 14 for the Grown, 9 for the Baby, 8 for the Egg. Large and round. Smaller ones are painted on.
- **Model:** 3D shape from your `_Clean` image, cleaned in Blender to the triangle limits in section 2, painted texture plus a glow map for eyes and gaps. Mutation pieces count toward the limit.
- **Tail:** TailBone swings 25 to 30 degrees to each side, HipBone against it by 5. In the battle clips it must really stand still from frame 1 to 6, straight up. Nothing else may distract from it there: no particles before frame 7.
- **What it carries:** a separate mesh on MouthAttachment. For the game five are enough: stick, rock, tree, gate, bone.
- **Loose stones when it shakes:** 3 small stones as an effect, not parts of the mesh.
- **Rock Toss:** it runs after its boulder only in the picture. In battle it stays where the game has put it.
- **Two figures at once:** the moon in Cosmic and the figure with the lead in Voidtouched are only in the pictures and, at the Apex, as a flat glowing picture in the effect. They are not models and need no rig. The red lead is a thin separate mesh, 6 studs high, fading out at the top.
- **Voidtouched, a bit spooky:** always friendly in the end. No teeth in close-up, no pain.
- **Black mutation:** Voidtouched needs a bright edge on the texture or a `Highlight`, or the shape is lost on a dark arena.
- **Effect size:** Egg shows the core only, Baby one funny accident, Grown one floor or drawing effect, Apex everything. Lower the particles on phones.
- **Bright light:** keep full-screen white under a quarter of a second and never flash quickly several times in a row, above all with Prismatic; it can be dangerous for some players. Paint on the screen for one second at most.
- **Timing:** about half a second of wind-up, brightest in the first quarter, quick fade. The largest flash belongs to evolution, gaining a mutation and the ultimate.
- **Not tested yet:** no image, model or animation has been made from this file. The tail as a cue and the things it carries are ideas that have to be built. Only the effects in section 11 are built.

## 11. Built VFX for every interaction
These effects exist: 101 for this creature, plus 40 for its 10 mutations. They are in `assets/vfx/creatures/CreatureVfx.rbxm`, and a picture of each is in [vfx/016_VFX.jpg](vfx/016_VFX.jpg) (mutations: [Mutations_VFX.jpg](../_SHARED/Mutations_VFX.jpg)).
17 are made for this creature alone; change them in `LineRecipes.luau`. Names with ^ are shared by Earth creatures and names with * by all creatures, in this creature's colours and shapes; change them in `Recipes.luau`. Shared foods and combos also play this creature's own twist on top. Then run `lune run BuildCreatureVfx`.
Not done yet: the game does not play them (a separate step), nobody has looked at them in Roblox Studio, and the pictures in `sprites/` need uploading, with their ids in `Sprites.luau`.

**Egg**

| Effect | What the player sees |
|---|---|
| EggAura | stones shift, dust trickles |
| EggWobble | a stone falls off and hops back on |
| EggTouch * | a soft ring and a few stones answer the hand |
| EggHatch | the stones tumble down, a tail wags in the dust |

**Everyday**

| Effect | What the player sees |
|---|---|
| Idle | a little dust, a wag, a pebble |
| Walk * | its own print glows and fades under each step, stones jump up |
| Run | gravel sprays from four paws |
| Jump * | a ring stays where it left the ground |
| Land * | dust ring and a small bounce of stones |
| Happy | it shakes, and the dust takes the shape of a paw |
| Bored * | it blows out a few stones and watches them |
| EatBite * | stones chip off at each bite |

**Growing**

| Effect | What the player sees |
|---|---|
| GainXp * | a few stones fly into its chest |
| LevelUp * | its sign opens on the floor, stones lift it in a pillar of light |
| EvolveBaby | it shakes off the rubble, sneeze |
| EvolveGrown | one stomp and stone pillars shoot up round it |
| EvolveApex | the ground cracks in a star, boulders lock on like a mane |
| ApexAura | boulders roll round it like loyal moons |
| LearnPower * | stones fly into its head and light up |
| GainMutation * | it goes dark, then bursts out in its new colours |
| EmpoweredGlow * | a bright outline of light and slow gold sparks that stay on |
| FavouriteFood * | hearts burst out with its stones |
| RefuseFood * | a grey puff; the food bounces off |

**Player and base**

| Effect | What the player sees |
|---|---|
| Petted * | hearts float up |
| Placed * | its sign lights up on the floor under it |
| PickedUp * | a short trail of stones from the floor |
| GiveMoney * | coins jump out of it |
| Stolen * | a red alarm ring and sweat drops |
| Saved * | a shield flashes, then hearts |
| Sold * | it turns into light and coins |
| Fused * | light is drawn in, a pause, then a huge flash |

**Swallowing a food**

| Effect | What the player sees |
|---|---|
| FoodBreadCrumb * | golden crumbs hop round its head; its tail drums up pebbles |
| FoodTaco * | a glowing taco shell snaps shut round it and rings; its tail drums up pebbles |
| FoodBanana * | it skids, a yellow streak under its feet; its tail drums up pebbles |
| FoodNoodles * | a noodle whirl winds round it; its tail drums up pebbles |
| FoodIceCream * | brain freeze: ice snaps shut on its head and pops off; its tail drums up pebbles |
| FoodHotSauce * | it turns red and fire shoots from its mouth; its tail drums up pebbles |
| FoodSushi * | two clean cuts cross in the air; its tail drums up pebbles |
| FoodPizza * | melted cheese drips and sets into a golden plate; its tail drums up pebbles |
| FoodEnergySoda * | fizz, lightning, and it shakes into a blur; its tail drums up pebbles |
| FoodDragonFruit * | it burps a curl of pink fire; its tail drums up pebbles |
| FoodLuckyTaco * | four-leaf clovers spin round it; its tail drums up pebbles |

**Finding a combo**

| Effect | What the player sees |
|---|---|
| ComboMix * | the foods circle its head and are crushed together; stones jump in time |
| ComboStreetFeast * | a night market lights up, plates land in a ring; stones jump in time |
| ComboSweetSlip * | a frozen banana slide carries it round; stones jump in time |
| ComboSnackBox * | a box of light bursts open full of snacks; stones jump in time |
| ComboSpicyTaco * | a burning taco races round it; stones jump in time |
| ComboFireRoll * | it curls into a black and red wheel of fire; stones jump in time |
| ComboPartyNight * | coloured spots, notes and confetti on the beat; stones jump in time |
| ComboTropicalInferno * | a volcano with palms erupts under it; stones jump in time |

**Own battle powers**

| Effect | What the player sees |
|---|---|
| PowerBasic | a headbutt, stone on stone |
| PowerFirst ^ | Rock Toss: it tears a boulder out of the floor and throws it |
| PowerSecond ^ | Stone Skin: slabs fly in and lock on |
| UltimateCharge | it digs, faster and faster, the arena trembles |
| UltimateStrike | it throws the bone of a mountain |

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
| Enter | a boulder rolls in and unrolls into a dog |
| Windup * | light gathers in its chest: the cue to dodge |
| Charging * | rising rings and sparks while it charges |
| DashIn * | speed lines and a ring behind it |
| DashAway * | a puff and a line of stones where it was |
| DodgeStep * | a quick side streak |
| PerfectDodge * | time seems to stop: a bright ring and a clear flash |
| Counter * | it turns the blow round and throws it back as stones |
| Hurt * | a hit star and flying bits |
| StrongHit * | a big gold hit star, cracks in the floor, flying stones |
| WeakHit * | a small dull puff |
| Blocked * | a shield plate lights where it was hit |
| Clash * | two lights push against each other, sparks everywhere |
| SwapOut * | it turns into light and shoots up |
| SwapIn * | light falls down and it stands in it |
| KnockedOut | it plays dead as a pile of stones |
| Win | it howls, and the mountain claps |
| Lose * | a small grey rain cloud |

**Status effects**

| Effect | What the player sees |
|---|---|
| StatusBurn * | flames sit on its back, smoke above |
| StatusStun * | stones circle its head |
| StatusShield | a dry stone wall stacks itself |
| ShieldBreak * | the shield cracks and falls as stones |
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
