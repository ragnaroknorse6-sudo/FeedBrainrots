# 011 Eventide Sovereign: complete creature file

Secret, Shadow. The ruler of the evening. It has a black hole for a heart, perfect manners, and six hands that do not always obey.
Egg: Eclipse. Baby: Voidling. Grown: Riftwatcher. Apex: Eventide Sovereign.
The master design is your black-hole lord reference (it is not in the project folder, so the looks here come from docs/DESIGN_BOOK.md; if your picture differs, the picture wins).

**Contents:** 1 Skeleton, 2 Stages, 3 Everyday animations, 4 Evolution, 5 Powers, 6 Food, combos and status effects, 7 How to make the images, 8 Normal look, 9 Its 15 mutations at all 4 stages, 10 Build notes, 11 Built VFX. The names of all its pictures, models and clips are in [RESOURCES.md](RESOURCES.md).

## 1. Skeleton
**Creature: `Master_Flyer`, the same locked 18 bones as 002 and 010. No new bones.** Six floating hands fit exactly: the hand bones, the second wing bones and the foot bones are three pairs. The bones before them carry nothing you can see; they swing the hand further out.

```
RootBone                 whole body: hovering, bowing, sinking into the floor
└ HipBone                lower shadow, where the cloak begins
  ├ SpineBone            chest with the black-hole core
  │ ├ HeadBone           head, horns with their eyes
  │ │ └ JawBone          mouth: a crescent, only there when it is needed
  │ ├ LeftWing1     └ LeftWing2       upper left hand: the Pointer
  │ └ RightWing1    └ RightWing2      upper right hand: the Thumb
  ├ LeftArm         └ LeftHand        middle left hand: the Butler
  ├ RightArm        └ RightHand       middle right hand: the Thief
  ├ LeftLeg         └ LeftFoot        lower left hand: the Fist
  ├ RightLeg        └ RightFoot       lower right hand: the Waver
  └ TailBone                          long end of the cloak, runs out like ink
```

| Stage | Bones it really uses |
|---|---|
| Baby, two curls | Root, Hip, Spine, Head, Jaw, Tail; its two curls use the Arm and Hand bones, and it grabs things with them |
| Grown, two floating hands | the same, but now the Hand bones carry the Butler and the Thief; wing and leg bones move nothing |
| Apex, six floating hands | all 18 |

**The six hands, its signature.** The rig has no finger bones, so every hand has one fixed pose, and that pose is its character:

| Hand | Pose | Character |
|---|---|---|
| The Pointer | one finger out | knows everything better, tells on everybody |
| The Thumb | thumb up | thinks everything is great, also the bad things |
| The Butler | flat palm, open | serves, holds doors open, is ashamed of the others |
| The Thief | thumb and finger pinched | takes things: snacks, hats, the health bar for a moment |
| The Fist | closed | is easily offended |
| The Waver | all fingers spread | says hello to everybody, also to the enemy, also during the attack |

**The hands give it away:** before each attack all the others turn round and point their fingertips at the hand that is going to strike, and that one glows hot pink. It would so much like to be mysterious. That is the player's cue. The Grown has two hands, so one points at the other. The Baby points one curl at the other, and gets it the wrong way round.
**It dims the light:** where it is, it is evening. A soft round shadow lies under it, and small lamps nearby burn lower, out of respect.
**The eyes:** the Baby has one huge eye. The Grown has one slanting eye and one closed eye on each horn. The Apex has one great eye and three small open ones on each horn, and they never all look in the same direction.
**Egg: `Master_Egg`:** RootBone (floor shadow) and ShellBone (shell and crescent on top). The corona ring is a separate mesh turned by script.
**Attachments:** GroundAttachment, ChestAttachment (black-hole core and aura), MouthAttachment, LeftHandAttachment and RightHandAttachment (the Butler and the Thief). The egg has Ground and Chest only.
**Mutation parts never add bones.** Hats, masks and horns follow HeadBone, collars SpineBone, gloves, rings and tools the six hand bones, cloak hems HipBone and TailBone. Rings, planets and other floating parts are separate small meshes moved by script.

## 2. Stages
| Stage | Model | Levels | Height | Shape | Character | Triangles |
|---|---|---|---|---|---|---|
| 1 Egg, Eclipse | Egg | before hatching | 3 | perfectly black egg, a thin violet ring of light behind it, a small crescent on top, a crescent-shaped slit in front | swallows the light, politely | under 1,500 |
| 2 Baby, Voidling | Stage1 | 1-4 | 2.5 | a small dark wisp like a drop upside down, one huge eye, two long curls on its head | afraid of the dark, and it is the dark | under 4,500 |
| 3 Grown, Riftwatcher | Stage2 | 5-8 | 4 | a slim horned shadow without legs, one slanting eye, two large floating hands | practises being frightening in front of a mirror | under 4,500 |
| 4 Apex, Eventide Sovereign | Stage3 | 9-10 | 7 | a giant cloak of night, a black hole in the chest, a blazing ring round it, tall horns full of eyes, six floating hands, small planets | gentle, tired, unbelievably powerful, sorry about its hands | up to about 10,000 |

Heights are in studs and are my suggestion.
**Normal colours:** evening violet #8A3CFF, night ink #120A24, moon lilac #E3B8FF, last-light pink #FF4FA8, ember rose #FFB38A.
**Secret rule kept:** floating parts and the biggest silhouette: horns, hands, ring and planets.

## 3. Everyday animations (30 frames per second)
The body is slow and noble; the hands are quick and rude. Every clip has one thing that the body does and one thing that a hand does behind its back.

| Clip | Frames | Bones that carry it | Baby | Grown | Apex | Effect |
|---|---|---|---|---|---|---|
| Idle | 60 loop | Root bobs, hands drift | looks behind itself, sees its own tail, gets a fright | the Thief creeps toward us, the Butler pulls it back | sits on nothing like on a throne; two hands play cat's cradle, the Waver waves | ink drifts up, a crescent circles |
| Walk | 30 loop | Root tilts, TailBone trails | hops from one patch of light to the next | glides; the hands walk beside it on their fingertips | does not move; the evening moves, and it is in it | its own print glows and fades, crescents jump up |
| Run | 20 loop | Root far forward, hands behind | curls spin like a propeller | steps into a tear, comes out in front | six hands carry it like a sedan chair | a tear in the air closes behind it |
| Happy | 45 loop | all hands clap | curls clap, it squeaks, looks round to see who that was | the hands do a high five and miss | the hands clap from three sides, the Fist knocks on the table | claps from three sides, crescents |
| Eat | 50 | hand takes it 1-12, Jaw chews 13-38, swallow 39-50 | pushes it in with both curls | the Thief steals it, the Butler puts a plate under it | the food goes from hand to hand; the last one eats it behind its back, the chest burps | the food's own effect at frame 39 |
| Egg idle | 40 loop | ShellBone bobs very slowly | | | | a thin violet ring round a hole in the light |
| Egg wobble | 24 | ShellBone | | | | the light bends toward it for a moment |
| Egg hatch | 30, `TriggerVFX` at 18 | ShellBone | | | | all light is sucked in, the egg folds into nothing, something looks out |

**Battle clips (24 frames each):**

| Clip | Motion | Marker |
|---|---|---|
| Ability_Free | the hands point at the Pointer 1-6, it glides out alone and flicks the foe on the forehead 7-11, comes back, the Thumb is impressed 12-24 | `TriggerVFX` at 7 |
| Ability_Melee | the body bows deeply 1-7, and out from under the bow three hands sweep across, one after the other 8-12, it straightens up, as though nothing had been 13-24 | at 8 |
| Ability_Ranged | two hands take hold of the air and pull it apart 1-9, a beam comes out of the tear 10-14, the Butler closes it again, neatly 15-24 | at 10 |
| Ability_AoE | all hands lift up like curtain cords 1-10, pull down: evening 11-15, stillness 16-24 | at 11 |

## 4. Evolution
| Change | Animation | Effect |
|---|---|---|
| Egg to Baby (60 frames) | all the light nearby leans toward the egg, long, thin 1-20; the ring goes out 21-29; at 30 the egg folds into itself, once, twice, gone; nothing; then, plop, a hole the size of a coin, and out pops the baby like a cork 31-45; it looks back into the hole, lifts it up at the edge like a carpet, pushes it out of sight 46-60 | light sucked in, one dark beat, a tiny portal |
| Baby to Grown (75) | from behind, out of the dark, two hands tap it on both shoulders 1-14; it looks left, looks right 15-29; swap at 30 while the hands close round it; the air tears open from inside, first one horn, then the other 31-52; it steps out, sees the hands, and they are its own; they shake hands 53-75 | a black tear with pink edges, ink splashes |
| Grown to Apex (90) | bows, and does not come up again; the bow goes into the floor 1-29; swap at 30, the screen is dim; a spark, and the ring ignites, once round 31-45; the horns rise through it like towers, eyes open, one after another 46-60; the hands arrive, one, two, three, four, five; it waits; it clears its throat; the sixth comes running, late, waving 61-90 | dim screen, ring of fire, six arrivals with a soft thud each |

A mutation keeps these moves and swaps in its own material, colours and gain effect.

## 5. Powers
| Power | Stats | Clip | What happens |
|---|---|---|---|
| Bonk (basic) | 30, no cooldown | Ability_Free | a floating hand goes over to the foe and flicks it on the forehead |
| Night Swipe (element 1) | 110, 9 s | Ability_Melee | three hands, three claw marks that tear the air open; for a moment one sees stars behind it (`Blitz_Slash`) |
| Dark Veil (element 2, level 5) | shield, 14 s | Ability_AoE | night closes round it like a cloak; only its eyes look out, and one hand, waving (`Aegis_Halo`) |
| Food and combo powers | from the food | Free, Melee, Ranged or AoE | use its colours #8A3CFF and #FF4FA8, or its mutation's |
| Ultimate move | clip only, no power uses it yet | Ability_Ultimate 36f | it breathes in the light of the arena, only the ring remains 1-12, six hands stand round the foe in the dark like people round a bed 13-18, they close the evening over it, like a book 19-24, open it: empty; the foe falls from above; the Butler puts its hat back on 25-36 |

Strong against Sound and Cosmic. Weak to Light and Mind. Rainbow Night helps it, Golden Hour hurts it.

## 6. Food, combos and status effects
It is Secret, so it eats all 15 foods, gets all 15 mutations and can make all combos.

**What it does with each food. The effect fires on the swallow, frame 39 of Eat.** The built effect is the shared food effect, a spare hand wipes its mouth and crescents spin. The Baby does the same with its curls, the Grown with two hands.

| # | Food | Power | Eating animation | Swallow and body |
|---|---|---|---|---|
| 1 | Bread Crumb | Crumb Toss | is served one crumb on a silver tray, with a cover | crumbs hop; the Thief had the loaf all along |
| 2 | Taco | Shell Up | each hand holds one corner, a taco has not got six corners | a golden taco shell snaps shut round it, the hands knock: let us in |
| 3 | Banana | Slip Kick | the Thief peels it, the Waver throws the peel over its shoulder | the hands slip, although they float; nobody knows how |
| 4 | Noodles | Slurp | one single noodle, very elegant, it is forty metres long | a noodle whirl spirals into the chest like into a drain |
| 5 | Ice Cream | Frost Jab | licks it; the black hole licks it too | all eyes on the horns squeeze shut, one after another |
| 6 | Hot Sauce | Pepper Burst | the Thumb: go on, it is quite mild | the ring round its chest burns red, the hands fan it |
| 7 | Sushi | Blade Roll | two hands are the chopsticks | two clean cuts; the evening has a slit, day looks in |
| 8 | Pizza | Cheese Wall | six slices, six hands, none left for the mouth | cheese threads from hand to hand, a net like a cradle |
| 9 | Energy Soda | Sugar Rush | the hands shake the can. All of them. | the hands orbit so fast that they become a ring |
| 10 | Dragon Fruit | Dragon Breath | knocks on it first, it is somebody's egg after all | a pink fire cone, out of the chest, which surprises everyone |
| 11 | Golden Burger | Golden Age | puts on a bib; the hands sing grace | a golden sunrise in its middle; it has never seen one from this near |
| 12 | Star Candy | Supernova | hides it behind its back: in which hand? | light goes in, silence, the horns light up like candles |
| 13 | Moon Cheese | Eclipse | hangs it up, looks at it for a while, takes a bite: crescent | night falls round it; it feels at home |
| 14 | Nebula Smoothie | Nebula Veil | six straws | violet clouds under the cloak, little finger out |
| 15 | Black Hole Donut | Event Horizon | holds it against its chest: they fit | hole swallows hole; both say pardon |

Lucky Taco (from the pack, no power): the hands draw lots for it. The Thief wins. It gives it away, to us, nobody can believe it.

**Combo unlock (45 frames): the foods circle its head 1-14, six hands catch them out of the air and press them together at 15, the ball glows between the fingers, the hands are red-hot and pretend that it does not hurt 16-30, then they open and the effect comes out, and the hands applaud in the dark 31-45.**

| Combo | Foods | What it does | Effect |
|---|---|---|---|
| Street Feast | Taco, Noodles | orders for six | a night market lights up, plates land in a ring |
| Sweet Slip | Banana, Ice Cream | slides in a sitting position, straight as a candle, no expression | a frozen banana slide carries it round |
| Snack Box | Bread Crumb, Taco, Banana | the hands fight over the toy at the bottom | a box of light bursts open full of snacks |
| Spicy Taco | Taco, Hot Sauce | the Fist boxes it round like a punching ball | a burning taco races round it |
| Fire Roll | Hot Sauce, Sushi | sends the hands in first | a black and red wheel of fire |
| Party Night | Pizza, Energy Soda | the hands dance, the body looks away, one horn nods along | coloured spots, notes and confetti on the beat |
| Tropical Inferno | Banana, Dragon Fruit | the Butler comes with an umbrella and drinks | a volcano with palms erupts under it |
| Cosmic Diner | Golden Burger, Moon Cheese | tips far too much, the Thief takes it back | a flying diner beams dinner down |
| Starfall | Star Candy, Black Hole Donut | catches the stars, one per hand, juggles, bows | shooting stars rain into a dark pool and leap out again |
| Big Bang | all five legendary foods | all hands hold on to one another | five lights fall together, white, then a new universe |

**Status effects (animation of the body, then the effect):**

| Status | Body | Effect |
|---|---|---|
| Burn | five hands beat out the flames, the Waver fans them | flames on its back, smoke above |
| Stun | the hands forget to whom they belong and hang on to the enemy | crescents circle its head |
| Shield | the hands stand round it, palms out, back to back | a ring of hands |
| Heal | the Butler puts a plaster on it, the Thief takes off the old one | plus signs rise in a ring of light |
| Boost | all eyes on the horns open at the same time | arrows climb round it and its core burns |
| Cleanse | the hands shake it out like a carpet and beat the dust from it | a clean ring sweeps out and the flames go out |

