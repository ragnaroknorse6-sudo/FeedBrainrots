# 024 Nightlynx: complete creature file

Rare, Shadow. A lynx made of night. Nobody can see it, hear it or catch it. Its shadow, however, is a terrible chatterbox with its paws.
Egg: Dusk. Baby: Shadepaw. Grown: Duskstalk. Apex: Nightlynx.
There is no reference picture of this one in the project folder; the looks here come from docs/DESIGN_BOOK.md. If you have a picture and it differs, the picture wins.

**Contents:** 1 Skeleton, 2 Stages, 3 Everyday animations, 4 Evolution, 5 Powers, 6 Food, combos and status effects, 7 How to make the images, 8 Normal look, 9 Its 10 mutations at all 4 stages, 10 Build notes, 11 Built VFX. The names of all its pictures, models and clips are in [RESOURCES.md](RESOURCES.md).

## 1. Skeleton
**Creature: `Master_Quadruped`, the same locked 18 bones as 001, 003, 005, 006, 013, 016, 021 and 022. No new bones.** It has no wings, so the four wing bones move its mantle of night.

```
RootBone                 whole body: sneaks, leaps, sinks into the floor
└ HipBone                hind part, high lynx back
  ├ SpineBone            chest, moon mark
  │ ├ HeadBone           broad face, tufted ears, whiskers
  │ │ └ JawBone          mouth
  │ ├ LeftFrontLeg  └ LeftFrontFoot
  │ ├ RightFrontLeg └ RightFrontFoot
  │ ├ LeftWing1     └ LeftWing2         left half of the mantle: shoulder, hem
  │ └ RightWing1    └ RightWing2        right half of the mantle: shoulder, hem
  ├ TailBone                            both smoke tails together, they part at the tip
  ├ LeftBackLeg     └ LeftBackFoot
  └ RightBackLeg    └ RightBackFoot
```

| Stage | Bones it really uses |
|---|---|
| Baby | all except the wing bones; it has one short tail |
| Grown | all 18; the wing bones move the smoke on its shoulders |
| Apex | all 18; the wing bones open the great mantle |

**Its shadow gives it away, its signature joke:** the lynx is perfect. It freezes, it melts into the wall, nobody breathes. And on the wall beside it is its shadow, which is always a bit late, and is waving. Or is eating a sandwich. Or has to sneeze. The Baby hides behind its shadow, the shadow hides behind the Baby. The Grown has had a word with it. The Apex has stopped talking about it.
**The shadow is early, its signature cue:** normally the shadow comes too late. Only before an attack it comes too early: on the floor the shadow lifts its paw half a second before the lynx does, and it points at the place that will be hit. That is the player's cue to dodge: do not look at the cat, look at the floor.
**The two eyes:** golden, and they are the last thing to go and the first thing to come back.
**The tufts:** the tips of its ears always stick out of every hiding place. Nobody tells it, one does not want to be unkind.
**Egg: `Master_Egg`:** RootBone (floor) and ShellBone (shell). The crescent on the shell is a glowing mark.
**Attachments:** GroundAttachment, ChestAttachment (moon mark and aura), MouthAttachment, LeftHandAttachment and RightHandAttachment (front paws). The egg has Ground and Chest only.
**Mutation parts never add bones.** Masks, hats, ears and glasses follow HeadBone, collars and mantles SpineBone and the four wing bones, claws and shoes the Foot bones, tail pieces TailBone. The shadow is a flat separate mesh on the floor, moved by script.

## 2. Stages
| Stage | Model | Levels | Height | Shape | Character | Triangles |
|---|---|---|---|---|---|---|
| 1 Egg, Dusk | Egg | before hatching | 3 | smooth navy egg with one golden crescent moon | gets darker when one looks | under 1,500 |
| 2 Baby, Shadepaw | Stage1 | 1-4 | 2 | fluffy dark kitten, paws too large, tufted ears, a stump of a tail | invisible, it believes, if it shuts its eyes | under 4,500 |
| 3 Grown, Duskstalk | Stage2 | 5-8 | 3.5 | lean lynx on long legs, two tails of smoke | cool; is annoyed with its shadow | under 4,500 |
| 4 Apex, Nightlynx | Stage3 | 9-10 | 6 | mighty lynx, a mantle like a crescent of night round its shoulders, violet claws like sickles | calm and huge, like it is when the light has gone out and one is no longer afraid | up to about 10,000 |

Heights are in studs and are my suggestion.
**Normal colours:** night violet #6A4BE0, moon lilac #C9C2FF, moon gold #FFE08A, deep navy #15123A, smoke #4B4470.
**Rare rule kept:** as with 003, 004, 005, 021, 022 and 023, a decorated coat, here silver crescents along its flanks and the mantle, and only a few glow spots: the eyes, the claws and, on the Apex, the edge of the mantle. The wild effects belong to the mutations.
**Never plain black:** its fur is deep navy with violet and lilac edges, or one sees only a hole in the picture and in the arena.

## 3. Everyday animations (30 frames per second)
Slow, soft, then suddenly. The shadow follows 10 frames later, in a hurry.

| Clip | Frames | Bones that carry it | Baby | Grown | Apex | Effect |
|---|---|---|---|---|---|---|
| Idle | 60 loop | shoulders breathe, ears turn, tail tips | shuts its eyes; it is gone now; peeps to see whether we have noticed | washes one paw, the shadow is washing the other one | sits like a statue; its shadow has lain down | its shadow moves a little late |
| Walk | 30 loop | low, one paw in front of the other | sneaks up on its own feet | without a sound; its shadow stumbles over the step | one does not see it walk, it is only always nearer | its own print glows and fades, crescents jump up |
| Run | 20 loop | body long, Root low | gallops into a curtain, stays there | runs along the wall; nobody has told it that this is not possible | six leaps, in between them it is not there | smoke with eyes |
| Happy | 45 loop | pounces, rolls | chases a moonbeam, catches it, opens its paws, empty | purrs; the whole floor purrs along | rolls over on its back like a kitten, looks round quickly to see if anybody saw | it chases a moonbeam |
| Eat | 50 | 1-12 sneaks up on it, Jaw 13-38, swallow 39-50 | the food was already on the plate; it leaps at it all the same | one sees the plate, one sees the plate empty | gives its shadow some too; it chews for longer | the food's own effect at frame 39 |
| Egg idle | 40 loop | ShellBone breathes | | | | dusk leaks out of it |
| Egg wobble | 24 | ShellBone | | | | the crescent blinks |
| Egg hatch | 30, `TriggerVFX` at 18 | ShellBone | | | | the crescent closes to a full moon and the shell fades |

**Battle clips (24 frames each):** in each of them the shadow lifts its paw at frame 1, the lynx itself not until the hit.

| Clip | Motion | Marker |
|---|---|---|
| Ability_Free | it looks bored 1-6, somebody has a paw print on his forehead 7, it is still looking bored 8-24 | `TriggerVFX` at 7 |
| Ability_Melee | crouches, bottom wiggles 1-6, gone 7, three claw marks tear the air open 8-11, it is sitting behind him, washing 12-24 | at 8 |
| Ability_Ranged | bats something out of the dark 1-9, it flies 10, a second paw, not its own, helps 14-24 | at 10 |
| Ability_AoE | shakes the mantle out like a blanket 1-7, lets it fall over itself 8, night, only the eyes 9-18, four other eyes, they were not there before 19-24 | at 8 |

## 4. Evolution
| Change | Animation | Effect |
|---|---|---|
| Egg to Baby (60 frames) | the crescent on the shell gets fuller, half, three quarters 1-29; at 30 full moon, the shell is only mist still, it blows away; there is nobody there 31-38; there is a shadow, small, with ears; it is waving 39-46; two eyes open above it: oh no, you have told them 47-60 | the shell fades, it peeps out of its own shadow |
| Baby to Grown (75) | a cloud of smoke rolls through the picture; it walks into it, small, head high 1-29; swap at 30 inside; a clatter; a miaow; something falls over 31-44; at the other side a long leg comes out, one more, slim, elegant, two tails 45-60; behind it the shadow comes out, it is still small; it notices; it stretches quickly 61-75 | it walks into smoke small and out of it tall |
| Grown to Apex (90) | the light goes, all of it, slowly, like in the theatre 1-29; swap at 30; it is dark, someone is breathing, calmly 31-44; the moon rises, immense, silver and gold, behind something with ears 45-62; a mantle unfolds and hides half of the moon: now it is a crescent 63-74; two eyes open 75; quite at the bottom, small, at the edge of the moon, a shadow paw waves 76-90 | night falls, the moon rises behind it, its eyes open |

A mutation keeps these moves and swaps in its own material, colours and gain effect.

## 5. Powers
| Power | Stats | Clip | What happens |
|---|---|---|---|
| Bonk (basic) | 30, no cooldown | Ability_Free | you never see the paw; you only see the vase |
| Night Swipe (element 1) | 110, 9 s | Ability_Melee | three claw marks tear the air open, through them one sees into tomorrow night; the marks close again (`Blitz_Slash`) |
| Dark Veil (element 2, level 5) | shield, 14 s | Ability_AoE | night closes round it, only eyes look out; and the tips of the ears (`Aegis_Halo`) |
| Food and combo powers | from the food | Free, Melee, Ranged or AoE | use its colours #6A4BE0 and #C9C2FF, or its mutation's |
| Ultimate move | clip only, no power uses it yet | Ability_Ultimate 36f | it is gone 1-6; only two eyes 7-10, then four, then forty 11-17; two of them squint, that is the shadow 18-20; seven cuts between two heartbeats 21-24; quiet; nothing has happened, laughs the foe 25-28; then the moon falls on him, softly, it is a big pillow 29-36 |

Strong against Sound and Cosmic. Weak to Light and Mind. Rainbow Night helps it, Golden Hour hurts it.

## 6. Food, combos and status effects
It is Rare, so it eats the ten Common and Rare foods. **Legendary food is locked for it (your decision, 2026-12-29)**, and with it Genesis, Supernova, Eclipse, Nebula, Singularity and the combos Cosmic Diner, Starfall and Big Bang.

**What it does with each food. The effect fires on the swallow, frame 39 of Eat.** The built effect is the shared food effect, with its eyes that flash and small moons that spin; the last column also says what its shadow does meanwhile.

| # | Food | Power | Eating animation | Swallow, body and what the shadow does |
|---|---|---|---|---|
| 1 | Bread Crumb | Crumb Toss | stalks it for half an hour | golden crumbs hop round its head; the shadow is feeding shadow ducks |
| 2 | Taco | Shell Up | crack; everybody heard that; it freezes | a glowing taco shell snaps shut round it and rings; the shadow is holding its ears |
| 3 | Banana | Slip Kick | takes it for a crescent moon, is quite reverent | glides past without a single hair moving; the shadow has slipped |
| 4 | Noodles | Slurp | one noodle, both of them, from two ends; the shadow gets there first | a noodle whirl winds round it; the shadow has got a kiss |
| 5 | Ice Cream | Frost Jab | licks it only in the dark, one hears it | frost flowers on its whiskers; the shadow has brain freeze |
| 6 | Hot Sauce | Pepper Burst | not a muscle moves; one tear | glows red from inside, not very well hidden, fire shoots out; the shadow is running in circles |
| 7 | Sushi | Blade Roll | the fish was there; the rice still is | two clean cuts cross in the air; the shadow is arranging the rice nicely |
| 8 | Pizza | Cheese Wall | takes the one with the most dark bits | cheese drips and sets into a golden plate; the shadow is carrying the box out |
| 9 | Energy Soda | Sugar Rush | psssht; quiet!; psssht | is in eleven places, at each one there is a bit of smoke; the shadow is lying flat on the floor, it cannot keep up |
| 10 | Dragon Fruit | Dragon Breath | sits down beside it and hisses back | a pink cone of fire; the shadow now has wings and is very pleased with them |

