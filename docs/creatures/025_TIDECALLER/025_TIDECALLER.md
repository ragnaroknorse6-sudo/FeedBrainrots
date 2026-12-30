# 025 Tidecaller: complete creature file

Epic, Water. An axolotl who calls the sea. The sea always comes. All of it. It has no idea what "only a little" means.
Egg: Abyss Shell. Baby: Shellbib. Grown: Reefsinger. Apex: Tidecaller.
There is no reference picture of this one in the project folder; the looks here come from docs/DESIGN_BOOK.md. If you have a picture and it differs, the picture wins.

**Contents:** 1 Skeleton, 2 Stages, 3 Everyday animations, 4 Evolution, 5 Powers, 6 Food, combos and status effects, 7 How to make the images, 8 Normal look, 9 Its 10 mutations at all 4 stages, 10 Build notes, 11 Built VFX. The names of all its pictures, models and clips are in [RESOURCES.md](RESOURCES.md).

## 1. Skeleton
**Creature: `Master_Biped`, the same locked 22 bones as 004, 007, 008, 011, 019 and 023. No new bones.** It has no wings, so the four wing bones move its cloak of water.

```
RootBone                 whole body: surfs, sways, bows
└ HipBone                hips, belt of shells
  ├ SpineBone            chest, water core
  │ ├ HeadBone           broad smiling face, six coral frills, crown
  │ │ └ JawBone          mouth
  │ ├ LeftArm     └ LeftForearm   └ LeftHand      calling shell
  │ ├ RightArm    └ RightForearm  └ RightHand     staff, at the Apex the trident
  │ ├ LeftWing1   └ LeftWing2                     left half of the water cloak: shoulder, wave at the hem
  │ └ RightWing1  └ RightWing2                    right half of the water cloak: shoulder, wave at the hem
  ├ TailBone                                      flat swimming tail
  ├ LeftLeg       └ LeftShin      └ LeftFoot
  └ RightLeg      └ RightShin     └ RightFoot
```

| Stage | Bones it really uses |
|---|---|
| Baby | all except the wing bones; it sits more than it walks |
| Grown | all 22; the wing bones move two short fins of water on its shoulders |
| Apex | all 22; the wing bones move the great cloak |

**It cannot stop smiling, its signature joke:** an axolotl's mouth is built like that. It is furious: it smiles. It has stubbed its toe: it smiles. It is giving the most terrible speech in the world, with thunder, and it looks as if it had just got a puppy. Everybody says how nice it is. That makes it even more furious.
**The shell is ringing:** in its left hand it holds a big sea shell. When it puts it to its ear, the sea is on the line, and the sea likes to talk. It always calls at the wrong moment. If it whispers "a bit of water, please" into it, a wave is standing at the door.
**The water goes out, its signature cue:** before each attack all the water on the floor runs back to its feet, quite quickly, without a sound, and the ground is dry. That takes half a second. That is the player's cue to dodge: when the floor goes dry, do not stand there and look at the pretty shells.
**It grows back:** if a frill comes off, there is a new one a moment later. It hands out the old one as a souvenir.
**Egg: `Master_Egg`:** RootBone (wet sand, floor) and ShellBone (shell). The spiral opens as a second mesh at the hatch.
**Attachments:** GroundAttachment, ChestAttachment (water core and aura), MouthAttachment, LeftHandAttachment (shell) and RightHandAttachment (staff, trident). The egg has Ground and Chest only.
**Mutation parts never add bones.** Crowns, frills and hats follow HeadBone, collars and breastplates SpineBone, cloaks the four wing bones, tools the two Hand bones, belts HipBone, fins TailBone, shoes the Foot bones. Floating drops are separate small meshes moved by script.

## 2. Stages
| Stage | Model | Levels | Height | Shape | Character | Triangles |
|---|---|---|---|---|---|---|
| 1 Egg, Abyss Shell | Egg | before hatching | 3 | a thick spiral shell in the shape of an egg, turquoise, mother-of-pearl inside | one can hear the sea in it; it can hear us too | under 1,500 |
| 2 Baby, Shellbib | Stage1 | 1-4 | 2 | small round axolotl, coral-pink frills, a shell as a bib | splashes first | under 4,500 |
| 3 Grown, Reefsinger | Stage2 | 5-8 | 4 | slim upright axolotl, coral staff, two fins of water at the shoulders | sings beautifully, floods the front row | under 4,500 |
| 4 Apex, Tidecaller | Stage3 | 9-10 | 7 | tall sea ruler, crown of branching coral, golden trident, an immense cloak of a standing wave | mighty, angry, smiling | up to about 10,000 |

Heights are in studs and are my suggestion.
**Normal colours:** tide blue #1FA8C9, foam mint #B8FFF2, coral #FF7F6B, deep sea #0B3C5D, pearl gold #F3D9A0.
**Epic rule kept:** as with 006 and 007, one huge crest, here the crown of coral together with the water cloak, and it gets the budget of glow and movement. The body stays smooth and calm in blue and mint, so that the cloak shows. The wild effects belong to the mutations.

## 3. Everyday animations (30 frames per second)
Everything flows. The body stops, the cloak carries on for another 12 frames and slops over.

| Clip | Frames | Bones that carry it | Baby | Grown | Apex | Effect |
|---|---|---|---|---|---|---|
| Idle | 60 loop | frills wave, tail sways | sits in its own puddle, blows bubbles | hums; a small wave hums the second voice | the shell rings; it looks at it; it does not answer; it rings | bubbles through coral |
| Walk | 30 loop | hips sway, cloak follows | splat, splat, splat | glides on a thin film of water | walks slowly, the tide walks ahead and moves the chairs out of the way | its own print glows and fades, shells jump up |
| Run | 20 loop | Root low, arms wide | on its tummy, paddling | stands on its staff as if on a surfboard | the wave carries it, it stands on it with its arms crossed | it surfs its own wave |
| Happy | 45 loop | Hands, Root hops | splash with both hands, it is wet itself, it is astonished | a fountain out of all six frills | the sea throws it up in the air and catches it | splash with both hands |
| Eat | 50 | hands 1-12, Jaw 13-38, swallow 39-50 | dips it in the puddle first | wraps it up in seaweed, politely | the sea has already tried some; it is a bit salty | the food's own effect at frame 39 |
| Egg idle | 40 loop | ShellBone breathes | | | | one can hear the sea in it |
| Egg wobble | 24 | ShellBone | | | | a wave slaps out of the shell |
| Egg hatch | 30, `TriggerVFX` at 18 | ShellBone, spiral mesh | | | | the spiral uncoils and the sea comes with it |

**Battle clips (24 frames each):** in each of them the water runs back to its feet in frames 1 to 6.

| Clip | Motion | Marker |
|---|---|---|
| Ability_Free | dry 1-6, pokes with staff or trident 7-10, splash, wrings out the foe's cap for him 11-24 | `TriggerVFX` at 7 |
| Ability_Melee | dry 1-6, turns round once, the cloak hits like a wet towel 8-12, looks at the shell: not now 13-24 | at 8 |
| Ability_Ranged | dry 1-6, whispers into the shell 7-8, draws a ball of water out of it 9, throws it, spinning 10-14, says "thank you, bye" into the shell 15-24 | at 10 |
| Ability_AoE | dry 1-6, raises both arms 7, water climbs up it like a second skin 8-16, and slops down again 17-24 | at 8 |

## 4. Evolution
| Change | Animation | Effect |
|---|---|---|
| Egg to Baby (60 frames) | the shell rings; it stops; it rings 1-20; the spiral starts to turn, water runs out of it, more and more, much more than was in there 21-29; swap at 30: a puddle, twice its size; somebody is paddling out of it, very hard, forward, and is not moving 31-46; it stands up; the water comes up to its ankles 47-60 | the spiral uncoils, it paddles out of the puddle |
| Baby to Grown (75) | it finds a stick; it knocks on the floor with it: tock; nothing 1-12; tock; nothing 13-24; it sighs, leans on it 25-29; swap at 30: a column of bubbles shoots up beneath it, up to the ceiling, it is in there, turning, getting longer 31-52; the bubbles burst from top to bottom, plop, plop, plop, a slim singer stands there, coral grows out of the stick 53-66; it knocks once more, carefully: it is raining now 67-75 | one tap of the staff, a column of bubbles |
| Grown to Apex (90) | it lifts the shell to its mouth and calls, a single, very deep note 1-20; it waits; far away something answers 21-29; swap at 30: the tide comes, in a circle, round it, climbs, higher, one does not see it any more, only two lights 31-56; the water bends over at the top, stops there, foam at its edge, and is a cloak 57-70; it steps out of the wave, crown, trident, thunder; it makes the most terrible face that it can 71-84; it is smiling 85-90 | the tide circles it, climbs, and becomes its cloak |

A mutation keeps these moves and swaps in its own material, colours and gain effect.

## 5. Powers
| Power | Stats | Clip | What happens |
|---|---|---|---|
| Bonk (basic) | 30, no cooldown | Ability_Free | a poke with the trident, splash; there is a fish in the foe's collar |
| Splash Shot (element 1) | 100, 8 s | Ability_Ranged | a spinning ball of water bursts in a crown; the foe is so clean that nobody recognises him (`Orb_Comet`) |
| Tidal Rest (element 2, level 5) | heal, 15 s | Ability_AoE | water climbs round it and closes its wounds; one frill has grown back twice (`Aegis_Halo`) |
| Food and combo powers | from the food | Free, Melee, Ranged or AoE | use its colours #1FA8C9 and #FF7F6B, or its mutation's |
| Ultimate move | clip only, no power uses it yet | Ability_Ultimate 36f | it lifts its trident: the water goes out, all of it, up to the horizon 1-12; one sees the bottom of the sea, a wreck, a bicycle, seven wedding rings 13-18; the foe puts one on 19-21; it says into the shell: now 22-23; it comes back 24-31; the foe is sitting on a very high palm tree, he has got a starfish on 32-36 |

Strong against Fire and Magma. Weak to Nature and Electric. A Snowstorm helps it, a Heatwave hurts it.

## 6. Food, combos and status effects
It is Epic, so it eats the ten Common and Rare foods. **Legendary food is locked for it (your decision, 2026-12-29)**, and with it Genesis, Supernova, Eclipse, Nebula, Singularity and the combos Cosmic Diner, Starfall and Big Bang.

**What it does with each food. The effect fires on the swallow, frame 39 of Eat.** The built effect is the shared food effect, with a shell full of bubbles; the last column also says what the sea has to say about it on the shell phone. It smiles each time.

| # | Food | Power | Eating animation | Swallow, body and what the sea says |
|---|---|---|---|---|
| 1 | Bread Crumb | Crumb Toss | it swells up in its wet hand to the size of a loaf | golden crumbs hop round its head; the sea: can the ducks have some? |
| 2 | Taco | Shell Up | shell! It puts it to its ear | a glowing taco shell snaps shut round it and rings; the sea: hello? who is that? |
| 3 | Banana | Slip Kick | it slides out of its wet fingers, up, catches it with its mouth | skids on the film of water, for a long time; the sea: whee |
| 4 | Noodles | Slurp | swims in the bowl and slurps from inside | a noodle whirl winds round it like seaweed; the sea: slurp yourself, I am eating |
| 5 | Ice Cream | Frost Jab | salts it | its puddle freezes, it is standing in it; the sea: that tickles |
| 6 | Hot Sauce | Pepper Burst | all six frills stand up straight | steam out of the frills, whistling on six notes, fire shoots out; the sea: I am coming! No! Yes! |
| 7 | Sushi | Blade Roll | looks at it; puts it back in the water; pats it; nothing; it was already cooked rice | two clean cuts, the ball of water falls into four slices; the sea: I knew him |
| 8 | Pizza | Cheese Wall | soggy; it likes it soggy | cheese drips and sets into a golden plate; the sea: with anchovies, I hope not |
| 9 | Energy Soda | Sugar Rush | shakes it; opens it; is the fountain | bubbles everywhere, it is a foam bath; the sea: hihihihihi |
| 10 | Dragon Fruit | Dragon Breath | thinks it is a relative with frills, greets it | burps a pink fire bubble that floats up and pops; the sea: bless you |

Lucky Taco (from the pack, no power): for a whole day it is allowed to look angry. It stands in front of the mirror and frowns. It is so happy.