## 7. How to make the images
Every prompt is complete: paste one, get one image. Save each picture in `images/` with the name in [RESOURCES.md](RESOURCES.md), for example `011_Stage3_Frozen.png`.
1. **Normal look first (section 8).** For the Egg, Baby, Grown and Apex attach your black-hole lord reference as image 1.
2. Fix one thing per message, for example: "Make the horns twice as tall. Keep everything else identical."
3. **Count the hands.** Image tools often get this wrong. For the Apex write: "It has exactly six floating hands, three on each side, and no arms. Each hand is separate, ends in a clean cuff at the wrist, and has a thumb and three fingers. Remove all others. Keep everything else identical." For the Grown the same with exactly two. The Baby has none.
4. **Then the mutations (section 9).** Attach your finished normal picture of the same stage as image 1. This keeps it the same creature in all fifteen.
5. **It is black, so check it small.** Shrink the picture to the size of a stamp. If you can no longer see horns and hands, write: "Make the rim light twice as bright and the background lighter. Keep everything else identical."
6. When you love one, paste this in the same chat to get the picture I build from. Its name ends in `_Clean`:

> Show exactly this creature again as a model sheet for a 3D artist: front three-quarter view, floating upright and relaxed, every floating hand clearly apart from the body and from the other hands, the cloak hanging down straight. Keep the number of hands, every shape, ornament, colour and surface pattern identical. Show only the solid creature with empty space around it: no ring, planets, tools or other detached pieces except its own hands, no particles, beams, smoke or floor effects. Even neutral studio light, bright enough to see the dark surfaces, plain mid-grey background.

(For an egg, replace the pose words with "upright on a plain floor".) Ring, planets and tools get a picture of their own: "Show only the ring, planets and tools of image 1, next to each other, nothing else, plain mid-grey background."

## 8. Normal look

**Egg: Eclipse**
> Design a creature egg for a video game, the egg of the black-hole lord in image 1. Use the colours of image 1, moved toward night ink, evening violet and last-light pink. The shell is so black that one sees no surface, only an egg-shaped hole in the evening, and exactly behind it stands a thin ring of violet fire like the sun behind the moon, with small pink flames licking outward. On top sits a small lilac crescent, tilted like a hat. In front a crescent-shaped slit has opened, a very thin one, and in it pink-white light, the brightest point, and the edge of an eye that is pretending to be asleep. Everything round it leans toward it a little: the grass, a street lamp, bent over like a flower, its light stretched to a thread. A tiny moth in a woolly scarf sits in front of the lamp, looks at the lamp, looks at the egg, and is torn between them. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot pink and violet rim light, deep violet dusk background.

*Animation and VFX:* The lamp bows a little lower. The light runs over into the egg, slurp. Dark. A small burp. The lamp goes on again. The moth has decided.

**Baby: Voidling**
> Redesign the black-hole lord in image 1 as a baby pet for a video game. Cute and funny. A small dark wisp like an ink drop upside down, night black with a soft violet edge, its pointed tail curled in like a question mark. Nearly all its face is one gigantic round eye, lilac with a pink crescent for a pupil, and under it a tiny mouth with one single tooth. On its head grow two long soft curls, rolled up at the ends, and it uses them like arms: with the left one it is hugging a small night light shaped like a sun, tightly, and with the right one it is holding a sign: NOT AFRAID. It has just popped out of a tiny round portal in the floor, one corner of which is folded up like a carpet. Its own shadow behind it is larger than it is, and it has just noticed that, eye wide. The sun night light, warm pink and gold, is the brightest point. Eye-level three-quarter view, whole creature and both curls in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot pink and violet rim light, deep violet dusk background.

*Animation and VFX:* It looks at its shadow. The shadow looks at it. It holds out the night light to the shadow. The shadow takes it. Now it is dark. They both scream.

**Grown: Riftwatcher**
> Redesign the black-hole lord in image 1 as the young, stronger form of a pet for a video game. Clever and dangerous. A slim, tall shadow without legs, night ink, flowing out below into a tattered cloak whose tips drip upward like smoke. Two tall horns, curved like a crescent moon, with one closed eye in each. In its face one single slanting eye, burning pink. Its chest has a small round hole with a spark circling in it. Exactly two large elegant hands in violet gloves with claws float left and right of it, joined to nothing, and they have taken hold of the air in the middle of the picture and are tearing it open like a curtain: behind the tear lies a different evening, a violet sea with two moons, and hot pink light bursts along the torn edge, the brightest point. Scraps of the air flutter down like paper. A pocket mirror is stuck in its cloak, and a note: LOOK MORE ANGRY. Low three-quarter view, dynamic pose, whole body in frame, exactly two floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot pink and violet rim light, deep violet dusk background.

*Animation and VFX:* It tears the air open, terrible, thunder, pink lightning. On the other side somebody is having supper. Pardon, wrong door. One hand closes it, the other one waves.

**Apex: Eventide Sovereign**
> Redesign the black-hole lord in image 1 as the key art of a final boss pet for a video game. Huge, noble and overwhelming. The sun has just gone, and what stands on the horizon in its place is not a mountain. A gigantic floating ruler without legs, its cloak of night ink falling over cities and seas, and wherever its hem lies, the lamps are coming on. In the chest yawns a perfect black hole, deep, calm, and round it blazes a broad tilted ring of violet, hot pink and white fire, bent up over the top by its weight, the brightest point. Two mighty horns, curved like crescent moons, tower into the sky, on each three open lilac eyes looking in different directions, and in the dark face one great, kind, terrible eye. Exactly six colossal hands in violet gloves with golden cuffs float round it without arms, three on each side: one points, one has its thumb up, one is open like a servant's, one is pinching a star between two fingers, one is a fist, and the last one, right at the bottom, is waving at us with all its fingers. Small planets circle through between the fingers. On one of the horns, quite calm, sits a moth in a woolly scarf. Low camera looking up, three-quarter view, whole body and ring in frame, exactly six floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot pink and violet rim light, deep violet dusk background.

*Animation and VFX:* It lowers its head, and it is evening. The birds stop. Five hands turn round, very slowly, and point at the sixth. The sixth looks over its shoulder. It had only wanted to wave. It glows.

## 9. Mutations
The creature gets the mutation from its first serving of the food, or from a lucky roll. It keeps the mutation and the power, and the mutation grows with it. Each one has a shared set of moves, colours and a gain moment, and then its own look and its own animation at every stage.

| # | Mutation | Food | Power from that food | Idea |
|---|---|---|---|---|
| 1 | Overgrown | Bread Crumb | Crumb Toss | Six hands, and every one of them has teeth. Please feed only the ones that say please. |
| 2 | Gilded | Taco | Shell Up | The greatest thief in the world. It has given you your watch back. It was a different watch. |
| 3 | Toxic | Banana | Slip Kick | Somebody stuck it under a table in 1994. It has been chewed, and it has never forgiven that. |
| 4 | Ancient | Noodles | Slurp | It has been bandaged for four thousand years. Nobody has asked where it hurts. |
| 5 | Frozen | Ice Cream | Frost Jab | When you shut the fridge, the light goes out. This is the one who switches it off. |
| 6 | Mecha | Hot Sauce | Pepper Burst | A car wash. You drive in at the front. Nobody has asked whether you have got a car. |
| 7 | Voidtouched | Sushi | Blade Roll | In the evening you see yourself in the dark window. Today you have six hands. You wave. It waved first. |
| 8 | Cosmic | Pizza | Cheese Wall | It plays marbles with planets. It is Saturn's turn. Do not cough. |
| 9 | Prismatic | Energy Soda | Sugar Rush | Saturday, half past nine. The evening has got out its glitter suit. |
| 10 | Celestial | Dragon Fruit | Dragon Breath | Where do all the single socks go? Up. It has got every one of them, and it is looking for the other. |
| 11 | Genesis | Golden Burger | Golden Age | The beginning was not planned. They played rock, paper, scissors for it. That is why there is the platypus. |
| 12 | Supernova | Star Candy | Supernova | Six hands and one star that is about to go off. Whoever is holding it when the music stops has lost. |
| 13 | Eclipse | Moon Cheese | Eclipse | A vampire on holiday. He has had it made dark at noon, so that he can finally go to the beach. |
| 14 | Nebula | Nebula Smoothie | Nebula Veil | A spoonful of sugar fell into the black hole. The black hole was turning. Now the sky is candyfloss. |
| 15 | Singularity | Black Hole Donut | Event Horizon | Somebody has pulled the plug out of the universe. It only wanted to clean the bath. |

### 9.1 Overgrown (Bread Crumb)
**Six hands, and every one of them has teeth. Please feed only the ones that say please.**

**Colours:** flytrap green #5FBF3A, throat red #FF2F5E, glow lime #CBFF3F, bog black #10180F, nectar gold #FFD24A.

**Everyday moves:** Idle: the hands open, wait, look like flowers. Walk: on roots, slurping. Run: the hands bite their way forward. Eat: snap; which one was that? All look innocent; one is chewing.

**Moment it gains the mutation (30 frames):** A tiny seed falls into its black core, plip (1-12), it swallows, there is a rumbling, a green shoot comes out, looks round, says nothing (13-18), and on its hands long lashes grow, the palms go red, and snap, snap, snap, they have got mouths, and they are all hungry at the same time (19-30).

**Its powers:** Night Swipe becomes three snaps, one after the other. After the third the enemy is missing a shoe. Crumb Toss and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the thin ring of light behind it, the small crescent on top and the crescent-shaped slit in front, and change the rest as described. The shell is two closed halves of a gigantic flytrap leaf, thick, green, with long lashes interlocked like fingers. Behind it the ring is a hoop of thorny vine with glow lime sap running in it. The crescent on top is a curved pitcher flower with a lid. The slit between the lashes shines throat red and lime, sweet and sticky, the brightest point, with an eye in it that is trying to look like nectar. It stands in black bog with bubbles. On its front a wooden sign hangs from one lash: FREE HUGS. A tiny fat fly with a napkin round its neck and a menu under its arm has just landed on the edge, right on it, and is ordering. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark swamp green background.

*Animation and VFX:* The lashes twitch. Not yet. The fly orders a starter. Twitch. Not yet. It orders a dessert too. Hatch: snap; open again; the fly stands there with an umbrella up. Behind it the egg falls apart like a salad, and the baby spits out the napkin.

**Baby**
> Redesign the baby in image 1. Keep it a small floating wisp with a pointed tail, one huge round eye, a small mouth and two long curls on its head which it uses like arms, and change the rest as described. Cute and funny. The baby is a round green bud on a wisp of roots, one gigantic throat-red eye between two leaf lids with long lashes. Its two curls are two young flytraps on stalks, with little teeth, and they have minds of their own: the left one has bitten the right one, the right one has bitten a spoon. A bib of moss. It is being fed: on a high chair made of a toadstool, and in front of it hovers a fly in an apron with a tiny spoon, who is doing the aeroplane, brrrm, although she herself would be simpler. The baby has got its mouth wide open and keeps its eye firmly on the spoon, because it has promised. A drop of lime nectar on its single tooth is the brightest point. Eye-level three-quarter view, whole creature and both curls in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark swamp green background.

*Animation and VFX:* The aeroplane lands. Yum. Now the fly. The baby thinks. It closes its mouth, points a curl at the fly: you now. It gives her a spoonful. The curl bites the spoon.

**Grown**
> Redesign the young shadow in image 1. Keep it a slim floating figure without legs, with two tall curved horns, one slanting shining eye and exactly two large hands that float free without arms, and change the rest as described. Clever and dangerous. The gardener has not come home yet, but his boots have. A slim figure of dark vines rises from the bog, cloak of pitcher plants with little lids flapping up and down, horns of twisted thorn wood, on them red flowers that turn after you. One slanting lime eye. The two floating hands are fully grown flytraps, large as car doors, palms throat red and wet, lashes like sabres; one of them is wide open right in front of us, with a sugar-sweet drop hanging in the middle, and in the drop there is a small, tempting picture of a taco; the other one is just closed, and it bulges, and it says from inside: excuse me? Roots crawl out in all directions. The fly stands on a horn with a tiny megaphone. The glowing taco drop is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, exactly two floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark swamp green background.

*Animation and VFX:* The enemy knows that it is a trap. It is a good taco. The enemy knows it. It goes one step closer. The other hand politely holds the lashes aside for him.

**Apex**
> Redesign the sovereign in image 1 as the key art of a final boss pet. Keep it readable as the same giant floating figure without legs, with tall horns set with eyes, one great eye, a round dark core in its chest with a blazing ring round it, small spheres in orbit and exactly six large hands that float free without arms, three on each side, and change the rest as described. Huge and overwhelming. At the end of the garden path there was never a wall. There was a mouth, and it was patient. A monster of green, as high as the rainforest, floats over a steaming moor, cloak of thousands of pitcher flowers, lianas, ferns, dripping with golden nectar, with lost things glittering in it: garden gnomes, a lawn mower, a bus stop, still with people waiting. Horns like ancient thorn trees, with red flower eyes all along them. In the chest, where the black hole was, opens the largest pitcher in the world, a deep dark throat, round it a blazing ring of lime and gold nectar, bubbling, sweet, the brightest point. Exactly six floating hands, gigantic flytraps with lashes like whale ribs: one open, one closed, one chewing, one with a toothpick, one that has bitten into the moon, one that is being fed by a very small fly in an apron, spoon by spoon, bite for bite. Spheres of dew circle it, and in each a green sun. Low camera looking up, three-quarter view, whole body and ring in frame, exactly six floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark swamp green background.

*Animation and VFX:* All six open. The jungle smells of cake. The fly takes off its apron, folds it, claps its hands twice: dinner. They have waited so politely. Snap.


### 9.2 Gilded (Taco)
**The greatest thief in the world. It has given you your watch back. It was a different watch.**

**Colours:** stolen gold #FFC933, velvet night #1B1030, ruby red #E0214C, pearl white #FFF6E4, emerald #17B27A.

**Everyday moves:** Idle: looks at its watches, seven, all different times. Walk: on tiptoe, with music. Run: bell, light, over the roofs. Eat: eats yours.

**Moment it gains the mutation (30 frames):** A golden coin rolls past, slowly; a hand looks after it; the others shake their fingers (1-12), snatch; it falls quite dark, a siren, a beam of light searches over the wall, there it is, white gloves, a mask, caught; the light goes on: it is wearing the lamp (13-18), it opens its cloak: watches, chains, crowns, a tap, the door handle of this room, everything in gold (19-30).

**Its powers:** Night Swipe becomes three very quick movements. The enemy has no belt any more. It takes the enemy a while to notice. Shell Up and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the thin ring of light behind it, the small crescent on top and the crescent-shaped slit in front, and change the rest as described. The shell is black velvet with a golden safe built into it, wheel, bolts, combination lock. Round the back the ring is a stolen halo, still with the price tag. The crescent on top is a golden moon which is missing from the sky; up there hangs a note: BACK SOON. The slit is the door of the safe, open by a crack, hot golden light, the brightest point, a careful eye, and one can see glittering heaps. A red carpet, round it four golden posts with a red cord, laser beams, seven locks, a sign: THE MOST VALUABLE EGG IN THE WORLD. On a chair beside it a small pug in a guard's uniform is asleep, his cap over his eyes, and his whistle, his keys, his sausage and one of his shoes are already lying behind the door of the safe. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet night background.

