# 010 Constellation Oracle: complete creature file

Mythic, Mind. A star weaver with four arms who knows what happens next. Always. It is just not very good at keeping it to itself.
Egg: Orbit. Baby: Mote. Grown: Stargazer. Apex: Constellation Oracle.
The master design is your four-armed star weaver reference (it is not in the project folder, so the looks here come from docs/DESIGN_BOOK.md; if your picture differs, the picture wins).

**Contents:** 1 Skeleton, 2 Stages, 3 Everyday animations, 4 Evolution, 5 Powers, 6 Food, combos and status effects, 7 How to make the images, 8 Normal look, 9 Its 15 mutations at all 4 stages, 10 Build notes, 11 Built VFX. The names of all its pictures, models and clips are in [RESOURCES.md](RESOURCES.md).

## 1. Skeleton
**Creature: `Master_Flyer`, the same locked 18 bones as 002. No new bones.** Four arms fit, because it has no wings: the back pair of arms uses the four wing bones.

```
RootBone                 whole body: hovering, tilting, spinning
└ HipBone                waist, where the robe begins
  ├ SpineBone            chest, core, star map disc behind the back
  │ ├ HeadBone           hood or crown, the great eye
  │ │ └ JawBone          mouth: small, says little, eats a lot
  │ ├ LeftWing1     └ LeftWing2       back left arm: arm, hand
  │ └ RightWing1    └ RightWing2      back right arm: arm, hand
  ├ LeftArm         └ LeftHand        front left arm: arm, hand
  ├ RightArm        └ RightHand       front right arm: arm, hand
  ├ LeftLeg         └ LeftFoot        left front corner of the robe
  ├ RightLeg        └ RightFoot       right front corner of the robe
  └ TailBone                          long end of the robe, like a comet
```

| Stage | Bones it really uses |
|---|---|
| Baby, two hands | Root, Hip, Spine, Head, Jaw, both Hand bones; its hands float free, without arms |
| Grown, two arms | the same plus both Arm bones, the robe (Leg, Foot, Tail); the wing bones are there but move nothing |
| Apex, four arms | all 18 |

**No elbows:** this rig has none. Every arm wears a wide sleeve like a trumpet that swallows the elbow, and only the slim hand looks out. That looks right for a star weaver, and it moves softly.
**It already knows, its signature:** it reacts before the thing happens. It ducks, and then the stone comes. It says bless you, and then somebody sneezes. It is sad, opens an umbrella, and then it rains. The Baby gets it right two times out of three. The Grown shows off with it. The Apex only sighs.
**Four hands count down:** before each attack it holds up its fingers: four, three, two, one. The Baby and the Grown count with small stars that go out. When the last one is gone, it strikes. That is the player's cue.
**The great eye:** the Baby is nearly nothing but one eye. In the hood of the Grown it shines alone in the dark. The Apex has a calm white mask with two closed eyes, and the third, the great one, open above them in the crown.
**Egg: `Master_Egg`:** RootBone (star map disc, floor) and ShellBone (shell and star on top). The two rings are separate meshes turned by script.
**Attachments:** GroundAttachment, ChestAttachment (core and aura), MouthAttachment, LeftHandAttachment and RightHandAttachment (front hands). The egg has Ground and Chest only.
**Mutation parts never add bones.** Hats, hoods and masks follow HeadBone, collars and discs SpineBone, back-arm pieces Wing1 and Wing2, tools the Hand bones or Wing2, robe hems the Foot bones and TailBone. Floating parts are separate small meshes moved by script.

## 2. Stages
| Stage | Model | Levels | Height | Shape | Character | Triangles |
|---|---|---|---|---|---|---|
| 1 Egg, Orbit | Egg | before hatching | 3 | dark indigo egg with inlaid stars, two tilted golden rings round it, a star on top, floats over a small star map | thinks | under 1,500 |
| 2 Baby, Mote | Stage1 | 1-4 | 2.5 | a floating ball that is nearly all eye, two tiny free hands with gloves, three small stars round it | asks why | under 4,500 |
| 3 Grown, Stargazer | Stage2 | 5-8 | 4 | a hooded floating robe, one shining eye in the dark of the hood, two arms with wide sleeves, one ring | knows better, and says so | under 4,500 |
| 4 Apex, Constellation Oracle | Stage3 | 9-10 | 6 | four arms, a tall crown with the great eye, white mask, a star map disc behind it as large as a gate, spheres in orbit | has seen how everything ends, and is kind about it | up to about 10,000 |

Heights are in studs and are my suggestion.
**Normal colours:** oracle violet #8C6BFF, night indigo #241A52, moon lilac #E8DCFF, star gold #FFD36B, mind pink #FF9CF0.
**Mythic rule kept:** floating parts and the biggest silhouette: disc, spheres, hands of the Baby and rings all float free.

## 3. Everyday animations (30 frames per second)
It floats, so nothing ever stops completely. The hands speak; the body is calm. Reaction first, reason 10 frames later.

| Clip | Frames | Bones that carry it | Baby | Grown | Apex | Effect |
|---|---|---|---|---|---|---|
| Idle | 60 loop | Root bobs, hands, HeadBone | looks up, down, at us; blinks one star after the other away | juggles three stars, bored, looks somewhere else while doing it | two hands weave a thread of light, one turns a page, one waves it all away | three stars think along with it |
| Walk | 30 loop | Root tilts forward, robe follows | swims through the air with its tiny hands | glides, hands folded in its sleeves | the stars come to it, it stands still | its own print of light under it, stars jump up |
| Run | 20 loop | Root far forward, TailBone | rolls, eye always in front, somehow | robe like a comet | one step through a door of stars, and out in front | it leaves a line of joined stars |
| Happy | 45 loop | hands clap, Root spins | claps so hard that its hands get mixed up, left is right now | bows before the applause comes | all four hands clap, in two different rhythms | its stars dance |
| Eat | 50 | hand takes it 1-12, Jaw chews 13-38, swallow 39-50 | closes its eye: surprise me; knows it anyway | already has the napkin on, before there is food | one hand holds, one salts, one feeds, one covers the mouth politely | the food's own effect at frame 39 |
| Egg idle | 40 loop | ShellBone bobs, rings turn against each other | | | | two rings tilt round it, stars blink |
| Egg wobble | 24 | ShellBone | | | | the rings stop, then jump |
| Egg hatch | 30, `TriggerVFX` at 18 | ShellBone | | | | the rings line up and the egg opens like an eye |

**Battle clips (24 frames each):**

| Clip | Motion | Marker |
|---|---|---|
| Ability_Free | lifts one finger 1-6, points 7-11, a star taps the foe on the head; it looks away, innocent 12-24 | `TriggerVFX` at 7 |
| Ability_Melee | glides close, all hands wide 1-7, claps them together round the target 8-12, floats back, shakes its fingers 13-24 | at 8 |
| Ability_Ranged | fingers to its temples, the eye gets large 1-9, thrusts its hands forward, rings run out of the eye 10-14, blinks 15-24 | at 10 |
| Ability_AoE | sinks into the lotus seat in the air, hands in its lap 1-10, opens them, everything slows down 11-15, breathes out 16-24 | at 11 |

## 4. Evolution
| Change | Animation | Effect |
|---|---|---|
| Egg to Baby (60 frames) | the rings turn slower, slower, stop 1-20; click, they line up, one behind the other 21-29; at 30 the egg opens like an eyelid, up and down; there is an eye in it, and it looks at us 31-42; it looks behind us, knows something that we do not; three stars blink back, two hands come flying after it, late 43-60 | the rings snap into line, violet light, three stars |
| Baby to Grown (75) | one finger draws a dot in the air, a line, a dot 1-20; a door; it has to bend over to see through 21-29; swap at 30 while fully white; the hood comes through first, then a sleeve, then the ring, it gets stuck in the door, pling 31-58; it turns round, closes the door, puts the key in its pocket 59-75 | one line of light that becomes a door, stars spray from its edges |
| Grown to Apex (90) | takes itself apart: star by star it floats up into the night, until only the robe is there, and then not that either 1-29; swap at 30 in the dark; far up points of light come on, one after the other; lines run between them; a shape, large, with four arms 31-62; the picture opens its great eye, puts one foot of robe out of the sky, and stands before us 63-90 | dark, points, lines, the star map turns behind it like a gate |

A mutation keeps these moves and swaps in its own material, colours and gain effect.

## 5. Powers
| Power | Stats | Clip | What happens |
|---|---|---|---|
| Bonk (basic) | 30, no cooldown | Ability_Free | it points, and a small star hits the foe on the head, from above, with a pling |
| Brain Wave (element 1) | 100, 8 s | Ability_Ranged | rippling rings run into the foe's head; for a moment one sees over it what it was thinking: a sandwich (`Torrent_Beam`) |
| Calm Sip (element 2, level 5) | heal, 15 s | Ability_AoE | a cup of tea appears; it drinks, breathes out, and everything slows down, even the dust (`Aegis_Halo`) |
| Food and combo powers | from the food | Free, Melee, Ranged or AoE | use its colours #8C6BFF and #FFD36B, or its mutation's |
| Ultimate move | clip only, no power uses it yet | Ability_Ultimate 36f | four hands take hold of the sky and turn it like a wheel 1-12, it stops at the right place, click 13-18, every star in it points at the foe 19-24, light; it is already looking at its nails; it has known this since Tuesday 25-36 |

Strong against Shadow and Light. Weak to Poison and Sound. Rainbow Night helps it, Golden Hour hurts it.

## 6. Food, combos and status effects
It is Mythic, so it eats all 15 foods, gets all 15 mutations and can make all combos.

**What it does with each food. The effect fires on the swallow, frame 39 of Eat.** The built effect is the shared food effect, and stars join up over its head; the last column is the picture that these stars draw.

| # | Food | Power | Eating animation | Swallow, body and star picture |
|---|---|---|---|---|
| 1 | Bread Crumb | Crumb Toss | reads the future in the crumbs: more crumbs | crumbs hop round its head; a sparrow, delighted |
| 2 | Taco | Shell Up | knows that it will drip; holds a third hand under it; it drips on the fourth | a golden taco shell snaps shut round it, one eye looks out; a turtle |
| 3 | Banana | Slip Kick | sees that it will slip, steps to one side, exactly on to it | skids; a small star figure lying on its back |
| 4 | Noodles | Slurp | weaves them into a scarf first, eats the scarf | a noodle whirl; a sheep |
| 5 | Ice Cream | Frost Jab | holds its head before the first bite | brain freeze, and with this brain that is serious; a very large snowflake |
| 6 | Hot Sauce | Pepper Burst | has already got the glass of milk ready; it was the wrong milk | the great eye waters and goes red; a small volcano |
| 7 | Sushi | Blade Roll | with chopsticks, two pairs, against each other | two clean cuts; a fish, whose head is missing a line |
| 8 | Pizza | Cheese Wall | divides it fairly: a piece per hand | cheese between all its fingers, it weaves it to a net; a spider, proud |
| 9 | Energy Soda | Sugar Rush | sees the whole of tomorrow in one second | its hands become eight; a hummingbird |
| 10 | Dragon Fruit | Dragon Breath | asks it a question first; it nods | a pink fire cone out of the eye, it had not seen that coming; a small dragon |
| 11 | Golden Burger | Golden Age | sees somebody who is hungry, breaks it in half | a golden sunrise; a table with many chairs |
| 12 | Star Candy | Supernova | a colleague? sucks it with respect | light goes in, silence; all star pictures at the same time |
| 13 | Moon Cheese | Eclipse | bites off exactly tonight's phase | night falls round it; its great eye becomes a moon, closing |
| 14 | Nebula Smoothie | Nebula Veil | stirs it with one finger and looks for a long time at what is forming | violet clouds under its robe; a sleeping cat |
| 15 | Black Hole Donut | Event Horizon | looks through the hole; somebody looks back; it is itself, tomorrow, shaking its head | is pulled through; the star picture is empty, only the lines |

Lucky Taco (from the pack, no power): for the first time in its life it did not know something beforehand. It asks for another one.

**Combo unlock (45 frames): the foods circle its head like planets, it corrects their orbits 1-14, its hands clap shut round them at 15, it holds the glowing ball like a crystal ball and looks into it, startled 16-30, then it opens its hands and the effect comes out 31-45, the star map behind it lighting up.**

| Combo | Foods | What it does | Effect |
|---|---|---|---|
| Street Feast | Taco, Noodles | has booked the best table, three weeks ago | a night market lights up, plates land in a ring |
| Sweet Slip | Banana, Ice Cream | sits on the slide sideways, legs of the robe crossed, drinking tea | a frozen banana slide carries it round |
| Snack Box | Bread Crumb, Taco, Banana | acts surprised, badly | a box of light bursts open full of snacks |
| Spicy Taco | Taco, Hot Sauce | lifts one hand without looking and lets it fly by | a burning taco races round it |
| Fire Roll | Hot Sauce, Sushi | rolls itself up in its robe | a black and red wheel of fire |
| Party Night | Pizza, Energy Soda | plays four instruments, and none of them well | coloured spots, notes and confetti on the beat |
| Tropical Inferno | Banana, Dragon Fruit | puts on sun cream, before | a volcano with palms erupts under it |
| Cosmic Diner | Golden Burger, Moon Cheese | tells the flying diner where to park | a flying diner beams dinner down |
| Starfall | Star Candy, Black Hole Donut | catches the stars and hangs them up again, slightly wrong | shooting stars rain into a dark pool and leap out again |
| Big Bang | all five legendary foods | closes all its eyes: I want to see this one for the first time | five lights fall together, white, then a new universe |

**Status effects (animation of the body, then the effect):**

| Status | Body | Effect |
|---|---|---|
| Burn | a hand is already holding a bucket; the bucket is empty; it did not see that | flames on its back, smoke above |
| Stun | the great eye goes round, the hands hold on to one another | stars circle its head |
| Shield | four hands build a globe out of lines | a globe of the night sky, stars joined on it |
| Heal | drinks tea, little finger out | plus signs rise in a ring of light |
| Boost | the third eye opens wide | arrows climb round it and its core burns |
| Cleanse | shakes out its robe, dust, stars and one moth fall out | a clean ring sweeps out and the flames go out |

## 7. How to make the images
Every prompt is complete: paste one, get one image. Save each picture in `images/` with the name in [RESOURCES.md](RESOURCES.md), for example `010_Stage3_Frozen.png`.
1. **Normal look first (section 8).** For the Egg, Baby, Grown and Apex attach your four-armed star weaver reference as image 1.
2. Fix one thing per message, for example: "Make the sleeves twice as wide. Keep everything else identical."
3. **Count the arms.** Image tools often get this wrong. For the Apex write: "It has exactly four arms: one pair in front, one pair behind and higher, each with one hand with four fingers. Remove all others. Keep everything else identical." For the Grown the same with exactly two arms.
4. **Then the mutations (section 9).** Attach your finished normal picture of the same stage as image 1. This keeps it the same creature in all fifteen.
5. When you love one, paste this in the same chat to get the picture I build from. Its name ends in `_Clean`:

> Show exactly this creature again as a model sheet for a 3D artist: front three-quarter view, floating upright and relaxed, every arm held away from the body and stretched out to the side, no arm covering another, all hands open and empty, the robe hanging down straight. Keep the number of arms, every shape, ornament, colour and surface pattern identical. Show only the solid creature with empty space around it: no disc behind it, no rings, spheres, tools or other detached pieces, no particles, beams, smoke or floor effects. Even neutral studio light, plain mid-grey background.