**Combo unlock (45 frames): the foods circle its head 1-14, the cloak folds up round them into a big shell of water at 15; one sees them swimming in there, faster, a whirl 16-30; the water runs back, dry floor 31-33; it opens and the effect comes out, the tide comes in to dance 34-45.**

| Combo | Foods | What it does | Effect |
|---|---|---|---|
| Street Feast | Taco, Noodles | orders "only a small glass of water" | a night market lights up, plates land in a ring |
| Sweet Slip | Banana, Ice Cream | has brought its own wave for the slide | a frozen banana slide carries it round |
| Snack Box | Bread Crumb, Taco, Banana | the box floats; now it is a ship | a box of light bursts open full of snacks |
| Spicy Taco | Taco, Hot Sauce | wants to put it out; the sea overdoes it | a burning taco races round it |
| Fire Roll | Hot Sauce, Sushi | sets it on a wave: a paddle steamer | a black and red wheel of fire |
| Party Night | Pizza, Energy Soda | sings; everybody has got wet feet and does not care | coloured spots, notes and confetti on the beat |
| Tropical Inferno | Banana, Dragon Fruit | lies in the surf with a coconut, smiling, really this time | a volcano with palms erupts under it |

**Status effects (animation of the body, then the effect):**

| Status | Body | Effect |
|---|---|---|
| Burn | hisses, is a steam bath; two people sit down next to it with towels | flames on its back, smoke above |
| Stun | the frills hang down on the left, stand up on the right | shells circle its head |
| Shield | rolls itself up in the cloak, looks out at the top | a shell of water, a shell of coral |
| Heal | plop, a new frill; it shows it round | plus signs rise in a ring of light |
| Boost | its puddle starts to boil | arrows climb round it and its core burns |
| Cleanse | picks up the edge of the sea and washes its face with it | a wave washes the flames off, they hiss out |

## 7. How to make the images
Every prompt is complete: paste one, get one image. Save each picture in `images/` with the name in [RESOURCES.md](RESOURCES.md), for example `025_Stage3_Frozen.png`.
1. **Normal look first (section 8).** These prompts need no reference picture. Start with the Apex, choose the one you love, then attach it as image 1 for the Grown, Baby and Egg and add: "The same creature family as image 1."
2. Fix one thing per message, for example: "Make the crown of coral twice as tall. Keep everything else identical."
3. **An axolotl, not a dragon and not a mermaid.** If it is wrong, write: "Make it an axolotl: broad flat head, wide gentle smile, small round eyes set far apart, three feathery frills on each side of the head, smooth skin, flat tail. Keep everything else identical."
4. **Water you can grab.** If the cloak is only spray, write: "Make the cloak one solid sculpted wave like thick blue glass, with a clear edge of foam. Keep everything else identical." Spray cannot be turned into a model.
5. **Then the mutations (section 9).** Attach your finished normal picture of the same stage as image 1. This keeps it the same creature in all ten.
6. When you love one, paste this in the same chat to get the picture I build from. Its name ends in `_Clean`:

> Show exactly this creature again as a model sheet for a 3D artist: seen straight from the front, standing upright, arms held out to the sides at an angle, fingers visible, legs apart, cloak hanging open behind the arms, tail visible at one side, mouth closed. Keep every shape, ornament, colour and surface pattern identical. Show only the solid creature with empty space around it: no other animals, nothing in its hands, no detached pieces, drops, bubbles, spray, beams, mist or floor water; the cloak is one solid shape with clear edges. Even neutral studio light, plain mid-grey background.

(For an egg, replace the pose words with "upright on a plain floor".) Then ask once more: "Show only its shell and its staff side by side, plain mid-grey background." They become separate meshes.

## 8. Normal look

**Egg: Abyss Shell**
> Design a creature egg for a video game, the egg of a sea ruler. A thick, heavy sea shell in the shape of an egg, wound in one single great spiral from the bottom to the tip, turquoise and deep blue on the outside with coral-red ribs, inside it is shining mother-of-pearl. It is standing on a wet beach early in the morning, and out of its opening glows mint-coloured light, soft and moving, the brightest point, a thin stream of water is running out of it, over the sand, down to the sea, and the sea is stretching out a small wave toward it, like a hand. In front of it in the sand lies a bottle. A small green one with a cork, there is a letter in her, she is very sandy, barnacles, she has been under way for a hundred and four years. She has got no idea who the letter is for. It has got wet, one can only still read: DEAR. She has asked everybody. She is just drawing breath. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong turquoise and coral rim light, deep sea blue background.

*Animation and VFX:* Hello? says somebody in the shell. The bottle looks round. Is that for me? Hello! says somebody. This is the sea, wrong number, sorry. It rings again at once. A wave slops out over both of them. It is laughing.

**Baby: Shellbib**
> Design a baby axolotl for a video game. Cute and funny. A small, round, sky-blue axolotl with a mint-coloured tummy, a wide smile from one cheek to the other, tiny eyes, very far apart, six fluffy coral-pink frills, a scallop shell tied round its neck as a bib. It is sitting in a washing-up bowl in the middle of a living room. It had only whispered into its shell that the bath water was a bit low. Now it is looking to the side, very slowly, still smiling, for in the doorway stands the sea. All of it. It has come up the stairs, it has wiped its feet, it is standing there as a wave right up to the ceiling, with seagulls, a fishing boat, a whale who has bumped his head, and it is waiting whether it may come in. The grandfather in the armchair has pulled up his feet. The green bottle is floating in the bowl and has got a tea cosy on. The mint light in the shell in its little hand is the brightest point. Eye-level three-quarter view, whole creature from the frills to the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong turquoise and coral rim light, deep sea blue background.

*Animation and VFX:* It holds up two fingers, quite close together: only that much. The sea looks at the fingers. It nods eagerly. It had understood that. It comes in, all of it. The baby is smiling. It has not got another face.

**Grown: Reefsinger**
> Design a young axolotl singer for a video game. Clever and dangerous. A slim, upright axolotl in shining turquoise stands with one foot on the crest of a breaking wave, as high as a house, in the middle of a harbour town, six long coral-red frills blow like a mane, two fins of clear standing water at its shoulders, sharp like wings, its flat tail steers. In its right hand it is whirling a staff of branching coral, and round its tip a ball of water is spinning, so fast that it hums, mint light in its core, the brightest point, drops shoot off it like glass splinters. All round it the whole wave is full: fish with their mouths open, sea horses, an octopus on four violins, they are singing, the panes in the windows are shaking. It has sung a note so high that all the seagulls have got a perm. It is boiling with rage, one can see it by its fists. It is smiling. The bottle is riding along on its staff, with a tiny life belt on. Low three-quarter view, dynamic pose, whole body, frills, staff, tail and both feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong turquoise and coral rim light, deep sea blue background.

*Animation and VFX:* The floor goes dry. I am going to destroy you! it roars. Oh, how sweet it is, says the enemy, did you see that smile? He turns round to the others. Splash. Now he is smiling as well, he has got a clown fish in his mouth.

**Apex: Tidecaller**
> Design a great axolotl sea ruler for a video game, the key art of a final boss pet. Gigantic, mighty and overwhelming. Out of a stormy night sea, between black clouds and lightning, rises an axolotl as high as a cliff, deep blue, mint-coloured light runs in lines over its skin, on its head a crown of branching coral, red and gold, like a forest, with pearls as large as moons, six long frills stream like flames. Behind it, from its shoulders to over the clouds, stands its cloak: one single wave, standing still, clear as blue glass, foam on its edge, one sees whales in it, a sunken city with lit windows, shoals of silver fish. In its fist it holds a golden trident, the storm is turning round its points, at the middle one stands a drop, no larger than a head, mint-white, blazing, the brightest point. It has got its other hand raised, it is commanding the sea. It has got a terrible frown. It is smiling, warm and wide like somebody whom one would like to have as a grandma. Down there on its little finger sits a green bottle. Low camera looking up, three-quarter view, whole body, all of the crown, the spread cloak and the trident in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong turquoise and coral rim light, deep sea blue background.

*Animation and VFX:* The shell is ringing. In the middle of the storm. It looks at it. Do pick it up, says the bottle, he does not mean any harm. It sighs, lightning, puts it to its ear. Yes. Yes, I am eating enough. No, a scarf is not necessary. Yes. The bottle has uncorked herself. She has kept looking at the letter. Dear, it says. After that it is empty, she sees that now; somebody did not know how to go on. I love you too, says the ruler of the seas, very quietly, into the shell. The bottle puts the cork back in. That was it.

## 9. Mutations
The creature gets the mutation from its first serving of the food, or from a lucky roll. It keeps the mutation and the power, and the mutation grows with it. Each one has a shared set of moves, colours and a gain moment, and then its own look and its own animation at every stage.

| # | Mutation | Food | Power from that food | Idea |
|---|---|---|---|---|
| 1 | Overgrown | Bread Crumb | Crumb Toss | The office plant. Eleven people water it. Each of them thinks that nobody else does. |
| 2 | Gilded | Taco | Shell Up | Still or sparkling? The bottle costs nine hundred. It is tap water. But what a tap. |
| 3 | Toxic | Banana | Slip Kick | The smoothie. It is very healthy. Celery, kale, spirulina, and something that is still moving. |
| 4 | Ancient | Noodles | Slurp | It was the first who ever came out of the sea. It only wanted to have a look. Now there are Mondays. |
| 5 | Frozen | Ice Cream | Frost Jab | An iceberg. You only ever see the tip. The rest is very shy. |
| 6 | Mecha | Hot Sauce | Pepper Burst | The dishwasher. Who put the bowls in like that? Get out. All of you. It is going to do that again from the beginning. |
| 7 | Voidtouched | Sushi | Blade Roll | Hold the shell to your ear. You hear the sea. That is not the sea. That is somebody breathing. |
| 8 | Cosmic | Pizza | Cheese Wall | The universe is an aquarium. Somebody changes the water on Sundays. Please do not tap on the glass. |
| 9 | Prismatic | Energy Soda | Sugar Rush | The water balloon fight. There were two teams. Now there is it. |
| 10 | Celestial | Dragon Fruit | Dragon Breath | When you learned to swim, there was a hand under your tummy. It let go a long time ago. You just did not notice. |

### 9.1 Overgrown (Bread Crumb)
**The office plant. Eleven people water it. Each of them thinks that nobody else does.**

**Colours:** rubber-plant green #1E8A4C, glow lime #CBFF3F, wet clay #B5623C, note yellow #FFE45C, office water #6FC7D9.

**Everyday moves:** Idle: drips. Walk: with its saucer. Run: somebody is coming with a can; too late. Eat: cold coffee; Kevin's; every day.

**Moment it gains the mutation (30 frames):** It is a bit thirsty; it says so into its shell, very quietly (1-12); a watering can comes; thank you; one more; oh, thank you; a third one; its frills turn to leaves, large, shiny, green, its feet are standing in a clay pot, a fourth, a mug, a bucket (13-18); no thank you, it says, bubbling; somebody pats it on the leaf: you poor thing, does nobody look after you? Glug; the pot has got waves; it can swim now (19-30).

**Its powers:** Splash Shot becomes everything that it was given today. In one go. There is a tea bag in it too. Crumb Toss and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it an egg-shaped shell wound in one thick spiral from the bottom to the tip, with light coming out of the opening at the front, and change the rest as described. The shell is wound out of one single thick, rolled-up rubber-plant leaf, shining dark green, a red shoot at the tip, and is stuck in a clay pot, the pot is standing in a saucer, the saucer in a tray, the tray in a paddling pool, all of them are full to the brim. Out of the opening at the front water is running, and lime-green light, soft, the brightest point, one hears a snorkel. It is standing in an office at the window, grey desks, monitors, a calendar with a kitten, and all round it is a queue of people with watering cans, each of them on tiptoe, looking round to see whether anybody can see him, he is the only one who looks after it. In front of it on the edge of the pot sticks a sticky note. She is small, yellow, with a curled-up corner, on her there stands in tidy handwriting: ALREADY WATERED. She has got wet. The ink has run. Now it says: AL WATER. They have all taken that as a request. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* I am trying, says the note. Blubb, says the leaf, that is nice of you. She holds on to the edge with her last bit of glue. Hatch: the leaf unrolls, a waterfall over all the keyboards, and in it, on a lily pad, the baby comes paddling round the corner, with a snorkel, and the boss puts his glasses on: who has been neglecting this plant?

