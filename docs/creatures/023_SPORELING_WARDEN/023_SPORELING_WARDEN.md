# 023 Sporeling Warden: complete creature file

Rare, Nature. A mushroom knight who guards the forest. It is the most polite creature in the world. It lifts its hat before it hits you.
Egg: Toadcap. Baby: Capling. Grown: Mycoguard. Apex: Sporeling Warden.
There is no reference picture of this one in the project folder; the looks here come from docs/DESIGN_BOOK.md. If you have a picture and it differs, the picture wins.

**Contents:** 1 Skeleton, 2 Stages, 3 Everyday animations, 4 Evolution, 5 Powers, 6 Food, combos and status effects, 7 How to make the images, 8 Normal look, 9 Its 10 mutations at all 4 stages, 10 Build notes, 11 Built VFX. The names of all its pictures, models and clips are in [RESOURCES.md](RESOURCES.md).

## 1. Skeleton
**Creature: `Master_Biped`, the same locked 22 bones as 004, 007, 008, 011 and 019. No new bones.** It has no wings, so the four wing bones move its cloak of moss.

```
RootBone                 whole body: bows, hops, sprouts
└ HipBone                round bottom of the stem, waddle
  ├ SpineBone            chest, green glow, breastplate of bark
  │ ├ HeadBone           face and the big cap
  │ │ └ JawBone          mouth
  │ ├ LeftArm     └ LeftForearm   └ LeftHand      leaf shield; lifts the hat
  │ ├ RightArm    └ RightForearm  └ RightHand     vine staff
  │ ├ LeftWing1   └ LeftWing2                     left half of the moss cloak: top, hem
  │ └ RightWing1  └ RightWing2                    right half of the moss cloak: top, hem
  ├ TailBone                                      little tuft of roots
  ├ LeftLeg       └ LeftShin      └ LeftFoot
  └ RightLeg      └ RightShin     └ RightFoot
```

| Stage | Bones it really uses |
|---|---|
| Baby | all except the wing bones; it has no cloak yet, and its shins hardly move, they are too short |
| Grown | all 22; the cloak reaches down to its hips |
| Apex | all 22; the cloak reaches down to the ground |

**What is under the hat, its signature joke:** it greets everybody by lifting its cap, and each time there is something else underneath: a sandwich, a sleeping cat, a second smaller hat, a brass band, a family of mice who were just having supper. It says excuse me and puts the cap back down. It does not know how they get in either. The Baby has one thing under there, the Grown has a whole picnic, the Apex has a village.
**After you, its signature cue:** before each attack it lifts its hat to the foe and bows. That takes half a second. That is the player's cue to dodge: when the hat goes up, get out of the way. It would find it very rude to hit somebody without saying hello.
**Nobody gets wet:** if it rains, everybody small comes and stands under its cap. It then does not move, even if its foot has gone to sleep. That is what the word Warden means.
**Egg: `Master_Egg`:** RootBone (moss, floor) and ShellBone (shell). The cap on the egg is a separate mesh, so that it can be lifted.
**Attachments:** GroundAttachment, ChestAttachment (green glow and aura), MouthAttachment, LeftHandAttachment (shield) and RightHandAttachment (staff). The egg has Ground and Chest only.
**Mutation parts never add bones.** Caps, hats and masks follow HeadBone, breastplates and collars SpineBone, cloaks the four wing bones, shields and tools the two Hand bones, shoes the Foot bones. Things that hide under the hat are separate small meshes on HeadBone.

## 2. Stages
| Stage | Model | Levels | Height | Shape | Character | Triangles |
|---|---|---|---|---|---|---|
| 1 Egg, Toadcap | Egg | before hatching | 3 | cream egg on moss with a red spotted mushroom cap pulled down on it | the cap tips when one says good morning | under 1,500 |
| 2 Baby, Capling | Stage1 | 1-4 | 2 | tiny mushroom with arms and feet, the cap is twice as wide as the rest | greets everything, also doors | under 4,500 |
| 3 Grown, Mycoguard | Stage2 | 5-8 | 4 | slim mushroom knight, breastplate of bark, a big round leaf as a shield, a wooden staff | very correct, very fast | under 4,500 |
| 4 Apex, Sporeling Warden | Stage3 | 9-10 | 6.5 | tall old guardian, three wide caps one above another like a pagoda, cloak of moss, staff of twisted vines | calm as a forest, room for everybody | up to about 10,000 |

Heights are in studs and are my suggestion.
**Normal colours:** cap red #E0583E, stem cream #FFE3B8, spore green #7FD14F, bark brown #6E4A31, moss #46702F.
**Rare rule kept:** as with 003, 004, 005, 021 and 022, decorated armour, here bark, leaf and vine, and only a few glow spots: the gills under the cap, the chest and, on the Apex, the tip of the staff. The wild effects belong to the mutations.

## 3. Everyday animations (30 frames per second)
The body stands upright and correct, the cap follows 4 frames late and wobbles.

| Clip | Frames | Bones that carry it | Baby | Grown | Apex | Effect |
|---|---|---|---|---|---|---|
| Idle | 60 loop | cap breathes, hands folded | lifts its hat to a stone; waits for the answer | stands to attention; something under its hat is snoring | leans on its staff; a bird builds a nest; it holds still | a spore floats up and blinks |
| Walk | 30 loop | short upright steps | walks behind its hat, which is a bit too fast | in step, the shield on its arm | slow, the cloak wipes out its own tracks | its own print glows and fades, mushrooms jump up |
| Run | 20 loop | cap flat back | holds on to the hat with both hands, sees nothing | leans forward, the hat is the front | glides; its feet cannot be seen, that is the secret | mushrooms pop up in its footprints |
| Happy | 45 loop | Root bows, spins on the cap | hat in the air, catches it with its bottom | headstand on the cap, spins | bows to everybody one by one; it takes time | it tips its hat, a ring of toadstools |
| Eat | 50 | hands 1-12, Jaw 13-38, swallow 39-50 | ties on a leaf as a napkin | knife and fork, little finger out | gives half of it to whoever is under the hat | the food's own effect at frame 39 |
| Egg idle | 40 loop | ShellBone breathes | | | | spores glow under the cap |
| Egg wobble | 24 | ShellBone, cap | | | | the cap tips and puffs |
| Egg hatch | 30, `TriggerVFX` at 18 | ShellBone, cap | | | | the cap lifts off on a cloud of spores |

**Battle clips (24 frames each):** in each of them it lifts its hat in frames 1 to 6 and bows.

| Clip | Motion | Marker |
|---|---|---|
| Ability_Free | hat, bow 1-6; it does not come up again, it goes on with its head first: boing 7-10; it straightens the foe's collar 11-24 | `TriggerVFX` at 7 |
| Ability_Melee | hat 1-6, the staff cracks to the left 7, to the right 11, two green lashes cross; it winds the vine up neatly 14-24 | at 7 |
| Ability_Ranged | hat 1-6; somebody under the hat is already holding the thing ready 7-9; it throws 10; under the hat they clap 14-24 | at 10 |
| Ability_AoE | hat 1-6, rams the staff into the ground 8, a ring of green runs out 9-16, everything that it touches sprouts 17-24 | at 8 |

## 4. Evolution
| Change | Animation | Effect |
|---|---|---|
| Egg to Baby (60 frames) | the cap rises a little, two eyes, down again 1-14; it rises a little further, looks to the left, to the right 15-29; swap at 30: the cap takes a bow, and for the first time there is somebody under it 31-44; it lifts its hat to us, to the back row, to the lamp, to its own egg 45-60 | it tips its hat to the whole arena |
| Baby to Grown (75) | it is raining, it stands there, under its hat are two beetles, a mouse, a frog; there is no more room; a tiny ant is standing outside in the wet 1-24; it breathes in 25-29; swap at 30: the cap grows, shoots up like an umbrella, the ant is in 31-44; a round leaf falls from above, it catches it: shield; slams it down, clang 45-60; it salutes, the ant does so too 61-75 | a leaf shield slams down, spores ring out |
| Grown to Apex (90) | it kneels down on one knee, lays its staff on the ground, its head bent 1-29; swap at 30, in green light: moss flows down its back, a second cap grows above the first one, a third above that 31-52; round it a ring of forest shoots up, trees, higher than the arena 53-66; it gets up slowly 67-76; and the trees bend, all of them, and bow to it; it is embarrassed; it lifts its hat, all three 77-90 | a ring of forest shoots up, and bows to its warden |

A mutation keeps these moves and swaps in its own material, colours and gain effect.

## 5. Powers
| Power | Stats | Clip | What happens |
|---|---|---|---|
| Bonk (basic) | 30, no cooldown | Ability_Free | a bonk with the cap: boing; both of them say sorry |
| Leaf Whip (element 1) | 100, 8 s | Ability_Melee | green lashes cut from both sides; afterwards the foe has got a very neat bow on (`Blitz_Slash`) |
| Regrow (element 2, level 5) | heal, 15 s | Ability_AoE | a garden opens under it and life flows back; it waters it, one, two (`Aegis_Halo`) |
| Food and combo powers | from the food | Free, Melee, Ranged or AoE | use its colours #E0583E and #7FD14F, or its mutation's |
| Ultimate move | clip only, no power uses it yet | Ability_Ultimate 36f | it lifts its hat and knocks on the ground with its staff, three times 1-14; threads of light run under the arena 15-20; it is quiet; the foe looks at his feet; a tiny mushroom, how sweet 21-24; it is not tiny; straight up, gigantic, with him on it 25-30; he can see his house from up there 31-36 |

Strong against Water and Earth. Weak to Fire and Ice. A Rainstorm helps it, a Heatwave hurts it.

## 6. Food, combos and status effects
It is Rare, so it eats the ten Common and Rare foods. **Legendary food is locked for it (your decision, 2026-12-29)**, and with it Genesis, Supernova, Eclipse, Nebula, Singularity and the combos Cosmic Diner, Starfall and Big Bang.

**What it does with each food. The effect fires on the swallow, frame 39 of Eat.** The built effect is the shared food effect, with tiny mushrooms that pop up to beg; the last column also says who is sitting under its hat afterwards.

| # | Food | Power | Eating animation | Swallow, body and who is under the hat |
|---|---|---|---|---|
| 1 | Bread Crumb | Crumb Toss | cuts it into four, offers them round | golden crumbs hop round its head; under the hat: nine sparrows, with napkins |
| 2 | Taco | Shell Up | holds it like a book, reads it first | a glowing taco shell snaps shut round it and rings; under the hat: a smaller taco with a hat |
| 3 | Banana | Slip Kick | shakes its hand | skids in a deep bow through the whole arena; under the hat: a monkey who does not say anything |
| 4 | Noodles | Slurp | without any noise; it is so hard | a noodle whirl winds round it; one flicks against the hat, plick; under the hat: chopsticks, crossed politely |
| 5 | Ice Cream | Frost Jab | holds its hat over it so that it does not melt | the cap freezes, icicles all round like a lamp fringe; under the hat: a penguin, relieved |
| 6 | Hot Sauce | Pepper Burst | says that it is delicious; it is crying | the hat shoots up on a jet of fire, comes down again smoking; under the hat: a fire brigade |
| 7 | Sushi | Blade Roll | bows to it; the sushi bows back; that takes a while | two clean cuts cross in the air; under the hat: a very small chef |
| 8 | Pizza | Cheese Wall | takes the smallest piece; everybody takes the smallest piece; one is left | cheese drips and sets into a golden plate; under the hat: the last piece |
| 9 | Energy Soda | Sugar Rush | with a straw | lifts its hat forty times a second, it hums; under the hat: a brass band, much too fast |
| 10 | Dragon Fruit | Dragon Breath | knocks on it first | burps a curl of pink fire, goes as red as its cap; under the hat: a small dragon with a napkin over its eyes |

Lucky Taco (from the pack, no power): it lifts its hat, and under it is itself. Both of them say: after you.

**Combo unlock (45 frames): the foods circle its head 1-14, it lifts the hat, and in they go, hop, hop, hat down at 15; the hat bulges to the left, to the right, one hears cutlery, somebody is laughing 16-30; it knocks on it 31-33; the hat flies up and the effect comes out, a fairy ring dances 34-45.**