*Animation and VFX:* The door opens another crack. It pinches the cord. The posts. The carpet, slowly, from under the pug. The pug snores. Hatch: all alarms at once! The pug jumps up. There is nothing there any more, only a small card: THANK YOU, and a baby with his cap on.

**Baby**
> Redesign the baby in image 1. Keep it a small floating wisp with a pointed tail, one huge round eye, a small mouth and two long curls on its head which it uses like arms, and change the rest as described. Cute and funny. The baby has just learned it from its hands, and it does not have any hands yet. A round wisp of black velvet with a tiny golden mask that has only one hole, and in it one huge, shining, innocent eye. Its two curls have wrapped themselves round a golden teapot, larger than itself, and it is carrying it away, on the tip of its tail, whistling silently. Under its little black cape everything clinks: spoons, a door bell, a trophy FOR HONESTY. A trail of teaspoons leads up to it. It stands in the full beam of a torch. It believes that it cannot be seen, since it has shut its eye half. The pug with the torch, in only one shoe, is out of breath, and is also a bit touched. The light on the golden teapot is the brightest point. Eye-level three-quarter view, whole creature and both curls in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet night background.

*Animation and VFX:* It puts down the teapot, very slowly. It pushes it toward the pug. The pug nods, takes it. The baby drifts off, whistling. The pug looks down at himself. The other shoe.

**Grown**
> Redesign the young shadow in image 1. Keep it a slim floating figure without legs, with two tall curved horns, one slanting shining eye and exactly two large hands that float free without arms, and change the rest as described. Clever and dangerous. It left you a letter, that it would come tonight at twelve. It is one minute past, and you are holding an empty frame. A slim figure on a roof ridge before a gigantic golden moon, cloak of black silk, thrown open by the wind: gold on the inside, hundreds of watches, crowns, keys. Horns with golden rings threaded on them like on fingers. A half mask of gold, in it one slanting emerald eye. The two floating hands wear snow-white gloves with not a speck on them; the one holds, between two fingers, a ruby as large as a fist, tilted against the light, red fire inside it, the brightest point, and the other lets a grappling rope whirl round, as sharp as a wire. Searchlights cross behind it. Police whistles. The enemy's sword is tucked in its belt with a little receipt on it. All the pigeons on the roof are wearing jewellery. Low three-quarter view, dynamic pose, whole body in frame, exactly two floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet night background.

*Animation and VFX:* The enemy reaches for his sword. It isn't there. It points at itself: this one? It gives it back. He takes it. The sword. The gloves. The trousers button. He looks up. It holds up the button, bows, and lets itself fall backward off the roof.

**Apex**
> Redesign the sovereign in image 1 as the key art of a final boss pet. Keep it readable as the same giant floating figure without legs, with tall horns set with eyes, one great eye, a round dark core in its chest with a blazing ring round it, small spheres in orbit and exactly six large hands that float free without arms, three on each side, and change the rest as described. Huge and overwhelming. They locked up everything of value. They forgot that somebody had to take the locks. A giant in a coat of velvet night floats over a golden city, and the city is in his coat: towers, bridges, a cathedral, sewn into the lining with fine stitches, all windows lit. Horns with stacks of stolen crowns on them, with ruby eyes, winking alternately. A golden carnival mask, in it one great emerald eye, amused. In the chest stands an endless vault, round, black, its open door a ring of gold as broad as an avenue, wheels, bolts, blazing coins whirling round in it, the brightest point. Exactly six floating hands in white gloves: one turns the dial of the night, listening, one holds the sun like a coin and bites on it, one passes the moon behind the back to the next one, one shows us an empty palm, one is wearing all the rings of Saturn, one is, at this moment, reaching out of the picture, toward our wrist. Golden spheres orbit, planets with the price tag still on. Deep down on a tower stands a pug in uniform, holding up a pair of tiny handcuffs, two sizes too small, for the forty-third year running. Low camera looking up, three-quarter view, whole body and ring in frame, exactly six floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet night background.

*Animation and VFX:* The giant looks down. He sighs. Holds out one wrist to him; there is no arm on it. Click. The pug salutes, tears in his eyes, has him, at last. Then five hands take the handcuffs, the tower and the evening. The badge he gets back. Polished.


### 9.3 Toxic (Banana)
**Somebody stuck it under a table in 1994. It has been chewed, and it has never forgiven that.**

**Colours:** sour lime #B4FF1F, bubble violet #A23CFF, gum pink #FF6FC8, bite black #150A1E, table yellow #FFD84F.

**Everyday moves:** Idle: blows a bubble, bigger, bigger, looks at it cross-eyed. Walk: schlup, comes loose, schlup. Run: stretches; the front is there already, the back is still thinking about it. Eat: chews. Goes on chewing. Chews tomorrow too.

**Moment it gains the mutation (30 frames):** Something drops down on its head from above, tock, a pink blob (1-12), it tries to pick it off, now it is on the hand, on the other hand, on all the hands, long threads everywhere (13-18), it gets itself more and more tangled, a ball, a very large ball; that chews; that blows a bubble, lime and glowing; peng (19-30).

**Its powers:** Night Swipe becomes three long threads. The enemy can go away. It will just always come back. Slip Kick and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the thin ring of light behind it, the small crescent on top and the crescent-shaped slit in front, and change the rest as described. The shell is a chewed lump of gum in the shape of an egg, violet, glossy, with tooth marks and a clear fingerprint, lime juice glowing in the dents. Round the back the ring is a stretched gum thread, spinning, dripping. The crescent on top is a piece of orange peel that has got stuck. The slit in front is a bubble that is just growing, thin, lime, shining from inside, the brightest point, in it one swollen, offended eye. It hangs upside down under a yellow school table, on which it says from below: LENA WAS HERE, 1994. Next to it there hang older ones, grey, hard, with little beards, playing cards. A tiny ant with a climbing helmet and a rope stands underneath, all six feet stuck, and she keeps on saying: it's fine. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* The bubble gets larger. The old ones hold their cards more tightly. The ant pulls up one foot. Now it is stuck to her helmet. It's fine. Hatch: peng. The gum is all over everybody's faces, and on the ant sits the baby, stuck, and it says: Mama.

**Baby**
> Redesign the baby in image 1. Keep it a small floating wisp with a pointed tail, one huge round eye, a small mouth and two long curls on its head which it uses like arms, and change the rest as described. Cute and funny. The baby is a soft pink and lime gum blob, already chewed twice, one huge glossy eye in it with a bit of fluff on it, a hair, half a sticker. Its two curls are long gum threads which are stuck to everything: one to the ceiling, one to a shoe, and the shoe is just walking away. The face is slowly getting broader. It is proud: it is blowing its first bubble, lime green, glowing, much larger than itself, and it is already lifting off the floor. In the bubble sits the ant and is having breakfast. All around stand small sweet wrappers and clap. The highlight in the thin lime skin of the bubble, before it bursts, is the brightest point. Eye-level three-quarter view, whole creature and both curls in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* It drifts up. It looks down. It is a very long way. It would like to say help. For that it would have to open its mouth. The ant shakes her head slowly.

**Grown**
> Redesign the young shadow in image 1. Keep it a slim floating figure without legs, with two tall curved horns, one slanting shining eye and exactly two large hands that float free without arms, and change the rest as described. Clever and dangerous. Go on, pull. It likes that. A slim, tall figure of violet and black gum, twisted like a rope, drawn out long into the air, dripping, with lime acid shining through where it gets thin; the cloak is a curtain of threads, in it hang boots, spears, a helmet and a bicycle bell. Horns, two long peaks, still sagging a little. A slanting lime eye which slides slowly down the face and is pushed up again. The two floating hands are gigantic sticky gum hands on nothing, fingers like tyres, and one of them has given the enemy a high five, one second ago, and is now moving away, further, further, sixty metres of thread between them, humming, thin, taut, violet. Between its teeth it has got a bubble full of bubbling lime gas, the brightest point. The ant stands on a horn, stuck there, and points forward. Low three-quarter view, dynamic pose, whole body in frame, exactly two floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* Twang, goes the thread. The enemy looks at his palm. He looks along the thread. Far over there somebody raises a gum hand and waves. Oh no, says the enemy. Then everything goes very fast.

**Apex**
> Redesign the sovereign in image 1 as the key art of a final boss pet. Keep it readable as the same giant floating figure without legs, with tall horns set with eyes, one great eye, a round dark core in its chest with a blazing ring round it, small spheres in orbit and exactly six large hands that float free without arms, three on each side, and change the rest as described. Huge and overwhelming. Every gum that was ever swallowed stays in there for seven years, they said. And after that? They all meet here. A colossus of a million chewed pieces, violet, pink, lime, tooth marks like craters, towers over a school that is stuck to him from below. His cloak runs down over the roofs in long glossy threads, houses, buses, a whole football team dangle in it, quite comfortable by now. Horns like twisted sticks of gum, wrappers of silver paper on their tips, bubbles with eyes along them. The great lime eye, offended for thirty years. In the chest a black hole, chewing, with a ring of molten lime sugar round it, bubbling, white-hot at the edge, the brightest point. Exactly six gigantic floating gum hands: one is blowing up a balloon made of the sky, two are pulling out the horizon between them, one is stuck to its own horn, one holds a tiny yellow school table, gently, one is stretched out to a small grown-up woman with a briefcase who is standing down there. Spheres of bubble gum turn round him, striped. The ant holds a sign: LENA? Low camera looking up, three-quarter view, whole body and ring in frame, exactly six floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* Lena looks up. Oh, she says. You are still here. The gigantic eye gets wet. It has kept her place, for the whole time. She scratches her name off the table, writes a new one on it: OURS. Then the eye turns to the enemy, and the bubble that comes now covers the whole sky.


### 9.4 Ancient (Noodles)
**It has been bandaged for four thousand years. Nobody has asked where it hurts.**

**Colours:** old linen #E6D3A3, tomb black #17120E, amulet aqua #3FF2DC, burial gold #D9A33B, scarab blue #2458C9.

**Everyday moves:** Idle: scratches itself under the bandage, cannot reach it, uses a spoon. Walk: arms out, no arms, hands out. Run: unrolls. Eat: through a gap; dust comes out at the back.

**Moment it gains the mutation (30 frames):** One end of a linen strip comes flying, pats it on the shoulder (1-12), and round, round, round, round, faster and faster, it is a spinning top, the hands are trying to help, now they are wrapped up as well (13-18), stop; everything white; a heavy lid falls shut; four thousand years, one can hear a cricket; the lid opens a crack: is it over? (19-30).

**Its powers:** Night Swipe becomes three strips of bandage. The enemy is well looked after. The enemy cannot move at all. Slurp and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the thin ring of light behind it, the small crescent on top and the crescent-shaped slit in front, and change the rest as described. The shell is a small golden coffin in the shape of an egg, with a painted face, a striped blue headdress, crossed hands, six of them, which the painter had not reckoned with, they go once round the back. Behind it the ring is a disc of the sun in aqua and gold. The crescent on top is a blue-glazed moon boat with tiny rowers. The slit is the gap under the lid, linen strips hanging out, aqua light streaming, the brightest point, and an eye that has been waiting for a very long time to see who it is. Stone walls with pictures, sand running down. In front stands a tiny scarab with a broom and a feather duster, the caretaker of the tomb, he has swept here every single day, for four thousand years, and there is still sand everywhere. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* The scarab sweeps. The lid goes up; a puff of sand. The scarab looks at it. He sweeps. A puff. He looks at the lid. The lid shuts very quietly. Hatch: rrrumm, the lid falls over, a gigantic cloud of dust, and in the middle of the freshly swept floor the baby sneezes.

**Baby**
> Redesign the baby in image 1. Keep it a small floating wisp with a pointed tail, one huge round eye, a small mouth and two long curls on its head which it uses like arms, and change the rest as described. Cute and funny. The baby is a little bundle of linen strips, wound much too thick and by somebody who was in a hurry, one huge aqua eye looks out, one bandage has slipped over it like an eye patch. Its two curls are two long loose ends of bandage, and the left one has caught in something, further back, round the corner. It has been running for quite a while, and it has not noticed that it is getting smaller and smaller at the back; its tail is already missing, one can see only air and a small golden bow. It is holding up its amulet on a string, proudly, a tiny blue beetle; that is the scarab, he is quite embarrassed. Behind it, along the entire corridor, round four columns and through a cat, runs the bandage. The aqua amulet light on its chest is the brightest point. Eye-level three-quarter view, whole creature and both curls in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* It runs on. Smaller. It is an eye with a bow. It stops. It looks back. At the end of the corridor somebody is holding the other end. It is the cat. It is a very good day for the cat.

**Grown**
> Redesign the young shadow in image 1. Keep it a slim floating figure without legs, with two tall curved horns, one slanting shining eye and exactly two large hands that float free without arms, and change the rest as described. Clever and dangerous. Whoever enters this room will have cold feet, for ever. It stands so on the door; the curse was cheap. A slim figure stands up out of a golden sarcophagus, without bending, the way a plank stands up: bandages in long strips floating round it as if under water, painted all over with signs that glow in aqua, and between the strips there is nobody, only darkness and stars. Horns as gold-plated crescents, a blue and gold striped cloth over them. One slanting aqua eye behind the gap. The two large floating hands are wrapped finger by finger, golden caps on the tips, sharp, and strips shoot out of them, whirling like snakes, hard as steel, right through the pillars. The sand is running upward. Stone guards with jackal heads turn their heads round, with a grinding noise. The scarab as a blazing amulet on its chest is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, exactly two floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* Who, says a voice like sand, has woken me? The enemy points to somebody else. The hands point at the enemy. The eye closes, tired. Do you know how long it took me to get to sleep?

**Apex**
> Redesign the sovereign in image 1 as the key art of a final boss pet. Keep it readable as the same giant floating figure without legs, with tall horns set with eyes, one great eye, a round dark core in its chest with a blazing ring round it, small spheres in orbit and exactly six large hands that float free without arms, three on each side, and change the rest as described. Huge and overwhelming. They built him a pyramid, so that he would have some peace. Then they opened a gift shop. An ancient king, taller than his pyramid, which he is wearing as a hat, slightly crooked, floats over the desert by night, cloak of endless linen strips, as broad as rivers, each one written full of stories, blowing across the dunes to the horizon. Two horns like golden crescents, eyes of blue enamel open along them. The face a cracked golden mask, half fallen off, behind it night and one great aqua eye. In the chest a round burial chamber, bottomless, black, round it a ring of golden sun boats and burning signs, turning, aqua-white fire, the brightest point. Exactly six gigantic floating hands, bandaged, golden fingertips: one holds a crook, one a fan, one lifts a sphinx by the scruff, one weighs a feather, one is trying to get at an itch in the middle of his back, for four thousand years now, one is hanging, tired. Spheres circle him, clay jars with lids, humming. On his shoulder stands the scarab with a feather duster, very small, very old, and has now seen what it is about. Low camera looking up, three-quarter view, whole body and ring in frame, exactly six floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* The scarab climbs down the back. A long way. He looks. He puts the broom to it. There. The great eye shuts. The hands go limp. Something goes through the desert that no living being has ever heard: aaaah. The curse is lifted. Then he sees the enemy, standing with a souvenir mug in his hand.