(For an egg, replace the pose words with "upright on a plain floor".) The disc, spheres and tools get a picture of their own: "Show only the disc, spheres and tools of image 1, next to each other, nothing else, plain mid-grey background."

## 8. Normal look

**Egg: Orbit**
> Design a creature egg for a video game, the egg of the four-armed star weaver in image 1. Use the colours of image 1, moved toward night indigo, oracle violet and star gold. The shell is dark indigo glass, and deep in it real stars shine, joined by thin golden lines to pictures: a cup, a cat, a sandwich. Two thick golden rings, engraved with signs and small numbers, circle it, tilted against each other, and on each a small planet is sliding like a bead. On top sits a golden four-pointed star like a nightlight. Across its front runs a curved golden seam with long lashes: it is a closed eyelid, and it has just opened a finger's width; moon-lilac light comes out, the brightest point, and in it a curious edge of an eye. It floats over a small round star map of light. A tiny astronomer mouse with a telescope as long as itself is looking at Jupiter, and the egg is looking over its shoulder. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star gold and violet rim light, deep indigo night background.

*Animation and VFX:* The eye opens a slit, looks to the left. Nothing there. It looks at the mouse: ssh. Three seconds later a biscuit falls down on the left. The mouse looks at the biscuit, looks at the egg, writes it down.

**Baby: Mote**
> Redesign the four-armed star weaver in image 1 as a baby pet for a video game. Cute and funny. A round floating ball of soft night indigo velvet, no body, no arms, no legs, and nearly all of it is one single gigantic round eye, violet, with a golden star for a pupil and three thick lashes. Under it a tiny little mouth, astonished. Left and right of it float two very small hands in white gloves, not joined to anything, and the left one is just waving without having been asked, and the right one is holding it down. A pointed little nightcap with a golden star, slipped to one side. Three small golden stars with faces circle it and argue. In front of it stands a glass of milk, quite safe, in the middle of the table, and the baby is looking at it with horror, and with a cloth already in its hand: it knows something. The shine of the golden pupil is the brightest point. Eye-level three-quarter view, whole creature and both hands in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star gold and violet rim light, deep indigo night background.

*Animation and VFX:* It holds the cloth ready. It waits. It waits. Nothing happens. It breathes out, relieved, waves with the cloth, and knocks over the glass.

**Grown: Stargazer**
> Redesign the four-armed star weaver in image 1 as the young, stronger form of a pet for a video game. Clever and dangerous. A slender floating figure without legs in a long night indigo robe that ends in a point like the tail of a comet, the inside full of stars, golden hems with signs. A deep pointed hood, and in it nothing but darkness and one single, slanting, glowing violet eye with a golden pupil. Exactly two arms with sleeves as wide as trumpets, from which slim moon-lilac hands look out with long clever fingers. With one finger it is just drawing a line of golden light from star to star in the air, and the lines are forming a sword, and it already has an edge. The other hand is held up, palm to us: wait. One great golden ring with a scale turns round it, tilted. In front of it an arrow hangs in the air, stopped, it has taken hold of it two seconds before it was shot. The golden star at the tip of its drawing finger is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, exactly two arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star gold and violet rim light, deep indigo night background.

*Animation and VFX:* The enemy opens its mouth. It says the enemy's sentence along with them, the same words, same voice, bored. It yawns. It takes one step to the left. The lightning strikes on the right.

**Apex: Constellation Oracle**
> Redesign the four-armed star weaver in image 1 as the key art of a final boss pet for a video game. Huge, serene and overwhelming. A gigantic figure floats in the centre of the night, without legs, its robe of indigo and violet falling for miles and becoming the starry sky itself. Exactly four long arms in wide golden-edged sleeves, open like the hands of a clock: one hand weaves threads of golden light from star to star on an invisible loom, one holds a small blue planet between two fingertips, one turns a wheel of signs, and the last one, lowest, reaches out to us, open, friendly. A smooth moon-white mask with two closed eyes and the smallest smile, and above it a tall golden crown like a cathedral, and in the middle of the crown the third, the great eye, is open, violet, gold, enormous, the brightest point. Behind its back stands a round star map as large as a city gate, three golden discs with thousands of moving points and lines, turning against each other. Spheres of glass float round it, and in each of them one sees a moment: a birthday, a storm, a door. In one, quite small, we ourselves are looking at this picture. Low camera looking up, three-quarter view, whole body and disc in frame, exactly four arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star gold and violet rim light, deep indigo night background.

*Animation and VFX:* It lifts one finger. All stars stop. It looks at the enemy with the great eye, for a long time, and one closed eye loses a single tear of gold. It is sorry. It has seen it three hundred times, and it always ends in the same way. Four fingers. Three. Two.

## 9. Mutations
The creature gets the mutation from its first serving of the food, or from a lucky roll. It keeps the mutation and the power, and the mutation grows with it. Each one has a shared set of moves, colours and a gain moment, and then its own look and its own animation at every stage.

| # | Mutation | Food | Power from that food | Idea |
|---|---|---|---|---|
| 1 | Overgrown | Bread Crumb | Crumb Toss | It has four arms, and it would so much like a hug. It is a cactus. |
| 2 | Gilded | Taco | Shell Up | Everything it touches turns to gold. It has four hands, and its nose is itching. |
| 3 | Toxic | Banana | Slip Kick | Congratulations! You are the one millionth visitor. Do not click on it. It has already been clicked on. |
| 4 | Ancient | Noodles | Slurp | The great library burned down two thousand years ago. This one was out on loan at the time. Everybody else is overdue. |
| 5 | Frozen | Ice Cream | Frost Jab | It lives in a snow globe. It can see everything that is coming. Above all, that somebody is about to shake it. |
| 6 | Mecha | Hot Sauce | Pepper Burst | It has got four claws and has never won anything. It is always the one next to it. |
| 7 | Voidtouched | Sushi | Blade Roll | It is playing hide and seek. It has been counting since before you were born. It is at three. |
| 8 | Cosmic | Pizza | Cheese Wall | The universe is a record. Somebody has to turn it over now and then. |
| 9 | Prismatic | Energy Soda | Sugar Rush | Look into it and turn. There is one of it, or sixty-four, and they all wave. |
| 10 | Celestial | Dragon Fruit | Dragon Breath | The tooth fairy. People wondered why there are four hands. Have you any idea how many teeth there are? |
| 11 | Genesis | Golden Burger | Golden Age | Everything was there already. It just did not have a name yet. It has a roll of labels and four hands. |
| 12 | Supernova | Star Candy | Supernova | It blows stars out of glowing glass. Four hands, a long pipe, a great deal of feeling. It has never dropped one. Until just now. |
| 13 | Eclipse | Moon Cheese | Eclipse | It holds its hands in front of the moon. Look: a rabbit. A bird. A wolf. The wolf did not come from its hands. |
| 14 | Nebula | Nebula Smoothie | Nebula Veil | Ssh. It is asleep. All this here, the arena, the snacks, you: that is what it is dreaming. Do not wake it. |
| 15 | Singularity | Black Hole Donut | Event Horizon | It pulled a rabbit out of the hat. Then the rabbit pulled it in. |

### 9.1 Overgrown (Bread Crumb)
**It has four arms, and it would so much like a hug. It is a cactus.**

**Colours:** cactus green #3E9B4F, bloom pink #FF4F9A, glow lime #CBFF3F, terracotta #C9683C, desert sand #F0D29A.

**Everyday moves:** Idle: opens its arms; everybody has something else to do; closes them. Walk: hops in its pot. Run: tumbles like a tumbleweed. Eat: the food is on four spines; practical.

**Moment it gains the mutation (30 frames):** It gets a goose pimple, one spine, pling, two, two thousand (1-12), it swells up green and round with water, a flower pot closes round its hem (13-18), it is night, very quiet, and on its head opens, for one night only, the largest and most beautiful flower in the desert (19-30).

**Its powers:** Brain Wave becomes an embrace, seen from far away. The spines arrive first. Crumb Toss and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star on top, the two tilted rings round it, the opening like an eyelid in front and the small round disc it floats over, and change the rest as described. The shell is a fat round barrel cactus in the shape of an egg, thick green ribs, golden spines in neat stars. The two rings are two hoops of barbed desert vine with small pink buds on them. On top, instead of the star, sits one pink flower, still shut, rolled like an umbrella. The eyelid seam between two ribs has opened a slit, glow lime light and a very hopeful eye in it, the brightest point. The disc is a painted terracotta saucer with sand, a tiny ox skull and a sign: PLEASE WATER ON THURSDAY. A small balloon mouse has come up to it with its arms open. It is a balloon. It has stopped at one centimetre, and both of them are smiling very bravely. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark desert green background.

*Animation and VFX:* The mouse holds its breath. The egg pulls in its spines, all of them, very slowly, one after another. The mouse comes nearer. A sneeze is on its way. Hatch: a drop of water falls from the sky, plip, the ribs unfold like an accordion, the flower opens, and the mouse is somewhere up near the ceiling, pffft.

**Baby**
> Redesign the baby in image 1. Keep it a floating ball that is nearly all one huge round eye, with a very small mouth, two tiny hands floating free beside it without arms, and three small things circling it, and change the rest as described. Cute and funny. The baby is a small round cactus ball with one gigantic, wet, longing eye, soft white down between its golden spines, and a flower pot with a crack for trousers. Its two tiny hands in thick gardening gloves float to the left and right, wide open: hug? Everything it has hugged so far is stuck to it: a football, flat, a cushion, feathers coming out, a letter saying KEEP YOUR DISTANCE, three socks. The three things circling it are three brave bees with tiny helmets. In front of it stands, trembling, eyes shut, arms open, a hedgehog. A lime light has just gone on in the bud on its head, the brightest point. Eye-level three-quarter view, whole creature and both hands in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark desert green background.

*Animation and VFX:* The hedgehog takes the last step. Click, spines between spines, perfect, like two combs. Both open their eyes. Both had not known that this was possible. The bud goes pop.

**Grown**
> Redesign the young oracle in image 1. Keep it a slender floating figure without legs in a long pointed robe, with a deep hood, one single shining eye in it, two arms with wide sleeves and one great ring round it, and change the rest as described. Clever and dangerous. The hugger. A tall column cactus floats out of a sandstorm, robe of thick green ribs down to a point of roots, hood of cactus skin with spines as long as daggers standing off it like a crown of rays, and in the shade under it one narrow lime eye. The two arms with their wide sleeves of prickly pear pads are spread as far as they will go, slowly, and on the inside there are more spines than on the outside. A poncho, frayed, a necklace of tiny skulls made of sugar. The great ring round it is a lasso of thorny vine, turning, whistling. Pink flowers open along its shoulders, and each one shoots spines when it opens. Vultures sit on a sign in the background and hold up a score. The lime green water that glows in its chest, the only water for a hundred miles, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, exactly two arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark desert green background.

*Animation and VFX:* High noon. A tumbleweed rolls through between them. It takes a few steps. Its hands hover over its hips. It opens its arms. The enemy runs. It is quicker. Come here, you.

**Apex**
> Redesign the oracle in image 1 as the key art of a final boss pet. Keep it readable as the same giant floating figure without legs, with exactly four arms with wide sleeves, a calm mask with two closed eyes, one great open eye above it in a tall crown, one enormous round disc behind its back and spheres in orbit, and change the rest as described. Huge and overwhelming. The queen of one night. In a desert under a gigantic moon she has stood for a hundred years, arms open, and nobody came; tonight she blooms. A cactus as tall as a mountain floats over the dunes, its robe of endless green ribs, golden spines like lances in the moonlight, roots drinking from a star-filled oasis. Exactly four enormous arms, curved upward like candlesticks, are opened for the greatest embrace in the world, and in one of them owls nest, on one there are bells hanging, one carries a small adobe village, one is quite free, for us. A mask of white cactus wood with two closed eyes. Above it, as a crown, the flower is opening: a colossal white and pink night blossom, petal behind petal, as large as a stadium, lime fire on the stamens, and in its middle the great eye, wide open and wet with happiness, the brightest point. The disc behind its back is a sun stone of terracotta with a wreath of thousands of pink blossoms. Bats and moths circle it like stars. In front of it, tiny, with outstretched arms, stands a hedgehog with grey hairs. It has come back. Low camera looking up, three-quarter view, whole body and disc in frame, exactly four arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark desert green background.

*Animation and VFX:* The desert holds its breath. All spines sink, soft as grass. The hedgehog walks in. The arms close, one, two, three, four, so gently. A minute long nothing at all. Then the great eye opens, over its shoulder, and looks at the enemy, and all the spines go up again.


### 9.2 Gilded (Taco)
**Everything it touches turns to gold. It has four hands, and its nose is itching.**

**Colours:** touched gold #FFC21F, ivory marble #F3E9D6, royal purple #6B2FA0, ruby #D81E45.

**Everyday moves:** Idle: holds its hands well away from itself. Walk: everything it brushes against, ting. Run: ting ting ting ting. Eat: with a very long fork; ting; the fork; ting; the food; sighs; bites; tooth.

**Moment it gains the mutation (30 frames):** It touches a small golden coin with one finger, ting (1-12), it looks at its finger, touches its other hand with it, to check: oh (13-18), gold runs up its arms, over its robe, over the hood, and stops just before the eye, which looks down at it, squinting (19-30).

**Its powers:** Brain Wave becomes one outstretched finger. Boop. The enemy is a very valuable statue for a second, with a very silly face. Shell Up and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star on top, the two tilted rings round it, the opening like an eyelid in front and the small round disc it floats over, and change the rest as described. The shell is half ivory marble, half gold, and one can see how it happened: a glowing golden handprint in the middle, and from there the gold is running out in all directions, over the shell, over the two rings, over the star on top, which had been a real one. The eyelid seam has opened a slit, hot golden light, the brightest point, and one single gloved finger pointing out, very carefully, on the look-out for something it has not ruined yet. The disc is a purple velvet cushion, already half gold. All round it stand golden things, frozen: a golden apple with a bite in it, a golden butterfly that was just landing, a golden cup of golden tea, a golden mouse with a feather duster and a face that says: do not touch, I said. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep purple black background.

*Animation and VFX:* The finger touches the air. A golden drop of air falls down, ting. Hatch: the last bit of marble goes ting. Silence. It is stuck. From inside: knock knock. Then it bursts like a chocolate egg, golden foil, and in it sits the baby, both hands in the air: I haven't done anything.

**Baby**
> Redesign the baby in image 1. Keep it a floating ball that is nearly all one huge round eye, with a very small mouth, two tiny hands floating free beside it without arms, and three small things circling it, and change the rest as described. Cute and funny. The baby is still a soft purple ball with one huge eye, and it is trying so hard to keep it that way. It has put its two tiny dangerous golden hands into oven gloves, one oven glove is already gold, the other one is just going, from the thumb. A small crown, crooked, a purple bow tie. The three things circling it were three chicks, now they are three golden chicks, still circling, a bit heavier. It wants to pick a flower for somebody, a real, red one, the last one far and wide, and it has decided to do it with its mouth, lips stuck out, eye squeezed almost shut with concentration, hands far, far behind its back. Behind it all of the garden is golden, also the gardener. A golden fly sits on its eyelid. The glowing tip of its little finger, creeping out of the glove, is the brightest point. Eye-level three-quarter view, whole creature and both hands in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep purple black background.

