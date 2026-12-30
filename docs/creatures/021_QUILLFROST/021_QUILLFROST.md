# 021 Quillfrost: complete creature file

Rare, Ice. A hedgehog with quills of glass. Whatever it bumps into stays on it. It has been looking for its hat since Monday. It is on its back.
Egg: Rime. Baby: Snowbur. Grown: Sleetspine. Apex: Quillfrost.
There is no reference picture of this one in the project folder; the looks here come from docs/DESIGN_BOOK.md. If you have a picture and it differs, the picture wins.

**Contents:** 1 Skeleton, 2 Stages, 3 Everyday animations, 4 Evolution, 5 Powers, 6 Food, combos and status effects, 7 How to make the images, 8 Normal look, 9 Its 10 mutations at all 4 stages, 10 Build notes, 11 Built VFX. The names of all its pictures, models and clips are in [RESOURCES.md](RESOURCES.md).

## 1. Skeleton
**Creature: `Master_Quadruped`, the same locked 18 bones as 001, 003, 005, 006, 013 and 016. No new bones.** It has no wings, and that is a piece of luck: the four wing bones move its quills.

```
RootBone                 whole body: rolls, hops, shakes
└ HipBone                round bottom, back quills
  ├ SpineBone            chest, middle quills
  │ ├ HeadBone           pointed face, fringe of quills, crown of prisms
  │ │ └ JawBone          mouth
  │ ├ LeftFrontLeg  └ LeftFrontFoot
  │ ├ RightFrontLeg └ RightFrontFoot
  │ ├ LeftWing1     └ LeftWing2         left fan of quills: lower half, upper half
  │ └ RightWing1    └ RightWing2        right fan of quills: lower half, upper half
  ├ TailBone                            tail, a plume of frost at the Apex
  ├ LeftBackLeg     └ LeftBackFoot
  └ RightBackLeg    └ RightBackFoot
```

| Stage | Bones it really uses |
|---|---|
| Baby | all except the wing bones; its quills are soft and lie flat |
| Grown | all 18; the wing bones open the two fans of quills |
| Apex | all 18; the crown of prisms follows HeadBone |

**Something is always stuck on it, its signature joke:** its quills are sharp, and it is short-sighted. Whatever it bumps into comes along: an apple, a letter, a hat, a sleeping pigeon, a road sign. It never notices. It asks everybody whether they have seen its things. The Baby carries one small thing, the Grown half a picnic, the Apex a ski lift with people in it.
**One quill, ting, its signature cue:** before each attack all the quills lie down flat. Then a single one stands up, ting, like a glass that somebody has tapped, and it points at the spot where it is going to strike. That is the player's cue to dodge: look where the quill is pointing, and do not be there.
**It is an instrument:** when the wind blows, its quills chime, short ones high, long ones low. When it is frightened, it is a very fast scale.
**The ball:** it can roll itself up completely. For that the ball is a second mesh that is swapped in, and Root turns it.
**Egg: `Master_Egg`:** RootBone (patch of snow, floor) and ShellBone (shell). The big spikes are separate small meshes, so they can fly off at the hatch.
**Attachments:** GroundAttachment, ChestAttachment (core and aura), MouthAttachment, LeftHandAttachment and RightHandAttachment (front paws). The egg has Ground and Chest only.
**Mutation parts never add bones.** Hats, crowns and masks follow HeadBone, quill pieces SpineBone, HipBone and the four wing bones, collars SpineBone, shoes the Foot bones, tail pieces TailBone. Whatever is stuck on it is a separate small mesh on SpineBone.

## 2. Stages
| Stage | Model | Levels | Height | Shape | Character | Triangles |
|---|---|---|---|---|---|---|
| 1 Egg, Rime | Egg | before hatching | 3 | pale blue egg covered with thick frost spikes | clink; one has gone off again | under 1,500 |
| 2 Baby, Snowbur | Stage1 | 1-4 | 2 | tiny round hedgehog, soft short quills like slush, a button nose | rolls everywhere, stops nowhere | under 4,500 |
| 3 Grown, Sleetspine | Stage2 | 5-8 | 3.5 | slim quick hedgehog, long quills of clear glass, two fans of them at the sides | vain about its quills, does not see what is on them | under 4,500 |
| 4 Apex, Quillfrost | Stage3 | 9-10 | 6 | an enormous spiked beast, a mountain of crystal quills, crown of prisms, a tail like a plume of frost | dignified; there is a sledge on its back | up to about 10,000 |

Heights are in studs and are my suggestion.
**Normal colours:** ice blue #5FC4F5, frost white #D6F6FF, prism violet #B79CFF, winter fur #4A5E86, nose pink #FF9DB5.
**Rare rule kept:** as with 003, 004 and 005, a decorated coat, here the glass quills with silver tips, and only a few glow spots: the chest core, the tips of the longest quills and, on the Apex, the crown of prisms. The wild effects belong to the mutations.

## 3. Everyday animations (30 frames per second)
The body makes quick little steps, the quills follow it 3 frames late, and clink.

| Clip | Frames | Bones that carry it | Baby | Grown | Apex | Effect |
|---|---|---|---|---|---|---|
| Idle | 60 loop | nose, breath, quills in waves | sniffs; sneezes; one quill pops out, it puts it back in | polishes its quills with a cloth, breathes on them, holds them against the light | sleeps standing up; one hears it tinkling | its quills chime in the wind |
| Walk | 30 loop | quick trot | trips along, stops, forgets, trips along | elegant, with half a picnic on its back | heavy, each step a small chord | its own print glows and fades, ice quills jump up |
| Run | 20 loop | Root turns, ball | a snowball, getting larger | a ball with blades, cuts through everything | an avalanche that sings | needles of frost shoot up behind it |
| Happy | 45 loop | rolls up, pops open | snowball, pop, snowball, pop | plays a tune on itself with its paw | shakes itself: all the bells of a town | it rolls into a snowball and pops open |
| Eat | 50 | 1-12 spears it on a quill, Jaw 13-38, swallow 39-50 | runs after the food that is on its own back, in a circle | takes it off with two fingers, like from a skewer | somebody passes it forward, from quill to quill | the food's own effect at frame 39 |
| Egg idle | 40 loop | ShellBone breathes | | | | frost spikes breathe cold |
| Egg wobble | 24 | ShellBone | | | | clink: a spike shoots off |
| Egg hatch | 30, `TriggerVFX` at 18 | ShellBone | | | | every spike flies off at once |

**Battle clips (24 frames each):** in each of them all quills lie flat in frame 1, and one stands up in frame 4, ting, pointing at the target.

| Clip | Motion | Marker |
|---|---|---|
| Ability_Free | ting 1-6, turns round and bumps him with its bottom 7-11, looks over its shoulder: oh, sorry 12-24 | `TriggerVFX` at 7 |
| Ability_Melee | ting 1-6, ball 7, rolls over the foe 8-13; unrolls; he is on its back; it looks for him 14-24 | at 8 |
| Ability_Ranged | ting 1-6, plucks out the longest quill with its teeth 7-9, throws it with a turn of the head 10-14, a new one grows, squeak 15-24 | at 10 |
| Ability_AoE | ting 1-6, all the quills go up 7-10, it stamps, ice runs out over the floor in a star 11-16, lies them down again neatly, from front to back 17-24 | at 11 |

## 4. Evolution
| Change | Animation | Effect |
|---|---|---|
| Egg to Baby (60 frames) | clink, a spike flies off, sticks in the wall; clink, in the lamp; clink, in the wall, all round the last hat 1-29; at 30 all of them at once; a smooth egg; it falls over, rolls off, a snowball, rolls past us, back again 31-45; it sneezes, and it has got feet 46-60 | every spike flies off, a snowball sneezes |
| Baby to Grown (75) | it is standing in the wind, its quills are only slush, they droop 1-14; it gets colder; it holds its breath 15-29; swap at 30, ting: the first quill of glass; it looks at it, cross-eyed; ting, ting, ting, they fan out, one after another, a whole scale from low to high 31-60; the last note is wrong; it turns that quill a little; now 61-75 | the quills fan out, a scale of glass notes |
| Grown to Apex (90) | snow, more snow, a storm, one sees nothing 1-29; swap at 30 behind it; it is howling; something very large is tinkling in there 31-50; the storm stops, as if cut off 51; there stands a mountain of quills, and over its forehead crystals are turning, catching the first sun, and throw small rainbows on everybody 52-74; it notices that there is a snowman on its back; he is waving 75-90 | a blizzard hides it, a crown of prisms |

A mutation keeps these moves and swaps in its own material, colours and gain effect.

## 5. Powers
| Power | Stats | Clip | What happens |
|---|---|---|---|
| Bonk (basic) | 30, no cooldown | Ability_Free | a prickly bump; the needles stay in; it would like them back later |
| Icicle Toss (element 1) | 100, 8 s | Ability_Ranged | a spear of ice flies, sticks, hums, cracks and bursts (`Orb_Comet`) |
| Deep Freeze (element 2, level 5) | 80 and stun, 15 s | Ability_AoE | frost runs to the foe, ice closes round him; he was just going to say something (`Pillar_Nova`) |
| Food and combo powers | from the food | Free, Melee, Ranged or AoE | use its colours #5FC4F5 and #B79CFF, or its mutation's |
| Ultimate move | clip only, no power uses it yet | Ability_Ultimate 36f | a thousand quills rise 1-10, turn toward the foe, all at the same time, click 11-15; it is quiet; he moves to the left, they do too; he moves to the right 16-20; ting; they all let go 21-28; it is standing there without quills, covers itself up with its paws 29-36 |

Strong against Nature and Wind. Weak to Fire and Metal. A Snowstorm helps it, a Heatwave hurts it.

## 6. Food, combos and status effects
It is Rare, so it eats the ten Common and Rare foods. **Legendary food is locked for it (your decision, 2026-12-29)**, and with it Genesis, Supernova, Eclipse, Nebula, Singularity and the combos Cosmic Diner, Starfall and Big Bang.

**What it does with each food. The effect fires on the swallow, frame 39 of Eat.** The built effect is the shared food effect, and its quills stand up with a ping; the last column also says what is stuck on its back afterwards.

| # | Food | Power | Eating animation | Swallow, body and what is stuck on it |
|---|---|---|---|---|
| 1 | Bread Crumb | Crumb Toss | needs a very long time to find it; it is on its nose | golden crumbs hop round its head; stuck on it: a sparrow |
| 2 | Taco | Shell Up | it breaks when speared; again; again | a glowing taco shell snaps shut round it, quills come out on all sides; stuck on it: salad |
| 3 | Banana | Slip Kick | peels it with one quill, zip | skids, spins like a top, quills out; stuck on it: eleven banana skins |
| 4 | Noodles | Slurp | it is a fork! It only has to roll | a noodle whirl winds round it; stuck on it: the plate |
| 5 | Ice Cream | Frost Jab | sharpens a quill on it; at last something of its own kind | does not get brain freeze, everybody else does; stuck on it: forty cones, all of them the right way up |
| 6 | Hot Sauce | Pepper Burst | one drop on one quill; the quill melts, drip | all quills go limp and hang into its eyes, fire shoots out; stuck on it: nothing, for once |
| 7 | Sushi | Blade Roll | picks with two quills like with chopsticks, perfect | two clean cuts cross in the air; stuck on it: a second one, for later |
| 8 | Pizza | Cheese Wall | rolls across it once, folds it up on its back | cheese drips and sets into a golden plate; stuck on it: the box |
| 9 | Energy Soda | Sugar Rush | touches the can; pfffffsss | vibrates so that all of its quills play the same note; stuck on it: the can, still hissing |
| 10 | Dragon Fruit | Dragon Breath | greets it, thinks it is a relative | burps a curl of pink fire, the front quills drip; stuck on it: a small flag |