### 9.5 Frozen (Ice Cream)
**When you shut the fridge, the light goes out. This is the one who switches it off.**

**Colours:** fridge white #F4FBFF, freezer blue #7FD4FF, midnight blue #0F2350, lamp yellow #FFF0A8, forgotten green #8CC46A.

**Everyday moves:** Idle: hums; stops humming; that is worse. Walk: scrapes over the floor. Run: things fall out. Eat: nobody has seen anything; crumbs.

**Moment it gains the mutation (30 frames):** It gets cold; a hum (1-12), a white door goes past, opens, a yellow light, it looks in: ooh; a hand from inside takes it by the horn (13-18), door shut; dark; it hums; the door opens a crack, breath of frost, six blue fingers round the edge: it is mine now, all of it, except for the thing at the back, nobody knows what that is (19-30).

**Its powers:** Night Swipe becomes three doors that slam, bam, bam, bam. The enemy was in between, and is now fresh for longer. Frost Jab and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the thin ring of light behind it, the small crescent on top and the crescent-shaped slit in front, and change the rest as described. The shell is an old round fridge in the shape of an egg, white enamel, chrome handle, magnets on it holding a shopping list, a child's drawing of a black hole, a holiday photo of a penguin. Behind it the ring is a hoop of frost and light. The crescent on top is a slice of melon with a bite in it. The slit in front is the door, open one finger wide, yellow-white lamplight and cold steam pouring over the floor, the brightest point, and in the light an eye that has just been caught with its mouth full. It is night in a kitchen, moonlight on the tiles. Barefoot in front of it stands a tiny penguin in a dressing gown, a spoon in his flipper, and he has not seen us, and we have not seen him. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* The penguin opens it. Light. He shuts it. Dark. He opens it quickly. Light. He shuts it, opens it very slowly, the tiniest crack, and looks. In there, in the dark, one finger is on the switch. Hatch: both scream, the door flies open, peas, everywhere peas, and the baby has a yoghurt pot on its head.

**Baby**
> Redesign the baby in image 1. Keep it a small floating wisp with a pointed tail, one huge round eye, a small mouth and two long curls on its head which it uses like arms, and change the rest as described. Cute and funny. The baby lives in the vegetable drawer and has made itself nice. A small blue-white wisp with frost for fluff, one gigantic eye like the round yellow light in there, and it goes out when it blinks, click. It is wrapped in a lettuce leaf as a bathrobe. Its two curls are iced over and hold a piece of cake on which there stands, in icing: DO NOT EAT, THIS MEANS YOU, and it has eaten round the words very carefully, so that only the words are left. Beside it are its friends: half a lemon, an old pickle in a jar, waving, and at the very back something green with fur that has started to talk. The lemon pulls a face, but it always does. The yellow lamplight in its eye is the brightest point. Eye-level three-quarter view, whole creature and both curls in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Footsteps. Everybody into place! It switches off its eye, click, stands very still next to the mustard. The door goes. Somebody looks. For a long time. The door shuts. Click. The green one giggles.

**Grown**
> Redesign the young shadow in image 1. Keep it a slim floating figure without legs, with two tall curved horns, one slanting shining eye and exactly two large hands that float free without arms, and change the rest as described. Clever and dangerous. It is half past two at night, and you only wanted something small. A slim figure of blue ice and black, steaming cold, stands in the open door of a fridge which on the inside has no back wall, but goes on, rows of shelves, into the depths, to snow-covered mountains. The cloak is a curtain of plastic strips with icicles on them. Horns of clear ice, in them, frozen in: peas, a fish, a clock, half past two. One slanting eye, cold yellow, a lamp. The two floating hands are blue frosted, icicles for claws, one of them rests on the switch, one finger, the other holds a frost-covered cleaver of pure ice, white cold smoke pouring off it. In the ice of the floor one sees all those who also only wanted something small. They are holding spoons. The yellow lamp in its eye, flickering, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, exactly two floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* The enemy has a cheese sandwich in his hand. He puts it back. The eye looks. He puts back the cheese as well. The eye looks at his pocket. He puts back the olive. Click. Dark. Now you hear it hum.

**Apex**
> Redesign the sovereign in image 1 as the key art of a final boss pet. Keep it readable as the same giant floating figure without legs, with tall horns set with eyes, one great eye, a round dark core in its chest with a blazing ring round it, small spheres in orbit and exactly six large hands that float free without arms, three on each side, and change the rest as described. Huge and overwhelming. The cold must live somewhere in summer. A giant floats in the north wind, a glacier with a door in it, and the door is open. White enamel ice, chrome like armour, magnets as large as houses, his cloak a waterfall of frozen steam, rolling over the land, and the sea is standing still beneath it. Horns like icebergs, blue, with yellow lamp eyes, frozen in. In the great face one round lamp, tired, kind. In the chest behind the door the shelves lead away for ever, a tunnel of cold, black at the end, round it a ring of blue-white frost fire and blazing lamplight, the brightest point: there everything is stored that should last: the first snowball, a summer in a jam jar, a mammoth, asleep, a piece of birthday cake with a name on it, the last one. Exactly six gigantic floating hands of ice: one holds the door, one presses the switch and it is night, one carries an iceberg like an ice cube with tongs, one has caught a snowstorm in a freezer bag, one feels for something right at the back, one holds a very small plate. Spheres: frozen planets with a use-by date. In front of the tremendous door, tiny, barefoot, in a dressing gown, stands the penguin. Low camera looking up, three-quarter view, whole body and ring in frame, exactly six floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* The great hand comes. On the plate lies the piece of cake with the name on it. It is his name. It had been kept for him, right at the back, behind the mammoth. Eat, says the hum. The penguin eats. Everything waits. Then the giant looks up at the enemy. He has left the door open.


### 9.6 Mecha (Hot Sauce)
**A car wash. You drive in at the front. Nobody has asked whether you have got a car.**

**Colours:** brush red #FF3130, wash blue #1F6BFF, neon cyan #20F0FF, chrome #DCE6EE, rubber black #13161C.

**Everyday moves:** Idle: a brush turns, dries itself, turns. Walk: on rails that it lays for itself. Run: green light. Eat: soaks it first, foams, rinses, waxes, eats.

**Moment it gains the mutation (30 frames):** A drop of dirt lands on it, plitsch; it looks at it; all of its hands look at it (1-12), red light, a barrier comes down, water from every side, foam up to the horns, brushes, brushes, brushes, it goes round like a sock (13-18), a hot storm of air; quiet; ding, a green light; it stands there in chrome, one sees oneself in it: next, please (19-30).

**Its powers:** Night Swipe becomes three brushes, front, side, top. The enemy is very clean. The enemy has no eyebrows left. Pepper Burst and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the thin ring of light behind it, the small crescent on top and the crescent-shaped slit in front, and change the rest as described. The shell is a car wash as an egg: chrome ribs, a blue and white striped tunnel, neon tubes. Behind it the ring is a rail with a red brush running round it on it, foam flying. The crescent on top is a neon sign, a moon with a bubble: OPEN 24 H. The slit is the entrance, rubber strips hanging down, behind them steam, red and cyan light, a green traffic light for a pupil, the brightest point. Little price list: BASIC, SUPER, YOU WILL NEVER BE THE SAME AGAIN. In front of the barrier, in a very orderly manner, waits a tiny snail, her house covered in mud, moss and a bird's nest, a coin in her mouth. Behind her, a queue has formed, up to the horizon, they are all hooting. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* Green. The snail starts. Hoot, hoot. She has now travelled one centimetre. The light goes red. The egg looks at her. It looks at the queue. It switches itself to green again, holds it. Hatch: she is there! The brushes whirl, foam, steam, ding, and on the other side out come a gleaming snail and a baby with a towel round its head.

**Baby**
> Redesign the baby in image 1. Keep it a small floating wisp with a pointed tail, one huge round eye, a small mouth and two long curls on its head which it uses like arms, and change the rest as described. Cute and funny. The baby is a tiny rolling cleaning thing of chrome and rubber, floating, one huge round headlamp eye, with a wiper that goes to and fro on it, squeak, squeak. Its two curls are two spring arms with small turning brushes at the ends, red and blue, and it is polishing. It cannot stop. It has polished the floor, until one could see oneself, and then it has seen itself, and now it is polishing that one. A cap made of foam. All round it lie its successes: a zebra without stripes, a ladybird without spots, both of them looking down at themselves. The snail holds her house shut from inside. The cyan flash of the headlamp on the wet chrome is the brightest point. Eye-level three-quarter view, whole creature and both curls in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* It has discovered a spot on our screen. Squeak, squeak. It breathes on it. Squeak. It is not coming off. It fetches the large brush, twice as big as itself, and looks very determined.

**Grown**
> Redesign the young shadow in image 1. Keep it a slim floating figure without legs, with two tall curved horns, one slanting shining eye and exactly two large hands that float free without arms, and change the rest as described. Clever and dangerous. Please close the windows, fold in the mirrors and take leave of your loved ones. A slim machine of black rubber and chrome comes toward us on a rail of light, its cloak a curtain of whipping rubber strips, wet, glowing cyan along the edges. Horns, two high-pressure nozzles, hissing. In the narrow visor a red eye slides from left to right. The two floating hands are rotating brushes, taller than a man, bristles of steel wire, glowing at the tips, so fast that they scream, sparks and foam as sharp as snow crystals fly off. Behind it on the conveyor belt stand the ones who have been through: a dragon, pink and fluffy, a knight, blank, without a coat of arms, both smelling of lemons. A water jet, thin as a hair, cuts a car in two behind it, neatly. The plasma pump in its chest, cyan-white, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, exactly two floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* Neutral, please, says a friendly voice. The enemy's feet begin to move on the belt. Take your hands off the wheel. The enemy has no wheel. There is one now. The light turns green.

**Apex**
> Redesign the sovereign in image 1 as the key art of a final boss pet. Keep it readable as the same giant floating figure without legs, with tall horns set with eyes, one great eye, a round dark core in its chest with a blazing ring round it, small spheres in orbit and exactly six large hands that float free without arms, three on each side, and change the rest as described. Huge and overwhelming. The greatest wash programme of all, number 12, for planets. A gigantic space station of chrome, black rubber and neon hangs in the orbit, in the form of a ruler: horns like gantries with rows of red and cyan lamps as eyes, a visor with one great slowly turning warning light, a cloak of mile-long dark rubber strips, dripping with nebula foam. In the chest is the tunnel, round, black, endless, along its edge whirls a ring of red brushes, white-hot water and cyan plasma, the brightest point, and a planet is going in at the front, grey, dull, sticky, and is hooting. Exactly six floating hands of steel, as large as continents: one brush, one sponge the size of a sea, one nozzle, one hot-air blower with sunstorms in it, one is polishing a moon on its cuff, one has a tiny tree for the rear-view mirror between two fingers, scent: forest. Clean planets come out behind and circle it, blue, green, radiant, with little bows on them. In front of the planet, on the barrier, sits an old, gleaming snail in a uniform and is in charge of the button. Low camera looking up, three-quarter view, whole body and ring in frame, exactly six floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* The snail looks at the grey planet. It is ashamed. She looks at the price list. She takes a coin out of her house, polished, the same one as then, puts it in for it. She presses. It takes her a very long time to press. Then all brushes at once, all sirens, and on the belt, behind the planet, stands the enemy.


### 9.7 Voidtouched (Sushi)
**In the evening you see yourself in the dark window. Today you have six hands. You wave. It waved first.**

**Colours:** window black #07060D, breath grey #6E6787, eye magenta #FF2A93, curtain violet #35194F, streetlight rose #FFC1DD.

**Everyday moves:** Idle: does what you do, half a second too early. Walk: from pane to pane. Run: every window in the street, one after another. Eat: the food is lying in front of the pane; behind the pane it has gone.

**Moment it gains the mutation (30 frames):** It looks at its reflection in the dark; it tilts its head; the reflection tilts its head (1-12), it lifts a hand; the reflection lifts a hand, a second, a third, and lays them on the glass, from inside, they leave prints (13-18), it steps back; the reflection does not; it breathes on the pane, writes with a finger, in mirror writing: SWAP? (19-30).

**Its powers:** Night Swipe becomes three fingers, drawn very slowly down a pane. That noise. Blade Roll and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the thin ring of light behind it, the small crescent on top and the crescent-shaped slit in front, and change the rest as described. The shell is black glass, smooth as a window at night, and one sees a room mirrored in it, lamp, table, a chair; the chair is empty in the room, and in the glass somebody is sitting on it. Behind it the ring is a round window frame with peeling violet paint. The crescent on top is the moon, but only its reflection. The slit is a gap between two curtains, hot magenta light, the brightest point, an eye, quite close to the pane, and under it a patch of breath, coming and going, on the inside. Six handprints on the glass, small, all on the inside too. A black cat sits in front of it, back to us, tail puffed up, staring into it, as cats do; the cat in the glass is sitting with its face toward us as well. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The cat raises a paw. The one in the glass raises a paw. The cat stops. The one in the glass licks it. Hatch: very quiet; it does not break. It fogs over, a small hand wipes a hole clear from inside, and when one looks through, one is looking at one's own back.

**Baby**
> Redesign the baby in image 1. Keep it a small floating wisp with a pointed tail, one huge round eye, a small mouth and two long curls on its head which it uses like arms, and change the rest as described. Cute and funny. The baby has discovered a baby in the window, and has fallen in love with it. A small wisp of black glass, one huge magenta eye pressed against a dark pane, its cheek quite flat, both curls laid against it, it has breathed a heart on it. In the pane its reflection does exactly the same, cheek to cheek, just as sweet. Only it has six tiny hands on the glass, spread out neatly round it. And it is not looking at the baby. It is looking past it, at us. A curtain with little moons, a pot plant, a night light. On the window sill the cat is pushing one paw very slowly toward the cord of the curtain. The magenta pupil in the reflection is the brightest point. Eye-level three-quarter view, whole creature and both curls in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The baby waves good night, floats off. The reflection stays. It waves too, now, but at us. The cat pulls the curtain shut. The curtain has the shape of six hands.

