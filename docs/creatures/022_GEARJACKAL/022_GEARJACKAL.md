# 022 Gearjackal: complete creature file

Rare, Metal. A steel jackal with a key in its back. It is fast, brilliant and unstoppable, for about forty seconds. Then somebody has to wind it up.
Egg: Rivet. Baby: Boltpup. Grown: Sprocketrun. Apex: Gearjackal.
There is no reference picture of this one in the project folder; the looks here come from docs/DESIGN_BOOK.md. If you have a picture and it differs, the picture wins.

**Contents:** 1 Skeleton, 2 Stages, 3 Everyday animations, 4 Evolution, 5 Powers, 6 Food, combos and status effects, 7 How to make the images, 8 Normal look, 9 Its 10 mutations at all 4 stages, 10 Build notes, 11 Built VFX. The names of all its pictures, models and clips are in [RESOURCES.md](RESOURCES.md).

## 1. Skeleton
**Creature: `Master_Quadruped`, the same locked 18 bones as 001, 003, 005, 006, 013, 016 and 021. No new bones.** It has no wings, so the four wing bones move the steel panels on its shoulders.

```
RootBone                 whole body: leaps, stops short, tips over
└ HipBone                hind part, back gears
  ├ SpineBone            chest, core lamp, holder of the key
  │ ├ HeadBone           long narrow face, tall ears
  │ │ └ JawBone          steel jaw
  │ ├ LeftFrontLeg  └ LeftFrontFoot
  │ ├ RightFrontLeg └ RightFrontFoot
  │ ├ LeftWing1     └ LeftWing2         left shoulder panels: inner plate, outer plate
  │ └ RightWing1    └ RightWing2        right shoulder panels: inner plate, outer plate
  ├ TailBone                            stub, at the Apex the long flat tail blade
  ├ LeftBackLeg     └ LeftBackFoot
  └ RightBackLeg    └ RightBackFoot
```

| Stage | Bones it really uses |
|---|---|
| Baby | all except the wing bones; the panels are only a line on its shoulders |
| Grown | all 18; the wing bones lift the shoulder gears when steam comes out |
| Apex | all 18; the wing bones fold the great panels open and shut |

**The key, its signature joke:** the big key in its back keeps turning, and it always runs out at the worst possible moment: in the middle of a leap, of a bark, of a very good speech. Its voice gets deeper and deeper, it gets slower, and then it stands still with one paw in the air. It cannot reach the key itself. It has to wait until somebody comes and is kind. Then it carries on in the middle of the word.
**Krrk, krrk, krrk, its signature cue:** before each attack the key turns backward, three clicks, and its shoulders sink with each one. After the third click it shoots off. That is the player's cue to dodge: count to three, then move.
**One screw left over:** when it was put together, there was one screw left at the end. Nobody knows where she belongs. She has been running after it ever since to ask.
**Egg: `Master_Egg`:** RootBone (floor) and ShellBone (shell). The rivets are separate small meshes, so they can pop off one by one.
**Attachments:** GroundAttachment, ChestAttachment (core lamp and aura), MouthAttachment, LeftHandAttachment and RightHandAttachment (front paws). The egg has Ground and Chest only.
**Mutation parts never add bones.** Ears, crowns and masks follow HeadBone, the key and everything that replaces it SpineBone, big side pieces the four wing bones, shoes the Foot bones, tail pieces TailBone. The key is a separate small mesh that is turned by script.

## 2. Stages
| Stage | Model | Levels | Height | Shape | Character | Triangles |
|---|---|---|---|---|---|---|
| 1 Egg, Rivet | Egg | before hatching | 3 | steel egg of curved plates, thick round rivets, a small keyhole at the back | ticks; stops; ticks | under 1,500 |
| 2 Baby, Boltpup | Stage1 | 1-4 | 2 | square puppy like a tin box on four short legs, the key is larger than its head | full speed or nothing | under 4,500 |
| 3 Grown, Sprocketrun | Stage2 | 5-8 | 3.5 | slim jointed hound, big open gears at the shoulders, small pipes for steam | runs first, thinks at the next stop | under 4,500 |
| 4 Apex, Gearjackal | Stage3 | 9-10 | 6 | mighty jackal with very tall ears, panels over a frame, a tail like a long blade, a core lamp in the chest | proud, terribly quick, and grateful for a hand | up to about 10,000 |

Heights are in studs and are my suggestion.
**Normal colours:** steel blue #8FB4D9, polished silver #EAF4FF, lamp amber #FFB01F, engine grey #3B4858, copper pipe #C4703A.
**Rare rule kept:** as with 003, 004, 005 and 021, decorated armour, here plates and gears, and only a few glow spots: the eyes, the core lamp and, on the Apex, the edge of the tail blade. The wild effects belong to the mutations.

## 3. Everyday animations (30 frames per second)
Everything moves in small exact steps, like a clock that is in a hurry. The key never stops, except when it does.

| Clip | Frames | Bones that carry it | Baby | Grown | Apex | Effect |
|---|---|---|---|---|---|---|
| Idle | 60 loop | ears turn one by one, panels breathe | gets slower, slower, falls asleep; the key jerks; awake | oils its elbow, listens, hides the squeak | the panels open and close like gills, one ear follows each player | the key in its back turns |
| Walk | 30 loop | crisp trot | tick, tick, tick, falls over the doorstep, walks on lying down | bouncing on springs | quite silent, which is worse | its own print glows and fades, gears jump up |
| Run | 20 loop | body long, gears turn | legs so fast that it stays on the spot, then off | gears whirr, it takes the corner on two legs | one leap every ten frames | gears whirr, sparks, a line of steam |
| Happy | 45 loop | Root spins | brings us the key: please, please, please | chases its own tail and catches it; clang | all panels clap | it winds itself up and spins |
| Eat | 50 | Jaw 1-38, swallow 39-50 | opens a flap in its tummy, puts it in, shuts the flap | chews in gear one, two, three | sorts it by size first | the food's own effect at frame 39 |
| Egg idle | 40 loop | ShellBone ticks | | | | rivets glint, a thread of steam |
| Egg wobble | 24 | ShellBone | | | | pop, a rivet shoots off |
| Egg hatch | 30, `TriggerVFX` at 18 | ShellBone | | | | the rivets pop one by one, then the plates fall open |

**Battle clips (24 frames each):** in each of them the key clicks back in frames 1, 3 and 5.

| Clip | Motion | Marker |
|---|---|---|
| Ability_Free | three clicks 1-6, steel jaws snap shut right in front of his nose 7-10, it gives him back his hat 11-24 | `TriggerVFX` at 7 |
| Ability_Melee | three clicks 1-6, shoots forward, front paw becomes a hammer 7-9, one blow on the floor in front of him 10, sparks to the sky, he jumps like on a trampoline 11-24 | at 10 |
| Ability_Ranged | three clicks 1-6, opens its jaw, inside a little turntable 7-9, fires off what is in it 10, blows away the steam 11-24 | at 10 |
| Ability_AoE | three clicks 1-6, plates slam on, one 8, two 10, three 12, its eyes look out of a slot 13-20, all of them fold away again 21-24 | at 8 |

## 4. Evolution
| Change | Animation | Effect |
|---|---|---|
| Egg to Baby (60 frames) | a rivet pops off, ping; one more; ping, ping, ping, in a row from the top to the bottom, like buttons 1-29; at 30 the plates fall open like a flower; a tin cube lies there; nothing; a key pushes out of its back; it turns by itself: click, a leg; click, a leg; click, click; an ear 31-52; bark 53; it is frightened of that 54-60 | click, click, click, bark |
| Baby to Grown (75) | it runs, faster than it can, bolts loosen, plates rattle 1-18; it stops, it is quite still, it has run out 19-29; swap at 30: krrk; inside something large catches in something larger; its legs grow out of themselves like an aerial, one after another 31-50; steam from all joints; it takes a step and is at the other end of the picture 51-62; it comes back for its key 63-75 | the gears catch and steam bursts from every joint |
| Grown to Apex (90) | it lies down, all of its plates come off and arrange themselves round it on the floor, neatly, by size 1-29; swap at 30: above it a frame of thin light, like a drawing of a jackal, much too large 31-44; the plates look up; one flies there, fits, clack; then all of them, clack, clack, clack, from the paws to the ears 45-72; in the chest the lamp comes on 73-80; one screw is left on the floor; it looks at her; it puts her behind its ear 81-90 | a frame of light, panels unfold over it, the core switches on |

A mutation keeps these moves and swaps in its own material, colours and gain effect.

## 5. Powers
| Power | Stats | Clip | What happens |
|---|---|---|---|
| Bonk (basic) | 30, no cooldown | Ability_Free | snap: steel jaws; they only ever get the hat |
| Iron Bash (element 1) | 110, 9 s | Ability_Melee | one hammer blow, sparks to the sky; for a second it is quiet, then every alarm in the street goes off (`Blitz_Slash`) |
| Steel Plate (element 2, level 5) | shield, 14 s | Ability_AoE | plates slam on, one, two, three; there is a little window in the third one, it waves (`Aegis_Halo`) |
| Food and combo powers | from the food | Free, Melee, Ranged or AoE | use its colours #8FB4D9 and #FFB01F, or its mutation's |
| Ultimate move | clip only, no power uses it yet | Ability_Ultimate 36f | it unfolds, piece by piece, into something larger 1-16; three clicks 17-20; one leap, the tail draws a line of light across the whole picture 21-24; everything stands still 25-28; the line opens like a zip fastener, and the foe's trousers with it 29-36; he has got spotted shorts on |

Strong against Ice and Poison. Weak to Electric and Magma. Golden Hour helps it, a Rainstorm hurts it: rust.

## 6. Food, combos and status effects
It is Rare, so it eats the ten Common and Rare foods. **Legendary food is locked for it (your decision, 2026-12-29)**, and with it Genesis, Supernova, Eclipse, Nebula, Singularity and the combos Cosmic Diner, Starfall and Big Bang.

**What it does with each food. The effect fires on the swallow, frame 39 of Eat.** The built effect is the shared food effect, with steam from both ears; the last column also says what comes out of the flap in its tummy afterwards.

| # | Food | Power | Eating animation | Swallow, body and what comes out of the flap |
|---|---|---|---|---|
| 1 | Bread Crumb | Crumb Toss | picks it up with tweezers, puts it under a stamp: bang | golden crumbs hop round its head; out comes: a very flat crumb with a number |
| 2 | Taco | Shell Up | the jaw opens to the side, exactly as wide as a taco | a glowing taco shell snaps shut round it and rings; out comes: a second taco, of tin |
| 3 | Banana | Slip Kick | bends it straight first | skids, all four legs whirl, sparks; out comes: a straight banana with a certificate |
| 4 | Noodles | Slurp | winds them on the key, whirr | a noodle whirl winds round it; out comes: a neat reel of noodles |
| 5 | Ice Cream | Frost Jab | keeps it cool in a drawer; forgets which drawer | ice snaps shut round its nose, cracks off; out comes: a cherry |
| 6 | Hot Sauce | Pepper Burst | pours it in at the back like petrol, cap on | the pipes glow red, fire shoots out, it takes off for a moment; out comes: a small apology from the smoke alarm |
| 7 | Sushi | Blade Roll | the tail goes up and down once; eleven equal pieces | two clean cuts cross in the air; out comes: the measuring tape |
| 8 | Pizza | Cheese Wall | uses it as a gear; it runs much more smoothly | cheese drips and sets into a golden plate; out comes: a pizza with teeth |
| 9 | Energy Soda | Sugar Rush | the key turns so fast that it hovers | shakes, loses three screws, catches them; out comes: a different three |
| 10 | Dragon Fruit | Dragon Breath | looks for the on switch | a pink cone of fire; out comes: a small tin dragon that walks away |