Lucky Taco (from the pack, no power): for a whole day the shadow does exactly what it does, at the same time, without one mistake. It finds that a bit creepy. It misses it.

**Combo unlock (45 frames): the foods circle its head 1-14, it lets its mantle fall over them, dark, at 15; one hears chewing, clinking, somebody whispers a recipe 16-30; two eyes, four eyes 31-33; the mantle flies open and the effect comes out, the moon comes to look 34-45.**

| Combo | Foods | What it does | Effect |
|---|---|---|---|
| Street Feast | Taco, Noodles | is sitting on the roof of the stall, a paw comes down | a night market lights up, plates land in a ring |
| Sweet Slip | Banana, Ice Cream | slides standing up, arms crossed; the shadow is squealing | a frozen banana slide carries it round |
| Snack Box | Bread Crumb, Taco, Banana | climbs in; the light in there goes out | a box of light bursts open full of snacks |
| Spicy Taco | Taco, Hot Sauce | has got nine shadows all at once, in all directions | a burning taco races round it |
| Fire Roll | Hot Sauce, Sushi | leaps through; one only sees the hole in the smoke | a black and red wheel of fire |
| Party Night | Pizza, Energy Soda | stands at the edge, nods along; the shadow is on the table | coloured spots, notes and confetti on the beat |
| Tropical Inferno | Banana, Dragon Fruit | is looking for shade; makes some | a volcano with palms erupts under it |

**Status effects (animation of the body, then the effect):**

| Status | Body | Effect |
|---|---|---|
| Burn | is lit up, everybody can see it; that is the worst part | flames on its back, smoke above |
| Stun | walks one way, its shadow walks the other way | crescents circle its head |
| Shield | pulls the night up to its nose | wrapped in night, stars on it |
| Heal | licks one paw; the shadow sticks a plaster on | plus signs rise in a ring of light |
| Boost | the shadow gets larger than it, and stands up | arrows climb round it and its core burns |
| Cleanse | shakes itself, black flakes of smoke fly off | a clean ring sweeps out and the flames go out |

## 7. How to make the images
Every prompt is complete: paste one, get one image. Save each picture in `images/` with the name in [RESOURCES.md](RESOURCES.md), for example `024_Stage3_Frozen.png`.
1. **Normal look first (section 8).** These prompts need no reference picture. Start with the Apex, choose the one you love, then attach it as image 1 for the Grown, Baby and Egg and add: "The same creature family as image 1."
2. Fix one thing per message, for example: "Make the ear tufts twice as long. Keep everything else identical."
3. **It must not drown in the dark.** If one cannot see its shape, write: "Make the fur clearly lighter than the background: deep navy with bright violet and lilac edges along the whole outline, every leg visible. Keep everything else identical." If the picture is still too dark, ask for the background to be made lighter.
4. **Then the mutations (section 9).** Attach your finished normal picture of the same stage as image 1. This keeps it the same creature in all ten.
5. When you love one, paste this in the same chat to get the picture I build from. Its name ends in `_Clean`:

> Show exactly this creature again as a model sheet for a 3D artist: front three-quarter view, standing calmly on all four legs, legs apart, mantle opened halfway, tails held away from the body, mouth closed. Keep every shape, ornament, colour and surface pattern identical. Show only the solid creature with empty space around it: no other animals, nothing in its mouth, no detached pieces, no cast shadow, smoke, mist, sparks, particles or floor effects; the tails and the mantle are solid shapes with clear edges. Even bright studio light, plain light grey background.

(For an egg, replace the pose words with "upright on a plain floor".)

## 8. Normal look

**Egg: Dusk**
> Design a creature egg for a video game, the egg of a night lynx. A smooth, plump egg in deep navy, like polished evening sky, shading into violet at the edges, with fine silver stars, and on the front a big golden crescent moon, glowing, the brightest point. It is standing on a garden wall at nightfall, the last strip of orange on the horizon, the first lamp in a window. Violet dusk runs out from under it like mist and over the wall, and where it goes, it becomes night, crickets start up. On the wall behind it one sees its shadow, and that has already got two ears. In front of it stands a moonbeam. A small, thin, silver-white one with arms and legs, he has slid down here from up there, he is only supposed to light up a puddle, that is his job. He has never yet been anywhere where it was so beautifully dark. He is trying to shine a bit less, he does not want to spoil it. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong bright violet and moon gold rim light, deep blue moonlit night background.

*Animation and VFX:* The shadow of the egg waves. The moonbeam looks at the egg: smooth. He looks at the shadow: it is waving. He waves back, shyly. In the egg somebody whispers: stop it.

**Baby: Shadepaw**
> Design a baby night lynx for a video game. Cute and funny. A tiny fluffy kitten in deep navy with lilac cheeks, gigantic round golden eyes, black ear tufts as long as its head, violet paws that are much too large. It is hiding. It has found the best hiding place in the world: it is standing in the middle of a brightly lit, completely white kitchen, on the white table, and has put a teaspoon in front of its nose. It has shut one eye. With the other it is peeping past the spoon to see whether it is working. The entire family is standing round the table, father, mother, three children, grandma, and is looking for it in the most complicated way: in the teapot, under the carpet, in grandpa. On the white wall behind it, three times as large as it, is its shadow, it has got its arms up in the air and is pointing at it with both paws. The small moonbeam is standing in the sugar bowl and is biting his fist so as not to laugh. The gleam in its open golden eye is the brightest point. Eye-level three-quarter view, whole creature and its shadow in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong bright violet and moon gold rim light, deep blue moonlit night background.

*Animation and VFX:* Where can it be? calls the grandma. It trembles with happiness. It is so good at this. It swaps the spoon over to the other eye. Now nobody can see it at all. The shadow sits down, its head in its paws.

**Grown: Duskstalk**
> Design a young night lynx for a video game. Clever and dangerous. A lean lynx on long legs springs out of a wall of violet smoke, right across a moonlit roof, navy, silver crescents gleam along its flanks, its fur is edged with bright lilac, the ears with their long tufts are laid back, the front paw is stretched out, claws of violet light, and there where it has just struck, the air has been torn open in three long curved slashes, and behind them there is more night, with other stars, golden light breaks through the tears, the brightest point. Behind it two tails stream, half fur, half smoke, winding round chimneys. Its golden eyes are narrow and calm. It is the most elegant thing that anybody has ever seen. On the tiles under it runs its shadow, large and clear in the light of the moon: that one has caught its foot in the gutter, and is flying flat on its face, all four legs stretched out. The moonbeam sits between its ears and holds on to both of the tufts. Low three-quarter view, dynamic pose, whole body, all four paws, both tails and its shadow in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong bright violet and moon gold rim light, deep blue moonlit night background.

*Animation and VFX:* Nobody has seen me, it says. It lands without any sound. A second later there is a clatter, flowerpots, a cat, a whole aerial. Lights go on. It does not turn round. We do not know each other, it says out of the corner of its mouth.

**Apex: Nightlynx**
> Design a great night lynx for a video game, the key art of a final boss pet. Gigantic, calm and overwhelming. Behind a sleeping land of hills and small houses rises an enormous full moon, silver and gold, and in front of it, as high as the hills themselves, sits a lynx, deep navy, each hair edged with lilac, silver crescents run along its flanks like a script, the ears with their long black tufts reach up over the moon. Round its shoulders lies a mantle of night, opened wide, curved like a sickle, full of quiet stars, it covers one half of the moon and lets the other half shine past, and its hem falls over the houses like a blanket. The claws are violet and curved, they are lying very carefully between the chimneys. Two tails of smoke wind down to the river. Its great golden eyes are open and warm, the brightest point. Everything is quiet. Only on the hillside, large and long in the light of the moon, lies its shadow, and it is making a rabbit out of its paws for somebody small at a window. In its fur, just below the eye, sits an old moonbeam. Low camera looking up, three-quarter view, whole body, ears, the open mantle and both tails in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong bright violet and moon gold rim light, deep blue moonlit night background.

*Animation and VFX:* You could at least try, says the lynx to the shadow, without moving its lips. The small one at the window laughs, he had not been able to sleep, it is so dark out there. He is not afraid now. The moonbeam looks at the lynx. It has always known that, he believes. It coughs. The shadow makes a dog.

## 9. Mutations
The creature gets the mutation from its first serving of the food, or from a lucky roll. It keeps the mutation and the power, and the mutation grows with it. Each one has a shared set of moves, colours and a gain moment, and then its own look and its own animation at every stage.

| # | Mutation | Food | Power from that food | Idea |
|---|---|---|---|---|
| 1 | Overgrown | Bread Crumb | Crumb Toss | It is a flower. It blooms for one single night in a hundred years. Everybody came, with folding chairs. Then somebody blinked. |
| 2 | Gilded | Taco | Shell Up | The masked ball. At midnight everybody takes off their mask. It takes off its mask. There is a mask underneath. |
| 3 | Toxic | Banana | Slip Kick | The stain. It was on the tablecloth. Then it was on the wall. It has seen your white sofa. |
| 4 | Ancient | Noodles | Slurp | The black cat. It has crossed your path from left to right. People have been turning back for seven hundred years. It only wanted to get to the other side. |
| 5 | Frozen | Ice Cream | Frost Jab | The sun went down in November. It will be back in January. Until then: this one. It is the polar night. |
| 6 | Mecha | Hot Sauce | Pepper Burst | Secret agent. Nobody knows about it. It has got it printed on its business card. |
| 7 | Voidtouched | Sushi | Blade Roll | Look at your old photographs. Right at the back, next to the tree. It is in every single one. It is a bit nearer in each. |
| 8 | Cosmic | Pizza | Cheese Wall | It turns off the stars when everybody has gone. Who left the light on in Andromeda again? |
| 9 | Prismatic | Energy Soda | Sugar Rush | It is completely black. Please scratch here. |
| 10 | Celestial | Dragon Fruit | Dragon Breath | You fell asleep on the sofa. In the morning you were in your bed. That was it. |

### 9.1 Overgrown (Bread Crumb)
**It is a flower. It blooms for one single night in a hundred years. Everybody came, with folding chairs. Then somebody blinked.**

**Colours:** night leaf #1F6B4A, petal white #FFFBE8, pollen lime #CBFF3F, stem violet #5A3E8E, dew silver #CFE9E2.

**Everyday moves:** Idle: a bud; any minute now. Walk: with its pot. Run: the watering can has fallen over. Eat: moonlight, from a saucer.

**Moment it gains the mutation (30 frames):** It yawns; a leaf comes out of its mouth (1-12); one behind its ear; its mantle goes green, thick, waxy, it folds itself up round it, tight, pointed, a bud; people come with folding chairs, flasks, a drum roll (13-18); it trembles; it opens, white, gigantic, lime light in the middle, petal after petal, the scent goes three villages far; all of them have just looked at their phones; it shuts again; see you in a hundred years (19-30).

**Its powers:** Night Swipe becomes three petals, white, sharp as paper. The enemy says that this smells wonderful. After that he says nothing more, he has got to go to sleep. Crumb Toss and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a smooth, plump egg with one big glowing crescent mark on the front, and change the rest as described. The shell is a gigantic closed bud, dark green waxy leaves lie over one another as tight as scales, violet veins, and on the front, there where the leaves do not quite meet, a crescent-shaped gap is glowing lime white, the brightest point. It is standing in a clay pot on a crooked stool in a greenhouse at night, moonlight through old glass, ferns, and all round it on folding chairs sit people in rows, professors, grandmas, a television team, a whole scout group, all of them fast asleep, with their heads on each other's shoulders. A sign: TONIGHT! In front of it on the rim of the pot sits a bee. A quite small, old one with very thick glasses and a flask. Bees go to bed at six. She has never in her life seen a night flower, but her grandmother told her about one. She has drunk eleven cups of nectar so as to stay awake. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* Soon? asks the bee. Soon, whispers the bud. Her head drops. She pulls it up again. It has seen that. It would not dream of starting without her. Hatch: at four in the morning, for her alone; one leaf, one more, and in the middle a baby with a crown of pollen, it holds out its nose: would you like the first cup?