**Baby**
> Redesign the little axolotl in image 1. Keep it a small round axolotl with a broad head, a wide smile, eyes set far apart, three feathery frills on each side of its head, short arms and legs, a flat tail and a bib on its chest, and change the rest as described. Cute and funny. The baby has got a new place, on the windowsill, right next to the sun. A chubby little axolotl in leaf green, six round shiny leaves as frills, its tummy is as round and tight as a water balloon, it is sitting in a flowerpot that is much too small, the water is up to its chin. It is smiling politely. In front of it stands the whole department with party hats, it is its birthday, they have brought it something, each one the same: a watering can. With a bow on. Eleven of them. They have all just begun to pour, all of them at the same time, all of them with a very loving look. Its eyes are getting rounder. On its forehead the yellow sticky note is stuck, she has got her arms spread out, she has turned round, on her back she has written with her last strength, small and shaky: PLEASE. Something has run there, too. The lime-green light that glows in its water tummy is the brightest point. Eye-level three-quarter view, whole creature from the frills to the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* It holds its breath. It is as round as a globe. Do you know, whispers somebody, I believe that it has grown! Then somebody claps it on the back, very lightly. PFFFFFT. All eleven are standing at the wall opposite. It is raining into the coffee machine. So that is where it goes, says Kevin.

**Grown**
> Redesign the young axolotl in image 1. Keep it a slim upright axolotl on two legs with a wide smile, three long frills on each side of its head, a fin at each shoulder, a flat tail and a long staff in its right hand, and change the rest as described. Clever and dangerous. It has understood that they are never going to stop. Then it had better be large enough for it. A slim axolotl of vines and gigantic shining leaves smashes through all the floors of an office tower, from the ground floor to the roof, ceilings burst, printers, water coolers, chairs whirl, roots as thick as pipes crawl along the corridors and drink: aquariums, fire hoses, the river. Two leaves like green sails stand at its shoulders, dripping, veins of lime light run through them, its staff is a floor lamp, overgrown, monstera leaves turn on it like a propeller, throwing sheets of water as hard as glass. A jungle is coming up behind it, parrots in ties, a sloth at a desk, he was already there before. Its frills snap shut and open like flowers. Out of a gigantic water drop on the tip of its staff blazes lime white, the brightest point. The sticky note is flying ahead like a flag: NOW IT IS ENOUGH. Low three-quarter view, dynamic pose, whole body, frills, staff, tail and both feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* The carpet goes dry, right up to the wall. The enemy is standing there with a small watering can. He had only wanted to. You look so limp, he says. It looks at the can. It looks at him. It sets him in a pot. It waters him. It pats his head.

**Apex**
> Redesign the great axolotl ruler in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright axolotl with a broad face and a smile that never goes away, a tall branching crown, long frills, an immense cloak rising behind it like a standing wave, and a three-pointed staff in its hand, and change the rest as described. Huge and overwhelming. They have all moved out. They locked up, turned off the light, and each one thought that somebody else had taken it along. A great green ruler sits in an empty tower of glass, as high as the building, it has grown through all forty floors, leaves as large as sails press against the panes, moonlight, dust, its crown is a whole canopy of trees, blossoming, its cloak is one single waterfall of leaves, only it is not running any more, they are hanging, dry at the edges, golden brown, curling. Its smile is still there, a little bit cracked. In its hand it holds a lamp with three arms, on the middle one a drop is still hanging, the very last, lime white, trembling, the brightest point. It is not drinking it. It has looked at it every evening. In front of it on the desk lies a yellow note. Her glue gave up years ago. She has been written over so often that nobody can read anything on her now. ALREADY WATERED: for the first time she would so like it to be true. Low camera looking up, three-quarter view, whole body, all of the crown, the spread cloak and the trident in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* I ought to have been nicer to them, it says. They only wanted to be kind, all of them, on their own. The note does not say anything. She rolls herself up, quite small, the corner first, like a cone, and holds herself under the pipe in the corner, there where it drips, once in an hour. Plip. She is only paper. She carries it across the entire floor. Plip. In the morning somebody comes with a torch, he had forgotten his mug, eleven years ago. He sees it. He goes quite red. Then he takes out his phone. By noon all eleven are there. They have made a list, who comes on which day. The note is stuck right at the top, with new tape. The enemy has already put himself down for Tuesday. For lemonade.


### 9.2 Gilded (Taco)
**Still or sparkling? The bottle costs nine hundred. It is tap water. But what a tap.**

**Colours:** tap gold #F6C243, champagne #FFF0CC, napkin white #FFFFFF, cellar plum #4A1734, crystal blue #BFE6F5.

**Everyday moves:** Idle: swirls the glass; sniffs; nods. Walk: with a white cloth over its arm. Run: a guest has asked for ice cubes. Eat: a pea; on an enormous plate; with an explanation.

**Moment it gains the mutation (30 frames):** A glass is standing there; an ordinary one; it tips it slightly; it holds it up to the light: hm (1-12); it sticks its whole nose in; a long time; it rolls it round its mouth: drainpipe; a hint of Tuesday; very long in the finish (13-18); golden taps grow out of its frills, a bow tie, a silver chain with a little cup, its cloak becomes a tablecloth, starched, champagne-coloured; it pulls out a chair for us; it hands us the menu; there are no prices on it; it is smiling, very finely (19-30).

**Its powers:** Splash Shot becomes a bottle, shaken. The cork first. The enemy has got the bill now. There is a cover charge. Shell Up and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it an egg-shaped shell wound in one thick spiral from the bottom to the tip, with light coming out of the opening at the front, and change the rest as described. The shell is wound out of golden pipe, polished, thick as an arm, like a trombone and a sea shell at the same time, jewelled rivets, at the tip a crystal stopper, and out of its opening a single golden tap is looking, a drop hangs on it, large, round, perfect, in it glows warm golden light, the brightest point. It is lying on straw in a cellar vault by candlelight, all round it to the ceiling are racks with dusty bottles, labels: PUDDLE, 1962. BATHROOM, SOUTHERN SLOPE. RADIATOR, RESERVE. In front of it on a crate stands a tap. A completely normal one, chromed, a bit of limescale, a blue dot on her head, she comes from a school toilet. She has given everybody water for thirty years, for nothing, one simply held one's mouth underneath. Somebody has brought her down here. She has seen the price list. She is so embarrassed that she is dripping. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet plum background.

*Animation and VFX:* May I? says the golden one, takes her drop, closes its eyes. It is quiet for a very long time. Playground, it says. Summer. Somebody has run, and is allowed to run again straight away. The tap goes red as far as the washer. Hatch: POP, the stopper into the ceiling, foam, a fanfare from the pipe, and the baby slides out with a napkin round its neck and holds out its glass: a sip more of the lady, please.

**Baby**
> Redesign the little axolotl in image 1. Keep it a small round axolotl with a broad head, a wide smile, eyes set far apart, three feathery frills on each side of its head, short arms and legs, a flat tail and a bib on its chest, and change the rest as described. Cute and funny. The baby is allowed to serve today. A chubby little axolotl in champagne gold, a white napkin as a bib, a bow tie, its frills are combed and gelled, a golden tap on its head like a cowlick. It is standing on tiptoe at a very long table with a very white cloth, crystal, silver, twelve gentlemen with moustaches and monocles, they have paid nine hundred for a glass, each. It ran out of water. It was honest and fetched some where there was some. Now it is holding the last glass out to the chairman with both hands, the liquid in there is a bit green, a very small tadpole is swimming in it and is waving. The others have already drunk. All twelve have got their eyes shut. One is crying. One is just writing down: LIVELY. In the background in the garden one sees a pond, it is half empty, a frog stands beside it with his hands on his hips. The tap is hiding behind the sauce boat. The golden light in the glass is the brightest point. Eye-level three-quarter view, whole creature from the frills to the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet plum background.

*Animation and VFX:* The chairman drinks. He opens his eyes. He looks at the baby for a long time. Ribbit, he says. He puts nine thousand on the table. They come every Thursday now. The frog gets half.

**Grown**
> Redesign the young axolotl in image 1. Keep it a slim upright axolotl on two legs with a wide smile, three long frills on each side of its head, a fin at each shoulder, a flat tail and a long staff in its right hand, and change the rest as described. Clever and dangerous. The customer is king. This one has asked for ketchup. A slim golden axolotl in a tailcoat shoots over a hundred laid tables, plates, silver, lobsters whirl up, two fins of starched white tablecloth crack at its shoulders like wings, with edges to shave with, and it is spinning its staff, a golden tower of taps, and from each one a jet is shooting, hard as crystal, clean, golden in the candlelight, cutting columns, chandeliers, a grand piano. Bottles fly behind it in formation, corks out in front, pop, pop, pop, like a firework. A wave of champagne-coloured bubbles is coming up out of the cellar, tears the doors off their hinges, on it are the cooks, forty of them, whisks raised, a string quartet, still playing. On its tray, held up on three fingers, stands one single glass, full to the brim. Not a drop is spilled. In it burns the light, white gold, dazzling, the brightest point. The little chrome tap is riding along on its bow tie. Low three-quarter view, dynamic pose, whole body, frills, staff, tail and both feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet plum background.

*Animation and VFX:* The champagne runs back out of all the glasses, they stand there dry. The enemy lifts his to his mouth. Empty. He sees something large and golden standing behind him, reflected in the spoon. It bends down to his ear. Would Sir, it breathes, like that with a slice of lemon?

**Apex**
> Redesign the great axolotl ruler in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright axolotl with a broad face and a smile that never goes away, a tall branching crown, long frills, an immense cloak rising behind it like a standing wave, and a three-pointed staff in its hand, and change the rest as described. Huge and overwhelming. They came from all over the world to taste its water. Nobody was ever thirsty. A ruler of gold, as tall as an opera house, stands in a hall of crystal, its crown is a thousand-armed chandelier of golden pipes and glasses, each one with a different water, melted snow from the highest mountain, dew from a rose, rain from the day on which somebody said yes, light goes through them, blue, silver, gold. Its cloak is a white tablecloth, as wide as a snow field, thrown over its shoulders, the train is laid with a hundred thousand places. The trident is a golden fork for a giant. Everything is shining. Everything is tired. The great and beautiful sit there and sniff and put it down again. In its hand it is holding its most precious bottle, it has never opened it, one sees a light in it, warm, white gold, the brightest point: that was the very first drop. At the edge of the table, next to the door for the staff, stands a small chrome tap with a blue dot. Limescale up to her ears. She has brought somebody along. Low camera looking up, three-quarter view, whole body, all of the crown, the spread cloak and the trident in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet plum background.

*Animation and VFX:* He is seven, he has run, his face is quite red, his shoes are open. Can I have some water? he asks. It is quiet in the hall. The chairman puts his monocle in. It looks at its bottle. It has saved it for a king. It uncorks it. Then it stops. It puts it to one side, bends down, right down to the ground, the crown clinks, and turns the little chrome one on. He holds his mouth underneath. He drinks. He drinks for such a long time, it runs down his chin into his collar. AHH, he says, and wipes his mouth, and has gone again. In all its life nobody has ever said that. The great and beautiful look at each other. Then they get up, one after another, and stand in a queue. The enemy asks what goes with it.


### 9.3 Toxic (Banana)
**The smoothie. It is very healthy. Celery, kale, spirulina, and something that is still moving.**

**Colours:** kale lime #A8E61D, beet violet #8B2FC9, celery #D9F2A0, blender glass #CFE3E6, algae black #10180F.

**Everyday moves:** Idle: settles; light at the top, dark at the bottom. Walk: glop. Run: the lid was not on. Eat: vitamins; the ones that shout.

**Moment it gains the mutation (30 frames):** It would like to do something good for itself; it bites into a stick of celery; it chews; it is still chewing (1-12); it puts it in the blender; a cabbage as well; a beetroot; ginger; a sock, by accident; it bends over it, lid? WRRRR (13-18); green, everywhere, green; its body is thick, lime-coloured, with bits, violet streaks, a straw is stuck in its head; it shines; it steams; it feels fantastic; behind it the wallpaper is peeling off (19-30).