Lucky Taco (from the pack, no power): the key turns for a whole day without stopping. It gets to finish every one of its sentences. It turns out that they are very long.

**Combo unlock (45 frames): the foods circle its head 1-14, the flap in its tummy opens, in they go, clunk, clunk, flap shut at 15; it shakes like a washing machine, a needle on its chest climbs from green to red 16-30; click, click, click 31-33; the flap flies open and the effect comes out, it goes into overdrive 34-45.**

| Combo | Foods | What it does | Effect |
|---|---|---|---|
| Street Feast | Taco, Noodles | is the kitchen: four hobs, one oven, a bell | a night market lights up, plates land in a ring |
| Sweet Slip | Banana, Ice Cream | freezes in the bend, literally; goes on sliding | a frozen banana slide carries it round |
| Snack Box | Bread Crumb, Taco, Banana | gets into it, legs away, lid shut: fits exactly | a box of light bursts open full of snacks |
| Spicy Taco | Taco, Hot Sauce | sounds the siren, holds up a sign: LAP 2 | a burning taco races round it |
| Fire Roll | Hot Sauce, Sushi | puts it on as its fifth wheel | a black and red wheel of fire |
| Party Night | Pizza, Energy Soda | dances the robot; it cannot do anything else | coloured spots, notes and confetti on the beat |
| Tropical Inferno | Banana, Dragon Fruit | oils itself with coconut, squeaks no longer | a volcano with palms erupts under it |

**Status effects (animation of the body, then the effect):**

| Status | Body | Effect |
|---|---|---|
| Burn | whistles like a kettle | flames on its back, smoke above |
| Stun | the key turns, nothing else does | gears circle its head |
| Shield | panels fold out and lock, clack | panels fold out and lock |
| Heal | tightens its own knee, tests it, nods | plus signs rise in a ring of light |
| Boost | somebody has wound it up four turns too far | arrows climb round it and its core burns |
| Cleanse | shakes out a bucketful of old washers | a clean ring sweeps out and the flames go out |

## 7. How to make the images
Every prompt is complete: paste one, get one image. Save each picture in `images/` with the name in [RESOURCES.md](RESOURCES.md), for example `022_Stage3_Frozen.png`.
1. **Normal look first (section 8).** These prompts need no reference picture. Start with the Apex, choose the one you love, then attach it as image 1 for the Grown, Baby and Egg and add: "The same creature family as image 1."
2. Fix one thing per message, for example: "Make the key twice as large. Keep everything else identical."
3. **Large plates, few gears.** If the picture is full of tiny parts, write: "Simplify the body into about twenty large smooth plates, with only six big gears showing. Keep everything else identical." Hundreds of tiny parts cannot be turned into a model.
4. **Then the mutations (section 9).** Attach your finished normal picture of the same stage as image 1. This keeps it the same creature in all ten.
5. When you love one, paste this in the same chat to get the picture I build from. Its name ends in `_Clean`:

> Show exactly this creature again as a model sheet for a 3D artist: front three-quarter view, standing calmly on all four legs, legs apart, ears up, shoulder panels opened halfway, tail held away from the body, the large piece in its back clearly visible, mouth closed. Keep every shape, ornament, colour and surface pattern identical. Show only the solid creature with empty space around it: no other animals, no detached pieces, steam, sparks, particles, beams, smoke or floor effects. Even neutral studio light, plain mid-grey background.

(For an egg, replace the pose words with "upright on a plain floor".) Then ask once more: "Show only the large piece from its back, seen from the side, plain mid-grey background." It becomes a separate mesh.

## 8. Normal look

**Egg: Rivet**
> Design a creature egg for a video game, the egg of a clockwork jackal. A heavy egg of curved steel-blue plates with polished silver edges, held together by a thick row of round rivets like the buttons of a coat. It stands on a workbench between spanners, oil cans and a large drawing of a dog with a hundred arrows on it, everything on the drawing has been ticked off. One rivet has already popped off, and through the hole falls a warm ray of amber light, the brightest point, with a thread of steam, and in it an eye that is looking along the bench. In front of the egg stands one small screw. She is silver, very neat, with a round head, two tiny legs and a slip of paper in her hand: PIECE 1 OF 1. The work is finished. The lamp has been switched off, the inventor is asleep with his cheek on the table. She was left over. She has read the drawing from the front to the back four times. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong amber and steel blue rim light, dark workshop blue background.

*Animation and VFX:* Tick, goes the egg, tick, tick. Excuse me, says the screw, I think that you have forgotten somebody. The eye looks at her, very kindly. Ti. The key has run out. It will answer her tomorrow.

**Baby: Boltpup**
> Design a baby clockwork jackal for a video game. Cute and funny. A square puppy like a tin box, steel blue with silver corners, four stubby legs, two upright ears like little flags, enormous round amber eyes, and in its back turns a key that is larger than its whole head. It was playing fetch in a park. It was the best throw of all time. It has leapt off after the ball, high above the heads of a brass band, ears flying, mouth wide open, only one centimetre away, and there it has run out. It is hanging in a tuba. Its hind legs are sticking straight out, its tongue is out, its eyes are still beaming at the ball, which has landed on its nose and is lying there. The band has stopped. Behind it, hopelessly out of breath, the little silver screw is climbing up the tuba player's beard to get to the key. The amber core in its chest, with the last bit of glow in it, is the brightest point. Eye-level three-quarter view, whole creature and the piece in its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong amber and steel blue rim light, dark workshop blue background.

*Animation and VFX:* She pushes at the key with both feet. Krrk. It snaps its mouth shut: got it! It is so proud. It wants to tell her everything, straight away, right from the beginning. It started when. It has run out.

**Grown: Sprocketrun**
> Design a young clockwork jackal for a video game. Clever and dangerous. A slim, jointed hound of steel blue and silver tears round the corner of a narrow night street, so low that its elbow draws sparks from the cobbles, at its shoulders turn two great open gears, white hot at the teeth, steam bursts in jets out of copper pipes behind its legs. The tall ears are laid back, the jaw is a clean row of silver, the eyes are two amber headlights. In its back whirls the key, only a disc of light now. Whatever it has run past is still standing in the air: hats, newspapers, a lamp post. The beam of the lamp in its chest shoots ahead through the smoke, dazzling amber, the brightest point. Hanging on to the tip of its ear by one hand, straight as a flag, flies the little silver screw, and in the other hand she has got the plan, open: is it perhaps your knee? Low three-quarter view, dynamic pose, whole body, all four paws and both shoulders in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong amber and steel blue rim light, dark workshop blue background.

*Animation and VFX:* Krrk. Krrk. The enemy has understood it: after the third one. He gets ready to jump to the left. Nothing. He looks. It is standing there, one paw in the air, quite stiff. The key has stopped. He steps closer. Hello? he says, and gives it a little push. Krrk.

**Apex: Gearjackal**
> Design a great clockwork jackal for a video game, the key art of a final boss pet. Gigantic, noble and overwhelming. In the smoke of a sleeping city of factories two amber headlights come on, and then the rest of it: a jackal of steel, as tall as the chimneys, with ears like two church towers, a long narrow face of polished silver, and from its shoulders great curved panels are opening, one behind another, like the pages of a book, and inside one sees golden wheels as large as houses, turning, quite calmly, each into the next. The tail is one long flat blade of steel with an amber edge, it hangs over the roofs like a crescent moon. In its chest burns the core lamp, round, warm, the brightest point, and lays a path of light along the river. The key in its back is as large as a windmill, and on it, in the evening wind, stands somebody very small. She is no longer quite so shiny. She has held on to that key every evening for thirty years, and has pushed until it turned. Low camera looking up, three-quarter view, whole body, ears, open shoulder panels and the long tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong amber and steel blue rim light, dark workshop blue background.

*Animation and VFX:* I have still not found out where I belong, says the screw. It has looked for its answer for a long time, it always ran out just before. She pushes, krrk, krrk. Now it goes quickly: if you were anywhere inside me, it says, I would stand still for ever. She stops. She has to sit down. Then she pushes it four turns further than usual, for it had got more to say.

## 9. Mutations
The creature gets the mutation from its first serving of the food, or from a lucky roll. It keeps the mutation and the power, and the mutation grows with it. Each one has a shared set of moves, colours and a gain moment, and then its own look and its own animation at every stage.

| # | Mutation | Food | Power from that food | Idea |
|---|---|---|---|---|
| 1 | Overgrown | Bread Crumb | Crumb Toss | A garden hedge that somebody cut into the shape of a dog. It has been a very good hedge. Now it would like to go for a walk. |
| 2 | Gilded | Taco | Shell Up | Your heart goes on one side of the scales, a feather on the other. It has been doing this for four thousand years. It has got its thumb on the scales. |
| 3 | Toxic | Banana | Slip Kick | The drain is blocked. We have found out what it was. It was asleep. |
| 4 | Ancient | Noodles | Slurp | It invented the wheel. The first one was square. It is still convinced that this was the better idea. |
| 5 | Frozen | Ice Cream | Frost Jab | The snowplough. It clears the whole town, in one night, all by itself. It puts the snow outside your front door. |
| 6 | Mecha | Hot Sauce | Pepper Burst | The printer. It works perfectly. Unless you need something. |
| 7 | Voidtouched | Sushi | Blade Roll | It is a keyhole. Do not look through it. It has only just gone dark in there, because somebody is looking through from the other side. |
| 8 | Cosmic | Pizza | Cheese Wall | Rover. They wanted a space probe called Rover. Somebody read the note wrong and sent the dog. |
| 9 | Prismatic | Energy Soda | Sugar Rush | The pinball machine in the corner. It has not let the ball go for eleven years. It just wants to play a bit longer. |
| 10 | Celestial | Dragon Fruit | Dragon Breath | Where do the toys go that got broken? To it. It has got glue, a very small screwdriver, and all night. |

### 9.1 Overgrown (Bread Crumb)
**A garden hedge that somebody cut into the shape of a dog. It has been a very good hedge. Now it would like to go for a walk.**

**Colours:** hedge green #2C8A3E, fresh shoot #A8E04A, glow lime #CBFF3F, blossom white #F7F4E3, garden earth #5B3F29.

**Everyday moves:** Idle: grows; one can watch it. Walk: with the garden gate. Run: leaves its roots behind; goes back for them. Eat: rain; both ears open.

**Moment it gains the mutation (30 frames):** A leaf comes out of the keyhole; somebody pushes it back in; two leaves (1-12); it goes woof, it goes rustle; branches, small dense leaves, everything all over the place, it is a green cloud with eyes (13-18); shears come flying, snip, snip, snip, right round, an ear, another ear, a very smart tail, a ball on top; they stand back, they tilt their heads; one more leaf, there; snip; perfect; it holds quite still; it is so hard; a new leaf comes out, plop (19-30).

**Its powers:** Iron Bash becomes a hedge that is suddenly there. The enemy runs into it. When he comes out at the other side, he is cut into the shape of a swan. Crumb Toss and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline made of large curved plates held together by a row of thick round studs, and change the rest as described. The shell is a hedge, a dense, dark green box hedge, clipped perfectly smooth in the form of an egg, held by a row of round white blossoms like buttons. It is standing in a very neat front garden, on a lawn like a carpet, next to a cone, a cube, a sphere, all of them hedges, all of them looking straight ahead. But at the front a bunch of wild fresh shoots has broken out of the smooth green, it sticks out like a tuft of hair, and between them glows a lime-green light, the brightest point, and two eyes blink, for it is the first time that they have seen the street. In front of it on the lawn stand a pair of garden shears. An old pair, wooden handles, a bit of rust, reading glasses. They have clipped here for forty years, every Saturday, with a spirit level. They have come out to see what that is. They have opened. They ought to cut that off. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* The tuft wags. The shears close again, quite without cutting. On Monday, they say. A dog goes past out there. Hatch: rustle, all the blossoms pop open, the hedge shakes itself like after a bath, leaves up to the roof gutter, and the baby stands there on the neat lawn, and digs a hole.