| Combo | Foods | What it does | Effect |
|---|---|---|---|
| Street Feast | Taco, Noodles | its cap is the roof of the stall | a night market lights up, plates land in a ring |
| Sweet Slip | Banana, Ice Cream | lets everybody else go first; there are a lot of them | a frozen banana slide carries it round |
| Snack Box | Bread Crumb, Taco, Banana | everything has got its place; it is standing in the wrong one | a box of light bursts open full of snacks |
| Spicy Taco | Taco, Hot Sauce | holds up a sign: SLOWLY, PLEASE | a burning taco races round it |
| Fire Roll | Hot Sauce, Sushi | jumps through it, hat in its hand | a black and red wheel of fire |
| Party Night | Pizza, Energy Soda | asks each one in turn for a dance | coloured spots, notes and confetti on the beat |
| Tropical Inferno | Banana, Dragon Fruit | has a paper umbrella on its cap | a volcano with palms erupts under it |

**Status effects (animation of the body, then the effect):**

| Status | Body | Effect |
|---|---|---|
| Burn | smells of dinner; is ashamed of it | flames on its back, smoke above |
| Stun | the hat sits back to front, it greets in the wrong direction | mushrooms circle its head |
| Shield | leaf in front, hat down, one eye peeps | a leaf shield and a ring of toadstools |
| Heal | somebody passes it a cup of tea from under the hat | plus signs rise in a ring of light |
| Boost | the spots on the cap light up one after another | arrows climb round it and its core burns |
| Cleanse | brushes its shoulders, straightens its hat, there | a clean ring sweeps out and the flames go out |

## 7. How to make the images
Every prompt is complete: paste one, get one image. Save each picture in `images/` with the name in [RESOURCES.md](RESOURCES.md), for example `023_Stage3_Frozen.png`.
1. **Normal look first (section 8).** These prompts need no reference picture. Start with the Apex, choose the one you love, then attach it as image 1 for the Grown, Baby and Egg and add: "The same creature family as image 1."
2. Fix one thing per message, for example: "Make the lowest cap twice as wide. Keep everything else identical."
3. **A creature, not a person in a hat.** If it looks too human, write: "Make it a mushroom creature: the head and the cap are one piece, the face sits on a thick cream-coloured stem, short legs, three thick fingers. Keep everything else identical."
4. **Then the mutations (section 9).** Attach your finished normal picture of the same stage as image 1. This keeps it the same creature in all ten.
5. When you love one, paste this in the same chat to get the picture I build from. Its name ends in `_Clean`:

> Show exactly this creature again as a model sheet for a 3D artist: seen straight from the front, standing upright, arms held out to the sides at an angle, fingers visible, legs apart, cloak hanging open behind the arms, hat straight, mouth closed. Keep every shape, ornament, colour and surface pattern identical. Show only the solid creature with empty space around it: no other animals, nothing in its hands, no detached pieces, spores, particles, beams, smoke or floor effects. Even neutral studio light, plain mid-grey background.

(For an egg, replace the pose words with "upright on a plain floor".) Then ask once more: "Show only its shield and its staff side by side, plain mid-grey background." They become separate meshes.

## 8. Normal look

**Egg: Toadcap**
> Design a creature egg for a video game, the egg of a mushroom knight. A plump cream-coloured egg like a mushroom stem stands upright in thick moss, and on it, pulled down low like a hat, sits a big round red mushroom cap with fat cream-white spots. Under the brim the gills are glowing green, soft and warm, the brightest point, and in this light two round eyes are looking out, very politely. It is raining in an old forest, big drops, everything is grey and wet, only under the cap it is dry: there two beetles are sitting already, and a mouse with a newspaper. In front of it in the rain stands a small earthworm, pink, in a scarf that is wet through, he has come out because his house is full of water. He is not going to ask. He only wants to stand near it for a moment, there is quite a nice light there. Low three-quarter view, the whole egg and its hat in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong spore green and warm red rim light, deep forest green background.

*Animation and VFX:* The cap lifts itself a little. It slides over to one side, by exactly one worm's width. The worm looks behind him: me? It drips on to the other side of the egg now. It does not mind.

**Baby: Capling**
> Design a baby mushroom knight for a video game. Cute and funny. A tiny round mushroom on two very short feet, a chubby cream-coloured face with rosy cheeks and huge brown eyes, on it a red cap with white spots, twice as wide as the whole child. It has learned today that one lifts one's hat when one meets somebody. It is standing on a forest path with its hat raised high in both hands, beaming, and on its head, which nobody had ever seen, a cat is lying asleep. It has met a queue: a hedgehog, a deer, a bear on a bicycle, a letterbox, and has lifted its hat to every one of them, the queue goes back as far as the hill. Everybody is standing there with their own hats up, for one may only put it down again when the other one has. Nobody is going to start. That was this morning. The earthworm is holding up its left elbow from below, for its arm is trembling. The green light under the raised cap is the brightest point. Eye-level three-quarter view, whole creature from the hat to the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong spore green and warm red rim light, deep forest green background.

*Animation and VFX:* After you, says the bear. No, please, says the baby. The cat opens one eye. She stretches, takes the hat, puts it on, and leaves. Now nobody knows what one does.

**Grown: Mycoguard**
> Design a young mushroom knight for a video game. Clever and dangerous. A slim, quick knight, half mushroom, half forest, lands in the middle of a clearing, one knee bent, so hard that the moss flies up in a ring: a wide red cap with white spots, pulled down low over two calm green glowing eyes, a breastplate of dark bark with carved leaves, a short cloak of moss flying behind it, on the left arm a round shield, one single gigantic leaf with veins like green glass, and in its right hand a staff of twisted wood, from which two long vines crack, bright green at the tips, one to the left, one to the right, cutting falling branches in half. All around it, in a circle, mushrooms shoot out of the ground, red, as tall as spruces, lifting rocks into the air. The gills under its cap blaze green, the brightest point. With two fingers it is touching the brim of its hat, greeting somebody. The earthworm looks out of its collar, he has got a tiny helmet on, an acorn cup. Low three-quarter view, dynamic pose, whole body, hat, shield, staff and both feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong spore green and warm red rim light, deep forest green background.

*Animation and VFX:* Good evening, it says to the enemy, and lifts its hat. The enemy is well brought up. He takes off his helmet. Bonk. Your helmet, sir, it says, and hands it back to him.

**Apex: Sporeling Warden**
> Design a great mushroom guardian for a video game, the key art of a final boss pet. Gigantic, kind and overwhelming. In the evening, in a storm which is bending the forest, stands an old guardian, taller than all the trees: a face like carved wood in a cream-coloured beard of fine roots, two calm eyes, above it three mighty mushroom caps one on top of another, like the roofs of a temple, red with white spots as large as ponds, the lowest one so wide that a whole valley fits under it. Over its shoulders a cloak of moss falls down to the ground and goes on there as a meadow. In its hand it holds a staff of vines as thick as oak trees, at the tip a green light is burning, spores rise from it like sparks. The rain is coming down in curtains all round, and under the cap it is dry: there the gills are glowing, green and golden like a thousand lamps, the brightest point, and there they are all standing, deer, foxes, owls, bears, a school class, two enemies, holding on to each other, and in its beard, just under the ear, is an old earthworm in a very old scarf. Low camera looking up, three-quarter view, whole body, all of the hat, the spread cloak and the staff in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong spore green and warm red rim light, deep forest green background.

*Animation and VFX:* Its foot has gone to sleep. It has been asleep since the last ice age. Shall we sit down for a bit? asks the worm. There is still somebody out there, it says. Far away in the rain there is a small light, on, off, on. It cannot leave here, or they will all get wet. So it lifts its topmost hat, takes a swing, and throws it to him.

## 9. Mutations
The creature gets the mutation from its first serving of the food, or from a lucky roll. It keeps the mutation and the power, and the mutation grows with it. Each one has a shared set of moves, colours and a gain moment, and then its own look and its own animation at every stage.

| # | Mutation | Food | Power from that food | Idea |
|---|---|---|---|---|
| 1 | Overgrown | Bread Crumb | Crumb Toss | A scarecrow. It was put there to frighten the birds. They love it. It is the most popular place in the whole field. |
| 2 | Gilded | Taco | Shell Up | The pawn. It may only ever go one square forward. It has got one square left to go. Then it will be a queen. |
| 3 | Toxic | Banana | Slip Kick | Athlete's foot. It was at the swimming pool without sandals. It is the foot now. |
| 4 | Ancient | Noodles | Slurp | Eight thousand clay guards have been guarding the emperor for two thousand years. Seven thousand nine hundred and ninety-nine of them are made of clay. |
| 5 | Frozen | Ice Cream | Frost Jab | A snowman. You invited it in for a cup of tea. It is much too polite to say no. |
| 6 | Mecha | Hot Sauce | Pepper Burst | The pedestrian light. There is no car anywhere. It is still red. It is watching to see what you do. |
| 7 | Voidtouched | Sushi | Blade Roll | There is nobody standing in the corner of your room. It is only the coat on the chair. You have not got a chair there. |
| 8 | Cosmic | Pizza | Cheese Wall | The hat has landed. It is a flying saucer. It has borrowed a cow. The cow would like to go again. |
| 9 | Prismatic | Energy Soda | Sugar Rush | A hot-air balloon. It only wanted to lift its hat. The hat took it along. |
| 10 | Celestial | Dragon Fruit | Dragon Breath | The Sandman. Every evening it puts eight billion people to bed. There is only one who cannot sleep. That is it. |

### 9.1 Overgrown (Bread Crumb)
**A scarecrow. It was put there to frighten the birds. They love it. It is the most popular place in the whole field.**

**Colours:** straw gold #E8B93F, poppy red #E2452F, glow lime #CBFF3F, sacking brown #A67C4E, corn green #4E9A35.

**Everyday moves:** Idle: arms out; both arms full. Walk: on one pole; hop. Run: hop hop hop; the birds help and carry it. Eat: only the crumbs that they leave for it.

**Moment it gains the mutation (30 frames):** It spreads its arms because it wants to hug somebody (1-12); something pushes a pole up its back, it stands bolt upright; straw comes out of its sleeves, out of its collar; the hat goes wide and ragged, with a poppy (13-18); two buttons for eyes, a mouth, sewn on, supposed to be terrible; it says: boo; a crow lands on its arm; boo, it says a bit louder; a second one brings her children; it blushes, that is, a poppy comes out on each cheek (19-30).

**Its powers:** Leaf Whip becomes the birds. All of them. They take the enemy by the collar and carry him two fields further, and explain to him that one does not do that. Crumb Toss and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it an upright egg that wears a wide round hat pulled down low, with light shining out from under the brim, and change the rest as described. The shell is stuffed out of golden straw and patched sacking, big crooked stitches hold it together, on it sits a wide, ragged straw hat with a red poppy. It is standing in the middle of a gigantic field of corn at sunrise, poppies, mist. On the front somebody has painted a face on the cloth, it was meant to be frightening, crooked teeth, angry eyebrows, but the rain ran down over it and now it is smiling. Under the brim it glows lime green and warm out of the straw, the brightest point, and six bird's eggs are lying there, next to the big one, as if it was their brother. In front of it on a clod of earth stands a crow. She is a young one, with one wing that will not do as it is told, the others flew off in the autumn. She has been told that one must be terribly afraid here. She has been practising for an hour. It does not work. Low three-quarter view, the whole egg and its hat in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* She walks up close to it. Boo, says something under the straw. It is a very friendly boo. She says it back: boo. Hatch: the seam bursts open, straw flies, seven small beaks and one baby shout for breakfast; it has got its arms stretched out as far as they will go, and it cannot put them down any more, there is already somebody on each of them.