*Animation and VFX:* It has got it! In its mouth! It is so glad. It claps its hands. Ting.

**Grown**
> Redesign the young oracle in image 1. Keep it a slender floating figure without legs in a long pointed robe, with a deep hood, one single shining eye in it, two arms with wide sleeves and one great ring round it, and change the rest as described. Clever and dangerous. It has got used to it. It has got to like it. A slim floating prince of solid gold in a robe of golden folds, royal purple inside, the hem dripping liquid gold, hood lined with rubies, and in it one cool golden eye that knows the price of everything. The two sleeves are pulled back, and both bare golden hands are raised, fingers spread, like a pianist's before the first chord. From the tips molten light drips and where it lands, it runs across the floor, and stones, puddles, a flying arrow, a raindrop, the shadow of a bird turn into gold in mid-movement. The great ring is a crown that has become too large. Around it stands his collection: twelve golden knights in terror, with price tags. One tag is still empty. The white-hot golden fingertip, held out toward us, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, exactly two arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep purple black background.

*Animation and VFX:* It takes off its ring, blows on its nails, polishes them. It strokes the sword of the enemy, admiringly, from the handle to the point. Ting. The enemy tries to lift it. It weighs four hundred kilos.

**Apex**
> Redesign the oracle in image 1 as the key art of a final boss pet. Keep it readable as the same giant floating figure without legs, with exactly four arms with wide sleeves, a calm mask with two closed eyes, one great open eye above it in a tall crown, one enormous round disc behind its back and spheres in orbit, and change the rest as described. Huge and overwhelming. In the end it had everything, and nobody to pass it the salt. A giant king of gold floats in the middle of a golden world without sound: golden forests, golden waves standing still, golden birds hanging in golden clouds, a golden sun that does not get warm. His robe is a waterfall of golden brocade, purple in the depths. Exactly four mighty golden arms in sleeves heavy with rubies: one hand has just touched the moon, and it is turning gold from one side, one hand holds a golden rose, one lifts a golden cup, and the last one, the lowest, is held far, far away from everything, behind his back, for it has got hold of something that he does not want to touch. An ivory mask with two closed eyes and a golden tear on each cheek. A crown like a burning city, and in it the great eye, a ruby and fire, the brightest point. The disc behind him is the largest coin of all, with his own face on it, looking away. Golden spheres circle him, in each something that he once loved. In front of his gigantic hem, tiny, stands a small living mouse with a feather duster and a real, red, slightly crushed flower, holding it up to him. Low camera looking up, three-quarter view, whole body and disc in frame, exactly four arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep purple black background.

*Animation and VFX:* He bends down, for the first time in a thousand years, the gold cracks. He takes the flower, in his lips. It stays red. The great eye closes, a drop runs out, falls, and where it lands, it is grass. Then he turns round to the enemy, and pulls off his gloves.


### 9.3 Toxic (Banana)
**Congratulations! You are the one millionth visitor. Do not click on it. It has already been clicked on.**

**Colours:** virus lime #A8FF1A, pop-up violet #9B3DFF, error pink #FF3B8D, screen black #0E0C16, warning yellow #FFE11F.

**Everyday moves:** Idle: a small window opens over its head: ARE YOU STILL THERE? Walk: jerks, lags, is suddenly two steps on. Run: loading 99 percent, 99 percent, 99 percent. Eat: accepts all cookies.

**Moment it gains the mutation (30 frames):** A little window opens over its head: UPDATE? YES or LATER; it presses LATER (1-12), five windows, fifteen, it presses, faster, with both hands, they cover it completely (13-18), black, a lime cursor blinks, and out of the stack of windows comes a slimy hand, and then three more: DOWNLOAD COMPLETE (19-30).

**Its powers:** Brain Wave becomes a wave of pop-ups. They stick to the enemy's face. The x for closing them is very small, and it moves. Slip Kick and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star on top, the two tilted rings round it, the opening like an eyelid in front and the small round disc it floats over, and change the rest as described. The shell is an old thick computer monitor in the shape of an egg, black, sticky, bubbling lime slime coming out of the fan slits. The two rings are two loading circles, violet, turning and turning. On top, instead of the star, a yellow warning triangle with an exclamation mark that is winking. The eyelid seam is a cracked screen, shining bright virus lime, the brightest point, with one pixel eye made of squares, looking for the camera, and it has found it. The disc is a mouse mat with a hole burnt in it. Around it hang little windows in the air: YOU HAVE WON, A PRINCE NEEDS YOU, 1 NEW EGG IN YOUR AREA. A tiny mouse, a real one, stands in front with a cable for a tail and has got a button in front of it, large, red, DO NOT PRESS, and it is a mouse, and it clicks, that is the only thing it can do. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* The mouse looks at the button. It looks at us. It sits on its paw. The paw comes out from under it. Click. Hatch: blue screen, a sad face, the sad face gets a mouth, and out of it, letter for letter, crawls the baby.

**Baby**
> Redesign the baby in image 1. Keep it a floating ball that is nearly all one huge round eye, with a very small mouth, two tiny hands floating free beside it without arms, and three small things circling it, and change the rest as described. Cute and funny. The baby is a round blob of lime slime with one gigantic pixel eye that is a little out of focus, and it only wants to help. Its two tiny hands are white cursor hands with a pointing finger, dripping, and it has just pointed at everything and opened it. The three things circling it are three loading dots. It wears a paper clip as a bow, and the paper clip has eyes and is giving tips: YOU LOOK AS IF YOU WERE WRITING A CRY FOR HELP. All round it, in the air, on the ceiling, on the cat, stick pop-up windows with its own proud face: HI! HI! HI AGAIN! It holds out a small window to us with two buttons, on one it says YES, and on the other one it says ALSO YES. The lime light of its blurry pupil is the brightest point. Eye-level three-quarter view, whole creature and both hands in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* One says no. It has a look for it. It cannot find it. The eye becomes a small turning circle. It turns for a long time. Then: HI!

**Grown**
> Redesign the young oracle in image 1. Keep it a slender floating figure without legs in a long pointed robe, with a deep hood, one single shining eye in it, two arms with wide sleeves and one great ring round it, and change the rest as described. Clever and dangerous. It knows your password. It is the name of your cat. A hooded figure out of black glass and running lime code slime, half of it three centimetres further to the left than the rest, floats out of a screen that has been stretched like chewing gum; the robe breaks up into falling squares at the hem, dripping, burning small holes. In the hood only a lime eye, a lens, that goes in and out of focus, a red recording dot next to it. The two sleeves are full of violet and pink windows which stand out like razor-sharp feathers, and the long fingers are typing on the empty air, sparks flying. The great ring round it is a chain of padlocks, all of them open. In a window behind it, very small, one sees us, from the back. One hand has just taken hold of the edge of the picture and is pulling it into the bin. The lime-hot skull chip in its chest, with a grin of contacts, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, exactly two arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* Everything stops. The enemy too, one leg in the air. The eye goes round the enemy, takes an outline, dotted. Cut. It floats over to the other side. Paste. Paste. Paste. It looks at the four enemies, chooses the weakest one.

**Apex**
> Redesign the oracle in image 1 as the key art of a final boss pet. Keep it readable as the same giant floating figure without legs, with exactly four arms with wide sleeves, a calm mask with two closed eyes, one great open eye above it in a tall crown, one enormous round disc behind its back and spheres in orbit, and change the rest as described. Huge and overwhelming. The internet has a cellar, and this is what lives there, and it has seen all your holiday photographs. A titan of slime and light towers in a hall of black server cabinets, as high as skyscrapers, each of them covered in glowing lime mould, millions of cables running into its robe like roots, and the robe is a waterfall of windows, thousands, violet, pink, yellow, all blinking, all shouting. Exactly four gigantic dripping arms: one hand types, one hand clicks away the moon, a small x in the corner, one hand holds a burning satellite, one hand scrolls the sky upward. The mask is a cracked screen with two sleeping crosses for eyes and a smile that has been loaded only to half. In the crown of aerials and sirens blazes the great eye, a lens, lime, with a red dot, the brightest point. The disc behind its back is a gigantic loading circle, 99 percent, since the beginning of the world. Spheres circle it, bubbles of slime with crying emojis inside. And in the very middle of the disaster stands a small real mouse with a fire extinguisher, and it has found the plug. It is as big as a house. Low camera looking up, three-quarter view, whole body and disc in frame, exactly four arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* 99. The mouse puts its shoulder against the plug. 99. All the windows turn round to it: ARE YOU SURE? The mouse is sure. 99. The titan lifts one finger, politely, slowly: one moment please. 100.


### 9.4 Ancient (Noodles)
**The great library burned down two thousand years ago. This one was out on loan at the time. Everybody else is overdue.**

**Colours:** burnt papyrus #C99A5B, ink black #1D1512, column marble #E8DEC9, ghost aqua #49F0DA, seal red #A8281E.

**Everyday moves:** Idle: reads, one hand turns the page, one hand says ssh. Walk: on a sliding ladder, without rails. Run: no running in the library. Eat: stamps the date on it first.

**Moment it gains the mutation (30 frames):** Ash flakes drift down, each with one single letter on it (1-12), they come together, a word, a sentence, a page, it is wrapped in papyrus, up to the eye (13-18), thump, thump, thump, thump, four stamps, a pair of spectacles falls into place, dust, and out of the dust, terribly quiet: ssh (19-30).

**Its powers:** Brain Wave becomes a long, long sentence in golden letters. It hits the enemy at the full stop. Slurp and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star on top, the two tilted rings round it, the opening like an eyelid in front and the small round disc it floats over, and change the rest as described. The shell is a bundle of a hundred scrolls, tied together tightly to an egg with a red cord and a seal, the edges burnt, still glowing in places. The two rings are two bands of moving writing, golden ink, one running to the left, one to the right, arguing with each other. The star on top is an oil lamp of green bronze with an aqua flame. The eyelid seam is a slit between two pages, ghost aqua light shines out, the brightest point, and an eye that is reading what is written on the inside. The disc is a stack of clay tablets, on the topmost one it says: OWL, CROSSED OUT, EGG. A tiny owl with four pairs of spectacles on top of one another sits at a tiny desk with a tiny lamp, behind a sign SILENCE, and has just heard somebody breathe. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* The owl lifts one eyebrow. The flame burns more quietly. In the egg somebody turns a page, very carefully; it crackles. The owl closes its eyes: not again. Hatch: the seal breaks, a hundred scrolls roll off at once in all directions, down the stairs, tock tock tock tock, and in the middle sits the baby and is finished with the book.

**Baby**
> Redesign the baby in image 1. Keep it a floating ball that is nearly all one huge round eye, with a very small mouth, two tiny hands floating free beside it without arms, and three small things circling it, and change the rest as described. Cute and funny. The baby is a round ink-black ball with one huge eye that has got rings under it: it has read all night with a torch under the blanket, the blanket is a page of papyrus, and it is still wearing it as a cape. Its two tiny hands in ink-stained gloves are holding a book as large as a door, upside down, and it is thrilled. The three things circling it are three small letters which have fallen out, an A, a tiny O and a question mark, and they are looking for their sentence. A little burnt nightcap with a tassel. A bookworm with a monocle looks out of the book's back and turns the pages. On its forehead is stamped: BACK BY 14 MARCH, 47 BEFORE. The aqua glow of the page in its face is the brightest point. Eye-level three-quarter view, whole creature and both hands in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* It gets to the exciting bit. The eye goes wider. It holds the hands in front of the eye. It reads through the fingers. The last page. It is missing. Slowly it looks at the bookworm. The bookworm has stopped chewing.

**Grown**
> Redesign the young oracle in image 1. Keep it a slender floating figure without legs in a long pointed robe, with a deep hood, one single shining eye in it, two arms with wide sleeves and one great ring round it, and change the rest as described. Clever and dangerous. There is a fee. A tall floating figure out of scrolls, winding round it, rustling, never stopping, burnt at all edges and glowing there, on them in black ink all the names of those who have not brought something back. The hood is an enormous opened book with leather covers, its pages like feathers, and in the fold in the middle one severe aqua eye behind half a pair of spectacles. Two sleeves like quivers, full of quills, and in one hand a bronze stamp as heavy as a hammer, letters burning white-hot on it: OVERDUE; the other hand lies on its lips, one finger, long, ink-black. The great ring is a revolving shelf, books flying out with teeth of paper. Letters are falling off the wall and gathering behind it to a word that one does not want to read. The owl sits on its shoulder and has got the card index. The white-aqua stamp is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, exactly two arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* The enemy's card. It lets its finger run down it. It stops. It looks over the rim of its glasses. A picture book, with a duck. Fourteen years. The owl shakes its head, slowly, right round.

**Apex**
> Redesign the oracle in image 1 as the key art of a final boss pet. Keep it readable as the same giant floating figure without legs, with exactly four arms with wide sleeves, a calm mask with two closed eyes, one great open eye above it in a tall crown, one enormous round disc behind its back and spheres in orbit, and change the rest as described. Huge and overwhelming. Every book that was ever burnt has come here to be read. A gigantic floating librarian of papyrus, marble and night fills a round hall without a ceiling, whose walls are shelves, balconies, ladders, up to the stars, millions and millions of scrolls, all with blackened edges, all glowing. The robe falls like a stream of pages, written on, more being written while it falls. Exactly four long arms: one hand writes with a burning quill, one hand puts a star between two pages as a bookmark, one holds a tiny flame, the very one, tamed, in a lantern, and one is held out with the palm up: your book, please. A mask of cracked marble, two closed eyes, ink tears. In the crown, a small temple with columns, burns the great eye, aqua, with rings of writing in it like a tree's, the brightest point. The disc behind its back is a gigantic round reading window whose pictures tell all the stories at once. Spheres of glass float round it, and in each sleeps a story nobody remembers. Dust like gold. Deep down, at a very small desk, sits the owl, spectacles pushed up, and is crying a little, for somebody has just come in, a child, wet from the rain, holding a picture book with a duck in it with both hands. Low camera looking up, three-quarter view, whole body and disc in frame, exactly four arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* The stamp comes down from the stars, very slowly. The child shuts its eyes. Tock, quite softly. RETURNED. All through the hall, shelf by shelf, millions of pages breathe out. The great eye turns to the enemy. The lantern goes on. Ssh, says everything.


### 9.5 Frozen (Ice Cream)
**It lives in a snow globe. It can see everything that is coming. Above all, that somebody is about to shake it.**

**Colours:** globe ice #8EDBFF, midnight blue #12265C, snow white #FAFDFF, scarf red #E8343F, tiny-window amber #FFBE55.

**Everyday moves:** Idle: snow falls in it; it holds out a hand; one flake; look. Walk: the whole globe rolls, it stays upright inside, mostly. Run: snowstorm. Eat: the food arrives with snow on it.

**Moment it gains the mutation (30 frames):** A glass ball comes down over it, gloop, water rises in it, glittering (1-12), it taps against the glass from inside; hello?; a gigantic hand takes the lot (13-18), shake, shake, shake, everything is white; it settles; it is winter; a small house is standing there with a light on, and it seems to have lived there for ever (19-30).