**Baby**
> Redesign the kitten in image 1. Keep it a tiny fluffy lynx kitten with a round face, huge round eyes, long tufts on its ears, paws that are too large and a short stump of a tail, and change the rest as described. Cute and funny. The baby has practised blooming the whole day. A chubby little kitten of green leaves, with fluffy white petals round its neck like a lion's mane, yellow pollen on its nose, dewdrops on its ear tufts, one paw is still in the flowerpot. It is standing on a flowerbed in the middle of the garden, a spotlight is on it, all of the other flowers have fallen asleep, roses with rollers in, tulips, a sunflower with an eye mask. It has squeezed its eyes shut and is pushing, it has gone quite red, the petals tremble, and there it comes: poff! One single daisy, on the tip of its tail. It has turned round to it and cannot believe how beautiful it is. Its shadow, on the garden shed, large, has got a gigantic magnificent blossom, with fireworks. The bee with the thick glasses is sitting in the front row and claps with all her six feet. The lime-green light in the centre of the tiny daisy is the brightest point. Eye-level three-quarter view, whole creature and its shadow in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* Encore, calls the bee. It pushes. Poff: hiccups. Poff: a leaf. It bows, falls into the watering can. Next time I will do two, it says from in there.

**Grown**
> Redesign the young lynx in image 1. Keep it a lean lynx on long legs, with a broad cheeky face, tall tufted ears, a short mantle on its shoulders and two long tails, and change the rest as described. Clever and dangerous. It has opened. Whoever breathes in now has only himself to blame. A slim lynx of dark-green leaves and violet tendrils springs through a town at night, and behind it everything is bursting into bloom, out of drains, windows, exhaust pipes shoot flowers as large as houses, white, glowing, they snap open with a bang like umbrellas. Its mantle is a wreath of long, pointed petals, turning, sharp at the edges, its two tails are creepers with thorns that wrap themselves round towers and pull. Golden-lime pollen streams from its jaws like a storm, thick, glittering, and wherever it goes, they are falling asleep: a dragon on a roof, an army standing up, the river. The claws tear three white slashes in the night, moths as large as kites flap out. In the centre of the blossom on its chest it burns, lime white, dazzling, the brightest point. The bee rides on its head, she has got an aviator's scarf on. Low three-quarter view, dynamic pose, whole body, all four paws, both tails and its shadow in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* On the floor the shadow lifts its paw, it has got a bunch of flowers in it. For me? asks the enemy. He is touched, nobody has ever brought him flowers. He breathes in deeply. It lays him in the flowerbed, between the tulips. They move up.

**Apex**
> Redesign the great lynx in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic lynx with very long ear tufts, a broad calm face with two big glowing eyes, a huge mantle spread round its shoulders like a crescent, large curved claws and two long tails, and change the rest as described. Huge and overwhelming. A hundred years is a long time to look forward to something. It has forgotten nobody. A lynx as large as a valley lies between the mountains in the moonlight, leaf over leaf, dark green, shining with dew, woods are growing on it, and for an hour now it has been opening: round its shoulders, where the mantle was, immense petals are spreading, white, soft like snow with light behind it, a crescent, a half, a ring, they push the clouds to one side, the scent makes the stag stand still in the wood. The two tails wind down as rivers of blossoms. The long ear tufts are silver grasses. The eyes are half shut with happiness, and in the middle of the great flower, deep down in the gold, shines the light it saves for only this, lime white, warm, the brightest point. Nobody has come. They all forgot, there is nobody left who still knew it. All the chairs are empty, a hundred years of moss on them. Only on the edge of the lowest petal sits a bee. She is very, very small, her glasses have a crack. That is not the same one. That is her great-great-granddaughter. Low camera looking up, three-quarter view, whole body, ears, the open mantle and both tails in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* She told us, says the bee. Every evening before we went to sleep. She has brought something along, in a tiny flask, passed from one to the next, a hundred years long: a sip of the honey from the last time. So that you know what became of it. It drinks. It is quiet. It tastes of lime trees, of a warm summer, of a school yard, of a very old bee who did not want to miss anything. It begins to get light. The petals close, one after another. With her inside. It is warm in there. The enemy comes running round the corner with a folding chair: have I missed it?


### 9.2 Gilded (Taco)
**The masked ball. At midnight everybody takes off their mask. It takes off its mask. There is a mask underneath.**

**Colours:** mask gold #F8C643, black velvet #1A1122, burgundy #8A1B3C, pearl #FFF4E0, midnight blue #232A6B.

**Everyday moves:** Idle: fans itself. Walk: a minuet; it is alone. Run: it is one minute to twelve. Eat: under the mask; nobody has ever seen how.

**Moment it gains the mutation (30 frames):** Violins; it straightens itself (1-12); a golden mask comes flying, on a stick; it holds it up in front of itself; oh, how mysterious; velvet rolls over its shoulders, burgundy lining, a collar of pearls, feathers (13-18); the shadow has got a mask on as well, back to front; a clock strikes, DONG, twelve times; everybody takes off their mask, ahh; it does too: under it is a golden one with a moustache; under that a fox; under that a teapot; under that: us (19-30).

**Its powers:** Night Swipe becomes a fan, three times: left, right, and across the nose. Afterwards the enemy is wearing a mask that he did not have on before. He likes himself better like that. Shell Up and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a smooth, plump egg with one big glowing crescent mark on the front, and change the rest as described. The shell is of black velvet, quilted with pearls, golden ornament round it like a frame, and on it sits a golden mask with cat's eyes and feathers, on the forehead of the mask a crescent of diamonds is blazing, the brightest point. It is lying on a cushion of burgundy silk on the marble stairs in front of a palace, coaches, torches, music from the open door, thousands of candles. In the holes of the mask two eyes are moving. They are sizing up who is coming. In front of it on the fourth step stands a shoe. Of glass, a left one, very small and very beautiful. Everybody knows the story: somebody lost her here at midnight, a prince found her, he ran from house to house with her. She did fit. They were so happy that they put her down here on the stairs, only for a moment, to kiss. That was two hundred years ago. Nobody ever dances with only one shoe. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet violet background.

*Animation and VFX:* Are you with somebody? asks the mask. I am looking for my sister, says the shoe, she is a right one. The eyes blink. Hatch: the clock strikes, the mask is lifted, feathers, golden glitter, the baby bows so low that it falls down the stairs, all eleven, and lands with one paw exactly inside her. It does not fit at all. It stays in.

**Baby**
> Redesign the kitten in image 1. Keep it a tiny fluffy lynx kitten with a round face, huge round eyes, long tufts on its ears, paws that are too large and a short stump of a tail, and change the rest as described. Cute and funny. The baby has mixed something up: it thought it was fancy dress. A chubby little kitten in black velvet, a collar of pearls that hangs down to its tummy, a glass shoe on its right front paw, clink, a mask on a stick, held upside down. It is standing at the top of a long curved staircase in the most magnificent ballroom that there is, chandeliers, mirrors, five hundred people in gold and silk, they have all turned round. It has come as a carrot. It has got a green bush of leaves on its head and an orange sock pulled up as far as under its arms. It is quiet. A violinist has stopped in the middle of a note. It looks down at itself. It swallows. Behind it, on the marble wall, its shadow is wearing a wonderful evening gown, with a train, and is doing a twirl. The golden light of the chandelier in the glass shoe, throwing small suns on the ceiling, is the brightest point. Eye-level three-quarter view, whole creature and its shadow in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet violet background.

*Animation and VFX:* Then somebody claps. It is the queen. She puts her crown to one side. She takes the parsley out of the fish and sticks it in her hair. By midnight there are eleven radishes, a leek and a very happy bishop as a pea. They have never danced like that before.

**Grown**
> Redesign the young lynx in image 1. Keep it a lean lynx on long legs, with a broad cheeky face, tall tufted ears, a short mantle on its shoulders and two long tails, and change the rest as described. Clever and dangerous. One of the guests is not on the list. It has already danced with everybody. A slim lynx in black velvet sweeps through a hall of mirrors, chandeliers swing, candles go out in rows, a mantle with burgundy lining whirls round it like a wave, golden feathers, pearls spray like hail, and in every mirror it is wearing a different mask: sun, raven, dragon, a crying clown, and out of each mirror comes a paw, with golden claws, and is pulling the enemy's mask off, and below that he has got a further one, and another one. Its two tails are holding fans of razor-thin gold, snap, snap. Behind it the whole company in masks is dancing in step, a storm of silk, five hundred golden faces, all of them have got the same eyes. The clock on the wall is at one second to twelve. Its own mask has got a crack, and light is coming through there, white-gold, dazzling, the brightest point. On its front paw sits the glass shoe, sparks at every step. Low three-quarter view, dynamic pose, whole body, all four paws, both tails and its shadow in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet violet background.

*Animation and VFX:* The shadow bows first. May I have this dance? The enemy looks at the floor, then up. He can only do the one from the wedding. One, two, three. It leads. It leads him elegantly out through the window. DONG. Has anybody seen my trousers? he calls from the rose bush.

**Apex**
> Redesign the great lynx in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic lynx with very long ear tufts, a broad calm face with two big glowing eyes, a huge mantle spread round its shoulders like a crescent, large curved claws and two long tails, and change the rest as described. Huge and overwhelming. It has worn so many faces that it no longer knows which one it came with. A lynx as large as a palace sits in its own ballroom, whose roof has given way to the stars, black velvet, gold embroidery as high as gates, round its shoulders the mantle stands like an opera curtain, burgundy, thrown open, and all over it hang the masks, thousands, golden, silver, laughing, proud, terrible, each of them has been somebody for an evening. The ear tufts are peacock feathers, chandeliers are hanging in them. Its two tails lie like trains over the staircases. In front of its face it is holding a mask on a stick, as large as a gate, perfect, golden, cool. It is five to twelve. For three hundred years it has always gone before the last stroke. The great clock has a face of pearl, light falls out of it, warm gold, the brightest point, on to the empty dance floor. There stands a shoe of glass. A left one. She has got a chip at the heel. Low camera looking up, three-quarter view, whole body, ears, the open mantle and both tails in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet violet background.

*Animation and VFX:* I will stay until the end tonight, it says, but do not laugh. DONG. It lowers the mask. And the next, and the next, they fall like leaves, it rustles, it takes until the eleventh stroke. DONG. Quite underneath there is a small dark-blue kitten's face with ears that are a bit too large and one white whisker. It is not looking. It has got its eyes shut tight. Oh, says the shoe. There you are. I was looking for a right one the whole time. It opens an eye. It has still got its front paw in the air, the right one. It clinks when they dance. The enemy finds eleven thousand masks on the floor. He tries one on. It fits, he is afraid.


### 9.3 Toxic (Banana)
**The stain. It was on the tablecloth. Then it was on the wall. It has seen your white sofa.**

**Colours:** stain lime #B9F02E, blackcurrant violet #7A2FD0, sofa white #F6F4EC, bleach pink #FF8FC4, dirt black #14101C.

**Everyday moves:** Idle: gets a bit larger. Walk: under the carpet; one can see the bump. Run: whenever somebody comes with a cloth. Eat: spaghetti; in white.

**Moment it gains the mutation (30 frames):** A glass is standing at the edge of the table; it looks at it; it looks at us; it pushes it with its paw, a bit; a bit more (1-12); it has never been able to do anything about that; splosh; violet, everywhere; it bends over it: it is looking back at it; it runs up its paws, dripping, lime at the edges, shiny, it has no edges any more (13-18); it is flat; it is on the wall; somebody comes with salt; it is on the ceiling; it waves; its shadow is clean and quite shocked (19-30).