Lucky Taco (from the pack, no power): its hat falls off. It finds its hat! It puts it down on its back, so that it does not lose it.

**Combo unlock (45 frames): the foods circle its head 1-14, it throws them up, rolls up, they land on its quills, plop, plop, at 15; it turns like a skewer on a grill, faster 16-30, ting, still 31-33; prisms split the light into colours and the effect comes out 34-45.**

| Combo | Foods | What it does | Effect |
|---|---|---|---|
| Street Feast | Taco, Noodles | is the skewer stand | a night market lights up, plates land in a ring |
| Sweet Slip | Banana, Ice Cream | scratches the slide; everybody complains | a frozen banana slide carries it round |
| Snack Box | Bread Crumb, Taco, Banana | does not get out of the box again; wears it as a coat | a box of light bursts open full of snacks |
| Spicy Taco | Taco, Hot Sauce | carries an umbrella | a burning taco races round it |
| Fire Roll | Hot Sauce, Sushi | races it; is a puddle; still wins | a black and red wheel of fire |
| Party Night | Pizza, Energy Soda | is the glitter ball; all the balloons go pop | coloured spots, notes and confetti on the beat |
| Tropical Inferno | Banana, Dragon Fruit | sunbathes with a fringe that has gone soft | a volcano with palms erupts under it |

**Status effects (animation of the body, then the effect):**

| Status | Body | Effect |
|---|---|---|
| Burn | drips from the front to the back, holds a bucket under itself | flames on its back, smoke above |
| Stun | quills in all directions, like after getting up | ice quills circle its head |
| Shield | all quills out: touch it, go on | all quills out |
| Heal | combs itself | plus signs rise in a ring of light |
| Boost | the tips light up, one after another | arrows climb round it and its core burns |
| Cleanse | shakes itself like a wet dog, only it tinkles | a ring of snow puts the flames out |

## 7. How to make the images
Every prompt is complete: paste one, get one image. Save each picture in `images/` with the name in [RESOURCES.md](RESOURCES.md), for example `021_Stage3_Frozen.png`.
1. **Normal look first (section 8).** These prompts need no reference picture. Start with the Apex, choose the one you love, then attach it as image 1 for the Grown, Baby and Egg and add: "The same creature family as image 1."
2. Fix one thing per message, for example: "Make the crown of prisms twice as large. Keep everything else identical."
3. **Few, thick quills.** If the picture shows hundreds of fine needles, write: "Replace the fine needles by about sixty thick, clear, faceted quills like crystals. Keep everything else identical." Fine needles cannot be turned into a model.
4. **Then the mutations (section 9).** Attach your finished normal picture of the same stage as image 1. This keeps it the same creature in all ten.
5. When you love one, paste this in the same chat to get the picture I build from. Its name ends in `_Clean`:

> Show exactly this creature again as a model sheet for a 3D artist: front three-quarter view, standing calmly on all four legs, legs apart, quills raised halfway and evenly spread, tail visible, mouth closed. Keep every shape, ornament, colour and surface pattern identical. Show only the solid creature with empty space around it: no other animals, nothing stuck on its quills, no detached pieces, snow, particles, beams, smoke or floor effects. Even neutral studio light, plain mid-grey background.

(For an egg, replace the pose words with "upright on a plain floor".) For the ball ask once more: "Show image 1 rolled up into a complete ball, quills on all sides, plain mid-grey background."

## 8. Normal look

**Egg: Rime**
> Design a creature egg for a video game, the egg of an ice hedgehog. A pale blue egg like frosted glass, and out of it on all sides grow thick, short, clear spikes of ice, faceted like crystals, with white frost at the foot and silver tips. It is sitting in a small hollow of fresh snow. Between the spikes a crack glows violet and cyan, the brightest point, and a black button nose is stuck in it, sniffing. Several spikes have already gone off: one is stuck in a fir tree, one in a signpost, exactly in the O, and on one of those which are left hangs a woollen hat, a small red one with a bobble. It does not belong to the egg. In front of it stands a little stoat in a winter jacket without a hat, snow on his ears, and is looking for something on the ground. He has been looking for a while now. He is looking everywhere. He has just asked the egg. Low three-quarter view, the whole egg and all its spikes in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan and violet rim light, deep winter blue background.

*Animation and VFX:* Clink. A spike whizzes past his ear, and pins his scarf to a tree. He says thank you, he had been looking for that as well. The nose sniffs. Clink.

**Baby: Snowbur**
> Design a baby ice hedgehog for a video game. Cute and funny. Tiny and as round as a snowball, blue-grey soft fur on its face and tummy, a pink button nose, gigantic shining dark eyes, short thick quills of slush ice, soft, a bit see-through, standing up like after a bath. It has rolled down a hill, a long one, straight through a picnic. Now it is sitting there at the bottom, dizzy, legs stretched out, and on its quills is stuck: a cheese sandwich, a teacup, still full, half an apple cake, a sock, a red bobble hat, and quite at the top, asleep, a small bird. It is holding up its empty paws, its lower lip is trembling, for it is hungry, and there is nothing to eat far and wide. The stoat is standing behind it, his arms full of plates, and has got his mouth open to tell it. The violet and cyan light of its core on its tummy is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan and violet rim light, deep winter blue background.

*Animation and VFX:* It sniffs. Cheese! It turns round. Nobody there. It turns round faster. The cheese turns as well. By the evening it has caught it. The stoat has got his hat back. It is on the hedgehog again.

**Grown: Sleetspine**
> Design a young ice hedgehog for a video game. Clever and dangerous. A slim, quick hedgehog with blue-grey fur, a narrow face, bright violet eyes, comes shooting across a frozen lake, low, braking hard on all four paws, so that ice sprays up like broken glass. On its back stand long, thick quills of perfectly clear ice, faceted, silver at the tips, and at its sides two more fans of them are wide open like wings, humming. Dozens have already left, they are flying in front of it in formation, each one drags a thread of frost. One single quill stands straight up on its forehead, long, shining violet and white, the brightest point, and is pointing at us. It is looking extremely elegant. On its back are stuck a pair of skis, a garden chair, a cheese fondue with forks and a road sign: CAUTION, HEDGEHOGS. It has not got the faintest idea. Low three-quarter view, dynamic pose, whole body, all four paws and both fans of quills in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan and violet rim light, deep winter blue background.

*Animation and VFX:* Ting. The enemy follows the quill with his eyes: it is pointing at his left foot. He pulls the foot away. The quill swings a little. The other one, then. He stands there in the air for a moment, quite without feet. That does not go well for long.

**Apex: Quillfrost**
> Design a great ice hedgehog for a video game, the key art of a final boss pet. Gigantic, noble and overwhelming. A snowstorm tears open, and there it stands: a hedgehog as large as a mountain range, and its back is one: hundreds of thick quills of clear blue ice, as high as church towers, faceted, silver on the edges, the last sun breaks in them. The legs are mighty and furred like winter, frost blossoms where it steps. Its long, fine, serious face is that of a king, and over its forehead float seven great prisms as a crown, turning slowly, violet and white, and where the light hits the middle one, it bursts apart into small rainbows, the brightest point. Its tail is a plume of frost, as long as a glacier. It is looking over the land with half-closed eyes, unapproachable. On its back, between two quills, there is a ski lift, it is still running, people with hot chocolate, a village with a church, a football, and quite on top, as high as the clouds, a tiny red bobble hat. On the tip of its nose stands a stoat, no longer young, snow on his ears. Low camera looking up, three-quarter view, whole body, crown, all quills and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan and violet rim light, deep winter blue background.

*Animation and VFX:* I believe, says the stoat, that it is on your back. It looks round, with dignity. Nothing. I will look for it with you, says the stoat, as he has said every evening for twenty years. He has long since got himself a second one. He does not want to stop.

## 9. Mutations
The creature gets the mutation from its first serving of the food, or from a lucky roll. It keeps the mutation and the power, and the mutation grows with it. Each one has a shared set of moves, colours and a gain moment, and then its own look and its own animation at every stage.

| # | Mutation | Food | Power from that food | Idea |
|---|---|---|---|---|
| 1 | Overgrown | Bread Crumb | Crumb Toss | Pineapple. It has lain down on a pizza. War has broken out. |
| 2 | Gilded | Taco | Shell Up | The king's letter writer. The king is in love. The king cannot spell. |
| 3 | Toxic | Banana | Slip Kick | The hedgehog off the party buffet. Cheese, grape, gherkin, toothpick. The party was in 1978. |
| 4 | Ancient | Noodles | Slurp | A hundred years ago somebody pricked her finger on it. Since then the entire castle has been asleep. It feels terrible about it. |
| 5 | Frozen | Ice Cream | Frost Jab | It is hibernating. Please do not wake it before March. What you see there is sleepwalking. |
| 6 | Mecha | Hot Sauce | Pepper Burst | Eleven hundred charging cables. None of them fits. |
| 7 | Voidtouched | Sushi | Blade Roll | All its quills are pointing in one direction. It is not north. Since this morning they have been pointing past you. Close past you. |
| 8 | Cosmic | Pizza | Cheese Wall | It rolled across the Milky Way once. Now they are all missing. It has not got the faintest idea where they are. |
| 9 | Prismatic | Energy Soda | Sugar Rush | Seventy-two coloured pencils, sharpened. And one white one, still as long as on the first day. |
| 10 | Celestial | Dragon Fruit | Dragon Breath | How many angels can dance on the tip of a needle? It has four thousand needles. They are booked out until Easter. |

### 9.1 Overgrown (Bread Crumb)
**Pineapple. It has lain down on a pizza. War has broken out.**

**Colours:** pineapple gold #FFB52E, leaf green #2F9E4B, glow lime #CBFF3F, husk brown #8A5A2B, tomato red #E8412F.

**Everyday moves:** Idle: sweet; a bit sour; sticks. Walk: past an Italian restaurant; on tiptoe. Run: something flew out of the Italian restaurant. Eat: pizza; with itself on it.

**Moment it gains the mutation (30 frames):** It is sleeping in the sun; it is getting juicy (1-12); its quills go flat, hard, gold-brown, diamond after diamond, crack, crack; it smells of holidays; on its head a tuft of green leaves shoots up, boing, like after a fright (13-18); it lies down on something round, warm, soft; mmmh, cheese; it is so comfortable; it goes quiet all round it; it opens one eye; an entire restaurant has stopped chewing; somebody puts down his fork, very slowly (19-30).

**Its powers:** Icicle Toss becomes a slice, with a hole in it, spinning. It lands on whatever the enemy was just about to eat. He does not deserve that. Nobody does. Crumb Toss and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and that it is covered with thick short spikes pointing outward on all sides, and change the rest as described. The shell is a pineapple, gold-brown, with thick diamond-shaped scales, each with a small green spike, glossy with juice, and at the top sits a mighty tuft of leaves like a hairstyle. Between two scales it glows lime green and golden, the brightest point, a drop hangs there, and in it an eye, very friendly. It does not stand anywhere, it is lying in the middle of a gigantic, steaming pizza, melted cheese, basil, tomato, it has pulled the edge over itself a little, like a blanket. Round it stand chef's hats, eleven of them, wooden spoons raised, faces red as sauce. In front of it all, on the edge of the crust, arms spread out wide, stands an olive. A small black one with an enormous moustache. He is the honour of this pizza, as were his father and his grandfather. He is shouting something with a great many hands. Tears are standing in his eyes. Low three-quarter view, the whole egg and all its spikes in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* The egg sighs, snuggles down into the cheese. Something falls over in the kitchen. The olive has fainted. Somebody fans him with a menu. Hatch: the scales pop open, one after another, juice flies into eleven faces; it goes quiet; and one of the chefs, only the one, right at the back, licks his lips.