**Baby**
> Redesign the little creature in image 1. Keep it a tiny round creature standing on two very short legs, with small arms, a face with huge friendly eyes and a round hat twice as wide as its body, and change the rest as described. Cute and funny. The baby is practising being frightening. It has got an audience. A chubby little scarecrow of straw and patches, button eyes, one is larger than the other, a much too big straw hat, red patches on its cheeks, gloves with straw coming out. It is standing in a field of stubble on tiptoe and is pulling the most terrible face that it can: tongue out, fingers in the corners of its mouth, eyes crossed. In front of it, in tidy rows, wing to wing, three hundred birds are sitting, sparrows, pigeons, geese, an owl who ought to be asleep, they have brought popcorn, and they are weeping with laughter, one has fallen off his branch. In the back row they are holding up signs: 9, 10, 10. The crow with the lame wing is sitting on its hat as its trainer and is showing it once again with her wing how one does a really big BOO. The lime-green light that shines out of its open mouth is the brightest point. Eye-level three-quarter view, whole creature from the hat to the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* It breathes in, right down to the pole. Boo, it whispers. Silence. Then they applaud so hard that half the field flies off. It bows. A straw falls out. A very small sparrow is allowed to keep it. It is going to be a nest.

**Grown**
> Redesign the young knight in image 1. Keep it a slim upright creature on two legs with a wide round hat, a breastplate, a short cloak, a big round shield on the left arm and a long staff in the right hand, and change the rest as described. Clever and dangerous. Somebody has thrown stones at the birds. He is never going to do that again. A slim scarecrow leaps out of the burning evening across the corn, its long coat of patches flying like wings, straw streams from its sleeves like flames, golden, under the ragged hat two buttons are glowing lime. Its shield is a gigantic sunflower, turning like a saw, its staff is a hay fork as long as a mast, cutting whole swathes, and the corn gets up behind it, sheaf after sheaf, gets arms, legs, hats, an army of straw, on the march. And over it, around it, out of its coat, black, thousands upon thousands, the birds are coming, one single storm with eyes, they carry off a tractor, a barn, a moon. Out of the slit of its sewn-up mouth, which is tearing open now, stitch by stitch, breaks lime-green light, the brightest point. The crow is sitting on its shoulder, her wing strapped on with a red ribbon. Low three-quarter view, dynamic pose, whole body, hat, shield, staff and both feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* It lifts its hat. Under it sits a duckling. Good evening, says the duckling. Then it is quiet, then it goes dark, from left to right. The enemy looks up. There is not a single piece of sky left over between them. Boo, they say. All of them. Quite softly.

**Apex**
> Redesign the great warden in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright guardian with three wide round tiers on its head one above another, a kind old face, a cloak that reaches down to the ground and a tall staff with a light at its tip, and change the rest as described. Huge and overwhelming. It has stood there for so long that nobody remembers whose field it was. The field remembers. A scarecrow, as high as a windmill on a mountain, stands with its arms wide open in the last light, gold, straw, a thousand patches, each one from somebody's shirt, somebody's curtain, somebody's wedding dress, three wide straw hats one above another, poppies, corn, whole hedges bloom on their brims. Its coat falls over the hills and becomes fields there, stripe by stripe. In its hand it holds a hay fork, at the tip a lantern. Its face has been painted over so often, one sees all of the smiles one on top of the other. And on its arms, on each finger, on the hats, wing to wing, sit all the birds that there are, it is autumn, they are getting ready. In its chest, where the straw is open, there is a nest, and in it burns light, lime green, warm, the brightest point. A crow lies in there, her beak is grey, one wing has never done what it was told. Low camera looking up, three-quarter view, whole body, all of the hat, the spread cloak and the staff in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* They have to leave now, it is getting cold. They all look at it. Off you go, it says, boo. They fly up, for a moment everything is only wings, then it is quiet. It is very large, the sky. Its arms are quite light, all at once, it does not know what to do with them. It has stood like that since it has existed. Come, says the crow. Then it puts them down, for the first time, it creaks, and folds them, quite slowly, round the nest. So that is what they are for, it says. The first snow falls on its hats. The enemy is standing in the field and is frightened. Finally somebody.


### 9.2 Gilded (Taco)
**The pawn. It may only ever go one square forward. It has got one square left to go. Then it will be a queen.**

**Colours:** chess gold #F5BF35, ivory #FFF4DA, ebony #1C1410, velvet green #1F5B3E, ruby #C8203A.

**Everyday moves:** Idle: waits for its move. Walk: one square. Run: two squares; only at the very beginning. Eat: sideways; it can only eat sideways; soup is difficult.

**Moment it gains the mutation (30 frames):** The floor turns black, white, black, white (1-12); it looks at its feet: they are gone, there is a round golden base with felt; its cap becomes a ball, polished, gold, a ruff underneath; it straightens itself (13-18); a hand, as large as a cloud, comes from above, takes it by the head, very carefully, thinks for forty minutes, puts it down one square further on; tock; it is so proud; on the other side somebody is sweating (19-30).

**Its powers:** Leaf Whip becomes a move. Diagonally. The enemy has thought of everything, only not of the small one. He has to stand next to the board now, with the others. Shell Up and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it an upright egg that wears a wide round hat pulled down low, with light shining out from under the brim, and change the rest as described. The shell is of gold and ivory, turned like a chess piece, with rings, a round foot with green felt, and on it sits a polished golden ball like a hat with a narrow ruff. It is standing on a chessboard of ebony and ivory, on a square of its own, in the hall of a palace, candlelight, two armchairs, a cold cup of tea. Under the ruff warm golden light breaks out, the brightest point, and an eye looks across to the other side, for only seven squares further on there is a row where one is allowed to wish to be something. In front of it, nose to nose on the very next square, stands another pawn. A black one, ebony, chipped at the head, small. He belongs to the others. He cannot get past it. It cannot get past him. That is how the game is. They have been standing like that for three hundred years, for both players had to go to supper, and never came back. Low three-quarter view, the whole egg and its hat in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet green background.

*Animation and VFX:* Is it raining where you are? asks the black one. No, says the egg. Here it is not either. That was today's conversation. They look forward to it for a whole day. Hatch: the golden ball is lifted, politely, crack, the ruff opens like a flower, and the baby looks out and is so close to him that their noses touch: oh, hello! You have got a nice voice, I thought that you were taller.

**Baby**
> Redesign the little creature in image 1. Keep it a tiny round creature standing on two very short legs, with small arms, a face with huge friendly eyes and a round hat twice as wide as its body, and change the rest as described. Cute and funny. The baby has read the rules. It has found a gap. A chubby little chess pawn of gold and ivory, a round golden ball as a hat, a ruff like a bib, two very short feet under its base with felt slippers on them, tiptoeing. It is only allowed to go one square, straight ahead, when it is its turn. It has got a large cardboard box on, two holes, a horse's head painted on it in crayon, a mop as a tail, and is hopping across the board, two to the front and one to the side, whinnying. The real knights are looking at each other. A bishop has fainted. The old golden king is holding his crown in front of his face, his shoulders are shaking. Behind it hops the small black pawn, he is the back half of the horse, he is on the wrong side, he has forgotten that. Through the holes in the box shines golden light, the brightest point. Eye-level three-quarter view, whole creature from the hat to the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet green background.

*Animation and VFX:* They get as far as the last row. The baby may now choose what it would like to be. Everybody is waiting. A queen? A rook? It thinks for a long time. It whispers it to the black one. He nods. A horse, it says. But a real one, with two.

**Grown**
> Redesign the young knight in image 1. Keep it a slim upright creature on two legs with a wide round hat, a breastplate, a short cloak, a big round shield on the left arm and a long staff in the right hand, and change the rest as described. Clever and dangerous. Nobody ever looks at the small ones. Until it is too late. A slim golden knight, a pawn, dashes across a chessboard as large as a country, the squares fold up behind it like trapdoors, black, white, its cloak of green velvet cracks, its round golden helmet flashes, its shield is a board, on which a whole game is playing itself in fast motion, its staff a sceptre of gold with a ruby, and wherever it strikes, tock, a ring runs through the marble. All round it stand the great ones, as high as towers, rooks with battlements of ivory, bishops like church steeples, black horses rearing, and they are all toppling, one against another, like dominoes, a long, slow, splintering row. In front of it there is only one square left, the very last, it is glowing, golden, dazzling, the brightest point, and out of the light an enormous crown is lowering itself. The black pawn is running along next to it, he ought to be stopping it. He is shouting: faster! Low three-quarter view, dynamic pose, whole body, hat, shield, staff and both feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet green background.

*Animation and VFX:* It lifts its hat to the enemy. He laughs: you there? You can only go straight on. Quite right, it says. He is standing diagonally. He looks at the floor. He looks at the rules. Oh, he says. Tock.

**Apex**
> Redesign the great warden in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright guardian with three wide round tiers on its head one above another, a kind old face, a cloak that reaches down to the ground and a tall staff with a light at its tip, and change the rest as described. Huge and overwhelming. It was always the first to go, and never one of those who are named afterwards. It has got to the end now. A pawn of gold, as tall as a palace, stands on the last row of a chessboard that reaches to the horizon, evening sun over it, ebony, ivory, the three golden balls on its head shine one above another like the domes of a cathedral, round its neck a ruff as wide as a square, its cloak is green velvet, embroidered with every move that was ever made. Its face is narrow and calm. The staff in its hand is a sceptre with a ruby like a sunset. Behind it lies the whole board, empty, long, all of the others have been put back in the box. Over it a crown is floating, a queen's one, golden, blazing, the brightest point, only a hand's breadth is missing, light runs down from it like water. It only has to say yes. It would be able to go wherever it wanted, for ever. At its foot stands the black pawn. He is no higher than its felt. He has stood opposite it for three hundred years. When it becomes a queen, he will be in the box as well. Low camera looking up, three-quarter view, whole body, all of the hat, the spread cloak and the staff in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet green background.

*Animation and VFX:* Well, take it, he says, you have earned it. He is making himself very straight. I am so glad for you. It looks at the crown. It has never been allowed to go backward, it is forbidden, it is the very oldest rule. It lifts its foot. It puts it down. Backward. The whole board holds its breath. One square, two, until they are nose to nose again. Is it raining where you are? it asks. He cannot say anything. The crown up there waits for a while. Then it sinks down and lays itself over both of them, there is exactly enough room. The enemy has turned the board over. He was losing.


### 9.3 Toxic (Banana)
**Athlete's foot. It was at the swimming pool without sandals. It is the foot now.**

**Colours:** itch lime #BFF03A, plaster violet #8E44D6, sock grey #9AA08E, pool turquoise #2FC4B2, mould black #15121B.

**Everyday moves:** Idle: tickles. Walk: squelch, squelch. Run: past the sign: NO RUNNING. Eat: cheese; or what it thought was cheese.

**Moment it gains the mutation (30 frames):** It goes to the swimming pool; there is a sign with sandals on it; oh well, it says, only this once (1-12); something tickles; between the toes; it scratches with the other foot; now that one tickles too; it goes lime, it crumbles, small mushrooms pop out in between, with towels (13-18); its cap swells up like a big toe, with a nail on it, rather long; a sock tries to get past it; a woman with a whistle comes, sees it, goes; it has got the whole pool to itself (19-30).

**Its powers:** Leaf Whip becomes the wet towel, twisted, with a snap. Wherever it hits, it itches. The enemy would like to fight. He has got to scratch first. Lower. Further to the left. Slip Kick and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it an upright egg that wears a wide round hat pulled down low, with light shining out from under the brim, and change the rest as described. The shell is a knotted, thick, grey sports sock, stuffed full to bursting, damp, violet stripes, patches of lime-green fluff are growing on it, and on top, like a hat, sits a yellowish-green mushroom cap in the shape of a big toe, with a nail. It is lying at the bottom of a school sports bag which nobody has opened since the summer, in the changing room of a swimming pool, turquoise tiles, benches, lockers. Out of the top of the sock shines a lime-green light, vapours, violet, the brightest point, somebody in there is wiggling with something, one sees five bumps. In front of it on the tiles lies a flip-flop. A blue one with a flower on it, the left one. She could have prevented it all. She was in the bag, right beside it, the whole time. He only had to put her on. She has been telling herself that ever since. Her strap is trembling. Low three-quarter view, the whole egg and its hat in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* I ought to have said something, says the flip-flop. The five bumps wave to her. She has to smile, against her will. Hatch: the sock tears, plop, plop, plop, plop, plop, one toe after the other, a cloud goes along the corridor, all the lockers open and shut themselves again quickly, and the baby is standing there and stretches: ahhh, air! The air leaves.