**Baby**
> Redesign the puppy in image 1. Keep it a tiny square, box-shaped puppy on four very short legs, with two upright ears, huge round eyes and one big turning piece sticking out of its back, and change the rest as described. Cute and funny. The baby is supposed to sit still for its haircut. A chubby little square puppy of clipped box hedge, one half of it is finished, smooth as a cube, a neat ear, a bow tie, the other half is a green explosion with a bird's nest in it. In its back turns a garden tap with a daisy on it. It is sitting on a barber's chair of flower pots, with a tea towel round its neck, it is trying so hard, its eyes are squeezed shut, its mouth is a straight line, its tail is wagging, and with every wag it grows: a branch has already come out of its nose, a rose out of its ear, the finished half is getting fluffy again. The old shears are standing next to it on a ladder, leaves in their glasses, a comb in one handle, they started at seven this morning. The lime-green light in the drop of water at the tap is the brightest point. Eye-level three-quarter view, whole creature and the piece in its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* There, say the shears, finished. They hold up the mirror. It sees itself. It is so happy with it. Plop, plop, plop, plop. One can only see the mirror still. The shears take off their glasses, wipe them, and put them on again. Good, they say. From the front.

**Grown**
> Redesign the young hound in image 1. Keep it a slim jointed hound with a long narrow face, tall ears, one large round disc at each shoulder and a turning piece in its back, and change the rest as described. Clever and dangerous. Nobody has cut it for one week. Please do not go into the garden. A slim hound of thorny hedge bursts through a street of tidy little houses, garage doors, garden gnomes, letter boxes whirl up, its shoulders are two gigantic round discs of living green, spinning like the blades of a mower, whatever it touches is clipped: a car is a sphere, a lorry a peacock, somebody's hairstyle a cone. From its back shoots a fountain of tendrils, thick as arms, lifting whole roofs like hats. Its ears are two tall pointed cypress trees, between its teeth it holds a picket fence. All the hedges of the town have pulled up their roots and are running behind it, cones, cubes, a green giraffe. In its open chest glows the light, lime white, the brightest point, roots all round it. On its neck ride the garden shears, wide open, glasses crooked, they have not had so much fun since 1974. Low three-quarter view, dynamic pose, whole body, all four paws and both shoulders in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* Krrk, krrk, krrk. Something rustles behind the enemy. He turns round. A hedge. It was not there a moment ago. He goes round it. A hedge. He has been in there since Tuesday. Somebody throws him a sandwich over the top.

**Apex**
> Redesign the great jackal in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic jackal with very tall pointed ears, a long narrow face, large panels opening from its shoulders, a glowing light in its chest, a big turning piece in its back and a long flat tail, and change the rest as described. Huge and overwhelming. There was a garden once, and somebody in it who had always wanted a dog. The landlord would not allow one. So he cut himself one. A jackal of green, taller than the avenue of limes, fills the whole park of an old house, its coat is clipped hedge, soft and dense like velvet, in a hundred steps like terraces, with stairs, arches, a fountain, the ears are two cypresses that touch the evening star. The panels of its shoulders are garden gates, opened wide, behind each one is another garden, roses, beehives, a swing. White blossoms run down its long tail as if it were a river. In its back a brass tap turns, as large as a mill wheel. In its chest there is a clearing, and there burns a lantern, lime white, warm, the brightest point, next to a bench and a cap that has been left lying on it. In front of it on the gravel stand the garden shears, very old, wood grey, they can hardly close by now. They have come by themselves. He has not been here since spring. Low camera looking up, three-quarter view, whole body, ears, open shoulder panels and the long tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* I cannot do it any more, say the shears, my hands were his. A shoot is hanging into its eyes. It lowers its head until it can reach the ground. It has waited, all these weeks, it has not let a single leaf grow, so that he would recognise it when he comes back. The gate creaks. There is somebody with a stick, in slippers, a nurse on his arm. There you are, he says. Sit. It sits; the ground shakes. He reaches for the shears, they tremble, both of them. One leaf. Snip. From the other side of the fence the enemy calls that this is higher than one metre eighty.


### 9.2 Gilded (Taco)
**Your heart goes on one side of the scales, a feather on the other. It has been doing this for four thousand years. It has got its thumb on the scales.**

**Colours:** temple gold #F7C53B, lapis #1F3FA8, polished black #17120F, linen #FFF2D2, carnelian #D9482B.

**Everyday moves:** Idle: next, please. Walk: sideways; like on the wall. Run: somebody has pushed in. Eat: puts it on the scales first; too light; puts another one on.

**Moment it gains the mutation (30 frames):** Its shadow falls on a wall, and stays there, painted (1-12); it looks at it; it looks good; the steel gets black like night, polished, golden bands snap round its neck, its arms, its ears, lapis, a striped cloth, very long eyeliner (13-18); a pair of scales comes down from the ceiling, golden, ting; somebody pushes a very long queue in through the door; it sits down, it straightens its collar; it lays its thumb on the pan with the feather, quite by the way (19-30).

**Its powers:** Iron Bash becomes a stamp, as large as a door: ADMITTED. It is upside down, but the enemy has it on his forehead now, and everybody lets him go first. Shell Up and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline made of large curved plates held together by a row of thick round studs, and change the rest as described. The shell is black and polished like the finest lacquer, with bands of gold and lapis, held by a row of golden scarabs like studs, on the front an eye with a long line. It is lying in one pan of a pair of gigantic golden scales, in a hall of painted columns, by torchlight. The pan has gone right down to the floor. Between the bands breaks golden light, the brightest point, and in it somebody is laughing up his sleeve. In the other pan, high up under the ceiling, sits a feather. A single white one, very thin, rather serious, two dots for eyes. She is truth itself, her work is to weigh nothing. She has done that well for four thousand years. Everybody who ever stepped up here has been afraid of her. Nobody has ever said good morning. She would so like to weigh something, just once. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet black background.

*Animation and VFX:* Good morning! says the egg. The feather is so frightened that she sinks by a hair's breadth. Hatch: the scarabs spread their wings and fly off, buzzing, the bands spring open, and the baby shoots out, onto the pan, the scales whirl round, and the feather sails down, sails, sails, and lands on its nose. Achoo. It weighs her heart straight away. It is enormous.

**Baby**
> Redesign the puppy in image 1. Keep it a tiny square, box-shaped puppy on four very short legs, with two upright ears, huge round eyes and one big turning piece sticking out of its back, and change the rest as described. Cute and funny. The baby is taking over from its father for five minutes. A chubby little square puppy, black and shiny, gold at the corners, a much too large striped cloth on its head, one ear hanging out, very wobbly eyeliner, in its back turns a golden key in the form of a cross with a loop. It is standing on a pile of papyrus rolls in front of the golden scales and is looking extremely strict. In front of it, hat in his hand, trembles a king. His heart is lying in the pan, small, red and hard as a pebble, it is going down, down. The baby is glancing to the left and to the right. Then it has bent forward, and it is blowing, with cheeks like balls, very gently, from below. The feather over there in the other pan is lying on her tummy, she has seen that, and she is making herself as heavy as she possibly can, she has gone red. The golden light on the needle in the middle, exactly in the middle, is the brightest point. Eye-level three-quarter view, whole creature and the piece in its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet black background.

*Animation and VFX:* There, says the baby. In you go. The king cannot believe it. He was not nice to anybody. He goes through the gate. He comes back once more. He puts his crown on the baby's ear. The heart in the pan has become a bit bigger. They see that quite often, says the feather.

**Grown**
> Redesign the young hound in image 1. Keep it a slim jointed hound with a long narrow face, tall ears, one large round disc at each shoulder and a turning piece in its back, and change the rest as described. Clever and dangerous. Whoever has got something to hide had better breathe in now. A slim black hound with golden joints charges out of a painted wall, half of it is still flat, sideways, the other half already here, splinters of plaster, blue and red, are flying, with it come rows of painted people, lions, boats, a hippopotamus, all of them in profile, running. At its shoulders two golden scale pans are spinning as large as cartwheels, on chains, they hurl out golden light in circles, and whatever it falls on begins to tell the truth: thieves are holding out purses, statues admit to their noses. Its ears cut the torch smoke, its teeth are ivory white, the line under its eyes is sharp as a sickle. The golden eye on its forehead is wide open and shines right through everything, the brightest point, so that one sees everybody's heart, red, beating, as if through paper. Behind its ear, serious, narrow, sits the feather. Low three-quarter view, dynamic pose, whole body, all four paws and both shoulders in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet black background.

*Animation and VFX:* Krrk, krrk, krrk. The enemy has got a heart, one sees it now. It is wearing a small hat. It is waving. Quiet, whispers the enemy, and puts both hands in front of it. It says that he cried at the film with the horse.

**Apex**
> Redesign the great jackal in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic jackal with very tall pointed ears, a long narrow face, large panels opening from its shoulders, a glowing light in its chest, a big turning piece in its back and a long flat tail, and change the rest as described. Huge and overwhelming. In the end everybody stands there with empty hands and asks whether it was enough. A jackal of black and gold sits at the end of the longest hall there is, as high as a mountain at night, the ears touch the painted stars on the ceiling, a collar of gold, lapis and carnelian as wide as a field lies on its chest, its shoulders are two golden gates standing open, behind them it smells of reeds and morning. The tail lies along the river as a black quay with lamps. The key in its back is the sign for life, golden, as large as a ship. Its long, clever face is bent low over a pair of scales, no larger than a hand. The needle in them glows, warm gold, the brightest point. In front of it stands a very old woman with an apron, she has brought her heart along in a jam jar. It is patched. It is heavy, it goes down with a bump. All of the hall holds its breath. In the other pan the feather is lying, yellowed now, a bit ruffled, she has shut her eyes. Low camera looking up, three-quarter view, whole body, ears, open shoulder panels and the long tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet black background.

*Animation and VFX:* There are eleven children in there, says the woman, quietly, and a dog, and hard years, and all of the neighbours. I could not leave anybody out. The great one looks at the feather. The feather looks at it. In four thousand years she has not once told a lie. She gets up. She walks along the beam, sits down beside the heart, on the same side. There, she says, now it is light. The jackal has something in its eye, the line runs. It takes its thumb away. It was not needed. The enemy has put his lunch in the pan and wants a second opinion.


### 9.3 Toxic (Banana)
**The drain is blocked. We have found out what it was. It was asleep.**

**Colours:** drain slime #9EE82B, pipe violet #7A35C9, wet zinc #6B7F86, soap pink #FF9CC8, gully black #121016.

**Everyday moves:** Idle: blubb. Walk: in the wall; one hears where. Run: all the toilets in the street, one after another. Eat: hair; a ring; the plug on its chain.

**Moment it gains the mutation (30 frames):** The water in the basin does not go down; it gurgles; it bends over the plughole and looks in (1-12); blubb; it looks more closely; SLURP, only the feet are still there, slurp, not even those (13-18); in the wall something runs to the left, to the right, up to the third floor; somebody squeals in a shower; then it comes out of the bath, lime green, dripping, pipes for legs, a wig of everything that ever went down there; it is wearing a wedding ring; it feels wonderful; it burps a soap bubble (19-30).