**Baby**
> Redesign the baby hedgehog in image 1. Keep it a tiny round hedgehog on four very short legs, with a pointed face, a button nose, huge eyes and a back full of short thick soft quills, and change the rest as described. Cute and funny. The baby only wants everybody to like each other. A chubby little hedgehog with gold-brown pineapple scales, a green spike on each one, a tuft of leaves on its head that has flopped over, its nose glows lime green, it is dripping with juice, it smells so good. It is sitting on a table in the middle between two families, on the left they have written YES on their napkins, on the right NEVER, they have not spoken to one another since 1962, bread rolls are flying, someone is crying into a lasagne. The baby is holding up a plate with both paws. It has made a pizza, a very small one, crooked, on the left half there is pineapple, on the right half there is none, and in the middle, exactly on the line, it has laid a little face of ham. It is smiling so hopefully. The olive is standing next to it with his arms crossed, and is looking past it, demonstratively. The lime light in the drop on its nose is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* Somebody small on the right side takes a piece. From the left. The hall breathes in. The child chews. It chews. Mamma mia, says the olive, and holds his hands over his eyes. He is looking through his fingers.

**Grown**
> Redesign the young hedgehog in image 1. Keep it a slim quick hedgehog on four legs, with a pointed face, long thick quills on its back and one wide fan of quills on each side, and change the rest as described. Clever and dangerous. It has now been ordered. Extra pineapple. There is no way back for anybody. A slim hedgehog in golden diamond armour bursts out of a wood-fired oven, flames, bricks, cheese in long threads, its quills are pointed green pineapple leaves, sharp and long, two fans of them spread, its tuft streams like a helmet's plume. Round it whirl slices, golden, ring-shaped, whirring, with serrated edges, they cut a chef's hat, a column, a small leaning tower. Juice sprays, sour, lime green, it eats holes in the marble. Behind it, on scooters, with pizza shovels like lances, gallop forty furious grandmas. On its back are stuck a chequered tablecloth, an accordion, a waiter. One leaf on its forehead stands upright, its tip glowing lime, dazzling, the brightest point, and is pointing directly at the plate of the enemy. The olive hangs on the end of its tail, he is biting into it, he will never let go. Low three-quarter view, dynamic pose, whole body, all four paws and both fans of quills in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* Ting. The enemy holds both hands over his pizza. It is only a margherita, he whispers. It is the first margherita in eleven years that has turned out really well. Plop, says something, from above. In the middle of it.

**Apex**
> Redesign the great hedgehog in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic hedgehog on four mighty legs, with a long pointed face, a mountain of thick quills on its back, a crown of large pointed pieces floating close over its forehead and a tail like a plume, and change the rest as described. Huge and overwhelming. The war had gone on for so long that nobody remembered any more what was on it at the beginning. A hedgehog as high as a volcano on a tropical island rises out of a sea of melted cheese, gold-brown, its flanks are walls of diamond scales, each as large as a gate, with a green spike, the quills on its back are a jungle of tall sharp leaves, parrots, waterfalls of juice, over its forehead floats a crown of seven golden rings, dripping, in the middle one burns lime-white light, the brightest point. Its tail is a green tuft like a firework of palm leaves. It is resting its chin on the edge of a pizza as large as the sea, on the left shore glow the fires of the one side, on the right shore those of the other. In between, on a crust of bread as a raft, floats an olive, his moustache is white. He is too old to shout. He has got a small paper bag with him. He has had it in his pocket since 1962. Low camera looking up, three-quarter view, whole body, crown, all quills and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* I tried it, he says so quietly that only it hears. Back then. Secretly. It was good. He opens the bag: a piece, very small, very dried up, pineapple and olive. He has been carrying it about, and has never told anyone in his whole life. It bends down, its nose touches the raft. It does not laugh. It moves a scale to one side, there is room there, next to it, a bit in the shade. He lies down. Hm, he says. On the shores somebody has begun to sing, the same song. Then the enemy says: I scrape it off.


### 9.2 Gilded (Taco)
**The king's letter writer. The king is in love. The king cannot spell.**

**Colours:** quill gold #F8C23E, parchment #FFF1CF, ink blue #1D2F78, seal red #B41E2C, velvet plum #45163A.

**Everyday moves:** Idle: chews on its own quill. Walk: writes the way behind it. Run: a postscript! Eat: with a full stop after every bite.

**Moment it gains the mutation (30 frames):** A drop of ink falls on to its nose; it sneezes; a line; a beautiful one (1-12); its quills get soft, broad, golden, they get barbs like feathers, one after another, frr, frr, each has got a nib; a ruff, a little pair of pince-nez, a seal on a ribbon (13-18); sheets of parchment snow down; it dips itself in, once, up to its tummy, holds its breath, thinks; it is thinking of somebody; and then it writes with all four hundred at the same time (19-30).

**Its powers:** Icicle Toss becomes a letter, sealed, very sharp at the corners. The enemy reads it. He sits down. It is the nicest thing that anybody has ever thrown at him. Shell Up and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and that it is covered with thick short spikes pointing outward on all sides, and change the rest as described. The shell is of golden parchment, covered all over with fine, curved writing in ink blue, that is running in lines right round to the tip, and out of it, instead of spikes, thick golden writing quills are growing on all sides, their nibs outward, ink on the tips. It sits in a silver inkwell on a desk of dark wood, candles, a palace window, moonlight. On the front is a big red seal with a heart, it has a crack, and out of it glows warm golden light, the brightest point. Crumpled paper lies there up to the window sill: DEER ISABELLA. DIER ISABELLE. HELLO. In front of it on the clean, white, last sheet sits a blot of ink. A small, round, blue one with two eyes and very short legs. He did not mean to. Wherever he sits down, something is spoiled. He is making himself as small as possible. He is holding his tummy in. Low three-quarter view, the whole egg and all its spikes in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet plum background.

*Animation and VFX:* A quill dips itself in, sets to: Dear. It gets to the place where the blot is. It stops. It goes round him in a little curve. It turns into a flower. Hatch: the seal breaks, crack, the writing unwinds from the shell in one long ribbon, flies round the hall, and in the middle sits the baby and is out of breath: how do you spell kiss?

**Baby**
> Redesign the baby hedgehog in image 1. Keep it a tiny round hedgehog on four very short legs, with a pointed face, a button nose, huge eyes and a back full of short thick soft quills, and change the rest as described. Cute and funny. The baby is delivering its first love letter. A chubby little hedgehog with short golden down feathers for quills, ink up to its elbows, a ruff that is too large, a satchel on which it says ROYAL. It is standing in a garden at night, under a balcony. It has read the letter, although one is not allowed to. It is crying so much, it was so beautiful, that the writing has run, all of it, down its tummy, on to its feet. Now the sheet is white. It is holding it up, with both paws, as high as it can, and looks at it, horrified, and up there the shutters are just opening. In the middle of the empty sheet sits the little blot of ink. He had held on tight. He is the only thing that is still there. He is trembling. He looks to the left, he looks to the right, and pulls himself together, as well as he can, into a heart. The golden light from the balcony on the sheet is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet plum background.

*Animation and VFX:* Isabella reads it. She reads it for a long time. It is only a crooked blue heart, a bit damp. She presses it against herself. When she puts it down, he is on her nightdress. She never washes it again.

**Grown**
> Redesign the young hedgehog in image 1. Keep it a slim quick hedgehog on four legs, with a pointed face, long thick quills on its back and one wide fan of quills on each side, and change the rest as described. Clever and dangerous. A pen can do more than any army. Four hundred can do more than four hundred armies. A slim golden hedgehog races across a wide plain of open books, its quills are long golden feathers with steel nibs, two fans of them spread wide like the wings of an eagle, and with each step it is writing: ink shoots across the sky in black-blue curves, sharp as steel, turns into words, and the words do what they say: WALL, and there stands a wall. DOWN, and the towers bow. Lances turn into commas, knights are crossed out, one of them hangs in brackets. Its pince-nez are flashing. On its back are stuck a marriage contract, a crown, an ambassador, still speaking. One feather on its forehead stands upright, on its nib hangs one single drop of liquid gold, the brightest point, trembling, over a line at the bottom: SIGN HERE. The blot of ink rides on the inkwell like in a chariot. Low three-quarter view, dynamic pose, whole body, all four paws and both fans of quills in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet plum background.

*Animation and VFX:* Ting. The feather is pointing at the enemy's name. He reads through what is up there: he herewith declares that. Oh, there is a very great deal in small print. He turns it over. There is more on the back. It is holding out a feather for him. In a friendly way.

**Apex**
> Redesign the great hedgehog in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic hedgehog on four mighty legs, with a long pointed face, a mountain of thick quills on its back, a crown of large pointed pieces floating close over its forehead and a tail like a plume, and change the rest as described. Huge and overwhelming. Everybody has got something that he never said. Somebody has always written it down. A hedgehog of gold and parchment fills the great hall of a palace that has no ceiling, there are stars there, its quills are thousands upon thousands of feathers, golden, white, soft like a swan's and tall as sails, all of them are writing, it rustles like a wood, and letters are flying up out of it, like doves, out over the sleeping kingdom, a light behind them. Its long face is old and clever, a ruff like a snow field, a cloak in ink-blue velvet. Over its forehead turn seven golden nibs as a crown, in the middle one hangs a drop of light, warm gold, the brightest point. Its tail is a plume, as long as a street, it is drawing one single, endless line. The king down there on his throne has long been asleep, Isabella's head on his shoulder, both of them are grey. On the desk lies the very first letter. There is hardly anything on it still. A blot sits there, quite pale. Ink fades. Low camera looking up, three-quarter view, whole body, crown, all quills and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet plum background.

*Animation and VFX:* I have only ever spoiled things, says the blot. It stops writing. All the feathers stop. It is so quiet. It bends down to him, dips the finest one of all its feathers, not into the inkwell: in itself, there where it is blue and warm. It goes along his edge, quite carefully. He gets dark again. He gets a bit rounder. It was only a letter, it writes beside him, until you were on it. He does not say anything. He runs a little. P.S., says the enemy, and tears a page out.


### 9.3 Toxic (Banana)
**The hedgehog off the party buffet. Cheese, grape, gherkin, toothpick. The party was in 1978.**

**Colours:** mayonnaise lime #D3F04A, gherkin #6E8B2E, cocktail violet #9B45D9, cheese orange #FFB23E, tablecloth black #1A1420.

**Everyday moves:** Idle: sweats. Walk: slides; mayonnaise. Run: somebody has opened a window; too late. Eat: with a small fork; from its own back.

**Moment it gains the mutation (30 frames):** It is standing on a table; beside it a punch bowl, music, flared trousers (1-12); somebody sticks something in its back: hey; cheese; a grape; hey; a sausage, a gherkin, silver onions; it is a hundred toothpicks full; now everybody is taking one; it feels good; everybody loves it (13-18); then the lamp goes out, the door; quiet; it gets warm; it is Tuesday; it is August; something begins to bubble; the mayonnaise has opened one eye (19-30).