**Its powers:** Brain Wave becomes a shaken world: the arena lies on its head for a second, and when everything has come down, there is snow on the enemy, and a carrot. Frost Jab and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star on top, the two tilted rings round it, the opening like an eyelid in front and the small round disc it floats over, and change the rest as described. The shell is a snow globe in the shape of an egg, thick clear glass on a carved wooden foot with a little key for the music. Inside a tiny village by night, amber windows, one of them just being opened, fir trees, thick glittering flakes. The two rings are two garlands of ice with small bells. The star on top is the star of a Christmas tree which has gone through the glass. The eyelid seam is the horizon in there: behind the tiny hills something opens, cyan-white, enormous, the brightest point, and the village believes that is the moon, but it has lashes. The disc is a crocheted doily. A tiny penguin in a red scarf stands outside, paws on the glass, breath on it. Inside, in the same place, stands another tiny penguin in a red scarf, paws on the glass. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* The penguin outside waves. The one inside waves. The one outside puts its hand in its pocket, fetches a biscuit. The one inside has not got one. The one outside looks at it. It breaks the biscuit, puts one half down in front of the glass. Hatch: crack, one star in the glass, gurgle, it all runs out, and the baby sits in the puddle with a house on its head, light on.

**Baby**
> Redesign the baby in image 1. Keep it a floating ball that is nearly all one huge round eye, with a very small mouth, two tiny hands floating free beside it without arms, and three small things circling it, and change the rest as described. Cute and funny. The baby is a small snow globe, and it has not worked out that it had better not laugh. A round glass ball with water in it, in the middle of it swims one huge blue eye, and when it wobbles, it snows. It has giggled, and now it can see nothing at all: a complete blizzard, flakes up to the lashes, and it is wiping the glass with its two tiny hands in red mittens, from outside, the wrong side. A little wooden foot with a wind-up key, a woolly hat with a bobble on the glass. The three things circling it are three snowflakes, each quite different, and they are extremely proud of that. In its water stands a very small snowman, holding on to an eyelash. The amber window of the tiny house beside its pupil, still on, is the brightest point. Eye-level three-quarter view, whole creature and both hands in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* The flakes settle. It can see again! It sees us. It is so glad. It jumps up. Blizzard. The snowman puts up its collar.

**Grown**
> Redesign the young oracle in image 1. Keep it a slender floating figure without legs in a long pointed robe, with a deep hood, one single shining eye in it, two arms with wide sleeves and one great ring round it, and change the rest as described. Clever and dangerous. It has shaken you already, you just have not noticed which way is up. A slender figure of blue glass and black winter night, robe like a frozen waterfall with small lit villages in its folds, the hood a cracked glass dome, water dripping out and freezing to blades, and behind the crack one ice-blue eye, very large, distorted by the bend in the glass. Two sleeves full of storm, out of which slim frost-white hands look, and between them, without touching it, it is holding a small snow globe, turning, and in the globe stands the arena, and in the arena stands the enemy, tiny, looking up. The great ring is a wreath of icicles, turning like a circular saw. All round everything is just beginning to float upward: stones, snow, a frightened penguin with its scarf. A red scarf cuts through the blue like a wound-up flag. The little globe, cyan-white, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, exactly two arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* It holds it up to its eye. The enemy sees a gigantic eye in the sky. It smiles. It lays its second hand on it. It shakes it, once, politely, to try it out.

**Apex**
> Redesign the oracle in image 1 as the key art of a final boss pet. Keep it readable as the same giant floating figure without legs, with exactly four arms with wide sleeves, a calm mask with two closed eyes, one great open eye above it in a tall crown, one enormous round disc behind its back and spheres in orbit, and change the rest as described. Huge and overwhelming. Somebody put the most beautiful evening in the world into a glass, so that it would stay. It has stayed. It wants to go on, now. A snow globe as large as the sky, and in it, taller than the mountains, floats the Oracle of winter: robe of glacier and northern light, thousands of tiny windows, amber, along the hem, whole towns, steam trains, frozen lakes with lanterns. Exactly four long arms in sleeves of falling snow: one hand hangs out the stars, one hand holds a sleeping village like a bird's nest, one winds up a gigantic silver music-box key in the horizon, one is laid flat against the inside of the glass, enormous, fingers spread, right in front of us. A mask of white ice, two closed eyes with frost on the lashes. A crown of ice palaces, in it the great eye, blue-white, clear as January, the brightest point. The disc behind its back is a frozen clock without hands. Spheres circle it, smaller snow globes, in each a different evening. Over all of it the curve of the glass with a highlight, and one hair-thin crack, which begins under its hand. Right in front, on our side, stands a penguin in a red scarf, and has laid its flipper against the hand. Low camera looking up, three-quarter view, whole body and disc in frame, exactly four arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* The music gets slower. Pling. Pling. The key stops. In the silence the crack goes on, a centimetre, two, tick. The penguin steps back. The Oracle draws a breath, for the first time, glass mists over. And pushes. And all that winter, all that was in there, comes out in one go.


### 9.6 Mecha (Hot Sauce)
**It has got four claws and has never won anything. It is always the one next to it.**

**Colours:** arcade red #FF2A3C, chrome #DDE7EF, neon cyan #22E1FF, plush yellow #FFD433, cabinet black #14161F.

**Everyday moves:** Idle: plays its own little tune; the lamps run round. Walk: jerk left, jerk left, a bit too far, jerk right. Run: 5, 4, 3, 2, 1. Eat: goes down, takes hold, lifts, aah; it drops it just before.

**Moment it gains the mutation (30 frames):** A coin falls, clink, from somewhere; it looks at itself; a coin slot (1-12), glass panes shoot up round it, lamps, a tune, much too fast (13-18), chrome hands on cables come down from above, open, take hold of its arms, drop them, take hold of them again, click: and it lights up from top to bottom: PLAY? (19-30).

**Its powers:** Brain Wave becomes a gigantic claw from above. It has got the enemy! It lifts the enemy! It gets to the edge. Oh. Pepper Burst and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star on top, the two tilted rings round it, the opening like an eyelid in front and the small round disc it floats over, and change the rest as described. The shell is a glass capsule from a capsule machine, in the shape of an egg, lower half arcade red, upper half clear. The two rings are two chasing light strips in cyan and pink. The star on top is a small chrome claw on a cable, opening and closing. Inside it lies a mountain of plush animals, and between a plush banana and a plush pig a real, bright eye has opened, cyan, the brightest point, trying to look like plush. The disc is a coin tray with one lonely coin. A tiny raccoon in a jacket, a mountain of empty coin rolls beside it, both paws on the joystick, tongue out, is on its four hundredth go. Its little son is asleep on its back. A sign: EVERYONE WINS, small print: NOT YOU. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong neon cyan with small pink accents rim light, dark steel blue background.

*Animation and VFX:* The claw goes down. It touches the ear of the egg. The raccoon stops breathing. It lifts it. It lifts it! The edge. The edge. It slips. Hatch: the raccoon lays its head on the button. That is the wrong button. Clonk, the flap opens, the egg rolls out, breaks, and the baby looks up: did I win?

**Baby**
> Redesign the baby in image 1. Keep it a floating ball that is nearly all one huge round eye, with a very small mouth, two tiny hands floating free beside it without arms, and three small things circling it, and change the rest as described. Cute and funny. The baby is a small round claw machine, red, shiny, with a glass front, and the glass front is its one gigantic eye; behind it lie plush stars. Its two tiny hands are little chrome claws with three fingers, on thin spiral cables, and it is trying to pick up a biscuit from the floor. The left claw has got hold of the right claw. The three things circling it are three coins. Little lamps blink round its eye like lashes, a red and white awning as a cap. Around it lie the things it has caught so far, properly labelled: AIR, AIR, AIR, A HAIR. The biscuit lies there, quite undamaged, with a face, and is asleep. Its tune plays much too fast because it is excited. The cyan lamp in its pupil is the brightest point. Eye-level three-quarter view, whole creature and both hands in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong neon cyan with small pink accents rim light, dark steel blue background.

*Animation and VFX:* The claw goes down, very slowly, eye shut. Click. It has got something. It has got something! It opens the eye: its own nose lamp. It is happy. It is the best thing it has ever won.

**Grown**
> Redesign the young oracle in image 1. Keep it a slender floating figure without legs in a long pointed robe, with a deep hood, one single shining eye in it, two arms with wide sleeves and one great ring round it, and change the rest as described. Clever and dangerous. Insert coin to survive. A tall floating machine in a robe of black steel plates and red lacquer, edges running with neon light, cables for hems, hissing, under the hood a round glass dome like a cockpit with one single burning cyan lens. The two arms, wide sleeves like turbine housings, end in chrome claws with three fingers, each as large as a car, unbelievably fast, sharpened. The great ring is a rail on which more claws are running round it on steel ropes, opening and shutting, clack, clack, clack. Its breast is a glass case with its collection: swords, shields, a boot, a knight still in it, knocking. A red number on its forehead counts down: 05. A laser cross dances over the enemy, over his chest, his knee, the coin in his pocket. Plush bears with missing eyes hang on its belt. The countdown is burning red but the plasma heart behind the glass, white-cyan, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, exactly two arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong neon cyan with small pink accents rim light, dark steel blue background.

*Animation and VFX:* 05. The claw swings to the left. 04. A bit back. 03. The enemy steps aside. 02. The claw steps aside too. 01. It has learned a great deal from all these failures. 00.

**Apex**
> Redesign the oracle in image 1 as the key art of a final boss pet. Keep it readable as the same giant floating figure without legs, with exactly four arms with wide sleeves, a calm mask with two closed eyes, one great open eye above it in a tall crown, one enormous round disc behind its back and spheres in orbit, and change the rest as described. Huge and overwhelming. The last machine in the last arcade, and it has saved up everything that ever fell out of a claw. A colossal floating engine of chrome, black steel and red neon hangs over a city of slot-in lights, higher than the towers: its robe is a cascade of glass cases, thousands, all lit, full of plush animals, ships, houses, small stars, a moon with a price tag. Exactly four gigantic crane arms, turbine sleeves roaring, chrome claws with three fingers: one is lifting a whole skyscraper, gently, people waving, one has got a cloud and is losing it, one is holding a comet by the tail, the last one hangs directly above us, open, its shadow round our feet. A mask of white enamel, two closed eyes with painted lashes and a doll's smile. In the crown, a big wheel of bulbs and loudspeakers, the great eye, a lens as large as a pond, white-cyan, the brightest point. The disc behind its back is a turning wheel of fortune made of steel, all sectors saying: NEARLY. Spheres circle it: capsules, in each one a prize nobody ever got. Down below on a box of coins stands a raccoon, grown old, in the same jacket, its big son beside it, and it is holding up its last coin. Low camera looking up, three-quarter view, whole body and disc in frame, exactly four arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong neon cyan with small pink accents rim light, dark steel blue background.

*Animation and VFX:* Clink. All lamps in the city go out. One single tune. The gigantic claw comes down, slowly, over all the prizes, over all the years, takes a very small plush banana, lifts it, trembles. It gets to the edge. It trembles. It puts it into the raccoon's paws. JACKPOT. All sirens. And then all four of them reach for the enemy, and this time nothing slips.


### 9.7 Voidtouched (Sushi)
**It is playing hide and seek. It has been counting since before you were born. It is at three.**

**Colours:** playground black #09080E, eye magenta #FF2A93, wallpaper violet #3D2160, chalk white #E9E2F2.

**Everyday moves:** Idle: hands over its eye; a whisper: four. Walk: you hear counting, now from the other room. Run: a door shuts, a giggle. Eat: it puts the food on the floor, turns round, counts, looks: found you.

**Moment it gains the mutation (30 frames):** It holds its hands in front of its eye and counts: ten, nine (1-12), it gets dark, more hands come from behind, out of the black, and hold the eye shut as well, two, four, too many (13-18), two, one; all the hands go away; there is no eye there; it opens in a quite different place, behind us: ready or not (19-30).

**Its powers:** Brain Wave becomes one word, quite quietly, in the enemy's ear, from very close: found. Blade Roll and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star on top, the two tilted rings round it, the opening like an eyelid in front and the small round disc it floats over, and change the rest as described. The shell is black like the space under a staircase, smooth, and it is held by hands: small, long, chalk-white hands of shadow, one over the other, all fingers closed, all covering the place where the eyelid seam is. The two rings are two skipping ropes, turning in the dark by themselves, tock, tock. The star on top is a paper star, cut out by a child. Between two fingers a slit has been left, on purpose, hot magenta light in it, the brightest point: it is cheating. The disc is a hopscotch in chalk, whose squares go 1, 2, 3, 3, 3, 3. A row of small shoes stands beside it, all pairs, very tidily. A tiny ghost, a real one, with a sheet over its head, is hiding behind the egg, holds a finger to its lips, trembling: do not say that I am here. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Seven, whispers the egg. Tock. Six. The ghost looks for a better place. All places are taken. In each somebody is sitting already, very still, for a very long time. Hatch: one. The hands open like a flower. Empty. A small tug at your sleeve.

**Baby**
> Redesign the baby in image 1. Keep it a floating ball that is nearly all one huge round eye, with a very small mouth, two tiny hands floating free beside it without arms, and three small things circling it, and change the rest as described. Cute and funny. The baby is so good at this. A round ball of black fluff that has put its two tiny chalk-white hands before its one huge eye, and believes that nobody can see it now. It is standing in the middle of the room, under a lamp. Its little mouth is pressed tight, it is shaking with giggles. The three things circling it are three small paper stars, and they are also holding their hands before their eyes. A party hat. But at the back of its head, out of the fluff, hangs a second pair of hands it knows nothing about, longer, and they are not covering anything, they are waving at us, slowly, then one of them puts a finger where a mouth would be. On the wall behind it a chalk list: FOUND, and very many lines. The hot magenta that shines pink and bright through between its fingers is the brightest point. Eye-level three-quarter view, whole creature and both hands in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* It opens two fingers, only a crack. It sees us! It shuts them again quickly. It is so happy that we are playing along. The hands behind it have moved a little further forward.

**Grown**
> Redesign the young oracle in image 1. Keep it a slender floating figure without legs in a long pointed robe, with a deep hood, one single shining eye in it, two arms with wide sleeves and one great ring round it, and change the rest as described. Clever and dangerous. Turn round. No. Better not. A tall, narrow figure of folded shadow stands with its face to a wall, forehead against its two arms, like a child counting at a tree, wide black sleeves hanging down to the floor and going on on the floor, up to our feet. The robe is wallpaper, violet, old, with a pattern of doors, and one of them is ajar. The hood has two sides: at the front it is hidden, at the back, there where the back of a head should be, one magenta eye is opening, vertical, wide, delighted. The great ring round it is made of small chalk-white hands, hand in hand, playing ring-a-ring o' roses, and one place is free. Scratches on the wall: 3, 3, 3, 2. All the lamps in the corridor behind us have gone out as far as here. The eye is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, exactly two arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Two, it says, into the wall. Somewhere a cupboard door creaks, that was the enemy. The head does not move. The eye does. It winks. One.