**Its powers:** Iron Bash becomes a jet out of all the drains at once. The enemy is standing on one of them. He gets back everything that he has ever lost. Slip Kick and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline made of large curved plates held together by a row of thick round studs, and change the rest as described. The shell is bent together out of thick zinc pipes, wet, violet in the shadows, screwed together with fat round nuts like buttons, and it sits as a knot in the pipe under a kitchen sink. It ought to be a bend. It is a tummy. Lime-green slime is seeping out of a joint, slowly, drip, into a saucepan that somebody has put underneath, and through a round glass in the middle glows a lime-green light, the brightest point, bubbles rise in it, and behind them something is sucking its thumb. Sponges, bottles, a mousetrap with a sorry-looking piece of cheese. In front of it, in the dark cupboard, stands a plunger. A small red rubber one with a wooden handle, the bell is his skirt, he has a head torch on. He is a professional. He has been to where nobody else goes. He has put his rubber on to the pipe, he only needs to pull now. He has just heard it hum. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* Blubb, hums the pipe, blubb, blubb, it is a lullaby. The plunger does not pull. He looks round to see if anybody is there. He bobs along a little, squeak. Hatch: BLOPP, all the nuts fly off, a wave as far as the living room, and the baby shoots along on it out of the cupboard, lands in the laundry basket, and shouts: AGAIN!

**Baby**
> Redesign the puppy in image 1. Keep it a tiny square, box-shaped puppy on four very short legs, with two upright ears, huge round eyes and one big turning piece sticking out of its back, and change the rest as described. Cute and funny. The baby is having a bath. It is the bath that is getting dirty. A chubby little square puppy bent together out of zinc pipe, taps as ears, a hot one and a cold one, lime-green slime runs down over its tummy, a plughole as its nose, in its back turns a red valve wheel. It is sitting in a snow-white bathtub in a snow-white bathroom, or that is what it was. Now the water is lime green, violet foam is climbing up the walls, with eyes in it, the rubber duck has got muscles, and is flexing them. The baby has a shower cap on and is scrubbing itself behind the taps with a long brush, very thoroughly, as it was told, and is singing. Whatever it scrubs off climbs back up again on the other side. In the doorway stands a whole family with towels. The plunger is standing on the edge of the bath as a lifeguard, whistle in his mouth. The lime shine of the biggest bubble, in which all of the bathroom is standing upside down, is the brightest point. Eye-level three-quarter view, whole creature and the piece in its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* Clean! it calls, and shakes itself. The family is not white any more either. The youngest one has got slime in his hair. He licks it off his lip. He thinks. Then he takes a run-up. One duck looks after them all.

**Grown**
> Redesign the young hound in image 1. Keep it a slim jointed hound with a long narrow face, tall ears, one large round disc at each shoulder and a turning piece in its back, and change the rest as described. Clever and dangerous. You have flushed it down. It has learned to read the map. A slim hound of wet zinc pipes, knee pieces, valves breaks up out of the middle of a street, manhole covers fly like coins, a fountain of lime-green sludge shoots up behind it as high as the houses, at its shoulders whirl two enormous plugholes, black, gurgling, everything is running toward them: puddles, rain, bicycles, a fountain with its statue. Its jaw is a grate, slime runs off the bars, its ears are two bent water pipes, spraying steam. On its back it carries what was lost: ten thousand odd earrings, false teeth that are chattering, a goldfish, very large now, with a crown. Violet bubbles burst, hissing, on the tarmac. In its chest behind thick glass a whirlpool is turning, lime white in the middle, the brightest point. The red plunger is standing on its head, his handle raised, he has got it stuck to the forehead there and cannot get off. Low three-quarter view, dynamic pose, whole body, all four paws and both shoulders in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* Krrk, krrk, krrk. It gurgles, under the enemy's feet, very politely. He looks down. It is only a grate. Something down there holds up a toy car, small and blue. Is that yours? it asks. You were four. He bends down. That is always how it gets them.

**Apex**
> Redesign the great jackal in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic jackal with very tall pointed ears, a long narrow face, large panels opening from its shoulders, a glowing light in its chest, a big turning piece in its back and a long flat tail, and change the rest as described. Huge and overwhelming. Everything that was too much for you came down here. The slime, yes. But also the tears, for one always washes one's face afterwards. A jackal of pipes, as large as the city above it, stands in the great dark vault under the streets, zinc, violet, dripping, its legs are main pipes, its ears two shafts through which moonlight falls, from its shoulders swing two mighty lock gates, lime-green waterfalls come down behind them, foaming, in all of the shades of green there are. The tail is a canal that disappears in the darkness, small lamps are floating on it. The big red valve wheel in its back turns very slowly. Its face is lined with rust and soft as moss. In its chest is a basin of clear glass, and what is in there does not look like slime at all, it is clean, lit from below, pale lime, almost white, the brightest point: it has filtered them, all these years, one drop after another. At its paw stands an old plunger, his rubber has a crack in it. He has been trying to talk it into a holiday for thirty years. Low camera looking up, three-quarter view, whole body, ears, open shoulder panels and the long tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* Up there somebody is standing at the washbasin at night with the water running, so that nobody hears it. Third floor, says the plunger, she is there again. It knows. It cannot do much. It shuts its eyes and hums, blubb, blubb, and up there, out of the plughole, very quietly, comes a soap bubble, pink, with the whole bathroom in it. One more. She stops. She has to laugh, her nose is running. Then she lays her hand on the edge of the basin, only like that. Down here a pipe gets warm. The enemy has poured frying fat down the sink again.


### 9.4 Ancient (Noodles)
**It invented the wheel. The first one was square. It is still convinced that this was the better idea.**

**Colours:** flint grey #77736B, ochre #C9893F, bone white #F1E6CC, spark aqua #4FF2DF, cave brown #4A3426.

**Everyday moves:** Idle: invents. Walk: clonk; clonk; clonk; clonk. Run: downhill; with a run-up. Eat: raw; then it invents the fire; then it is gone.

**Moment it gains the mutation (30 frames):** It bumps into a stone; clonk; it looks at the stone; there is something in that (1-12); it scratches its head; sparks; steel turns to flint, plates to hides, laced up with leather straps, bones for joints, a drawing of a mammoth on its shoulder (13-18); it hammers, chips, blows the dust off: a square wheel, stone, with a hole in it; it sits down on it; it pushes off; clonk; it beams; the whole tribe claps; clonk (19-30).

**Its powers:** Iron Bash becomes the wheel. It arrives edge by edge. The enemy has time for lunch. It arrives. Slurp and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline made of large curved plates held together by a row of thick round studs, and change the rest as described. The shell is of flint, roughly knocked into shape, slabs laid over each other, tied up with leather straps, held with round pegs of bone, ochre handprints on it, one of them is of a paw. It is lying at the back of a cave, on the wall are drawings: a square, a triangle, a square on top of a mammoth, all of them ticked, and quite at the bottom one that is crossed out: a circle. Through a gap a spark is glowing, aqua, the brightest point, with a tap, tap, tap, somebody in there is already working at something. Skins, bones, a heap of failed ideas: a comb with one tooth, a ladder lying down. In front of the egg lies a pebble. A small, grey, quite smooth one, he is round. He has come rolling in here all by himself, down the whole mountain, without stopping once. He has been trying to say something for days. Nobody has asked him anything. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* He rolls to the left. He rolls to the right. He looks at the egg, he raises his eyebrows. Tap, tap, goes the egg: not now, I am thinking. Hatch: crack, sparks, a slab drops off, and the baby climbs out with a hammer, picks up the pebble, looks at him from all sides. It has got an idea! It cracks nuts with him.

**Baby**
> Redesign the puppy in image 1. Keep it a tiny square, box-shaped puppy on four very short legs, with two upright ears, huge round eyes and one big turning piece sticking out of its back, and change the rest as described. Cute and funny. The baby has built a car. A chubby little square puppy of flint and hide, a bone in its hair, ochre stripes on its cheeks, in its back turns a stone hammer in a loop of leather. It is sitting in a basket on four square stone wheels at the top of a hill, waving to a very large crowd in furs, a ribbon has been cut, a mammoth has been invited. It has got goggles on, of bone. It has been sitting there since this morning. It is leaning forward as far as it can, it is making the noise with its lips: brrrm. A turtle has overtaken it, twice. Under one of the wheels lies the round pebble, he slipped in there on purpose, he is pushing with all he has got, and the car has just moved, by one finger's breadth, the crowd throws up its arms. The aqua spark that the stone wheel strikes from the rock at that is the brightest point. Eye-level three-quarter view, whole creature and the piece in its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* Clonk! It has worked! They are hugging each other, somebody is drawing it on the wall. The baby stands up and makes a speech. It says that it is all because of the corners. The pebble breathes in, and breathes out, and rolls home. All the way, very fast.

**Grown**
> Redesign the young hound in image 1. Keep it a slim jointed hound with a long narrow face, tall ears, one large round disc at each shoulder and a turning piece in its back, and change the rest as described. Clever and dangerous. It has discovered fire. It has not discovered yet how one stops it. A slim hound of flint blades and leather jumps over a burning ravine, bones for joints, a mane of dry grass that is already on fire at the tips, at its shoulders two gigantic square millstones are thundering round, at each corner sparks spray, aqua, white, the ground is jumping, and whatever they hit gets a corner: trees, clouds, a rhinoceros, very indignant. Behind it the volcano is spitting, mammoths, big shaggy cats, an entire tribe on logs come sliding down the slope after it, somebody is holding up the first umbrella. Out of its jaw hangs a torch. Paintings are running along with it on the rock wall, red, ochre, with their hair flying, they are faster than those that they are of. The two flints of its teeth strike together, and between them stands an aqua-white flash, the brightest point. The pebble rolls along beside it, without any trouble, looking up. Low three-quarter view, dynamic pose, whole body, all four paws and both shoulders in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* Krrk, krrk, krrk. The enemy hears it coming down the mountain: clonk. He looks at the clock; there are none yet. Clonk. He builds a small house. Clonk. He gets married. Clonk. The children ask: Dad, what is that shadow?

**Apex**
> Redesign the great jackal in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic jackal with very tall pointed ears, a long narrow face, large panels opening from its shoulders, a glowing light in its chest, a big turning piece in its back and a long flat tail, and change the rest as described. Huge and overwhelming. The very first one who had an idea did not have anybody to show it to. It showed it to the mountain. A jackal of rock stands over a valley at the beginning of time, so old that glaciers have lain down to sleep on its paws, flint, ochre, hides as wide as woods over its shoulders, its two panels are cave walls standing open, painted all over, with every animal there ever was, running by the light of a fire, with every hand which was ever laid on there. The ears are two standing stones. Its tail is a long ridge, with campfires on it, small, people round them. In its back turns a hammer of stone in a loop, slowly, like a constellation. In its chest burns the first fire, aqua inside, white, the brightest point, it has kept it from going out for a hundred thousand years, with its own breath. In front of it on a flat rock stands its life's work: a wheel, square, polished, perfect. Leaning against it, worn smaller by all of the time, not much bigger than a pea, is a pebble. Low camera looking up, three-quarter view, whole body, ears, open shoulder panels and the long tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* They have all got round ones now, it says. It has seen them down there in the valley. They have forgotten me. The pebble does not say that he told it so. He has waited for a hundred thousand years to say that. He looks at the wheel. He looks at how tired it is. You know, he says, yours has got something that mine does not have. It does not roll away. It is quiet. It looks at him. You have rolled up here every day, it says. Uphill. Yes, says the pebble, that was not easy. It puts the wheel down flat. It is a table. They have invented supper. The enemy has invented the queue.


### 9.5 Frozen (Ice Cream)
**The snowplough. It clears the whole town, in one night, all by itself. It puts the snow outside your front door.**

**Colours:** plough blue #2F7DE0, fresh snow #F2FAFF, blink cyan #55E9FF, salt grey #9FB2C4, scarf red #E8434F.

**Everyday moves:** Idle: the engine is running; at four in the morning. Walk: krrrrrt. Run: in two directions; the snow. Eat: grit; road salt; an entire garden fence, by accident.