**Its powers:** Icicle Toss becomes a toothpick with everything on it. It is still good, it says. Just smell. Slip Kick and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and that it is covered with thick short spikes pointing outward on all sides, and change the rest as described. The shell is half a melon, turned over, wrapped in crinkled silver foil, and out of it on all sides stick toothpicks with little paper frills, on each one a cube of cheese, sweating, orange, curled up at the edges, a grape like a raisin, a gherkin with fur. It is sitting on a glass plate on a lace doily in a lake of lime-green mayonnaise, that is bubbling slowly. From a tear in the foil it is glowing, lime, violet at the edge, the brightest point, and an eye looks out with two olives as eyebrows. All round it stands the rest of the party: a dusty glitter ball, a deflated balloon, records, on the sofa somebody in flared trousers has fallen asleep, his beard has grown down to his knees. In front of it, stuck upright in an orange, stands a tiny paper cocktail umbrella, violet, with a tear in it. She has been keeping the sun off it for the last forty years. Low three-quarter view, the whole egg and all its spikes in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* Blop, goes the mayonnaise. More tea? asks the little umbrella, she always says that, she wants it to be nice. A gherkin turns over in its sleep. Hatch: the foil tears, a cloud, a chord out of a very old record player, all the toothpicks shoot into the ceiling, and the baby is sitting in the melon and shouts: SURPRISE! Nobody is awake. It whispers it once more.

**Baby**
> Redesign the baby hedgehog in image 1. Keep it a tiny round hedgehog on four very short legs, with a pointed face, a button nose, huge eyes and a back full of short thick soft quills, and change the rest as described. Cute and funny. The baby is passing round the snacks. A chubby little hedgehog of crinkled silver foil, its quills are toothpicks with frills, on each sits something that was once something, a paper streamer round its tummy, its nose is an olive, lime-green mayonnaise shines on its cheeks like after a kiss. It is trotting through a party and offers its back to everybody, beaming, over its shoulder: do take one! There are only polite people there. They are standing against the wall, holding their breath, smile, and every one of them has got one in his fingers already: a lady is putting hers into her handbag, it is moving in there. A gentleman is pushing his into a rubber plant. The rubber plant hands it back. The dog has gone to bed. The paper umbrella is walking behind it and says: homemade! The lime glint on the cube of cheese at the very top, which has just winked, is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* It has reached us. It turns round. It waits. It is so happy that somebody has come. We take the smallest one. We close our eyes. In 1978 there must have been such good music.

**Grown**
> Redesign the young hedgehog in image 1. Keep it a slim quick hedgehog on four legs, with a pointed face, long thick quills on its back and one wide fan of quills on each side, and change the rest as described. Clever and dangerous. The buffet is open. You are the buffet. A slim hedgehog of silver foil and gherkin green charges across a table fifty metres long, plates, salads, glasses fly to the left and right, its quills are toothpicks as long as spears with violet frills, and at each tip there drips, bubbles, bites something: cheese cubes with teeth, sausages like snakes, grapes that are looking round. Out of its two fans shoot silver onions, bang, bang, stink clouds, violet, lime. Behind it rears up a wave of mayonnaise, as high as a house, yellow-green, with pieces in it, with a face, and on it, on a tray, as if on a surfboard, comes the whole party of 1978, flared trousers, glued to it, still dancing. On its back are stuck a telephone with a dial, a wig, a fondue set. One toothpick on its forehead stands upright, the tip burning lime, the brightest point. The cocktail umbrella sails over it all, turning. Low three-quarter view, dynamic pose, whole body, all four paws and both fans of quills in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* Ting. Open wide, here comes the little plane! The enemy clenches his teeth. It stops one centimetre in front of his lips. It smells of August. A gherkin whispers: we do not want this either.

**Apex**
> Redesign the great hedgehog in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic hedgehog on four mighty legs, with a long pointed face, a mountain of thick quills on its back, a crown of large pointed pieces floating close over its forehead and a tail like a plume, and change the rest as described. Huge and overwhelming. It is not that it has gone off. It has only been waiting for you to come back. A hedgehog, as large as the housing estate in which it once stood on a table, silver, crinkled, soft lime glaciers of mayonnaise run down its flanks, woods of toothpicks with frills, cubes of cheese as large as garages, golden orange, windows have been cut into them, somebody lives there, grapes hang like violet lampions. Over its forehead turn seven glasses as a crown, with sugar rims, in the middle one glows, lime green, violet, the last of the punch, the brightest point. Its tail is a plume of paper streamers, faded. Its face is that of somebody who has listened for forty years to hear whether a car is coming. It has made everything nice. It has put the record on again whenever it was finished. Next to it on a slice of orange stands the paper umbrella, bleached by the sun, quite white, only at the edge there is still a bit of violet. She is holding a list of guests. They were all ticked off once. Low camera looking up, three-quarter view, whole body, crown, all quills and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* They will not be coming any more, she says. It nods. It has known that for quite some time. It begins to take the toothpicks out, one after another, puts them in a glass. Then the doorbell rings. There are eleven old people, one of them has still got the trousers. We had a bit of trouble finding a place to park, says one. It cannot speak. It holds out its back. Every one of them takes something. They look at it. They look at each other. They have brought a salad. The enemy asks where the bathroom is.


### 9.4 Ancient (Noodles)
**A hundred years ago somebody pricked her finger on it. Since then the entire castle has been asleep. It feels terrible about it.**

**Colours:** thorn brown #6A4A33, old rose #C96F7E, spindle wood #C8A06A, dream aqua #4DF0E0, dust #D9CFB6.

**Everyday moves:** Idle: psst. Walk: on the very tips of its toes; for a hundred years. Run: slowly; it is running slowly. Eat: does not chew; it might crunch.

**Moment it gains the mutation (30 frames):** It is sitting in a tower next to a spinning wheel; somebody is coming up the stairs; it wants to say: careful, I am (1-12); a finger; ouch; oh, says the princess; oh no, it says; she yawns; the cat yawns; the cook, the fly on the wall, the fire in the hearth lie down (13-18); it is so quiet; roses grow up round it, thorny ones, its quills turn to wood, to thorns, moss on them, dust falls, aqua light in the cobwebs; it is the only one awake; it stands on one leg; it does not dare to put the other one down (19-30).

**Its powers:** Icicle Toss becomes one single thorn. A very small one. The enemy says: ha, that did not even. Then he is snoring. Slurp and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and that it is covered with thick short spikes pointing outward on all sides, and change the rest as described. The shell is wrapped tightly in old wooden rose stems, thick as thumbs, with large curved thorns pointing outward on all sides, moss, three faded old-rose blossoms, dust lies on it like snow. It stands on a spinning wheel instead of the reel, in a round tower room, a narrow window, cobwebs as thick as curtains. A thread of aqua light is wound round it once, and at the point where it disappears into the thorns, it is glowing, the brightest point, and an eye looks out, wide awake, reddened, with a finger next to it: psst. All round lie sleepers: a princess with a plaster on her finger, a cat, a guard, standing up, a candle, even its flame has lain down. On the wall sits a fly. She was asleep as well, for a hundred years. She has just now opened one eye. She is a fly. She does not live that long, actually. She has slept through it. She stretches. She is starving. Low three-quarter view, the whole egg and all its spikes in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* Bzz, goes the fly. The eye in the egg gets huge. PSST. Bz? Psst! The fly flies on tiptoe. Hatch: very, very quietly; it puts the shell down piece by piece on a cushion; the last bit slips; it catches it with one foot; plink, goes a drop somewhere; both of them stop breathing.

**Baby**
> Redesign the baby hedgehog in image 1. Keep it a tiny round hedgehog on four very short legs, with a pointed face, a button nose, huge eyes and a back full of short thick soft quills, and change the rest as described. Cute and funny. The baby is on duty tonight. Like every night. A chubby little hedgehog with short thorns of rosewood, soft moss, a rosebud behind its ear, it has bound corks on to all its feet and a cushion round its tummy. It is creeping through the throne room of a sleeping castle. It does that every day: it is covering them up. It has a small wheelbarrow with blankets, it has put slippers on the king, has shut the cook's mouth, he had been snoring, is holding an umbrella over the hound, there is a hole in the roof. Now it is standing at the princess's bed on a very wobbly tower of three stools and a cooking pot, and is just putting a new plaster on her finger, with a flower on it, number thirty-six thousand five hundred. It breathes on it. The fly is holding the lantern. The aqua light in it, soft on the sleeping face, is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* Sorry, it whispers, as on every evening. It climbs down. The third stool creaks. It stands there with its eyes shut. Nobody wakes up. It is relieved. It is so sad about it.

**Grown**
> Redesign the young hedgehog in image 1. Keep it a slim quick hedgehog on four legs, with a pointed face, long thick quills on its back and one wide fan of quills on each side, and change the rest as described. Clever and dangerous. A hundred princes have tried to get through. They are hanging in it. They are asleep. They are fine. A slim hedgehog of black thorn wood shoots out from a wall of roses, as high as a castle, and the hedge comes with it: stems as thick as trees rear up behind it like snakes, long curved thorns, old-rose blossoms open wide, breathing out dust of dreams, aqua, sparkling. Its two fans are of a hundred spindles, whirring, spinning threads of light which shoot across the picture like a web, whoever touches them sinks to his knees, his cheek on his horse's neck, both snoring. In the hedge hang knights, neatly, each has got a small pillow. On its back are stuck a crown, a white horse's saddle, a lute. One spindle on its forehead stands upright, turning, on its point a spark, aqua, white, the brightest point. Its eyes are ringed with tiredness. It does not make the slightest sound. The fly is flying ahead with a sign: QUIET. Low three-quarter view, dynamic pose, whole body, all four paws and both fans of quills in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* Ting. It got a fright itself at that. The enemy has got a trumpet. He has breathed in. In the entire castle nothing stirs. The spindle comes nearer, slowly, shaking its head: please. Please do not.

**Apex**
> Redesign the great hedgehog in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic hedgehog on four mighty legs, with a long pointed face, a mountain of thick quills on its back, a crown of large pointed pieces floating close over its forehead and a tail like a plume, and change the rest as described. Huge and overwhelming. The hundred years were up last Thursday. Nobody came. It has not told anybody, for there was nobody awake to tell. A hedgehog as large as the castle that is asleep on its back, towers between thorns as high as fir trees, moss, dust, old wood, and over all of it roses, grown so densely that one only guesses at the walls, faded pink, some are opening just now. Its face is lined, soft, its eyes are red. It has been awake for a hundred years so that somebody would be there when they are frightened. Over its forehead seven spindles turn as a crown, very slowly, the middle one winds up a thread that glows aqua, the brightest point, there is only a finger's length left of it. Its tail is a cloud of white rose petals. Before it, in the open window of the tower, lies the princess. On the sill sits a fly, she is a hundred years and three weeks old, she wears a shawl. She has kept it company. She has told it everything three times. Low camera looking up, three-quarter view, whole body, crown, all quills and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* You could do it, says the fly. Me? It was me that pricked her. That is just it, says the fly. It bends down, a whole forest creaks, it holds its breath. With the tip of its nose, there is not a single quill there, it touches the plaster with the flower. The princess opens her eyes. She looks at it. She looks at all the plasters. Did you, she says, stay awake the whole time? It nods. And then, in the middle of nodding, it falls asleep. The entire castle walks on tiptoe. For a hundred years, if need be. Then the enemy blows his trumpet.


### 9.5 Frozen (Ice Cream)
**It is hibernating. Please do not wake it before March. What you see there is sleepwalking.**

**Colours:** sleep blue #9CCBFF, night snow #E9F6FF, polar navy #11265F, pyjama red #E94B5B, breath cyan #6FF0FF.