**Grown**
> Redesign the young shadow in image 1. Keep it a slim floating figure without legs, with two tall curved horns, one slanting shining eye and exactly two large hands that float free without arms, and change the rest as described. Clever and dangerous. You are on the third floor. It is standing outside. A slim, tall figure, black against black, seen through a window at night in the rain: it has a cloak like a drawn curtain, horns that one first takes for branches, and one slanting magenta eye, which one first takes for a tail light. The drops run down it, but on the wrong side. The two floating hands are lying on the pane, white where they press on it, long fingers, and the glass is bulging inward round them like skin on milk, thread-fine cracks glow hot magenta. In the room everything is reflected, also the enemy, and in the reflection the enemy is already standing with his back to it and does not know. The word that it is writing in the breath is not finished yet: BEHI. The glowing crack between its two hands is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, exactly two floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The enemy turns round. Nothing there. He breathes out. He looks back at the window. There is nobody outside any more. There is only his reflection. It is smiling. He is not.

**Apex**
> Redesign the sovereign in image 1 as the key art of a final boss pet. Keep it readable as the same giant floating figure without legs, with tall horns set with eyes, one great eye, a round dark core in its chest with a blazing ring round it, small spheres in orbit and exactly six large hands that float free without arms, three on each side, and change the rest as described. Huge and overwhelming. When all the lights in the city go out, the windows go on looking. A city of dark glass towers stands at night, thousands and thousands of black panes, and all of them together are one single picture, one single being, taller than the houses, that is not standing in front of them but in them. Its cloak runs from tower to tower, its horns are cut through by window crosses, magenta eyes open on various floors. One great eye, spread across forty windows. In the chest, where there should be reflections, there is nothing mirrored, a round hole without a gleam, round it a ring of all the street lamps, magenta-white, bent and blazing, the brightest point. Exactly six gigantic hands, and they are no longer in the glass: they come out of the panes, dark, wet, with the city sky in them, one lays itself round a tower, one closes a curtain, one feels along the street, one holds a tiny lit window like a match, one is flat against the picture itself, from inside, right in front of us, one is knocking. Spheres: raindrops, in each the same room. In one single lit window sits a black cat, looking out, and is not afraid. She has been watching the whole time so that it does not come in. Low camera looking up, three-quarter view, whole body and ring in frame, exactly six floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Knock, knock. The cat gets up. She stretches. She walks to the pane, lays one paw on the glass, against the gigantic finger. Good, says her tail, but only for a moment. The window opens. All of the night bends down to be stroked. It purrs too. Then it remembers the enemy. The panes behind him are all still shut.


### 9.8 Cosmic (Pizza)
**It plays marbles with planets. It is Saturn's turn. Do not cough.**

**Colours:** playground night #0C0A24, marble blue #3D7BFF, swirl rose #FF63B8, comet cyan #6CF0FF, chalk gold #FFE08A.

**Everyday moves:** Idle: lies on its stomach, one eye shut, aims. Walk: rolls. Run: click, click, click, over the edge. Eat: flicks it in.

**Moment it gains the mutation (30 frames):** A small glass marble rolls up to it, blue, green, white clouds in it (1-12), it holds it up against the light: tiny lights are going on in there, somebody is putting out the bins (13-18), it draws a circle in the stardust with one finger, kneels down, gets chalk on its cloak, and when it looks up again, it has a bag full of worlds on its belt (19-30).

**Its powers:** Night Swipe becomes one flick of the finger. The planet is small, compared with others. Click. Cheese Wall and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the thin ring of light behind it, the small crescent on top and the crescent-shaped slit in front, and change the rest as described. The shell is a gigantic glass marble pulled into an egg, midnight blue, clear, and in it winds a spiral of rose and cyan which is a galaxy. Behind it the ring is a circle of chalk dust that burns like a sun's edge. The crescent on top is a chipped little moon, badly hit. The slit in front is a cat's-eye, as in marbles, white and cyan, glowing, the brightest point, and it is taking aim. It lies in a chalk circle on a black playground, surrounded by small planets, all of which are trying to look as though they were not playing. A tiny green alien with scabby knees lies on his stomach in front of it, tongue out, a marble on his thumb. He has been aiming since the ice age. His mother has already called him three times. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* He shoots. Click! It rolls. It rolls. It rolls past. The egg blinks. It moves a little to the left. Click. He has hit it! He runs round in a circle with his arms up. Hatch: crack, a star in the glass, and all colours run out, and in the puddle sits the baby and holds out one curl: again.

**Baby**
> Redesign the baby in image 1. Keep it a small floating wisp with a pointed tail, one huge round eye, a small mouth and two long curls on its head which it uses like arms, and change the rest as described. Cute and funny. The baby has a favourite marble. A round wisp of night with stars in it like dust, one enormous eye as clear as glass with a swirl of rose and blue, chalk on its nose. Its two curls are bent like flicking fingers, and with the left one it is balancing a tiny blue planet, with clouds and seas and all, closely in front of its eye, looks into it, squinting, and down there, one can just see it, one side of the planet is now looking back up at the biggest eye in the world, and somebody is dropping a sandwich. It has a little bag with a cord, full of moons, which are arguing about the best place. Eleven more marbles lie round it, sorted by whether they are nice. The cyan glint in the glass of the little planet is the brightest point. Eye-level three-quarter view, whole creature and both curls in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* It would like to flick it. It bends the curl. Down there all of them hold tight to something. It sees that. It lets the curl sink. It breathes on it, wipes it clean, puts it in the bag, right at the top. Down there it is a very nice morning.

**Grown**
> Redesign the young shadow in image 1. Keep it a slim floating figure without legs, with two tall curved horns, one slanting shining eye and exactly two large hands that float free without arms, and change the rest as described. Clever and dangerous. It never misses. It only sometimes says beforehand which one. A slim shadow full of stars lies in the air on its stomach, quite flat, propped up on nothing, cloak spread behind like a comet's tail. Horns with a small moon spinning on each tip. Its one slanting eye is narrowed to a slit and takes aim, cyan. The two floating hands are in front: one, bent, holds a glowing meteor marble on its thumb, tensed like a crossbow, stardust trembles, space has already dented round the fingertip; the other one shades it from the sun, and to do so it has simply pushed the sun to one side. In a chalk circle in front of it stands the enemy amid six planets, much too large in comparison, and it has drawn a little cross on him. The marble, star white with a cyan edge, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, exactly two floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* It breathes out. The thumb twitches. Click, Mars, click, Jupiter, over the bank, off a moon, once round behind the sun. It is already chalking up the points. Three, two, one. Click.

**Apex**
> Redesign the sovereign in image 1 as the key art of a final boss pet. Keep it readable as the same giant floating figure without legs, with tall horns set with eyes, one great eye, a round dark core in its chest with a blazing ring round it, small spheres in orbit and exactly six large hands that float free without arms, three on each side, and change the rest as described. Huge and overwhelming. The big ones play for keeps. In the black playground between the galaxies, where chalk lines a million light years long run, a giant made of night has crouched down, the cloak lies in folds of star clouds round it, dark blue, violet, sprinkled with suns. Horns that reach up into the next universe, along them marbles as eyes, cat's-eyes, tigers' eyes. The great eye, deep, clear, with a spiral in it, is screwed up in concentration. In the chest is the hole, the hole that all this is about, perfectly round and black, round it a ring of fire of all the worlds that have only just missed it, white, cyan, rose, the brightest point. Exactly six gigantic floating hands: one flicks a ringed planet, still spinning, sparks on its ring, one is putting down a sun, one is wiping away a chalk line and drawing it one galaxy further on, no one has seen that, one shakes a leather bag full of moons, one is a fist round something, one is held open in front of a tiny green alien with plasters on his knees, and the alien is standing at the edge of the circle and in his hand he has a single scratched blue marble. His last one. Low camera looking up, three-quarter view, whole body and ring in frame, exactly six floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* The giant looks at the marble. He knows it. He played with it when he was small. He looks at all his suns. He misses, a little to the left, on purpose, the whole universe can see that it was on purpose. The alien runs round in a circle with his arms up. The giant is very bad at pretending to be cross. Then he looks for a new opponent. The enemy is standing in the circle.


### 9.9 Prismatic (Energy Soda)
**Saturday, half past nine. The evening has got out its glitter suit.**

**Colours:** mirror white #FFFFFF, red #FF2340, orange #FF8A00, yellow #FFE600, green #18E060, blue #1E90FF, violet #A02BFF.

**Everyday moves:** Idle: one finger up, one finger down. Walk: only sideways, only on the beat. Run: a knee slide without knees. Eat: throws it up, turns round, catches it, points at you.

**Moment it gains the mutation (30 frames):** Boom, a beat; it holds still; boom; one horn twitches; it does not want to, it is a ruler (1-12), boom, one hand is snapping, boom, two, it hisses at them; boom, the hip (13-18), it can hold out no longer: light out, spot on, thousands of small mirrors slam on to it from top to bottom, and one finger flies up to the sky (19-30).

**Its powers:** Night Swipe becomes three moves: left, right, spin. The enemy has to join in. The enemy is not good at it. Sugar Rush and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the thin ring of light behind it, the small crescent on top and the crescent-shaped slit in front, and change the rest as described. The shell is a disco ball in the shape of an egg, thousands of small square mirrors, with one missing, where one sees that it is quite black underneath. Behind it the ring is a tube of neon in all pure colours, running round. The crescent on top is a silver comb with a crescent back, stuck in at an angle. The slit in front is a gap in the mirrors, blinding white, the brightest point, and spots of red, yellow, green, blue and violet are flying out of it across the entire night, and an eye is looking out with a star-shaped pair of glasses on it. The floor lights up in coloured squares. A tiny sloth in platform boots and a gold chain hangs from a cord beneath the ceiling. He has been in the middle of a dance move since Tuesday. It is a very good one. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Boom. All the squares jump. Boom. The sloth lifts one finger. Boom. It is not up yet. Boom. The egg starts to turn. Hatch: the music stops. Everyone holds their breath. The finger is up. Now! Mirrors fly like confetti, and the baby slides on its tail across the whole floor.

**Baby**
> Redesign the baby in image 1. Keep it a small floating wisp with a pointed tail, one huge round eye, a small mouth and two long curls on its head which it uses like arms, and change the rest as described. Cute and funny. The baby has its own style. A little black wisp in a much too large glitter suit of mirrors, with a collar that reaches out further than the room, one gigantic eye with a star-shaped pair of glasses, one single lens, pushed up. Its two curls are combed up high into a splendid quiff with glitter spray, and one of them is pointing at the ceiling, the other one at the floor, hip out to the left, mouth like a duck. It has been practising. A sweeping spotlight has caught it, and it is throwing hundreds of coloured dots on all the walls. Behind it stands the choir: three socks. The cord of its microphone is a liquorice string, half eaten. The sloth has got a very tiny sign: 10. The white flash on its largest mirror is the brightest point. Eye-level three-quarter view, whole creature and both curls in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* It turns round once. It turns round twice. It gets dizzy. It tips over, slowly, like a tree. It lies there. It lifts one curl to the ceiling. That was all planned. The sloth begins to turn the sign round. On the back it also says 10.

**Grown**
> Redesign the young shadow in image 1. Keep it a slim floating figure without legs, with two tall curved horns, one slanting shining eye and exactly two large hands that float free without arms, and change the rest as described. Clever and dangerous. The dance floor is lava, and it knows all the steps. A slim figure, black, half of it covered with razor-edged mirrors in rows, the other half bare night, spins on the tip of its cloak, and the cloak flares into a disc whose hem is a saw blade of splinters in pure colours. Horns like two microphone stands, chrome. One slanting eye behind a visor across which runs a row of lights, red, yellow, green, blue. The two floating hands in silver gloves: one has two fingers at the brim of a hat that is not there, the other one is pointing at the enemy, and from every finger and from every mirror on it shoots a thin, straight beam of pure colour, dozens, a cage of light. Floor squares explode in time. Loudspeakers bend. The white star at its fingertip is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, exactly two floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* It snaps its fingers: the red ones. Snaps: the blue ones. The enemy hops from one leg to the other between the beams. He is getting better at it. The crowd is clapping. He is smiling! It takes away the floor.

**Apex**
> Redesign the sovereign in image 1 as the key art of a final boss pet. Keep it readable as the same giant floating figure without legs, with tall horns set with eyes, one great eye, a round dark core in its chest with a blazing ring round it, small spheres in orbit and exactly six large hands that float free without arms, three on each side, and change the rest as described. Huge and overwhelming. The light has been looking for a place where all colours may stay up late. A city at night has become one single dance floor, and above it, instead of the moon, turns the king of Saturday: a giant of black velvet and a hundred million mirrors, each as large as a window, so that in each of them one sees a different dancer. The cloak flies out as he turns, as wide as the harbour, feathers, fringes, sequins, in stripes of clean red, orange, yellow, green, blue and violet. Horns like skyscrapers full of neon advertising, with spotlights for eyes. A pair of glasses as large as a bridge, behind it the great eye, shut, he is feeling it. In the chest turns the ball, black in the middle, round it a ring of pure white light, the brightest point, and out of it a thousand beams sweep over land and sea. Exactly six giant floating hands in glittering gloves: one points up, one points down, one snaps, one plays an invisible bass, one puts the needle on the horizon, one is reaching down, palm up, an invitation to dance. Mirrored planets circle him. On the very middle of the floor, in a ring that everybody has left free for him, stands an old sloth in platform boots. Low camera looking up, three-quarter view, whole body and ring in frame, exactly six floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The hand waits. The sloth lifts his foot. The whole city waits, a minute, an hour. He puts it down. Boom. There it is, the best step anybody has ever seen. All colours at once. The giant takes off his glasses. He bows to him. Then a spotlight goes on, over the enemy: solo.


### 9.10 Celestial (Dragon Fruit)
**Where do all the single socks go? Up. It has got every one of them, and it is looking for the other.**

**Colours:** cloud wool #FFFAF0, blessing gold #FFD77E, washday blue #A6D0F5, peach rose #FFC9B8.

**Everyday moves:** Idle: pairs; not the same; looks at us: do you want to try? Walk: on woolly soles. Run: slides round the corner. Eat: puts the food in a sock, for later.

**Moment it gains the mutation (30 frames):** A single sock drifts past, small, with a hole; it catches it, looks for the other one, there is none (1-12), it hugs it; from up there, out of a cloud, a warm light falls, a basket comes down on a golden cord, a second one, a hundred (13-18), a clothes line pulls itself through the sky, wings of white wool flap open, and it has an apron on and a very great task (19-30).

**Its powers:** Night Swipe becomes three snaps with a wet towel. A heavenly one. It still hurts. Dragon Breath and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the thin ring of light behind it, the small crescent on top and the crescent-shaped slit in front, and change the rest as described. The shell is a large, white, softly shining knitted egg, darned with great care in six places, in golden wool. Behind it the ring is a round washing line of gold on which tiny socks are drying, each one a different one. The crescent on top is a coat hanger, curved like a moon. The slit in front is the opening of a sock, ribbed, warm white-gold light, the brightest point, an eye in it and beneath it the smell of clean washing. It lies in a wash basket of golden willow on a cloud. In front of it stands, very small, an old stripy sock, with buttons for eyes, grey at the heel, and is asking whether, perhaps, a red and white stripy one has been handed in here. He has been asking every day for thirty years. He has brought flowers. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* The eye looks at the sock. It looks through the basket. It shakes, slowly. The sock nods. He leaves the flowers. Tomorrow, then. Hatch: a stitch comes loose, a thread, the old sock pulls it, only to help, it goes on and on, and out of the last loop falls the baby, with a pom-pom.