**Moment it gains the mutation (30 frames):** One flake; it looks up; two (1-12); its nose twitches; it is four o'clock in the morning; somewhere a radio says: black ice; a blue shovel unfolds from its chest, clack, three metres wide, chains rattle round its paws, on its head a lamp begins to turn, cyan, slowly (13-18); it puts on an ear-flap hat; it breathes out white; it has waited for this since March; it lowers the blade, krrrrrt; behind it is a road; in front of the front door is a mountain (19-30).

**Its powers:** Iron Bash becomes the shovel, once from left to right. The enemy is outside somebody's front door now, up to his hat, and somebody is ringing the bell from inside. Frost Jab and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline made of large curved plates held together by a row of thick round studs, and change the rest as described. The shell is of frosted blue steel plates, snow on every edge, held with round studs of ice, and across the front goes a curved yellow and blue plough blade like a big grin. It stands snowed in at the side of a street at four o'clock in the morning, a flask next to it, all the windows are dark, thick snow comes down in the light of the lamps. On its tip sits a round lamp, which is just beginning to turn, cyan, throwing its beam through the flakes, the brightest point, and through the windscreen two eyes are looking out, very wide awake. In front of it in the snow stands a small shovel. She is made of red plastic, she belongs on a beach, somebody forgot her in the car. She has got a paper flag. She has already cleared the street a bit: there is a patch, it is as large as a biscuit. She is very cold and very determined. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* The wipers go: squeak, once. They have seen the patch. They are impressed. Room for one more in there? asks the shovel. Hatch: the horn, the whole street is awake, the blade flies open, snow over all the parked cars, and the baby comes rolling out, takes the shovel in its mouth and is off, krrrt. It is a very small track. It goes into the pond.

**Baby**
> Redesign the puppy in image 1. Keep it a tiny square, box-shaped puppy on four very short legs, with two upright ears, huge round eyes and one big turning piece sticking out of its back, and change the rest as described. Cute and funny. The baby has tidied away the snow. All of it. A chubby little square puppy of frosted blue tin, an ear-flap hat, snow chains on its short paws, in front a plough blade in the size of a baking tray, on its back turns a cyan warning light instead of a key. It is standing at the end of a street that is clean as a whistle, dry, one could eat off it. It is beaming, it is wagging, it is wiping its forehead. Behind it towers a mountain. All the snow of the town is in there, neatly pressed, as high as the church, and out of it stick: skis, a letter carrier's arm with a letter, two cars, a snowman upside down, a lady with a cup of coffee, who has just wanted to say something. It has put the little red plastic shovel on top, as the flag. All of the children of the town have come with their sledges. They are standing there on the dry street. The cyan light, turning over their long faces, is the brightest point. Eye-level three-quarter view, whole creature and the piece in its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* It looks at them. It looks at the street. It looks at the mountain. Oh, it says. It takes a run-up. WHUMP. It is everywhere again now, it is much better, it is in the beds as well. The lady drinks up her coffee. One, two, three snowballs. School is cancelled.

**Grown**
> Redesign the young hound in image 1. Keep it a slim jointed hound with a long narrow face, tall ears, one large round disc at each shoulder and a turning piece in its back, and change the rest as described. Clever and dangerous. Winter service. Drive on the left, on the right, or through the air, that does not matter to us. A slim hound of ice-blue steel shoots down a mountain pass at night, a gigantic curved plough blade in front of its chest, under it blue sparks, and to its right and left two walls of snow are rising, as high as houses, like a sea that has been split, in them are flying: fir trees, ski huts, a chairlift, someone still with a fondue fork. At its shoulders two snow blowers turn, howling, shooting white fountains as far as the next valley, salt sprays from its tail like stars. The ears are two exhaust pipes with ice on them, cyan flames. An avalanche is coming toward it, roaring, with a face, as large as the mountain, and it is grinning and lowering the blade. The lamp on its back whirls, cyan white, cutting the night into slices, the brightest point. The red shovel is standing at the front of the blade, scarf in the wind, yelling. Low three-quarter view, dynamic pose, whole body, all four paws and both shoulders in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Krrk, krrk, krrk. It has understood: one ought to clear everything out of the way that stands on the road. It looks at the enemy. It looks at the road. He steps on to the pavement. It thinks about that for a while. The pavement is on the list as well.

**Apex**
> Redesign the great jackal in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic jackal with very tall pointed ears, a long narrow face, large panels opening from its shoulders, a glowing light in its chest, a big turning piece in its back and a long flat tail, and change the rest as described. Huge and overwhelming. Everybody only sees the snow that it has left lying. Nobody was awake when it fell. A jackal of blue steel and ice, as large as the winter itself, walks through a land that has disappeared, white up to the chimneys, its head bent low, the snowstorm in its face, its shoulders are two mighty plough blades like wings, on their edge the snow parts and lies down, softly, to the left, to the right, without waking anybody. The ears are icicles, frost hangs from its chin like a beard. The tail draws behind it a dark, narrow, clean ribbon, the road, over the mountains, down to the last house. The lamp in its back turns silently, its core is cyan and white, the brightest point, its light passes over the bedroom ceilings of a hundred villages, once, a child sees it and turns over. In front, on the edge of the blade, sits a small shovel, the red has faded to pink, the handle has been glued. In the house right at the end a lamp is on. Something is on its way there which will not wait: a very small one, it is going to be born tonight. Low camera looking up, three-quarter view, whole body, ears, open shoulder panels and the long tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* We will not make it, it says. It has ice in its joints, it is running down. The wall in front of the house is as high as it is. The midwife is standing behind it with her bag. It takes another step, krr, and stands still. Then something goes: scritch. Scritch. Scritch. The little shovel has got off. A patch as large as a biscuit. One more. By the time it has breathed in, there is a path, one shoe wide, right up to the door. That is enough. The light goes on. Somebody very small cries out, loud enough for the whole winter. The two of them stand out there and do not say anything, they are steaming. In the morning the enemy cannot get out of his front door.


### 9.6 Mecha (Hot Sauce)
**The printer. It works perfectly. Unless you need something.**

**Colours:** office grey #C9D1D8, panel dark #2A3139, ready cyan #27E1FF, error red #FF3B47, paper white #FFFFFF.

**Everyday moves:** Idle: warms up; nobody has asked it to. Walk: one page forward; two pages back. Run: only on one side. Eat: page 14.

**Moment it gains the mutation (30 frames):** It feels a little tickle; it opens its jaw; a sheet comes out: TEST PAGE (1-12); another one; its plates turn grey, smooth, with flaps, it has got a drawer in its tummy, one behind, one that nobody knows how to shut (13-18); rrrt, tschk, rrrt; a small lamp: cyan, ready; somebody comes running, with a coat on, a train to catch, presses the button; the lamp looks at them; it thinks; red; it is so sorry; it is not sorry (19-30).

**Its powers:** Iron Bash becomes four hundred sheets at once, on edge. On every one of them is the enemy's face, from very close up, from the glass plate. Pepper Burst and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline made of large curved plates held together by a row of thick round studs, and change the rest as described. The shell is of smooth, light grey plastic steel with flaps, slots and a drawer, held with round buttons nobody has ever pressed. It stands in an office at night, on a cabinet, all the chairs are empty, a rubber plant, a poster of a kitten: HANG IN THERE. Out of a slot at the front hangs half a sheet, stuck, crumpled, one can read on it: HELP. A little lamp is glowing next to it, cyan, the brightest point, it is blinking, one, two, three, and in the slot above it two eyes are waiting for somebody who is in a hurry. In front of it stands a cartridge. The yellow one. A small square one with short legs, she is full to the brim, she is always full, for nobody ever needs only yellow. Next to her lie the others, empty, tired, they have seen things, letters, love letters, tickets. She is holding a sign: I WOULD HAVE TIME. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* Cyan is empty, it says on the display. I am here, says the yellow one. Cyan is empty. I could do a sun. The slot thinks. Hatch: rrrt, tschk, rrrt, all the drawers shoot out at once, paper up to the lamp, and the baby comes out, feet first, warm, a bit crooked, and stops halfway. PAPER JAM. The yellow one climbs up and pulls at its ears.

**Baby**
> Redesign the puppy in image 1. Keep it a tiny square, box-shaped puppy on four very short legs, with two upright ears, huge round eyes and one big turning piece sticking out of its back, and change the rest as described. Cute and funny. The baby is helping with the homework. It is due in four minutes. A chubby little square robot puppy, light grey with round corners, one drawer sticking out as a tongue, two cyan eyes, in its back turns the grey paper roller. It is sitting on a desk, and it is trying to be so good. It has printed: eleven thousand pages. On every one there is one single letter. The room is full up to the ceiling, only the hand of a schoolchild is still looking out, with a clock on it, and the end of a father who is pulling at a cable. The baby is holding out the next page, warm, beaming: here! It is an e. It has turned the yellow cartridge upside down and is shaking her above its head, like one does with ketchup, she is laughing so much that drops are flying. The cyan light on its forehead, just changing to red, is the brightest point. Eye-level three-quarter view, whole creature and the piece in its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* Tschk. Something else comes out, very slowly, line by line, the schoolchild, the father, everybody bends forward. It is a picture. All yellow. It is the three of them under a yellow sun, with yellow hair. One hands that in, then. A star, says the teacher. She has only ever got yellow stars.

**Grown**
> Redesign the young hound in image 1. Keep it a slim jointed hound with a long narrow face, tall ears, one large round disc at each shoulder and a turning piece in its back, and change the rest as described. Clever and dangerous. It can smell when you are in a hurry. It is hungry now. A slim hound of grey steel and black glass bursts through the glass front of an office tower on the fortieth floor, desks, water coolers, swivel chairs with people in them whirl into the night, at its shoulders two rollers as large as lorry tyres are howling round, pulling everything in: ties, carpets, a meeting, and spitting it out again behind, flat, on paper, in colour, stapled. Sheets shoot out of its jaw, white, fast, with edges like glass, cutting lamp posts. In its chest the scanner moves, a bar of cyan-white light, dazzling, the brightest point, and whatever it passes across comes out twice: two moons, two enemies, two fire engines. Red letters are running across its forehead: ERROR 79. NOBODY KNOWS WHY. The yellow cartridge is standing on its neck, laughing, drawing yellow lightning into the sky with both hands. Low three-quarter view, dynamic pose, whole body, all four paws and both shoulders in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* Krrk, krrk, krrk. The bar of light moves over the enemy. Warm, humming. Out comes a sheet. That is him, good quality. Then another one. In that one he is a bit older. In the next he has got a beard and a hammock. He looks at it for a long time. Can I keep that, he asks. PAPER JAM.

**Apex**
> Redesign the great jackal in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic jackal with very tall pointed ears, a long narrow face, large panels opening from its shoulders, a glowing light in its chest, a big turning piece in its back and a long flat tail, and change the rest as described. Huge and overwhelming. Nobody has ever said thank you to it. They have always only hit it on the side. A jackal of grey steel stands on the roofs of the city by night, as large as all the offices put together, windows light up in it in rows, in each one somebody is still sitting, its shoulders are two mountains of drawers, open, thousands, in them lies everything that it was ever given: contracts, exam papers, a novel, a menu, LOST CAT, will you marry me in four sizes. The ears are two towers of paper, their upper pages flap in the wind. From its jaw runs one single white sheet, on, on, over the bridges, the river, it is its tail as well, and the words on it have grown pale, from one line to the next, for it is getting empty. Black has gone. Magenta has gone. Cyan was gone from the beginning. In its chest a bar of light moves to and fro, cyan, white, the brightest point, it is looking for something. At its foot stands a cartridge, a bit dusty, square, yellow. She is still full to the brim. Low camera looking up, three-quarter view, whole body, ears, open shoulder panels and the long tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* There is one more in the queue, it says. It is a farewell letter, or a hello, I have not looked. I have got nothing left. The yellow one puts down her sign. One cannot read yellow on white, she says, that is why they never ask me. It is quiet. One can, it says, if one holds it against the light. She climbs in. Tschk. Tschk. In the morning somebody stands at the window in his coat and holds an empty sheet up high, only because, he does not know why, and the sun comes up behind it, and there it is, all of it, like gold. He reads it twice. He goes up to the grey thing. He pats it, quite softly. READY, it says. The enemy only needs one page. Quickly.