**Its powers:** Splash Shot becomes one large portion, with bits. The enemy says that one gets used to the taste. He says it in green. Slip Kick and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it an egg-shaped shell wound in one thick spiral from the bottom to the tip, with light coming out of the opening at the front, and change the rest as described. The shell is wound out of thick blender glass, a spiral jug with a handle and measuring lines, and it is filled up to the brim with something lime green, thick, slowly turning, violet streaks, bubbles that take a long time to burst, blubb, a stick of celery is looking out like a chimney. On the front, where the opening is, sits a button: TURBO, and round it the soup is glowing lime green, the brightest point, a face is swimming in there and presses itself against the glass, smiling. It is standing in a very white, very beautiful kitchen in front of a window with a yoga mat, a sign: YOU ARE WHAT YOU EAT. In front of it, on the chopping board, sits a strawberry. She is small, red, she has got a leaf as a hat. She is the only thing that tastes of something. That is why she is here: so that one does not taste the rest. One, for eight litres. She has seen the knife block, and the cabbage. She has squared her shoulders. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* Are you coming in? bubbles the soup, it is so lonely in here, nobody wants to know me. The strawberry has expected a lot, not that. She sits down at the edge and dangles her feet in it. Hatch: the button jumps on by itself, WRRR, lid to the ceiling, kitchen green, and in the jug, which is empty now, sits the baby, with a moustache of foam. Hm! it says, with strawberry!

**Baby**
> Redesign the little axolotl in image 1. Keep it a small round axolotl with a broad head, a wide smile, eyes set far apart, three feathery frills on each side of its head, short arms and legs, a flat tail and a bib on its chest, and change the rest as described. Cute and funny. The baby is running a stall. It is free. It is healthy. Nobody is coming. A chubby little axolotl of lime-green mush, a bit see-through, with bits in it, a slice of cucumber on each eye, pushed up, celery leaves as frills, a bib on which it says GOOD FOR YOU. It is standing behind an upturned crate at the side of the road, in the sun, it has painted a sign, with a heart. In front of it stand forty glasses, each has got a straw, each is steaming a bit, from one of them a small hand is looking out and is straightening its paper umbrella. The people are walking past on the other side of the road. They are walking on tiptoe. A dog has tasted it: he is standing on his front paws, has got a six-pack and is doing sums. The baby is smiling so bravely, one drop is running down its cheek, that might be spinach. The strawberry sits on the edge of the glass at the very front, she has polished herself and is trying to look like more. The lime light in this glass is the brightest point. Eye-level three-quarter view, whole creature from the frills to the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* A small boy stops. He pulls his face. He holds his nose shut. He drinks it up, in one go, because it is looking at him like that. It is quiet. His hair turns green. He lifts up the kerb. Mum, he says in a very deep voice, I want some every day.

**Grown**
> Redesign the young axolotl in image 1. Keep it a slim upright axolotl on two legs with a wide smile, three long frills on each side of its head, a fin at each shoulder, a flat tail and a long staff in its right hand, and change the rest as described. Clever and dangerous. Now it is good for you whether you like it or not. A slim axolotl of green slurry, violet lightning in its middle, bursts out of a blender as large as a skyscraper, glass flies, the blades turn round it as fins at its shoulders, howling, four, eight, twelve, and all that flies past becomes smoothie: hamburgers, a sweet shop, the entire fast-food street, neon signs still flashing inside the green whirl. Its staff is a stick of celery, as long as a mast, at the tip rotates a vortex of beetroot, dark violet. A tidal wave of vitamins rolls behind it over the city, in it swim cabbages with jaws, muscular carrots, a broccoli in boxing gloves, they are all shouting: ONE MORE! TWO MORE! Wherever drops land, the tarmac cracks open, and a tree grows. Through its chest one sees its heart, it is lime white, it is beating at two hundred, the brightest point. The strawberry is standing on its head with a whistle. Low three-quarter view, dynamic pose, whole body, frills, staff, tail and both feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* The green runs back from the floor, clean as after licking. The enemy holds his hand in front of his mouth. He shakes his head. Here comes the ship, it says, smiling. He presses his lips together. Look, a bird! says the strawberry. Where? says the enemy.

**Apex**
> Redesign the great axolotl ruler in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright axolotl with a broad face and a smile that never goes away, a tall branching crown, long frills, an immense cloak rising behind it like a standing wave, and a three-pointed staff in its hand, and change the rest as described. Huge and overwhelming. It knows that nobody likes it. They always pulled that face, for as long as it can remember. It did it anyway: it has got you all well again. A great ruler of deep green stands in the night over a city full of sick people, windows, rows of small lamps, somebody is coughing, its body is like jade, slow, thick, violet veins of light run through it, its crown is a forest of celery, kale, roots, herbs that nobody knows any more, its cloak a wave of green, standing still, in it, all the way up, are floating leaves, pips, slices of lemon like suns. The three points of its staff are three wooden spoons, tied together. It is bending down over the roofs, and in front of its smile it is holding one single spoonful, very steadily, there is light in it, lime white, warm, the brightest point: it is so bitter that it is ashamed of it. Behind the window lies a small girl who has shut her mouth, very tight, both hands in front of it, too. On the rim of the spoon sits a strawberry. She has gone small. For everybody only one slice, for all these years. Low camera looking up, three-quarter view, whole body, all of the crown, the spread cloak and the trident in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* I have not got enough left, says the strawberry. That is only for a taste of it, not to be really tasted. It nods. It will have to go without, then. The girl looks at it. She has got a fever. She sees the strawberry, how thin she is. She takes her hands away from her mouth. You do not have to, she tells her, I can do it without. She shuts her eyes. She drinks. She pulls the most terrible face that anybody has ever pulled. It looks away. Then two arms are lying round its thumb, very small, very hot, and in the morning no longer. There is a pot standing on the windowsill. Strawberries, the whole pot full. FOR LATER is written on it. The enemy has poured his behind the sofa. The sofa has got up.


### 9.4 Ancient (Noodles)
**It was the first who ever came out of the sea. It only wanted to have a look. Now there are Mondays.**

**Colours:** primeval mud #6B5A3E, fern #5E8C3A, shell ivory #EFE0BE, dawn aqua #46F1DA, rust rock #A8542F.

**Everyday moves:** Idle: half in; half out. Walk: the first step; careful; everybody has been doing it like that ever since. Run: has not been invented yet. Eat: a fern; hm; no; back in the sea there was soup.

**Moment it gains the mutation (30 frames):** It is sitting in the water; it has always been sitting in the water; everybody is (1-12); above there is something light; it puts its nose out: air; uh; it puts it back in; it has never been so curious; it puts one hand on the mud; it stays there (13-18); its skin gets thick, ribbed, brown, old as stone, ferns grow in its frills, mud, shells; the second hand; three hundred and seventy-five million years; it stands there, on two feet, it looks round; there is nobody; it turns round to the sea and waves: it is all right! (19-30).

**Its powers:** Splash Shot becomes the primeval soup. Everything is in it that will ever exist. The enemy gets the part with the midges. Slurp and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it an egg-shaped shell wound in one thick spiral from the bottom to the tip, with light coming out of the opening at the front, and change the rest as described. The shell is a gigantic fossil sea snail, ribbed like an old ram's horn, ivory and rust brown, half sunk in black, steaming primeval mud, ferns as tall as houses, dragonflies as large as birds, a volcano, a far too large moon. Out of its opening falls aqua light, trembling, the brightest point, for something in there has just laid three fingers on the edge, from inside, and is feeling: dry. Behind it lies the sea, flat, green, as far as the end, and out of it thousands of eyes are watching, all of them holding their breath, they have still got gills. In front of it at the edge, exactly there where the water stops, sits a trilobite. A small, ribbed one, like a woodlouse with a helmet, he has got forty legs and all of them are cold. He is its best friend. He is afraid of up there. He has packed it a sandwich. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* What if there is nothing? asks the trilobite. Then I will be right back, says somebody inside. He nods. He holds on to its finger for a bit. Hatch: slowly; plop, one foot; the mud squelches; plop, the second; it stands there, it falls over; the whole sea goes: ohhh; it gets up; it has got a sandwich in its hand; out here it has got a taste.

**Baby**
> Redesign the little axolotl in image 1. Keep it a small round axolotl with a broad head, a wide smile, eyes set far apart, three feathery frills on each side of its head, short arms and legs, a flat tail and a bib on its chest, and change the rest as described. Cute and funny. The baby is learning to walk. Nobody can show it how. A chubby little axolotl, muddy brown with aqua spots, its feet still half fins, a fern leaf as a hat, a shell round its neck. It is standing on dry land, wobbling, its arms stretched out, tongue out, and is just working it out: left foot; left foot; that is difficult; is there another one? Behind it in the wet sand is the very first footprint in the world. Beside it the second one, a bit crooked, then a big one from its bottom. In the shallow water sit all of the others in rows, fish, jellyfish, sea scorpions, holding up starfish as marks: 5, 5, 4. A dragonfly has flown into a tree with astonishment. The trilobite is standing at the edge, he has got all of his hands in front of his eyes, he is looking through eleven of them. A thin aqua ray of the very first sun that has fallen into its footprint is the brightest point. Eye-level three-quarter view, whole creature from the frills to the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* Three steps! It turns round, beaming, to see if he has seen that. It has run into the first tree. There, it says, that is a tree, I have found one. Bring some along, calls the sea.

**Grown**
> Redesign the young axolotl in image 1. Keep it a slim upright axolotl on two legs with a wide smile, three long frills on each side of its head, a fin at each shoulder, a flat tail and a long staff in its right hand, and change the rest as described. Clever and dangerous. In that time everything was large and had teeth. It was the smallest there. It had a stick. A slim axolotl in mud and shell armour leaps from the back of a gigantic centipede, over a swamp of burning tar, ferns as high as towers, meteors draw stripes in an orange sky, two fins of ribbed fossil shell stand at its shoulders like shields, its frills are red ferns. Its staff is a horsetail with a huge fossil tooth on it, and it is knocking it on the ground: and the primeval sea comes, green, thick, warm, with everything in it, armoured fish as large as buses, sea scorpions, spirals with tentacles, jellyfish like churches, a wave made of animals, and all of them have just got feet and do not yet know how they work. Lightning strikes the soup, and there where it hits, something is alive, aqua white, twitching, dazzling, the brightest point. The trilobite is rolled up into a ball on its belt. Low three-quarter view, dynamic pose, whole body, frills, staff, tail and both feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* The swamp goes dry, it cracks. The enemy is large, he has got teeth, he has been here for ages, he has never seen anything on two legs. What do you want here? he roars. To have a look, it says, and smiles. He does not know that yet, smiling. He tries it out. It gives him cheek ache for a week.

**Apex**
> Redesign the great axolotl ruler in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright axolotl with a broad face and a smile that never goes away, a tall branching crown, long frills, an immense cloak rising behind it like a standing wave, and a three-pointed staff in its hand, and change the rest as described. Huge and overwhelming. They have built everything up there since then. Towers, trains, Mondays. It only ever wanted to know what is behind the hill. A great ruler, old as the coast, lies half in the sea and half on land, as it was on the first day, mud, stone, ivory, limpets and forests are growing on it, layer on layer, one can read in its flanks as in a book, fern, fish, dinosaur, coin, bottle top. Its crown is of petrified coral and antlers and roots. Its cloak is the sea itself, it is still holding on to its shoulders, green, heavy, has never let it go completely. The trident is a tree that has been struck by lightning. Its face is lined, broad, it is smiling, for that is how it is made. But it is looking back. There, at the edge, where the water stops, in the first footprint of the world, full of water, it is glowing, aqua, the brightest point, and in it sits something ribbed, small, with a helmet. He never came out. He said: I will wait here. That was three hundred and seventy-five million years ago. Low camera looking up, three-quarter view, whole body, all of the crown, the spread cloak and the trident in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* What was behind the hill? asks the trilobite. It thinks of everything. Of fire, bread, the wheel, music, that somebody invented the word sorry. Another hill, it says. Ah, he says. He is not disappointed. And were you frightened? The whole time, it says. He nods. He looks at the dry sand. He puts out one leg. Then the next, it takes, he has got forty. He is standing next to it. He is trembling, he is so proud. It is quite nice, he says, a bit windy. It has put its hand round him, without touching him. In the wet sand there are now two tracks. The enemy says that he invented that.


### 9.5 Frozen (Ice Cream)
**An iceberg. You only ever see the tip. The rest is very shy.**

**Colours:** berg blue #7CC9F5, snow white #F7FCFF, deep ice #1B5FA8, buoy red #F0473E, frost cyan #63F0FF.