**Apex**
> Redesign the oracle in image 1 as the key art of a final boss pet. Keep it readable as the same giant floating figure without legs, with exactly four arms with wide sleeves, a calm mask with two closed eyes, one great open eye above it in a tall crown, one enormous round disc behind its back and spheres in orbit, and change the rest as described. Huge and overwhelming. Everybody has been found by now, only you are left. The night is a nursery without walls, and in its middle, higher than all the houses, crouches the great child, that never had to go in: a giant of shadow in a robe of violet wallpaper, thousands of little doors in it, all open a crack, in each something is holding its breath. Exactly four arms, endlessly long, in black torn sleeves: two chalk-white hands lie over the mask, covering it, like good children do; the third is lifting off the roof of a house, carefully, and is looking what is in there; the fourth comes from the other side, quite low, along the ground, and has got the finger-tips already in the picture. Between the fingers on the mask one sees that it is smiling. In the crown, a wreath of crooked paper stars and swings that are swinging, the great eye is open, magenta, bright, sleepless, full of love, the brightest point. The disc behind its back is a gigantic merry-go-round, turning without a sound, all horses facing backward. Spheres circle it, lamps with something in them: the last glance of each one it has found. Below, in the middle of the bright magenta beam, stands a tiny ghost with a sheet, has taken all its courage, touches the giant's hem with one finger and calls out: home! Low camera looking up, three-quarter view, whole body and disc in frame, exactly four arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Everything stops. The merry-go-round stops. The great eye looks down at the small finger on its hem. Those are the rules. It thinks for a very long time. A hand comes, strokes the sheet. Then it turns round, puts its hands before its eyes. A new game. Ten, it says, and the enemy starts running.


### 9.8 Cosmic (Pizza)
**The universe is a record. Somebody has to turn it over now and then.**

**Colours:** vinyl black #0D0B18, galaxy violet #7A4DFF, neon rose #FF5FB0, comet cyan #56DCFF, label gold #FFCF4A.

**Everyday moves:** Idle: nods to something that only it can hear. Walk: on the off-beat. Run: fast forward, squeaky. Eat: samples it: nom, nom, no-no-no-nom.

**Moment it gains the mutation (30 frames):** A crackling, as before a song (1-12), a black disc with stars in the grooves slides in under it, the arena begins to turn (13-18), it puts on headphones as large as two moons, one hand on the galaxy, one in the air, wait, wait: and drops it (19-30).

**Its powers:** Brain Wave becomes a scratch. The enemy goes back three steps, forward two, back three, on the beat, and is not at all happy about it. Cheese Wall and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star on top, the two tilted rings round it, the opening like an eyelid in front and the small round disc it floats over, and change the rest as described. The shell is a round, egg-shaped loudspeaker of black lacquer and stardust, a deep membrane inside, trembling. The two rings are two records with galaxies in the grooves, tilted, turning in opposite directions. The star on top is a real one with a needle, it is the pick-up. The eyelid seam lies across the membrane, half open, violet-white light in time with the bass, the brightest point, an eye behind it in the middle of the best bit, half shut with pleasure. The disc is a turntable with a golden label: SIDE A, 13 BILLION YEARS. Small planets hop on the membrane like grains of rice. A tiny neighbour, a very old moon in a dressing gown with a nightcap, has come up and is knocking on it with a broom: do you know what time it is? Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong comet cyan and rose rim light, black indigo background.

*Animation and VFX:* Boom. The planets hop. Boom. The moon knocks. Knock. Boom. Knock. Boom, knock. The moon stops. It looks at the broom. Its foot moves. Hatch: the bass falls away, one second nothing, everyone looks up, and on the one the baby bursts through the membrane.

**Baby**
> Redesign the baby in image 1. Keep it a floating ball that is nearly all one huge round eye, with a very small mouth, two tiny hands floating free beside it without arms, and three small things circling it, and change the rest as described. Cute and funny. The baby wears headphones that weigh more than it does, and is therefore hanging upside down in the air. A round, velvety black ball with little stars, one gigantic eye in rose and cyan like a record label, lid half lowered, very relaxed. Its two tiny hands in white gloves are on two small glowing planets, a blue one with a ring and a red one, and it is scratching them: wicka wicka. On the blue one the sea is going to and fro, tiny ships too. The three things circling it are three notes with sunglasses. A golden chain with a pizza slice. Behind it, a tower of loudspeakers made of biscuit boxes and one shoe. The old moon in its nightcap is standing next to it, has one of the headphones on its ear, and nods, very slowly, its face completely unmoved. The white-violet spark under its finger, where it touches the planet, is the brightest point. Eye-level three-quarter view, whole creature and both hands in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong comet cyan and rose rim light, black indigo background.

*Animation and VFX:* Wicka. Day. Wicka. Night. Wicka wicka, day night day. On the planet there somebody is trying to have breakfast. The moon: again, that bit.

**Grown**
> Redesign the young oracle in image 1. Keep it a slender floating figure without legs in a long pointed robe, with a deep hood, one single shining eye in it, two arms with wide sleeves and one great ring round it, and change the rest as described. Clever and dangerous. This one goes out to the enemy. A slim floating figure in a robe of black vinyl with shimmering grooves in which tiny suns are running, the hem swinging like a cape on the turn. Deep hood, on it two headphones like small neutron stars in rose and cyan, underneath in the dark one eye, a spinning record, with a gleam that goes round. The two sleeves are pushed up, one hand with stretched fingers presses down a turning galaxy, sparks of stars spraying off it, the other one lifts the needle: a comet, burning, thin as a scalpel. The great ring is a sound wave that has become solid, spikes, sharp, jumping up on every beat. Loudspeakers grow out of the floor behind it, their membranes black holes, everything loose hops. The enemy's own heartbeat can be seen on a small display. It is just being matched. The comet needle on the groove is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, exactly two arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong comet cyan and rose rim light, black indigo background.

*Animation and VFX:* It takes one of the headphones off its ear. Listens to the enemy. Bumm, bumm, bumm. It nods. It turns a little knob to the right. Bummbummbummbumm.

**Apex**
> Redesign the oracle in image 1 as the key art of a final boss pet. Keep it readable as the same giant floating figure without legs, with exactly four arms with wide sleeves, a calm mask with two closed eyes, one great open eye above it in a tall crown, one enormous round disc behind its back and spheres in orbit, and change the rest as described. Huge and overwhelming. In the beginning there was a crackle. A being of night, larger than galaxies, floats behind the greatest turntables there are: under its hands turn two spiral galaxies, each with a hundred billion stars in its grooves, glittering violet, rose and gold, seen from the side like records, and it sets the needle, a quasar, blue-white and blazing. Its robe is deep space, sound waves of coloured gas run through it like an equaliser as high as light years. Exactly four arms in wide sleeves lined with stars: one hand on the left record, one on the right, one is turning the big golden knob on which it says TIME, and one points straight up, and a trillion suns wait for it to come down. A calm black mask, two closed eyes, headphones like two ringed planets. In the crown, a skyline of glowing loudspeaker towers, the great eye: a turning label of gold, white fire in the hole in the middle, the brightest point. The disc behind it is the universe itself, side A, only one last thin groove is left. Spheres are bobbing: planets, on all of them somebody is dancing. On a tiny balcony sits an old moon in a dressing gown with a broom, on its knees a sign in shaky writing: LOUDER. Low camera looking up, three-quarter view, whole body and disc in frame, exactly four arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong comet cyan and rose rim light, black indigo background.

*Animation and VFX:* The needle runs into the last groove. Krrk. Krrk. Krrk. Silence in the entire universe. All look up. It lifts it off. It takes the universe at the edge, with two fingers, blows the dust from it, turns it over. Side B. The finger comes down.


### 9.9 Prismatic (Energy Soda)
**Look into it and turn. There is one of it, or sixty-four, and they all wave.**

**Colours:** mirror white #FFFFFF, red #FF2D45, orange #FF8A1C, yellow #FFE22E, green #25E070, blue #2A8CFF, violet #A03BFF.

**Everyday moves:** Idle: turns by one click, everything falls into a new pattern. Walk: goes in six directions, arrives. Run: a tumbling of colours. Eat: six mouths, one biscuit, arguments.

**Moment it gains the mutation (30 frames):** It looks into a small tube, turns it, oh! (1-12), from the other end an eye looks in, its own, turns too (13-18), click, it falls to pieces, click, the pieces lie in a star, click, a flower, click, a face with six eyes, click, and there it stands, and each time it moves there is another one (19-30).

**Its powers:** Brain Wave becomes a kaleidoscope round the enemy's head. There are six of the enemy now. All six are hit. Sugar Rush and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star on top, the two tilted rings round it, the opening like an eyelid in front and the small round disc it floats over, and change the rest as described. The shell is a fat brass and leather kaleidoscope tube, rounded to an egg, engraved, with a round glass lid. The two rings are two brass wheels with notches for turning, on them glass beads in every colour. The star on top is a real star-shaped mirror splinter. The eyelid seam in front stands open, blinding white light streams out and falls apart into a perfect six-fold star of red, orange, yellow, green, blue and violet on the floor, the brightest point, and in the middle of it one eye. The disc is a mirror, in which the egg is standing on its head and does something slightly different. A tiny magpie with a loupe in its eye sits there, a sack on its back, and is trying to decide which one it steals; there are six of the magpie, and one of them has already got a bead in its beak. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Click, by one notch. All beads fall over each other, tinkling, and lie there, perfect. The magpie: that one. Click. That one! Click. Hatch: the wheel spins wildly, a storm of colours, crash, a shower of splinters, and every splinter is a baby. They all bump into each other: plop, one.

**Baby**
> Redesign the baby in image 1. Keep it a floating ball that is nearly all one huge round eye, with a very small mouth, two tiny hands floating free beside it without arms, and three small things circling it, and change the rest as described. Cute and funny. The baby has met itself, and they get on splendidly. A round ball of cut coloured glass, one huge eye in it whose iris is a six-pointed star that keeps falling into a new pattern, blinking with a click. Its two tiny hands are playing pat-a-cake with two tiny hands coming out of a mirror; it has not quite understood who belongs to whom, and the mirror baby is cheating. The three things circling it are three glass beads, a red, a yellow, a blue, and wherever they overlap, there are three more. A paper crown out of sweet wrappers that you can see through. It is standing with one half outside a mirror and one half inside, and so it is quite round and has two bottoms. A magpie is tapping at the mirror, politely. The white sparkle in the centre of its pupil is the brightest point. Eye-level three-quarter view, whole creature and both hands in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* It sticks out its tongue. All sixty-four stick out their tongues. One of them a bit later. It looks along the row. All look along the row. Who was that?

**Grown**
> Redesign the young oracle in image 1. Keep it a slender floating figure without legs in a long pointed robe, with a deep hood, one single shining eye in it, two arms with wide sleeves and one great ring round it, and change the rest as described. Clever and dangerous. Which one is the real one? Wrong. A tall figure of facets, in a robe of long narrow mirror blades and coloured glass that shift into each other with each move like a fan, click, click, click, and make a new one: thorns, lilies, wolves. The hood is a six-cornered crystal funnel, and deep in there, where all the lines run together, one white-hot eye with an iris of blades. Two arms with sleeves like glass trumpets, but they are breaking in the light, and it looks as if six pairs of them came out of the picture in a wheel, only the front two are solid, their fingers ending in prisms. The great ring is a brass wheel with notches, and one hand is just turning it by one tooth: half the arena has been folded over, the horizon is standing in a zigzag, the enemy sees himself six times, five of them have a sword at their throat. The white eye is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, exactly two arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The enemy strikes: clink, a mirror. Strikes: clink. Six smiles. Strikes: clink. It has gone. In every splinter on the floor an eye opens. Click.

**Apex**
> Redesign the oracle in image 1 as the key art of a final boss pet. Keep it readable as the same giant floating figure without legs, with exactly four arms with wide sleeves, a calm mask with two closed eyes, one great open eye above it in a tall crown, one enormous round disc behind its back and spheres in orbit, and change the rest as described. Huge and overwhelming. Somebody once looked in here for a moment, and that was yesterday, or a hundred years ago. The whole picture is one gigantic mandala of light, and it is alive. In its middle floats the Oracle of mirrors, a robe of thousands of glass petals in pure red, orange, yellow, green, blue and violet, opening in rings, ever new, down into a depth with no floor. Exactly four real arms, sleeves like crystal bells, in the form of a cross, each hand holding a turning prism, and round about their reflections repeat, fainter, finer, to a wheel of a thousand hands. The mask is smooth silver, two closed eyes, and it is your face that one sees in it, but smiling. In the crown, a cathedral dome of cut glass seen from inside, burns the great eye, white, with a six-pointed star of fire, the brightest point, and out of it fall six beams as broad as streets. The disc behind its back is an endless rose of mirrors, turning by one tooth, and with every click the entire world falls apart and is more beautiful. Spheres of glass, in each a tiny mandala. At the very bottom sits a tiny magpie, the sack lies open and empty beside it. It has put everything back, and only looks. Low camera looking up, three-quarter view, whole body and disc in frame, exactly four arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Click. The world: garnet and flames. Click: ice and lilies. It holds the wheel with two fingers, looks at the enemy, tilts its head, for the pattern is nearly right. Only one stone is lying wrong. Click.


### 9.10 Celestial (Dragon Fruit)
**The tooth fairy. People wondered why there are four hands. Have you any idea how many teeth there are?**

**Colours:** milk-tooth pearl #FFFBF2, moon gold #FFD978, pillow blue #A9C8F7, blush rose #FBC4D2.

**Everyday moves:** Idle: goes through the list, licks a finger, turns over. Walk: on tiptoe through the air. Run: six thousand houses to go before sunrise. Eat: brushes for two minutes afterwards; all of us.

**Moment it gains the mutation (30 frames):** It is bedtime, a night light goes on, a wobbling tooth, plop (1-12), it puts the tooth under a pillow, lies down on it, one eye open (13-18), golden dust trickles down, a tiny bell, somebody very large, very gentle tucks it in; and when it sits up, it has wings of moonlight, a sack, and terribly much to do (19-30).

**Its powers:** Brain Wave becomes a toothbrush as large as a tree, with foam like clouds. It is meant well. It is very thorough. Dragon Breath and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star on top, the two tilted rings round it, the opening like an eyelid in front and the small round disc it floats over, and change the rest as described. The shell is one single giant milk tooth, pearl-shining, smooth, rounded to an egg, with a golden crown, a real one. The two rings are two strings of tiny pearl teeth, each with a name tag. The star on top is a small moon with a nightcap. The eyelid seam is a little golden door like the ones in fairy tales, open by a crack, warm moon-gold light, the brightest point, and an eye that is looking whether everybody is asleep. The disc is a pillow, very soft, pillow blue, with a coin sticking out from under it. A tiny knight of the night, a dormouse in an apron with a toothbrush over its shoulder like a rifle, stands guard, and is asleep, standing up, like all dormice. On a sign on a string: 1ST TOOTH: 1 COIN. LAST TOOTH: ASK YOUR DENTIST. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* The door opens a bit further. A small gloved hand puts a coin next to the dormouse, looks into its open mouth, counts, strokes its head, pulls the blanket higher. Hatch: the clock strikes twelve, very quietly. The tooth wobbles, wobbles, wobbles, one thread, one door handle, a moment of courage: plop.