**Baby**
> Redesign the baby in image 1. Keep it a small floating wisp with a pointed tail, one huge round eye, a small mouth and two long curls on its head which it uses like arms, and change the rest as described. Cute and funny. The baby is a white woolly wisp in a single sock that is much too large for it: it reaches up to the eye, that one huge, golden, kind eye. Its two curls are wound with wool, and on each there is a sock as a hand puppet, a blue one and a green one, with buttons for eyes, and it has introduced them to one another. They like each other very much! They do not match at all! They are kissing. It is so moved that its eye has overflowed. Tiny downy wings. Clothes pegs sit like small birds on a line over it and sing. The old stripy sock is a witness, with a buttonhole. In the background a thousand others are waiting, and they are looking at each other with completely new eyes. The golden tear on its lashes is the brightest point. Eye-level three-quarter view, whole creature and both curls in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* May they do that? The baby looks up to the clouds. For a moment it is quiet up there. Then confetti comes down, made of fluff. All of them may!

**Grown**
> Redesign the young shadow in image 1. Keep it a slim floating figure without legs, with two tall curved horns, one slanting shining eye and exactly two large hands that float free without arms, and change the rest as described. Clever and dangerous. It has a list of everyone who has ever thrown away the second one. A tall, bright figure stands on a clothes line between two thunderclouds, barefoot without feet, the cloak a white sheet that cracks in the storm like a sail, golden hems, woollen wings, very wide, warm, underneath gleam rows of golden clothes pegs, sharpened. Horns like curved golden coat hangers, small halos hanging on them. One slanting gold eye, extremely disappointed in us. The two floating hands in white woollen gloves: one swings a long sock, knotted, in the toe there is a small sun, heavy, humming in a circle, a golden trail behind it, the brightest point; the other holds an iron, red-hot, with steam like angels' trumpets. Behind it, shoulder to shoulder, on the line, in formation, an army of lonely socks, all with button eyes, all very calm. Low three-quarter view, dynamic pose, whole body in frame, exactly two floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* The enemy looks down at himself. He is wearing two different socks. The sun in the toe swings more slowly. The eye gets soft. It takes one step to the side, lays its hand on its heart: you may pass. But he has a third one in his pocket.

**Apex**
> Redesign the sovereign in image 1 as the key art of a final boss pet. Keep it readable as the same giant floating figure without legs, with tall horns set with eyes, one great eye, a round dark core in its chest with a blazing ring round it, small spheres in orbit and exactly six large hands that float free without arms, three on each side, and change the rest as described. Huge and overwhelming. Up there nothing is lost. It is only sorted. A gigantic, gentle being of white wool, cloud and morning gold floats over the roofs of the world, on washing day, its cloak is a sky full of washing: billions of single socks, gloves, a scarf from the bus, a teddy's left arm, all of them clean, all darned, all on golden lines from star to star, waving. Horns like the masts of ships, golden, on which nests of wool hang, and in each a sleeping lost thing, kind eyes between them. The great golden eye is a bit red from all the mending. In the chest turns the drum, round, dark and deep, that is where they have always vanished to, and round it a ring of white-golden light, warm as a tumble dryer, the brightest point. Exactly six gigantic floating hands: two are knitting with sunbeams, one threads a needle, one holds a golden peg between its fingertips, one presses a child's mitten to its cheek, one opens, slowly, before a tiny stripy sock who has come up all the steps with flowers. Spheres of wool roll through the sky, planets, warm ones. In the open palm lies something red and white. Stripy. Grey at the heel. Low camera looking up, three-quarter view, whole body and ring in frame, exactly six floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* The flowers fall down. Nobody says anything. All the lines stop swinging. They have got old. They still go together. Two huge hands fold them into one another, the way one does with a pair, so that they never lose each other again. Then the drum begins to turn, and the enemy has left the door open.


### 9.11 Genesis (Golden Burger)
**The beginning was not planned. They played rock, paper, scissors for it. That is why there is the platypus.**

**Colours:** first moss #45D98F, dawn gold #FFD257, warm stone #C9A27C, paper cream #FFF5DA, deep water teal #0B4A55.

**Everyday moves:** Idle: two hands play; the third one keeps score. Walk: grass or sand? Rock, paper, scissors. Grass. Run: best of three. Eat: that one plays for the last bite against itself; loses.

**Moment it gains the mutation (30 frames):** Nothing there at all; two hands meet in the middle, shake three times (1-12), rock; and there is a mountain; paper; and there is a leaf, a forest; scissors; there is a river that cuts through both of them (13-18), faster, faster, wings, fins, noses, one of them shows something that does not exist at all: then the platypus is there, and all of them look at the one who did that (19-30).

**Its powers:** Night Swipe becomes rock, paper, scissors, all three, one after the other. The enemy has shown rock. It does not help. Golden Age and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the thin ring of light behind it, the small crescent on top and the crescent-shaped slit in front, and change the rest as described. The shell is made of three things that could not agree: a third warm stone with moss, a third folded cream-coloured leaf paper, a third of cut, shining water, joined by seams of green-gold light. Behind it the ring is a hoop of all the footprints there will ever be. The crescent on top is a small bent sprout with two leaves, open like scissors. The slit in front shines like the very first morning, sea green and gold, the brightest point, an eye that does not know yet what it is going to see, and is looking forward to it. Round it, all brand new, still damp: a butterfly, a bay, an elephant the size of an apple. In front sits a platypus, looks at his feet, his beak, his tail, holds a slip of paper, on which it says: I'M SORRY, IT WAS A DRAW. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sea green and gold rim light, deep teal black background.

*Animation and VFX:* The platypus reads the note again. He tries out the tail: it can slap. He tries the beak: it can quack. He tries the water: he can swim! He turns the slip over: THANK YOU. Hatch: one, two, three, the stone breaks, the paper unfolds, the water runs off, and the baby stands there, and both of its curls show something different.

**Baby**
> Redesign the baby in image 1. Keep it a small floating wisp with a pointed tail, one huge round eye, a small mouth and two long curls on its head which it uses like arms, and change the rest as described. Cute and funny. The baby is playing against itself for the first time, and it is exciting. A small wisp of moss and first light, one huge golden-green eye, on its head a leaf. Its two curls are held against one another, rolled in: the left one has the form of a stone, the right one of a pair of scissors, and it is watching the one and then the other with its mouth open, it does not know how it is going to turn out. Between them, where they touch, something is being made at the moment: it has the front of a duck, the back of a cactus, a small top hat, and it is looking extremely satisfied. Around it already sit the earlier rounds: a rabbit with antlers, a fish with an umbrella, a potato that can do sums. The platypus is lending them moral support, he has a whistle. The green-gold spark between the two curls is the brightest point. Eye-level three-quarter view, whole creature and both curls in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sea green and gold rim light, deep teal black background.

*Animation and VFX:* One, two, three. Stone wins! It cheers. It sees that the scissors have lost, and that the scissors were it as well. It comforts them. The potato: seventeen.

**Grown**
> Redesign the young shadow in image 1. Keep it a slim floating figure without legs, with two tall curved horns, one slanting shining eye and exactly two large hands that float free without arms, and change the rest as described. Clever and dangerous. Best of three. The third one is always you. A slim, tall figure made of what the first world was made of, one horn of rough golden rock, one of branches with young leaves, cloak in layers of stone, folded leaf and running water, each edge shining sea green. One slanting eye, seed-gold. The two huge floating hands are held in front of it, fists, ready, power crackling between them, the air throws rings: at every shake something grows out of the ground: one, basalt columns, two, trees, exploding upward, three, and we see it at the very moment when the front hand opens to scissors, two fingers, long as ships, edges of water, sharp, and the whole valley splits along that line. Behind it all its victories run along with it: a bear with wings, a wolf made of brambles, a whale that can walk. The white-gold flash where the two fingers part is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, exactly two floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sea green and gold rim light, deep teal black background.

*Animation and VFX:* The enemy knows the game. He thinks of rock. It looks at him. He thinks of paper. It smiles. He thinks that it thinks that he. One, two, three. It has six fingers' worth of things that beat everything.

**Apex**
> Redesign the sovereign in image 1 as the key art of a final boss pet. Keep it readable as the same giant floating figure without legs, with tall horns set with eyes, one great eye, a round dark core in its chest with a blazing ring round it, small spheres in orbit and exactly six large hands that float free without arms, three on each side, and change the rest as described. Huge and overwhelming. And on the seventh day they played for who would have to tidy up. A giant of beginning floats above a sea that is only half filled in; on the left the world is finished, mountains, herds, blossoming forests, on the right it is still an empty, golden page. The cloak is both, stone, leaf and water, sewn together with roots, and life of every sort falls out of its folds, shakes itself and runs off. One horn is a mountain range with snow, one a tree, in which every sort of fruit is hanging, round golden-green eyes between them, laughing. In the chest it is black and deep, that is where everything came from, round it a ring of green-golden first light, foaming like surf, the brightest point. Exactly six mighty floating hands in a circle, all in the middle, one, two, three: one of them is rock, one of them is paper, one is scissors, one is showing a small bird, one is showing something entirely new that no one can place, and one is still behind its back. Spheres: worlds that were the second choice, wistful, pretty. In the middle of the circle, on a flat stone, as referee, with a whistle in his beak, sits a platypus, and he has just closed his eyes, because he cannot look. Low camera looking up, three-quarter view, whole body and ring in frame, exactly six floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sea green and gold rim light, deep teal black background.

*Animation and VFX:* The whistle. All look. A draw. A draw between everything and everything. For a moment nobody knows. Then the sixth hand comes slowly out from behind the back, opens. A small, bare thing without fur, claws or wings. It has nothing. It has got two hands. Oh, says the platypus. It looks at them, and holds one of them up to us. Then the giant looks at the enemy: and you, what do you show?


### 9.12 Supernova (Star Candy)
**Six hands and one star that is about to go off. Whoever is holding it when the music stops has lost.**

**Colours:** white-hot #FFFBE8, hot orange #FF7B1C, scorched red #D4210E, ember black #180B08, spark yellow #FFD83D.

**Everyday moves:** Idle: passes it on, passes it on, passes it on. Walk: juggles, blows on its fingers. Run: wants to give it to somebody; everybody runs faster. Eat: hot, hot, hot, hot, good, hot.

**Moment it gains the mutation (30 frames):** A small glowing star falls into its hand; how pretty; ow (1-12), into the next hand, ow, the next, it gets larger, it ticks, it whistles, round and round, a wheel of fire (13-18), the music stops; silence; all look at the one who has got it; the one who has got it looks at it; it tries to smile (19-30).

**Its powers:** Night Swipe becomes three quick passes: to you, to you, to you. The enemy catches it out of pure politeness. Supernova and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the thin ring of light behind it, the small crescent on top and the crescent-shaped slit in front, and change the rest as described. The shell is a potato, a real one, egg-shaped, but baked black in a fire hotter than suns, and through all its cracks and eyes comes white-hot orange light. Behind it the ring is a ring of flames that whistles. The crescent on top is an old alarm clock bell with a burning fuse, short. The slit in front opens and closes in time, tick, tick, white-hot, the brightest point, and an eye is looking out that knows more than we do. It is lying on a pair of smoking oven gloves. All round lie more oven gloves, with holes in them, right through, right through the table, right through the floor. A tiny firefly in a fire helmet, with a very small bucket, looks at the fuse, looks at the bucket, drinks the water himself. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white-hot orange rim light, dark ember red black background.

*Animation and VFX:* Tick. Tick. The firefly has taken off. Tick. He comes back, he has forgotten his helmet. Tick. He comes back, he has forgotten the egg. He takes it on his back. It is a thousand times heavier than he is. Tick. Hatch: ding, says the bell. Light. He is standing there completely black, eyes white. On his helmet sits the baby and blows out the fuse.

**Baby**
> Redesign the baby in image 1. Keep it a small floating wisp with a pointed tail, one huge round eye, a small mouth and two long curls on its head which it uses like arms, and change the rest as described. Cute and funny. The baby has got something for you. A small wisp of embers, black at the edge, orange inside, one huge glowing eye, crossed, since it is looking at what it is balancing on both its curls: a tiny, much too bright star with a face, round cheeks, holding its breath; it is swelling up, it is going white, it whistles like a kettle. The curls are already smoking. It is hopping from one side to the other without feet, and it is holding it out to us, really friendly, really urgent. Here. For you. A present. With a bow on it. The bow is on fire. Behind it, in a row, everyone who also got a present: soot, white eyes, hair to the back. The firefly is holding a tiny umbrella over it. The puffed-up little star is the brightest point. Eye-level three-quarter view, whole creature and both curls in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white-hot orange rim light, dark ember red black background.

*Animation and VFX:* Please take it. Please. It is so nice. It is quite warm. Please. We do not take it. It looks round. It puts it behind its back. Silence. It breathes out. One can hear it, very faintly, from back there: hic.

**Grown**
> Redesign the young shadow in image 1. Keep it a slim floating figure without legs, with two tall curved horns, one slanting shining eye and exactly two large hands that float free without arms, and change the rest as described. Clever and dangerous. Faster. A slim silhouette burnt black stands in the middle of a whirl of fire, cloak of ash and glowing tatters, sucked upward by the heat. Horns like two chimneys, white-hot at the tips. One slanting eye in which it is ticking. Its two floating hands have long since lost their gloves, cracks of light glowing in black, and they are throwing it from one to the other, a star, small as a ball, heavy as a sun, so fast that between them stands a solid bridge of fire, white, orange, dark red, rings of pressure jump off it with each catch, the ground dents, glass, melting. On each catch it gets a bit larger. In the background a band plays, three glowing coals with trumpets, and the trumpeter is just taking a breath: the last note. The star, white-hot, between two hands, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, exactly two floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white-hot orange rim light, dark ember red black background.

*Animation and VFX:* It looks at the band. The band looks at it. It looks at the enemy. The enemy looks at the band. The trumpeter lowers the trumpet. Catch!