**Baby**
> Redesign the little creature in image 1. Keep it a tiny round creature standing on two very short legs, with small arms, a face with huge friendly eyes and a round hat twice as wide as its body, and change the rest as described. Cute and funny. The baby has learned to swim. The others have learned to fly. A chubby little toe on two legs, lime green, crumbly, with mushrooms between everything, swimming rings on its arms, a bathing cap with a toenail on it, tiny goggles, violet plasters all over the place. It is floating on its back in the middle of a very big swimming pool, turquoise, the sun is falling through the windows, it is spitting a little fountain in the air, it is so happy. There is nobody else in there. They are standing at the edge, all of them, close together, on tiptoe on the diving blocks, the lifeguard's chair, on each other, all in woolly socks, holding their feet with both hands. A water polo team is hanging from the clock. Beneath it the water has turned lime, in a circle, the circle is getting larger. The blue flip-flop floats next to it as an air bed. The lime light on its tummy is the brightest point. Eye-level three-quarter view, whole creature from the hat to the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* Come in, it calls, it is lovely! Nobody comes. It gets a bit sad. Its big toenail droops. Then there is a splash: a very old man with cracked heels has jumped in. I have had it since 1961, he says. We get on splendidly.

**Grown**
> Redesign the young knight in image 1. Keep it a slim upright creature on two legs with a wide round hat, a breastplate, a short cloak, a big round shield on the left arm and a long staff in the right hand, and change the rest as described. Clever and dangerous. Between the toes it is dark, damp and warm. So is a kingdom. A slim knight of lime-green fluff and grey, wet knitting bursts out of the drain of the big pool, water, tiles, floats are flying, its cap is a mighty swollen toe with a cracked nail like a visor, its breastplate consists of plasters, violet, stuck across each other, its cloak is a towel, stiff like a board, PROPERTY OF THE POOL. Its shield is the grid of a shower drain with hair on it, its staff a rubber mop, dripping, and wherever it strikes the floor, mushrooms are shooting up, lime green, puffing out clouds of violet powder, and whoever runs through that hops, on one leg, on the other, on none. Behind it thunder ten thousand lonely socks, all of them left ones. In its other fist it is holding the sign with the sandals on it, bent. Out of the crack in the nail lime light is blazing, the brightest point. The flip-flop is hanging on its belt. Low three-quarter view, dynamic pose, whole body, hat, shield, staff and both feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* It lifts its hat to the enemy. He holds his nose. He is very proud: he has got boots on, up to his hips, of rubber, with seals, three pairs of socks. It nods, impressed. It is lovely and warm in there, then, it says. The enemy stops. He wiggles one toe. It wiggles back.

**Apex**
> Redesign the great warden in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright guardian with three wide round tiers on its head one above another, a kind old face, a cloak that reaches down to the ground and a tall staff with a light at its tip, and change the rest as described. Huge and overwhelming. It only ever wanted to be near somebody. It was told: not like that. A guardian of moss-grey wool, fluff, lime-green mushrooms, as high as the sky over a flooded, silent, turquoise city of baths, columns, stairs going down into the water, all of it abandoned, water lilies, its cloak is of towels, hundreds, left behind, faded, with names sewn in, three wide caps sit on its head, with old, cracked nails like roof tiles, violet fog hangs under them, its beard is a tangle of threads. Its hands are huge, it is keeping them behind its back, so that nobody will get a fright. Its staff stands beside it, on its tip there is burning, lime green, a bit violet, a small lamp from the old changing room, the brightest point. Everybody has gone. There is a sign on the gate: CLOSED BECAUSE OF. Then nothing else, they did not want to write it. On the edge of the pool, side by side with its foot, lies a flip-flop, the flower has come off, sun-bleached, thin as paper at the heel. Low camera looking up, three-quarter view, whole body, all of the hat, the spread cloak and the staff in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* You only need somebody between you and the others, she says. Quite thin, but there. It does not understand. She pushes herself under its sole, it is as large as a square, she is as large as a flip-flop. There, now try. It takes a step. Slap. Where it has stood, there is nothing: no fluff, no itch, only a wet foot, clean, with five toes. Slap. It is standing at the gate. Outside they are all there. It takes one hand out from behind its back and holds it out, very carefully, there is a glove on it. An old man with cracked heels takes it. On the sign they write the last word: LUNCH. The enemy has gone in without her.


### 9.4 Ancient (Noodles)
**Eight thousand clay guards have been guarding the emperor for two thousand years. Seven thousand nine hundred and ninety-nine of them are made of clay.**

**Colours:** terracotta #C26B45, earth dust #D8BE96, faded lacquer #7E2F3A, jade #2E8F76, dream aqua #48F0DC.

**Everyday moves:** Idle: does not move; a fly is on its nose. Walk: when nobody is looking. Run: in between two blinks. Eat: rice; from the offering; it leaves a note.

**Moment it gains the mutation (30 frames):** It is standing in a row; to the left somebody just like it, to the right somebody just like it (1-12); earth trickles down on them; its red gets dull, its cream gets dusty, cracks run up it like rivers, a topknot, armour out of small plates of clay (13-18); it is quite still, for two thousand years; then an itch; right on the nose; it must not; the eyes go to the left: nobody; quick as lightning: scratch; back again; a lamp is shining on it; it is made of clay; it is absolutely made of clay (19-30).

**Its powers:** Leaf Whip becomes the whole row. They have only been waiting for one of them to begin. The enemy hears eight thousand left feet. Slurp and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it an upright egg that wears a wide round hat pulled down low, with light shining out from under the brim, and change the rest as described. The shell is of burned clay, terracotta, with a pattern of little overlapping plates like armour, dusty, traces of red lacquer and jade, and on it sits a flat clay helmet like a hat, a crack goes right through it. It is standing in a long trench underground, half covered with yellow earth, in a row with other eggs, exactly the same, to the horizon, by the light of one single lamp on a cable. Only in this one is there a glow under the brim, aqua, narrow, the brightest point, and it goes out when one looks there. In front of it lies a brush. A small one with soft hairs, she belongs to somebody who digs here, very slowly, for forty years, one grain after another. She has dusted seven thousand nine hundred and ninety-nine faces. They are beautiful. They do not say anything. She is so ticklish herself, and she has always wondered whether nobody in here is. Low three-quarter view, the whole egg and its hat in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* She brushes along the brim, once, quite lightly. Hihi. She stops. All the eggs look straight ahead. She brushes the one to the left: nothing. She goes back. HIHI. Hatch: it bursts, clay flies in all directions, the baby holds its tummy, laughs out loud, sees the lamp, sees the brush, and stands to attention. It is made of clay, it says.

**Baby**
> Redesign the little creature in image 1. Keep it a tiny round creature standing on two very short legs, with small arms, a face with huge friendly eyes and a round hat twice as wide as its body, and change the rest as described. Cute and funny. The baby is on duty. It must not move. It has got the hiccups. A chubby little guard of terracotta, armour of small plates, a topknot at an angle, a clay hat that is much too wide, tiny boots, in its fist a paper windmill, it was given nothing else yet. It is standing in the front row, between the shins of two enormous, serious warriors, in an exhibition hall, and in front of it, behind a rope, a school class is standing, noses forward, one girl has got her face exactly in front of its own. She has seen something. The baby is staring straight ahead, eyes wide open, its cheeks are blown up, it has gone dark red as clay can hardly go, a tear is running through the dust. A crack in its tummy has just opened, and shut again. The brush is lying behind its foot, holding her hairs in front of her eyes. All the great warriors are looking straight ahead as well, only all their mouths are quite narrow with not laughing. The aqua light in the crack is the brightest point. Eye-level three-quarter view, whole creature from the hat to the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* HIC. The windmill turns. The girl does not say anything. She looks round. Then she takes a deep breath, right in front of it, and shows it: hold your breath, count to ten. It blinks, once, for thank you. She has never told anybody. She is a museum director today.

**Grown**
> Redesign the young knight in image 1. Keep it a slim upright creature on two legs with a wide round hat, a breastplate, a short cloak, a big round shield on the left arm and a long staff in the right hand, and change the rest as described. Clever and dangerous. They were made to wake up once. The word has been spoken. A slim terracotta warrior breaks out of a wall of yellow earth, clay splinters, dust, old lacquer glows red on its armour again, jade on its belt, under the broad helmet two eyes blaze aqua. The cloak behind it is dust itself, a wave of it. Its shield is a bronze gong as large as a gate, it strikes against it with its staff: DONG, and the ring in the air is aqua and tears the ground open in long, straight lines. And out of it they are coming, row by row by row, grey, dusty, each with a different face, a different moustache, archers, horsemen, chariots with four clay horses, cooks, a very fat general, in step, the earth is jumping, they are pulling the desert along behind them like a carpet. From the crack across its chest shines aqua light, white in the middle, the brightest point. The brush is tucked into its topknot like a feather. Low three-quarter view, dynamic pose, whole body, hat, shield, staff and both feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* It lifts its hat to the enemy. Eight thousand hats go up. The enemy does not know where to look first, he bows, he bows again, to each one individually, he has been brought up like that. Seven thousand to go, whispers the brush. Then it may begin.

**Apex**
> Redesign the great warden in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright guardian with three wide round tiers on its head one above another, a kind old face, a cloak that reaches down to the ground and a tall staff with a light at its tip, and change the rest as described. Huge and overwhelming. They were told to wait until he wakes up. It has never had the heart to ask how long that takes. Under a mountain, in a hall as big as a night, on whose ceiling stars of pearl are fixed, stands a guardian of clay, so high that its three broad helmets touch the constellations, terracotta, worn, full of fine cracks, in which it is glowing, its armour is of ten thousand small plates, on every one there is a thumbprint, for somebody pressed it on. Its cloak is yellow earth, still falling. The river at its feet is of silver and does not move. In front of it stand the others, in rows, in the dark, eight thousand, with their backs to it. The staff in its hand is of bronze, at the tip an old oil lamp is burning, aqua, tiny against so much darkness, the brightest point. It has filled it up every evening. And behind it, there where nobody is allowed to look, stands a very large, very empty bed. On its thumb lies a brush, she has hardly any hairs left. Low camera looking up, three-quarter view, whole body, all of the hat, the spread cloak and the staff in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* He is not there, she says. She had to brush there, some time. It knows that. For one thousand nine hundred years. He got up quite early on and went out to see the sea. He had said: do not tell the others. They are standing so beautifully. It looks along the rows. It has been so alone with that. Then somebody in the third row coughs. We know, says somebody. The fat general is looking at his boots. We did not want to hurt your feelings. It is quiet. And then somebody laughs, eight thousand, the dust comes down from the ceiling, stars drop. Who would like to see the sea? it asks. Step forward. It is one single step. The enemy has bought tickets for the exhibition. There is a very empty hall there.


### 9.5 Frozen (Ice Cream)
**A snowman. You invited it in for a cup of tea. It is much too polite to say no.**

**Colours:** snow white #F4FBFF, ice blue #8FD0FF, carrot orange #FF8B2E, coal #1B1E2A, scarf red #E03A46.

**Everyday moves:** Idle: loses a button; excuse me. Walk: rolls. Run: gets larger. Eat: soup; no thank you; well, a spoonful; oh dear.

**Moment it gains the mutation (30 frames):** It is standing in front of a window, in there it is warm and yellow, somebody is waving: do come in (1-12); one snowball, a second one, a third one, squeak, one on top of another; two pieces of coal, one, two, three buttons, a carrot, a scarf, two twigs (13-18); a tall black hat; it lifts it; it wipes its bottom ball on the mat; the door shuts; how lovely you have got it in here, it says, and takes a seat, as far away from the stove as it can; drip (19-30).