**Its powers:** Night Swipe becomes three splashes. On white. The enemy has got this shirt on for the first time today. His mother ironed it. Slip Kick and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a smooth, plump egg with one big glowing crescent mark on the front, and change the rest as described. The shell is glossy violet like thick blackcurrant juice standing upright, drops are running down and up again, lime-green edges, bubbles, and on the front a crescent-shaped patch is glowing lime white, the brightest point, it has got the shape of a grin. It is sitting in the exact middle of a white carpet, in a white room, white curtains, white chairs, a white dog with his paws in front of his eyes. All round it is a ring of kitchen roll, eleven layers, soaked. In front of it stands a salt cellar. A small chubby one of porcelain with holes in her head. Everybody knows: salt on stains, straight away. She was fetched at a run, she is a specialist. She has never lost one. She has tipped herself forward. It is looking at her, very nicely, and has made itself a tiny bit smaller, so that she will not have it so hard. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* Now hold still, says the salt cellar. It is ticklish, says the stain. One single grain falls. It giggles, all over the skirting board. Hatch: splat, in the shape of a star, five metres, right up to the lamp, and in the middle of it, only as large as a saucer, sits the baby and has got salt on its nose. Bless you, she says, before it sneezes.

**Baby**
> Redesign the kitten in image 1. Keep it a tiny fluffy lynx kitten with a round face, huge round eyes, long tufts on its ears, paws that are too large and a short stump of a tail, and change the rest as described. Cute and funny. The baby has helped with the washing. A chubby little kitten of violet juice, shiny, dripping, lime-green paws, its whiskers are splashes, bubbles come out of its ears. It is sitting in the drum of a washing machine, the round door is open, it has just stopped spinning, its eyes are still going round in circles, and it is beaming. It went in there with the white things: wedding dresses, chefs' hats, judges' collars, eleven polar bears. They are all hanging on the line behind it in the sun, in a long row, right up to the horizon, violet, with a pattern of paws. The bears as well, with pegs on their ears, they are looking at each other. One of them finds that it rather suits him. The salt cellar is standing on the packet of washing powder, holding on to the scoop. The lime-white shine in the bubble that is just coming out of its nose, and in which one sees all of the violet washing, is the brightest point. Eye-level three-quarter view, whole creature and its shadow in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* It has found something else: a sock, still white. It looks at it. It looks at the salt cellar. No, she says. It puts its tongue out of the corner of its mouth and lays one toe on it. Plip. There, it says. Now it belongs.

**Grown**
> Redesign the young lynx in image 1. Keep it a lean lynx on long legs, with a broad cheeky face, tall tufted ears, a short mantle on its shoulders and two long tails, and change the rest as described. Clever and dangerous. It has seeped through. Now it is in the flat below you too. A slim lynx of violet liquid bursts out of a white wall, as if it were water, splashes hang in the air like claws, lime at the edges, its legs are running and growing out of puddles, its mantle a wave, as high as the house, with froth, foaming over a snow-white city: white towers, white cars, a wedding in front of a white church, all of them running, veils flying. Its two tails crack like wet cloths, each one paints a street. Where it lands, everything gets paws: benches, buses, statues stand up in violet and come too. An army of cleaning ladies in rubber gloves is marching against it, hoses, foam, pink bleach like lightning. It opens its jaw, out of it breaks lime-white light through all that juice, the brightest point. The salt cellar is sliding along its back like a surfer, all her holes open, snowing. Low three-quarter view, dynamic pose, whole body, all four paws, both tails and its shadow in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* The shadow lifts its paw. It is holding a very full glass in it. The enemy is standing on his new carpet. No, he says. Please. The shadow looks at him. It pushes. A little bit. It keeps its eyes on him the whole time while it is doing it.

**Apex**
> Redesign the great lynx in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic lynx with very long ear tufts, a broad calm face with two big glowing eyes, a huge mantle spread round its shoulders like a crescent, large curved claws and two long tails, and change the rest as described. Huge and overwhelming. Everything white is afraid of it. Nobody ever asked what it is afraid of. A lynx of violet and lime lies over a completely white land, as large as a lake, as high as a mountain, shining, slow waves run through it, its mantle is one single splash which has stopped in the air, like a crown, like a crescent, with drops as large as houses, and in each of them the world is hanging, upside down. The two tails trickle down as rivers. Its face is wide, a little blurred at the edges, it can never hold its shape for long. All that it touches stays violet. Everybody has gone away. They have put up a fence, with a sign. Its great eyes are looking at something between its paws, and there it is shining, lime white, soft, the brightest point: there it has left a circle free, as large as a plate, snow white, it is holding its breath round it. In it stands a salt cellar, one of her holes is blocked. She is the only thing that it has never got anything on. Low camera looking up, three-quarter view, whole body, ears, the open mantle and both tails in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* You are still quite clean, it says. That is not always so nice, she says. Everybody else has been somewhere. She looks at her white porcelain. She thinks of the tablecloth, that first one, washed at ninety degrees, folded, put in the cupboard, never used again. She takes a step forward. No! it says. It would like to move back, it is everywhere. She lays her hand on it, quite softly. When she takes it away, there is a violet print on her tummy, five fingers, it looks like a flower. It does not come off. Good, she says. Now everybody can see that I was there. The next day somebody takes down the fence. A child is wearing a T-shirt with a paw on it. They are sold out by lunchtime. The enemy is holding his white sofa in front of himself as a shield.


### 9.4 Ancient (Noodles)
**The black cat. It has crossed your path from left to right. People have been turning back for seven hundred years. It only wanted to get to the other side.**

**Colours:** timber brown #5B4132, candle ochre #E0A54A, charm aqua #4BEFD8, clover green #3E8C4C, old parchment #EAD9B4.

**Everyday moves:** Idle: sits down on Friday. Walk: from left to right; everybody stops. Run: from right to left; is that better? Eat: spilled salt; over the left shoulder.

**Moment it gains the mutation (30 frames):** It would like to cross a street; a man comes; he sees it; he goes pale; he turns round; he goes home (1-12); it takes a step back; so does everybody; half-timbered houses, a crooked moon, somebody rings a bell; its fur gets shaggy, charms, a horseshoe, garlic, eleven amulets, they are all against it (13-18); it walks under a ladder; it opens an umbrella indoors; it breaks a mirror: seven years; there; it sits down in the middle of the road, thirteen o'clock; it sighs (19-30).

**Its powers:** Night Swipe becomes bad luck. Quite small bad luck, three times: shoelace, bucket, rake. Slurp and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a smooth, plump egg with one big glowing crescent mark on the front, and change the rest as described. The shell is of dark old wood with iron bands like a chest, somebody has nailed everything on to it that is supposed to help: horseshoes, a rowan twig, a small woollen rabbit, red thread, chalk signs, it is so covered with them that one can hardly see it, and in the middle, out of a crescent-shaped gap, aqua light is glowing, the brightest point, through it one sees an eye that does not know what it has done. It is lying at a crossroads in front of a small medieval town, at night, fog, crooked houses, all the shutters closed, thirteen ravens on a signpost. All the footprints go up to it, and back again. In front of it in the grass stands a clover. She has got four leaves. She was picked by every child in the village, and lost again. She has brought luck to everybody. Whoever has her on him is not afraid. Nobody has ever asked if she would like to go somewhere herself. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* Careful, says the egg, I bring bad luck. I do the opposite, says the clover, I would so like to have a day off. She leans against it. Nothing happens. Nothing at all. It is wonderful. Hatch: the horseshoes drop, clang, clang, clang, on the thirteenth stroke the lid flies open, and the baby jumps out, across the path, from left to right. The clover walks behind it, right to left. There. Now that is settled.

**Baby**
> Redesign the kitten in image 1. Keep it a tiny fluffy lynx kitten with a round face, huge round eyes, long tufts on its ears, paws that are too large and a short stump of a tail, and change the rest as described. Cute and funny. The baby wants to go across the road. A chubby little shaggy kitten in dark brown and black, the biggest amulet of the town round its neck, garlic behind its ear, a horseshoe as a hat. It has put one paw on the street. On the left and on the right everything has stopped: carts, a knight, a wedding, geese, monks, a queen in a sedan chair, everybody has gone white, is spitting over his shoulder, crossing fingers, is walking backward three times round a tree. The road has been closed since Tuesday. The baby is holding up a sign, it has written it itself, with chalk, in very crooked letters: SORRY. IT IS ONLY BECAUSE OF THE BALL. The ball is lying on the other side. It is small and red. The clover is sitting on the horseshoe and is waving everybody through like a traffic warden, nobody dares to. On the wall of the inn its shadow is just juggling with three black cats. The aqua light in the amulet is the brightest point. Eye-level three-quarter view, whole creature and its shadow in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* It takes the paw back. It sits down. Its lower lip is trembling. Then a very small girl comes, out of the wedding, she has got a tooth missing. She walks across, from right to left, fetches the ball, and brings it to it. All of them hold their breath. She has found a coin while doing so.

**Grown**
> Redesign the young lynx in image 1. Keep it a lean lynx on long legs, with a broad cheeky face, tall tufted ears, a short mantle on its shoulders and two long tails, and change the rest as described. Clever and dangerous. Friday the thirteenth has got up on the wrong side of the bed. It has brought it along. A slim, shaggy lynx leaps over the roofs of a medieval town, lightning, thirteen moons, its mantle is of black feathers and torn superstition, mirrors shatter in front of it, and in each splinter there is one more of it, running, from left to right, from right to left. The claws are bent horseshoe iron, glowing aqua, at its neck a hundred amulets are rattling, all of them burst. Its two tails knock over whatever there is: ladders, salt, eleven thousand slices of bread, all of them landing butter side down. Umbrellas open in the houses, the roofs fly off. Behind it, on the ground, bad luck is running, a whole pack of little black cats with rakes. In its eyes aqua lightning burns, the largest amulet on its forehead has cracked and light is breaking out, white and aqua, the brightest point. The clover is clinging to its ear, all four leaves crossed. Low three-quarter view, dynamic pose, whole body, all four paws, both tails and its shadow in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* On the floor the shadow crosses the enemy's path. He turns round. There it goes too. He turns round. He stands still, touches wood, throws salt, spits three times. He has put his foot in a bucket while doing it. That was not me, says the lynx. You did that all on your own.

**Apex**
> Redesign the great lynx in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic lynx with very long ear tufts, a broad calm face with two big glowing eyes, a huge mantle spread round its shoulders like a crescent, large curved claws and two long tails, and change the rest as described. Huge and overwhelming. They have blamed it for everything. The hail, the milk, the left leg of the miller. It has carried all of it, since somebody had to. A lynx, as high as the night over an old town, shaggy, black-brown, silver at the edges, lies round the walls like a second wall, its mantle is of a thousand years of rumours, one hears them, a whispering, embroidered with horseshoes, eyes, stars, hands. The ear tufts smoke like chimneys. In its fur they are all living: ravens, bats, toads, everybody who had to leave. The two tails close off both of the gates, so that nothing gets in. One does not know that in there. They have got candles in their windows against it, a hundred thousand of them, and all of that light is mirrored in its eyes, warm, and the largest, an old lantern with aqua glass, they have hung up right in front of it on the tower, so that it will stay away, the brightest point. Before its paw in the snow stands a clover with four leaves. She has been dried, in a book, for four hundred years. She is brittle. Low camera looking up, three-quarter view, whole body, ears, the open mantle and both tails in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* Tonight something is coming over the mountains, large, with teeth, it is hungry and has seen the lights. The lynx gets up. You could just let it come, says the clover. It looks at her. It walks out there, over the snow, and lies down right across its path. From left to right. The thing stops. It looks at the black cat. It thinks. It turns round. In the morning there is one track in front of the gate, huge, and it turns back. The people stand there for a long time. Then someone fetches a saucer. Milk. Somebody has laid a leaf beside it. That was luck, they say. That was not me, the clover wants to shout. The lynx puts its paw in front of her, quite softly. Let them, it says. The enemy has decided not to go outside on Fridays.