**Everyday moves:** Idle: rrr; puh. Walk: arms out in front; eyes shut. Run: is dreaming that it is running; is running. Eat: in its sleep; whatever is there; that was a candle.

**Moment it gains the mutation (30 frames):** It is a bit tired; it eats once more, a lot; it turns round three times in the leaves; good night (1-12); snow; it is snowed up; quiet; its breath freezes on its nose into a small bubble, in, out, in, out; its quills grow, long, blue, icicles, one with a nightcap on it (13-18); and then it gets up; eyes shut; striped pyjamas; a teddy under its arm; arms in front of it; it goes right through the wall; rrr, it says (19-30).

**Its powers:** Icicle Toss becomes something that it is dreaming at the moment. Today: a fridge with legs. The enemy asks himself which one of the two of them is asleep. Frost Jab and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and that it is covered with thick short spikes pointing outward on all sides, and change the rest as described. The shell is of blue ice, thickly snowed over, like a small hill, long icicles stick out of it on all sides, sideways, upward as well, on one of them hangs a striped nightcap. It lies in a nest of dry leaves, a quilt, a hot-water bottle under the roots of a tree, a tiny door hanger: MARCH. In the middle a small round hole has been breathed into the ice, cyan-white light is glowing in it, the brightest point, a frozen bubble comes out of it, gets big, gets small, rrr, puh. Round about it lies the deepest winter. In front of it, in the snow, stands a snowdrop. A very small flower, she has got a woolly scarf on. She has come much too early. It is January. She is the one who is going to wake it when it is time, she has got a tiny bell on her for that. She is so cold. She is not going to ring. She has promised. Low three-quarter view, the whole egg and all its spikes in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Rrr. She hops from one foot to the other, she only has one. Puh, it is warm there. She moves closer. Hatch: in the middle of a snore the shell breaks open, somebody climbs out, eyes shut, picks up the snowdrop very carefully with the earth round her, takes her inside, covers her up, lies down again. The shell stays open a crack, for the fresh air.

**Baby**
> Redesign the baby hedgehog in image 1. Keep it a tiny round hedgehog on four very short legs, with a pointed face, a button nose, huge eyes and a back full of short thick soft quills, and change the rest as described. Cute and funny. The baby is asleep. It is only also riding a bicycle. A chubby little hedgehog, blue-white with snow, short icicles as quills, one of them has gone through the nightcap, striped red pyjamas, one leg rolled up, a teddy in its mouth. Its eyes are shut, a cyan bubble of ice at its nose is blowing up and down. It is balancing along on the roof ridge of a house, on a bicycle, with no hands, in a snowstorm, at midnight, it is holding a full bowl of soup, it is going straight toward the chimney. It is smiling. All the neighbours have come out, they are standing in the street in their nightshirts, with sheets, mattresses, all with their hands over their mouths, for one must not wake it on any account. The small snowdrop is sitting in the basket at the front, scarf in the wind, she is steering, she is doing it with everything that she has got. The cyan light in the bubble at its nose is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Left, thinks the snowdrop, left. The chimney goes past. A whole street breathes out, silently. It rides through a bedroom window and lies down in a bed. There is already somebody in it. He moves over.

**Grown**
> Redesign the young hedgehog in image 1. Keep it a slim quick hedgehog on four legs, with a pointed face, long thick quills on its back and one wide fan of quills on each side, and change the rest as described. Clever and dangerous. It is dreaming of you. You are not doing well in it. A slim hedgehog of blue ice storms through a town by night, eyes shut, pyjama stripes, on its back a mountain of icicles as long as masts, breath streaming from its nose like a locomotive, and round it stands its dream, made of ice, large as life: a staircase into the sky, a fish with a hat, its old teacher, gigantic, with a pointer, a bathtub with sails, all of it blue, see-through, sharp at the edges, and hurtling along with it through the houses. Its two fans of quills beat in its sleep like wings. On its back are stuck a street lamp, a bed with somebody in it, a cow. It is running straight at the enemy, whom it cannot see, legs in the air, still running. From the large bubble at its nose, stretched to bursting, falls cyan-white light, the brightest point. On its head stands the snowdrop, both leaves in front of her, showing it the way. Low three-quarter view, dynamic pose, whole body, all four paws and both fans of quills in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Ting. It stops in front of him. It snores. It sniffs. Mummy? it murmurs. The enemy looks round, everybody is looking at him. Yes, he says. It hugs him. All of its quills are up.

**Apex**
> Redesign the great hedgehog in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic hedgehog on four mighty legs, with a long pointed face, a mountain of thick quills on its back, a crown of large pointed pieces floating close over its forehead and a tail like a plume, and change the rest as described. Huge and overwhelming. In the longest night of the year, when nothing moves any more, something very large goes from door to door. It is not awake. It only wants to see whether everybody is lying warm. A hedgehog of snow, as great as the hills, walks softly through the winter, its eyes are shut, long white lashes of frost, its mighty quills are icicles as high as towers, blue, in each an air bubble, and in each bubble is a dream: a summer, a lake, a blackbird, a very big pudding. Seven blocks of clear ice turn over its forehead as a crown, like a mobile over a cot. The striped nightcap hangs to the valley, the tail is a plume of powder snow, blurring its tracks. The breath from its nose goes out over the roofs, comes back, and in it, before its face, hovers the big round bubble, cyan, white, warm in the middle, the brightest point. In it, in a clay pot with a scarf round it, stands a snowdrop. She has got a little bell. For ninety winters she has been the one who wakes it. Low camera looking up, three-quarter view, whole body, crown, all quills and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Today is the first of March. She sees how they are all sleeping there. She sees it, how it is smiling, it is just dreaming of her, one can see it in the biggest bubble of all: there she is as tall as a tree. She lifts her head to ring. She lowers it again. One day, she thinks. She has never been late. The spring is standing at the garden gate, it has got a suitcase with it, and looks at the clock. Just one, she whispers. It sits down on its suitcase. Ding dong, says the enemy: delivery.


### 9.6 Mecha (Hot Sauce)
**Eleven hundred charging cables. None of them fits.**

**Colours:** casing white #EDF2F6, socket grey #49545F, charge cyan #2FE8FF, low-battery red #FF3545, cable black #15191E.

**Everyday moves:** Idle: a tangle; it was tidy a minute ago. Walk: as far as the cable goes. Run: twang; back again. Eat: at the airport; on the floor; next to the only socket.

**Moment it gains the mutation (30 frames):** Its tummy goes: beep; one per cent (1-12); it gets cold; it looks for something on its back; it pulls out a quill, it has got a plug on it, a flat one; does not fit; the next one, a round one; does not fit; steel plates, cables, sockets, ting, ting, ting, eleven hundred ends (13-18); it turns it round; does not fit; it turns it round again; it fits now; it was right in the first place; a small lightning bolt, green, cyan; it breathes in; one per cent (19-30).

**Its powers:** Icicle Toss becomes a plug. It goes in. The enemy did not know that he had a socket there. Pepper Burst and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and that it is covered with thick short spikes pointing outward on all sides, and change the rest as described. The shell is of white casing, rounded like an expensive gadget, and out of it on all sides stick thick plugs of every kind, flat ones, round ones, three-pinned ones, square ones, golden contacts, on short stiff cables, some are knotted. It lies in a drawer. Everybody has got such a drawer: batteries, a key for something, foreign coins, an instruction manual in Finnish. On the front is a little bar, in it there is a thin red line and next to it a cyan flash of lightning, just about to come on, the brightest point. In front of it lies a mobile phone. Not one of the new ones: a fat one with buttons, a cracked display and a stub of an aerial. On the display it says 1%. He has been on one per cent for nineteen years. He is saving it. There is one message on him that has not been played yet. Low three-quarter view, the whole egg and all its spikes in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* The phone pushes himself nearer, millimetre by millimetre, he does it with the vibration alarm, it costs him so much. Brr. Brr. The egg holds a plug out to him. Too big. Another one. Too flat. Hatch: a spark, all the plugs shoot out on their cables like party blowers, and the baby rolls out, in a complete tangle, only one foot is looking out, and it is holding one more up: this one?

**Baby**
> Redesign the baby hedgehog in image 1. Keep it a tiny round hedgehog on four very short legs, with a pointed face, a button nose, huge eyes and a back full of short thick soft quills, and change the rest as described. Cute and funny. The baby has tidied up. A chubby little robot hedgehog, white, with soft round corners, its quills are short cables with plugs, its eyes two charging rings, the one is cyan, the other one is still thinking. It wanted to sort the cables. By colour. That was this morning. Now there is a ball, as large as the room, and it is somewhere inside it: one sees an ear, a foot, a hand which is waving. Also in there: a vacuum cleaner, the neighbour, a string of lights, half a cat. It has got hold of one end, right at the front, it is holding it up quite triumphantly, it has followed it for six hours, through everything: here, this is where it starts! The other end is in its other paw. The old mobile phone sits on the top of the ball with a head torch and a map. The cyan spark that jumps between the two ends is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* It looks at the left one. It looks at the right one. It plugs itself into itself. A hundred per cent! it calls. It is beaming. Its lamp goes down. It is quite tired, from itself.

**Grown**
> Redesign the young hedgehog in image 1. Keep it a slim quick hedgehog on four legs, with a pointed face, long thick quills on its back and one wide fan of quills on each side, and change the rest as described. Clever and dangerous. Update tonight between two and four. Please remain connected. You are connected. A slim hedgehog of white and grey steel charges through a server hall, its quills are cables, black, thick, thousands, with plugs like snakes' heads, snapping open, two fans of them shoot to the left and right and drive into whatever is there: machines, walls, cars, a hot-dog stand, and everything gets a red light and obeys. The floor crackles, cyan lightning runs along the leads, streets of houses go dark behind it, one after another, for it is drinking them. Its display eyes show: 71%. 84%. On its back are stuck a traffic light, an electric scooter, a lift with music. One plug on its forehead stands upright, gold contacts, a ball of cyan lightning between the pins, white in the middle, the brightest point. The old phone clings to its neck: he is on one per cent, he is holding on tight to that. Low three-quarter view, dynamic pose, whole body, all four paws and both fans of quills in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* Ting. The enemy has got a socket on his navel now. He puts his hand over it. The plug comes nearer. It does not fit. He sighs with relief. It draws back, turns round by a hundred and eighty degrees, tries it again. It does not fit. It turns itself round. Now.

**Apex**
> Redesign the great hedgehog in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic hedgehog on four mighty legs, with a long pointed face, a mountain of thick quills on its back, a crown of large pointed pieces floating close over its forehead and a tail like a plume, and change the rest as described. Huge and overwhelming. It has given everybody power. Nobody has ever asked where it plugs itself in. A hedgehog of white steel sits above the country at night, as large as the power station it once was, its quills are pylons, hundreds, with insulators, singing wires, and from each one a line runs down into the valleys, to every house, every lamp, cookers, a hospital, a night-time radio, one can see it glowing in the lines, cyan, away from it, always away. Its face is quiet, big rings for eyes, one of them has gone out. Over its forehead turn seven golden plugs as a crown, small bolts of lightning jump between them. The tail is a plume of glass fibres. In its chest, behind a little window, is the bar, as high as a house, and right at the bottom it is glowing red, a very thin line: 1%. A single spark, white, cyan, runs on it, the brightest point. At its foot, in the grass, lies an old phone with buttons. Low camera looking up, three-quarter view, whole body, crown, all quills and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* I know that, says the phone. One gets quite careful then, doesn't one? He has kept it for twenty-four years, for that message. He looks up at it for a long time. He pulls himself up on the big plug. He fits. He is the only one in the world who fits. One per cent, he says, is not very much. But two of them. And while it is getting lighter up there, bar by bar, his display lights up too, for he has got something from it as well, and there it is, a bit scratchy: hello, it's me. I only wanted to say that I am nearly home. Then the enemy asks: do you happen to have a charger?