**Its powers:** Leaf Whip becomes two snowballs, one from the left, one from the right. One of them was its tummy. It would like to have that one back. Frost Jab and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it an upright egg that wears a wide round hat pulled down low, with light shining out from under the brim, and change the rest as described. The shell is a snowball, thick, white, glittering, pressed together by small hands, one sees the marks of the mittens, with three black pieces of coal as buttons down the front, and on it, pulled down low, sits a tall, dented black top hat with snow on its brim. It is standing at night in a small front garden, thick snow, a crooked fence, a sledge, children's footprints lead right round it. Under the brim it glows cyan and white, the brightest point, and in it shine two eyes which are looking through the lit-up window: in there a stove is burning, somebody is laughing. The topmost button is a piece of coal with a face. He is small and black and sooty, he came out of the bucket next to the stove, he was meant for in there. He is so cold here. He has been told he now belongs to somebody made of snow. He has always wanted to glow, once. He must not even think about it. Low three-quarter view, the whole egg and its hat in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* He thinks about it. Only a very little. Tss, goes the snow round him. Oh, sorry! says the coal. It is nothing, says the egg, it was a bit tight there in any case. Hatch: the hat is lifted by a twig, the snow falls apart neatly into three balls, the baby puts them one on top of another in the wrong order, and presses the coal on, quite firmly: there, at the front, where one can see him.

**Baby**
> Redesign the little creature in image 1. Keep it a tiny round creature standing on two very short legs, with small arms, a face with huge friendly eyes and a round hat twice as wide as its body, and change the rest as described. Cute and funny. The baby has been invited to a birthday party. It has had a wonderful time. A chubby little snowman of three balls, the bottom one is only a puddle with feet still, twigs as arms, carrot nose, hanging down, a red scarf, a top hat over one eye. It is sitting at a table in a very warm room between children with paper crowns, eleven candles are burning on the cake, directly in front of it, behind it the stove, somebody has put a hot-water bottle on its lap because it was so cold. It has got a cup of cocoa in its hand and is nodding politely: yes, please, a bit more. It is dripping. Its left eye has slid down to its chin. It is smiling as hard as it can. Under the table stand all the pots of the house, the grandmother is quickly pushing a new one in. The small piece of coal in the middle of its tummy is holding his breath, he has gone quite grey with being careful. The cyan light in the drop on the tip of its carrot is the brightest point. Eye-level three-quarter view, whole creature from the hat to the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Would you like to blow the candles out? asks the birthday child. It breathes in. HUUUI. The candles, the stove, the lamp, the cocoa: ice. The window flies open, snow. All of them have got red noses, all of them are shouting: AGAIN! It is feeling much better. It has got feet again.

**Grown**
> Redesign the young knight in image 1. Keep it a slim upright creature on two legs with a wide round hat, a breastplate, a short cloak, a big round shield on the left arm and a long staff in the right hand, and change the rest as described. Clever and dangerous. They took its hat. It went after them down the entire mountain. It got a bit bigger on the way. A slim knight of packed snow and blue ice rides on its own avalanche, out of the night, down on to a town, the breastplate is a frozen sledge, the buttons are black as holes, its cloak the red scarf, a hundred metres long, cracking, its nose a carrot like a ship's bow. Its shield is a frozen pond, round, with a skater in it, who is still turning, its staff an icicle as long as a mast, cyan at the tip. Snowballs as large as houses thunder to the left and to the right, they unfold in the air, get arms, grins, top hats, it is a whole nation of snowmen, with brooms, on skis, one is on a cow. Where the hat ought to sit, there is nothing, there the cold is shooting up out of it like a white-cyan flame, the brightest point. The coal sits in the middle of its chest and has put sunglasses on. Low three-quarter view, dynamic pose, whole body, hat, shield, staff and both feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* It holds its hand up to its forehead, there where the hat was, it would have lifted it. The enemy has got it on. It suits him. It holds out its hand. He shakes his head. One can see his breath. One can see it lying on the ground now, in one piece. I would only have asked you once more, it says, but well.

**Apex**
> Redesign the great warden in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright guardian with three wide round tiers on its head one above another, a kind old face, a cloak that reaches down to the ground and a tall staff with a light at its tip, and change the rest as described. Huge and overwhelming. Everybody it liked lives where it is warm. It has never told them. It has just gone out for a moment, every time. A guardian of snow, as great as the mountain behind the village, stands in the night in front of the houses, three mighty white balls, glittering, blue in the shadows, on its head three tall black hats one above another, each with snow on it, the red scarf round its neck has been knitted on to every winter, it runs along all the streets like a carpet, children are asleep on it. Its cloak is falling snow. In its hand of twisted trees it holds a staff of clear ice, at the tip a frozen star is glowing, cyan, white, the brightest point. It has bent down low, its face is as large as the market place, and through a tiny window it is looking into a room: a bed, somebody small in it, much too red in the face, the forehead hot, he does not know them any more. The doctor cannot get through, the snow is too high. That is because of it. In the middle of its chest sits a piece of coal, black, old. He has never glowed. Low camera looking up, three-quarter view, whole body, all of the hat, the spread cloak and the staff in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* I will just go in for a moment, it says. You will not come out again, says the coal. It lifts its hat, all three of them. It is so large, it only fits in as a hand. It lays it on the hot forehead. It is quite still. It drips. All night long, drip, drip, it gets smaller out there, the mountain can be seen again, the church. When it gets light, the little one is asleep, quite cool. In the garden there is a hat, a carrot, a puddle. And in the puddle something black. He is thinking of something, for the very first time as hard as he can. He glows, red, so that everybody at the window sees him. They all run out, without any gloves. By lunchtime it has got a head. Excuse me, it says, I just had to go out for a moment. The enemy has eaten the carrot.


### 9.6 Mecha (Hot Sauce)
**The pedestrian light. There is no car anywhere. It is still red. It is watching to see what you do.**

**Colours:** signal grey #3E4853, stop red #FF2F3C, walk cyan #2CF0E8, stripe white #F5F8FA, asphalt #15181C.

**Everyday moves:** Idle: red. Walk: cyan; eleven seconds. Run: is not allowed. Eat: only when the plate is clear on the left, on the right, and on the left again.

**Moment it gains the mutation (30 frames):** It is standing at the edge of a street; it looks to the left, to the right, to the left (1-12); nothing is coming; it lifts its foot; a pole shoots up through it, steel plates, clack, a round black hood over its head, a button on its tummy: PLEASE PRESS (13-18); under the hood two lamps, one above another; in the upper one stands a red man, arms at his sides; in the lower one a cyan one, walking; the red one comes on; its foot is still in the air; it puts it back down again (19-30).

**Its powers:** Leaf Whip becomes the barrier, from the left and from the right. In the middle stands the enemy. He has pressed the button eleven times. That does not make it any faster. Pepper Burst and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it an upright egg that wears a wide round hat pulled down low, with light shining out from under the brim, and change the rest as described. The shell is of dark grey signal steel, rounded, with yellow edges, it is standing on a kerb, on a street corner, at three o'clock in the morning, wet tarmac, a clean white zebra crossing, not a car to be seen, not a soul. On it sits a round black hood like a hat. Beneath it glow two round lamps, one above another. In the upper one stands a small red figure, stiff, his arms at his sides. In the lower one, in the middle of a step, is a cyan one, arms swinging, he is just coming on, the brightest point. There is a yellow box with a button: PLEASE WAIT. The little red one has got a face when one looks closely. He is always there when the other one is not there. They have lived one on top of the other for thirty years, they have got the same pole, the same lunch break, and they have not met once. He only knows the tapping of his feet. Low three-quarter view, the whole egg and its hat in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* Somebody has stuck a note on the glass, inside, from below: hello up there. He finds it when he comes on. He cannot reach it, his arms are at his sides. Hatch: click, clack, click, all the lamps come on at once, which is forbidden, the hood is lifted, and the baby stands there and presses its own button. It says please wait. It waits.

**Baby**
> Redesign the little creature in image 1. Keep it a tiny round creature standing on two very short legs, with small arms, a face with huge friendly eyes and a round hat twice as wide as its body, and change the rest as described. Cute and funny. The baby is helping an old lady across the road. She lives on this side. A chubby little traffic robot of grey steel, a black round hood with a brim, two big lamps on its tummy, reflectors on its elbows, tiny wellington boots, in its hand a round sign on a stick. It has stopped everybody. For the old lady: a lorry, three buses, a wedding, a marathon, a herd of cows, a fire engine with a cat on board, a plane on the runway, they are all standing there up to the horizon with their engines switched off. It is walking in front of her, one hand held up, extremely serious, on every white stripe with both its feet. The old lady has got rollers in her hair and a rubbish bag in her hand. That was the eleventh time today. On the other side stand eleven old people, waiting, they want to go back. Out of the upper lamp the little red man is looking down at the lower one, there is still a shimmer. The cyan light on her zebra stripe is the brightest point. Eye-level three-quarter view, whole creature from the hat to the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* Thank you, my child, says the old lady. It beams. It looks to the left, to the right, to the left. There on the other side is somebody who has just only stopped to tie his shoelace. It has already got hold of his hand.

**Grown**
> Redesign the young knight in image 1. Keep it a slim upright creature on two legs with a wide round hat, a breastplate, a short cloak, a big round shield on the left arm and a long staff in the right hand, and change the rest as described. Clever and dangerous. You went when it was red. Nobody was looking, you thought. A slim robot knight of signal steel shoots along a night-time motorway, on one wheel, sparks, yellow hazard stripes on its breastplate, its cloak is a barrier tape a hundred metres long, humming, the round black hood pulled down low, and under it, one above another, two lenses, the upper one red. Its shield is a gigantic round sign, STOP, wherever it holds it up, everything freezes to the spot: lorries on their front wheels, a helicopter, raindrops, a pigeon. Its staff is a lamp post with three heads, turning, laser beams run across the city as stripes, white, black, white, and at each crossing everything has to start dancing from the right to the left. In front of it the enemy is running, he has got one shoe on the zebra. In the lower lens it gets cyan, white hot at the core, the brightest point, and out of it steps, larger than life, all of light, the walking man. The red one watches him go. Low three-quarter view, dynamic pose, whole body, hat, shield, staff and both feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* It lifts its hood to him. Red. The enemy stands still. It is a long street, it is empty. Red. He whistles. Red. He looks to the left, he looks to the right. He lifts one foot, only a tiny little bit, just the heel. BEEP, says something behind him. That is the pigeon.

**Apex**
> Redesign the great warden in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright guardian with three wide round tiers on its head one above another, a kind old face, a cloak that reaches down to the ground and a tall staff with a light at its tip, and change the rest as described. Huge and overwhelming. One tells you when to go. The other one stands there when it gets dangerous. Nobody has ever waved to the other one. A guardian of steel, as high as the whole crossroads of the world, stands where all the streets meet, by night, rivers of light run round its feet, red on one side, white on the other, three round hoods one above another, rain runs down from them. Its cloak is of asphalt with a white line down the middle. Its face has gone gentle, scratched, stickers on it, a lost glove on its finger. The staff is the oldest traffic light of all, a lantern with a crank. In its chest are two great round windows, one above the other. In the lower one walks a man of cyan light, he is always just going, his foot is in the air. In the upper one stands a red one, arms down, quite stiff, dark now, only the outline can be seen, for it is not his turn. Between the two of them there is a strip of steel, not wider than a hand, with a hairline crack in it, light is coming through there, white, cyan at the edge, the brightest point. He has scratched on it. For thirty years, whenever it was red. Low camera looking up, three-quarter view, whole body, all of the hat, the spread cloak and the staff in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* A ball rolls into the road. Behind the ball comes somebody very small. It is cyan. They are walking. A lorry comes round the bend. The programme says: eleven seconds. It has never in its life broken a rule. BOTH, it says. Everything lights up at the same time. All the cars in the world stand still. The small one picks up his ball, looks up, waves, to the red one. He lifts one arm. He can do that. Through the crack somebody has got hold of his other hand. So that is what you look like, says the walking one, he is out of breath. You are never at home, says the red one. It stays like that for one minute, nobody hoots. It is in no statistics. The enemy presses the button.