### 9.5 Frozen (Ice Cream)
**The sun went down in November. It will be back in January. Until then: this one. It is the polar night.**

**Colours:** polar night blue #101C4F, snow lilac #DCE3FF, aurora green #58F0A8, frost cyan #66EFFF, lamp amber #FFB84A.

**Everyday moves:** Idle: is dark. Walk: still. Run: there is no hurry; it is Tuesday until February. Eat: breakfast; in the dark; dinner; in the dark; which was which?

**Moment it gains the mutation (30 frames):** The sun touches the horizon; it looks at it; it waves; it goes down (1-12); it waits; it keeps on waiting; it gets out a blanket; snow falls on its back, its fur goes thick, frosty blue, icicles on its whiskers, northern lights run along its mantle, green, cyan (13-18); somebody is knocking on the horizon from below; it says: occupied; it lies down across it; on its tummy there is a calendar: seventy-one days; it gets itself comfortable (19-30).

**Its powers:** Night Swipe becomes three stripes of winter. The enemy has got goose pimples, chattering teeth, and suddenly the wish for soup. Frost Jab and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a smooth, plump egg with one big glowing crescent mark on the front, and change the rest as described. The shell is of deep blue ice, as thick as a glacier, stars are frozen into it, snow on the top like a bobble hat, green and cyan northern lights are moving in it as if behind a window, and on the front a crescent of frost is shining, cyan white, the brightest point. It is lying on the edge of a tiny village at the end of the world, six red wooden houses up to their windowsills in snow, lamps in every pane, it is twelve o'clock at noon and pitch dark. In front of it on a fence post stands a cockerel. Small, puffed up like a ball, a scarf, a woolly hat over his comb. He has got one single job: when the sun comes up, he calls. He has been standing there since the twenty-second of November. He has drawn breath. He has kept it ready for thirty-eight days. His cheeks are as round as two apples. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Not yet, says the egg. The cockerel nods, his cheeks are bulging. And now? they ask. Not yet. Hatch: the ice cracks along the crescent, green light shoots right up to the stars, he cannot hold it any longer: COCK-A-DOODLE; that is not the sun, that is a kitten. All six houses have already put the coffee on. Sorry, says the kitten, and pulls the night up again.

**Baby**
> Redesign the kitten in image 1. Keep it a tiny fluffy lynx kitten with a round face, huge round eyes, long tufts on its ears, paws that are too large and a short stump of a tail, and change the rest as described. Cute and funny. The baby is supposed to go to bed when it gets light. It is now the sixty-fourth day. A chubby little kitten, ice blue, thickly furred like a snowball, frost on its ear tufts, green northern lights run over its tummy when it laughs. It has been awake for two months. It has built with the snow in front of the village: a snow cat, a further one, a snow city, with a town hall, a bypass, three thousand snow citizens, each with a different nose. It is just putting the last tiny hat on somebody. Its eyes are rings, deep violet, one of them has already shut, it is swaying. From all the six houses people are looking out with toothbrushes in their mouths, it is either seven in the morning or seven at night, there is a dispute about that. The cockerel is sitting on the snow town hall as the mayor, wrapped up, his beak held shut with both wings. The amber lamp in his hand, with a cyan ring of frost round it, is the brightest point. Eye-level three-quarter view, whole creature and its shadow in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* It yawns. Are you tired? asks the cockerel through his nose. It shakes its head, falls backward into the snow, all four paws up, asleep. He puts his scarf over it. Now he may not even whisper. That will be until January.

**Grown**
> Redesign the young lynx in image 1. Keep it a lean lynx on long legs, with a broad cheeky face, tall tufted ears, a short mantle on its shoulders and two long tails, and change the rest as described. Clever and dangerous. The light has been switched off. All over the world. It wants to have the whole year. A slim lynx of blue ice and northern lights storms across the edge of the Earth, snowstorm behind it, a wall as high as the sky, and wherever its paws strike, day freezes: a beach with palms, sunshades, bathers in the middle of a jump, everything is blue, crackling, stars shoot up above it. Its mantle is one single aurora, green, cyan, violet, as long as the horizon, cracking like a flag, its two tails sweep the last light together like leaves. The claws are icicles, they are tearing three long cyan slashes in a sunset, behind them is winter. In its jaw, held between its teeth by one ray, struggling, small, orange, is the sun, blinking. Its light breaks out between the frosty teeth, dazzling, cyan at the edge, the brightest point. The cockerel rides on its neck with skis on, he has drawn a very great deal of breath. Low three-quarter view, dynamic pose, whole body, all four paws, both tails and its shadow in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* The shadow lifts its paw, but in the dark one cannot see any shadow. The enemy thinks that this is unfair. He strikes a match. There it is. It is right next to him, large, on the snow. It waves. It blows his match out.

**Apex**
> Redesign the great lynx in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic lynx with very long ear tufts, a broad calm face with two big glowing eyes, a huge mantle spread round its shoulders like a crescent, large curved claws and two long tails, and change the rest as described. Huge and overwhelming. Everybody counts the days until it goes. It has counted along with them, it did not want them to notice that it could hear. A lynx of polar night, as large as the end of the world, lies round a small village like a ring of mountains, deep blue, snow on its back, soft, its mantle is raised high up over the roofs like a tent, and on the inside of it burn all the stars, and northern lights, green, cyan, lilac, drift through like curtains when someone goes past. The ear tufts are wisps of frost. Its breath is mist. Its two tails lie across the horizon, exactly there, where a thin strip of orange already begins. It is the last day. In every window stands a lamp, but the largest light hangs on its own claw, tiny on it, an old amber lantern in a ring of cyan frost, the brightest point: it has held that one up for the school bus, every morning. On the fence stands the cockerel. Seventy-one days. His cheeks are gigantic. All of them have come out, children, sledges, trumpets, WELCOME BACK is written on a banner. That is not meant for it. Low camera looking up, three-quarter view, whole body, ears, the open mantle and both tails in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* I will be going then, it says, very quietly, so that it does not spoil it for them. It draws in one tail. Orange. The cockerel looks at the sun. He looks at the lynx, how it is rolling up its stars, neatly, one by one. He has got all that breath. He turns round. He crows it out: not at the sun. At it. It is so loud that the snow falls off every roof. It is quiet. Thank you, he says, quite empty, for the stars. A child lifts its mitten. Then all of them. On the banner, on the back, in small letters: SEE YOU IN NOVEMBER. It goes green and cyan and lilac, right up to the ears. The enemy has got sunburn in the first minute.


### 9.6 Mecha (Hot Sauce)
**Secret agent. Nobody knows about it. It has got it printed on its business card.**

**Colours:** stealth steel #1D2430, visor cyan #28E4FF, laser red #FF2D44, dinner-jacket white #F4F7FA, titanium #8C9AA8.

**Everyday moves:** Idle: reads a newspaper; there are two holes in it. Walk: along the wall; there are three metres of room. Run: the music is getting faster. Eat: swallows the message; asks for the menu.

**Moment it gains the mutation (30 frames):** A telephone rings, in a banana; it picks it up (1-12); yes; yes; understood; a stealth suit of steel plates clicks over it, a bow tie, a visor with cyan crosshairs, whirr; in each paw something different: a magnet, a grappling hook, a hairdryer (13-18); it does a roll across the picture, although nobody is there; red laser beams; it climbs over, under, through; the shadow just walks straight across: BEEEEP; it takes off a false moustache; underneath is a real one (19-30).

**Its powers:** Night Swipe becomes the three laser beams, one, two, three, very close past the tie. The enemy admits everything. Nobody had asked. Pepper Burst and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a smooth, plump egg with one big glowing crescent mark on the front, and change the rest as described. The shell is of matt dark steel, smooth, made of plates that fit together without a gap, without a single screw, a thin line of cyan light runs round it, and on the front glows a crescent-shaped scanner, cyan white, the brightest point: PLEASE LOOK INTO THE LIGHT. It is standing on a pedestal of glass in the middle of a white room, red laser beams criss-cross all round it, cameras, a thick round door, a sign: THERE IS NOTHING HERE. In front of it on the floor stands a pen. A silver, very elegant one. He is Special Equipment. He can: open doors, take photographs, see through walls, he is a radio, a boat, and, if one turns the cap to the left, a small helicopter. He has saved the world six times. Yesterday somebody wanted to write down a shopping list with him. It did not work. That has been bothering him ever since. He has been trying it out on the floor, in secret: nothing, only a scratch. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* Password? asks the egg. The pen thinks. Milk, he says, eggs, bread. The light blinks: correct. Hatch: the plates slide apart without any sound, mist, a dramatic pause, a rope comes down from the ceiling, the baby slides down on it, wearing a dinner jacket, and gets stuck exactly one centimetre above the floor. It hangs there. It does the introduction all the same.

**Baby**
> Redesign the kitten in image 1. Keep it a tiny fluffy lynx kitten with a round face, huge round eyes, long tufts on its ears, paws that are too large and a short stump of a tail, and change the rest as described. Cute and funny. The baby is on a secret mission: the biscuits. A chubby little robot kitten of dark steel with a bow tie, black sunglasses, crooked, an earpiece as large as its ear, suction cups on all its paws. It is hanging by a thin rope from the kitchen ceiling, flat in the air, all four legs stretched out, one centimetre above the biscuit tin. It has put red woollen threads all round it, from chair to chair, so that it will be harder, there are little bells on them. It is holding its breath. One drop of oil hangs from the tip of its nose. At the table, half a metre away, sit the parents with their coffee, they have been holding a newspaper up in front of their faces for an hour, one can see the paper trembling. The silver pen is dangling from its collar and is whispering coordinates. On the fridge its shadow is just eating a biscuit. The cyan light in its visor, in which one single biscuit is mirrored, is the brightest point. Eye-level three-quarter view, whole creature and its shadow in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* The drop falls. Pling. Nobody moves. It gets the tin, pulls the rope, whizzes up, bonk, ceiling, whizzes down, biscuits all over. Then it is quiet. Did you hear something? says the father. No, says the mother. It must have been the wind. The wind says: miaow.

**Grown**
> Redesign the young lynx in image 1. Keep it a lean lynx on long legs, with a broad cheeky face, tall tufted ears, a short mantle on its shoulders and two long tails, and change the rest as described. Clever and dangerous. This picture will destroy itself in five seconds. Four. A slim lynx of dark steel in a white dinner jacket bursts out of the thirtieth floor, backward, glass rains, behind it the villain's whole mountain is exploding, orange, its visor is glowing cyan, targets are blinking in it, from its shoulders shoot two black gliders like a mantle, and while it is falling, it is doing eleven things: with one paw it is defusing a rocket, with the other it is signing an autograph, one tail is holding a helicopter, the other one a tray with a glass, not a drop is spilled. Red laser beams hiss past, crossing each other like a net, it turns between them as in a dance. Men with identical sunglasses, three hundred, on skis, on sharks, on a very fast sofa. The claws are cutting beams, cyan white, three of them, slicing right through a giant satellite dish, the brightest point. The pen is flying next to it, his cap is a rotor, he is out of breath. Low three-quarter view, dynamic pose, whole body, all four paws, both tails and its shadow in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* The shadow pulls up its collar. We have been expecting you, says the enemy, and turns round slowly in his chair, a cat on his lap. It is purring. He strokes it. He has not got a cat. He looks down. Good evening, it says.