**Apex**
> Redesign the sovereign in image 1 as the key art of a final boss pet. Keep it readable as the same giant floating figure without legs, with tall horns set with eyes, one great eye, a round dark core in its chest with a blazing ring round it, small spheres in orbit and exactly six large hands that float free without arms, three on each side, and change the rest as described. Huge and overwhelming. There are only two rules. Rule one: do not drop it. The second one nobody has ever heard. A giant of embers and soot towers up in the middle of the galaxy, his cloak one single forest fire, blowing out a hundred light years long, black smoke, sparks as large as moons. Horns, volcanoes with burning eyes down their sides, wide open. The great eye, white-hot, watering from the smoke. The hole in the chest is black and cool, the only cool place far and wide, round it a ring of raging fire. Exactly six colossal floating hands, cracked like lava, in a circle, and between them races the dying star, a giant sun, hand to hand to hand, one sees it as a wheel, white, yellow, orange, scorched red, swollen, trembling, veins of light bursting on it, the brightest point; one hand is blowing on its fingers, one has an oven glove on with small hearts. All the stars around have moved their chairs back. Spheres: burnt-out planets, holding their ears. And the music has just stopped. It lies in the smallest of the six hands. And on it, quite quietly, sits a tiny firefly in a helmet and has put one foot on it, the way one does it with a child who has had a bad dream. Low camera looking up, three-quarter view, whole body and ring in frame, exactly six floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white-hot orange rim light, dark ember red black background.

*Animation and VFX:* The star trembles. It is not angry. It is afraid. Nobody ever wanted to keep it. The firefly says something to it. The giant looks at his hands. Then all six close round it, tight, warm, and nobody lets go. The star shines, quite quietly, once. That was the second rule. Then it thinks about the enemy. Boom.


### 9.13 Eclipse (Moon Cheese)
**A vampire on holiday. He has had it made dark at noon, so that he can finally go to the beach.**

**Colours:** noon black #06070F, moon silver #DDE5F3, corona white #FFFFFF, thin gold #F0BE57, cape red #B0132F.

**Everyday moves:** Idle: rubs sun cream on, factor nine thousand. Walk: cape over the arm he has not got. Run: becomes six bats, one with a towel. Eat: is there garlic in it?

**Moment it gains the mutation (30 frames):** A sunbeam touches the tip of its cloak, tss, a little smoke; it steps back (1-12), it takes out a small remote control, points it at the sky, presses; the moon slides in front of the sun, click, noon becomes night, silver, round (13-18), a red-lined cape flaps up, two fangs, a deckchair unfolds under it, a swimming ring in the form of a bat goes round its hip: finally (19-30).

**Its powers:** Night Swipe becomes three bats, in a hurry. They have only borrowed something from the enemy. He can feel it on his neck. Eclipse and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the thin ring of light behind it, the small crescent on top and the crescent-shaped slit in front, and change the rest as described. The shell is black lacquer, elegant, like a small coffin with a silver edge, and it stands exactly in front of the sun, so that only a hair-thin ring of white fire with a thin golden edge blazes round it, the brightest point. The crescent on top is a silver bat, asleep, hanging upward by mistake. The slit in front is a lid lined with cape red silk, opened a crack, a pale eye with one raised eyebrow, checking whether it is really dark. A straw hat hangs on one corner, a towel is laid out, with the greatest care, beside it, to keep the place, since four o'clock in the morning. A tiny crab with a parasol under his claw stands beside it, looks at the towel, looks at the empty beach a kilometre long, and has chosen precisely this place. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong silver white with a thin gold edge rim light, blue-black background.

*Animation and VFX:* The crab pushes the towel over by one centimetre. A pale little hand pushes it back. One centimetre. Back. They look at each other. Hatch: a cloud of small bats bursts out of the lid, sun-shy, umbrella! In the middle lies the baby on the towel, on both halves.

**Baby**
> Redesign the baby in image 1. Keep it a small floating wisp with a pointed tail, one huge round eye, a small mouth and two long curls on its head which it uses like arms, and change the rest as described. Cute and funny. The baby has everything with it, except for the evening. A small black wisp in a cape with a high red collar, one gigantic silver-white eye, two very small pointed teeth, one of them loose. Its two curls are smoothed down with a lot of cream, one is holding a paper ice-cream umbrella over itself as a parasol, the other one a bucket and spade. It is as white as chalk with sun cream, only the eye is free, there is a dab on the lens too. A swimming ring in the form of a bat, with a squeak. It has built a sandcastle, with cellar, crypt and a small sign: NO GARLIC. Over it the black sun with its silver ring. The crab is getting ice lollies, tomato flavour. The thin golden-white glint on its loose little tooth is the brightest point. Eye-level three-quarter view, whole creature and both curls in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong silver white with a thin gold edge rim light, blue-black background.

*Animation and VFX:* It dips the tip of its tail into the sea. Cold! It turns into a bat with fright. The bat has no swimming ring. It turns back again. The swimming ring is now on the crab.

**Grown**
> Redesign the young shadow in image 1. Keep it a slim floating figure without legs, with two tall curved horns, one slanting shining eye and exactly two large hands that float free without arms, and change the rest as described. Clever and dangerous. He has been sleeping badly for four hundred years, and somebody is playing beach volleyball. A slim, tall count of shadow stands on the black water, not a ripple under him, the cape slammed wide open like two wings, matt black, inside cape red, every edge drawn with a silver line. Horns like a crescent lying on its back, on it, thin, a pair of sunglasses, pushed up. One slanting white eye with an ice-cold gold edge, two long fangs in a very polite smile. The two floating hands in white evening gloves with long black nails: one holds a glass of tomato juice with a straw, not one drop is spilled, the other one snaps its fingers, and the whole beach is full of wings, thousands of silver-edged bats burst out of the cape in a spiral. Behind him in the noon sky stands the black sun, its ring of silver fire precisely round his head like a crown, the brightest point. Low three-quarter view, dynamic pose, whole body in frame, exactly two floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong silver white with a thin gold edge rim light, blue-black background.

*Animation and VFX:* Good evening, he says. It is ten past twelve. He strokes the sand from the enemy's shoulder. A lovely neck. Pardon? A lovely day. He is just looking for somewhere to put down his glass.

**Apex**
> Redesign the sovereign in image 1 as the key art of a final boss pet. Keep it readable as the same giant floating figure without legs, with tall horns set with eyes, one great eye, a round dark core in its chest with a blazing ring round it, small spheres in orbit and exactly six large hands that float free without arms, three on each side, and change the rest as described. Huge and overwhelming. Seven minutes, that is all the holiday he gets. He has been looking forward to it for a hundred years. Over a silver sea at noon stands the darkness, and in it, before the black sun, floats the old count, as large as the coast: the cape closed round him like a night with a red hem, thousands of bats, asleep, hang along the edge like fringes. Horns like the towers of his castle, moonlit windows as eyes, the shutters are open today. A noble pale face, no more than a white mask with one great silver eye, two fangs like icicles, and a dab of cream on his nose. In the chest a black disc, and exactly round it the corona blazes, silver-white, with one single golden diamond of light at the edge, the brightest point. Exactly six gigantic floating hands in white gloves: one holds the moon in its place, one looks at a pocket watch: six minutes, one is holding a parasol as large as an island, all the same, one builds a sandcastle, quite absorbed, one collects shells, one paddles its fingertips in the sea. Spheres of silver circle him, beach balls. On his little finger, side by side, legs dangling, sit a crab with a tiny parasol and the smallest of the bats, and share an ice lolly. Low camera looking up, three-quarter view, whole body and ring in frame, exactly six floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong silver white with a thin gold edge rim light, blue-black background.

*Animation and VFX:* Six minutes and fifty. The hand with the moon trembles a little. Fifty-five. He looks at the castle. It is not finished, one tower is missing. The crab puts a shell on top. There. He closes his great eye. It was wonderful. The golden light at the edge gets wider. Then somebody treads on the castle. It is the enemy. The hand puts the moon back in front of it, firmly. It can take a little longer today.


### 9.14 Nebula (Nebula Smoothie)
**A spoonful of sugar fell into the black hole. The black hole was turning. Now the sky is candyfloss.**

**Colours:** floss pink #FF8FD6, cloud violet #A06CFF, deep plum #2B0C3D, sugar white #FFF3FF, mint blue #8FE3FF.

**Everyday moves:** Idle: turns, gets fluffier. Walk: sticks to something, leaves a little there. Run: pulls out into a long pink thread. Eat: puts it in, turns it, a stick, done; everything tastes of pink.

**Moment it gains the mutation (30 frames):** Grains of sugar trickle into its core, tinkling (1-12), the ring begins to turn, warm, faster, and out of it come threads, finer than hair, pink, violet, round the horns, round the hands, round the lot (13-18), it is a ball as large as a house; from inside: mmpf; it eats its way free, looks out, licks its lips, and it is now a cloud with a bite in it (19-30).

**Its powers:** Night Swipe becomes three sticks through the air, and the enemy is spun in. He is very fluffy. He tastes good. He knows it. Nebula Veil and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the thin ring of light behind it, the small crescent on top and the crescent-shaped slit in front, and change the rest as described. The shell is a ball of candyfloss in the shape of an egg, violet and pink, combed up high, with stars in it like sugar crystals. Behind it the ring is the edge of a spinning copper pan, glowing, throwing fine threads. The crescent on top is a bitten-off sugar moon on a stick. The slit in front is a hole that somebody has eaten in it, soft pink-white light shines out, the brightest point, and in it a round eye with sugar on its lashes. A wooden stick is in it at the bottom, as thick as a tree. A striped little stall awning, coloured bulbs. In front of it squats a small raccoon by a puddle; he has pulled out a tuft, a lovely big one, and, because he is a clean animal, he has just dipped it in the water in order to wash it, and is looking at his empty paws. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet and pink rim light, deep plum black background.

*Animation and VFX:* The raccoon looks into the puddle. Under his feet. Behind the puddle. The egg pulls off a tuft, gives it to him. He beams. He turns round to the puddle. No! Hatch: the ball turns, turns, pulls itself out into a thread as long as the night, and at the end hangs the baby and is wound up again.

**Baby**
> Redesign the baby in image 1. Keep it a small floating wisp with a pointed tail, one huge round eye, a small mouth and two long curls on its head which it uses like arms, and change the rest as described. Cute and funny. The baby is bigger than it is. A gigantic round tuft of candyfloss, pink on the left, violet on the right, and somewhere in the middle, in a hollow, sits a tiny dark wisp with one huge shining eye and full cheeks. It has been told that it may only have a little. It has already eaten its left side. Its two curls are two wooden sticks with floss on them, it is offering us one of them, though it does not let go of it, one can see that it is struggling with itself. Bees, a balloon, a bird and a spoon are sticking to it; the bird has made itself comfortable. A raccoon is standing in front with a towel, he has understood it now: he has washed the towel. The sugar star melting on its tongue is the brightest point. Eye-level three-quarter view, whole creature and both curls in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet and pink rim light, deep plum black background.

*Animation and VFX:* It holds out the stick to us. It pulls it back, one bite. It holds it out to us. One more. It holds out the stick to us, there is nothing on it any more, it is just a stick, but it has a heart carved in it.

**Grown**
> Redesign the young shadow in image 1. Keep it a slim floating figure without legs, with two tall curved horns, one slanting shining eye and exactly two large hands that float free without arms, and change the rest as described. Clever and dangerous. Sweet? It has wrapped up bigger ones than you. A slim dark figure at the centre of a storm of threads, cloak of whirling violet and pink nebula floss, torn up, sharp as spun glass at the ends, lightning in it like sherbet. Horns of twisted caramel, dark, glossy, pointed like needles. One slanting eye, mint blue, ice cold. The two floating hands hold long wooden sticks like a drummer, like a weaver, like a very bad spider, and round them winds the sky, clouds, stars, somebody's hat, and already up to the chest: the enemy, soft pink cocoon, only his feet look out. Its chest turns like the copper pan, red-hot sugar shoots from it, in white threads, singing. The ring of melting white sugar round the core is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, exactly two floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet and pink rim light, deep plum black background.

*Animation and VFX:* Left, right, left, right, it does not look, it does it by feeling. It sticks the stick into the ground. It takes a step back. It tilts its head. It plucks off a bit from the enemy, tries it. Hm. More pink.

**Apex**
> Redesign the sovereign in image 1 as the key art of a final boss pet. Keep it readable as the same giant floating figure without legs, with tall horns set with eyes, one great eye, a round dark core in its chest with a blazing ring round it, small spheres in orbit and exactly six large hands that float free without arms, three on each side, and change the rest as described. Huge and overwhelming. The clouds, of an evening, when they go pink: now you know. A titan of sugar and stardust stands turning over the fair of the world, so slowly that one believes it is the wind, and out of him the evening sky comes, threads, veils, mountains of violet and pink candyfloss, laid over the horizon, over the roofs, soft, still warm. Horns of twisted caramel, as high as towers, with candied stars for eyes. In the deep plum-coloured face the great eye, mint blue, with sugar white lashes, a bit dizzy. In the chest the black hole turns, round it races the glowing edge, molten sugar, pink-white, singing, the brightest point. Exactly six gigantic floating hands, sticky, each with a wooden stick as large as a mast: one winds up a sunset, one a thunderstorm, blackcurrant, one a sleeping whale of cloud, one hangs a small pink tuft over a house where somebody has cried today, one gets licked clean in secret, one bends down, a long way, to a puddle. Sugar planets on sticks turn round him. By the puddle sits a small raccoon with a wooden stick, and he is looking up at him, wet, with empty paws. He has brought his towel. Low camera looking up, three-quarter view, whole body and ring in frame, exactly six floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet and pink rim light, deep plum black background.

*Animation and VFX:* The titan takes the puddle away. Simply takes it, up into the sky, where it becomes a lake for the clouds. Then he puts the stick into the raccoon's paws, and holds his paws shut with one finger, until he understands. He bites. The raccoon's eyes. All the lights of the fair go on. Then the great pan turns faster, and the enemy sticks to the first thread.


### 9.15 Singularity (Black Hole Donut)
**Somebody has pulled the plug out of the universe. It only wanted to clean the bath.**

**Colours:** nothing #000000, disc orange #FF9A3C, disc white #FFF1D6, bathwater blue #5C86FF, duck yellow #FFD21F.

**Everyday moves:** Idle: gurgles. Walk: the room comes to it. Run: round and round and round and gone. Eat: glug; it was a table; glug; it was a horizon.

**Moment it gains the mutation (30 frames):** It finds a chain with a plug on it, on the floor of the night; it looks round: whose is this? (1-12), it pulls; plop; first nothing; then a tiny gurgle (13-18), everything begins to slide, slowly in a circle, stars, snacks, the word above its head; it wants to put the plug back in, the plug is much too small now, and the hole is in its chest (19-30).

**Its powers:** Night Swipe becomes three times glug. The enemy is still here. His shadow, his echo and his Tuesday are not. Event Horizon and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of the thin ring of light behind it, the small crescent on top and the crescent-shaped slit in front, and change the rest as described. The shell has no surface, an egg-shaped nothing, deepest black, and round it runs a narrow blazing whirl of orange-white light, like bathwater round a plughole, bent up behind it to a ring. The crescent on top is a curved silver tap, from which one single drop of starlight is hanging, stretched as long as a needle. The slit in front is the edge of the whirl, there where it is brightest, white, razor-thin, the brightest point, and behind it something black is looking. A thin chain of silver balls leads out of it, and at its end lies a black rubber plug. Towels, stars, a bathroom rug, tiles, everything bent into a long spiral. On the whirl, upright, unmoved, goes round a tiny yellow rubber duck with a sailor's cap. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong thin orange-white rim light, pure deep black with faint stars background.