### 9.7 Voidtouched (Sushi)
**All its quills are pointing in one direction. It is not north. Since this morning they have been pointing past you. Close past you.**

**Colours:** needle black #07060C, deep violet #3E2466, eye magenta #FF2D97, bone dial #E8DEEA, fog #857E98.

**Everyday moves:** Idle: turns by one degree. Walk: backward; it wants to keep an eye on it. Run: when they all stand up. Eat: something held out by somebody; there; now it is gone.

**Moment it gains the mutation (30 frames):** It is standing there; a quill turns, by itself, to the left (1-12); one more; it pushes them back; they turn again, all of them now, black, slim, violet at the edges, rustling, like grass in the wind, only there is no wind; they are pointing into the corner (13-18); it looks into the corner; there is nothing; it looks for a longer time; the quills tremble; now they are pointing a bit further to the right; it is moving; it looks at us; it moves one step to the side, and invites us, with its eyes, to do the same (19-30).

**Its powers:** Icicle Toss becomes a quill that flies past the enemy. On purpose. It has hit what was standing behind him. The enemy says thank you, quite hoarse. Blade Roll and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and that it is covered with thick short spikes pointing outward on all sides, and change the rest as described. The shell is black and dull, like slate, and out of it on all sides grow long black quills, fine violet edges, but they do not stand as they ought to: they have all bent round in one direction, to the back on the left, like a wood after a storm, even those on the right-hand side. A dial is scratched round it into the ground, bone white, with marks, without any letters. An old empty house, a landing, a carpet, an open door, there it is dark. Exactly there is where they are pointing. In the shell a slit glows hot magenta, the brightest point, in it an eye, and it is not looking at us either. In front of it stands a compass on two short legs, brass, a small, very orderly one. He knows where north is. He has always known. His needle is trembling, it is swinging round, slowly, he is holding it tight with both hands. He looks at the door. Low three-quarter view, the whole egg and all its spikes in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* North, says the compass. The quills turn by one mark. North, he says, a bit higher. The carpet in the hall has got a dent, now it has got another one, nearer. Hatch: all the quills snap upright; the egg is open, empty; the baby is already standing behind the compass and is holding on to his strap.

**Baby**
> Redesign the baby hedgehog in image 1. Keep it a tiny round hedgehog on four very short legs, with a pointed face, a button nose, huge eyes and a back full of short thick soft quills, and change the rest as described. Cute and funny. The baby always knows where it is. It only does not know what it is. A chubby little hedgehog, black, soft quills with violet tips, big round magenta eyes. It is playing blind man's buff. It has got a scarf round its eyes, it is giggling, paws stretched out, a children's birthday party, paper chains, all the children have stopped running, they are standing against the wall, on the left. The baby is going to the right. There is nobody there. There is only the curtain. Its quills have all lain down pointing forward, like iron filings at a magnet, quite excited, and it is feeling in the air with its little paw, stretches, on tiptoe, higher, for whoever is standing there is tall. It has got hold of something. It is stroking it. Got you! it is calling. The compass at its feet is standing there with his eyes shut, his needle is going round and round. The magenta glow behind its blindfold is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Now you, it says, and takes the scarf off, and holds it up. It hangs there. Something ties a bow in it, up there, very neatly. It counts to ten, with a voice like cellar stairs. All the children run. It was the best birthday of all.

**Grown**
> Redesign the young hedgehog in image 1. Keep it a slim quick hedgehog on four legs, with a pointed face, long thick quills on its back and one wide fan of quills on each side, and change the rest as described. Clever and dangerous. It has turned round. That was the only thing that it was never supposed to do. A slim black hedgehog flies backward along a corridor, claws in the floorboards, for it is being pulled, by its own quills: all of them are standing out behind it as straight as arrows, black, violet, humming, two fans like torn sails, and they are pulling toward something that is at the end of the corridor, there where one lamp after another is just going out. Doors, pictures, wallpaper, chairs, everything that has got a point bends that way, forks, nails, the hands of a clock. On its back are stuck a doorplate, a phone receiver, somebody is breathing in it. Its eyes, wide, hot magenta, are looking at us, the brightest point: go. One single quill on its forehead is standing the other way round. It is pointing at us. Behind us. The compass hangs on its foot, his glass broken, he is shouting: NORTH. Low three-quarter view, dynamic pose, whole body, all four paws and both fans of quills in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Ting. The enemy is laughing: an old trick, he says, I am not going to turn round. Quite right, says its look. It nods very slowly. Do not turn round. Something lays its chin on his shoulder. North? it asks.

**Apex**
> Redesign the great hedgehog in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic hedgehog on four mighty legs, with a long pointed face, a mountain of thick quills on its back, a crown of large pointed pieces floating close over its forehead and a tail like a plume, and change the rest as described. Huge and overwhelming. It has pointed at it for its whole life, so that everybody would know where it is. Today it is there. On a plain without a horizon, under a sky of violet fog, stands a hedgehog, as high as a night, and its quills are a wood of black needles, thousands upon thousands, and for the very first time they are not pointing to the left, not to the right: they are standing in a circle, all of them inward, to the middle, to it itself. Seven long black hands turn over its forehead as a crown, like those of a clock that knows only one hour, and they stop, one on top of the other. Its tail is a banner of soot. The great magenta eyes are quite calm, wet, the brightest point. For there is somebody standing in front of it. One does not see him, one only sees that the fog goes round him, very tall, very thin, his head a bit bent under the sky, and his footprints, up to here, they come from very far away. Between them, no larger than a button, stands a compass without a needle. He has pulled it out himself, so that he would not have to say it. Low camera looking up, three-quarter view, whole body, crown, all quills and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* He has been following me since I have existed, it says. I was always one step ahead. The fog lifts something. It is holding out a quill, a tiny one, soft, the very first, that it had lost when it was small. He had only wanted to give that back. The entire time. It is quiet. It lays its forehead against something that is not there, and that gives way a bit, like a coat. All the needles sink down. The compass looks at the two of them. He puts his needle in again. It is pointing at them. Hm, he says. North. The enemy wants to know what they are all staring at behind him.


### 9.8 Cosmic (Pizza)
**It rolled across the Milky Way once. Now they are all missing. It has not got the faintest idea where they are.**

**Colours:** space indigo #151B57, star white #FFFFFF, orbit cyan #5DE1FF, mars rust #E0673A, saturn cream #F4DFA8.

**Everyday moves:** Idle: something is orbiting its ear; a fly, probably. Walk: jingles; Jupiter knocks against Neptune. Run: rolls; it gets heavier; strange. Eat: a small moon that was on its shoulder; it had been wondering what smelt like cheese.

**Moment it gains the mutation (30 frames):** It rolls down a hill, for fun; the hill stops; it goes on rolling (1-12); there is not any ground, only dark; plop, something is stuck; a star; plop, plop; a planet with a ring; it does not notice; its quills are long, indigo, with a light at each tip (13-18); it comes to a stop, dizzy; it is covered all over in worlds; it looks round; the sky is empty; oh, it says, how terrible, who did this? (19-30).

**Its powers:** Icicle Toss becomes whatever is on top at the moment. Today: Venus. It is asking for it back, please, it was only borrowed. Cheese Wall and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and that it is covered with thick short spikes pointing outward on all sides, and change the rest as described. The shell is deep indigo with fine star dust in it, and out of it on all sides grow thick quills of dark crystal, and on every one is stuck something round: a small blue planet, a rust-red one, a cream one with a ring, moons like peas, a comet, still wriggling. It is hovering in space, turning slowly. Round it the darkness is quite empty, only small labels are still hanging there: MARS. VENUS. BACK SOON? Out of a crack falls star-white light with a cyan edge, the brightest point, somebody inside is whistling. In front of it hovers a satellite. An old, small, round, silver one with four long aerials that stick out at the back. She has been circling here for sixty years, she always says only: beep. She has never in her life seen anybody who looks like her: round. With spikes. She has stopped. Her aerials have gone all crooked. Low three-quarter view, the whole egg and all its spikes in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Beep, says the satellite, very quietly. The egg whistles two notes. Beep beep? she says. She polishes herself on a piece of cloud. Hatch: it spins, faster, all the planets fly outward, stop at the end of their quills, boing, come back, and in the middle the baby sneezes, and on its nose is stuck a sun.

**Baby**
> Redesign the baby hedgehog in image 1. Keep it a tiny round hedgehog on four very short legs, with a pointed face, a button nose, huge eyes and a back full of short thick soft quills, and change the rest as described. Cute and funny. The baby is playing with marbles, says the baby. A chubby little hedgehog in indigo with points of light, short soft quills, on each a planet as large as a cherry, a comet wriggles on its bottom like a second tail, large eyes in which it is twinkling. It is sitting in the black empty universe, and is helping to look. It has got a torch, it has got a magnifying glass, it has made posters, it has painted them itself: LOST, PLUTO, BROWN, SHY. It is hanging the last one up on a nothing. It is seriously worried. An entire queue of people in space suits is standing before it with their mouths open, all of them are pointing: there. There. On your back. It looks round, over the left shoulder, over the right one, and shrugs sadly. The silver satellite is circling round its head, she is wearing a bow. The star-white shine of the sun on its topmost quill is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* We are going to find them, it tells everybody, and pats an astronaut on the arm. Now he is stuck too. Beep, says the satellite. She has known it for a long time. She is not going to say it. Then it would not need to look any further, and she would have to go home.

**Grown**
> Redesign the young hedgehog in image 1. Keep it a slim quick hedgehog on four legs, with a pointed face, long thick quills on its back and one wide fan of quills on each side, and change the rest as described. Clever and dangerous. It is coming through your solar system. You had better hold on to something that is not going to be needed. A slim hedgehog of indigo crystal rolls out of the depths, halfway into a ball, quills like tall masts, light at the tips, and it rolls over everything: an asteroid belt, crunch, stuck; three moons, stuck; a space station, very surprised, stuck; in its two fans hang whole constellations like fish in a net, a bear is hanging there by one leg. It has got so heavy that space is bending round it, stars slide down toward it. Behind it is a clean, black, empty lane. In front is still everything. One quill on its forehead stands upright, still empty, at its tip burns a white light with a cyan ring, the brightest point, and it is pointing at the Earth. The satellite is flying ahead, her aerials pressed flat, blinking like an ambulance. Low three-quarter view, dynamic pose, whole body, all four paws and both fans of quills in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Ting. There is still room exactly there, between Mars and the garden chair. The enemy has crept behind the moon. The moon goes plop. He stands there. Hello, he says. It is so relieved: have you possibly seen a planet?