**Apex**
> Redesign the great lynx in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic lynx with very long ear tufts, a broad calm face with two big glowing eyes, a huge mantle spread round its shoulders like a crescent, large curved claws and two long tails, and change the rest as described. Huge and overwhelming. There is no file on it. There is no photograph, no name, no birthday. It has insisted on that. Then it was its birthday. A lynx of dark steel, as large as the city whose secrets it is keeping, sits on the skyscrapers by night, almost not to be seen, only the edges glow cyan, its mantle is of glass fins, black, spread like a radar, in them a million windows are mirrored, each one a small secret: somebody is baking a cake, somebody is practising a yes. The ear tufts are aerials, listening. The two tails lie across the bridges like cables. In its visor the lines are running, faster and faster, everything is safe, everything is quiet, and then there is one more, quite at the bottom: TODAY. That is all. Nobody knows about it, it did its work very well. On its claw there is balancing a tiny cake, one candle on it, it bought it itself, in a wig. The flame stands quite still, cyan white, the brightest point. In front of it stands a pen. He is worn smooth, the rotor hums, his microfilm is full. Low camera looking up, three-quarter view, whole body, ears, the open mantle and both tails in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* Make a wish, says the pen, that is what they say. It does not know how one does that. It has only ever known what other people wish for. He looks at it. He has practised in secret, every night, for forty years. He does not need to be able to do all of the rest of it. He puts himself on the paper napkin. He presses. Scratch. Scratch. And then, blue, trembling, crooked, the first word of his life: YOU. He breathes out. He writes some more: happy birthday. It is the only thing that has ever been written down about it. It reads it. It ought to eat it now, that is the rule. It folds it up very small and puts it in under the plate over its heart. It is breaking the rule. From the other side of the street somebody sings. It is the enemy. He has got it on tape.


### 9.7 Voidtouched (Sushi)
**Look at your old photographs. Right at the back, next to the tree. It is in every single one. It is a bit nearer in each.**

**Colours:** negative black #0A080F, sepia violet #5B3F78, flash magenta #FF2B9B, paper bone #EDE2D6, darkroom red violet #7A1E55.

**Everyday moves:** Idle: is in the picture. Walk: only between two pictures. Run: is in the next one already. Eat: the fourth sandwich; there were only three of you at that picnic.

**Moment it gains the mutation (30 frames):** Click, a flash; it is standing there (1-12); click; it is standing there, a bit further to the left; its fur gets grainy, grey-violet, a white edge runs round it, scratches (13-18); click; it is standing very near; the eyes are two bright dots as when one forgets to switch off the flash; click; it is gone; we look at the last picture: we are in it, from behind; it is just laying its paw on our shoulder; there is a date on the back; it is today's (19-30).

**Its powers:** Night Swipe becomes three flashes. On the first picture stands the enemy. On the second he is looking behind him. On the third picture there is a very nice meadow. Blade Roll and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a smooth, plump egg with one big glowing crescent mark on the front, and change the rest as described. The shell is of black, stiff photo card, old photographs are stuck all over it, bone-coloured with wavy white edges, a birthday, a beach, a school class, a wedding, and in each one of them, quite at the back, there are two bright points. On the front, instead of a crescent, there is a crescent-shaped tear, through it shines hot magenta, the brightest point, as in a darkroom. It is standing in an attic, in an open suitcase, dust, moonlight, an album has fallen open next to it, there is one empty place in it, with photo corners. In front of it on three thin legs stands a camera. An old folding one with a bellows like an accordion and one big glass eye. She took all of them. She has never seen what was behind the people, one always looks only at the faces. Today she has gone through the album. She has gone through it backward. She has not breathed since. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Smile, please, says somebody in the egg. That is her sentence. She had not said anything. Her shutter goes off, for fright: click. Hatch: there is no noise at all; a picture comes out of her at the front, slowly, still damp; one sees the attic on it, the suitcase, the shell, open. Next to the camera sits a kitten and has got its paw round her. She does not look to the side.

**Baby**
> Redesign the kitten in image 1. Keep it a tiny fluffy lynx kitten with a round face, huge round eyes, long tufts on its ears, paws that are too large and a short stump of a tail, and change the rest as described. Cute and funny. The baby wants to be in the family photograph. It is so cute. A chubby little kitten, grainy grey-violet like an old picture, with a wavy white edge round it, as if somebody had cut it out, its eyes two shining magenta discs. It is a summer garden, a big family has lined up, three rows, all of them in their Sunday best, all have stopped smiling, for they have just counted. There are seventeen of them. There were sixteen. It is sitting in the middle of the front row on an aunt's lap, its paws folded, combed with water, a bow round its neck, and is smiling so hard that all its teeth are showing, there are rather a lot. Everybody is staring straight ahead. The aunt is stroking it. She is doing it very evenly. In the camera on its three legs, which are knocking together, one sees the picture the wrong way up, and there it is sitting on another lap. The magenta gleam in its eyes is the brightest point. Eye-level three-quarter view, whole creature and its shadow in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* One more, it asks, for safety's sake? Click. In the evening they look at the picture. It is lovely. They look so happy. They can no longer say which one of them came along to the party that day. It must be somebody from Uncle Herbert's side.

**Grown**
> Redesign the young lynx in image 1. Keep it a lean lynx on long legs, with a broad cheeky face, tall tufted ears, a short mantle on its shoulders and two long tails, and change the rest as described. Clever and dangerous. It is not in the photo now. Look away from the photo. A slim lynx climbs out of a picture on the wall, the glass bursts, front paws are here already, with claws like splinters of negative, black and clear, violet at the edge, the hindquarters are still flat and sepia in a summer from 1931. It is grainy, scratched, it judders like an old film, at every judder it is a bit nearer. Its mantle is of film strips, hundreds of metres, rattling, light shoots through the holes, in each little frame there is somebody running. The two tails wind round the frames along the whole wall, and out of all the pictures things are coming: grey bathers, a wedding party with blurred faces, a stuffed bear, a steamship, sideways. Flash bulbs explode, magenta, bang, bang, and with each one the shadows are somewhere else. Its eyes burn like two flashes, hot magenta, white in the middle, the brightest point. The old camera is running down the corridor on her three legs, she is taking photographs behind her. Low three-quarter view, dynamic pose, whole body, all four paws, both tails and its shadow in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The shadow is looking at us and makes a square with its paws: hold still. The enemy has learned that one must not move in photographs. He holds still. He is good at it. He is still holding still on Sunday, long after everybody else has gone home for cake.

**Apex**
> Redesign the great lynx in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic lynx with very long ear tufts, a broad calm face with two big glowing eyes, a huge mantle spread round its shoulders like a crescent, large curved claws and two long tails, and change the rest as described. Huge and overwhelming. It has never been in anybody's way. It only always stood where nobody was looking. A lynx as large as the dark at the back of every picture stands in an endless room whose walls are photographs, thousands, millions, bone white, up to where one cannot see any more, all the days that there ever were, birthdays, snowmen, first bicycles, and they are the only light. It is black and grainy, violet at the edges, scratched, its mantle of film falls round it, rustling, each frame a summer. The ear tufts are two scratches in the dark. Its two tails go into pictures and come out of others. Its face is quite blurred, for it has always moved, only the eyes are sharp, two discs, hot magenta, the brightest point, and they are wet. In its paw it is holding one picture. There is nothing on it but a meadow and a tree. In front of it stands an old camera, her bellows is patched with sticky tape. One single plate is still in her. She has saved it up for a long time. Low camera looking up, three-quarter view, whole body, ears, the open mantle and both tails in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* What are you looking for on that one? she asks. Me, it says. Everybody else has got a picture where he is at the front. She thinks of all the albums. It is true. She has never in her life focused on it. She stretches out her three legs, right up. She looks, for the first time, exactly there. It gets sharp. There are whiskers. There is a chipped tooth, a white spot under its chin. It does not know what to do with its paws. Come a bit closer, she says. That is enough. Smile, please. It takes a while; it has got to practise. Click. The picture comes, damp, she hangs it up, in the middle, over all the others. It looks at itself for a long time. After that evening it is in none of your photographs any more. Quite at the back, next to the tree, there is now only the enemy.


### 9.8 Cosmic (Pizza)
**It turns off the stars when everybody has gone. Who left the light on in Andromeda again?**

**Colours:** universe navy #0F1547, star white #FFFFFF, standby cyan #5FE4FF, work-coat lilac #8E86D9, fuse-box copper #C98A5A.

**Everyday moves:** Idle: jingles its keys. Walk: click; click; click. Run: a supernova has been left on. Eat: a sandwich; by the light of the last one.

**Moment it gains the mutation (30 frames):** It yawns; it looks at its watch: closing time (1-12); a lilac overall coat falls over its shoulders, a bunch of keys as large as its tummy, a cap; stars get caught in its fur (13-18); it reaches up, takes hold of a tiny cord, click, one star off; click; click; whole constellations, one after the other; it shakes its head: what that all costs; it writes a note: THE LAST ONE TURNS OFF THE SUN, PLEASE; it sticks it on; it is dark; it bumps its toe on Jupiter (19-30).

**Its powers:** Night Swipe becomes three switches, click, click, click. The enemy stands in the dark. He hears it walking away, jingling. Hello? he says. There is still somebody in here! Cheese Wall and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a smooth, plump egg with one big glowing crescent mark on the front, and change the rest as described. The shell is deep navy like the space between two galaxies, a door is painted on it in copper, with rivets, like that of a fuse box, a bunch of keys is hanging on it, and on the front glows a crescent, white, cyan at the edge, the brightest point, under it is a sign: NIGHT SWITCH. It is floating in the universe after closing time, nearly all the stars have already been covered with little dust sheets, a bucket, a mop, a ladder is leaning against the Milky Way. In front of it, on the very last hook, hangs a small star. She is the smallest there is, white, with five blunt points and a nightie. She ought to have been switched off long ago. She has been turned round to the wall and is pretending to be asleep. She has never told anybody: she is afraid of the dark. She did ask what comes when one is off. Nobody knew. They were all off. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Click, goes the egg, practising. The star flinches. Click. She holds on to the hook. Hatch: the little door flies open, the light falls out in one long strip, the baby stands there in a much too large cap with a torch, checks off its list, gets to the very last line, looks at her. She is quivering. It looks round. It puts a tick next to it. It leaves her on.

**Baby**
> Redesign the kitten in image 1. Keep it a tiny fluffy lynx kitten with a round face, huge round eyes, long tufts on its ears, paws that are too large and a short stump of a tail, and change the rest as described. Cute and funny. The baby is on its first night shift. It has found the big switch. A chubby little kitten in navy with stars in its fur, a lilac work coat down to the floor, one hundred and four keys on a ring round its tummy, a cap over both ears. It is standing on tiptoe on a stack of planets in front of a gigantic old fuse box, copper, a thousand levers, each with a little label: MARS. MOON. ORION (LEFT KNEE). It has pulled down the largest. It says MAIN on it. All round it, it has gone pitch dark, for the whole universe, billions of light years, everybody has gone quiet. It has got its paw still on the lever and its other one in front of its mouth, its eyes are gigantic. The smallest star is sitting on its cap like a miner's lamp, white, cyan at the edge, the brightest point, she is the only thing that is still on. In this little light one sees round them: eyes, thousands, from all the planets, somebody is holding a toothbrush. Eye-level three-quarter view, whole creature and its shadow in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Oops, it says. It pushes it up again. Humm. Plink, plink, plink, plink. It takes a while until everything is burning again. All the clocks in the world are blinking: 00:00. For two seconds it was quiet everywhere at once. Everybody finds that it was quite nice, actually.