**Baby**
> Redesign the baby in image 1. Keep it a floating ball that is nearly all one huge round eye, with a very small mouth, two tiny hands floating free beside it without arms, and three small things circling it, and change the rest as described. Cute and funny. The baby is in training, and tonight it is its first pillow. A round pearl-white fluffy ball with one large sleepy moon-gold eye, tiny moonlight wings, a nightcap down to the lashes. Its two tiny hands in white gloves are at work: the left one is lifting the corner of a pillow, millimetre by millimetre, the right one is holding a golden coin as big as itself, tongue out in concentration. On the pillow sleeps somebody, only a tuft of hair and an open mouth with a gap in its teeth can be seen, and one arm has just fallen over the baby, and is holding it tight, as one holds a teddy. The three things circling it are three little teeth with wings and headlamps, frozen in horror. It does not dare to move. It is also rather nice. The golden light on the coin is the brightest point. Eye-level three-quarter view, whole creature and both hands in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* It waits. The arm is warm. Its eye closes a little. A little more. The small teeth wave: hello? The sun comes up. Under the pillow lies one coin. On the pillow lie two.

**Grown**
> Redesign the young oracle in image 1. Keep it a slender floating figure without legs in a long pointed robe, with a deep hood, one single shining eye in it, two arms with wide sleeves and one great ring round it, and change the rest as described. Clever and dangerous. There has been a complaint about sweets after nine o'clock. A tall floating guardian in a robe of moonlight and white enamel plates, polished, with a hem of golden stars, four little wings on its back like shining toothbrush heads. In the depth of the pearl-white hood one gold eye, narrowed, which has seen everything, also behind the last molar on the left. Two arms with sleeves of white clouds: in one hand a golden dental mirror as long as a mast, held like a lance, spinning, throwing beams of moonlight like a lighthouse, the other hand trails a thread of dental floss, glowing white-gold, thin, humming, wound round the enemy twice. The great ring is a halo of thousands of pearl teeth. Behind it stand, in a row, little winged teeth with helmets and shields. Black sugar goblins with tiny pickaxes are fleeing in all directions, one is holding up a white flag made of chewing gum paper. The moonlight flashing in the mirror is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, exactly two arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* Open wide, says a very friendly voice. That is what makes it so bad. The mirror comes nearer. Aha. The hood nods, slowly. Aha, aha. And when did we last floss?

**Apex**
> Redesign the oracle in image 1 as the key art of a final boss pet. Keep it readable as the same giant floating figure without legs, with exactly four arms with wide sleeves, a calm mask with two closed eyes, one great open eye above it in a tall crown, one enormous round disc behind its back and spheres in orbit, and change the rest as described. Huge and overwhelming. While you were asleep, somebody was here. She has been to everyone, always. A gigantic gentle figure floats over the sleeping world, robe of moonlight and mother-of-pearl laid over the roofs like fresh snow, golden dust falling from the hem on millions of windows. Exactly four long arms in sleeves of soft white cloud: one hand lifts a roof like the lid of a music box, one lays a golden coin under a pillow the size of a crumb, one holds the moon as a lamp, shaded a little so that it does not dazzle anyone, one carries, in a small open box of velvet, one single tooth, and does so as others carry a crown. A mask of pearl with two closed eyes and dimples. The crown is a palace of white towers, built from every milk tooth there ever was, a hundred thousand lit windows, and over the gate the great eye, golden, tired, happy, the brightest point. The disc behind her back is the full moon in a wreath of names, all the names. Small spheres circle her, in each a first smile with a gap. Winged teeth with lanterns fly in long lines like geese. On one tiny window sill stands a child in pyjamas that was only pretending to be asleep, and has got its hand over its mouth. Low camera looking up, three-quarter view, whole body and disc in frame, exactly four arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* The great eye has seen it. Of course it has. Nobody has ever seen her. She puts one gigantic finger to her lips. The child nods, very seriously, for ever. She winks. Then she turns her head to the enemy, and the enemy knows exactly what he had for supper.


### 9.11 Genesis (Golden Burger)
**Everything was there already. It just did not have a name yet. It has a roll of labels and four hands.**

**Colours:** first green #50E1AA, life gold #FFD65A, label cream #FFF7DF, coral #FF8C70, ink teal #0E5A66.

**Everyday moves:** Idle: looks at something for a long time; oh, a stone! label. Walk: sticks LEFT on one print, RIGHT on the other. Run: things that do not want to be called that run away. Eat: sticks FOOD on it. On the next one: ALSO FOOD.

**Moment it gains the mutation (30 frames):** It is without a colour, without edges, a something (1-12), a label flutters down, sticks to its forehead; on it is written: YOU (13-18), it reads it; colours shoot in, green, gold, coral, leaves, hands, two, four; it looks round, eyes wide: and that? And that? And THAT? (19-30).

**Its powers:** Brain Wave becomes a word. It is the enemy's new name. It is Kevin, and it cannot be got off. Golden Age and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star on top, the two tilted rings round it, the opening like an eyelid in front and the small round disc it floats over, and change the rest as described. The shell is a shimmering something of sea green and gold which cannot make up its mind: a bit feather, a bit bark, a bit fish, soft like before a thought. The two rings are two ribbons of cream-coloured labels, still empty, flying in a circle. The star on top is the first idea, a golden spark with a leaf. The eyelid seam opens, warm green-gold light, the brightest point, an enormously curious eye. In the middle of the shell sticks a label, quite crooked, written with great effort: EGG?, the question mark crossed out, put back again. The disc is a tree disc with the first ring. All round about sit things with labels: a stone, STONE, a flower, ALSO STONE, corrected, a frog, HOP, and a hedgehog, on whom one tried it several times, with plasters on: OW. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sea green and gold rim light, deep teal black background.

*Animation and VFX:* A label comes out of the slit, a small hand sticks it on the frog: KING. The frog reads it, straightens up. Hatch: the label on the egg falls off. Without it, it does not know what it is, thinks, trembles, and is a baby. The hand comes after it with a new label.

**Baby**
> Redesign the baby in image 1. Keep it a floating ball that is nearly all one huge round eye, with a very small mouth, two tiny hands floating free beside it without arms, and three small things circling it, and change the rest as described. Cute and funny. The baby is doing its job, and nothing is safe. A round ball of sea-green down and little leaves with one gigantic golden eye, full of wonder. It has a roll of labels on its head like a hat, a pencil behind the ear it does not have, and in its two tiny hands one label that it is just pressing with all its strength on to a very big, very hungry tiger who is about to roar: KITTY. The tiger is reading it. It is thinking about it. The three things circling it are three bees: BZZ, BZZ and GERTRUDE. Everything in the picture has been labelled, slightly wrongly: a tree, BIG BROCCOLI, a cloud, SHEEP (LOST), its left hand, HAND, its right hand, HER FRIEND. On its bottom, where it cannot see it, somebody else has stuck: BOSS. The golden light in its pupil is the brightest point. Eye-level three-quarter view, whole creature and both hands in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sea green and gold rim light, deep teal black background.

*Animation and VFX:* The tiger purrs. It is very surprised about that. It lies down on its back. The baby takes a second label, thinks hard, chews the pencil: MINE.

**Grown**
> Redesign the young oracle in image 1. Keep it a slender floating figure without legs in a long pointed robe, with a deep hood, one single shining eye in it, two arms with wide sleeves and one great ring round it, and change the rest as described. Clever and dangerous. Whoever knows your name can call you, and it has just thought of a better one. A tall floating being out of first light and first forest: a robe of leaves, scales, feathers, water, each piece with a small cream label that is fluttering, golden ink on them, running. The hood is one single unfolding fern, in its shade one golden-green eye with a pupil like a seed. Two sleeves like flower bells, and in one hand it holds a pen as long as a spear, a thorn with burning golden ink, in the other a gigantic seal of wood with a glowing sign. With one stroke it has written a word in the air: BEAR, and the word is just getting up, letter by letter, fur, claws, teeth, roaring, sea-green and gold. The great ring is a ribbon of all names, whipping. The enemy's sword has already got a label: SPOON. It is a spoon. The burning nib is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, exactly two arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sea green and gold rim light, deep teal black background.

*Animation and VFX:* It looks at the enemy, up, down. It wets the tip of the pen. It writes, slowly, with its tongue in the corner of its mouth. It shows it to the enemy. The enemy: no! It nods. Yes. It suits you.

**Apex**
> Redesign the oracle in image 1 as the key art of a final boss pet. Keep it readable as the same giant floating figure without legs, with exactly four arms with wide sleeves, a calm mask with two closed eyes, one great open eye above it in a tall crown, one enormous round disc behind its back and spheres in orbit, and change the rest as described. Huge and overwhelming. Before it came there was only everything, all in one heap. A giant of dawn and beginnings floats over a young world whose mountains are still soft. The robe is that world: forests, seas, herds, coral, running down in sea green and gold, and at the hem it is not finished, colours without a shape, waiting. Exactly four long arms in sleeves like opening flowers: one hand lifts a whale out of the shapeless, still dripping with light, one hand writes its name in the air with a golden pen, one presses the label on to its forehead, so gently, like a kiss, one lets it go, into the sky, for it has not decided on SWIM yet. A mask of light young wood with two closed eyes, moss, a blossom behind the ear. A crown like a tree, on which instead of leaves hang billions of labels, rustling, and in it the great eye, golden-green, first morning, the brightest point. The disc behind its back is the great wheel of all words, turning, three quarters are full. Spheres: drops, in each something is waiting its turn. A queue stands across the whole continent: elephant, snail, wind, Tuesday, something with too many legs. Right at the front, tiny, with a plaster on its nose, stands the hedgehog, and it has brought a label of its own, has held it behind its back the whole time. Low camera looking up, three-quarter view, whole body and disc in frame, exactly four arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sea green and gold rim light, deep teal black background.

*Animation and VFX:* The hedgehog holds it up. The giant bends down, further, further. On it is written, in crooked letters, a name. It is for him. Nobody had ever thought of that. The great eye runs over. He sticks it on his chest. And then he says it, aloud, and everything that has a name turns round and comes.


### 9.12 Supernova (Star Candy)
**It blows stars out of glowing glass. Four hands, a long pipe, a great deal of feeling. It has never dropped one. Until just now.**

**Colours:** white-hot #FFFBE8, molten orange #FF7A1F, ember red #D9230F, workshop black #17100D, glass honey #FFC45C.

**Everyday moves:** Idle: turns a glowing drop on a pipe, turns, turns. Walk: carries something fragile, everybody make way. Run: catches! catches! catches! Eat: heats it to eleven hundred degrees, blows a bubble out of it.

**Moment it gains the mutation (30 frames):** A drop falls, white-hot, it catches it in its hand, juggles it, hot, hot, hot (1-12), it puts a pipe to its mouth, blows, the drop becomes a ball, a sun, as large as itself, larger (13-18), its cheeks are at the end; the bubble trembles; it does not dare to breathe in; ting, a crack; and it is inside it (19-30).

**Its powers:** Brain Wave becomes a glass sun, blown and thrown, with great care. Fragile, it says on it. That is the point. Supernova and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star on top, the two tilted rings round it, the opening like an eyelid in front and the small round disc it floats over, and change the rest as described. The shell is a drop of molten glass in the shape of an egg, honey orange, white-hot in the middle, just before it sets, still flowing, held in the air by the pull alone, with threads of glass at the top like spun sugar. The two rings are two loops of glowing glass, turning, so that it stays round. The star on top is the end of the blowpipe, glowing. The eyelid seam is a bubble in the glass that is just growing, in it blinding white light, the brightest point, and an eye, a bit too large because of the curve. The disc is an iron plate, red-hot, dented. A tiny salamander with leather apron, thick goggles and burnt eyebrows holds it with tongs and stretched-out arms, his whole face twisted away. Behind him, on a shelf up to the ceiling: finished little suns, and a shelf for those with cracks, it is empty, for they are not there any more, nor is the wall. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white-hot orange rim light, dark ember red black background.

*Animation and VFX:* The salamander turns it, turns it. An itch on his nose. He turns. The itch gets larger. He has got both hands full. He looks at us. Hatch: he scratches. Ting. Slowly, very slowly, he puts on the second pair of goggles. White.

**Baby**
> Redesign the baby in image 1. Keep it a floating ball that is nearly all one huge round eye, with a very small mouth, two tiny hands floating free beside it without arms, and three small things circling it, and change the rest as described. Cute and funny. The baby has blown its first own star, and is not going to let go of it. A round drop of honey-coloured glowing glass, see-through at the edge, inside it one gigantic white-gold eye, eyebrows singed off. In its two tiny hands with leather gloves up to the shoulders that it does not have, it is holding a blowpipe, longer than the room, and at its end hangs a star: tiny, crooked, one point too few, with two dimples; it is crackling dangerously and turning white, the brightest point. The three things circling it are three sparks with fire helmets. The baby shows it to us, so proud that its edges are melting. Behind it seven round holes in the wall, one behind the other, one can see into the neighbour's garden, he is waving, he is not even cross any more. A salamander is hiding under an anvil and has put a saucepan on his head. Eye-level three-quarter view, whole creature and both hands in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white-hot orange rim light, dark ember red black background.

*Animation and VFX:* The star goes: tick. The baby strokes it with one finger: sssh. Tick, tick. It sings to it. It really gets quieter. It gives a small, content sigh, and goes out like a good star. The salamander looks out. The baby sneezes.

**Grown**
> Redesign the young oracle in image 1. Keep it a slender floating figure without legs in a long pointed robe, with a deep hood, one single shining eye in it, two arms with wide sleeves and one great ring round it, and change the rest as described. Clever and dangerous. Handmade. Every single one a unique piece, and here comes yours. A slender master of glowing glass floats in the dark of a forge, robe of flowing honey and ember red that cools to black glass at the hem and splinters off like obsidian blades with each move. The hood is a drawn-out drop, white-hot at the point, in it one single eye behind a round black welding glass, in which everything is reflected. Two sleeves like furnace doors, blazing. In one hand swings a blowpipe like a spear, at whose end a sun is just being born, swelling, wobbling, too large already, in the other one it has a pair of iron scissors that cut through light. The great ring is a saw blade of liquid glass, solid at the edge. Round it hang, on glowing threads, dozens of finished glass stars, quite quietly, each with a hair-crack, turning, tinkling. The enemy is standing amidst them and does not dare to move an arm. The growing sun is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, exactly two arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white-hot orange rim light, dark ember red black background.

*Animation and VFX:* It holds the sun up to the light. It turns it. It has found a bubble in it, a tiny one. It shakes its head, disappointed. It is a perfectionist. It throws away what is not perfect. In that direction.

**Apex**
> Redesign the oracle in image 1 as the key art of a final boss pet. Keep it readable as the same giant floating figure without legs, with exactly four arms with wide sleeves, a calm mask with two closed eyes, one great open eye above it in a tall crown, one enormous round disc behind its back and spheres in orbit, and change the rest as described. Huge and overwhelming. There is a workshop in which the stars are made, and it has only got one worker, and he is just looking at his empty hands. A giant of molten light floats in a black forge as large as a galaxy, the robe a river of flowing glass, white, honey, orange, ember red, dripping into the depths and becoming nebulas. Exactly four arms in sleeves like the mouths of furnaces: one hand holds the mighty blowpipe, one the shears, one a half-finished blue sun, still soft, and the last one, spread wide, is reaching, reaching, a hand's width too short. For below it, falling, turning, quite slowly, the most beautiful one of them all, his life's work, a star of clearest glass as large as a solar system, the first crack runs over it, and through the crack white light shoots across everything, the brightest point. A mask of white-hot enamel, two closed eyes, and between them one single deep fold. In the crown of flames and glass thorns the great eye, wide open, for the first time without the welding glass. The disc behind his back is the furnace of the world, a round gate full of fire. Spheres: his stars, on shelves up into eternity, all holding their breath, all tinkling very softly. Right below, on an endless iron floor, stands a tiny salamander with tongs and a cushion. The cushion has got little flowers on it. Low camera looking up, three-quarter view, whole body and disc in frame, exactly four arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white-hot orange rim light, dark ember red black background.