### 9.7 Voidtouched (Sushi)
**There is nobody standing in the corner of your room. It is only the coat on the chair. You have not got a chair there.**

**Colours:** coat black #09080D, lining violet #4A2A73, button magenta #FF2C98, curtain grey #8B8198, hall bone #E2D8E4.

**Everyday moves:** Idle: hangs. Walk: is hanging somewhere else. Run: when the light goes off. Eat: there was still something in the pocket.

**Moment it gains the mutation (30 frames):** The light goes out; click; its outline is still there (1-12); a hat; shoulders; long sleeves without any hands in them; it is a coat; click, light: nothing, a coat stand; click, dark (13-18); it is a coat with two buttons, high up; the buttons are glowing; click, light: a coat stand; it is one step nearer; click; somebody is looking for the switch, along the wall, further, a bit further; there is a sleeve; there you are, it says, and puts it on for you (19-30).

**Its powers:** Leaf Whip becomes two sleeves, one from the left, one from the right. They only button the enemy up. Right to the top. From behind. Blade Roll and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it an upright egg that wears a wide round hat pulled down low, with light shining out from under the brim, and change the rest as described. The shell is wrapped in a long, heavy black coat, the collar turned up, violet lining, buttoned from the bottom to the top, and on it, pulled down low, sits a wide black hat. It is standing in the corner of a dark hall, next to a coat stand, a mirror in which one sees the corner: there it is empty. Between the hat and the collar there ought to be a face. There is only darkness, and in it, very deep, two buttons, hot magenta, sewn on with a cross, the brightest point. On the floor in a strip of moonlight stands a slipper. A left one, checked, warm, trodden down at the heel. The right one has gone under the bed. He went to look for him. He has got as far as here. He has seen it. He has stopped. It is only the coat, he says to himself, that is what they always say. He has got his eyes shut. He is counting the coats. In this house there is only one. Low three-quarter view, the whole egg and its hat in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Two, he says. One button goes out and comes on again. Hatch: the coat unbuttons itself, from the top to the bottom, quite slowly, pop, pop, pop; it is empty; it falls down; behind the slipper somebody has put their foot into him. Oh, lovely and warm, it says. It is a very small, very cold foot.

**Baby**
> Redesign the little creature in image 1. Keep it a tiny round creature standing on two very short legs, with small arms, a face with huge friendly eyes and a round hat twice as wide as its body, and change the rest as described. Cute and funny. The baby is playing dressing up. We have found the coat. We have not found the baby. A chubby little figure in a long black coat which is much too large, the sleeves hang down to the floor, the hat sits on its shoulders, between them is nothing, only darkness and two magenta buttons, beaming with joy. It has got everything on that was hanging in the hall: eleven scarves, an umbrella, Dad's rucksack, and it is standing at the side of the bed in a child's room, by night, in the light of a small moon lamp, for somebody is awake in there. A boy is sitting there with his blanket up to his chin. The baby has let one sleeve fall in front of its buttons, now it pulls it away again: peekaboo! There was something else, for a moment. It has never seen anybody laugh so quietly. The slipper is standing behind the door, one can only see the tip. The magenta shine on the boy's round eyes is the brightest point. Eye-level three-quarter view, whole creature from the hat to the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Again? it asks. The boy nods; it was quite funny, actually. Sleeve in front. Sleeve away. The buttons are now somewhere else: at the window, below the bed, on the teddy. He pulls the blanket over his head. It is very dark there. Peekaboo, says somebody, and gives him back his other slipper.

**Grown**
> Redesign the young knight in image 1. Keep it a slim upright creature on two legs with a wide round hat, a breastplate, a short cloak, a big round shield on the left arm and a long staff in the right hand, and change the rest as described. Clever and dangerous. Do not switch the light on. It has just moved. A slim knight of black cloth pours itself out of a wardrobe, coat after coat after coat, the breastplate is a double row of buttons, each one is blinking, the cloak a hundred metres of violet lining with pockets in it, out of which hands are looking, polite ones, in gloves. The hat is like a black sun over it. Its shield is a tall hall mirror, in it one sees ourselves from behind, somebody is helping us into the sleeve. Its staff is the coat stand, its hooks crooked, turning, it drags it across the floorboards, a long scratch. The light bulb swings, on, off, on, and at each on it is in another place, nearer, larger, and all round it all the clothes are getting up from the chairs, from the drying rack, trousers, shirts, a wedding dress. Two buttons under the brim burn hot magenta, the brightest point. The checked slipper is hopping toward the door, shouting without any sound. Low three-quarter view, dynamic pose, whole body, hat, shield, staff and both feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* It lifts its hat to the enemy. There is nothing under it, not even a head. Good evening, comes the voice, from his own collar. He looks down at himself. It is a nice warm coat. He had not put one on. The top button closes. It sits perfectly, says somebody, it might have been made for you.

**Apex**
> Redesign the great warden in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright guardian with three wide round tiers on its head one above another, a kind old face, a cloak that reaches down to the ground and a tall staff with a light at its tip, and change the rest as described. Huge and overwhelming. It is only the coat. They have said that for so many years, every evening, that it has got quite sad about it. In a house in which nobody has lived for a long time stands a guardian of darkness, it fills the hall, the stairs, the night over the roof that is missing, long black coats one over another like curtains, violet where they fall open, three wide hats one above another, moths come out of the topmost one like stars, the sleeves end as empty mouths of cloth, crossed politely in front of its tummy. Its staff is the coat stand from the hall, on its tip a small moon lamp is still hanging by its cable. Where the face ought to be, it is so deep that one hears wind, and in it, high up, hang two buttons, large as windows, hot magenta, one on a loose thread, the brightest point. Everywhere in the coats there are pockets, thousands. In front of it, in the dust, stands a slipper. Checked, no sole left. He has been afraid for fifty years. He is too tired for it now. Low camera looking up, three-quarter view, whole body, all of the hat, the spread cloak and the staff in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Whose are you, actually? he asks. The buttons turn toward him. Nobody has ever asked. I do not know, it says, I was left hanging. He came home in the evening, he hung me here, so carefully, he always smoothed down my shoulders. In the summer he moved away, and it was much too warm for a coat. I thought that if I stood quite still by the bed, somebody would say: oh, there you are. The slipper comes closer. He knows that smell: pipe, rain, peppermints. I was his too, he says. The left one. It bends down, all the coats rustle. It puts him in the innermost pocket. There is somebody in there already, checked, warm: the right one. The light goes on. There is only a coat hanging there. It is smiling. The enemy says that it does not fit him. It is so very sorry about that.


### 9.8 Cosmic (Pizza)
**The hat has landed. It is a flying saucer. It has borrowed a cow. The cow would like to go again.**

**Colours:** hull navy #17205E, beam white #FFFFFF, ray cyan #5CE6FF, meadow mint #8FE3B0, warning rose #FF7FA8.

**Everyday moves:** Idle: hovers a hand's breadth above itself. Walk: crooked lines in the corn. Run: zip; is behind the barn; zip; is in Peru. Eat: beams it up; cheese pulls threads as far as the moon.

**Moment it gains the mutation (30 frames):** Its hat hums; it holds on to it; it hums louder; the feet leave the ground (1-12); all round the brim small lamps come on, one after another, ding, ding, ding; the cap goes flat, navy, silver, a glass dome on top with somebody in it (13-18); a beam falls down, white, cyan at the edge; it stands in it, floating a little, its cheeks go up; a cow floats past; good evening; good evening; it lifts its hat; the hat flies off without it; it comes back; it forgot something (19-30).

**Its powers:** Leaf Whip becomes the beam, two of them, from the left and from the right. The enemy is up. He is given a leaflet, an ice cream, a badge. He is set down again, on the wrong farm. Cheese Wall and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it an upright egg that wears a wide round hat pulled down low, with light shining out from under the brim, and change the rest as described. The shell is of smooth navy metal with rivets, a round window, and on it, as a hat, sits a flying saucer, flat, silver-blue, with a ring of small lamps round the brim and a glass dome. It is standing in the middle of a cornfield by night, all round it the ears have been pressed down in circles, spirals, a beautiful pattern, only at one side there is written: SORRY. Out from under the brim falls a beam of light, wide, star white, cyan at its edge, the brightest point, on to the grass in front of it, and in the light float daisies, a bucket, a milking stool. Next to it, just outside the beam, stands a cow. Black and white, a bell round her neck, a daisy in the corner of her mouth. She has stood on this meadow for eleven years. She knows every blade of grass, they are green. She looks at the sky every night. She has already packed: it is a second daisy. Low three-quarter view, the whole egg and its hat in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* She lays one hoof in the light. It gets quite light. She moos, very quietly, only so that nobody in the shed wakes up. Hatch: the lamps run in a circle, faster, the saucer takes off, spins, pling, the shell opens like a lift, a ramp unfolds, and the baby is standing there, with a clipboard: one adult, one window seat?

**Baby**
> Redesign the little creature in image 1. Keep it a tiny round creature standing on two very short legs, with small arms, a face with huge friendly eyes and a round hat twice as wide as its body, and change the rest as described. Cute and funny. The baby is doing a very serious scientific experiment. It is on the slide. A chubby little visitor from space, navy with silver knees, round mint-green cheeks, enormous shining eyes, a flying saucer as a hat with lamps round it, from which a small beam always falls down on itself, so that it hovers a bit. It has got a white coat on and a checklist: EARTH, DAY 1. It is on a playground at midnight. It has beamed up everything that it needs for its research: a swing, a pigeon, a chimney sweep's hat, half a sandpit, eleven garden gnomes, they are all floating round it, and it is holding a guinea pig up to its ear, listens, writes down: ANSWERS NOTHING. VERY CLEVER. The cow is sitting at the top of the slide with sunglasses on, all four legs in front of her. She has filled in the form in the column EXPERIENCES: more. The white-cyan beam from its hat, exactly round the two of them, is the brightest point. Eye-level three-quarter view, whole creature from the hat to the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* In the morning everything has got to be back exactly where it was. It has made a drawing of it. The swing is hanging on the church, the gnomes are sitting on the swing. The pigeon has got the hat on. Good, it says, ticks it off. The cow has stamped herself on the hand, so that she can get in again.

**Grown**
> Redesign the young knight in image 1. Keep it a slim upright creature on two legs with a wide round hat, a breastplate, a short cloak, a big round shield on the left arm and a long staff in the right hand, and change the rest as described. Clever and dangerous. We come in peace, it was to have said. It has got the piece of paper the wrong way up. A slim knight in navy metal and silver sinks out of the clouds over a city, upright, arms folded, in a pillar of light, its hat is a flying saucer as wide as a stadium, turning, thousands of lamps, windows go out all round. Its cloak is starry sky that it has brought along, on the shield, a round radar, green dots are running about, that is us, its staff ends in a fork from which rings of light are humming, and whatever they hit is floating: buses, a football match, with the ball, a cathedral upside down, the river, in one piece, with ducks. Behind it, out of the hole in the clouds, there come more, hats, hundreds, large ones, small ones, one bowler. The beam from the middle of its hat, white, dazzling, cyan at the edge, bores straight down into the street, the brightest point. In the glass dome, both hooves on the steering wheel, sits the cow. Low three-quarter view, dynamic pose, whole body, hat, shield, staff and both feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* It lifts its hat to the enemy. The hat keeps on going up, and he with it. He kicks his legs. Up there somebody mint-coloured bends over him with a torch: does it hurt here? No. Here? No. They write everything down. They put a sticker on him: TAKEN GOOD CARE OF. The cow signs it.