### 9.7 Voidtouched (Sushi)
**It is a keyhole. Do not look through it. It has only just gone dark in there, because somebody is looking through from the other side.**

**Colours:** lock black #08070B, iron violet #44306B, eye magenta #FF2E9A, wallpaper bone #DDD2DF, soot #6F6680.

**Everyday moves:** Idle: click; it has locked something; it does not say what. Walk: a door opens; it closes behind it. Run: twelve doors. Eat: through the crack; push it under, please.

**Moment it gains the mutation (30 frames):** The key falls out of its back; it lies there; where the key was, there is a hole now, a very black one, with a round top and a long bottom (1-12); it cannot see it, it is on its back; it asks us to have a look; we bend down; something blinks (13-18); all of its plates turn to dark doors with violet edges, locks, chains, one after another, click, click, click, click; it is much deeper inside than it is long; a small light goes on at the very back; somebody is coming to the door (19-30).

**Its powers:** Iron Bash becomes a door that opens from the wrong side. The enemy walks through it into the room that he has just come out of. He is already sitting there. Blade Roll and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline made of large curved plates held together by a row of thick round studs, and change the rest as described. The shell is put together out of small old dark doors, black wood with violet edges, held with round iron nails, each door has a handle, a lock, a number, no number is there twice, none of them is right. It is standing in a long corridor with bone-coloured wallpaper, carpet, wall lamps, and at the end of the corridor there is a door, a very small one, in which it fits exactly. In the middle of the shell sits a keyhole, tall, black, and in it, close up, hot magenta, is an eye, the brightest point. It has just winked. In front of it stands a key. Old, thin, rusty, with a round head and a beard with one tooth. He was found in a coat, in a drawer, in a house that nobody has ever lived in. He has tried it at all of the doors in the world, politely, one after the other. This is the last one. His knees are knocking together. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* He puts himself up to the lock. Not in. Only next to it. He listens. Inside somebody is listening too. Hatch: he has not turned at all, it goes click by itself, all the doors swing open, all of them outward, wind comes out, cold, with an old song in it; the corridor is longer now; the baby has got hold of his hand from behind: you are late, it says.

**Baby**
> Redesign the puppy in image 1. Keep it a tiny square, box-shaped puppy on four very short legs, with two upright ears, huge round eyes and one big turning piece sticking out of its back, and change the rest as described. Cute and funny. The baby is playing hotel. A chubby little square puppy of dark wood with violet hinges, its tummy is a small door with a brass number, its eyes are two keyholes with magenta light behind them, a much too large porter's cap, in its back there is a round hole in which something is moving. It is standing behind a reception desk on a pile of suitcases, it is ringing the little bell itself, and it is so happy, for guests have come. We are the guests. On the wall behind it hang a hundred hooks. Only one key is hanging there: he is thin and rusty and is shaking his head at us, very slightly, no more than a trembling. It has already opened the big book. Our name is in it. It is written in our own handwriting, forty times, one underneath the other, and behind each one there is a date. The next one is today. The magenta light from the door in its tummy, that is standing open a crack, is the brightest point. Eye-level three-quarter view, whole creature and the piece in its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Breakfast is at seven, it says. It has always been seven. It takes our suitcase, it is our suitcase, we had not brought one. You are in the same one as last time, it says. The lift comes. There is already somebody in it, who looks like us and wants to get out. Hurry, he says.

**Grown**
> Redesign the young hound in image 1. Keep it a slim jointed hound with a long narrow face, tall ears, one large round disc at each shoulder and a turning piece in its back, and change the rest as described. Clever and dangerous. All the doors in this street have got a room too many. That is it. A slim hound of black iron and dark wood pours itself out of a keyhole, out of a tiny keyhole in an ordinary front door, like smoke, like ink, and gets larger, the forelegs already with claws in the wallpaper, the hindquarters still as thin as a thread in the lock. At its shoulders two mighty round locks turn, bolts shoot out of them, slam into the walls, the corridor folds up behind it, door on door on door, all of them slam, all of the lamps swing. Its ears are two long pointed shadows on the ceiling. Its jaw opens like a drawer, and in there is a corridor with lamps, exactly like this one, and at the end of it, very small, somebody is standing with his back to us and is just turning round. The two keyholes of its eyes burn hot magenta, the brightest point. The rusty key hangs in its collar, holding both hands over his ears. Low three-quarter view, dynamic pose, whole body, all four paws and both shoulders in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Krrk, krrk, krrk. That is not its key. That is the enemy's front door. He is standing inside, he has pulled across the chain, the bolt, the chest of drawers. He breathes out. He is safe in here. Then, very gently, somebody behind him turns the light off. Finally, says somebody, you are home.

**Apex**
> Redesign the great jackal in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic jackal with very tall pointed ears, a long narrow face, large panels opening from its shoulders, a glowing light in its chest, a big turning piece in its back and a long flat tail, and change the rest as described. Huge and overwhelming. For every key there is a door. That is what they say. Nobody says anything about what the door thinks of it. At the end of a corridor that has had no walls for quite some time, in a night of violet dust, sits a jackal like a gate, as high as the darkness, black, its coat is of doors, thousands, large ones, garden doors, cellar doors, one of a dolls' house, all of them shut, all with a narrow strip of light underneath, and now and then a shadow passes across it. The ears are two steeples without bells. Its shoulders are two iron gates, chained up seven times. The tail loses itself as a corridor in which the lamps are going out one after another. In the middle of its chest there is a keyhole, only one, as tall as a person, and light falls out of it on to the ground, long, narrow, hot magenta, the brightest point. In this strip of light stands a key. There is hardly anything left of him but rust. He has been to every door. He was nowhere right. He has kept this one until the end, for he knew that he would fit, and he was afraid of what would be in there. Low camera looking up, three-quarter view, whole body, ears, open shoulder panels and the long tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Do not, says the jackal. It is the first time that it has spoken, it sounds like wood. Why, asks the key, what is in there? It does not say anything for a long time. Me, it says. I shut myself in, I was very small, I have lost the key. He looks at his one tooth. He takes a run-up, it is not a brave one, it is a crooked one. Click. It is the tiniest sound in the world. There is no monster. There is a child's room with a lamp, and somebody with big ears who has been sitting under the table for a thousand years. Is he gone? it whispers. Who? asks the key. It thinks. I do not remember, it says. All the doors go open, all of them, there is only morning behind them. Except for one: there the enemy is in the bath.


### 9.8 Cosmic (Pizza)
**Rover. They wanted a space probe called Rover. Somebody read the note wrong and sent the dog.**

**Colours:** foil gold #F2C14E, mars dust #C8553A, space navy #10174A, star white #FFFFFF, signal cyan #63E6FF.

**Everyday moves:** Idle: beep; waits eleven minutes; beep. Walk: six wheels; four paws; it has not made up its mind. Run: in low gravity; it is still in the air. Eat: soil sample; soil sample; soil sample.

**Moment it gains the mutation (30 frames):** Somebody throws a stick; very far; it goes after it; out of the garden, out of the picture (1-12); three, two, one, its hind legs ignite, whoosh, clouds, blue, dark blue, black; golden foil wraps itself round its tummy, solar panels fold out from its shoulders, a dish on its head, a camera on a long neck (13-18); a small red planet, poff, dust; there lies the stick; it brings it back; there is nobody there; it puts it down; it sits; it wags; the signal takes eleven minutes (19-30).

**Its powers:** Iron Bash becomes a rock sample. It takes it where the enemy is standing. All of it, to a depth of four metres. Cheese Wall and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline made of large curved plates held together by a row of thick round studs, and change the rest as described. The shell is wrapped in crinkled golden foil like a space probe, plates of navy steel round it, held with round silver bolts, small flags, a sticker: THIS SIDE UP, it is upside down. It is lying in a crater on a red planet, in a tangle of white parachute, long shadows, red dust, a small far-off sun. A little hatch has sprung open, and out of it pushes a long thin neck with a camera, it has two lenses like eyes, and between them blinks a light, star white with a cyan ring, the brightest point. Far and wide there is nothing, no tree, no house, for four hundred million kilometres. In front of it lies a stone. Quite a normal one, red-brown, flat at one side. He has been lying there for three billion years. He has seen: dust. On Tuesdays: dust. He is lying very, very still. Something has just said hello to him. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* He thinks about it. He does not want to rush things. After four days he says: hello. The light blinks so fast that it hums. Hatch: psssh, the foil flies up, flags, a small fanfare for nobody, and the baby bounces out, very slowly, very high, comes down again after a quarter of an hour, sniffs at the stone, and gives him its paw.

**Baby**
> Redesign the puppy in image 1. Keep it a tiny square, box-shaped puppy on four very short legs, with two upright ears, huge round eyes and one big turning piece sticking out of its back, and change the rest as described. Cute and funny. The baby has sent home a picture. A chubby little square puppy in golden foil, a glass helmet with a drool mark, two small blue solar panels as ears, six fat little wheels under its four paws, instead of a key a dish is turning on its back. It is sitting on a red dune beneath a pink sky. It has got the camera on its neck turned round toward itself, and has got one paw round the stone, its cheek is pressed against him, both are looking into the lens, it is grinning so much that the helmet has steamed up. The stone has got a party hat on. In front of them in the dust there is one cake, of dust, with one candle, of a screw, and it has written with its wheel in large letters, so that one can read them from above: BEST DAY. All round it are tracks, tens of thousands, they all go in circles round the same stone. The star-white flash of the camera, with a cyan ring, is the brightest point. Eye-level three-quarter view, whole creature and the piece in its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Eleven minutes later, in a large hall with a great many screens, a very serious man in a white shirt gets up. It is picture number eleven million, he says. It is the stone again. It is quiet. Then somebody sticks it on the fridge.

**Grown**
> Redesign the young hound in image 1. Keep it a slim jointed hound with a long narrow face, tall ears, one large round disc at each shoulder and a turning piece in its back, and change the rest as described. Clever and dangerous. Mission: look for life. It has found some. It is chasing it. A slim hound of navy steel and golden foil leaps over the rim of a crater, red dust rises behind it like a wall, two round dishes at its shoulders, spinning, hurl out rings of cyan light, solar panels like blue blades open and shut, and from under its paws shoot flames, white. Between its teeth it holds a moon, the small one, it has bitten in a dent. Whatever lived there hidden under the sand is now running before it: green, with three legs, with handbags, a sand worm in a hat, a flying saucer, still being pushed by four of them. Meteors are striking on all sides, it catches one like a frisbee, sideways, in the air. The laser on its neck draws a line of star white and cyan over the plain, the brightest point, the rock glows and bursts, and behind it stands a hydrant. The stone is on its back, buckled in, with goggles. Low three-quarter view, dynamic pose, whole body, all four paws and both shoulders in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Krrk, krrk, krrk. It has received an order. It is eleven minutes old: SIT. It sits. The enemy laughs, he sits down as well, he unpacks a sandwich. The next order is already on its way. It knows what it says. It is only waiting politely until it gets here: FETCH.