**Grown**
> Redesign the young lynx in image 1. Keep it a lean lynx on long legs, with a broad cheeky face, tall tufted ears, a short mantle on its shoulders and two long tails, and change the rest as described. Clever and dangerous. Somebody is not paying his electricity bill. It has come in person. A slim lynx in navy, full of stars, leaps from galaxy to galaxy, its lilac coat is flying like a mantle, a ring with keys as large as moons is whirling at its hip, and with every blow of its paw suns go out, whole spirals, in a row, like windows in a high-rise, only a wisp of smoke remains. Its two tails are thick black cables with plugs, they are whipping sockets out of planets. Behind it is perfect darkness, clean, with edges, one can see where it has already been. In front of it an entire empire of light is defending itself, golden space stations, advertisements for toothpaste as large as a nebula, an emperor on a throne of a million bulbs. The claws pull down three glaring slashes, white with cyan edges, in the middle of his throne, the brightest point, sparks as large as comets, FUSE. The smallest star is riding in its breast pocket and shines the way. Low three-quarter view, dynamic pose, whole body, all four paws, both tails and its shadow in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* The shadow has got its paw on the switch. The enemy presses against the wall. That is the wall with the switch. He feels something behind his back. Do not, says the lynx. Click. It was he himself. It writes that down.

**Apex**
> Redesign the great lynx in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic lynx with very long ear tufts, a broad calm face with two big glowing eyes, a huge mantle spread round its shoulders like a crescent, large curved claws and two long tails, and change the rest as described. Huge and overwhelming. Some day all of the stars will have burned long enough. Then somebody goes round once more and looks whether they are covered up. A lynx of night, so large that the darkness between the galaxies is its fur, walks very slowly through the end of the universe, its mantle is spread wide, deep navy, on the inside hang the ones that it has already put out, small, silver, each one in a little bag with a name on it, they are asleep. The bunch of keys is quiet, it is holding it tight, so that it does not jingle. The ear tufts brush along the last mist. The two tails wipe the floor behind it. Its great face is tired and kind. It has got a list, as long as time, everything is ticked off, all the suns, all the moons. There is only one more on it. The smallest. She is hanging there on her hook, in all this immense blackness, white, a bit cyan, five blunt points, the brightest point, the only one. It has skipped her every evening since the first. She is very old now. She is flickering. Low camera looking up, three-quarter view, whole body, ears, the open mantle and both tails in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* I believe, says the star, that I have to, this time. It sits down. It does not reach for the cord. Are you still afraid? it asks. She thinks. A bit. Then it does something that is on no list: it takes off its mantle. It lays it round her, and there inside they all are, a hundred billion, they have woken up from her light, one after another they come on, very quietly, only for the inside. That is what it looks like, it says, when one is off. Oh, she says. Oh, but that is. Click. She did it herself. It is dark. It sits there for a while. Then it hangs its cap on the empty hook, breathes in, and somewhere, right at the back, something goes: plink. The enemy has left his fridge open.


### 9.9 Prismatic (Energy Soda)
**It is completely black. Please scratch here.**

**Colours:** scratch black #17171C, red #FF2A3D, orange #FF8C18, yellow #FFE220, green #16D867, blue #1C8AFF, violet #A23AFF, white #FFFFFF.

**Everyday moves:** Idle: holds its back out to us. Walk: against something rough; all the time. Run: past a hedge; oh, how beautiful. Eat: leaves crumbs, black ones, everywhere.

**Moment it gains the mutation (30 frames):** It is black, all of it, matt, like wax; boring, says somebody (1-12); its ear itches; it scratches itself: ritsch; underneath it is red; it stops; it looks at its claw; ritsch: orange, yellow (13-18); it scratches a star on its tummy, a spiral, its whole back on a tree trunk, up, down, black flakes fly, and beneath: green, blue, violet, all of it, blazing; it had that on under there the whole time; nobody had told it (19-30).

**Its powers:** Night Swipe becomes exactly that: three scratches in the air, and behind the air everything is colourful. The enemy looks behind the scratch. He would like to go there. His hat has already left. Sugar Rush and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a smooth, plump egg with one big glowing crescent mark on the front, and change the rest as described. The shell is matt black like wax on card, completely, and somebody has begun to scratch a picture into it, with thin lines, and in each line red, orange, yellow, green, blue, violet are blazing out from below, pure and hard: a house, a sun, a cat with a very long tail, and quite at the front a crescent, scratched free all the way, in it white light with all the colours at its edge, the brightest point. It is lying on a desk in a classroom, black crumbs all round it, rain at the window. In front of it stands a little stick. A plain thin wooden one, sharpened at one end, he comes with it, they are always in the packet. The others in the pencil case have got colours, they are terribly beautiful. He has not got any. When he draws on white paper, there is nothing to be seen. He has always believed that there is simply nothing in him. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* There, says the egg, a bit further down. He scratches. He has never been asked for anything before. Ohhh, goes the egg. Under his foot it turns yellow, green, blue. He looks at himself. That was me? Hatch: from the inside, with ten claws at once, ritsch, ratsch, a firework of lines, the last bit of black falls, and the baby stands there and has got a small patch left, on its forehead. It leaves that. That is for you, it says.

**Baby**
> Redesign the kitten in image 1. Keep it a tiny fluffy lynx kitten with a round face, huge round eyes, long tufts on its ears, paws that are too large and a short stump of a tail, and change the rest as described. Cute and funny. The baby has got an itch. A chubby little kitten of matt black wax, all over it are scribbles that it has scratched on itself, in the lines red, orange, yellow, green, blue, violet are shining, a smiley on its tummy, a very crooked heart, socks. It is sitting in the middle of a grey, tidy flat, and has found out that it does not only work with itself. It has scratched on the sofa: beneath it is a jungle, with parrots. On the grey cupboard: a sea, a whale is looking out. On the wallpaper, on the telly, on the father, he had a grey suit on, there is now a strip from his collar to his knee, and in there he is a pirate. He is looking down at himself. It is standing in front of him on its hind legs with one claw stretched out, trembling with excitement: may I a bit more? The wooden stick is dangling from its paw like a key, he is so happy. The white star of light where claw and tie are just touching, with every pure colour, is the brightest point. Eye-level three-quarter view, whole creature and its shadow in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The father looks at the clock. He would have to go to the office. He looks at the strip. He undoes his jacket and lies down on the carpet, on his tummy. The back too, please, he says. Everybody gets to have a turn.

**Grown**
> Redesign the young lynx in image 1. Keep it a lean lynx on long legs, with a broad cheeky face, tall tufted ears, a short mantle on its shoulders and two long tails, and change the rest as described. Clever and dangerous. Under the night there is something. It has got its claws in it now. A slim lynx, matt black, in full leap across a black city beneath a black sky, everything is dark as if painted over, and it is tearing it open: three claws as long as streets draw three furrows from one horizon to the other, ritsch, and out of them it breaks, hard and pure, red, orange, yellow, green, blue, violet, light like lava, waterfalls of colour crash down between the skyscrapers. Black splinters are flying like shards, as large as cars. Its own fur is bursting off at each movement, along the muscles, in jagged lines, below it glows and boils in all the colours. The mantle is already only rags of black, behind it stands a blazing fan. Its two tails scratch whole pictures into the clouds in passing: a dragon, a ship, a giant with a hat, and they get up. At the point where its claw is stuck in the sky, it is white, dazzling, the brightest point. The little stick is between its teeth. Low three-quarter view, dynamic pose, whole body, all four paws, both tails and its shadow in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* On the floor lies its shadow. The enemy sees the paw go up and leaps to the side. The claws scratch along exactly there where he was. He looks at the place. There is a beach there. There is a deck chair there with his name on. He looks at the lynx. He leaps back again.

**Apex**
> Redesign the great lynx in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic lynx with very long ear tufts, a broad calm face with two big glowing eyes, a huge mantle spread round its shoulders like a crescent, large curved claws and two long tails, and change the rest as described. Huge and overwhelming. They always said that it was only dark. Nobody had ever scratched. A lynx as large as the night sits over the world, matt, black, without a star, wax from edge to edge, so silent that one thought there was nothing there, and since this evening it has got a line. It goes from its forehead over its shoulder down to the paw, thin as a hair, and in it stand red, orange, yellow, green, blue, violet, pure as on the first day, so bright that people on the other side of the Earth have come to the window. Its mantle rises like a black wave in front of the moon. The ear tufts are two black brushstrokes. Its eyes are wide open, almost frightened: it had not known either. The two tails do not dare to move. And at the end of the line, there where it is still being drawn, stands a wooden stick, so worn down that he is not longer than a thumbnail, light is spraying round his tip, white, with every pure colour in it, the brightest point. He has been scratching since he has been in the world. On the outside he is still quite plain. Low camera looking up, three-quarter view, whole body, ears, the open mantle and both tails in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* I have got to stop, he says, there is only a very little left of me. The line is not finished. What was it going to be? it asks. He goes red. You, he says. It looks down at itself, for a long time: it is only a line. It is the most beautiful thing that has ever been there. It lifts its claw. It is as large as a church tower. It has never done anything so carefully. It lays it on the little stick, right at the top, and scratches: ritsch, only one splinter. He holds his breath. Beneath the wood there is red. There is yellow there, green, blue, violet, down to the tip. He was a coloured pencil. One had only put him in the wrong way round. He is quiet for a very long time. Then he says: hold still. I will start again from the front. The enemy has scratched his own nose. It is still only a nose.


### 9.10 Celestial (Dragon Fruit)
**You fell asleep on the sofa. In the morning you were in your bed. That was it.**

**Colours:** moon cream #FFF8E6, blanket gold #FFDC8C, dusk blue #9FC4F2, sleepy rose #F6BFC8, stairwell plum #6D5C98.

**Everyday moves:** Idle: listens to somebody breathing. Walk: leaves out the third stair. Run: soup is boiling over; quietly. Eat: what is left on the plates; it does not wake anybody for that.

**Moment it gains the mutation (30 frames):** It is late; the television is still on, quite low; somebody is asleep there, mouth open, one sock half off (1-12); it lays its head on one side; its smoke turns to gold and cream, soft, warm; its mantle becomes a blanket, large, with a fringe; two wings, quite quiet ones, like an owl's; a small halo; it dims it (13-18); it pushes its nose under the arm, very gently; hup; it is not heavy at all; up the stairs; it leaves out the third one; it switches the light off with its tail (19-30).

**Its powers:** Night Swipe becomes three times stroking over the hair. The enemy wakes up the next morning in his own bed, in pyjamas, with a glass of water beside him. He has never been so angry. He has never slept so well. Dragon Breath and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a smooth, plump egg with one big glowing crescent mark on the front, and change the rest as described. The shell is of warm cream-coloured wool, wrapped up tightly in a small quilt with golden stars, there is a hot-water bottle under it, two little wings, on the front glows a crescent-shaped night light, white gold, warm, the brightest point. It is lying on a sofa in a living room late in the evening, somebody has left it lying there, the lamp is burning low, a book has slid down to the floor, rain at the window, and one hears that it is breathing evenly. Behind it a staircase goes up into the dark. In front of it on the carpet stands a stair. The third one from the bottom. An old, brown, trodden-down piece of wood with a kind face. She creaks. She cannot do anything about that. Everybody in this house has learned to step over her, for sixty years they have all been lifting their feet at her. She understands that. She would only like to know, just once, what it feels like when somebody small and asleep is carried over one. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* Creak, says the stair, and is startled. Shh, says the quilt, and snuggles down. She does not dare to breathe. Hatch: one hears nothing; the light goes round the room once, slowly; the quilt is empty, folded; and the baby is already standing at the bottom of the stairs with a teddy who weighs more than it does, on its back, it looks up, eleven stairs. It puts its paw on the third one, right in the middle.