*Animation and VFX:* The salamander runs. To the left. A bit back. He shuts his eyes, holds up the cushion. Fff. Caught. Silence in all of space. He opens one eye. The star lies on the little flowers. Ting. Oh, says the giant. Oh, says the salamander. They both look at the enemy, who is standing so conveniently close by.


### 9.13 Eclipse (Moon Cheese)
**It holds its hands in front of the moon. Look: a rabbit. A bird. A wolf. The wolf did not come from its hands.**

**Colours:** shadow black #07070F, moon silver #DCE4F2, lamp white #FFFDF0, thin gold #E8B84A, theatre blue #25305E.

**Everyday moves:** Idle: bends its fingers, on the wall a dog, the dog scratches itself. Walk: its shadow goes ahead and holds the door open. Run: only the shadow runs. Eat: the shadow of the food first; then the food has no taste.

**Moment it gains the mutation (30 frames):** All lights go out except one, a round, white one, behind it (1-12), it lifts its hands, crosses the thumbs: a bird, on the wall, large; it flaps; it flies off the wall (13-18), more hands, more animals, a whole forest of shadow, they turn round, bow, and creep back into its robe, and its edge begins to shine silver (19-30).

**Its powers:** Brain Wave becomes a pair of hands before a lamp. On the wall behind the enemy a crocodile opens its mouth. Snap. On the wall. Eclipse and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star on top, the two tilted rings round it, the opening like an eyelid in front and the small round disc it floats over, and change the rest as described. The shell is black, matt, cut out as if with scissors, and right behind it stands a full moon, so exactly that round its whole edge only a hair of white fire shines, the brightest point. The two rings are two thin silver hoops, on them run cut-out figures, chasing one another: a fox, a hen, a hunter, a larger hen. The star on top is a hole in the shape of a star, through which light falls. The eyelid seam opens to a thin golden sickle, a calm eye. The disc is a small stage with a sheet stretched over it, theatre blue curtains. On the sheet one sees the shadow of the egg, and it is not an egg: it is a gigantic owl with spread wings. A tiny mole with dark glasses sits in the front row, popcorn in its lap, and is enjoying it very much; he has been told what is to be seen there by a bat, whispering. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong silver white with a thin gold edge rim light, blue-black background.

*Animation and VFX:* The shadow owl turns its head. The egg does not. The bat: now it is turning its head. The mole: at whom? The bat: hm. Hatch: the moon moves by one finger, the shadow comes away from the wall, folds up smaller, smaller, and slips in under the shell, and lifts it up like a hat: the baby.

**Baby**
> Redesign the baby in image 1. Keep it a floating ball that is nearly all one huge round eye, with a very small mouth, two tiny hands floating free beside it without arms, and three small things circling it, and change the rest as described. Cute and funny. The baby has a torch and no idea. A round, cut-out black ball with a hair-thin silver edge, one big white-gold eye shining like a lamp, and in the beam of its own eye it is holding up its two tiny hands and is making a rabbit. It is not a good rabbit; it is two fingers and a thumb. On the wall behind it, enormous, silver-edged, stands the shadow: a perfect lion, a real one, with every hair, who is just putting on two rabbit's ears of cardboard, so as not to hurt anybody's feelings. The three things circling it are three little moons, new, half and full. A theatre curtain is its blanket. The mole claps in the front row. The light in its eye is the brightest point. Eye-level three-quarter view, whole creature and both hands in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong silver white with a thin gold edge rim light, blue-black background.

*Animation and VFX:* It looks round to see its rabbit. The lion pulls in its head, makes itself small, hops. Hop. Hop. The baby claps, so good! The lion breathes out.

**Grown**
> Redesign the young oracle in image 1. Keep it a slender floating figure without legs in a long pointed robe, with a deep hood, one single shining eye in it, two arms with wide sleeves and one great ring round it, and change the rest as described. Clever and dangerous. Do not look at its hands. Look at the wall. A slim floating shadow player, itself nothing but an outline, matt black, only the edges shine, thin, silver, with one single golden thread along the hood. In the hood a lamp-white eye, round, blinding, the only light, the brightest point. The two arms with sleeves like cut paper are lifted before it, the long fingers interlaced into something with a beak and claws, an elegant, tiny movement of the wrist. And on the wall behind the enemy, on the floor, over the ceiling, as high as houses, the shadow of it breaks out: a dragon, wolves, hands with knives, a forest that closes. The shadow is no longer flat, one paw has already come out and is standing in the room, black, with weight. The great ring is a silver hoop through which shadow lions are jumping. The enemy's own shadow has knelt down. Low three-quarter view, dynamic pose, whole body in frame, exactly two arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong silver white with a thin gold edge rim light, blue-black background.

*Animation and VFX:* It bends one little finger. Behind the enemy something raises its head. It bends the ring finger. It opens its jaws. It looks at the enemy in a friendly way, holds the middle finger. If it lets go of it, that is that.

**Apex**
> Redesign the oracle in image 1 as the key art of a final boss pet. Keep it readable as the same giant floating figure without legs, with exactly four arms with wide sleeves, a calm mask with two closed eyes, one great open eye above it in a tall crown, one enormous round disc behind its back and spheres in orbit, and change the rest as described. Huge and overwhelming. The sun and all the stars have only ever been a lamp, and somebody has been sitting in front of it the whole time, and we took that for the night. A gigantic figure, black as cut-out sky, sits floating before an immense white moon, and the moon stands exactly behind it, so that a burning ring of silver-white corona runs round its whole outline, thin gold along the inside. Exactly four long arms in wide sleeves with scalloped edges like a paper cut, lifted, and the fingers of all four hands are playing: one makes a bird, one a tree, one a ship, and one a small house with smoke. And over the whole world below, across valleys, seas and cities, run their shadows, huge, soft, living: whales, armies, a dancer, dragons, children on a swing. That was our history. The mask is a simple white oval, two closed eyes, cut in. In the crown, a black filigree of forests, castles and stags, stands the great eye, a round hole through which the lamp behind it shines unshaded, the brightest point. The disc behind its back is the moon itself. Spheres: small lanterns with turning figures. In the front row, on a hill, sits the mole with his dark glasses, his face turned up to it, and the bat beside him has stopped whispering a long time ago, she can no longer find any words. He is holding her wing. Low camera looking up, three-quarter view, whole body and disc in frame, exactly four arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong silver white with a thin gold edge rim light, blue-black background.

*Animation and VFX:* The hands sink, one after another. The bird, the tree, the ship. On all the earth the shadows stop. Is it over? asks the mole. The fourth hand still holds up the small house. It thinks. Then all four come together, twenty fingers, slowly, and the shadow that now rises over the enemy has no name, and it is looking at him.


### 9.14 Nebula (Nebula Smoothie)
**Ssh. It is asleep. All this here, the arena, the snacks, you: that is what it is dreaming. Do not wake it.**

**Colours:** dream violet #9A6BE8, pillow pink #FF9BD2, deep plum #2A0F3E, milk star #FFF4D6, mint sleep #9BEBD8.

**Everyday moves:** Idle: sleeps; a bubble at its nose. Walk: sleepwalks, arms forward, over every abyss, always lucky. Run: that dream in which one runs and does not get anywhere. Eat: chews in its sleep, smiles.

**Moment it gains the mutation (30 frames):** It yawns. We yawn too (1-12), its eye closes, it tips forward, and a cloud slips under it, violet, with a corner for the cheek (13-18), a bubble comes out of its nose, larger and larger, in it a whole small world with clouds, sheep, and us; it does not burst; and everything here gets a soft edge (19-30).

**Its powers:** Brain Wave becomes a yawn. It is infectious. The enemy lies down for a moment, only for a moment. Nebula Veil and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star on top, the two tilted rings round it, the opening like an eyelid in front and the small round disc it floats over, and change the rest as described. The shell is a sleeping bag of nebula, quilted, violet and pink, buttoned to the top in the shape of an egg, with small milk-white stars as buttons. The two rings are two rows of tiny sheep made of cloud, who are jumping over a tiny fence, one by one, numbered; number 7 is refusing. The star on top is a sleepy one, with a nightcap. The eyelid seam is firmly shut, long lashes, and from under them soft star-white light is shining, the brightest point, moving to and fro: it is dreaming. A bubble hangs from the seam, and in the bubble one sees a tiny egg in a sleeping bag, with a bubble. The disc is a cloud pillow with a dent. A tiny sheepdog with a clipboard and a torch talks to number 7, on his knees, very understanding. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet and pink rim light, deep plum black background.

*Animation and VFX:* Number 7 whispers something. The dog looks at the fence, looks at 7, takes away the top bar. Seven jumps. All sheep applaud, very quietly, with their hooves in socks. Hatch: the bubble bursts, pip. All of us are gone for a second. Then it turns over, the zip opens, and the baby rolls out and sleeps on.

**Baby**
> Redesign the baby in image 1. Keep it a floating ball that is nearly all one huge round eye, with a very small mouth, two tiny hands floating free beside it without arms, and three small things circling it, and change the rest as described. Cute and funny. The baby is asleep and is on the way somewhere. A round, soft, cloud-violet ball, its huge eye closed, thick lashes, a mouth that is slightly open, a thread of milk-white stardust hanging from it like dribble. It is floating in pyjamas with little moons, its two tiny hands stretched out in front of it, in mittens, and it is walking in its sleep, exactly along the edge of a table, over a row of glasses, between two cats, without touching anything. The left hand is dragging a pillow along by one corner. The three things circling it are three cloud sheep, who have linked arms and are paving the way for it, pale with fear: one is holding a matchstick bridge, one is moving a vase, the last one lies down under its foot, it is an honour. Over it a dream bubble, in it a biscuit, enormous, with wings, the brightest point. Eye-level three-quarter view, whole creature and both hands in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet and pink rim light, deep plum black background.

*Animation and VFX:* It walks over the edge. The sheep shut their eyes. It walks on, on air. It is dreaming that there is a floor there. The sheep look down. They are dreaming it now, too. They hurry.

**Grown**
> Redesign the young oracle in image 1. Keep it a slender floating figure without legs in a long pointed robe, with a deep hood, one single shining eye in it, two arms with wide sleeves and one great ring round it, and change the rest as described. Clever and dangerous. It is dreaming badly tonight, and that is your fault. A slender hooded figure hangs in the air like something that has been hung out to dry, head sunk on its chest, robe of violet and plum-coloured cloud drifting off in strips in which things are swimming: stairs that go up into themselves, teeth, a school desk, a door in the sea. The hood hides its face, only one closed eye glows through, and under the lid the pupil moves quickly. The two arms hang down, sleeves full of fog, the fingers are twitching, and at each twitch something in the arena changes: the floor is a mattress, the enemy stands on a school stage and has forgotten his lines. The great ring is a halo of poppies and clocks that are melting over it. A pink night horse with a mane of stars, eyes milk-white, bursts out of its robe and it does not notice at all. The star-white light behind the closed lid is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, exactly two arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet and pink rim light, deep plum black background.

*Animation and VFX:* It murmurs. The enemy goes closer to understand it. It is his name. Slowly the eye opens a crack, no pupil, only milk-white. You were in my dream, it says. You were falling.

**Apex**
> Redesign the oracle in image 1 as the key art of a final boss pet. Keep it readable as the same giant floating figure without legs, with exactly four arms with wide sleeves, a calm mask with two closed eyes, one great open eye above it in a tall crown, one enormous round disc behind its back and spheres in orbit, and change the rest as described. Huge and overwhelming. Everything is lying quite softly. Do not talk so loudly. In the middle of the universe, in a bed of violet and pink nebula clouds, pillows as large as galaxies, lies the great dreamer, floating on its side, one cheek on its hand, asleep, since before the beginning. Its robe is the blanket, and the blanket is the night, stitched with stars, and in the folds lie worlds: seas, cities, volcanoes, playgrounds, all dreamed, all with a soft edge. Exactly four arms in wide sleeves: one hand under its cheek, one hugging a cloud sheep like a toy, one hanging down over the edge, its finger-tips trailing in a sea and making the tides, one drawing small circles in the air, and out of the circles come butterflies. A mask, gentle, two closed eyes, and in the crown, slipped down like a nightcap, a town of towers and moons, the great eye, it too is closed, the lashes as long as forests, a thin seam of star-white light under them, the brightest point. The disc behind its back is a gigantic dream-catcher of light, turning slowly, small nightmares wriggling in it. Spheres: soap bubbles, a dream in each. In one of them one sees the arena, and us, looking at a picture. On its shoulder stands a tiny sheepdog on tiptoe, one paw at its lips, a sign round its neck: IT ALL DEPENDS ON THIS. Low camera looking up, three-quarter view, whole body and disc in frame, exactly four arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet and pink rim light, deep plum black background.

*Animation and VFX:* The enemy steps on a squeaky toy. Squeak. The dog freezes. Seven sheep freeze. A sigh goes through the universe. The gigantic lashes tremble. The arena gets see-through, the edges, the snacks, our hands. It frowns. It turns over on to its other side, on to the enemy, and sleeps on.


### 9.15 Singularity (Black Hole Donut)
**It pulled a rabbit out of the hat. Then the rabbit pulled it in.**

**Colours:** nothing #000000, disc orange #FF9A3C, disc white #FFF1D6, stretched blue #5B7BFF, lining red #C2153A.

**Everyday moves:** Idle: feels round in the hat; up to its shoulder; up to its shoulder on the other side. Walk: puts the hat down, goes in, comes out of it further on. Run: the hat runs. Eat: knocks on the hat three times; where has it gone?

**Moment it gains the mutation (30 frames):** A small black top hat rolls in, falls over, lies there (1-12), it looks in, puts a hand in, up to the elbow, deeper; something shakes its hand; and pulls (13-18), whoops, gone; the hat stands there; a ring of light round the brim; drum roll; the hat turns itself inside out, and it is wearing the universe on the inside (19-30).

**Its powers:** Brain Wave becomes three knocks with a wand: knock, knock, knock. The enemy is under one of the three hats. The hats are now being mixed. Event Horizon and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star on top, the two tilted rings round it, the opening like an eyelid in front and the small round disc it floats over, and change the rest as described. The shell is a black top hat, stretched to an egg, so black that there is no surface, only a hole with a shape. Round its brim races a thin blazing disc of orange-white light, and the two rings are part of it, bent up over the top and down under. The star on top is the tip of a white magic wand, sticking out, stretched long like chewing gum. Where the light is bent hardest, in front at the lid seam, there is a slit, red velvet lining, the brightest rim of all, the brightest point, and out of it look two long white rabbit's ears, and the ears are being held by a hand from inside: sssh. The disc is a small round table with a cloth, whose edge is already being pulled in. Playing cards, doves, an endless string of coloured scarves, all falling into it in a spiral. A tiny assistant, a guinea pig in a glitter costume, points to it with both arms, smiling with great professionalism, its left leg is already longer than the right. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong thin orange-white rim light, pure deep black with faint stars background.