*Animation and VFX:* Round goes the duck. Faster. It gets very long, thin, orange. It gets short again. It salutes. Hatch: glug, glug, glug, and the egg has run into itself. Absolute silence. A single bubble comes up, plop, and in it the baby, with the duck on its head.

**Baby**
> Redesign the baby in image 1. Keep it a small floating wisp with a pointed tail, one huge round eye, a small mouth and two long curls on its head which it uses like arms, and change the rest as described. Cute and funny. The baby is having a bath. A little drop of nothing, black without any gloss, one huge eye, which is only a thin circle of white-orange light, foam on its head like a cream cake. It is sitting in a tiny enamel tub on lion's feet, the lion's feet are holding on to the edge of the carpet. Its two curls are holding on to the taps, left and right, for the water is not running out of the tub, it is running into the baby, in a neat little whirl, and the soap has already gone, the sponge has already gone, the bath mat is on its way, the door is getting longer. It is a bit embarrassed. The yellow duck goes round in front of it at an incredible speed and looks quite relaxed. The hair-thin ring of its eye is the brightest point. Eye-level three-quarter view, whole creature and both curls in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong thin orange-white rim light, pure deep black with faint stars background.

*Animation and VFX:* It burps. The sponge comes out again. It is a different sponge, it is from the future, it has got a little beard. The baby and the sponge look at each other. The sponge: do not pull the plug. The baby has already got the chain in its curl.

**Grown**
> Redesign the young shadow in image 1. Keep it a slim floating figure without legs, with two tall curved horns, one slanting shining eye and exactly two large hands that float free without arms, and change the rest as described. Clever and dangerous. You can still hold on to something. It only wants to see to what. A slim gap in the world stands there, black, with horns, no edge to it but the light that is flowing round it, orange-white, thin, bent, dragged along; the cloak is a whirlpool, lying at an angle, room, floor, stars, street lamps turn in it, getting longer and longer, thinner, like threads of honey, inward. The eye is a slanting, blazing slit. The two floating hands, visible only by their burning rims, hold a chain of silver balls, wound twice round the wrist, and on it whirls the plug, round, heavy, black, a flail, and everything that it passes loses its colour. The enemy has got hold of a door frame. The door frame has got hold of nothing. The yellow duck goes past him, for the third time. The thin white-hot rim of the whirl is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, exactly two floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong thin orange-white rim light, pure deep black with faint stars background.

*Animation and VFX:* Do you know which way round it turns? asks a voice from everywhere. The enemy does not know. It does not know either. It looks down for a moment, to check. Everything turns the other way round. The duck hoots.

**Apex**
> Redesign the sovereign in image 1 as the key art of a final boss pet. Keep it readable as the same giant floating figure without legs, with tall horns set with eyes, one great eye, a round dark core in its chest with a blazing ring round it, small spheres in orbit and exactly six large hands that float free without arms, three on each side, and change the rest as described. Huge and overwhelming. All that was, was only bathwater. A tremendous void has risen in the middle of everything, one sees it only from what is missing: two horns without stars, a cloak without a galaxy, exactly six floating hands, black as cut out, drawn only by a hair of burning orange along the fingers. Round it, at an angle, over the whole width of the picture, the great whirl circles: galaxies, drawn out into foam, blue, orange, white, planets like soap bubbles, a lighthouse with its light on, a comma, some song, all in the same calm spiral, inward. In the chest lies the hole, and round the hole is standing, perfectly round, perfectly silent, the last light, blinding, white, bent once over the top and once under, the brightest point. Along the horns six eyes, thin rings. One hand is holding the edge of the tub, and the tub is what we have taken for the edge of the universe. One is stirring, absent-mindedly. One reaches for the soap. One holds the shower. One is hanging over the edge, tired. And one is holding, between two fingers, on the thinnest of chains, a small black rubber plug, looking for the right place. On the last wave, upright, in a sailor's cap, rides a yellow duck, lit from below, larger than a sun, or very near. Low camera looking up, three-quarter view, whole body and ring in frame, exactly six floating hands and no arms, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong thin orange-white rim light, pure deep black with faint stars background.

*Animation and VFX:* The water gets less. One star, two, none. The last hand reaches down for the plug: it does not fit. The duck looks at the hole. It looks at the hand. It takes off its cap. It sits down in it, plop. It fits exactly. Silence. Slowly, from below, warm and blue, it begins to rise again. The enemy cannot swim.


## 10. Build notes
- **Order:** normal Egg, Baby, Grown, Apex first, then mutations. No image, no model: I need your picture of each one before I build it.
- **Hands first:** count them in each picture. The Apex has exactly six, the Grown exactly two, the Baby none, only its two curls. More hands in a picture, such as those in reflections, are painted or are flat pictures, never real meshes with bones.
- **Six hands on six bones:** LeftWing2, RightWing2, LeftHand, RightHand, LeftFoot and RightFoot carry one hand each, weight 1. Wing1, Arm and Leg carry no skin; they are the invisible lever with which a hand flies out in a curve.
- **Hand poses:** there are no finger bones, so each hand is one fixed mesh in its own pose (section 1). Where a mutation or a clip needs another pose, swap the mesh by script. Rock, paper and scissors in Genesis are three such meshes. Do not promise finger animation.
- **How far a hand may go:** a hand can fly to the foe with the bone alone, up to about 6 studs. Further away, hide it and show a copy as an effect.
- **Model:** 3D shape from your `_Clean` image, cleaned in Blender to the triangle limits in section 2, painted texture plus a glow map for eyes, cuffs and hems. Keep each hand under 500 triangles; six of them are already a third of the Apex. Mutation pieces count toward the limit.
- **Black hole in the chest:** a sunken round bowl, painted entirely black without any shine, no real hole. The blazing ring round it is a separate flat mesh with a moving texture, turned by script; the bent part over the top is a second one standing upright.
- **Black on black:** this creature is lost quickly. Every stage needs a bright edge painted on the texture, and a `Highlight` on dark arenas. Test it on the darkest arena first.
- **Cloak:** one closed solid shape, dark inside, no cloth simulation; TailBone and HipBone swing it 4 frames later than the body.
- **Dimmed light:** a dark round picture on the floor and a soft dark tint on the player's own screen. Do not change the light of the whole server, others are playing too. The dimmed screen at the evolution lasts at most a second and a half.
- **Voidtouched and Ancient, a bit spooky:** always with a joke next to it. No blood, no pain; Eclipse only drinks tomato juice.
- **Rig:** the same `Master_Flyer` as 002 and 010. The rig is made once.
- **Effect size:** Egg shows the core only, Baby one funny accident, Grown one floor or drawing effect, Apex everything. Lower the particles on phones.
- **Bright light:** keep full-screen white under a quarter of a second and never flash quickly several times in a row, above all with Prismatic and Supernova; it can be dangerous for some players. Disco lights wander, they do not flicker.
- **Timing:** about half a second of wind-up, brightest in the first quarter, quick fade. The largest flash belongs to evolution, gaining a mutation and the ultimate.
- **How players get it:** it is Secret. The game has only one secret food recipe today, and it makes Croissantino Reale. How this one is found is still your decision; nothing in the game code was changed for it.
- **Not tested yet:** no image, model or animation has been made from this file. The hands that point at the attacker, the swapped poses and the dimmed light are ideas that have to be built. Only the effects in section 11 are built.

## 11. Built VFX for every interaction
These effects exist: 117 for this creature, plus 60 for its 15 mutations. They are in `assets/vfx/creatures/CreatureVfx.rbxm`, and a picture of each is in [vfx/011_VFX.jpg](vfx/011_VFX.jpg) (mutations: [Mutations_VFX.jpg](../_SHARED/Mutations_VFX.jpg)).
17 are made for this creature alone; change them in `LineRecipes.luau`. Names with ^ are shared by Shadow creatures and names with * by all creatures, in this creature's colours and shapes; change them in `Recipes.luau`. Shared foods and combos also play this creature's own twist on top. Then run `lune run BuildCreatureVfx`.
Not done yet: the game does not play them (a separate step), nobody has looked at them in Roblox Studio, and the pictures in `sprites/` need uploading, with their ids in `Sprites.luau`.

**Egg**

| Effect | What the player sees |
|---|---|
| EggAura | a thin violet ring round a hole in the light |
| EggWobble | the light bends toward it for a moment |
| EggTouch * | a soft ring and a few crescents answer the hand |
| EggHatch | all light is sucked in, the egg folds into nothing, and something looks out |

**Everyday**

| Effect | What the player sees |
|---|---|
| Idle | ink drifts up, a crescent circles |
| Walk * | its own print glows and fades under each step, crescents jump up |
| Run | a tear in the air closes behind it |
| Jump * | a ring stays where it left the ground |
| Land * | dust ring and a small bounce of crescents |
| Happy | its hands clap from three sides |
| Bored * | it blows out a few crescents and watches them |
| EatBite * | crescents chip off at each bite |

**Growing**

| Effect | What the player sees |
|---|---|
| GainXp * | a few crescents fly into its chest |
| LevelUp * | its sign opens on the floor, crescents lift it in a pillar of light |
| EvolveBaby | it pops out of a tiny portal and looks back in |
| EvolveGrown | two hands tear the air open from the inside |
| EvolveApex | the screen dims, a ring of fire ignites, six hands arrive one by one |
| ApexAura | an accretion ring turns, hands float, space bends |
| LearnPower * | crescents fly into its head and light up |
| GainMutation * | it goes dark, then bursts out in its new colours |
| EmpoweredGlow * | a bright outline of light and slow gold sparks that stay on |
| FavouriteFood * | hearts burst out with its crescents |
| RefuseFood * | a grey puff; the food bounces off |

**Player and base**

| Effect | What the player sees |
|---|---|
| Petted * | hearts float up |
| Placed * | its sign lights up on the floor under it |
| PickedUp * | a short trail of crescents from the floor |
| GiveMoney * | coins jump out of it |
| Stolen * | a red alarm ring and sweat drops |
| Saved * | a shield flashes, then hearts |
| Sold * | it turns into light and coins |
| Fused * | light is drawn in, a pause, then a huge flash |

**Swallowing a food**

| Effect | What the player sees |
|---|---|
| FoodBreadCrumb * | golden crumbs hop round its head; a spare hand wipes its mouth, crescents spin |
| FoodTaco * | a glowing taco shell snaps shut round it and rings; a spare hand wipes its mouth, crescents spin |
| FoodBanana * | it skids, a yellow streak under its feet; a spare hand wipes its mouth, crescents spin |
| FoodNoodles * | a noodle whirl winds round it; a spare hand wipes its mouth, crescents spin |
| FoodIceCream * | brain freeze: ice snaps shut on its head and pops off; a spare hand wipes its mouth, crescents spin |
| FoodHotSauce * | it turns red and fire shoots from its mouth; a spare hand wipes its mouth, crescents spin |
| FoodSushi * | two clean cuts cross in the air; a spare hand wipes its mouth, crescents spin |
| FoodPizza * | melted cheese drips and sets into a golden plate; a spare hand wipes its mouth, crescents spin |
| FoodEnergySoda * | fizz, lightning, and it shakes into a blur; a spare hand wipes its mouth, crescents spin |
| FoodDragonFruit * | it burps a curl of pink fire; a spare hand wipes its mouth, crescents spin |
| FoodLuckyTaco * | four-leaf clovers spin round it; a spare hand wipes its mouth, crescents spin |
| FoodGoldenBurger * | a golden sunrise opens behind it; a spare hand wipes its mouth, crescents spin |
| FoodStarCandy * | all the light goes in, silence, and it explodes; a spare hand wipes its mouth, crescents spin |
| FoodMoonCheese * | night falls round it and a huge crescent rises; a spare hand wipes its mouth, crescents spin |
| FoodNebulaSmoothie * | pink and violet clouds pour out, stars light in them; a spare hand wipes its mouth, crescents spin |
| FoodBlackHoleDonut * | the hole swallows everything near it and spits it back; a spare hand wipes its mouth, crescents spin |

**Finding a combo**

| Effect | What the player sees |
|---|---|
| ComboMix * | the foods circle its head and are crushed together; six hands applaud in the dark |
| ComboStreetFeast * | a night market lights up, plates land in a ring; six hands applaud in the dark |
| ComboSweetSlip * | a frozen banana slide carries it round; six hands applaud in the dark |
| ComboSnackBox * | a box of light bursts open full of snacks; six hands applaud in the dark |
| ComboSpicyTaco * | a burning taco races round it; six hands applaud in the dark |
| ComboFireRoll * | it curls into a black and red wheel of fire; six hands applaud in the dark |
| ComboPartyNight * | coloured spots, notes and confetti on the beat; six hands applaud in the dark |
| ComboTropicalInferno * | a volcano with palms erupts under it; six hands applaud in the dark |
| ComboCosmicDiner * | a flying diner beams dinner down; six hands applaud in the dark |
| ComboStarfall * | shooting stars rain into a dark pool and leap out again; six hands applaud in the dark |
| ComboBigBang * | five lights fall together, white, then a new universe; six hands applaud in the dark |

**Own battle powers**

| Effect | What the player sees |
|---|---|
| PowerBasic | a floating hand flicks the foe |
| PowerFirst ^ | Night Swipe: three claw marks tear the air open |
| PowerSecond ^ | Dark Veil: night closes round it, only eyes look out |
| UltimateCharge | it eats the light of the arena, only the ring remains |
| UltimateStrike | six hands close the evening round the foe, and open it empty |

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
| Enter | a crack in the air, a hand, then the rest of it |
| Windup * | light gathers in its chest: the cue to dodge |
| Charging * | rising rings and sparks while it charges |
| DashIn * | speed lines and a ring behind it |
| DashAway * | a puff and a line of crescents where it was |
| DodgeStep * | a quick side streak |
| PerfectDodge * | time seems to stop: a bright ring and a clear flash |
| Counter * | it turns the blow round and throws it back as crescents |
| Hurt * | a hit star and flying bits |
| StrongHit * | a big gold hit star, cracks in the floor, flying crescents |
| WeakHit * | a small dull puff |
| Blocked * | a shield plate lights where it was hit |
| Clash * | two lights push against each other, sparks everywhere |
| SwapOut * | it turns into light and shoots up |
| SwapIn * | light falls down and it stands in it |
| KnockedOut | it folds into a point; one hand waves |
| Win | a moonrise of its own, all six hands raised |
| Lose * | a small grey rain cloud |

**Status effects**

| Effect | What the player sees |
|---|---|
| StatusBurn * | flames sit on its back, smoke above |
| StatusStun * | crescents circle its head |
| StatusShield | its hands stand round it, palms out |
| ShieldBreak * | the shield cracks and falls as crescents |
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