**Apex**
> Redesign the great hedgehog in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic hedgehog on four mighty legs, with a long pointed face, a mountain of thick quills on its back, a crown of large pointed pieces floating close over its forehead and a tail like a plume, and change the rest as described. Huge and overwhelming. At the end it had them all. It was the first night on which it did not have to look for anything. A hedgehog, indigo, larger than the space in which it is lying, for there is not anything outside of it any more: on its thousand quills, crystal, high as light years, shine all the worlds that there are, blue ones, rust-red ones, cream ones with rings, suns, galaxies like burrs of light, each one is turning a little on its tip, one hears it, very fine, like a thousand small glass bells. Over its forehead float seven of the finest stars as a crown, white, the middle one with a cyan ring, the brightest point. Its tail is a plume of comets. It is lying curled up in the empty black, all the light is on its back, only there it is dark where it is looking. It has got its nose on its paws. It does not see any of it. It is still holding a poster in its paw. In front of it hovers a satellite, silver, dented, her bow is only a thread. One of her aerials has gone. Low camera looking up, three-quarter view, whole body, crown, all quills and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* I have looked everywhere, it says. It is so tired. She has never said anything else but beep. She thinks for a very long time. Then she turns, so that her side, the round, silver, polished one, is standing before its eyes, like a mirror. It sees a nose. It sees behind it: everything. Oh, it says. Oh, how beautiful you are all together. It is crying, stars drop. And you, it says, where are you missing? Nowhere, beeps the satellite. She lays herself on the last free quill, right in front, there where it can see her. Plop. The enemy counts: there is one missing. It is sitting on his hat.


### 9.9 Prismatic (Energy Soda)
**Seventy-two coloured pencils, sharpened. And one white one, still as long as on the first day.**

**Colours:** red #FF2C3E, orange #FF8D1B, yellow #FFE322, green #18D869, blue #1E8BFF, violet #A23CFF, white #FFFFFF.

**Everyday moves:** Idle: scribbles in the corner. Walk: a line; a very long one; along the wallpaper. Run: over the edge of the page. Eat: the blue one has been chewed; it was not me.

**Moment it gains the mutation (30 frames):** A box is lying there, of tin, new; it lifts the lid: ahh, that smell (1-12); it lies down on them, only quickly; it gets up; red, orange, yellow, green, blue, violet, they are in its back, long, six-sided, freshly sharpened; it goes past a wall (13-18); it looks round: seventy-two lines; it wags; seventy-two waves; it turns in a circle; somebody says from the kitchen: it is so quiet in there; it holds quite still, one paw in the air (19-30).

**Its powers:** Icicle Toss becomes a red pencil, freshly sharpened. It strikes the enemy through. Underneath it writes: see me after class. Sugar Rush and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and that it is covered with thick short spikes pointing outward on all sides, and change the rest as described. The shell is white like drawing paper, slightly rough, and out of it on all sides grow thick, six-sided coloured pencils, glossy, sharpened, points outward: red, orange, yellow, green, blue, violet, each of them pure as on the first day of school. It lies in an open tin, on the lid a sunset with a sailing boat. On the paper of the shell someone has been drawing from inside, lines come through, a sun, a house, a dog with five legs, and there where the house has a window, white light with all the colours at its edge is shining, the brightest point. Pencil shavings, a white desk. In the box, in the last groove on the right, lies a white pencil. He is as long as when he was bought. All the others are getting shorter, they have been to places. He has been sharpened once, by accident. He says that he does not mind. He has got a very nice view of the ceiling. Low three-quarter view, the whole egg and all its spikes in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* A blue one hops out, draws a sea, comes back, half a centimetre shorter, happy. How was it? asks the white one. Hatch: scribble, scribble, the whole shell fills up with colour from within, there is no white left, it tears, ratsch, along a dotted line, and the baby comes out and has got a green line right across its face: it had tried to draw itself a nose.

**Baby**
> Redesign the baby hedgehog in image 1. Keep it a tiny round hedgehog on four very short legs, with a pointed face, a button nose, huge eyes and a back full of short thick soft quills, and change the rest as described. Cute and funny. The baby has painted you! On the front door. A chubby little hedgehog, white tummy, short fat coloured stubs as quills, red, orange, yellow, green, blue, violet, all the paws in different colours, tongue out. It is standing in front of a white front door, no longer white, holding a violet pencil tightly in its fist, and is just stepping to one side so that we can see it: that is us. We have got a head like a potato, eleven fingers on one hand, none on the other, green hair, arms out of our ears, and we are laughing so much that our mouth goes out over the edge. Next to it stands something round with lines: that is it. The two hands are holding each other, that has become a big ball of scribble, it pressed really hard there. Over it is a sun with sunglasses. The white pencil is standing behind the letter box and is looking at that. The white star of light on the freshly painted heart, with every colour at its edge, is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* We look at it for a long time. That is, we say, exactly right. The new owner of the house has offered us a great deal of money for painting the door over. We have moved. We have taken the door with us.

**Grown**
> Redesign the young hedgehog in image 1. Keep it a slim quick hedgehog on four legs, with a pointed face, long thick quills on its back and one wide fan of quills on each side, and change the rest as described. Clever and dangerous. Do not stay inside the lines. The lines will not be staying there either. A slim hedgehog shoots across a white, empty city, and everything is still paper, only outlines, houses like in a colouring book, and it fills them in: from its two fans of long, razor-sharp coloured pencils, red, orange, yellow, green, blue, violet, shoot beams of colour, clean, hard-edged, hatching right across towers, bridges, sky, whrrrp, whrrrp, and what has been coloured in gets up: a red dragon, scribbled, a blue tiger with too many legs, a sun with teeth. Pencil shavings whirl like saw blades. A huge eraser is coming after them, grey, rumbling, a whole district is missing behind it already. On its back are stuck a ruler, a satchel, a caretaker. One pencil on its forehead stands upright, the point white hot with all the colours round it, the brightest point. The white one is running along behind, holding the sharpener. Low three-quarter view, dynamic pose, whole body, all four paws and both fans of quills in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Ting. The enemy raises his stick. It has been rubbed out. He looks at his hand. It gives him something else instead, quickly, three lines: a bunch of flowers. He holds it. He has got hearts for eyes now. That is only drawn on, he says. That is only drawn on!

**Apex**
> Redesign the great hedgehog in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic hedgehog on four mighty legs, with a long pointed face, a mountain of thick quills on its back, a crown of large pointed pieces floating close over its forehead and a tail like a plume, and change the rest as described. Huge and overwhelming. When everything was full, sky, sea, all the houses, there was a place where no colour would do. A hedgehog, as large as the picture, sits before a world it has painted itself, every meadow, every roof tile, its quills are giant pencils, red, orange, yellow, green, blue, violet, tall as factory chimneys once, only now they are stubs, blunt, short, chewed, for it has given everything it had. Its tail is a long cloud of curly shavings in all the colours. Seven golden sharpeners float over its forehead as a crown. The land in front of it is glowing like the inside of a paintbox, not a finger's breadth has been left free, only up there, quite dark, blue and violet and black over each other, pressed on so hard that the paper shines, is the night. It came out too dark. One cannot see the way home there. It has tried yellow, it turned green. It has got tears in its eyes. In its hand lies the white pencil, as long as on the first day, and at his tip there is just appearing, tiny, dazzling, all the colours at its edge, the brightest point. Low camera looking up, three-quarter view, whole body, crown, all quills and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* I do not show up, he says, you know that. On white, it says. It lifts him, quite carefully, up into the darkest spot, and presses. Click. A dot. A star. He looks at it. That was me? Again, he says. It draws the whole night with him, a moon, the snow on the mountains, a small light in a window, froth on the waves, the eyes of an owl. In the morning he is a stub, as long as a fingernail, he is out of breath, he is laughing. How was it? asks the blue one. The enemy has painted a moustache on the moon. In red.


### 9.10 Celestial (Dragon Fruit)
**How many angels can dance on the tip of a needle? It has four thousand needles. They are booked out until Easter.**

**Colours:** needle silver #E8F1F8, dance gold #FFDC86, cloud white #FFFEF6, dusk blue #ADD4F6, slipper rose #FFC4CF.

**Everyday moves:** Idle: holds still; there is a waltz on. Walk: one, two, three; one, two, three. Run: excuse me, everybody hold on tight. Eat: without shaking its head.

**Moment it gains the mutation (30 frames):** It is quite still; a feather sinks down from above; it lands on the tip of a quill (1-12); the feather has got shoes on; it turns, on one toe, tiny, gold; it tickles; a second one; may I have this dance? A fiddle; silver light runs along its quills up to the tips, small lamps, round dance floors, four thousand (13-18); two wings, a halo, a cloakroom ticket between its teeth; it is so proud; its nose is itching; it must not; it must not (19-30).

**Its powers:** Icicle Toss becomes one needle with four of them on it. They dance while flying. The enemy is asked to dance, and he can only do the one step. Dragon Breath and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and that it is covered with thick short spikes pointing outward on all sides, and change the rest as described. The shell is of white mother-of-pearl, soft gold in its depths, and out of it on all sides grow thick silver needles, polished, and on each tip, so small that one has to look twice, stands an angel, and is dancing, a ring of gold round him, white skirts, little slippers. Two folded wings, a halo that hangs over the tip like a chandelier. A cloud as a ballroom at dusk, a tiny band on a thimble. In the crack it glows, warm white gold, in time, one, two, three, the brightest point, somebody inside is counting along. In front of it on the edge of the cloud sits an angel with a plaster on his nose. He is quite small, with a dance card on which nobody has signed. He has two left feet. That is not a figure of speech, he looked, there was a mistake. He has stepped on everybody already. Now he is looking after the coats. Low three-quarter view, the whole egg and all its spikes in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* One, two, three, he counts along, his left foot moves. His other left foot too. He falls over the umbrella stand. All of them dance on, politely. Hatch: in the last bar, with the last note, the needles open like a flower, and the baby takes a bow, everybody claps, and it looks at the one with the coats and claps the loudest.

**Baby**
> Redesign the baby hedgehog in image 1. Keep it a tiny round hedgehog on four very short legs, with a pointed face, a button nose, huge eyes and a back full of short thick soft quills, and change the rest as described. Cute and funny. The baby has to sneeze. It must not. A chubby little hedgehog in white and silver, a halo, tiny wings, on the tips of its short soft quills forty small angels are dancing a very slow, very beautiful waltz, with their eyes closed. Someone has just asked somebody a very important question there, he is kneeling. The baby is holding its nose shut with both paws. Its cheeks are blown up, its eyes are gigantic and full of tears, its toes are curled up, it is going red from the bottom to the top, a small feather is lying on its nose, soft, quite lightly. It is not going to be the one who spoils it. Under it stands the angel with the two left feet, in panic, on a pile of coats, he is reaching up with a very long pair of tweezers. The golden light of the candle that the kneeling one is holding up is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* He has got the feather! He pulls it away. The baby breathes out, ahh, and breathes in, and there is a second one. HA. Everybody looks up. TSCHI. They fly, forty of them, a long way, all holding on to each other. Yes! somebody calls from up there. She has said yes!

**Grown**
> Redesign the young hedgehog in image 1. Keep it a slim quick hedgehog on four legs, with a pointed face, long thick quills on its back and one wide fan of quills on each side, and change the rest as described. Clever and dangerous. Whoever disturbs this waltz has to dance until his shoes smoke. A slim silver hedgehog leaps through a golden storm, two fans of long shining needles spread like wings, the whole of it spinning, in three-four time, and wherever it turns, everything has got to turn with it: towers, dragons, a windmill, armies in armour, two by two, one hand on the hip, quite bewildered faces. On the tip of each of its needles stands an angel, tiny, with a white-hot slipper, kicking off sparks, at a tango now, four thousand heels: TACK. A band of light runs behind it like the ribbon of a gymnast, solid, golden, cutting columns. On its back are stuck a grand piano, together with the pianist, a chandelier. One needle on its forehead stands upright, on it, quite alone, nobody, only a round spot of light, white gold, dazzling, empty, the brightest point. That place is reserved. The angel with the coats is hanging on to its tail. Low three-quarter view, dynamic pose, whole body, all four paws and both fans of quills in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* Ting. The needle is pointing at the enemy: you. Me? He looks at his hands, he puts away his stick, he wipes his palms on his trousers. One, two, he counts. Then he is crying. His mother had taught him that one.