**Apex**
> Redesign the great warden in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright guardian with three wide round tiers on its head one above another, a kind old face, a cloak that reaches down to the ground and a tall staff with a light at its tip, and change the rest as described. Huge and overwhelming. They have looked for so long whether there is anybody else out there. So have we, it says. It is so embarrassing: we were both waiting for the other one to say hello first. A guardian from between the stars has knelt down behind the hills, so tall that its knees are standing in two countries, navy, silver, on its head three flying saucers one above another, each as large as a town, lamps run round them like evening traffic, clouds hang on the lowest one like a fringe. Its face is broad and mint-green and rather shy. Its cloak is the Milky Way, the hem lies in the lake. Its hand rests on the meadow, open, palm upward, as one does with animals that one does not want to frighten. In the other it holds the staff, very thin, right up into the dark, on its tip its home is glowing, a star, white, cyan at the edge, the brightest point, and from it a fine beam comes down as far as a cowshed. All the people are standing in the field in pyjamas. Nobody dares to. On its thumb is standing a cow, rather old, spectacles, two hundred stamps on her hide. Low camera looking up, three-quarter view, whole body, all of the hat, the spread cloak and the staff in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* She is the only one who has been to both. They are all right, she says to the giant, in moo. They are all right, she says to the people, in moo. Nobody understands her, and yet it gets quieter. A small girl in wellington boots climbs over the fence, walks right across the whole field, and lays something in the giant hand: a daisy. It looks at it for a very long time. It has nothing like that. It has got eleven thousand worlds, on none of them has anybody ever given it something. It lifts its hat, all three; it gets as light as day. Hello, it says. They say it all together, for eight billion people it is a very quiet word. The enemy asks whether they have also got a toilet.


### 9.9 Prismatic (Energy Soda)
**A hot-air balloon. It only wanted to lift its hat. The hat took it along.**

**Colours:** red #FF2D3E, orange #FF9119, yellow #FFE423, green #1AD96A, blue #1F89FF, violet #A53BFF, white #FFFFFF.

**Everyday moves:** Idle: tugs at the rope. Walk: the toes only just touch. Run: with the wind; it is not up to it. Eat: hot air; tells stories.

**Moment it gains the mutation (30 frames):** It lifts its hat; the hat does not come back down (1-12); it holds on to it with both hands; its feet leave the ground; its hat swells up, larger, larger, stripes run down from the tip: red, orange, yellow, green, blue, violet (13-18); FFFFFF, a flame, white, at its heart; ropes, a basket round its tummy, sandbags; it looks down: we are getting smaller; it waves; it is so beautiful up here; there comes a church tower; good day, it says (19-30).

**Its powers:** Leaf Whip becomes two ropes with hooks, one from the left, one from the right. The enemy is hanging in the basket. He is afraid of heights. He may hold its hand. Sugar Rush and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it an upright egg that wears a wide round hat pulled down low, with light shining out from under the brim, and change the rest as described. The shell is woven like a balloon basket out of golden wicker, with leather edges, small sandbags are hanging all round it, and above it, held by ropes, sits a big round silk hat in clean stripes, red, orange, yellow, green, blue, violet, it is full to bursting and pulling upward so that the egg only just touches the grass with its tip. Between the basket and the hat burns a little white flame, all the colours at its edge, FFF, the brightest point, somebody in the basket is reaching for the lever. A meadow in the early morning, dew, an entire village in Sunday clothes, a brass band. In front of it in the grass sits a sandbag. A small, brown, chubby one with a string round his neck. He has got a ticket. He has flown on eleven voyages. He knows clouds from below. For as soon as it gets beautiful, somebody always says: we have got to get lighter. He has never yet seen where they arrive. Low three-quarter view, the whole egg and its hat in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* This time I have brought a parachute, says the sandbag. The flame gets a little smaller, it has heard that. Hatch: FFFFF, the ropes tighten, the village throws up its hats, the basket opens at one side like a door, and the baby pulls him in with both its hands by the string. It hangs a sign on him: CAPTAIN. One does not throw captains out.

**Baby**
> Redesign the little creature in image 1. Keep it a tiny round creature standing on two very short legs, with small arms, a face with huge friendly eyes and a round hat twice as wide as its body, and change the rest as described. Cute and funny. The baby has blown itself up a bit. Now it is on the ceiling. A chubby little creature in a wicker basket like a pair of trousers with braces, its hat is a striped balloon, red, orange, yellow, green, blue, violet, as round as a ball, its cheeks are too, for it is holding its breath. It is hanging under the ceiling of a very elegant glass shop, upside down, feet against the chandelier, on tiptoe. Beneath it stand ten thousand glasses. The owner, white as his shirt, is holding up a bed sheet, his wife is standing on his shoulders, on hers stands the apprentice with a butterfly net. It only has to breathe out, very slowly. It is looking at us, its eyes crossed, it has got to laugh, a tiny little bit is already coming out at the corner of its mouth, pffft. The sandbag is hanging from its foot by his string and makes himself as heavy as he can. The white flame between its hat and its head, sparkling with every pure colour, is the brightest point. Eye-level three-quarter view, whole creature from the hat to the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Pffffffrrrrrrrrrt. To the left, to the right, through the lamp, twice round the owner, out of the letter box. Silence. All ten thousand of them are still standing there. The owner breathes out. Ting.

**Grown**
> Redesign the young knight in image 1. Keep it a slim upright creature on two legs with a wide round hat, a breastplate, a short cloak, a big round shield on the left arm and a long staff in the right hand, and change the rest as described. Clever and dangerous. Wind force eleven. Everybody hold on to something. It is holding on to you. A slim knight swings on burning ropes under a gigantic striped balloon through a thunderstorm, red, orange, yellow, green, blue, violet, each of the strips of silk hard and clear like glass, it has taken off its hat, one could say, only that the hat is as large as a cathedral and is roaring. The breastplate is wicker and brass, the cloak a torn flag of all colours, its shield a compass as big as a cartwheel, its staff an anchor on a chain, it whirls it round, it tears weathercocks, bridges, a whole circus with it up into the air. All round it, out of the black clouds, more balloons are breaking, a rooster, a teapot, a dragon with eleven heads, each head is a different colour, all of them spitting. Between the hat and its fist the burner roars, a white column of fire with all the pure colours at its edge, the brightest point. The sandbag stands at the edge of the basket in a leather cap. Low three-quarter view, dynamic pose, whole body, hat, shield, staff and both feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* It lifts its hat to the enemy. The enemy goes up as well, he had been standing on the rope. We have got to get lighter, says the sandbag, with great pleasure. He has been waiting eleven years to say that sentence. He looks round. He looks at the enemy.

**Apex**
> Redesign the great warden in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright guardian with three wide round tiers on its head one above another, a kind old face, a cloak that reaches down to the ground and a tall staff with a light at its tip, and change the rest as described. Huge and overwhelming. It can go everywhere that the wind wants to. It has never been able to stay. A guardian of silk and light floats over the evening world, so large that its shadow covers three valleys and colours them in, for the sun is falling through it: three gigantic round balloons one above another, stripes, red, orange, yellow, green, blue, violet, shining like church windows, ropes like rays, its cloak is of all the flags of the countries over which it has flown, knotted together. Its face is wind-tanned, laughing wrinkles. The basket is as large as a village, beds of flowers, washing, a school. Its staff is an anchor, golden, it has never touched the ground. Above its heart the flame burns, white, all the pure colours at its edge, FFF, and it is getting smaller, one can hear that, the brightest point. For there is hardly any gas left, and below them there is only sea now, black, from edge to edge. They have already thrown out: the beds, the piano, the school. On the edge of the basket stands a sandbag. His string has been mended seventeen times. He is heavy. He is the last one. Low camera looking up, three-quarter view, whole body, all of the hat, the spread cloak and the staff in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* I can swim, he says. He cannot swim. He is a sandbag. He looks down only for a moment. I have got to see so much. It has got hold of him by the string. No, it says. It takes its hat off, the topmost, cuts through the ropes, it is the most beautiful one, red, it sails away. Then the second. They are falling. The water comes. It is holding him very tight. It bumps. It is quiet. There is something crunching. It is sand. It is an island, very small, exactly under them, nobody had been able to see it. The sandbag looks at the ground for a very long time. They all look like me, he says. The anchor falls. It holds. Here, says the giant, one could stay. The enemy wants to know when it goes on. He has got a return ticket.


### 9.10 Celestial (Dragon Fruit)
**The Sandman. Every evening it puts eight billion people to bed. There is only one who cannot sleep. That is it.**

**Colours:** dream gold #FFDF8A, cloud cream #FFF9EA, dusk blue #A7C9F4, nightcap rose #F7BFD0, slipper plum #7D6BA6.

**Everyday moves:** Idle: yawns; it does not count. Walk: on tiptoe; in socks. Run: time zones. Eat: warm milk; at the bottom of the cup there is always sand.

**Moment it gains the mutation (30 frames):** It has got something in its eye; it rubs it; golden sand (1-12); it yawns, so wide that one sees tomorrow; its cap falls over, soft, long, a nightcap with a bobble and stars on it; a dressing gown of cloud, slippers, two small wings (13-18); a sack on its back, heavy, glowing, a halo like the moon behind mist; it reaches in, blows across its hand, gently: the front row falls asleep; the second one; the lamp; somebody snores; it looks at us; it is very quiet now; it is wide awake (19-30).

**Its powers:** Leaf Whip becomes a lullaby with two verses. The enemy manages the first one. He has got a cuddly cloth, one had not known that. Nobody is going to say anything. Dragon Breath and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it an upright egg that wears a wide round hat pulled down low, with light shining out from under the brim, and change the rest as described. The shell is a sack of soft cloud-coloured cloth, plump, tied up with a golden cord, small sewn-on stars, two tiny wings, and on it, pulled down low, sits a rose-coloured nightcap, the tip hangs over with a bobble. It is standing on the window sill of a child's room, at dusk, the curtains are moving, behind it is the whole evening sky with the first star. At the seam it has got a very small hole, there golden sand trickles out, glowing, a thin thread, warm, the brightest point, on to the sill, down to the floor, and wherever it lands something is asleep: a fly, a toy car, the cat, in the middle of a jump. In front of it, all by himself, stands one single grain of sand. Golden, round, with arms and legs and enormous wide-open eyes. All the others fly every night, and land in somebody's eye. He has always fallen off beforehand. He has not got the faintest idea what that is like: tired. Low three-quarter view, the whole egg and its hat in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* Are you asleep? he asks the egg. No, says the egg. Me neither, says the grain. It is quiet for a bit. And now? Hatch: the cord comes undone, all by itself, a sigh, warm and golden, the whole house falls asleep, also the staircase; and the baby sits there in its nightshirt, hair standing up, pulls the grain up on to the cap, and whispers: shall we play something?

**Baby**
> Redesign the little creature in image 1. Keep it a tiny round creature standing on two very short legs, with small arms, a face with huge friendly eyes and a round hat twice as wide as its body, and change the rest as described. Cute and funny. The baby is putting everybody to bed. It is first of all itself in the bed. A chubby little sleep-bringer with cloud-cream cheeks, a nightcap that is three times as long as it is, a nightshirt with stars, one slipper, tiny wings, a much too big sack behind it, there is a trail of golden sand leading through the entire flat. It has done it: Dad is asleep, standing up, toothbrush in his mouth, Mum with her head in the fridge, the dog on the lamp, the goldfish on his back, with a tiny quilt. Only the child for whom it came is not. He is sitting there in his bed, bright as a button, and it is reading to him, it is already the fourteenth book, it is having to hold up its left eyelid with one finger. Its right one is already asleep. Its head is tipping forward. The child is just pulling the blanket up over it. The wide-awake grain of sand is turning the page. The golden light out of the open sack is the brightest point. Eye-level three-quarter view, whole creature from the hat to the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* And then? asks the baby, with its eyes shut. And then the dragon was very tired, reads the child. He is reading it really well. Rrr, says the sandman. The child creeps out of bed, very softly, puts on the slipper, picks up the sack. Somebody has got to do it.