*Animation and VFX:* The guinea pig: taa-daa! The leg gets longer. It goes on smiling. A dove pulls at its other arm. Hatch: a clap from inside. The hat is flat, like a plate. Gasps. The guinea pig lifts it: nothing underneath. It turns it round: on the other side sits the baby and has got the rabbit on its lap.

**Baby**
> Redesign the baby in image 1. Keep it a floating ball that is nearly all one huge round eye, with a very small mouth, two tiny hands floating free beside it without arms, and three small things circling it, and change the rest as described. Cute and funny. The baby would like to show us a trick. A ball of nothing, black without any gloss, with one huge eye like a white-gold ring of light in it, and a tiny top hat on it, slipped down at an angle. Its two tiny hands in white gloves, a bow tie, floating by itself. It has shown us a coin in its left hand; now it blows on it, opens the hand: gone! It really is gone, for ever, from everywhere, and a corner of the table too. It opens the other hand, very proud: there is the coin, and a bit of a quite different table. The three things circling it are three white doves, flat and long like ribbons. The rabbit is sitting beside it with a suitcase on its lap and has been in there and back: thousand-yard stare. The blazing thin rim of its eye is the brightest point. Eye-level three-quarter view, whole creature and both hands in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong thin orange-white rim light, pure deep black with faint stars background.

*Animation and VFX:* It wants to do it once more. It takes a card: is that your card? It is a photo of us. From just now. From behind.

**Grown**
> Redesign the young oracle in image 1. Keep it a slender floating figure without legs in a long pointed robe, with a deep hood, one single shining eye in it, two arms with wide sleeves and one great ring round it, and change the rest as described. Clever and dangerous. The next trick needs a volunteer. It does not have to be a voluntary one. A tall, dark conjurer without a surface floats over a stage whose boards are bending up at the edges, a tailcoat robe with a lining of deep red silk, and in the lining there are stars, falling. The hood is a top hat with a wide rim, on the rim light races round, orange-white, thin as a blade, bent, and under it there is nothing, only one ring of white fire as an eye. The two sleeves are entirely empty, look, nothing in them, and one gets longer when one looks into them. A white-gloved hand holds the wand, and all lines in the picture run to its tip, the other one is lifting a cloth from something that has the shape of the enemy. The great ring is a hoop he runs round himself to prove that there are no wires; everything that comes through it from left to right does not come out on the right. Playing cards, sharp, stretched, whirl like a galaxy round him. A lonely spotlight is curved. The ring of fire in the hat is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, exactly two arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong thin orange-white rim light, pure deep black with faint stars background.

*Animation and VFX:* He saws a box in half. He opens the left half: nothing. He opens the right half: nothing. Applause. He bows. He puts his hat on. From inside the hat a very small voice, the enemy's: hello?

**Apex**
> Redesign the oracle in image 1 as the key art of a final boss pet. Keep it readable as the same giant floating figure without legs, with exactly four arms with wide sleeves, a calm mask with two closed eyes, one great open eye above it in a tall crown, one enormous round disc behind its back and spheres in orbit, and change the rest as described. Huge and overwhelming. For the grand finale, ladies and gentlemen: everything. In a theatre whose boxes are galaxies, all already leaning forward too far, floats the greatest magician of all time, and he was not even there before time was. A figure of absolute black, the outline only drawn by light that is trying to get past. His tailcoat robe stands open, the lining red as velvet curtains, and there is no body in it, only depth, stars, falling. Exactly four arms in white gloves that seem to float, for the sleeves are night: one hand holds the wand, one shows us an empty palm, one is being held firmly by a white rabbit, and one lifts, like a tablecloth, the edge of the sky, the dishes on it have not moved yet. A white mask with two closed eyes and a fine moustache. And on top the crown, a gigantic top hat, upside down, and into its opening falls the light of the entire universe in a blazing whirl, orange, white, blue, scarves of nebulae, doves of comets, cards, moons; round the brim the thin white ring in which it all goes round one last time, the brightest point, and in the black middle, calm, the great eye. The disc behind him is a turning wheel with a guinea pig in sequins on it, waving. Spheres: three walnut shells, under one of them is home. The rabbit has a watch in its paw and shakes its head: we shall never get this in again. Low camera looking up, three-quarter view, whole body and disc in frame, exactly four arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong thin orange-white rim light, pure deep black with faint stars background.

*Animation and VFX:* Drum roll. He pulls the cloth away, the entire sky, in one go. The plates are still standing. There is no sky any more. Nobody claps, there is nobody. He takes off the hat, he bows, he turns it over, taps on it, once, twice, three times. A white ear. Then everything, with fanfares, confetti, and the enemy right at the front.


## 10. Build notes
- **Order:** normal Egg, Baby, Grown, Apex first, then mutations. No image, no model: I need your picture of each one before I build it.
- **Arms first:** count them in each picture. The Apex has exactly four, the Grown exactly two, the Baby only two free hands. In Prismatic the other arms are reflections, a flat picture behind it, not real meshes.
- **Back arms on wing bones:** Wing1 is the arm, Wing2 the hand. Sleeve and hand follow the bones hard (weight 1); only the shoulder is soft. The arms of the back pair start a little higher and further back, so that they never cut through the front pair.
- **Hands:** three fingers and a thumb, fixed in a relaxed open pose; there are no finger bones. The count of four, three, two, one is done with small stars that go out, or by swapping the hand mesh. Do not promise finger animation.
- **Model:** 3D shape from your `_Clean` image with the arms stretched out, cleaned in Blender to the triangle limits in section 2, painted texture plus a glow map for eye, stars and hems. Mutation pieces count toward the limit.
- **Robe:** one closed solid shape, dark on the inside, no cloth simulation. It swings with the Leg, Foot and Tail bones, 4 frames later than the body.
- **The eye:** a separate slightly domed mesh with its own texture. Looking around is done by moving the texture or by turning the eye mesh by script; the lid is a second mesh. The eye is the face, so give it time.
- **Disc:** one flat round mesh with a picture on it and a glow, or three on top of each other that turn against one another. Behind the back, by script. Keep it at least one stud away from the back arms.
- **Spheres and tools:** separate small meshes; at most three at once on phones.
- **Reacts early:** in the clips the body moves 10 frames before the effect. In battle only in its own attacks; it cannot really know what the enemy is going to do.
- **Rig:** the same `Master_Flyer` as 002, and later 011. The rig is made once.
- **Black mutations:** Voidtouched, Eclipse and Singularity need a bright edge on the texture or a `Highlight`, or the shape is lost on a dark arena.
- **Effect size:** Egg shows the core only, Baby one funny accident, Grown one floor or drawing effect, Apex everything. Lower the particles on phones.
- **Bright light:** keep full-screen white under a quarter of a second and never flash quickly several times in a row, above all with Supernova and Toxic; it can be dangerous for some players.
- **Timing:** about half a second of wind-up, brightest in the first quarter, quick fade. The largest flash belongs to evolution, gaining a mutation and the ultimate.
- **Not tested yet:** no image, model or animation has been made from this file. The early reaction, the countdown and the moving eye are ideas that have to be built. Only the effects in section 11 are built.

## 11. Built VFX for every interaction
These effects exist: 117 for this creature, plus 60 for its 15 mutations. They are in `assets/vfx/creatures/CreatureVfx.rbxm`, and a picture of each is in [vfx/010_VFX.jpg](vfx/010_VFX.jpg) (mutations: [Mutations_VFX.jpg](../_SHARED/Mutations_VFX.jpg)).
17 are made for this creature alone; change them in `LineRecipes.luau`. Names with ^ are shared by Mind creatures and names with * by all creatures, in this creature's colours and shapes; change them in `Recipes.luau`. Shared foods and combos also play this creature's own twist on top. Then run `lune run BuildCreatureVfx`.
Not done yet: the game does not play them (a separate step), nobody has looked at them in Roblox Studio, and the pictures in `sprites/` need uploading, with their ids in `Sprites.luau`.

**Egg**

| Effect | What the player sees |
|---|---|
| EggAura | two rings tilt round it, stars blink |
| EggWobble | the rings stop, then jump |
| EggTouch * | a soft ring and a few stars answer the hand |
| EggHatch | the rings line up and the egg opens like an eye |

**Everyday**

| Effect | What the player sees |
|---|---|
| Idle | three stars think along with it |
| Walk * | its own print glows and fades under each step, stars jump up |
| Run | it leaves a line of joined stars |
| Jump * | a ring stays where it left the ground |
| Land * | dust ring and a small bounce of stars |
| Happy | it claps and its stars dance |
| Bored * | it blows out a few stars and watches them |
| EatBite * | stars chip off at each bite |

**Growing**

| Effect | What the player sees |
|---|---|
| GainXp * | a few stars fly into its chest |
| LevelUp * | its sign opens on the floor, stars lift it in a pillar of light |
| EvolveBaby | it blinks, and three stars blink back |
| EvolveGrown | one finger draws a star line, and it steps through |
| EvolveApex | points of light connect into its own shape, then it steps out of the picture |
| ApexAura | a star map turns behind it, spheres orbit |
| LearnPower * | stars fly into its head and light up |
| GainMutation * | it goes dark, then bursts out in its new colours |
| EmpoweredGlow * | a bright outline of light and slow gold sparks that stay on |
| FavouriteFood * | hearts burst out with its stars |
| RefuseFood * | a grey puff; the food bounces off |

**Player and base**

| Effect | What the player sees |
|---|---|
| Petted * | hearts float up |
| Placed * | its sign lights up on the floor under it |
| PickedUp * | a short trail of stars from the floor |
| GiveMoney * | coins jump out of it |
| Stolen * | a red alarm ring and sweat drops |
| Saved * | a shield flashes, then hearts |
| Sold * | it turns into light and coins |
| Fused * | light is drawn in, a pause, then a huge flash |

**Swallowing a food**

| Effect | What the player sees |
|---|---|
| FoodBreadCrumb * | golden crumbs hop round its head; stars join up over its head |
| FoodTaco * | a glowing taco shell snaps shut round it and rings; stars join up over its head |
| FoodBanana * | it skids, a yellow streak under its feet; stars join up over its head |
| FoodNoodles * | a noodle whirl winds round it; stars join up over its head |
| FoodIceCream * | brain freeze: ice snaps shut on its head and pops off; stars join up over its head |
| FoodHotSauce * | it turns red and fire shoots from its mouth; stars join up over its head |
| FoodSushi * | two clean cuts cross in the air; stars join up over its head |
| FoodPizza * | melted cheese drips and sets into a golden plate; stars join up over its head |
| FoodEnergySoda * | fizz, lightning, and it shakes into a blur; stars join up over its head |
| FoodDragonFruit * | it burps a curl of pink fire; stars join up over its head |
| FoodLuckyTaco * | four-leaf clovers spin round it; stars join up over its head |
| FoodGoldenBurger * | a golden sunrise opens behind it; stars join up over its head |
| FoodStarCandy * | all the light goes in, silence, and it explodes; stars join up over its head |
| FoodMoonCheese * | night falls round it and a huge crescent rises; stars join up over its head |
| FoodNebulaSmoothie * | pink and violet clouds pour out, stars light in them; stars join up over its head |
| FoodBlackHoleDonut * | the hole swallows everything near it and spits it back; stars join up over its head |

**Finding a combo**

| Effect | What the player sees |
|---|---|
| ComboMix * | the foods circle its head and are crushed together; the star map behind it lights up |
| ComboStreetFeast * | a night market lights up, plates land in a ring; the star map behind it lights up |
| ComboSweetSlip * | a frozen banana slide carries it round; the star map behind it lights up |
| ComboSnackBox * | a box of light bursts open full of snacks; the star map behind it lights up |
| ComboSpicyTaco * | a burning taco races round it; the star map behind it lights up |
| ComboFireRoll * | it curls into a black and red wheel of fire; the star map behind it lights up |
| ComboPartyNight * | coloured spots, notes and confetti on the beat; the star map behind it lights up |
| ComboTropicalInferno * | a volcano with palms erupts under it; the star map behind it lights up |
| ComboCosmicDiner * | a flying diner beams dinner down; the star map behind it lights up |
| ComboStarfall * | shooting stars rain into a dark pool and leap out again; the star map behind it lights up |
| ComboBigBang * | five lights fall together, white, then a new universe; the star map behind it lights up |

**Own battle powers**

| Effect | What the player sees |
|---|---|
| PowerBasic | it points; a star taps the foe on the head |
| PowerFirst ^ | Brain Wave: rippling rings run into the foe's head |
| PowerSecond ^ | Calm Sip: it breathes out, everything slows, it heals |
| UltimateCharge | four hands turn the sky like a wheel |
| UltimateStrike | it has already seen how this ends: every star points at the foe |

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
| PowerGoldenAge * | a golden sunrise behind it, everything heals |
| PowerSupernovaBurst * | it all goes dark and small, then the biggest ring |
| PowerEclipseStrike * | a black sun covers the foe, one diamond flash strikes |
| PowerNebulaVeil * | silk and violet cloud wrap round it, flames go out |
| PowerEventHorizon * | a black hole opens on the foe, pulls, and snaps shut |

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
| PowerCosmicDiner * | a neon beam, and a car-sized burger lands |
| PowerStarfall * | stars fall in lines into a dark ring and shoot back up |
| PowerBigBang * | five lights fall together, silence, then a new universe |

**Battle moments**

| Effect | What the player sees |
|---|---|
| Enter | stars gather into a door, it floats out |
| Windup * | light gathers in its chest: the cue to dodge |
| Charging * | rising rings and sparks while it charges |
| DashIn * | speed lines and a ring behind it |
| DashAway * | a puff and a line of stars where it was |
| DodgeStep * | a quick side streak |
| PerfectDodge * | time seems to stop: a bright ring and a clear flash |
| Counter * | it turns the blow round and throws it back as stars |
| Hurt * | a hit star and flying bits |
| StrongHit * | a big gold hit star, cracks in the floor, flying stars |
| WeakHit * | a small dull puff |
| Blocked * | a shield plate lights where it was hit |
| Clash * | two lights push against each other, sparks everywhere |
| SwapOut * | it turns into light and shoots up |
| SwapIn * | light falls down and it stands in it |
| KnockedOut | its star map goes dark, point by point |
| Win | a new constellation, named after it |
| Lose * | a small grey rain cloud |

**Status effects**

| Effect | What the player sees |
|---|---|
| StatusBurn * | flames sit on its back, smoke above |
| StatusStun * | stars circle its head |
| StatusShield | a globe of the night sky, stars joined on it |
| ShieldBreak * | the shield cracks and falls as stars |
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
| Genesis | one drop divides again and again into new life | cells and small leaves of light swim round it | grass and coral sprout and fade | life runs out in rings: water, grass, flowers |
| Supernova | it goes black and small, then a flat ring of fire | fire arcs and embers | the floor glows and cools | half a second of black, then the biggest flash |
| Eclipse | a black disc covers it; one diamond flash | crescents circle; only its edge shines | a round moon shadow slides ahead | all dark, the shadows tick, the diamond strikes |
| Nebula | a cocoon of silk with stars in it is pulled away | cloud and silk drift, stars light up | a puff of violet cloud | it becomes a cloud over the arena, stars switch on in it |
| Singularity | everything slides in to a dot, then a thin ring snaps out | sparks fall inward, a thin disc turns | the floor dips like a sheet | sound stops, all is dragged in, a ring of light blasts out |