**Everyday moves:** Idle: calves. Walk: drifts; a hundred metres a day. Run: a hundred and one. Eat: ships' biscuits; it did say sorry.

**Moment it gains the mutation (30 frames):** It gets cold; it pulls its cloak in tighter; it freezes; the wave stands still, crack (1-12); it is white, blue, glassy; now one sees only its hat still, a small, friendly, white tip in the sea; a bird sits down on it; oh, how sweet, says somebody on a ship (13-18); the water gets clear; under the hat is a forehead; under the forehead a face as large as a town; shoulders, a mountain range; it is looking up at us, red in the face: please do not look; it gets the hiccups; the bird falls in (19-30).

**Its powers:** Splash Shot becomes the bit that has just broken off. It is only the tip. Then the enemy looks down. Frost Jab and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it an egg-shaped shell wound in one thick spiral from the bottom to the tip, with light coming out of the opening at the front, and change the rest as described. The shell is wound out of solid blue ice, a spiral like a staircase, snow on every step, sharp glassy edges, it is swimming in a black, still sea by night, under northern lights, and above the water only the topmost turn can be seen, with a snow cap on. Below it, in the clear water, it goes on, down, getting wider and wider, turn after turn, as large as a cathedral, getting darker, and quite deep down in the opening cyan light is glowing, the brightest point, and somebody down there is waving, and stops at once, when one looks. In front of it a buoy is bobbing. A small red one with a bell. She is chained up here so that nobody bumps into it. Everybody keeps out of her way, for thirty years. That is her job. She rings when it gets lonely. She has to say that it is because of the waves. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Ding, goes the buoy. You are rather small, she says to the tip. There is a pause. I am not, says the sea, from very far below, embarrassed. Hatch: a crack, right down to the bottom, CRACK, cyan light, the tip is lifted off like a hat, and underneath sits the baby, it is not much larger than a hat, one wonders what all the rest was for. That was packaging, it says.

**Baby**
> Redesign the little axolotl in image 1. Keep it a small round axolotl with a broad head, a wide smile, eyes set far apart, three feathery frills on each side of its head, short arms and legs, a flat tail and a bib on its chest, and change the rest as described. Cute and funny. The baby is playing hide and seek with ships. A chubby little axolotl of clear blue ice, snow on its frills, a white bobble hat, a piece of drift ice as a bib. It is standing up to its chin in the water in the middle of the sea, only the bobble hat is looking out, it is holding a hand in front of its mouth. In front of it a gigantic steamer has stopped, all the passengers are leaning over the railing on one side, eleven thousand, binoculars, the captain, the cook with a pan, for on the radar it said: ICEBERG, and now they are looking at a bobble. The bobble is giggling. Below the water, where nobody is looking, one sees its little feet, paddling, and behind it on a line it is pulling another small iceberg along, a dog-shaped one. The red buoy is floating next to it, she has got a white hat on too, she would like to be one as well. The cyan shine in its icy cheeks is the brightest point. Eye-level three-quarter view, whole creature from the frills to the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* BOO! it calls, and jumps out, as high as it can, up to its tummy. Eleven thousand people go: ahhh! That is what it had hoped for. It laughs so much that a piece of it breaks off. They take it along for the drinks.

**Grown**
> Redesign the young axolotl in image 1. Keep it a slim upright axolotl on two legs with a wide smile, three long frills on each side of its head, a fin at each shoulder, a flat tail and a long staff in its right hand, and change the rest as described. Clever and dangerous. It is very shy. One should not take photographs with a flash. A slim axolotl of dark-blue ice shoots up from the deep sea, through the floor of a frozen harbour, floes as large as squares tilt up, ships roll off them like toys, two fins like torn glaciers at its shoulders, blue-white, creaking, avalanches run down them. Its staff is an icicle as high as a lighthouse, and wherever it strikes, the wave freezes in the middle of breaking, with whales in it, with sailors, holding on to their hats. Its frills are frost flowers, shattering, growing back at once, sharper. And beneath the ice, through which one can see as if through a window, there is more of it, much more, an arm like a mountain range, a second one, is that its foot? An eye opens, down there, as large as the harbour, cyan, dazzling, the brightest point. Up here its face has gone blue-red with embarrassment. The buoy is flying behind it on her chain and is ringing the alarm. Low three-quarter view, dynamic pose, whole body, frills, staff, tail and both feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* The water goes away from the harbour wall, quite quickly. The enemy laughs. That is all? he says and points at it with his finger: that little lump? It smiles, it looks at the tips of its toes. It does not want to boast. Look down, says the buoy. He does.

**Apex**
> Redesign the great axolotl ruler in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright axolotl with a broad face and a smile that never goes away, a tall branching crown, long frills, an immense cloak rising behind it like a standing wave, and a three-pointed staff in its hand, and change the rest as described. Huge and overwhelming. Everybody thought it was cold, because it never said anything. A great ruler of ice drifts through the night, as large as an island, white, blue, turquoise in the depth of the cracks, its crown is a thousand towers of ice, northern lights catch in them, its cloak a frozen wave, as high as the clouds, each drop on its edge has stopped still. The trident is a splintered glacier. The smile has been carved into the ice by the wind, a bit crooked. And all that is only the tenth part. Below the water, dark and clear, hangs the rest, and it is not ice: there are lights in there, halls, stairs, a library, a small bedroom with a lamp that is on, everything that it has never told anybody, it goes down and down. It has been drifting southward for two years. It is getting warmer. It is dripping. In the middle of its chest there where the ice is thinnest, a light is showing, cyan white, soft, the brightest point. Beside it swims a red buoy, she tore herself off her chain for it. Her bell is rusty. Low camera looking up, three-quarter view, whole body, all of the crown, the spread cloak and the trident in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* You are getting smaller, says the buoy. Yes, it says. It is not so bad. It is quiet, it drips. I only find it a pity about the things that I have not said. She rings very softly: we have got time. So it starts. It tells her about the library. A hall melts, it runs out into the sea, warm, one can hear it: a song that it once made up. Whales stop. It tells her about the stairs. It has never been so light. In the end there is nothing there any more, only sea, flat, blue, everywhere, and all of the sea knows it. A small red buoy is bobbing on it. She has got a white bobble hat on. Are you there? she asks. The wave lifts her up. The enemy has ordered his drink with ice. It tells him everything.


### 9.6 Mecha (Hot Sauce)
**The dishwasher. Who put the bowls in like that? Get out. All of you. It is going to do that again from the beginning.**

**Colours:** stainless steel #B8C4CC, door dark #22292F, rinse cyan #29E2FF, salt lamp red #FF3640, plate white #FFFFFF.

**Everyday moves:** Idle: two hours forty. Walk: with its drawer open; everybody hits their shin on it. Run: short programme. Eat: with cutlery; handle down.

**Moment it gains the mutation (30 frames):** It looks at a plate; it is standing the wrong way round (1-12); it turns it; it looks at the next one; it breathes in through its teeth; its tummy opens, a flap, steel, two baskets come out, spray arms unfold from its shoulders, whirr (13-18); it sorts: large ones at the back; glasses at the top; who, it says, puts a pan on top of the spoons; the frills are brushes, a cyan light: ECO; it shuts itself; it gets loud; it is a bit calmer now (19-30).

**Its powers:** Splash Shot becomes the hot rinse, seventy degrees, from below, from above, and round the edges. The enemy is clean as a whistle. He is standing in the rack, sorted by size. Pepper Burst and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it an egg-shaped shell wound in one thick spiral from the bottom to the tip, with light coming out of the opening at the front, and change the rest as described. The shell is of brushed stainless steel, wound in one smooth spiral, with a rubber seal, a handle, a row of buttons, and on the front, where the opening is, is a round thick pane, behind it foam is thrashing, plates whirl past, and in the middle glows a cyan light, the brightest point, that is counting backward: 2:39. It is built into a kitchen, late in the evening after a party, all of the surfaces are full, towers of plates up to the lamp. A tiny red lamp says: SALT. In front of it on the draining board lies a wooden spoon. An old, thin, honey-brown one with a burnt edge. He belonged to a great-grandmother. He has stirred every jam in the house. It says on every box: NO WOOD. All the others go in there dirty and tired, and they come out hot and shiny and have been on an adventure together. Him one simply wipes off with a cloth. He has never asked for anything. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* What is it like in there? he asks. Loud, says the shell, with bubbles. It thinks. Wait. The lamp blinks. It opens the door by only a crack, and warm steam comes out, smelling of lemon, right over him. Hatch: beep, beep, beep, the pane swings open, a cloud, and in the lower basket, between two plates, shining, squeaking clean, sits the baby, and says: do not touch, I am still hot.

**Baby**
> Redesign the little axolotl in image 1. Keep it a small round axolotl with a broad head, a wide smile, eyes set far apart, three feathery frills on each side of its head, short arms and legs, a flat tail and a bib on its chest, and change the rest as described. Cute and funny. The baby has tidied up in the dishwasher. A chubby little robot axolotl of stainless steel, six round washing-up brushes as frills, a display on its tummy, little rubber gloves, an apron. It is standing in front of the open machine, and is so proud: it has all gone in. All of it. In there stand, sorted by size, with their handles down: eleven plates, the pots, the toaster, the telephone, a pair of trainers, the cat, wrapped in cling film as a precaution, she is looking straight ahead, the grandfather with his pipe, he has got his knees up by his ears and is reading the instructions. On the top, where the glasses are, there is exactly one free place left. It has worked that out. It turns round to us. It is measuring us with its thumb. The wooden spoon is standing next to it with a clipboard and is shaking his head wildly behind its back. The cyan light round the START button, over which its finger is hovering, is the brightest point. Eye-level three-quarter view, whole creature from the frills to the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* Head down, please, it says, otherwise you will not get clean at the back. Two hours forty later we are standing on the draining board, all of us, steaming, the grandfather has got a parting. Nobody has ever felt so well. The cat would like to go again.

**Grown**
> Redesign the young axolotl in image 1. Keep it a slim upright axolotl on two legs with a wide smile, three long frills on each side of its head, a fin at each shoulder, a flat tail and a long staff in its right hand, and change the rest as described. Clever and dangerous. Somebody has said: oh, just put it anywhere. A slim robot of steel breaks out from under the worktop of a gigantic canteen, tiles fly, water pipes tear out of the wall like snakes, two spray arms are roaring round at its shoulders, as long as rotor blades, shooting walls of hot water, cyan, steaming, sharp enough to cut a table. Its staff is a tall cutlery basket on a pole, from it the forks fly in formation, ladles, whisks, spoons like hail. A wave of white foam bursts through all the doors, and out of it come plates, ten thousand, on edge, whirring, stacking themselves in mid-air: by size, by colour, by year of birth, and in between it is also sorting in tables, chairs, waiters, a food fight that had only just begun. In the round window in its chest a hurricane of light is turning, cyan white, the brightest point, one little red lamp beside it is burning: SOMEBODY IS GOING TO HAVE TO SPEAK TO ME. The wooden spoon is conducting. Low three-quarter view, dynamic pose, whole body, frills, staff, tail and both feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* The puddle on the tiles runs back, squeak, it is so clean that one can see one's face in it. The enemy sees his. He sees that he has got a bowl in his hand. He puts it in, quickly. The wrong way round. It looks at the bowl. For quite a long time it only looks at the bowl. It is smiling.

**Apex**
> Redesign the great axolotl ruler in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright axolotl with a broad face and a smile that never goes away, a tall branching crown, long frills, an immense cloak rising behind it like a standing wave, and a three-pointed staff in its hand, and change the rest as described. Huge and overwhelming. They sat round the table and laughed until late. It has never seen a table from above. Only what was left over. A great ruler of steel, as tall as a power station, stands in the dark kitchen of the world, after the feast, its crown is a rack with a thousand plates, moons of porcelain, each one from a different table, its cloak is a wave of white foam and steam, slow, warm, light catches in it, the frills are brushes worn down to stumps, its three-pointed staff is a fork, polished. In its chest, behind a window as large as a rose window in a church, it is turning, calm, cyan, almost white, the brightest point, and one sees in there: a children's plate with a hare on it, a cup without a handle, that nobody dares to throw away, a glass from a wedding. It knows them all. It knows who only ate the crust. It knows when suddenly there was one plate less, and stayed that way. In front of it on the cloth lies a wooden spoon. He has cracked, right through. They have put him by the bin. Low camera looking up, three-quarter view, whole body, all of the crown, the spread cloak and the trident in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* I have never been in there, he says, I would so have liked to know. NO WOOD, says the display. It could break him. It thinks for the entire main wash. Then it stops, in the middle of the programme, it has never done that. It opens up. It does not lay him in the basket. It takes him in its hand, turns the water down until it is only lukewarm, and washes him, itself, with two fingers, round the edge, there where it is burnt, very slowly. There is jam coming out, from a summer eighty years ago. The whole kitchen smells of it. It dries him off. It rubs him with oil, along the crack. In the morning somebody comes, very small, on tiptoe, fetches him from the rack and knocks on a pot with him: DONG. Music, then. The enemy says that he will do the washing-up tomorrow.