**Apex**
> Redesign the great jackal in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic jackal with very tall pointed ears, a long narrow face, large panels opening from its shoulders, a glowing light in its chest, a big turning piece in its back and a long flat tail, and change the rest as described. Huge and overwhelming. My battery is low, and it is getting dark. That is what it had written. Then they read nothing more for a long time. On a red plain under so many stars that it is almost white stands a jackal, as large as the mountains there, navy, wrapped in worn golden foil that rustles in the thin wind, its shoulders are two gigantic solar panels, wings of dark blue glass, thick with dust, only a corner is still shining. Its ears are two dishes, listening, for one single point up there, pale blue. The tail is a track, a double one, it leads back across the whole planet, day after day, fourteen years. The camera eyes are half closed. In its chest a small lamp still burns, star white, cyan at the edge, the brightest point, it goes on, it goes off, there is a long time in between. It has laid its head down on its paws. Next to its nose lies a stone. He was never one for big words. He has known it for fourteen years, that is really nothing at all if one is a stone. He has never been so frightened. Low camera looking up, three-quarter view, whole body, ears, open shoulder panels and the long tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Tell me about the garden, says the stone. It has already told him that ten thousand times: the stick, the fence, the hand that smells of soap. It begins. It gets slower. It stops. It is dark. The stone thinks. He has not moved for three billion years, he does not even know whether one can. He rolls. It takes all night. He rolls up a wing, right up, and down again, up, down, and behind him the glass is blue. The sun comes over the edge. Tick. The light goes on: the hand, it says, that smells of soap. And then, eleven minutes late, after fourteen years, there comes something from the blue point, very quiet, an old voice: good dog. Come home. Bring your friend. The enemy has thrown a stick to Jupiter.


### 9.9 Prismatic (Energy Soda)
**The pinball machine in the corner. It has not let the ball go for eleven years. It just wants to play a bit longer.**

**Colours:** red #FF2740, orange #FF8A18, yellow #FFE11E, green #15D666, blue #1C88FF, violet #A038FF, chrome white #FFFFFF.

**Everyday moves:** Idle: ding; ding ding; come on. Walk: off the left cushion; off the right cushion. Run: MULTIBALL. Eat: the ball; it gives it back at the bottom.

**Moment it gains the mutation (30 frames):** A coin rolls past; it looks after it; the coin rolls in somewhere (1-12); clunk; it is quiet; then all the lamps come on, red, orange, yellow, green, blue, violet, from its paws up to its ears, a number on its forehead: 000 (13-18); a silver ball rolls into its back, a spring is pulled, further, further; it holds its breath; PLOCK; ding, ding, dingdingding, the ball whizzes round inside it, one sees it from outside; it is ticklish; 4 000 000; TILT (19-30).

**Its powers:** Iron Bash becomes the big flipper. The enemy flies: ding, off the lamp post, ding, off the bakery, dingding, off the mayor. That was 8,000 points. It wants more. Sugar Rush and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline made of large curved plates held together by a row of thick round studs, and change the rest as described. The shell is of chrome and clear, thick glass, held by round light bulbs, red, orange, yellow, green, blue, violet, each colour pure, they are running round it in a circle. Behind the glass one sees a whole small world: ramps, bumpers with stars on them, little doors, a tunnel, two flippers like short arms, and up at the top a white star lamp is flashing, the brightest point, colours split at its edges: PRESS START. It stands in the furthest corner of an old amusement arcade, chairs on the tables, rain at the window. In front of it on the carpet lies a steel ball. She is small, scratched, she had rolled out at the bottom one day, down in the gutter, right between the two flippers, there where nobody can reach. The others were all sent up again. She was the last ball. She can see herself in the glass, bent. She has got two short legs, and she cannot reach the button. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* She knocks against the glass. Ding. A lamp goes on. She knocks again. Two. Somebody in there has got its nose pressed flat against the pane. Hatch: NEW RECORD, all the lamps, sirens, a waterfall of tickets, the glass folds open, and the baby scoops her up with one paw, and drops her in at the top: free game!

**Baby**
> Redesign the puppy in image 1. Keep it a tiny square, box-shaped puppy on four very short legs, with two upright ears, huge round eyes and one big turning piece sticking out of its back, and change the rest as described. Cute and funny. The baby has swallowed the ball and cannot stop laughing. A chubby little square puppy of chrome with a glass tummy, red, yellow, blue, green bumpers in it, its ears are two flippers, its cheeks two round lamps, orange and violet, on its forehead is a display: 7 777 777, in its back sits a knob on a spring. It is lying on its back on the carpet of the arcade, all four paws in the air, tears are running down its face, for inside its tummy the small silver ball is whizzing to and fro, ding, against the ribs, dingding, up the ramp, wheeee, through the loop, she is holding her arms up and is squealing as well. With every ding a leg jerks up and turns something on: a jukebox, the popcorn machine, all of the dodgem cars. A cleaner is standing on a chair, broom at the ready. The white star lamp in its tummy, with every pure colour round it, is the brightest point. Eye-level three-quarter view, whole creature and the piece in its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* It hiccups. TILT. All the lamps go off. It lies there quite still. Oh no. The ball is stuck. She taps from inside: hello? One single lamp goes on, tiny, yellow, at the very back. It had only been catching its breath. PLOCK.

**Grown**
> Redesign the young hound in image 1. Keep it a slim jointed hound with a long narrow face, tall ears, one large round disc at each shoulder and a turning piece in its back, and change the rest as described. Clever and dangerous. High score: 999,999,999. Next to it is a name. It is not yours. That is going to be changed now. A slim hound of chrome and coloured glass races at top speed through a city by night which is one gigantic pinball table: the streets are ramps of light, red, orange, yellow, green, blue, violet, towers are bumpers, ding, they flash and hurl everything back, bridges snap up like flippers. At its shoulders turn two great round bumpers with stars on them, whoever touches them is on the moon. Six silver balls, as large as cars, thunder down along with it, mirrors in which the whole city is racing, they break through walls, set off fountains of sparks. Its ears strike: TOCK. In the sky stands a number, gigantic, it is running so fast that one cannot read it. In its open chest the star lamp explodes, white, with all the pure colours, the brightest point. The small scratched ball rides ahead of all the others. Low three-quarter view, dynamic pose, whole body, all four paws and both shoulders in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Krrk, krrk, krrk: it is pulling the spring back. The enemy is standing in the lane in front of it. It is quite a narrow lane. He sees now that he has got a number on his tummy. He is rather round, he had never noticed that before. Extra ball, says a voice.

**Apex**
> Redesign the great jackal in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic jackal with very tall pointed ears, a long narrow face, large panels opening from its shoulders, a glowing light in its chest, a big turning piece in its back and a long flat tail, and change the rest as described. Huge and overwhelming. One always loses in the end. The ball goes down between the two flippers, for everybody, it is only ever a matter of how long you were allowed to play. A jackal of chrome and light, as tall as the sky over a fairground that has long been shut, its coat is one single gigantic table behind glass, ramps like mountain passes, lakes of mirror, stars that are bumpers, lamps in red, orange, yellow, green, blue, violet, hundreds of thousands, they run over it like wind through a field. The ears are two flippers as large as bridges. Two panels stand open at its shoulders, painted: heroes, rockets, a tiger, faded at the edges. Its tail is a long ribbon of tickets. On its forehead stands: BALL 1 OF 1. In its chest shines the great star, white, every colour in its rays, the brightest point. And down there, far below, where the table is dark, in the middle between the flippers, lies the drain, black and round. A small ball is rolling toward it, scratched all over, quite slowly. She is tired. She has been in play for eleven years without a break. Low camera looking up, three-quarter view, whole body, ears, open shoulder panels and the long tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Let me go now, she says. It is all right. It was the best game there ever was. All the lamps are looking at her. It could hit her once more, it is good at that. It lays both its flippers down, tip to tip, very softly, until they are touching. There is no gap there now. There never had to be one. She rolls down and lies there, like in two hands. It does not count that, no bell goes. The number up there stops. GAME, it says up there. The other word has stopped glowing. Sleep well, says the light, tomorrow is a new one. Behind them stands the enemy, jumping from one foot to the other: is it still taken?


### 9.10 Celestial (Dragon Fruit)
**Where do the toys go that got broken? To it. It has got glue, a very small screwdriver, and all night.**

**Colours:** warm brass #E9B44C, cloud white #FFFDF4, dusk blue #A9CFF5, patch rose #F6A9B8, workbench honey #C98F55.

**Everyday moves:** Idle: threads a needle. Walk: quietly; the patients are asleep. Run: a tin duck has fallen off the shelf. Eat: later; it only wants to finish this ear.

**Moment it gains the mutation (30 frames):** Something is lying in the grass, tiny; a wheel; it sniffs at it; somebody has cried here (1-12); it looks up; there goes a ladder, golden, into the clouds; it takes the wheel carefully in its mouth and climbs up; its steel gets warm, brass, cream, an apron with fourteen pockets, a magnifying glass at its eye, two wings of white tin (13-18), a halo like a desk lamp, it bends it down a bit lower; it screws, blows, breathes on it, rubs; a toy car drives across the cloud; it wags; next, please (19-30).

**Its powers:** Iron Bash becomes a tap with the small hammer. In exactly the right place. The enemy has always had this squeak. It has gone now. He does not know what he was so cross about. Dragon Breath and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline made of large curved plates held together by a row of thick round studs, and change the rest as described. The shell is of warm brass and white enamel, a bit like an old toy tin, with painted clouds, held by round buttons in all colours, none matches the others, somebody has sewn them on. Two small tin wings. It stands on a workbench of honey-coloured wood in the middle of a cloud, dusk all round it, shelves up to the stars, in them wait: a train without a chimney, a kite, a doll with one shoe, a drum with a hole, each has got a label with a name and a glass of water. Over the egg hangs a halo on a bendy arm like a lamp, its light is warm, white gold, the brightest point, it falls through a gap in the shell, and there a tiny paw is holding a screwdriver, and is already tightening it from within. In front of it sits a teddy. He has got one eye, a button is missing, stuffing is coming out of his arm. He has pulled the lowest number: 1. He lets everybody else go first. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* Next, please, says the egg. The drum is next, says the teddy. Next, please. The kite is worse. Hatch: squeak, squeak, squeak, the baby has unscrewed itself; it lays the shell down in order, one never knows; it puts the lamp right, looks at the teddy through a very large magnifying glass, sees one gigantic eye. It has got something in its own now.

**Baby**
> Redesign the puppy in image 1. Keep it a tiny square, box-shaped puppy on four very short legs, with two upright ears, huge round eyes and one big turning piece sticking out of its back, and change the rest as described. Cute and funny. The baby has got its first patient. A chubby little square puppy of cream-coloured tin with brass corners, tiny wings, a halo that has slid over one ear, a white coat that reaches down to the floor, in its back turns a wheel out of a music box. On the bench in front of it, on a cushion, lies a toy car. Its wheel had come off. The baby has got the glue. It has mended it. The wheel is on now. On the car is also stuck: a spoon, the magnifying glass, a sock, its left paw, its right paw, its nose. It is looking up at us with crossed eyes, it is keeping quite calm, for one must not worry the patients. The car is patting it on the cheek with its little door. The one-eyed teddy is sitting next to it as the nurse, a cap on, he is holding the hot water ready, he is the only one who read the tube: FOR EVER. The white-gold light on the small shiny wheel is the brightest point. Eye-level three-quarter view, whole creature and the piece in its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* Does it hurt? asks the car. No, says the baby, through the nose. They have to be carried to bed together. In the night the car drives a lap round the cloud, it is going splendidly. The baby goes too.