**Apex**
> Redesign the great hedgehog in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic hedgehog on four mighty legs, with a long pointed face, a mountain of thick quills on its back, a crown of large pointed pieces floating close over its forehead and a tail like a plume, and change the rest as described. Huge and overwhelming. They have quarrelled over it for a thousand years, very learned people: how many fit on. Nobody asked who does not dare to. A hedgehog of silver and white light, as large as the evening sky, lies over the clouds, its needles rise like the pipes of an organ, like a wood in hoar frost, tall, slender, polished, and on every tip there is a ballroom, golden, lit, they are dancing there, thousands, millions, skirts, wings, a waltz from horizon to horizon, and the stars that people see down there are their lamps. The wings are laid quietly round about, the halo is a chandelier with ten thousand candles, seven silver needles float over its forehead as a crown. Its tail is a train of feathers and light. Its face is quite soft with holding still, for so long. On the middle needle, the highest, burns a single lamp, warm, white-gold, the brightest point, and there is not anybody dancing there. There has never been anybody dancing there. Below it, at the edge, by the coats, stands an old angel. The plaster is still on his nose. He has mended four thousand torn hems. He knows all the steps, only by looking. Low camera looking up, three-quarter view, whole body, crown, all quills and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* This evening it moves, for the first time. All the dancers sway, hold on tight, stop. It lowers its head to him, until the highest needle is standing in front of his shoes. I have got two left feet, he says. It lifts up its paw. It looks at it. It lifts up the other one: it has got two of them as well, it has got four, it has never known which. He laughs. He steps on. One, two. He steps on its nose. Three. It does not hurt at all. The whole of heaven counts along, softly, so that he does not notice it. Then somebody asks how many that makes now. The enemy asks. He has got to begin again from the start.


## 10. Build notes
- **Order:** normal Apex, Grown, Baby, Egg first, then mutations. No image, no model: I need your picture of each one before I build it.
- **Rig:** the same `Master_Quadruped` as 001, 003, 005, 006, 013 and 016. Nothing new to make. The four wing bones carry the two fans of quills: Wing1 the lower half, Wing2 the upper half. They open by 40 degrees and lie flat again. The quills in the middle of the back stay with SpineBone and HipBone.
- **Quills are hard:** every quill belongs to one bone, weight 1. Never blend a quill between two bones, or it bends like rubber.
- **Number of quills:** about 60 thick ones for the Apex, 40 for the Grown, 25 for the Baby, 20 on the Egg, each a six-sided cone of about 12 to 20 triangles. Smaller ones are painted on.
- **Clear ice without see-through:** solid mesh, light painted into it: dark core, light edges, white glints. Real see-through material costs a lot on phones.
- **The one quill, ting:** a separate mesh on HeadBone, hidden inside the fringe, turned upright by script at frame 4 toward the target. It may point at the place on the floor that will be hit, and has to be easy to see: at the Apex as long as a player is tall, glowing. No other quill moves at that moment. A glass sound belongs to it. It is not made yet.
- **The ball:** one extra mesh per stage under 1,500 triangles, swapped in for the roll. In the mutations it only gets the other texture.
- **Things stuck on it:** three small meshes per stage are enough for the game: hat, apple, road sign. Everything else is only in the pictures. The foe is never really carried round; it only looks like that in the clip.
- **Model:** 3D shape from your `_Clean` image, cleaned in Blender to the triangle limits in section 2, painted texture plus a glow map. Mutation pieces count toward the limit.
- **Do not mix up:** 003 is a wide crab-turtle with ice blocks, 021 is a pointed face with thin tall quills. Violet accents belong to this one only.
- **Everybody stays unhurt:** quills knock over, stick in clothes and doors, freeze or put to sleep. Never through a body.
- **Words in the pictures:** image tools often spell badly. If the writing on a sign goes wrong, write: "Remove the text from the sign. Keep everything else identical." The misspelt letters of the king are intended.
- **Swarms:** quills in the air, plugs, planets and dancers are at most 12 small pieces at the same time, half of that on phones. The rest is painted on.
- **Black mutation:** Voidtouched needs a bright edge on the texture or a `Highlight`, or the shape is lost on a dark arena. What it is pointing at is never shown.
- **Effect size:** Egg shows the core only, Baby one funny accident, Grown one floor or drawing effect, Apex everything. Lower the particles on phones.
- **Bright light:** keep full-screen white under a quarter of a second and never flash quickly several times in a row, above all with Mecha and Prismatic; it can be dangerous for some players.
- **Timing:** about half a second of wind-up, brightest in the first quarter, quick fade. The largest flash belongs to evolution, gaining a mutation and the ultimate.
- **Not tested yet:** no image, model, sound or animation has been made from this file. The pointing quill, the fans on the wing bones and the things stuck on it are ideas that have to be built. Only the effects in section 11 are built.

## 11. Built VFX for every interaction
These effects exist: 101 for this creature, plus 40 for its 10 mutations. They are in `assets/vfx/creatures/CreatureVfx.rbxm`, and a picture of each is in [vfx/021_VFX.jpg](vfx/021_VFX.jpg) (mutations: [Mutations_VFX.jpg](../_SHARED/Mutations_VFX.jpg)).
17 are made for this creature alone; change them in `LineRecipes.luau`. Names with ^ are shared by Ice creatures and names with * by all creatures, in this creature's colours and shapes; change them in `Recipes.luau`. Shared foods and combos also play this creature's own twist on top. Then run `lune run BuildCreatureVfx`.
Not done yet: the game does not play them (a separate step), nobody has looked at them in Roblox Studio, and the pictures in `sprites/` need uploading, with their ids in `Sprites.luau`.

**Egg**

| Effect | What the player sees |
|---|---|
| EggAura | frost spikes breathe cold |
| EggWobble | clink: a spike shoots off |
| EggTouch * | a soft ring and a few ice quills answer the hand |
| EggHatch | every spike flies off at once |

**Everyday**

| Effect | What the player sees |
|---|---|
| Idle | its quills chime in the wind |
| Walk * | its own print glows and fades under each step, ice quills jump up |
| Run | needles of frost shoot up behind it |
| Jump * | a ring stays where it left the ground |
| Land * | dust ring and a small bounce of ice quills |
| Happy | it rolls into a snowball and pops open |
| Bored * | it blows out a few ice quills and watches them |
| EatBite * | ice quills chip off at each bite |

**Growing**

| Effect | What the player sees |
|---|---|
| GainXp * | a few ice quills fly into its chest |
| LevelUp * | its sign opens on the floor, ice quills lift it in a pillar of light |
| EvolveBaby | a snowball rolls out, sneezes, has feet |
| EvolveGrown | the quills fan out one by one, a scale of glass notes |
| EvolveApex | a blizzard hides it; when it stops, a crown of prisms stands there |
| ApexAura | prisms turn and throw small rainbows |
| LearnPower * | ice quills fly into its head and light up |
| GainMutation * | it goes dark, then bursts out in its new colours |
| EmpoweredGlow * | a bright outline of light and slow gold sparks that stay on |
| FavouriteFood * | hearts burst out with its ice quills |
| RefuseFood * | a grey puff; the food bounces off |

**Player and base**

| Effect | What the player sees |
|---|---|
| Petted * | hearts float up |
| Placed * | its sign lights up on the floor under it |
| PickedUp * | a short trail of ice quills from the floor |
| GiveMoney * | coins jump out of it |
| Stolen * | a red alarm ring and sweat drops |
| Saved * | a shield flashes, then hearts |
| Sold * | it turns into light and coins |
| Fused * | light is drawn in, a pause, then a huge flash |

**Swallowing a food**

| Effect | What the player sees |
|---|---|
| FoodBreadCrumb * | golden crumbs hop round its head; its quills stand up with a ping |
| FoodTaco * | a glowing taco shell snaps shut round it and rings; its quills stand up with a ping |
| FoodBanana * | it skids, a yellow streak under its feet; its quills stand up with a ping |
| FoodNoodles * | a noodle whirl winds round it; its quills stand up with a ping |
| FoodIceCream * | brain freeze: ice snaps shut on its head and pops off; its quills stand up with a ping |
| FoodHotSauce * | it turns red and fire shoots from its mouth; its quills stand up with a ping |
| FoodSushi * | two clean cuts cross in the air; its quills stand up with a ping |
| FoodPizza * | melted cheese drips and sets into a golden plate; its quills stand up with a ping |
| FoodEnergySoda * | fizz, lightning, and it shakes into a blur; its quills stand up with a ping |
| FoodDragonFruit * | it burps a curl of pink fire; its quills stand up with a ping |
| FoodLuckyTaco * | four-leaf clovers spin round it; its quills stand up with a ping |

**Finding a combo**

| Effect | What the player sees |
|---|---|
| ComboMix * | the foods circle its head and are crushed together; prisms split the light into colours |
| ComboStreetFeast * | a night market lights up, plates land in a ring; prisms split the light into colours |
| ComboSweetSlip * | a frozen banana slide carries it round; prisms split the light into colours |
| ComboSnackBox * | a box of light bursts open full of snacks; prisms split the light into colours |
| ComboSpicyTaco * | a burning taco races round it; prisms split the light into colours |
| ComboFireRoll * | it curls into a black and red wheel of fire; prisms split the light into colours |
| ComboPartyNight * | coloured spots, notes and confetti on the beat; prisms split the light into colours |
| ComboTropicalInferno * | a volcano with palms erupts under it; prisms split the light into colours |

**Own battle powers**

| Effect | What the player sees |
|---|---|
| PowerBasic | a prickly bump, needles stay in |
| PowerFirst ^ | Icicle Toss: a spear of ice flies, sticks, cracks and bursts |
| PowerSecond ^ | Deep Freeze: frost runs to the foe and ice closes round it |
| UltimateCharge | a thousand quills rise and turn toward the foe |
| UltimateStrike | they all let go |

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
| Enter | a snowball rolls in and bursts |
| Windup * | light gathers in its chest: the cue to dodge |
| Charging * | rising rings and sparks while it charges |
| DashIn * | speed lines and a ring behind it |
| DashAway * | a puff and a line of ice quills where it was |
| DodgeStep * | a quick side streak |
| PerfectDodge * | time seems to stop: a bright ring and a clear flash |
| Counter * | it turns the blow round and throws it back as ice quills |
| Hurt * | a hit star and flying bits |
| StrongHit * | a big gold hit star, cracks in the floor, flying ice quills |
| WeakHit * | a small dull puff |
| Blocked * | a shield plate lights where it was hit |
| Clash * | two lights push against each other, sparks everywhere |
| SwapOut * | it turns into light and shoots up |
| SwapIn * | light falls down and it stands in it |
| KnockedOut | it rolls up; snow on top, one quill droops |
| Win | a glass concert, rainbows on all sides |
| Lose * | a small grey rain cloud |

**Status effects**

| Effect | What the player sees |
|---|---|
| StatusBurn * | flames sit on its back, smoke above |
| StatusStun * | ice quills circle its head |
| StatusShield | all quills out: touch it, go on |
| ShieldBreak ^ | the ice shield splits and drops in slabs |
| StatusHeal * | plus signs rise in a ring of light |
| StatusBoost * | arrows climb round it and its core burns |
| Cleanse ^ | a ring of snow puts the flames out |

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