### 9.7 Voidtouched (Sushi)
**Hold the shell to your ear. You hear the sea. That is not the sea. That is somebody breathing.**

**Colours:** abyss black #04070C, trench violet #33215C, eye magenta #FF2A9A, drowned pearl #D9D3E6, silt #6C6A86.

**Everyday moves:** Idle: in; out; in; out. Walk: at low tide; toward the land. Run: it stops breathing. Eat: it whispers the order; the waiter has gone pale.

**Moment it gains the mutation (30 frames):** It holds the shell to its ear, as always; it listens; it nods; it stops nodding (1-12); it holds the shell a little further away; one can hear it all the same: in; out; its cloak turns black, thick, cold, there are things swimming in it that have got lamps; the shell gets warm (13-18); a finger comes out of the opening, long, dark, feels along its cheek, very gently; it holds quite still; it is smiling; the finger is smiling too, where does it do that? In; out; now it is saying our name (19-30).

**Its powers:** Splash Shot becomes a ball of deep sea, eleven thousand metres in one drop. Something in there turns round when it hits. The enemy can still hear it when he is dry. Blade Roll and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it an egg-shaped shell wound in one thick spiral from the bottom to the tip, with light coming out of the opening at the front, and change the rest as described. The shell is a black sea shell, wound tightly, wet, violet shimmer on its ribs, as if oil were running over it, and it is lying alone in the middle of an endless grey beach at dusk, the sea is not there. It has gone out, a long way, one sees only wet sand up to the horizon, with ripples, and one single track of footprints that comes from out there, straight up to the shell, and stops. The opening is dark, deep, much deeper than it can be, and from quite far inside it glows hot magenta, the brightest point, slowly brighter, slowly darker, in time with a breath. The sand in front of it moves: a little bit toward it, a little bit away. In front of it stands a bucket. A small, blue, plastic one with a handle and a fish on it, a child forgot her here in the summer. She was glad when she heard somebody. She has already said hello. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Hello, says the shell, with her voice. The bucket thinks that that is nice. Are you alone? asks the bucket. Are you alone? asks the shell. It had asked a tiny bit earlier. Hatch: nothing moves; it breathes in; it breathes in; it breathes in; the beach gets lighter, sand is trickling past her; then there is a baby sitting in her, wet, cold, smiling. She was empty a moment ago.

**Baby**
> Redesign the little axolotl in image 1. Keep it a small round axolotl with a broad head, a wide smile, eyes set far apart, three feathery frills on each side of its head, short arms and legs, a flat tail and a bib on its chest, and change the rest as described. Cute and funny. The baby has found a new shell, and one is supposed to listen, all of us. A chubby little axolotl, black as wet slate, violet frills that move although there is no wind, tiny magenta eyes, very far apart, its smile goes a bit further round than it ought to. It is standing on a beach by day, sun, parasols, ice cream, everything is in bright colours, and everybody there is standing quite still in a long row, dads, grandmas, the lifeguard, two dogs, each of them has got a shell to his ear, each has got his eyes open, and all are breathing: in; out; at the same time. The ice creams are dripping. The baby is walking along the row on tiptoe and is holding the last one, the largest, up to us with both hands, higher, it cannot quite reach. In the opening it is glowing a little, magenta, the brightest point. The blue bucket has pulled herself over its head from behind, like a hat, to be on the safe side, so that at least it cannot see us. Eye-level three-quarter view, whole creature from the frills to the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* It is only the sea, says the baby. It holds it to our ear. It is quite nice. It is a bit like when somebody is sleeping next to you. In; out. We are breathing along. The baby pulls the bucket off its head. It would like its shell back now, please.

**Grown**
> Redesign the young axolotl in image 1. Keep it a slim upright axolotl on two legs with a wide smile, three long frills on each side of its head, a fin at each shoulder, a flat tail and a long staff in its right hand, and change the rest as described. Clever and dangerous. The water has gone out further than it is allowed to. Something is standing there, where it was. A slim, black axolotl walks over the bottom of the sea, toward us, slowly, on two long legs, wrecks lie to the left and to the right, huge stone arches like gates, everything drips, two fins like torn sails, violet, hang at its shoulders, and at every step it is at once a great deal nearer. Its frills are long threads with small lamps on them, each lures something different: a coin, a warm window, somebody's mother waving. Its staff is a ship's mast with a bell, it is ringing under water, although there is not any. And behind it, across the entire horizon, stands the sea, black, as a wall, quite still, as high as the sky, and it has got a face, the same one, smiling, and is breathing in. In its open mouth a light is burning on a long stalk, hot magenta, dazzling, the brightest point. The bucket is running for all she is worth. Low three-quarter view, dynamic pose, whole body, frills, staff, tail and both feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Dry sand. The enemy is standing in the middle of it, he has heard about it: one has to run. He is running. He hears something breathing. In; out. That is only me, he thinks, I am out of breath. He stops, he holds his breath. In; out.

**Apex**
> Redesign the great axolotl ruler in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright axolotl with a broad face and a smile that never goes away, a tall branching crown, long frills, an immense cloak rising behind it like a standing wave, and a three-pointed staff in its hand, and change the rest as described. Huge and overwhelming. It has called for so long down there. There was only ever one who answered: the echo. A ruler of the deep sea stands where the sea floor falls away and nobody has ever measured on, black, as large as the darkness itself, its crown is pale white coral, branching like frozen lightning, in it small, slow lights are drifting, its cloak is eleven thousand metres of night, one single wave that hangs over the world and does not fall, violet at the edges, shapes are moving in there that have never had a name. The smile is very wide and very tired. The trident is of black coral. In its two long hands, quite near to its face, it is holding a shell, small, white, from some holiday beach, and is holding it to its ear, and from it, for that is how they work, both ways, light is falling on its cheek, soft, magenta, the brightest point, and quite tiny noises: laughter, a radio, somebody is buttering bread. In front of it on the silt stands a small blue bucket. The fish on her has peeled off. She has sunk, for a very long time. Low camera looking up, three-quarter view, whole body, all of the crown, the spread cloak and the trident in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* What are you listening to? asks the bucket. You, it says. Up there. I have never understood a word. It just sounds as if somebody were there. She goes closer. In; out: so close it is not terrible, it only has a bit of a cold. They think that you are lying in wait, says the bucket. I am breathing quietly, it says, so that I do not miss anything. She is only a bucket. She has carried water and sand and a very small crab. She takes a deep breath of the last air which she has got left in her, one bubble, and speaks into the shell, as loud as she can. Up there, on a beach, a child lifts a shell to its ear. Listen, Mum, it says, the sea. It says hello. Hello, says the child. Down there, in eleven thousand metres of night, a light comes on, and one more, and one more. The enemy has hung up.


### 9.8 Cosmic (Pizza)
**The universe is an aquarium. Somebody changes the water on Sundays. Please do not tap on the glass.**

**Colours:** tank navy #0E1650, bubble white #FFFFFF, neon cyan #58E4FF, gravel pink #FF9BC2, plant mint #7EF0B4.

**Everyday moves:** Idle: opens its mouth; shuts it. Walk: up to the pane; turns round. Run: three laps round the castle. Eat: from above; flakes; Thursdays.

**Moment it gains the mutation (30 frames):** It swims forward; bonk (1-12); there is nothing there; it feels with its hand: smooth, cold; it breathes on it; it wipes; behind it is a nose; an enormous one; it takes up half of the sky (13-18); stars get caught in its frills, its cloak is dark water with galaxies in it, slowly turning, coloured gravel round its feet, bubbles come out of a small chest, blubb; a hand appears up there, as large as a nebula, sprinkles something: shooting stars; it is breakfast (19-30).

**Its powers:** Splash Shot becomes the big net. It comes from above. The enemy is put into a glass for a moment while somebody cleans in here. Cheese Wall and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it an egg-shaped shell wound in one thick spiral from the bottom to the tip, with light coming out of the opening at the front, and change the rest as described. The shell is wound out of thick clear glass, a round spiral like a goldfish bowl, and in it is dark-blue water with stars in it, a small galaxy is turning like a whirl in a bathtub, pink gravel at the bottom, a plastic plant, bubbles are rising past planets, and at the front, where the opening is, white light with a cyan edge is falling, the brightest point, it is the filter lamp, something small is swimming in front of it in a circle, bonk, turns round. It is floating in the universe, and if one looks a bit longer one sees: that universe has got an edge, a rubber seal, a sticker of a shop. In front of it on the gravel stands a diver. He is made of plastic, yellow, as high as a thumb, with a hose, he goes up when bubbles come, and down again. That is what he does. He has been looking for the treasure in the chest since the beginning. It opens every eight seconds. He is always up at the time. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Blubb: he goes up. The chest opens. He comes down. Shut. I am sure it was open just now, says the diver. The one in the glass has seen what is in there. It does not say anything. It is his face when he comes down. Hatch: somebody lifts the lid off the sky, an elbow, splash, and the baby has been poured in, still in its little bag, it has to get used to the temperature for ten minutes first.

**Baby**
> Redesign the little axolotl in image 1. Keep it a small round axolotl with a broad head, a wide smile, eyes set far apart, three feathery frills on each side of its head, short arms and legs, a flat tail and a bib on its chest, and change the rest as described. Cute and funny. The baby has seen its reflection. Now there are two. A chubby little axolotl in navy with twinkling dots, mint-coloured water plants as frills, a planet with a ring as a bib. It is pressing its nose flat against the glass wall of the universe, its smile as well, both cheeks. On the other side is a living room, gigantic, a bit blurred, a lamp, an armchair, and exactly opposite somebody else is pressing his nose flat, a boy with freckles, each freckle is as large as a moon, his breath is making a galaxy of mist on the pane. They have found out that when the one puts its finger there, the other one does so too. Behind it the astronomers of eleven worlds are standing on their balconies, their telescopes have dropped, they have just discovered the edge of the universe, and it has got jam on its chin. The plastic diver has gone up. The white-cyan light, there where the two fingers are touching through the glass, is the brightest point. Eye-level three-quarter view, whole creature from the frills to the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Tap, goes the boy, quite gently. On all the planets the cups fall off the shelves. It says so on the outside. He cannot read that yet. Sorry! he whispers, and it gets foggy for three weeks.

**Grown**
> Redesign the young axolotl in image 1. Keep it a slim upright axolotl on two legs with a wide smile, three long frills on each side of its head, a fin at each shoulder, a flat tail and a long staff in its right hand, and change the rest as described. Clever and dangerous. A cat has got into the living room. One paw is already in the water. A slim axolotl in deep navy, full of stars, shoots up through the solar system like a rocket, planets whirl in its wake like pebbles, two fins of clear water with galaxies in them stand at its shoulders, neon fish, each as large as a comet, are swimming in formation beside it, cyan, pink, striped. Its staff is the heating rod, white hot, with a dial on it. And above it, there where the water stops, the sky breaks open: a paw, striped, soft, as large as Jupiter, with five curved claws, is stirring round in the Milky Way, suns splash over the edge on to the carpet. It has got the filter in its other hand, turned up full, an underwater tornado of bubbles, stars and gravel is roaring out of it, and hits the paw right on the cushion, white, cyan at the edge, dazzling, the brightest point. The diver has come along, his hose has torn off, he is flying for the first time. Low three-quarter view, dynamic pose, whole body, frills, staff, tail and both feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* The water goes down by two fingers, right across the universe. The enemy is lying on the gravel, he gasps, he had only just got here. It looks up. It looks at him. It picks up the plastic castle. Is there a free room in there? he asks. There is only the one with the crab.