**Baby**
> Redesign the kitten in image 1. Keep it a tiny fluffy lynx kitten with a round face, huge round eyes, long tufts on its ears, paws that are too large and a short stump of a tail, and change the rest as described. Cute and funny. The baby is carrying Dad up to bed. A chubby little kitten in cream and gold, soft as a cushion, two tiny owl's wings, beating as hard as they can, a halo that has been turned down low. It has got him by the slipper. He is a very big man with a beard and is lying in the armchair, fast asleep, mouth open, glasses on his forehead, half a cheese sandwich on his tummy. It has already managed: one foot. It has got its hind legs braced against the armchair, its face is bright red, its tongue is out, not a sound, it is so careful. It has put a cushion on every single stair, a glass of water is standing ready up there, his pyjamas have been laid out, they have got ducks on them. The stair is standing behind him and is pushing with all she has got, she is biting on a tea towel so that she does not creak. In the doorway, in a nightie, stands a girl, and she is just taking hold of his other foot. The white-gold light of the halo on the three of them is the brightest point. Eye-level three-quarter view, whole creature and its shadow in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* One. Two. HRRR, goes Dad. They all freeze. He turns over, he murmurs: only five more minutes. It takes until half past three. In the morning he lies there exactly right, only the wrong way round. He tells everybody at work about it: I must have walked in my sleep.

**Grown**
> Redesign the young lynx in image 1. Keep it a lean lynx on long legs, with a broad cheeky face, tall tufted ears, a short mantle on its shoulders and two long tails, and change the rest as described. Clever and dangerous. Somebody has rung the bell. At this time of night. After everybody had only just fallen asleep. A slim lynx of light and cream-coloured fur shoots down the stairs of a house as large as the sky, without a sound, every one of its paws lands on a cushion of cloud, two owl's wings wide open, not a rustle, golden, its mantle is a blanket flying as large as a city and it is throwing it over everything that is loud: an army with drums, puff, a dragon, puff, a jet plane, a dog, three thunderstorms, one only sees bumps still, that are quietly breathing. The two tails catch falling plates. Its eyes are wide and blazing with fury, and it has got one claw on its lips: SHHH, that is a ring of light and rolls across the land and presses the storm down flat like a duvet. The halo stands over it, white gold, turned up fully, the brightest point, exactly on the finger of somebody who is just about to press the doorbell again. The stair is standing in front of the nursery door with her arms crossed. Low three-quarter view, dynamic pose, whole body, all four paws, both tails and its shadow in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* On the wall the shadow is lifting its paw, very slowly. The enemy breathes in to shout. Three times it strokes his hair. But, he says. Who is, he says. In the. It has got him under his arm already, his feet are dangling. He lives a long way away. It does not mind.

**Apex**
> Redesign the great lynx in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic lynx with very long ear tufts, a broad calm face with two big glowing eyes, a huge mantle spread round its shoulders like a crescent, large curved claws and two long tails, and change the rest as described. Huge and overwhelming. One day somebody carried you up for the last time. Nobody knew that it was the last time. You had got too big. It remembers it. A lynx of warm light, cream and gold, as large as the night over a whole town, moves over the roofs, without a sound, on paws like clouds, its great owl's wings are folded round the houses so that the wind does not whistle, its mantle is one single immense blanket, patched, with a fringe, and it is pulling it up, street by street, over shoulders. In the fur of its back they are all lying, whom it is just carrying home: children from back seats, nurses, a train driver, a king, mouths open, one sock half off. The ear tufts are soft as eyelashes. The two tails are putting out the last lamps. Its halo has been turned right down, white gold, small and warm, like the crack of light under a door, the brightest point, and it falls on an old house, on a staircase, on the third step. She is worn quite hollow. In the armchair in front of it somebody is asleep, white hair, very light, a photo in his hand. Nobody has carried him for eighty years. Low camera looking up, three-quarter view, whole body, ears, the open mantle and both tails in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* It stops at the bottom of the stairs. It has got him on its neck, he weighs hardly more than back then. It lifts its paw to step over her, like always. Not this time, whispers the stair, please. It looks at her. It puts the paw down, right in the middle, with all that it is carrying. She has held her breath. She does not creak. She has never not creaked. It is the lightest thing that she has ever had on her, and the most precious. Up there he turns over in the pillow. He is not quite awake. He is six. Are we home? he murmurs. Yes, it says. Mmm, he says. It pulls the blanket up over his shoulder, puts the glass of water there, leaves the door open a crack. In the hall it stands still for a moment. Creak, goes something, quite quietly, very happily. It smiles in the dark. The enemy is lying on the sofa, one eye open, he has got his arms already stretched out.


## 10. Build notes
- **Order:** normal Apex, Grown, Baby, Egg first, then mutations. No image, no model: I need your picture of each one before I build it.
- **Rig:** the same `Master_Quadruped` as 001, 003, 005, 006, 013, 016, 021 and 022. Nothing new to make. The four wing bones carry the two halves of the mantle: Wing1 at the shoulder, Wing2 the hem. They open by about 60 degrees.
- **Two tails, one bone:** both tails follow TailBone as one mesh that parts after a third of its length. The tips get their waves by script or not at all.
- **Smoke is solid:** tails and mantle are normal meshes with clear edges, painted lighter at the tips. A little real smoke comes from the effects. See-through meshes cost a lot on phones.
- **The shadow with a life of its own:** a flat, dark violet cat shape of about 200 triangles lies just above the floor, about 0.05 studs, on a separate part. It copies the clip 10 frames later. For the cue it plays the paw at once and points at the place that will be hit. It never lies on walls in the game, that is only in the pictures.
- **The cue has to be easy to see:** the paw of the shadow is at least 4 studs long and has a bright lilac edge. On a dark arena one could otherwise not see it, and that would be unfair.
- **Never invisible for the player:** when it disappears, the two golden eyes always stay, and it is gone for at most half a second.
- **Model:** 3D shape from your `_Clean` image, cleaned in Blender to the triangle limits in section 2, painted texture plus a glow map. Mutation pieces count toward the limit.
- **Outline:** in the normal look as well as in Voidtouched and Prismatic, a bright edge on the texture or a `Highlight`, or the shape is lost on a dark arena.
- **Do not mix up:** 013 is a broad striped tiger with lightning, 006 a lion with antlers, 024 is narrow with long legs, long ear tufts and a mantle.
- **Everybody stays unhurt:** the claws tear the air, the foe gets a paw print, a mask, bad luck with a bucket, or is put to bed.
- **Real things:** the glass shoe is from a very old fairy tale, the secret agent is an idea of our own. Do not copy a character, number or logo from a film.
- **Words in the pictures:** image tools often spell badly. If the writing on a sign goes wrong, write: "Remove the text from the sign. Keep everything else identical."
- **Swarms:** masks, moths, eyes, photographs and stars are at most 12 small pieces at the same time, half of that on phones. The rest is painted on.
- **Darkness:** Dark Veil only darkens the creature itself. Never make the player's screen or the whole arena black.
- **Effect size:** Egg shows the core only, Baby one funny accident, Grown one floor or drawing effect, Apex everything. Lower the particles on phones.
- **Bright light:** keep full-screen white under a quarter of a second and never flash quickly several times in a row, above all with the camera flash of Voidtouched and with Prismatic; it can be dangerous for some players.
- **Timing:** about half a second of wind-up, brightest in the first quarter, quick fade. The largest flash belongs to evolution, gaining a mutation and the ultimate.
- **Not tested yet:** no image, model, sound or animation has been made from this file. The shadow that strikes first and the mantle on the wing bones are ideas that have to be built. Only the effects in section 11 are built.

## 11. Built VFX for every interaction
These effects exist: 101 for this creature, plus 40 for its 10 mutations. They are in `assets/vfx/creatures/CreatureVfx.rbxm`, and a picture of each is in [vfx/024_VFX.jpg](vfx/024_VFX.jpg) (mutations: [Mutations_VFX.jpg](../_SHARED/Mutations_VFX.jpg)).
17 are made for this creature alone; change them in `LineRecipes.luau`. Names with ^ are shared by Shadow creatures and names with * by all creatures, in this creature's colours and shapes; change them in `Recipes.luau`. Shared foods and combos also play this creature's own twist on top. Then run `lune run BuildCreatureVfx`.
Not done yet: the game does not play them (a separate step), nobody has looked at them in Roblox Studio, and the pictures in `sprites/` need uploading, with their ids in `Sprites.luau`.

**Egg**

| Effect | What the player sees |
|---|---|
| EggAura | dusk leaks out of it |
| EggWobble | the crescent blinks |
| EggTouch * | a soft ring and a few crescents answer the hand |
| EggHatch | the crescent closes to a full moon and the shell fades |

**Everyday**

| Effect | What the player sees |
|---|---|
| Idle | its shadow moves a little late |
| Walk * | its own print glows and fades under each step, crescents jump up |
| Run | smoke with eyes |
| Jump * | a ring stays where it left the ground |
| Land * | dust ring and a small bounce of crescents |
| Happy | it chases a moonbeam |
| Bored * | it blows out a few crescents and watches them |
| EatBite * | crescents chip off at each bite |

**Growing**

| Effect | What the player sees |
|---|---|
| GainXp * | a few crescents fly into its chest |
| LevelUp * | its sign opens on the floor, crescents lift it in a pillar of light |
| EvolveBaby | it hides in its own shadow, peeks out |
| EvolveGrown | it walks into smoke small and out of it tall |
| EvolveApex | night falls, the moon rises behind it, its eyes open |
| ApexAura | moonlight on smoke, crescents like claws |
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
| FoodBreadCrumb * | golden crumbs hop round its head; its eyes flash, moons spin |
| FoodTaco * | a glowing taco shell snaps shut round it and rings; its eyes flash, moons spin |
| FoodBanana * | it skids, a yellow streak under its feet; its eyes flash, moons spin |
| FoodNoodles * | a noodle whirl winds round it; its eyes flash, moons spin |
| FoodIceCream * | brain freeze: ice snaps shut on its head and pops off; its eyes flash, moons spin |
| FoodHotSauce * | it turns red and fire shoots from its mouth; its eyes flash, moons spin |
| FoodSushi * | two clean cuts cross in the air; its eyes flash, moons spin |
| FoodPizza * | melted cheese drips and sets into a golden plate; its eyes flash, moons spin |
| FoodEnergySoda * | fizz, lightning, and it shakes into a blur; its eyes flash, moons spin |
| FoodDragonFruit * | it burps a curl of pink fire; its eyes flash, moons spin |
| FoodLuckyTaco * | four-leaf clovers spin round it; its eyes flash, moons spin |

**Finding a combo**

| Effect | What the player sees |
|---|---|
| ComboMix * | the foods circle its head and are crushed together; the moon comes to look |
| ComboStreetFeast * | a night market lights up, plates land in a ring; the moon comes to look |
| ComboSweetSlip * | a frozen banana slide carries it round; the moon comes to look |
| ComboSnackBox * | a box of light bursts open full of snacks; the moon comes to look |
| ComboSpicyTaco * | a burning taco races round it; the moon comes to look |
| ComboFireRoll * | it curls into a black and red wheel of fire; the moon comes to look |
| ComboPartyNight * | coloured spots, notes and confetti on the beat; the moon comes to look |
| ComboTropicalInferno * | a volcano with palms erupts under it; the moon comes to look |

**Own battle powers**

| Effect | What the player sees |
|---|---|
| PowerBasic | you never see the paw |
| PowerFirst ^ | Night Swipe: three claw marks tear the air open |
| PowerSecond ^ | Dark Veil: night closes round it, only eyes look out |
| UltimateCharge | it is gone. Only two eyes, then more |
| UltimateStrike | seven cuts between two heartbeats, then the moon falls |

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
| Enter | the lights blink, now it is there |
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
| KnockedOut | it pours into its own shadow |
| Win | it sits on the moon |
| Lose * | a small grey rain cloud |

**Status effects**

| Effect | What the player sees |
|---|---|
| StatusBurn * | flames sit on its back, smoke above |
| StatusStun * | crescents circle its head |
| StatusShield | wrapped in night, stars on it |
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