**Grown**
> Redesign the young knight in image 1. Keep it a slim upright creature on two legs with a wide round hat, a breastplate, a short cloak, a big round shield on the left arm and a long staff in the right hand, and change the rest as described. Clever and dangerous. There is a nightmare in your room. It has just knocked. Now it is sorry. A slim guardian in a flying dressing gown of cloud and gold crashes through the wall into a dream, rose-coloured nightcap streaming like a banner, wings wide open, its shield is the full moon, its staff is a gigantic golden spoon for stirring warm milk, and it is stirring the darkness: it is getting lighter, sweeter. In front of it rears up everything one is afraid of at night: a teacher with eight arms, stairs without an end, a very big spider, a clown as large as a house, an exam in the wrong subject. The storm of golden sand from its sack hits them, a wave, glittering, as high as the sky, and whoever it touches gets round, soft, gets a bobble hat: the clown is already sucking his thumb, the teacher is snoring on all eight. In its hand burns a small night light, white gold, dazzling, it cuts through the black like a sun, the brightest point. The grain of sand is riding on the spoon, his eyes wide open, singing at the top of his voice. Low three-quarter view, dynamic pose, whole body, hat, shield, staff and both feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* It lifts its nightcap to the enemy. I am not tired at all, says the enemy. Of course not, it says. You only shut your eyes for a moment, like this, and then we will fight. Fair enough, he says. That was on Thursday. It has put a pillow under him.

**Apex**
> Redesign the great warden in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright guardian with three wide round tiers on its head one above another, a kind old face, a cloak that reaches down to the ground and a tall staff with a light at its tip, and change the rest as described. Huge and overwhelming. It knows everybody's face when nobody is looking. They are all beautiful then. It has never been able to tell anybody. Over the sleeping Earth, on a cloud, sits a guardian of light and evening, so great that it can put its arms round all of it, cloud, cream, gold, three soft nightcaps one above another, long, their bobbles hang down among the stars, two large quiet wings lie like a quilt over the dark side of the world, their hem is just reaching a new country, there a lamp is going out. Its cloak is of all the lullabies there are, one can see it humming. The face is dear and grey, rings under its eyes as deep as lakes: it has not slept since there has been night. Its staff is leaning against the moon, on it hangs a lantern, white gold, warm, the brightest point. The sack in its lap is empty. For everybody, the kings, the crocodiles, the night nurses who are home in the morning. There was exactly enough. There was never any over for it. Only right at the bottom in the seam sits one more. He is round and golden and has got enormous eyes. He has always fallen off. Low camera looking up, three-quarter view, whole body, all of the hat, the spread cloak and the staff in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* Are you asleep? he asks. No, says the great one. Me neither. They have asked each other that every evening for as long as there have been evenings. He looks at it. He has never got anybody to sleep, he does not know how that goes. He climbs up, over the sleeve, the beard, on to its cheek, sits down in the corner of its eye and starts to tell it something, only what there was today: a dog who ran in his sleep, a child who said the word snow for the first time. The voice gets quieter. He is yawning. He is quite astonished: so that is it. The great one breathes out, long, warm, over all the countries. On that night there is somebody else who draws up the blanket on the world. It is the world itself. It is trying to be very quiet. Then the enemy asks if anybody is still up.


## 10. Build notes
- **Order:** normal Apex, Grown, Baby, Egg first, then mutations. No image, no model: I need your picture of each one before I build it.
- **Rig:** the same `Master_Biped` as 004, 007, 008, 011 and 019. Nothing new to make. The four wing bones carry the two halves of the cloak: Wing1 from the shoulder to the hip, Wing2 the hem. They swing by about 20 degrees and never through the legs.
- **The hat comes off:** the cap is its own mesh on HeadBone, with a finished round head below it. For the greeting the clip leads LeftHand to the brim, and a script moves the cap up by a head's height, tilts it by 25 degrees and sets it down again. With the Apex only the topmost of the three caps is lifted.
- **The cue, hat up:** frames 1 to 6, the same in all mutations: ball, toe, clay helmet, top hat, hood, saucer, balloon, nightcap. The gills light up brightly while it is raised, so that it can be seen from every side.
- **What is under the hat:** three small meshes are enough for the game: cat, sandwich, second hat. A script picks one at random. Everything else is only in the pictures.
- **Shield and staff:** separate meshes on LeftHand and RightHand. While it lifts its hat, the shield stays on the forearm. In the mutations they are swapped.
- **The big mushroom of the ultimate** and the bowing forest are effects, not part of the model. Players standing nearby are never lifted up.
- **Model:** 3D shape from your `_Clean` image, cleaned in Blender to the triangle limits in section 2, painted texture plus a glow map. Mutation pieces count toward the limit. The gills under the cap are painted, only the rim is modelled.
- **Do not mix up:** the Overgrown mutations of other creatures also have mushrooms. This one always has the clean red cap with white spots, a cream stem and the hat gesture.
- **Everybody stays unhurt:** foes get a bow tied on, are carried off, buttoned up or put to sleep.
- **Real things:** the clay guards are an idea of our own in the style of very old clay statues. Show no real emperor, name or writing.
- **Words in the pictures:** image tools often spell badly. If the writing on a sign goes wrong, write: "Remove the text from the sign. Keep everything else identical."
- **Swarms:** birds, socks, clay guards, hats and spores are at most 12 small pieces at the same time, half of that on phones. The rest is painted on.
- **Black mutation:** Voidtouched needs a bright edge on the texture or a `Highlight`, or the shape is lost on a dark arena. Its light switch joke is only in the pictures: never turn the player's screen dark and bright.
- **Effect size:** Egg shows the core only, Baby one funny accident, Grown one floor or drawing effect, Apex everything. Lower the particles on phones.
- **Bright light:** keep full-screen white under a quarter of a second and never flash quickly several times in a row, above all with Prismatic and Mecha; it can be dangerous for some players.
- **Timing:** about half a second of wind-up, brightest in the first quarter, quick fade. The largest flash belongs to evolution, gaining a mutation and the ultimate.
- **Not tested yet:** no image, model, sound or animation has been made from this file. The lifted hat and the cloak on the wing bones are ideas that have to be built. Only the effects in section 11 are built.

## 11. Built VFX for every interaction
These effects exist: 101 for this creature, plus 40 for its 10 mutations. They are in `assets/vfx/creatures/CreatureVfx.rbxm`, and a picture of each is in [vfx/023_VFX.jpg](vfx/023_VFX.jpg) (mutations: [Mutations_VFX.jpg](../_SHARED/Mutations_VFX.jpg)).
17 are made for this creature alone; change them in `LineRecipes.luau`. Names with ^ are shared by Nature creatures and names with * by all creatures, in this creature's colours and shapes; change them in `Recipes.luau`. Shared foods and combos also play this creature's own twist on top. Then run `lune run BuildCreatureVfx`.
Not done yet: the game does not play them (a separate step), nobody has looked at them in Roblox Studio, and the pictures in `sprites/` need uploading, with their ids in `Sprites.luau`.

**Egg**

| Effect | What the player sees |
|---|---|
| EggAura | spores glow under the cap |
| EggWobble | the cap tips and puffs |
| EggTouch * | a soft ring and a few mushrooms answer the hand |
| EggHatch | the cap lifts off on a cloud of spores |

**Everyday**

| Effect | What the player sees |
|---|---|
| Idle | a spore floats up and blinks |
| Walk * | its own print glows and fades under each step, mushrooms jump up |
| Run | mushrooms pop up in its footprints |
| Jump * | a ring stays where it left the ground |
| Land * | dust ring and a small bounce of mushrooms |
| Happy | it tips its hat, a ring of toadstools |
| Bored * | it blows out a few mushrooms and watches them |
| EatBite * | mushrooms chip off at each bite |

**Growing**

| Effect | What the player sees |
|---|---|
| GainXp * | a few mushrooms fly into its chest |
| LevelUp * | its sign opens on the floor, mushrooms lift it in a pillar of light |
| EvolveBaby | it tips its hat to the whole arena |
| EvolveGrown | a leaf shield slams down, spores ring out |
| EvolveApex | a ring of forest shoots up, and bows to its warden |
| ApexAura | a fairy ring follows it |
| LearnPower * | mushrooms fly into its head and light up |
| GainMutation * | it goes dark, then bursts out in its new colours |
| EmpoweredGlow * | a bright outline of light and slow gold sparks that stay on |
| FavouriteFood * | hearts burst out with its mushrooms |
| RefuseFood * | a grey puff; the food bounces off |

**Player and base**

| Effect | What the player sees |
|---|---|
| Petted * | hearts float up |
| Placed * | its sign lights up on the floor under it |
| PickedUp * | a short trail of mushrooms from the floor |
| GiveMoney * | coins jump out of it |
| Stolen * | a red alarm ring and sweat drops |
| Saved * | a shield flashes, then hearts |
| Sold * | it turns into light and coins |
| Fused * | light is drawn in, a pause, then a huge flash |

**Swallowing a food**

| Effect | What the player sees |
|---|---|
| FoodBreadCrumb * | golden crumbs hop round its head; tiny mushrooms pop up to beg |
| FoodTaco * | a glowing taco shell snaps shut round it and rings; tiny mushrooms pop up to beg |
| FoodBanana * | it skids, a yellow streak under its feet; tiny mushrooms pop up to beg |
| FoodNoodles * | a noodle whirl winds round it; tiny mushrooms pop up to beg |
| FoodIceCream * | brain freeze: ice snaps shut on its head and pops off; tiny mushrooms pop up to beg |
| FoodHotSauce * | it turns red and fire shoots from its mouth; tiny mushrooms pop up to beg |
| FoodSushi * | two clean cuts cross in the air; tiny mushrooms pop up to beg |
| FoodPizza * | melted cheese drips and sets into a golden plate; tiny mushrooms pop up to beg |
| FoodEnergySoda * | fizz, lightning, and it shakes into a blur; tiny mushrooms pop up to beg |
| FoodDragonFruit * | it burps a curl of pink fire; tiny mushrooms pop up to beg |
| FoodLuckyTaco * | four-leaf clovers spin round it; tiny mushrooms pop up to beg |

**Finding a combo**

| Effect | What the player sees |
|---|---|
| ComboMix * | the foods circle its head and are crushed together; a fairy ring dances |
| ComboStreetFeast * | a night market lights up, plates land in a ring; a fairy ring dances |
| ComboSweetSlip * | a frozen banana slide carries it round; a fairy ring dances |
| ComboSnackBox * | a box of light bursts open full of snacks; a fairy ring dances |
| ComboSpicyTaco * | a burning taco races round it; a fairy ring dances |
| ComboFireRoll * | it curls into a black and red wheel of fire; a fairy ring dances |
| ComboPartyNight * | coloured spots, notes and confetti on the beat; a fairy ring dances |
| ComboTropicalInferno * | a volcano with palms erupts under it; a fairy ring dances |

**Own battle powers**

| Effect | What the player sees |
|---|---|
| PowerBasic | a bonk with the cap: boing |
| PowerFirst ^ | Leaf Whip: green lashes cut from both sides |
| PowerSecond ^ | Regrow: a garden opens under it and life flows back |
| UltimateCharge | threads of light run under the arena, everything grows |
| UltimateStrike | one gigantic mushroom, straight up |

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
| Enter | a mushroom grows, opens an eye, walks |
| Windup * | light gathers in its chest: the cue to dodge |
| Charging * | rising rings and sparks while it charges |
| DashIn * | speed lines and a ring behind it |
| DashAway * | a puff and a line of mushrooms where it was |
| DodgeStep * | a quick side streak |
| PerfectDodge * | time seems to stop: a bright ring and a clear flash |
| Counter * | it turns the blow round and throws it back as mushrooms |
| Hurt * | a hit star and flying bits |
| StrongHit * | a big gold hit star, cracks in the floor, flying mushrooms |
| WeakHit * | a small dull puff |
| Blocked * | a shield plate lights where it was hit |
| Clash * | two lights push against each other, sparks everywhere |
| SwapOut * | it turns into light and shoots up |
| SwapIn * | light falls down and it stands in it |
| KnockedOut | only the hat is left standing |
| Win | the forest band plays, spores glitter |
| Lose * | a small grey rain cloud |

**Status effects**

| Effect | What the player sees |
|---|---|
| StatusBurn * | flames sit on its back, smoke above |
| StatusStun * | mushrooms circle its head |
| StatusShield | a leaf shield and a ring of toadstools |
| ShieldBreak * | the shield cracks and falls as mushrooms |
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