**Apex**
> Redesign the great axolotl ruler in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright axolotl with a broad face and a smile that never goes away, a tall branching crown, long frills, an immense cloak rising behind it like a standing wave, and a three-pointed staff in its hand, and change the rest as described. Huge and overwhelming. Somebody out there is looking after you. He is nine. Sometimes he forgets. Then he comes running in his socks. A great ruler, navy, as wide as everything, hovers in the water of the universe, its crown is a coral reef of stars, white, pink, mint, comets go in and out like small fish, its cloak lies in folds of dark light round a thousand galaxies, moving them, very gently, so that none stands still, for standing water goes bad. The trident is stuck in the gravel, there are planets lying about like marbles. The smile is large and calm. It is the only one who has always known: there is a pane there, and behind it is a room, now it is night there, and a bed. From up there falls a single small lamp, the one on the lid, white, a cyan ring round it, the brightest point, he leaves it on, every night, because he believes that they are afraid otherwise. On the gravel stands a diver, faded nearly white. The pump has stopped. No more bubbles are coming. He is standing at the bottom, right in front of the chest. It is shut. Low camera looking up, three-quarter view, whole body, all of the crown, the spread cloak and the trident in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* It gets quiet when no bubbles come. It gets a bit stuffy, on all worlds. It could knock. It never has, one does not do that. It looks through the glass at the boy, how he is breathing. Then it swims up quite close, and blows, very softly, a mist on the pane, and writes in it, mirror-inverted, so that he can read it. He wakes up. Nobody knows what from. He runs, in his socks. Plop. Blubb. Blubb blubb. The whole universe breathes in. The diver goes up, he sees it from above: eight seconds, the chest flies open, and there is nothing in it. It is painted gold inside. He laughs all the way down. Good, he says, then I can carry on. I like the going up best anyway. The enemy is tapping on the glass.


### 9.9 Prismatic (Energy Soda)
**The water balloon fight. There were two teams. Now there is it.**

**Colours:** red #FF2C40, orange #FF8F1C, yellow #FFE524, green #18D968, blue #1F8CFF, violet #A63DFF, white #FFFFFF.

**Everyday moves:** Idle: wobbles. Walk: boing; slosh. Run: behind the hedge; psst. Eat: carefully; toothpicks are not funny.

**Moment it gains the mutation (30 frames):** The summer holidays; a garden tap; it is dripping (1-12); somebody holds something small and red over it; it gets larger; it wobbles; a knot; a yellow one; a blue one; its frills are six round, tight, shiny balloons, red, orange, yellow, green, blue, violet; its tummy is one too, one sees the water in it, slopping (13-18); its cloak is a whole wave of them, all the colours, bulging, squeaking; it holds one behind its back; it is looking at us; it is smiling; oh no; we are smiling as well; we have got one too (19-30).

**Its powers:** Splash Shot becomes the big red one. It flies very slowly. It wobbles. Everybody has got time to think about their life. SPLAT. Sugar Rush and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it an egg-shaped shell wound in one thick spiral from the bottom to the tip, with light coming out of the opening at the front, and change the rest as described. The shell is wound out of one single, gigantic long balloon, full of water, tight, shining, twisted in a spiral, in clean stripes, red, orange, yellow, green, blue, violet, it wobbles at every breath of air, at the tip sits a fat knot. In the opening the sun is falling right through the water, white light, every pure colour at its edge, the brightest point, something in there is bouncing from wall to wall. It is lying on a lawn in midsummer, in a paddling pool, next to a garden tap, behind the hedges on the left and right they are crouching, two gangs of children, foreheads painted, buckets full, nobody is moving, there is only one cricket. In front of it lies a towel. Folded, white, soft, on it is embroidered: FOR AFTERWARDS. She is dry. She has always been dry, for whoever fetches her has already stopped playing. She hears the laughing, always from the washing line. She has moved a little bit closer. Only a fringe. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Whose side are you on? whispers the egg. I am for afterwards, says the towel. It wobbles, it finds that sad. Hatch: a needle is not necessary, the cricket stops, that is enough: SPLASH, in all the colours, over both the hedges at once; when one can see again, a baby is standing there, with a balloon in each hand, and one on the top of its head; and the towel is wet. Oh, she says. OH!

**Baby**
> Redesign the little axolotl in image 1. Keep it a small round axolotl with a broad head, a wide smile, eyes set far apart, three feathery frills on each side of its head, short arms and legs, a flat tail and a bib on its chest, and change the rest as described. Cute and funny. The baby has got the largest one. It can no longer see past it. A chubby little axolotl, shiny like rubber, six tiny balloons as frills, red, orange, yellow, green, blue, violet, swimming goggles, a bib of a cut-up bin bag. It is standing at the top of a slide, on tiptoe, and is holding a water balloon over its head that is as large as a car, transparent violet, striped, everything is swimming upside down in it, the houses, the sun, its legs are bending, its arms are trembling, it is smiling, there is one drop of sweat. Down there at the end of the slide stand both the gangs, twenty children, they are all wet through already, they have put their hands up, two of them are hugging. The teacher is standing in the middle of them, in a white suit, he had only come to ask if somebody could be a bit quieter. The towel hangs round its neck like a cape. The white spot of sunlight in the balloon, split into every pure colour, is the brightest point. Eye-level three-quarter view, whole creature from the frills to the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* It wobbles to the left. Everybody goes to the right. It wobbles to the right. It sneezes. Afterwards the teacher is sitting in the crater. He is not saying anything. He takes off his glasses. He asks where the tap is.

**Grown**
> Redesign the young axolotl in image 1. Keep it a slim upright axolotl on two legs with a wide smile, three long frills on each side of its head, a fin at each shoulder, a flat tail and a long staff in its right hand, and change the rest as described. Clever and dangerous. Whoever is still dry has got a problem. A slim axolotl, glossy, striped in red, orange, yellow, green, blue, violet, shoots over the roofs of a city on a hot day on a jet out of a burst hydrant, two fins of tightly filled balloons at its shoulders, like bunches of grapes, and it is throwing them, plopp, plopp, plopp, each with a tail of drops, each one hits: a bank, bright red, a street-sweeper, green, a mayor who was just eating an ice cream, blue, with every bang a crown of clean colour stands in the air, sharp as glass, frozen for a moment. Its staff is a garden hose with a brass nozzle, cracking like a whip. On all of the balconies people are standing with buckets, grandmas with washing-up gloves, the fire brigade has changed sides. Above everything, held up by a hundred hands, a balloon is coming, as large as a stadium, wobbling, the sun is shining through, it burns white in the middle, with every pure colour, the brightest point. The towel is waving as a flag. She is dripping. Low three-quarter view, dynamic pose, whole body, frills, staff, tail and both feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The street goes dry, every drop runs back to its feet. The enemy is standing there in his good suit. He is the last one, in the whole town. He lifts his hands: I have got an appointment. Everybody looks at him. He looks at his hands. There is a yellow one in there. He does not know how. He smiles.

**Apex**
> Redesign the great axolotl ruler in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright axolotl with a broad face and a smile that never goes away, a tall branching crown, long frills, an immense cloak rising behind it like a standing wave, and a three-pointed staff in its hand, and change the rest as described. Huge and overwhelming. On the last day of the holidays they threw until it got dark. Nobody said that it was the last one. A great ruler of light and water towers over a garden, as high as the evening clouds, its crown is a tree of balloons, red, orange, yellow, green, blue, violet, thousands, tight, shining, the setting sun stands in every one of them, its cloak is one single wave of summer, standing still in the air, all of the colours clean beside each other, in it, as in amber, hang: a jump from a garage roof, a bicycle, a shout of joy, eleven grass stains. The smile is quite wide. In its hand it is holding a garden hose, tied into three points. Only, the balloons are getting smaller. They do that when one leaves them lying, one after another they go wrinkled, plip, plip. On the palm of its other hand lies one more, it is the last, a white one, very round, full to the brim with light, every pure colour in it, the brightest point. Down there it is quiet. The slide has gone rusty. On the line hangs a towel, folded once, faded. FOR AFTERWARDS. She has never believed that afterwards could be so long. Low camera looking up, three-quarter view, whole body, all of the crown, the spread cloak and the trident in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The garden gate creaks. There are three people in coats, grown up, somebody has got grey hair. They have brought boxes, the house has been sold. They are talking quietly. One stops at the slide. Do you remember, he says. Yes, says somebody. It looks at the last balloon. It looks at the towel. She nods. It is a really slow throw, it wobbles, everybody has got time. SPLAT, right on the collar. It is quiet. He turns round very slowly, dripping. He is nine. Who, he says, was that? Then they run. When it is dark, they are sitting on the lawn, soaked, out of breath, all three wrapped up in one single towel. She is so wet. She is so warm. The enemy has got one left over, behind his back.


### 9.10 Celestial (Dragon Fruit)
**When you learned to swim, there was a hand under your tummy. It let go a long time ago. You just did not notice.**

**Colours:** morning gold #FFE2A0, foam white #FFFEF8, pool blue #A6DCF7, armband coral #FF9C8A, sun peach #FFD0B5.

**Everyday moves:** Idle: treads water; quite calm. Walk: along the edge; next to you. Run: nobody runs at the edge of the pool. Eat: chips; afterwards; with a towel round its shoulders.

**Moment it gains the mutation (30 frames):** Somebody is standing at the edge; very small; knees together; he shakes his head (1-12); it is already in the water; it is warm, it says; its blue turns to gold, to milk white, light runs in nets over its skin like at the bottom of a pool; its cloak becomes two wings of clear water, a ring of light like a life belt (13-18); it stretches both its hands out: I have got you; he jumps; eyes shut; its hand is there, under his tummy, quite flat; and one, and two; it takes it away; it does not say anything; he is swimming (19-30).

**Its powers:** Splash Shot becomes a wave that lifts the enemy up and puts him down in the shallow end. He can stand there. He is embarrassed about how loudly he shouted. Dragon Breath and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it an egg-shaped shell wound in one thick spiral from the bottom to the tip, with light coming out of the opening at the front, and change the rest as described. The shell is wound out of white mother-of-pearl, soft, golden light runs over it in fine nets like the sun at the bottom of a swimming pool, two small wings of clear water, over it a ring of light, that looks a bit like a life belt, and from the opening shines warm white gold, the brightest point. It is lying at the bottom of the steps to a small, old outdoor pool, very early in the morning, mist on the water, nobody is there yet, only a sign: NON-SWIMMERS. In front of it on the topmost step sits an armband. A small, coral-red, blown-up one, a left one, she has got a patch. Whoever has got her on does not go under. She has taught four hundred children to swim, that means: they took her off at some point, threw her in the corner, and swam out there without her. That is how it ought to be. She has always been proud of that for one moment, and then it got quiet. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* Do you come in too? asks the shell. I can only float, says the armband, I cannot swim. That is the same, it says, only with fear left out. Hatch: the light unwinds like a ribbon, the pool goes golden right down to the bottom, the baby comes up, spits a small arch of water, and holds out one arm to her: would you hold on to me? She is so happy to be on something.

**Baby**
> Redesign the little axolotl in image 1. Keep it a small round axolotl with a broad head, a wide smile, eyes set far apart, three feathery frills on each side of its head, short arms and legs, a flat tail and a bib on its chest, and change the rest as described. Cute and funny. The baby is giving its first swimming lesson. It cannot swim. A chubby little axolotl, cream and gold, two tiny wings of water, a halo that floats round its tummy as a swimming ring, a whistle, a coral-red armband on its left arm, therefore it is lying in the water completely at an angle. In front of it at the edge of the pool stands a class, in a row, by size, they have all got bathing caps on: a stone, an elephant, a hedgehog, a very fat bear, a knight in armour, a cat, who is not going to do that. The baby is lying on its tummy on a chair and is showing them the arm movements, very seriously, and one, and two, tongue out, for it has read it in a book. The book is floating next to it, open, the wrong way up. The knight has already jumped, one sees only bubbles still, he is doing it exactly right, down there. It has laid one tiny hand under the tummy of the elephant, who is hanging in the water, eyes squeezed shut. The golden light in the water beneath the hand is the brightest point. Eye-level three-quarter view, whole creature from the frills to the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* I have got you, it squeaks. It is under the elephant by now. One only sees the armband. And one, and two. The elephant opens one eye. He is swimming! He trumpets. The baby is quite flat and has never been so proud. The cat has got a towel round her. She did not go in. She has got her badge.