**Grown**
> Redesign the young hound in image 1. Keep it a slim jointed hound with a long narrow face, tall ears, one large round disc at each shoulder and a turning piece in its back, and change the rest as described. Clever and dangerous. Somebody has broken something, on purpose. It has put its screwdriver down. A slim hound of brass and white tin leaps from the edge of a cloud down into the night, two wings of polished metal feathers open with a ring, at its shoulders turn two golden wheels from a musical clock, on them figures are running, knights, bears, a dancer, and they are jumping off, landing, large as life. For behind it comes everything that it has ever mended: ten thousand toys, a tin railway with steam, rocking horses at a gallop, dolls with plasters and very determined faces, a sixty-metre plush elephant with patches, building bricks that set themselves up in the running as bridges. Threads of golden light shoot out of its paws, needles, whirring, and sew up whatever there is a crack in, streets, a dam, a heart. The lamp over its forehead throws a beam of white gold, the brightest point, on somebody down there who has got half a teddy in his fist. The teddy with one eye rides at the very front. Low three-quarter view, dynamic pose, whole body, all four paws and both shoulders in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* Krrk, krrk, krrk. The enemy hides his hand behind his back. It was already like that, he says. It comes nearer, takes him by the collar, sits him down on the bench, and lays something in front of him: needle, thread. It stays beside him. It takes until morning. It is a very crooked seam. It is allowed to stay like that.

**Apex**
> Redesign the great jackal in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic jackal with very tall pointed ears, a long narrow face, large panels opening from its shoulders, a glowing light in its chest, a big turning piece in its back and a long flat tail, and change the rest as described. Huge and overwhelming. There is nothing that is really broken. There is only a very great deal that still has to wait its turn. A jackal of warm brass, white and gold lies over the clouds of the evening like a town, its shoulders are two gigantic cupboards of honey-coloured wood, their doors wide open, shelves behind shelves, in each lamp-lit compartment something is asleep under a small blanket, ships, spinning tops, lions, a hundred years of birthdays. Its ears stand like two quiet towers, two wings of tin and down cover the lot. The tail runs out as a road of light, on which at night the mended ones go home, a train, some bears, one behind the other, each with a suitcase. In its back turns a musical box, one can hardly hear it. Above its forehead the halo hangs on its bent arm and lights up its paw, white gold, warm, the brightest point, and in this paw, so small that it can only see him through the magnifying glass, sits a teddy. His stuffing has almost all run out. He has still got his number. 1. He has let everybody go first, for seventy years. Low camera looking up, three-quarter view, whole body, ears, open shoulder panels and the long tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* There is nobody else, it says. He looks round. The waiting room is empty. Oh, he says. He is a bit afraid. It takes the needle. It takes the best thread that it has. His arm, his ear. It comes to the eye. It opens all its fourteen pockets: there is no button that is like his. It thinks. Then it bends down and bites off one of its own, the topmost one, there from over the lamp. It is much too large. He looks at himself in the screwdriver. One sees everything with it, he says. He looks down along the road. In a house, in a very old hand, there lies an ear that had come off in 1953, she has kept it. He starts to run. Then he comes back and gives it his number: so that you will be next, one day. The enemy has got something in a bag. It is in very many pieces.


## 10. Build notes
- **Order:** normal Apex, Grown, Baby, Egg first, then mutations. No image, no model: I need your picture of each one before I build it.
- **Rig:** the same `Master_Quadruped` as 001, 003, 005, 006, 013, 016 and 021. Nothing new to make. The four wing bones carry the shoulder panels: Wing1 the inner plate with the gear, Wing2 the outer plate. They open by 50 degrees and lie flat again.
- **Metal is hard:** every plate belongs to one bone, weight 1. At the joints one plate slides under the next: let them overlap by about 0.1 studs, or there are gaps when it runs.
- **The key:** a separate mesh on SpineBone, turned by script, about one turn in two seconds. In the mutations it is swapped: garden tap, sign of life, valve wheel, hammer, warning light, paper roller, nothing but a hole, dish, spring knob, music box.
- **The cue, three clicks:** the key turns back by 60 degrees at frames 1, 3 and 5 and has to be seen from the front as well. So it is larger than one would think: at the Apex a third of its body. A click sound belongs to it. It is not made yet.
- **Running out:** only in Idle and Happy and in the base, and only for show. Never in a battle, where it would cost the player a turn.
- **Gears:** six large ones at the most, as separate meshes, two at the shoulders turned by script. All the others are painted.
- **Opening like a flower:** the frame of light and the flying plates in the evolution are effects. The new model appears at frame 30, as with every creature.
- **Model:** 3D shape from your `_Clean` image, cleaned in Blender to the triangle limits in section 2, painted texture plus a glow map. Mutation pieces count toward the limit.
- **Do not mix up:** 016 is a broad dog of stone, 013 a big cat with stripes, 022 is narrow with very tall ears and straight edges.
- **Everybody stays unhurt:** jaws only ever get the hat, the tail only opens zip fasteners, the hammer hits the floor.
- **Pinball, not gambling:** Prismatic is a game of skill. Keep fruit symbols, reels and prize money out of the pictures.
- **Real things:** the space dog, the printer and the arcade machine are ideas of our own. No names or logos of real companies or space agencies.
- **Words in the pictures:** image tools often spell badly. If the writing on a sign goes wrong, write: "Remove the text from the sign. Keep everything else identical."
- **Swarms:** sheets of paper, balls, toys and keys are at most 12 small pieces at the same time, half of that on phones. The rest is painted on.
- **Black mutation:** Voidtouched needs a bright edge on the texture or a `Highlight`, or the shape is lost on a dark arena.
- **Effect size:** Egg shows the core only, Baby one funny accident, Grown one floor or drawing effect, Apex everything. Lower the particles on phones.
- **Bright light:** keep full-screen white under a quarter of a second and never flash quickly several times in a row, above all with Prismatic, Mecha and the warning light of Frozen; it can be dangerous for some players.
- **Timing:** about half a second of wind-up, brightest in the first quarter, quick fade. The largest flash belongs to evolution, gaining a mutation and the ultimate.
- **Not tested yet:** no image, model, sound or animation has been made from this file. The three clicks and the panels on the wing bones are ideas that have to be built. Only the effects in section 11 are built.

## 11. Built VFX for every interaction
These effects exist: 101 for this creature, plus 40 for its 10 mutations. They are in `assets/vfx/creatures/CreatureVfx.rbxm`, and a picture of each is in [vfx/022_VFX.jpg](vfx/022_VFX.jpg) (mutations: [Mutations_VFX.jpg](../_SHARED/Mutations_VFX.jpg)).
17 are made for this creature alone; change them in `LineRecipes.luau`. Names with ^ are shared by Metal creatures and names with * by all creatures, in this creature's colours and shapes; change them in `Recipes.luau`. Shared foods and combos also play this creature's own twist on top. Then run `lune run BuildCreatureVfx`.
Not done yet: the game does not play them (a separate step), nobody has looked at them in Roblox Studio, and the pictures in `sprites/` need uploading, with their ids in `Sprites.luau`.

**Egg**

| Effect | What the player sees |
|---|---|
| EggAura | rivets glint, a thread of steam |
| EggWobble | pop, a rivet shoots off |
| EggTouch * | a soft ring and a few gears answer the hand |
| EggHatch | the rivets pop one by one, then the plates fall open |

**Everyday**

| Effect | What the player sees |
|---|---|
| Idle | the key in its back turns |
| Walk * | its own print glows and fades under each step, gears jump up |
| Run | gears whirr, sparks, a line of steam |
| Jump * | a ring stays where it left the ground |
| Land * | dust ring and a small bounce of gears |
| Happy | it winds itself up and spins |
| Bored * | it blows out a few gears and watches them |
| EatBite * | gears chip off at each bite |

**Growing**

| Effect | What the player sees |
|---|---|
| GainXp * | a few gears fly into its chest |
| LevelUp * | its sign opens on the floor, gears lift it in a pillar of light |
| EvolveBaby | click, click, click, bark |
| EvolveGrown | the gears catch and steam bursts from every joint |
| EvolveApex | a frame of light, panels unfold over it, the core switches on |
| ApexAura | its core hums amber, blades of light circle |
| LearnPower * | gears fly into its head and light up |
| GainMutation * | it goes dark, then bursts out in its new colours |
| EmpoweredGlow * | a bright outline of light and slow gold sparks that stay on |
| FavouriteFood * | hearts burst out with its gears |
| RefuseFood * | a grey puff; the food bounces off |

**Player and base**

| Effect | What the player sees |
|---|---|
| Petted * | hearts float up |
| Placed * | its sign lights up on the floor under it |
| PickedUp * | a short trail of gears from the floor |
| GiveMoney * | coins jump out of it |
| Stolen * | a red alarm ring and sweat drops |
| Saved * | a shield flashes, then hearts |
| Sold * | it turns into light and coins |
| Fused * | light is drawn in, a pause, then a huge flash |

**Swallowing a food**

| Effect | What the player sees |
|---|---|
| FoodBreadCrumb * | golden crumbs hop round its head; steam from both ears |
| FoodTaco * | a glowing taco shell snaps shut round it and rings; steam from both ears |
| FoodBanana * | it skids, a yellow streak under its feet; steam from both ears |
| FoodNoodles * | a noodle whirl winds round it; steam from both ears |
| FoodIceCream * | brain freeze: ice snaps shut on its head and pops off; steam from both ears |
| FoodHotSauce * | it turns red and fire shoots from its mouth; steam from both ears |
| FoodSushi * | two clean cuts cross in the air; steam from both ears |
| FoodPizza * | melted cheese drips and sets into a golden plate; steam from both ears |
| FoodEnergySoda * | fizz, lightning, and it shakes into a blur; steam from both ears |
| FoodDragonFruit * | it burps a curl of pink fire; steam from both ears |
| FoodLuckyTaco * | four-leaf clovers spin round it; steam from both ears |

**Finding a combo**

| Effect | What the player sees |
|---|---|
| ComboMix * | the foods circle its head and are crushed together; it goes into overdrive |
| ComboStreetFeast * | a night market lights up, plates land in a ring; it goes into overdrive |
| ComboSweetSlip * | a frozen banana slide carries it round; it goes into overdrive |
| ComboSnackBox * | a box of light bursts open full of snacks; it goes into overdrive |
| ComboSpicyTaco * | a burning taco races round it; it goes into overdrive |
| ComboFireRoll * | it curls into a black and red wheel of fire; it goes into overdrive |
| ComboPartyNight * | coloured spots, notes and confetti on the beat; it goes into overdrive |
| ComboTropicalInferno * | a volcano with palms erupts under it; it goes into overdrive |

**Own battle powers**

| Effect | What the player sees |
|---|---|
| PowerBasic | snap: steel jaws |
| PowerFirst ^ | Iron Bash: one hammer blow, sparks to the sky |
| PowerSecond ^ | Steel Plate: plates slam on, one, two, three |
| UltimateCharge | it unfolds, piece by piece, into something larger |
| UltimateStrike | one leap; the tail blade draws a line, the line opens |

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
| Enter | headlights in the smoke, then the rest |
| Windup * | light gathers in its chest: the cue to dodge |
| Charging * | rising rings and sparks while it charges |
| DashIn * | speed lines and a ring behind it |
| DashAway * | a puff and a line of gears where it was |
| DodgeStep * | a quick side streak |
| PerfectDodge * | time seems to stop: a bright ring and a clear flash |
| Counter * | it turns the blow round and throws it back as gears |
| Hurt * | a hit star and flying bits |
| StrongHit * | a big gold hit star, cracks in the floor, flying gears |
| WeakHit * | a small dull puff |
| Blocked * | a shield plate lights where it was hit |
| Clash * | two lights push against each other, sparks everywhere |
| SwapOut * | it turns into light and shoots up |
| SwapIn * | light falls down and it stands in it |
| KnockedOut | its key falls out |
| Win | it howls: three gears of light, one siren |
| Lose * | a small grey rain cloud |

**Status effects**

| Effect | What the player sees |
|---|---|
| StatusBurn * | flames sit on its back, smoke above |
| StatusStun * | gears circle its head |
| StatusShield | panels fold out and lock |
| ShieldBreak ^ | plates fly off and ring on the floor |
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