**Grown**
> Redesign the young axolotl in image 1. Keep it a slim upright axolotl on two legs with a wide smile, three long frills on each side of its head, a fin at each shoulder, a flat tail and a long staff in its right hand, and change the rest as described. Clever and dangerous. Somebody is out there, much too far. The flag was red. It was already running when it was hoisted. A slim axolotl of gold and light shoots head first through a storm wave, as high as a house, green-black, two wings of clear, blazing water at its shoulders, it goes through the wave like a needle through cloth, golden trails behind it, its staff is a long rescue pole with a ring of light at the tip, dazzling, white gold, the brightest point, and wherever it shines, the storm lies down flat, like a dog. All of the frills are standing up. Down below in the deep arms are reaching out, long, black, cold, of current and night, a whole hand of sea is closing round something small with orange swimming trunks, and it opens it again, finger by finger. Behind it a chain is coming from the shore, everybody whom it ever taught, thousands, hand in hand, an elephant, a knight, grandmas in bathing caps, right out into the breakers. The armband is on its arm, blown up to bursting. Low three-quarter view, dynamic pose, whole body, frills, staff, tail and both feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* The sea goes back, twenty metres, it takes a fright at itself. The enemy is hanging on a plank and says that he is only resting. He does not need any help. It treads water next to him. It says nothing. It has got time. It takes forty minutes. All right, says the enemy, very quietly. It has already had its hand there the whole time.

**Apex**
> Redesign the great axolotl ruler in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright axolotl with a broad face and a smile that never goes away, a tall branching crown, long frills, an immense cloak rising behind it like a standing wave, and a three-pointed staff in its hand, and change the rest as described. Huge and overwhelming. It has held everybody, and has let go of everybody. That is the whole art. Nobody has ever turned round. A great ruler of light stands in the morning in the sea of the world, up to its hips, gold, foam white, the sun runs in nets over its shoulders, its crown is of white coral, on every branch hangs something forgotten: swimming goggles, a badge, a small sock, its cloak is of two immense wings of water, one can see through them to the other side, they are lying round a bay so that the waves outside are high and in here only as high as knees. The ring of light over it is a very old life belt. The three-pointed staff is leaning on the mole. Its face is broad and dear, it is smiling, for once that is exactly right. It has got its right hand stretched out under the water, flat, golden light rises from there, warm, the brightest point, and there is nobody lying on it. There, far out, the last one is swimming, with calm strokes, he does not look back. On its arm there is an armband. The patch has got a patch. She has hardly any air left in her. Low camera looking up, three-quarter view, whole body, all of the crown, the spread cloak and the trident in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* That one was good, says the armband. It nods. It leaves its hand down there for a little longer, it always does, just in case. I am so tired, she says, I would like to be let go of as well, once. It looks at her. You cannot swim, it says. No, she says, but you said that. It takes her off, very carefully, over the elbow, the wrist, the fingers. It lays her on the water. She is trembling. I have got you, it says. And one. And two. She shuts her eyes. She is as light as anything. Do not let go! she says. It has got both hands behind its back. Not yet, it says. Then a wave comes, quite a small one, and she goes over it all on her own. The enemy shouts from the edge that the water is too cold. His toe is already in.


## 10. Build notes
- **Order:** normal Apex, Grown, Baby, Egg first, then mutations. No image, no model: I need your picture of each one before I build it.
- **Rig:** the same `Master_Biped` as 004, 007, 008, 011, 019 and 023. Nothing new to make. The four wing bones carry the two halves of the water cloak: Wing1 from the shoulder, Wing2 the breaking edge. They follow 12 frames late.
- **Water is a solid mesh:** the cloak is one closed shape about 0.3 studs thick, painted: dark blue core, light veins, white edge of foam. No see-through material on the big surfaces, it costs a lot on phones. The painted light veins can be made to run by moving the texture.
- **The crown:** about nine thick coral branches, no fine twigs. With its pearls it may cost up to a fifth of the triangles.
- **Six frills:** they follow HeadBone as one mesh. For their waving a script tilts them by up to 8 degrees. No extra bones.
- **The cue, dry floor:** a flat ring of water, about 10 studs wide, lies round its feet at all times. In frames 1 to 6 it shrinks to 2 studs, quickly and visibly, with a bright edge of foam. In all mutations the same, only in other colours. It only belongs to the creature: the water of the arena is never changed.
- **The smile:** modelled into the closed mouth. For Angry only the eyebrows and the fists change. That is the joke, please do not repair it.
- **Shell and trident:** separate meshes on LeftHand and RightHand. They are swapped in the mutations.
- **The great wave of the ultimate** is an effect. It ends before the stands, and players nearby are not pushed.
- **Model:** 3D shape from your `_Clean` image, cleaned in Blender to the triangle limits in section 2, painted texture plus a glow map. Mutation pieces count toward the limit.
- **Do not mix up:** 002 is a jellyfish, 017 a small serpent of water without arms, 025 stands upright, has arms, frills and a crown.
- **Everybody stays unhurt:** foes get wet, clean, sorted into the rack or set down on a palm tree. The swimming scenes always end with everybody safe.
- **Words in the pictures:** image tools often spell badly. If the writing on a sign goes wrong, write: "Remove the text from the sign. Keep everything else identical."
- **Swarms:** drops, fish, balloons, plates and shells are at most 12 small pieces at the same time, half of that on phones. The rest is painted on.
- **Black mutation:** Voidtouched needs a bright edge on the texture or a `Highlight`, or the shape is lost on a dark arena.
- **Effect size:** Egg shows the core only, Baby one funny accident, Grown one floor or drawing effect, Apex everything. Lower the particles on phones.
- **Bright light:** keep full-screen white under a quarter of a second and never flash quickly several times in a row, above all with Prismatic; it can be dangerous for some players.
- **Sounds that are missing:** a shell that rings, and water that runs back. Neither is made yet.
- **Timing:** about half a second of wind-up, brightest in the first quarter, quick fade. The largest flash belongs to evolution, gaining a mutation and the ultimate.
- **Not tested yet:** no image, model, sound or animation has been made from this file. The dry floor as a cue and the cloak on the wing bones are ideas that have to be built. Only the effects in section 11 are built.

## 11. Built VFX for every interaction
These effects exist: 101 for this creature, plus 40 for its 10 mutations. They are in `assets/vfx/creatures/CreatureVfx.rbxm`, and a picture of each is in [vfx/025_VFX.jpg](vfx/025_VFX.jpg) (mutations: [Mutations_VFX.jpg](../_SHARED/Mutations_VFX.jpg)).
17 are made for this creature alone; change them in `LineRecipes.luau`. Names with ^ are shared by Water creatures and names with * by all creatures, in this creature's colours and shapes; change them in `Recipes.luau`. Shared foods and combos also play this creature's own twist on top. Then run `lune run BuildCreatureVfx`.
Not done yet: the game does not play them (a separate step), nobody has looked at them in Roblox Studio, and the pictures in `sprites/` need uploading, with their ids in `Sprites.luau`.

**Egg**

| Effect | What the player sees |
|---|---|
| EggAura | you can hear the sea in it |
| EggWobble | a wave slaps out of the shell |
| EggTouch * | a soft ring and a few shells answer the hand |
| EggHatch | the spiral uncoils and the sea comes with it |

**Everyday**

| Effect | What the player sees |
|---|---|
| Idle | bubbles through coral |
| Walk * | its own print glows and fades under each step, shells jump up |
| Run | it surfs its own wave |
| Jump * | a ring stays where it left the ground |
| Land * | dust ring and a small bounce of shells |
| Happy | splash with both hands |
| Bored * | it blows out a few shells and watches them |
| EatBite * | shells chip off at each bite |

**Growing**

| Effect | What the player sees |
|---|---|
| GainXp * | a few shells fly into its chest |
| LevelUp * | its sign opens on the floor, shells lift it in a pillar of light |
| EvolveBaby | it paddles out of a puddle twice its size |
| EvolveGrown | one tap of the staff, a column of bubbles |
| EvolveApex | the tide circles it, climbs, and becomes its cloak |
| ApexAura | the sea walks with it |
| LearnPower * | shells fly into its head and light up |
| GainMutation * | it goes dark, then bursts out in its new colours |
| EmpoweredGlow * | a bright outline of light and slow gold sparks that stay on |
| FavouriteFood * | hearts burst out with its shells |
| RefuseFood * | a grey puff; the food bounces off |

**Player and base**

| Effect | What the player sees |
|---|---|
| Petted * | hearts float up |
| Placed * | its sign lights up on the floor under it |
| PickedUp * | a short trail of shells from the floor |
| GiveMoney * | coins jump out of it |
| Stolen * | a red alarm ring and sweat drops |
| Saved * | a shield flashes, then hearts |
| Sold * | it turns into light and coins |
| Fused * | light is drawn in, a pause, then a huge flash |

**Swallowing a food**

| Effect | What the player sees |
|---|---|
| FoodBreadCrumb * | golden crumbs hop round its head; a shell full of bubbles |
| FoodTaco * | a glowing taco shell snaps shut round it and rings; a shell full of bubbles |
| FoodBanana * | it skids, a yellow streak under its feet; a shell full of bubbles |
| FoodNoodles * | a noodle whirl winds round it; a shell full of bubbles |
| FoodIceCream * | brain freeze: ice snaps shut on its head and pops off; a shell full of bubbles |
| FoodHotSauce * | it turns red and fire shoots from its mouth; a shell full of bubbles |
| FoodSushi * | two clean cuts cross in the air; a shell full of bubbles |
| FoodPizza * | melted cheese drips and sets into a golden plate; a shell full of bubbles |
| FoodEnergySoda * | fizz, lightning, and it shakes into a blur; a shell full of bubbles |
| FoodDragonFruit * | it burps a curl of pink fire; a shell full of bubbles |
| FoodLuckyTaco * | four-leaf clovers spin round it; a shell full of bubbles |

**Finding a combo**

| Effect | What the player sees |
|---|---|
| ComboMix * | the foods circle its head and are crushed together; the tide comes in to dance |
| ComboStreetFeast * | a night market lights up, plates land in a ring; the tide comes in to dance |
| ComboSweetSlip * | a frozen banana slide carries it round; the tide comes in to dance |
| ComboSnackBox * | a box of light bursts open full of snacks; the tide comes in to dance |
| ComboSpicyTaco * | a burning taco races round it; the tide comes in to dance |
| ComboFireRoll * | it curls into a black and red wheel of fire; the tide comes in to dance |
| ComboPartyNight * | coloured spots, notes and confetti on the beat; the tide comes in to dance |
| ComboTropicalInferno * | a volcano with palms erupts under it; the tide comes in to dance |

**Own battle powers**

| Effect | What the player sees |
|---|---|
| PowerBasic | a trident poke, splash |
| PowerFirst ^ | Splash Shot: a spinning ball of water bursts in a crown |
| PowerSecond ^ | Tidal Rest: water climbs round it and closes its wounds |
| UltimateCharge | the water goes out. All of it |
| UltimateStrike | and then it comes back |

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
| Enter | a wave carries it in and bows |
| Windup * | light gathers in its chest: the cue to dodge |
| Charging * | rising rings and sparks while it charges |
| DashIn * | speed lines and a ring behind it |
| DashAway * | a puff and a line of shells where it was |
| DodgeStep * | a quick side streak |
| PerfectDodge * | time seems to stop: a bright ring and a clear flash |
| Counter * | it turns the blow round and throws it back as shells |
| Hurt * | a hit star and flying bits |
| StrongHit * | a big gold hit star, cracks in the floor, flying shells |
| WeakHit * | a small dull puff |
| Blocked * | a shield plate lights where it was hit |
| Clash * | two lights push against each other, sparks everywhere |
| SwapOut * | it turns into light and shoots up |
| SwapIn * | light falls down and it stands in it |
| KnockedOut | low tide |
| Win | the whole reef sings |
| Lose * | a small grey rain cloud |

**Status effects**

| Effect | What the player sees |
|---|---|
| StatusBurn * | flames sit on its back, smoke above |
| StatusStun * | shells circle its head |
| StatusShield | a shell of water, a shell of coral |
| ShieldBreak ^ | the water shield bursts and rains down |
| StatusHeal * | plus signs rise in a ring of light |
| StatusBoost * | arrows climb round it and its core burns |
| Cleanse ^ | a wave washes the flames off, they hiss out |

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
