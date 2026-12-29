# 005 Worldshell: complete creature file

Rare, Earth. A very slow, very kind turtle that carries a home for somebody else, first a pebble's worth, in the end a whole island.
Egg: Mossstone. Baby: Pebbleshell. Grown: Grovekeeper. Apex: Worldshell.
The master design is your island turtle reference (it is not in the project folder, so the looks here come from docs/DESIGN_BOOK.md; if your picture differs, the picture wins).

**Contents:** 1 Skeleton, 2 Stages, 3 Everyday animations, 4 Evolution, 5 Powers, 6 Food, combos and status effects, 7 How to make the images, 8 Normal look, 9 Its 10 mutations at all 4 stages, 10 Build notes, 11 Built VFX. The names of all its pictures, models and clips are in [RESOURCES.md](RESOURCES.md).

## 1. Skeleton
**Creature: `Master_Quadruped`, the same locked 18 bones as 001 and 003. No new bones.**

```
RootBone                 whole body: landings, sinking into the ground, the jump
└ HipBone                weight, sway
  ├ SpineBone            the shell and everything that stands on it
  │ ├ HeadBone           long neck and face: looks out, looks up, pulls in
  │ │ └ JawBone          chew, yawn, roar
  │ ├ LeftFrontLeg  └ LeftFrontFoot
  │ ├ RightFrontLeg └ RightFrontFoot
  │ ├ LeftWing1     └ LeftWing2         not used, it has no wings
  │ └ RightWing1    └ RightWing2        not used
  ├ TailBone                            short tail, later a rocky club
  ├ LeftBackLeg     └ LeftBackFoot
  └ RightBackLeg    └ RightBackFoot
```

**The hill, its signature move:** head and legs go in, RootBone drops until the shell sits on the floor, and there is only a hill with a tree on it. Then two eyes open. It does this when it sleeps, when it is scared, and just before it hits you.
**The Pebbles, its passengers:** tiny round stone people with two dots for eyes live on its shell. One on the Baby, two on the Grown, five on the Apex. They are small separate meshes moved by script (hop, wave, hold on), and they act out what the turtle feels, because it hardly moves its own face. When it is hit, they all duck.
**Tree, waterfall and floating stones:** the tree and plants follow SpineBone. The waterfall is a moving texture or a small beam. The floating stones are separate meshes turned by script.
**Egg: `Master_Egg`:** RootBone (ring of stones, floor) and ShellBone (shell and moss cap). At the hatch the shell is swapped for two halves moved by script, so it can split down the middle.
**Attachments:** GroundAttachment, ChestAttachment (core and aura), MouthAttachment, LeftHandAttachment and RightHandAttachment (front feet). The egg has Ground and Chest only.
**Mutation parts never add bones.** Everything on the shell follows SpineBone, masks and hats HeadBone, shoes the Foot bones, tail pieces TailBone. Floating parts are separate small meshes moved by script.

**How it stays different from 003 Cometclaw, the other turtle:** Cometclaw is low, wide and all claws, and it wants a fight. Worldshell has a long neck, a tall dome of a shell, legs like tree trunks and no claws at all. The show is on its back.

## 2. Stages
| Stage | Model | Levels | Height | Shape | Character | Triangles |
|---|---|---|---|---|---|---|
| 1 Egg, Mossstone | Egg | before hatching | 3 | round grey stone egg, thick moss cap with one snail, ring of stones round the foot | snores | under 1,500 |
| 2 Baby, Pebbleshell | Stage1 | 1-4 | 2.5 | shell like one big round pebble with a single two-leaved sprout, huge sleepy eyes, four stumpy legs, one Pebble riding on it | protects its sprout from everything, also from the sun | under 4,500 |
| 3 Grown, Grovekeeper | Stage2 | 5-8 | 4 | shell of thick stone plates and moss with a round bush and two standing rocks, long strong neck, tail like a stone club | patient, until you step on the grass | under 4,500 |
| 4 Apex, Worldshell | Stage3 | 9-10 | 6 | a whole island on its back: great tree, small waterfall, beach, tiny houses, floating stones round it | very old, very calm; it moves and maps have to be redrawn | up to about 10,000 |

Heights are in studs and are my suggestion.
**Normal colours:** moss green #6FBF4A, sand stone #E3D3A2, spring water #5FD3E8, wet rock #5C6358, blossom pink #FF9FC0.
**Rare rule kept:** a decorated shell and only a few glow spots: the spring-blue core between its front legs and, on the Apex, the water. The wild effects belong to the mutations.

## 3. Everyday animations (30 frames per second)
The slowest creature in the game. The legs move first, the shell follows 4 frames later, the tree 8, the Pebbles last.

| Clip | Frames | Bones that carry it | Baby | Grown | Apex | Effect |
|---|---|---|---|---|---|---|
| Idle | 60 loop | Spine slow up and down, Head, Jaw | looks up at its sprout, very proud, cross-eyed | chews something it began yesterday | eyes closed; the island breathes, the waterfall swings | leaves drift off its shell |
| Walk | 30 loop | one leg at a time, Hip sways | three steps, a rest, looks back to see how far it has come | steady, the bush nods at each step | one step, and everything on the shelf falls down | a glowing print under each step |
| Run | 20 loop | Root low, legs fast, neck straight out | gives all it has, tongue out, about as fast as a walk | rumbles like a landslide | cannot be stopped, the Pebbles hold on flat in the wind | the ground shakes, dust and leaves behind it |
| Happy | 45 loop | Root bounce, Head sways, TailBone wags | tries to jump, its legs stay on the floor, only the shell hops | stamps in a circle, the Pebble dances | lifts its head and sings one deep note | flowers pop out all over its shell |
| Eat | 50 | head down 1-12, Jaw chews 13-38, swallow 39-50 | misses the food twice, eats a bit of floor | grinds from side to side like a mill | lifts it by the tree side for the Pebbles first, eats what they leave | the food's own effect at frame 39 |
| Egg idle | 40 loop | ShellBone slow roll | | | | moss breathes, tiny leaves float up |
| Egg wobble | 24 | ShellBone, RootBone | | | | a low rumble, pebbles hop |
| Egg hatch | 30, `TriggerVFX` at 18 | ShellBone | | | | it splits down the middle and green light comes out |

**Battle clips (24 frames each):**

| Clip | Motion | Marker |
|---|---|---|
| Ability_Free | head goes in 1-6, shell forward like a cannonball 7-11, head out, blinks 12-24 | `TriggerVFX` at 7 |
| Ability_Melee | rears up on its back legs 1-7, falls forward with the whole shell 8-12, slides back 13-24 | at 8 |
| Ability_Ranged | bites into the floor and pulls 1-9, throws the piece with a swing of its long neck 10-14, spits out some sand 15-24 | at 10 |
| Ability_AoE | drops into the hill 1-10, hits the floor 11-15, the wave goes out, eyes open 16-24 | at 11 |

## 4. Evolution
| Change | Animation | Effect |
|---|---|---|
| Egg to Baby (60 frames) | a snore, a longer snore, the snail leaves 1-18; a line runs down the middle 19-29; at 30 the halves fall apart, and there is a pile of rubble; nothing happens; a green sprout comes up out of it 31-45; the rubble gets eyes and yawns 46-60 | stones roll away, green light, one sprout shoots up |
| Baby to Grown (75) | goes into its shell and does not come back 1-20; the pebble shakes and swells 21-29; swap at 30 while fully white; the shell plates rise in turn, front, middle, back, at 38, 46 and 54, a bush puffs out between them; the head comes out on a much longer neck and is surprised by the view 55-75 | leaves whirl round it, stones jump up with every plate |
| Grown to Apex (90) | lies down and becomes a hill 1-20; the ground round it cracks, water runs 21-29; swap at 30; a tree grows to full size in one second 31-60; the whole hill stands up, higher and higher, water falling from its edges 61-90 | the tree, a ring of green on the floor, stones lift into orbit, the first drops fall like rain |

A mutation keeps these moves and swaps in its own material, colours and gain effect.

## 5. Powers
| Power | Stats | Clip | What happens |
|---|---|---|---|
| Bonk (basic) | 30, no cooldown | Ability_Free | a bump with the shell; pebbles and leaves fly, one Pebble falls off and climbs back up |
| Rock Toss (element 1) | 110, 9 s | Ability_Ranged | it tears a boulder out of the floor with its mouth and throws it; grass still grows on top (`Orb_Comet`) |
| Stone Skin (element 2, level 5) | better defence, 13 s | Ability_AoE | slabs of stone fly in and lock on, and the Pebbles close the last gap with a small door (`Aegis_Halo`) |
| Food and combo powers | from the food | Free, Melee, Ranged or AoE | use its colours #6FBF4A and #E3D3A2, or its mutation's |
| Ultimate move | clip only, no power uses it yet | Ability_Ultimate 36f | becomes the hill while pieces of the arena lift off and gather over it 1-12, they press into a ball, a small world, the Pebbles point at the target 13-18, it drops 19-24, a forest stands there, a bird is already singing 25-36 |

Strong against Fire and Electric. Weak to Nature and Magma. Rainstorm helps it, Rainbow Night hurts it.

## 6. Food, combos and status effects
It is Rare, so it eats the ten Common and Rare foods. **Legendary food is locked for it (your decision, 2026-12-29)**, and with it Genesis, Supernova, Eclipse, Nebula, Singularity and the combos Cosmic Diner, Starfall and Big Bang.

**What it does with each food. The effect fires on the swallow, frame 39 of Eat.** The built effect is the shared food effect, and a small tree shoots up on its back; the last column is what grows on that tree and what the body does.

| # | Food | Power | Eating animation | Swallow, body and effect |
|---|---|---|---|---|
| 1 | Bread Crumb | Crumb Toss | one crumb for itself, one for the Pebble, exactly the same size | crumbs hop round its head; the tree grows little loaves |
| 2 | Taco | Shell Up | looks at the taco, sees a relative, hesitates, eats it with its eyes shut | a golden taco shell closes over its own shell: two roofs |
| 3 | Banana | Slip Kick | swallows it with the peel on | all four feet slide apart until it lies flat; the Pebble surfs down its neck |
| 4 | Noodles | Slurp | sucks one noodle for a very long time | the noodle comes out as a hanging bridge between the tree and its tail |
| 5 | Ice Cream | Frost Jab | bites, waits; the cold needs 2 seconds to reach its brain | snow falls on the island only, the Pebble builds a snow Pebble |
| 6 | Hot Sauce | Pepper Burst | drinks it slowly, says nothing, one tear | its shell becomes a volcano for one second, lava instead of the leaves |
| 7 | Sushi | Blade Roll | puts it back in the water, sighs, eats it | two clean cuts trim the bush into the shape of a fish |
| 8 | Pizza | Cheese Wall | wears it as a sun hat first | the cheese flows down the shell plates and hardens like fields of gold |
| 9 | Energy Soda | Sugar Rush | one sip | it runs at normal speed and is amazed; day and night pass over the island in a flash |
| 10 | Dragon Fruit | Dragon Breath | plants half of it, eats the other half | pink fire curls out; the tree grows one tiny pink dragon that flies off |

Lucky Taco (from the pack, no power): the bush turns into four-leaf clover, and the Pebble finds one with five.

**Combo unlock (45 frames): the foods circle its head 1-14, drop on the shell like meteors at 15, sink into the soil while it holds its breath and shakes 16-30, then the harvest shoots out of the ground with the effect 31-45, stones lifting off and circling.**

| Combo | Foods | What it does | Effect |
|---|---|---|---|
| Street Feast | Taco, Noodles | the Pebbles open a food stand on its back and ring a bell | a night market lights up, plates land in a ring |
| Sweet Slip | Banana, Ice Cream | lies on its shell and spins like a curling stone | a frozen banana slide carries it round |
| Snack Box | Bread Crumb, Taco, Banana | its shell opens like a picnic basket | a box of light bursts open full of snacks |
| Spicy Taco | Taco, Hot Sauce | flips the burning taco with its tail | a burning taco races round it |
| Fire Roll | Hot Sauce, Sushi | head and legs in, rolls downhill where there is no hill | a black and red wheel of fire |
| Party Night | Pizza, Energy Soda | nods to the beat, very slowly, always one beat late | coloured spots, notes and confetti on the beat |
| Tropical Inferno | Banana, Dragon Fruit | the Pebbles put up a deck chair | a volcano with palms erupts under it |

**Status effects (animation of the body, then the effect):**

| Status | Body | Effect |
|---|---|---|
| Burn | the Pebbles run for buckets | flames on its back, smoke above |
| Stun | the head hangs, the shell goes on swaying | leaves circle its head |
| Shield | becomes the hill | roots and stones close over it |
| Heal | rain falls on the island only, it opens its mouth | plus signs rise in a ring of light |
| Boost | stands on tiptoe, neck long | arrows climb round it and its core burns |
| Cleanse | shakes like a wet dog, the Pebbles hold on to the tree | a clean ring sweeps out and the flames go out |

## 7. How to make the images
Every prompt is complete: paste one, get one image. Save each picture in `images/` with the name in [RESOURCES.md](RESOURCES.md), for example `005_Stage3_Cosmic.png`.
1. **Normal look first (section 8).** For the Egg, Baby, Grown and Apex attach your island turtle reference as image 1.
2. Fix one thing per message, for example: "Make the tree twice as tall. Keep everything else identical."
3. **Then the mutations (section 9).** Attach your finished normal picture of the same stage as image 1. This keeps it the same creature in all ten.
4. When you love one, paste this in the same chat to get the picture I build from. Its name ends in `_Clean`:

> Show exactly this creature again as a model sheet for a 3D artist: front three-quarter view, relaxed standing pose on all four legs, neck up and head clear of the shell, legs apart, tail visible. Keep every shape, ornament, colour and surface pattern identical, also everything that stands on the shell. Show only the solid creature with empty space around it: no detached pieces, particles, beams, smoke or floor effects. Even neutral studio light, plain mid-grey background.

(For an egg, replace the pose words with "upright on a plain floor".)

## 8. Normal look

**Egg: Mossstone**
> Design a creature egg for a video game, the egg of the island turtle in image 1. Use the colours of image 1, moved toward moss green, warm sand stone and spring blue. The shell is one big round river stone, heavy and smooth, with a few raised swirls like rings in water. A thick cushion of bright moss sits on top like a hat pulled down too far, with tiny white mushrooms, a blossom, and a snail asleep on the edge. Round the foot lies a neat ring of small stones, stacked by somebody very small. A jagged split runs down the middle, and clear spring-blue light shines out of it with drops of water, the brightest point. A small stone person with two dots for eyes has laid a tiny ladder against the shell and is looking into the split with a lantern. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong fresh spring green rim light, deep teal green background.

*Animation and VFX:* The egg snores; the moss lifts and sinks, the snail with it. The little stone person knocks, listens, and gets a deep rumble as an answer that knocks over the ladder and three stones of the ring. It builds them up again.

**Baby: Pebbleshell**
> Redesign the island turtle in image 1 as a baby pet for a video game. Cute and funny. The shell is one huge smooth round pebble, far too heavy for it, tilted to one side like a helmet. On the very top grows one single small sprout with two round leaves. A chubby moss green body with a sand coloured belly, a big soft head with two huge sleepy eyes, freckles like little stones, and four stumpy legs, one of them not touching the ground. It is holding a big leaf over its sprout as an umbrella with its mouth, although the sun is shining, and is very serious about it. A tiny round stone person with two dots for eyes sits next to the sprout with a watering can smaller than a thimble. A spring-blue light glows between its front legs, the brightest point. Eye-level three-quarter view, whole body in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong fresh spring green rim light, deep teal green background.

*Animation and VFX:* The tiny person waters. One drop. The sprout grows one third leaf, plop. The baby looks up, can't see it, turns round to see it, goes on turning, sits down dizzy, and is happy.

**Grown: Grovekeeper**
> Redesign the island turtle in image 1 as the young, stronger form of a pet for a video game. Proud and dangerous. The shell is a high dome of thick, broken-edged stone plates with deep moss between them, a round wild bush full of pink blossom on top, and exactly two tall standing rocks like horns, wound with old rope. A long muscular neck with stone scales, a wide jaw like a digger, moss for a beard, and calm spring-blue eyes under a heavy brow. Four legs like tree trunks with roots for toes; one is stamped into the ground and the floor has jumped up round it in slabs. The tail is a rough boulder. Two tiny round stone people stand behind the plates as if on a castle wall and throw gravel. Water runs from a crack in the shell and lights up the plates from below. The spring-blue core in its chest is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong fresh spring green rim light, deep teal green background.

*Animation and VFX:* It puts its foot down slowly, and the floor goes up in a wave. It waits until the wave has arrived, then nods. The two tiny people give it points: nine and ten.

**Apex: Worldshell**
> Redesign the island turtle in image 1 as the key art of a final boss pet for a video game. Huge, ancient and overwhelming. On its back it carries a whole living island: a gigantic old tree with a crown like a green cloud and blossom falling from it, a steep cliff, a shining spring-blue waterfall that pours over the edge of the shell and turns to mist before it reaches the ground, a white beach, a tiny village of round stone houses with lit windows and a small boat. Large pieces of rock with grass on top float in a slow ring round it. The turtle under it is a mountain: legs like towers with roots hanging from them, stone plates grown over with moss, a long mighty neck with a beard of vines and birds in it. The face is old, wise and kind, two deep blue eyes, each as large as the village. It has just stood up, sea water is streaming off, and a ship is sitting surprised in the grass. Only the water, the eyes and the core glow. The spring in its chest, where the waterfall begins, is the brightest point. Low camera looking up, three-quarter view, whole body and everything on its shell in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong fresh spring green rim light, deep teal green background.

*Animation and VFX:* For a long time it is only an island. A bird lands. Then the horizon moves, the birds go up all at once, two enormous eyes open under the cliff, and the whole island rises, water falling from it on every side.

## 9. Mutations
The creature gets the mutation from its first serving of the food, or from a lucky roll. It keeps the mutation and the power, and the mutation grows with it. Each one has a shared set of moves, colours and a gain moment, and then its own look and its own animation at every stage.

| # | Mutation | Food | Power from that food | Idea |
|---|---|---|---|---|
| 1 | Overgrown | Bread Crumb | Crumb Toss | The jungle won. Somewhere under it there is a turtle, and it has not noticed yet. |
| 2 | Gilded | Taco | Shell Up | The island with the X on the map. Everybody who came for the gold is still here, and they are having a wonderful time. |
| 3 | Toxic | Banana | Slip Kick | Everything that anybody ever threw away floated here in the end. It thinks they are presents. |
| 4 | Ancient | Noodles | Slurp | A golden city sank under the sea in one night. It was not the sea's fault. The turtle had sat down. |
| 5 | Frozen | Ice Cream | Frost Jab | A ski resort that broke off in spring. The guests did not want to go home. |
| 6 | Mecha | Hot Sauce | Pepper Burst | Ten million tiny inhabitants, forty flyovers and one turtle, who is the only one not in a hurry. |
| 7 | Voidtouched | Sushi | Blade Roll | The island that is on no map. Sailors who find it say how friendly everybody was. They say it with somebody else's voice. |
| 8 | Cosmic | Pizza | Cheese Wall | Once, somebody said that the world rides on the back of a turtle. This turtle heard it, and got ideas. |
| 9 | Prismatic | Energy Soda | Sugar Rush | The funfair came for one weekend. It never closes, it has no off switch, and the turtle has not slept since. |
| 10 | Celestial | Dragon Fruit | Dragon Breath | Every lantern that anybody ever let go with a wish came down somewhere. It has kept them all lit. |

### 9.1 Overgrown (Bread Crumb)
**The jungle won. Somewhere under it there is a turtle, and it has not noticed yet.**

**Colours:** jungle green #1E8F3C, hot pink bloom #FF3F8E, poison-frog blue #1FB6FF, glow lime #CBFF3A.

**Everyday moves:** Idle: something large moves in the leaves on its back, and is only a parrot. Walk: vines go ahead and lay a bridge. Run: the jungle runs, and takes the turtle with it. Eat: a flower with teeth is faster; they share.

**Moment it gains the mutation (30 frames):** One vine comes out of its shell and looks round (1-12), ten more, a hundred, until there is only a ball of leaves (13-18), then a tiger's roar, a huge flower opens, and the turtle's face looks out of the middle of it (19-30).

**Its powers:** Rock Toss becomes a giant coconut, thrown by a vine, with a monkey still sitting on it. Crumb Toss and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its round egg outline and the places of its cap on top, the split down its middle and the ring round its foot, and change the rest as described. The shell is wrapped in giant striped leaves folded tight like a parcel and tied with vines as thick as arms, no stone to be seen. The cap is a huge hot pink jungle flower, half open, with lime light and golden pollen boiling out of it, the brightest point. The split down the front is a row of soft green plant teeth, and a toucan has its head in there and is not worried. The ring round the foot is a nest of snakes that are really roots. Bright blue frogs sit on it like jewels. The tiny stone person has a hat, a machete and a map, and is lost. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark jungle green background.

*Animation and VFX:* The plant teeth close, gently; the toucan is wet and offended. The map person walks round the egg, meets its own footprints, and is afraid of them. Hatch: the leaves unroll one after another, longer than possible, and out of the last one falls the baby with a flower on its nose.

**Baby**
> Redesign the baby turtle in image 1. Keep its one big round shell with a single thing growing on top, big head, two huge sleepy eyes, four stumpy legs and its one tiny round stone passenger with dots for eyes, and change the rest as described. Cute and funny. The shell is a big green melon with stripes, and the plant on top is a small round meat-eating flower with one tooth, a tongue and enormous love for the baby. It has just licked the baby's whole face. Leaves stick out of the baby's ears, its skin has leopard spots of moss, and it wears the tail of a monkey, which belongs to a monkey behind it. The tiny stone passenger is hanging out of the flower's mouth, arms folded, waiting for this to be over. Blue frogs sit on its feet like shoes. The lime light glowing in the flower's throat is the brightest point. Eye-level three-quarter view, whole body in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark jungle green background.

*Animation and VFX:* The flower sneezes and the stone passenger flies out; the baby catches it on its nose. The flower wants to play again and opens its mouth. The passenger shakes its head very fast.

**Grown**
> Redesign the young turtle in image 1. Keep its tall domed shell of thick plates, long strong neck, four legs like tree trunks and heavy club tail, and change the rest as described. Proud and dangerous. The shell is a wild green hill of giant leaves, and between them hide exactly two huge striped plant jaws in place of the standing rocks, wide open, dripping lime sap, hungry. The neck is wound in vines like the arms of a boxer. War paint of pink juice under its eyes. Its beard is hanging moss with a sleeping sloth in it. The four legs are tangled roots, and wherever one stands the floor breaks open and ferns come out. The club tail is a bunch of rock-hard coconuts. A vine holds the enemy's lost shoe up in the air. Two tiny stone people swing past on a rope, shouting. The lime core, behind a cage of roots in its chest, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark jungle green background.

*Animation and VFX:* It holds quite still. A leaf trembles. Two eyes, four eyes, six eyes open in the dark between the leaves, all blink one after the other, and the two plant jaws snap together where you were standing.

**Apex**
> Redesign the turtle in image 1 as the key art of a final boss pet. Keep it readable as the same giant long-necked turtle with four pillar legs that carries a whole island on its back with one tall thing in the middle, and change the rest as described. Huge and overwhelming. It carries the last jungle, as high as the clouds. In the middle stands one monstrous flower as big as a stadium, hot pink with lime lightning in its throat, petals like sails, and a warm rain of glowing pollen. Round it rise jungle trees with rope bridges, tree houses with lamps, hanging gardens and three thin waterfalls. Creepers as thick as trains hang over the edge of the shell and move on their own, one has picked up a fishing boat to look at it. Swarms of blue butterflies and red parrots pour out of the trees. The head of the turtle is grown over like an old temple, a crown of orchids, and in the dark under it burn two lime eyes. Panthers of shadow lie on its shoulders. The throat of the great flower is the brightest point. Low camera looking up, three-quarter view, whole body and everything on its shell in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark jungle green background.

*Animation and VFX:* The jungle goes silent, every insect at once, and that is worse. The great flower turns slowly toward the enemy. It breathes in: leaves, birds, dust, everything flies toward it. It breathes out, and the arena is green.


### 9.2 Gilded (Taco)
**The island with the X on the map. Everybody who came for the gold is still here, and they are having a wonderful time.**

**Colours:** pirate gold #FFB81C, sunset red #E2402A, lagoon turquoise #19D3C5, dark ship wood #4A2A18.

**Everyday moves:** Idle: a tiny pirate looks through a telescope, straight at the player. Walk: treasure slides from left to right on its shell and back. Run: sails go up. Eat: a plank comes out and the food has to walk it.

**Moment it gains the mutation (30 frames):** An X burns itself into its shell (1-12), a dozen tiny stone pirates run up and dig, dirt flies (13-18), clonk; golden light bursts out of the hole and pours over everything, pirates included (19-30).

**Its powers:** Rock Toss becomes a cannonball of gold with a rope on it, because they want it back. Shell Up and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its round egg outline and the places of its cap on top, the split down its middle and the ring round its foot, and change the rest as described. The shell is a round treasure chest of dark ship wood in the shape of an egg, banded with thick gold, barnacles on the hinges. The cap is a heap of golden coins with a skull-shaped rock wearing a captain's hat and an arrow in it. The split down the front is the chest's lid, open a hand's width, and a flood of golden light and pearls pushes out, the brightest point. The ring round the foot is an anchor chain with a padlock that is chewing on a key. A turquoise wave with foam is frozen round it. The tiny stone person has an eye patch over both eyes and is digging next to the X. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep crimson black background.

*Animation and VFX:* Coins slide down, always one more. The digger hits something, clonk, jumps for joy: it is its own foot. Hatch: the lid flies open with a cannon shot, a fountain of coins, and the baby comes up in the middle with a crown stuck round its neck.

**Baby**
> Redesign the baby turtle in image 1. Keep its one big round shell with a single thing growing on top, big head, two huge sleepy eyes, four stumpy legs and its one tiny round stone passenger with dots for eyes, and change the rest as described. Cute and funny. The shell is an upside down golden treasure chest, much too large, coins falling out at each breath. The plant on top is a tiny palm tree with golden coconuts, and a pirate flag with a smiling turtle skull on it. The baby has a wooden spoon as a sword in its mouth, a gold tooth, and a curly moustache painted on with a burnt cork. Its fat cheeks are full of coins like a hamster's and it is trying to look innocent; one coin sticks out. The tiny stone passenger wears a hat bigger than itself and points forward, but it is standing the wrong way round. The golden light inside the open chest is the brightest point. Eye-level three-quarter view, whole body in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep crimson black background.

*Animation and VFX:* A coin drops, ding. Everyone looks at it. The baby puts one foot on it, whistles, and all the other coins fall out of its cheeks at once.

**Grown**
> Redesign the young turtle in image 1. Keep its tall domed shell of thick plates, long strong neck, four legs like tree trunks and heavy club tail, and change the rest as described. Proud and dangerous. The shell is the broken front half of a golden galleon, nailed over with shields and gold plates, and the two standing rocks are its two masts with torn red sails. Six small golden cannons look out from under the plates and smoke. The neck is tattooed in gold with a kraken that is winning. A golden hook has been hung on one tusk of its jaw, one eye is a ruby. The four legs wear mooring chains like bracelets, and the club tail is a huge anchor, red hot from being dragged. Two tiny pirates fight a duel on its head with toothpicks. Turquoise water splashes up at each step where there is no water. The golden heart in its chest, behind a ship's wheel, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep crimson black background.

*Animation and VFX:* All six cannons fire, one after another, and it does not even blink. With the last one, a tiny pirate flies out, over the arena, very happy, with a parachute made of a sail.

**Apex**
> Redesign the turtle in image 1 as the key art of a final boss pet. Keep it readable as the same giant long-necked turtle with four pillar legs that carries a whole island on its back with one tall thing in the middle, and change the rest as described. Huge and overwhelming. It is the lost treasure island itself, and it has come to collect. In the middle rises a mountain of gold: crowns, cups, whole statues, coins in rivers running down like lava, and on its top a gigantic ruby in the shape of a skull with the sunset burning in it, the brightest point. Shipwrecks from every century are stuck in its sides, all their lamps lit, connected by plank streets, with tiny stone pirates cheering, dancing and firing cannons. Golden waterfalls pour from the edge of the shell into a turquoise sea. The turtle's head is an old captain: beard of golden chains and seaweed, a scar, one eye covered by a golden door. A kraken made of molten gold lifts its arms behind the mountain as a crown. Red sunset sky inside the smoke. Low camera looking up, three-quarter view, whole body and everything on its shell in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep crimson black background.

*Animation and VFX:* A shanty, very quiet, from a hundred tiny throats. The golden door over its eye opens: darkness, something shines. The song stops. FIRE. Every ship shoots at once, and it rains coins for a long time afterwards.


### 9.3 Toxic (Banana)
**Everything that anybody ever threw away floated here in the end. It thinks they are presents.**

**Colours:** trash-bag black #1B1E24, toxic lime #B6FF2E, rubber-duck yellow #FFD91A, sewage violet #8E44E0.

**Everyday moves:** Idle: a seagull lands on it, coughs, falls over, gets up with three eyes. Walk: squelch, crunch, squeak: it has stepped on a rubber duck. Run: tyres roll out from under it. Eat: eats the packaging, saves the food for later.

**Moment it gains the mutation (30 frames):** A small paper cup falls on its shell, it is touched (1-12), then a tyre, a fridge, a whole lorry load, until only a mountain is there (13-18), something at the bottom begins to glow and bubble, and the mountain gets up and smells (19-30).

**Its powers:** Rock Toss becomes a pressed cube of rubbish that bursts and leaves a violet cloud and one rubber duck. Slip Kick and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its round egg outline and the places of its cap on top, the split down its middle and the ring round its foot, and change the rest as described. The shell is a black rubbish bag stuffed to bursting in the shape of an egg, shiny, with corners of things pressing out from inside: a fork, a boot, a telephone, a small hand. The cap is an old bathtub upside down with lime slime running out from under it and a mushroom with an eye. The bag has torn down the front, and thick lime light, bubbles and yellow rubber ducks push out of the tear, the brightest point. The ring round the foot is a car tyre in a violet puddle that has a skin on it. A three-eyed seagull stands on top and guards it. The tiny stone person wears a gas mask and is holding up a sign with a bad mark: a sad face. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* The bag swells and shrinks as if it was breathing; at each breath one duck squeaks. The seagull squeaks back, in love. Hatch: the bag gets very round, everybody leaves, it bursts, and the baby sits there wearing a lampshade, thrilled with everything.

**Baby**
> Redesign the baby turtle in image 1. Keep its one big round shell with a single thing growing on top, big head, two huge sleepy eyes, four stumpy legs and its one tiny round stone passenger with dots for eyes, and change the rest as described. Cute and funny. The shell is a dented metal dustbin with the lid on its head as a hat, and lime goo bubbling over the rim. The plant on top is a toothbrush that has sprouted two leaves; the baby is just as proud of it. It is wearing one yellow rubber glove as a sock and a cut-up can as a bracelet. Its skin is a sick lime green with violet spots, its smile is huge, and its breath is visible. It is holding out a fish skeleton to us as a gift, with a bow on it. The tiny stone passenger lies on the lid, its legs up, a flower on its chest: the smell. The lime glow in the bin is the brightest point. Eye-level three-quarter view, whole body in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* It sniffs its own armpit, nods, good. A fly comes, loops, drops. The baby covers it with a small leaf, waits, and the fly gets up with a second pair of wings and a tiny cape.

**Grown**
> Redesign the young turtle in image 1. Keep its tall domed shell of thick plates, long strong neck, four legs like tree trunks and heavy club tail, and change the rest as described. Proud and dangerous. The shell is pressed scrap: car doors, washing machines, street signs, held together by hardened lime slime. The two standing rocks are two crooked chimneys made of oil drums, blowing violet smoke in the shape of skulls that look rather sorry. A shopping trolley is stuck round its neck like a collar, with spikes. One eye is swollen and lime, the other wears a cracked swimming goggle. The jaw drips and the drips drill holes. The four legs stand in old barrels as boots. The club tail is a ball of chewing gum, nails and one garden gnome who is still smiling. Three-eyed seagulls dive round it as an air force. The boiling lime core, behind the round window of a washing machine in its chest, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* The washing machine in its chest starts to spin, faster, the whole turtle shakes and walks sideways, ping, the door opens, and a lime wave with a hundred socks in it hits everything.

**Apex**
> Redesign the turtle in image 1 as the key art of a final boss pet. Keep it readable as the same giant long-necked turtle with four pillar legs that carries a whole island on its back with one tall thing in the middle, and change the rest as described. Huge and overwhelming. It is the great rubbish island, with its own weather. In the middle stands a mountain of everything: broken cranes, a leaning ferris wheel, buses, a plane's tail, all sunk in shining lime slime that runs down in slow glaciers and drips over the edge of the shell with violet steam. At the top of the mountain a colossal yellow rubber duck, half melted, grins with real teeth, one lime eye shining like a lighthouse and sweeping the dark, the brightest point. The turtle under it is black and swollen, warts like domes that burst and heal, four eyes of different sizes, and a big, good-natured, terrible smile full of car bumpers. A storm of three-eyed gulls circles. Tiny stone people in yellow rubber suits run a small, very busy recycling station and are clearly losing. Low camera looking up, three-quarter view, whole body and everything on its shell in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* The duck squeaks. Once. The ground bubbles. The duck's head turns, much further than a duck's head should, and the squeak becomes a foghorn, and from under the turtle rises a wave of slime as high as a house, with the tiny people surfing on it.


### 9.4 Ancient (Noodles)
**A golden city sank under the sea in one night. It was not the sea's fault. The turtle had sat down.**

**Colours:** white marble #EDE6D6, old bronze green #3F8F7A, deep sea #0E3F5C, glowing aqua #3FF0DC.

**Everyday moves:** Idle: water runs out of the little temple doors for ever. Walk: columns rock and do not fall, they are used to it. Run: a wave comes from nowhere and carries it. Eat: the food goes to the temple steps; a small bell; it is gone.

**Moment it gains the mutation (30 frames):** Water rises out of the floor and closes over it (1-12), it is quiet and blue, a bell rings below, small lights go on one by one (13-18), then a marble city breaks through the surface with the turtle under it, streaming (19-30).

**Its powers:** Rock Toss becomes the head of a marble statue, and it looks surprised on the way. Slurp and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its round egg outline and the places of its cap on top, the split down its middle and the ring round its foot, and change the rest as described. The shell is a white marble dome like a small temple, with a frieze of dancing sea-people all round it, cracked and grown over with barnacles and red coral. The cap is a bronze fish-tailed helmet gone green, water running from it. The split down the front is a pair of tall bronze doors standing open a little, with rippling aqua light behind them, the brightest point, and an octopus arm that is politely closing one. The ring round the foot is a circle of broken columns with seaweed. Small silver fish swim round it through the air as if there was still water. The tiny stone person wears a bed sheet and a laurel wreath and is giving a speech to a crab. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark blue brown background.

*Animation and VFX:* The dancers in the frieze move one step on, and pretend they did not. The crab claps. Hatch: a deep gong, all the water runs upward, the doors burst open, and the baby is washed out on its back, spinning, with a starfish on its face.

**Baby**
> Redesign the baby turtle in image 1. Keep its one big round shell with a single thing growing on top, big head, two huge sleepy eyes, four stumpy legs and its one tiny round stone passenger with dots for eyes, and change the rest as described. Cute and funny. The shell is an upside down marble temple roof, and it is carrying it by the columns like a tent that has collapsed. The plant on top is a small red coral tree in a broken vase. Its skin is sea green with marble spots, and it wears a bronze soldier's helmet with a brush, back to front, so that it sees nothing. Its short legs are in sandals with little fins. It holds a scroll in its mouth, upside down, and it is a menu. The tiny stone passenger is posing as a famous statue without arms, because its arms are behind its back. A fish is swimming through its ear. The aqua light under the roof is the brightest point. Eye-level three-quarter view, whole body in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark blue brown background.

*Animation and VFX:* It turns the helmet, sees the world, is delighted, nods, and the helmet falls down again. It walks into a column. The column falls against the next one, and the next one, out of the picture, for a long time.

**Grown**
> Redesign the young turtle in image 1. Keep its tall domed shell of thick plates, long strong neck, four legs like tree trunks and heavy club tail, and change the rest as described. Proud and dangerous. The shell is a round marble arena, half broken, seats and arches still on it, and the two standing rocks are two giant bronze statues, a man and a woman with fish tails, holding up tridents, green with age, their eyes just opening in aqua. Heavy bronze scales hang down its neck, bent by old battles. Red coral grows out of its brow like a crown it did not ask for. The four legs are fluted columns that have learned to bend. The tail club is a stone lion's head with an open mouth. Sea water pours from the arches at each move and fish jump in it. Two tiny stone people sit in the front row and hold their thumbs down. The aqua fire in its chest, in a cracked bronze bowl, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark blue brown background.

*Animation and VFX:* The two bronze statues bend down, stiffly, cross their tridents in front of it, clang. The tiny people think about it for a long time. Thumbs up. Then the whole arena charges.

**Apex**
> Redesign the turtle in image 1 as the key art of a final boss pet. Keep it readable as the same giant long-necked turtle with four pillar legs that carries a whole island on its back with one tall thing in the middle, and change the rest as described. Huge and overwhelming. It is the drowned city, and it has come up to breathe. White marble palaces, domes and stairs climb up its back round one gigantic temple with columns like a forest, half in ruins, all of it streaming with sea water, grown over with red coral as large as trees. In the open temple stands a colossal bronze queen of the sea with green skin, one hand lifted, a ball of living aqua light floating over it and lighting the whole city from inside, the brightest point. Whales and shoals of silver fish swim slowly through the air between the towers. The turtle under it is ancient beyond counting: marble plates, barnacles like villages, a beard of kelp and anchors, eyes like deep water with something moving in it. Pieces of a broken aqueduct float round it in a ring, still carrying water. Waves break against its legs. Low camera looking up, three-quarter view, whole body and everything on its shell in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark blue brown background.

*Animation and VFX:* All bells of the city ring under water. The bronze queen turns her head, bronze screams. She closes her hand. The light goes out, and in the dark the water comes back: the whole sea, from all sides, and she opens it again.


### 9.5 Frozen (Ice Cream)
**A ski resort that broke off in spring. The guests did not want to go home.**

**Colours:** glacier blue #2A8DF0, powder white #F8FCFF, ski red #F2303C, fairy-light amber #FFC24A.

**Everyday moves:** Idle: a tiny ski lift runs up and down its shell. Walk: small avalanches, small cheers. Run: it lies down and is a sledge. Eat: dips it in snow first, like sugar.

**Moment it gains the mutation (30 frames):** One snowflake lands on its nose, it squints at it (1-12), it blows, and a mountain of snow slides off a roof that was not there and buries it (13-18), then a small red flag comes up out of the snow, a horn, and it bursts out with skis on (19-30).

**Its powers:** Rock Toss becomes a snowball that gets bigger all the way to the target and has a snowman's face when it arrives. Frost Jab and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its round egg outline and the places of its cap on top, the split down its middle and the ring round its foot, and change the rest as described. The shell is a round mountain of blue ice and deep powder snow in the shape of an egg, with a real ski run down one side, tracks and all. The cap is a wooden cabin with icicles, a smoking chimney and warm amber windows. The split down the front is a blue glacier crack with cold light glowing deep inside it, the brightest point; one paw print goes in. The ring round the foot is a red and white safety fence with one hole, exactly in the shape of a tiny stone person with arms and legs out. That tiny stone person is head first in the snow a little further down, only two skis stand out. Strings of little amber lamps hang all round. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* The skis kick, plop, out it comes, looks at the hill, climbs up again. A small dog brings it a very small cup of cocoa. Hatch: the horn blows, everybody runs, the whole snow slides off in one piece, and there sits the baby, holding the cabin like a hat.

**Baby**
> Redesign the baby turtle in image 1. Keep its one big round shell with a single thing growing on top, big head, two huge sleepy eyes, four stumpy legs and its one tiny round stone passenger with dots for eyes, and change the rest as described. Cute and funny. The shell is a big round snow boulder with a small red sledge tied on it with a bow. The plant on top is a tiny fir tree with one amber lamp, and the baby is holding a hot water bottle against it with its tail. It wears a knitted hat with ear flaps, four odd mittens and ski goggles, fogged. Its nose is red and a long drop has frozen on it like a glass sword. It is trying to catch a snowflake with its tongue, and the tongue has frozen into a perfect curl. The tiny stone passenger is wrapped up in so many scarves that it is a ball with two dots. The warm amber lamp on the little tree is the brightest point. Eye-level three-quarter view, whole body in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* The curl melts, the tongue rolls back in like a blind, snap, and pulls the snowflake with it. It worked. It is so happy that it forgets it is standing on a slope.

**Grown**
> Redesign the young turtle in image 1. Keep its tall domed shell of thick plates, long strong neck, four legs like tree trunks and heavy club tail, and change the rest as described. Proud and dangerous. The shell is steep blue glacier plates, sharp as broken glass, deep snow between them. The two standing rocks are two ice towers with a red cable car hanging on a rope between them, full of tiny stone people pressing their faces to the glass. Long icicles hang from its jaw like a sabre-tooth's. A thick white fur collar, scarred frost armour on the neck, breath like a steam train. The four legs wear giant snowshoes with ice spikes, each one breaks the floor into blue star cracks. The club tail is a frozen wave with a red ski stuck in it. A line of red flags on its side marks where not to fall. The core of old blue ice in its chest, an amber lamp swinging in front of it, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* It breathes in and all the flags lean toward it. It holds up one foot: quiet. In the quiet you hear a small crack, high up. It smiles, and steps politely to one side for the avalanche.

**Apex**
> Redesign the turtle in image 1 as the key art of a final boss pet. Keep it readable as the same giant long-necked turtle with four pillar legs that carries a whole island on its back with one tall thing in the middle, and change the rest as described. Huge and overwhelming. It is a whole winter mountain range that goes for walks. In the middle stands one gigantic glacier peak like a blue sword, a snow storm turning round its tip, and frozen inside it, huge and dark, a sleeping dragon of ice with one amber eye that has just opened, the brightest point. Ski runs wind down it with hundreds of tiny red and amber lights, a village with church and ice rink, cable cars, a frozen waterfall over the edge of the shell as tall as a tower. The turtle is a glacier with a face: blue-black skin, a mane of icicles, snow lying in the folds of its neck, small bears living on its shoulder. Icebergs float round it in the air in a ring. Northern lights in green and rose hang over the peak like a flag. Each breath is a blizzard. Low camera looking up, three-quarter view, whole body and everything on its shell in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* All the little lights go out, one street after another. Something taps on the ice from inside. The storm at the peak stops in the air, every flake. Then the whole mountain throws off its snow at once, and it comes down on all sides like a white sea, with one tiny skier in front, faster, faster, made it.


### 9.6 Mecha (Hot Sauce)
**Ten million tiny inhabitants, forty flyovers and one turtle, who is the only one not in a hurry.**

**Colours:** night steel #141C2B, neon cyan #18E0FF, taxi yellow #FFCB1F, hot sign pink #FF3D8B.

**Everyday moves:** Idle: rush hour on its shell; everybody hoots. Walk: traffic lights turn red, it walks, they turn green. Run: it changes to the fast lane. Eat: a drone delivers the food, rings, and waits for five stars.

**Moment it gains the mutation (30 frames):** A tiny digger drives up its leg and digs a hole (1-12), cranes, scaffolding, a sign: opening soon; everything behind a fence, drilling (13-18), the fence falls over, a red ribbon is cut, and a city is standing there with all its lights on (19-30).

**Its powers:** Rock Toss becomes a yellow taxi. The driver gets out first. Pepper Burst and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its round egg outline and the places of its cap on top, the split down its middle and the ring round its foot, and change the rest as described. The shell is a round tower block in the shape of an egg, hundreds of small lit windows in cyan and yellow, with little balconies, washing and satellite dishes. The cap is a helicopter pad with a blinking pink light and a crane bending over it. The split down the front is a glass lift shaft with a lift full of light going up in it, the brightest point; its door shows floor 99 and a small sleeping face. The ring round the foot is a motorway roundabout with a traffic jam of tiny cars that has clearly been there for days; somebody is having a barbecue. Neon signs shaped like noodles, a fish and a turtle. The tiny stone person is a policeman and everything has stopped following it. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong neon cyan with small pink accents rim light, dark steel blue background.

*Animation and VFX:* The lift goes ping, wrong floor. In all the windows the light goes out, except one, someone is dancing. Hatch: a fire alarm, the whole tower unfolds like a flower of balconies, and the baby steps out of the lift with a briefcase and goes back in, wrong floor.

**Baby**
> Redesign the baby turtle in image 1. Keep its one big round shell with a single thing growing on top, big head, two huge sleepy eyes, four stumpy legs and its one tiny round stone passenger with dots for eyes, and change the rest as described. Cute and funny. The shell is a big round vending machine with neon light and one crisp packet stuck, and the baby has been looking at it for a long time. The plant on top is a small street lamp with two solar leaves. Two headphones as big as its head, a hoodie, blue screen light on its face. It has traffic cones on two of its feet as shoes, and rollers on the other two, and its legs are going slowly in different directions. The tiny stone passenger sits in a yellow taxi the size of a biscuit on its head, hooting at the sprout. A little delivery drone has fallen asleep on its back with a pizza. The cyan light of the machine in its belly is the brightest point. Eye-level three-quarter view, whole body in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong neon cyan with small pink accents rim light, dark steel blue background.

*Animation and VFX:* It hits the machine with its bottom, gently. Harder. All packets fall out except that one. The street lamp goes out for a moment out of pity.

**Grown**
> Redesign the young turtle in image 1. Keep its tall domed shell of thick plates, long strong neck, four legs like tree trunks and heavy club tail, and change the rest as described. Proud and dangerous. The shell is a round armoured power station of night steel, cooling fins opening and shutting, cyan light in every seam. The two standing rocks are two skyscrapers that have slid open from top to bottom, with a stack of rocket launchers where the offices were, and in one of them a tiny stone person still working at a desk. A sign in pink neon on its side shows a turtle knocking down a truck, again and again. The long neck is a crane of steel rings with a jaw like an excavator. A visor of broken traffic lights: at the moment they are all red. The four legs are motorway pillars with crash barriers, yellow stripes and one parking ticket. The club tail is a wrecking ball. Tiny police cars escort it. The reactor in its chest, behind a big round fan, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong neon cyan with small pink accents rim light, dark steel blue background.

*Animation and VFX:* The traffic lights in its visor go: red, red, yellow. It scratches with one foot. A tiny barrier goes up. Green.

**Apex**
> Redesign the turtle in image 1 as the key art of a final boss pet. Keep it readable as the same giant long-necked turtle with four pillar legs that carries a whole island on its back with one tall thing in the middle, and change the rest as described. Huge and overwhelming. It is a megacity with legs. Skyscrapers of night steel and glass climb up its back like a mountain range, thousands of windows, flyovers winding between them in five layers with rivers of yellow and red car lights, giant pink and cyan signs, trains running in glass tubes, and in the middle one gigantic needle tower that splits the clouds, a ring of cyan plasma turning round its tip like a halo and lighting the whole storm above it, the brightest point. Airships and drones fly in and out. Instead of a waterfall, a waterfall of light and data pours over the edge of the shell. The turtle is a titan of steel bridges and hydraulic pillars, its jaw a harbour gate, its two eyes stadiums with the floodlights on. Whole city blocks float round it in a ring on blue engines. Tiny stone people crowd the roofs, holding up lighters. Low camera looking up, three-quarter view, whole body and everything on its shell in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong neon cyan with small pink accents rim light, dark steel blue background.

*Animation and VFX:* Power cut. The city goes black, block after block, until there is only one window. A tiny hand comes out and plugs in a plug. Everything comes back at once, and all of it, every lamp, every sign, runs up the tower into one beam.


### 9.7 Voidtouched (Sushi)
**The island that is on no map. Sailors who find it say how friendly everybody was. They say it with somebody else's voice.**

**Colours:** drowned black #070A12, fog grey #6F7C8C, lamp magenta #FF2E88, deep-water violet #2B1B5E.

**Everyday moves:** Idle: a light goes round on its back, round, round, and there is no lighthouse. Walk: it does not get nearer, the shore does. Run: fog; it is on the other side. Eat: a small boat rows out of the fog, takes the food, rows back, nobody is in it.

**Moment it gains the mutation (30 frames):** Fog comes and it is only a dark shape (1-12), a foghorn from below, the shape is now much, much larger and has the wrong number of legs (13-18), the fog clears, and it is standing there again as always, with one window lit that it did not have before (19-30).

**Its powers:** Rock Toss becomes a rusty anchor that falls from above, as if we were on the bottom of the sea. Blade Roll and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its round egg outline and the places of its cap on top, the split down its middle and the ring round its foot, and change the rest as described. The shell is a black sea rock, wet, bent into an egg, with rows of tiny crooked houses stuck to it like limpets, all windows dark. The cap is a small lighthouse, leaning, its beam magenta and solid like a finger, the brightest point; it is pointing at us. The split down the front is a sea cave full of long thin teeth that could be rocks, with wet steps going down. The ring round the foot is a ring of fog with small rowing boats in it, all empty, all tied up neatly. The tiny stone person is standing at the shore and waving. A thin line is tied round its middle like a puppet's string, and the line goes down into the cave. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The light goes round. Each time it passes, one more tiny person stands on the shore and waves. Six. Seven. Then the light stops on us. Hatch: the light goes out. Dripping. It goes on again: the egg is empty, all the boats are gone, the baby sits behind us.

**Baby**
> Redesign the baby turtle in image 1. Keep its one big round shell with a single thing growing on top, big head, two huge sleepy eyes, four stumpy legs and its one tiny round stone passenger with dots for eyes, and change the rest as described. Cute and funny. The shell is an old black diving helmet, round and rusty, with a window, and somebody inside is writing on the glass with a finger: HI. The plant on top is a small glowing lure on a stalk, magenta, swinging, the brightest point, and the baby stares at it, hypnotised, mouth open, going for it. Its eyes are huge, black and wet with two tiny magenta rings. Its smile has a few teeth too many, very small and neat. It wears a yellow raincoat with a hole for each leg, and there are six holes. The tiny stone passenger sits in a paper boat on its shell and fishes, and has caught the baby's shadow, which is wriggling. Eye-level three-quarter view, whole body in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* It snaps at the light, misses, snaps, gets it, swallows. Dark. Its belly lights up magenta, and you can see everybody it has ever invited, waving. It hiccups, and the light is back on its stalk.

**Grown**
> Redesign the young turtle in image 1. Keep its tall domed shell of thick plates, long strong neck, four legs like tree trunks and heavy club tail, and change the rest as described. Proud and dangerous. The shell is the hull of a sunken black ship, upside down, wet, its ribs opening and closing slowly like something that breathes. The two standing rocks are two crooked lighthouses, and their lamps are eyes, magenta, with slit pupils, that move separately. The neck is far too long and comes out of the fog in a curve. The head is a turtle's skull of fog-grey bone worn like a mask by something with a much bigger smile behind it. Rusty hooks, bells and old name plates of ships hang on it and ring. The four legs stand on their own reflections, and the reflections have claws. The club tail is a bunch of drowned bells. Two tiny stone people row across its back in the hull, not looking up. The magenta glow deep between the ribs is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Both lamps go out. A bell on the left. A bell on the right. Something drips on our shoulder. Both lamps light up again right in front of us, very close, and blink.

**Apex**
> Redesign the turtle in image 1 as the key art of a final boss pet. Keep it readable as the same giant long-necked turtle with four pillar legs that carries a whole island on its back with one tall thing in the middle, and change the rest as described. Huge and overwhelming. It is the island, and it has been hungry since the first ship. From below it looks like a dark island in fog: black cliffs, dead trees, a town of crooked houses with one magenta window lit in each, a church with a drowned bell. In the middle stands a gigantic lighthouse, bent like a question mark, its burning magenta lamp turning over a sea of fog, the brightest point. But we are low enough to see what is under it: the island is only the lure. Below the edge of the shell, in the dark water of the air, opens a mouth as wide as the horizon, rows of teeth like masts, and the kind turtle head on its long neck is held out in front like a glove puppet, its smile a little stiff. Long pale arms hold up the four pillars of its legs. Empty ships circle it in a ring, all sails set. Tiny stone people stand at the shore in a row and wave, all exactly together. Low camera looking up, three-quarter view, whole body and everything on its shell in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The light goes round, slowly. In its beam: the island. The island, nearer. The island and the mouth. Then only the beam, from inside, between the teeth, going out like through a closing door. Click. The turtle stands alone in the arena, friendly, and has one more window lit.


### 9.8 Cosmic (Pizza)
**Once, somebody said that the world rides on the back of a turtle. This turtle heard it, and got ideas.**

**Colours:** space blue #0A1244, earth green #43D67B, atmosphere cyan #6FE6FF, rocket orange #FF7B2E.

**Everyday moves:** Idle: day on the left side of its shell, night on the right, slowly changing. Walk: it steps on stars like stepping stones. Run: it is a shooting star with a very calm face. Eat: the food becomes a new moon for a while, then it is eaten in phases.

**Moment it gains the mutation (30 frames):** A tiny rocket starts from its shell (1-12), the camera goes with it, up, the turtle gets small, and the whole arena is seen to lie on the back of a much larger turtle (13-18), who looks up, and we fall back down into its eye (19-30).

**Its powers:** Rock Toss becomes a small moon with a flag on it; the flag goes first. Cheese Wall and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its round egg outline and the places of its cap on top, the split down its middle and the ring round its foot, and change the rest as described. The shell is a round little planet with real blue oceans, green continents, white clouds turning and tiny cities shining on the night side. The cap is its north pole, with a rocket standing on it, smoke coming out, countdown running. The split down the middle is the planet itself coming open, layers like a cake, brown, red, orange, and in the middle a small white-hot core, the brightest point, with a hatched blue eye in front of it. The ring round the foot is a real planet ring of ice, stones and one lost sandwich. Satellites the size of peas fly round it and photograph everything. The tiny stone person is sitting on the moon with its feet hanging down, eating an apple. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong atmosphere cyan and orange rim light, black navy background.

*Animation and VFX:* The countdown: three, two, one. Nothing. The stone person throws the apple at it. The rocket starts. Hatch: the crack runs once round the equator, the two halves turn like a lid, and the baby comes up out of the core with an ocean on its head, fish included.

**Baby**
> Redesign the baby turtle in image 1. Keep its one big round shell with a single thing growing on top, big head, two huge sleepy eyes, four stumpy legs and its one tiny round stone passenger with dots for eyes, and change the rest as described. Cute and funny. The shell is a globe from a school, on its stand, with the stand still on. The plant on top is a small flag on a green hill with one sheep, standing completely sideways. The baby wears a paper rocket on its head with a rubber band and a towel as a cape, legs stretched out, flying: it is lying on its belly on a skateboard. Galaxies turn in its huge eyes. Its cheeks have small craters, and a little ring of stardust hangs from one ear. The tiny stone passenger floats behind it on a line in a jam jar as a space helmet, asleep. The glowing blue air round the globe is the brightest point. Eye-level three-quarter view, whole body in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong atmosphere cyan and orange rim light, black navy background.

*Animation and VFX:* The skateboard rolls half a metre and bumps into something. It makes a small step, puts a flag in the player's shoe, and salutes. The sheep falls off, and falls round.

**Grown**
> Redesign the young turtle in image 1. Keep its tall domed shell of thick plates, long strong neck, four legs like tree trunks and heavy club tail, and change the rest as described. Proud and dangerous. The shell is the broken crust of a planet, plates of land with forests and ice drifting on glowing orange magma, clouds and small storms hanging above them. The two standing rocks are two launch towers with rockets, engines already burning. The long neck is deep space, stars and slow nebulas under armour of meteor iron. A small sun stands behind its head like a halo and there is morning on its nose. It wears a belt of asteroids, and chews one. The four legs end in craters: round each foot gravity bends the floor like a cloth. The club tail is a comet, still burning. Two tiny astronauts are hanging on to the tail, their mouths wide open, no sound. The white-hot planet core in its chest is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong atmosphere cyan and orange rim light, black navy background.

*Animation and VFX:* It stamps, and everything that is not tied down goes up slowly: stones, dust, the opponent. It waits, chewing. It lifts its foot, and everything comes down at the same time.

**Apex**
> Redesign the turtle in image 1 as the key art of a final boss pet. Keep it readable as the same giant long-necked turtle with four pillar legs that carries a whole island on its back with one tall thing in the middle, and change the rest as described. Huge and overwhelming. Space, and in it a turtle as large as belief. On its shell lies the whole flat world, with oceans, mountains, deserts and cloud swirls, half in daylight, half in night with golden nets of cities, and all round the edge the seas pour down in one endless shining waterfall into the stars. In the middle a mountain goes up through the air into black space, and on its tip burns a small sun like a lamp, the brightest point, that lights one side of everything. Moons and planets swing round it in wide rings, one of them brushed with green, one with seasons. The turtle itself is made of night: constellations in its skin like old scars, nebulas for a beard, eyes like two slow galaxies. It walks on nothing, and each step leaves a ring of light in space like a stone in water. Rockets small as sparks fly past its smile. Low camera looking up, three-quarter view, whole body and everything on its shell in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong atmosphere cyan and orange rim light, black navy background.

*Animation and VFX:* It closes its eyes and there are no stars. Only the little sun on the mountain. It opens one eye: a galaxy turns there, and behind it, far away, the outline of another, much larger turtle. It winks. The big one winks back, and the sky falls.


### 9.9 Prismatic (Energy Soda)
**The funfair came for one weekend. It never closes, it has no off switch, and the turtle has not slept since.**

**Colours:** candy white #FFF7FF, then red #FF2D45, orange #FF8A1C, yellow #FFE22E, green #25E070, blue #2A8CFF, violet #A03BFF.

**Everyday moves:** Idle: the lamps on its shell run round, one colour after another. Walk: a barrel organ plays, a little faster than it walks. Run: roller coaster: up, up, up, stop, down. Eat: wins the food first, at the third try, three rings on a bottle.

**Moment it gains the mutation (30 frames):** All round it small coloured lamps go on, one, two, twenty (1-12), a red and white tent falls over it and shakes, drums (13-18), the tent opens like a flower, and there is a glass funfair on its back in full swing, and the turtle has a candyfloss beard (19-30).

**Its powers:** Rock Toss becomes a bumper car made of glass. It bounces off three walls first, on purpose. Sugar Rush and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its round egg outline and the places of its cap on top, the split down its middle and the ring round its foot, and change the rest as described. The shell is a big round glass Easter egg cut in six coloured stripes like a circus tent, hundreds of small lamps running along each edge. The cap is a glass carousel with tiny crystal horses, turning. The split down the front is a red velvet curtain made of glass beads, open a little, with blinding white light and rainbow rays shooting out, the brightest point. The ring round the foot is a toy railway with a little steam train that puffs a different colour at each station. Sugar pearls and glass marbles lie everywhere. The tiny stone person is a circus director with a top hat and a hoop, and it is trying to persuade a snail to jump. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The snail thinks about it. The lamps run round, faster, the train goes tuuut in six notes. The snail jumps; nobody saw it. Hatch: a drum roll, the carousel takes off like a flying saucer, the stripes fall outward, and the baby stands on a ball in the light and rolls out of the picture.

**Baby**
> Redesign the baby turtle in image 1. Keep its one big round shell with a single thing growing on top, big head, two huge sleepy eyes, four stumpy legs and its one tiny round stone passenger with dots for eyes, and change the rest as described. Cute and funny. The shell is a gigantic round lollipop spiral in six colours, sticky, with things stuck to it: a ticket, a balloon, another turtle's hat. The plant on top is a paper windmill that spins when the baby breathes. It has been to the face painting stand and is now a tiger, a butterfly and a pirate at once. In its mouth is a candyfloss bigger than it is, and behind it only two overexcited eyes can be seen, one pupil small, one huge: sugar. Its four legs are all doing something else. A goldfish in a bag hangs from its tail. The tiny stone passenger has eaten too much and is a beautiful violet. The white light in the middle of the lollipop is the brightest point. Eye-level three-quarter view, whole body in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* It vibrates. It vibrates so much that it slowly travels sideways. The windmill lifts it off the ground, one second, two, it laughs, a hiccup, a rainbow, and it falls asleep in the air.

**Grown**
> Redesign the young turtle in image 1. Keep its tall domed shell of thick plates, long strong neck, four legs like tree trunks and heavy club tail, and change the rest as described. Proud and dangerous. The shell is a roller coaster of clear glass that loops through itself, lit from inside in running colours, a train of crystal cars screaming round it with tiny stone people, arms up, one hat left behind in the air. The two standing rocks are two strength-test towers with bells on top, and each step sends the light shooting up them: ding. Its neck is painted like a carousel horse, with a glass mane in six colours. A boxer's face with a mouth guard of jawbreakers and a grin that has seen every trick. The four legs are drums, each lit in another colour. The club tail is a giant glass hammer. Balloon animals, but serious ones, a balloon wolf and a balloon shark, walk at its side. The white lamp in its chest, behind a spinning wheel of coloured glass, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The wheel in its chest turns, tick tick tick tick, slower, red, yellow, blue... tick. White. Jackpot: both bells ring, all colours fire at once, and it hands the opponent a small teddy bear before it hits him.

**Apex**
> Redesign the turtle in image 1 as the key art of a final boss pet. Keep it readable as the same giant long-necked turtle with four pillar legs that carries a whole island on its back with one tall thing in the middle, and change the rest as described. Huge and overwhelming. It is the greatest funfair in the world, made of glass and light, on the back of a turtle. In the middle stands a gigantic ferris wheel, as high as the clouds, each gondola a cut gem in another pure colour, and its hub is a blinding white star that throws six turning coloured beams across the whole sky, the brightest point. Glass roller coasters loop round it and over the edge of the shell, out into the air and back. Striped crystal tents, carousels with rearing horses, a big top with a flag, and instead of a waterfall a slide of liquid rainbow. The turtle wears it like a king: stripes of light run over its neck, a ruff of coloured glass fans, a jewelled mask, a big showman's smile, and two eyes like kaleidoscopes that never show the same picture twice. Hot-air balloons of thin glass float round it in a ring. Fireworks reflect in the black mirror floor. Thousands of tiny stone people have not gone home either. Low camera looking up, three-quarter view, whole body and everything on its shell in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Closing time. The wheel stops, the music winds down, the lamps go out from violet to red. The turtle yawns, puts its head down. One lamp flickers. It opens one eye. The whole fair explodes back on, twice as loud, and the wheel comes off its axle and rolls straight at you.


### 9.10 Celestial (Dragon Fruit)
**Every lantern that anybody ever let go with a wish came down somewhere. It has kept them all lit.**

**Colours:** lantern gold #FFC95C, moon pearl #FDF6EA, dusk rose #F59BB0, evening blue #6E9BEA.

**Everyday moves:** Idle: a lantern goes out, it breathes on it, it burns again. Walk: small lights rise from every footprint. Run: hundreds of lanterns lift it, and it paddles. Eat: the Pebbles fold the wrapping into a paper crane, and the crane flies.

**Moment it gains the mutation (30 frames):** It gets dark, and one small paper lantern sinks down and lands on its nose (1-12), it looks at the wish inside, looks at us, more sink down, hundreds, until it is only a hill of warm light (13-18), and the light stands up and has two eyes like the moon (19-30).

**Its powers:** Rock Toss becomes a paper lantern that floats over, very slowly, very gently, and then weighs as much as a mountain. Dragon Breath and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its round egg outline and the places of its cap on top, the split down its middle and the ring round its foot, and change the rest as described. The shell is one large round paper lantern on golden ribs, with a landscape of hills, cranes and a turtle painted on it, glowing warm from inside, the brightest point. The cap is a curved temple roof in moon pearl with gold tips and tiny bells. The split down the front is a sliding paper door, open by a hand, with a soft shadow of a baby turtle on the paper, yawning. The ring round the foot is a still pond with floating candles and pink lotus flowers. Small lanterns hang in the air round it, each with a wish drawn on it: a boat, a dog, a pair of shoes. The tiny stone person is writing its own wish and hides it with its arm. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, dusk blue background.

*Animation and VFX:* The painted cranes fly once round the shell and sit down again. The stone person lets its lantern go; it rises, stops, and comes in through the paper door. Hatch: all lights go out as if someone had taken a breath. A whisper. They all light up again, and the lantern has folded itself away, and the baby is holding the little wish.

**Baby**
> Redesign the baby turtle in image 1. Keep its one big round shell with a single thing growing on top, big head, two huge sleepy eyes, four stumpy legs and its one tiny round stone passenger with dots for eyes, and change the rest as described. Cute and funny. The shell is a round paper lantern, a little crooked, stuck together with a plaster. The plant on top is a small cherry branch with one blossom and a sleeping firefly as its lamp. The baby is pearl white with rosy cheeks, two eyes like full moons, and it is wearing a dressing gown and holding one front foot to its lips, because the firefly is asleep. Behind it, it is pulling a little cart piled up with lost wishes, much too heavy, and one of them is a full-size bicycle. The tiny stone passenger reads a bedtime story to the blossom. A paper crane sits on its nose and it is holding its breath. The warm light in the lantern is the brightest point. Eye-level three-quarter view, whole body in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, dusk blue background.

*Animation and VFX:* The crane opens its wings, flies off, and it can breathe out: phhh, and has blown out the firefly. Panic. It looks left, right, breathes on it very carefully. Plink. It sinks down with relief until it is flat.

**Grown**
> Redesign the young turtle in image 1. Keep its tall domed shell of thick plates, long strong neck, four legs like tree trunks and heavy club tail, and change the rest as described. Proud and dangerous. The shell is a shrine: curved roofs of pearl tiles in three layers, gold dragons on the corners, prayer ribbons blowing. The two standing rocks are two tall stone lanterns with a rope of golden light between them, and paper wishes hang on it, fluttering. The long neck is in pearl armour laced with red silk, a warrior monk's band round the forehead, eyes closed, a scar, a very slight smile. A beard of white cloud. Its four legs stand on golden circles of writing that light up on the floor before the foot arrives. The club tail is a temple bell wrapped in cloth. Two tiny stone monks bow; one of them has fallen asleep like that. Cherry blossom storms round it and each petal has an edge like a knife. The great lantern in its chest is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, dusk blue background.

*Animation and VFX:* It opens its eyes. That is the whole attack, nearly. The petals stop in the air and turn their tips to the opponent. It bows, first. Then they go.

**Apex**
> Redesign the turtle in image 1 as the key art of a final boss pet. Keep it readable as the same giant long-necked turtle with four pillar legs that carries a whole island on its back with one tall thing in the middle, and change the rest as described. Huge and overwhelming. It is the place where wishes go. On its back rises a holy mountain of pearl and blossom, stairs with a thousand gates winding up through pink cherry forests, golden roofs in the clouds, a waterfall of silver moonlight falling over the edge of the shell without a sound. Above the peak, held by nothing, hangs one gigantic round lantern, big as the moon, the moon in fact, warm and golden, with the shadow of a sleeping child on it, the brightest point. Thousands and thousands of small lanterns rise from the trees round it in a slow spiral up to heaven, each one different. The turtle is old pearl and jade, a beard like a river of cloud, dragons of light sleeping along its neck, and in each of its two deep eyes burns one small lantern. White cranes as large as ships fly round it in a ring. The night sea below it is a perfect mirror and holds it all a second time. Tiny stone people sit on the stairs with their feet in the moonlight. Low camera looking up, three-quarter view, whole body and everything on its shell in frame, one turtle only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, dusk blue background.

*Animation and VFX:* One by one, all lanterns turn toward us. It gets so quiet that you can hear the paper. The turtle lifts its head and blows, softly, as you blow out a candle. Dark. And then every wish that was ever made comes true, all in the same moment, and it is very bright.


## 10. Build notes
- **Order:** normal Egg, Baby, Grown, Apex first, then mutations. No image, no model: I need your picture of each one before I build it.
- **Model:** 3D shape from your `_Clean` image, cleaned in Blender to the triangle limits in section 2, painted texture plus a glow map for eyes, core, windows and water. Mutation pieces count toward the limit.
- **The shell is the budget:** on the Apex, spend about half the triangles on the island and the other half on the turtle. Only the big things are real shapes (tree or tower, cliff, 5 to 7 houses). Small houses, windows, lamps, crowds and streets are painted on, with the glow map.
- **Leaves:** build tree crowns and bushes as 3 to 6 chunky solid clumps. Do not use hundreds of see-through leaf cards; they are slow on phones and can draw in the wrong order.
- **The hill:** head, legs and tail must fit inside the shell when they pull in. Leave the shell hollow at the openings and test this pose first, before any other animation.
- **Hard parts:** the shell and everything on it follow SpineBone alone (weight 1). Neck and legs may bend.
- **The Pebbles:** one mesh of about 60 triangles, used again and again. On phones show two at most, on the egg none that move.
- **Water:** a moving texture or one `Beam` for the waterfall and a few drops as particles. No real water.
- **Rig:** the same `Master_Quadruped` as 001 and 003, so their walk and run are the starting point; it needs its own slower timing.
- **Effect size:** Egg shows the core only, Baby one funny accident, Grown one floor or shell effect, Apex everything. Lower the particles on phones.
- **Timing:** about half a second of wind-up, brightest in the first quarter, quick fade. The largest flash belongs to evolution, gaining a mutation and the ultimate.
- **Not tested yet:** no image, model or animation has been made from this file. Only the effects in section 11 are built.

## 11. Built VFX for every interaction
These effects exist: 101 for this creature, plus 40 for its 10 mutations. They are in `assets/vfx/creatures/CreatureVfx.rbxm`, and a picture of each is in [vfx/005_VFX.jpg](vfx/005_VFX.jpg) (mutations: [Mutations_VFX.jpg](../_SHARED/Mutations_VFX.jpg)).
17 are made for this creature alone; change them in `LineRecipes.luau`. Names with ^ are shared by Earth creatures and names with * by all creatures, in this creature's colours and shapes; change them in `Recipes.luau`. Shared foods and combos also play this creature's own twist on top. Then run `lune run BuildCreatureVfx`.
Not done yet: the game does not play them (a separate step), nobody has looked at them in Roblox Studio, and the pictures in `sprites/` need uploading, with their ids in `Sprites.luau`.

**Egg**

| Effect | What the player sees |
|---|---|
| EggAura | moss breathes, tiny leaves float up |
| EggWobble | a low rumble, pebbles hop |
| EggTouch * | a soft ring and a few leaves answer the hand |
| EggHatch | it splits down the middle and green light comes out |

**Everyday**

| Effect | What the player sees |
|---|---|
| Idle | leaves drift off its shell |
| Walk * | its own print glows and fades under each step, leaves jump up |
| Run | the ground shakes, dust and leaves behind it |
| Jump * | a ring stays where it left the ground |
| Land * | dust ring and a small bounce of leaves |
| Happy | flowers pop out all over its shell |
| Bored * | it blows out a few leaves and watches them |
| EatBite * | leaves chip off at each bite |

**Growing**

| Effect | What the player sees |
|---|---|
| GainXp * | a few leaves fly into its chest |
| LevelUp * | its sign opens on the floor, leaves lift it in a pillar of light |
| EvolveBaby | a sprout breaks through the rubble |
| EvolveGrown | shell plates rise in turn, leaves swirl round it |
| EvolveApex | a tree grows in one second, islands of stone lift into orbit |
| ApexAura | floating stones circle, a waterfall mist shines |
| LearnPower * | leaves fly into its head and light up |
| GainMutation * | it goes dark, then bursts out in its new colours |
| EmpoweredGlow * | a bright outline of light and slow gold sparks that stay on |
| FavouriteFood * | hearts burst out with its leaves |
| RefuseFood * | a grey puff; the food bounces off |

**Player and base**

| Effect | What the player sees |
|---|---|
| Petted * | hearts float up |
| Placed * | its sign lights up on the floor under it |
| PickedUp * | a short trail of leaves from the floor |
| GiveMoney * | coins jump out of it |
| Stolen * | a red alarm ring and sweat drops |
| Saved * | a shield flashes, then hearts |
| Sold * | it turns into light and coins |
| Fused * | light is drawn in, a pause, then a huge flash |

**Swallowing a food**

| Effect | What the player sees |
|---|---|
| FoodBreadCrumb * | golden crumbs hop round its head; a small tree shoots up on its back |
| FoodTaco * | a glowing taco shell snaps shut round it and rings; a small tree shoots up on its back |
| FoodBanana * | it skids, a yellow streak under its feet; a small tree shoots up on its back |
| FoodNoodles * | a noodle whirl winds round it; a small tree shoots up on its back |
| FoodIceCream * | brain freeze: ice snaps shut on its head and pops off; a small tree shoots up on its back |
| FoodHotSauce * | it turns red and fire shoots from its mouth; a small tree shoots up on its back |
| FoodSushi * | two clean cuts cross in the air; a small tree shoots up on its back |
| FoodPizza * | melted cheese drips and sets into a golden plate; a small tree shoots up on its back |
| FoodEnergySoda * | fizz, lightning, and it shakes into a blur; a small tree shoots up on its back |
| FoodDragonFruit * | it burps a curl of pink fire; a small tree shoots up on its back |
| FoodLuckyTaco * | four-leaf clovers spin round it; a small tree shoots up on its back |

**Finding a combo**

| Effect | What the player sees |
|---|---|
| ComboMix * | the foods circle its head and are crushed together; stones lift off and circle |
| ComboStreetFeast * | a night market lights up, plates land in a ring; stones lift off and circle |
| ComboSweetSlip * | a frozen banana slide carries it round; stones lift off and circle |
| ComboSnackBox * | a box of light bursts open full of snacks; stones lift off and circle |
| ComboSpicyTaco * | a burning taco races round it; stones lift off and circle |
| ComboFireRoll * | it curls into a black and red wheel of fire; stones lift off and circle |
| ComboPartyNight * | coloured spots, notes and confetti on the beat; stones lift off and circle |
| ComboTropicalInferno * | a volcano with palms erupts under it; stones lift off and circle |

**Own battle powers**

| Effect | What the player sees |
|---|---|
| PowerBasic | a shell bump, pebbles and leaves fly |
| PowerFirst ^ | Rock Toss: it tears a boulder out of the floor and throws it |
| PowerSecond ^ | Stone Skin: slabs fly in and lock on |
| UltimateCharge | pieces of the arena lift off and gather over its shell |
| UltimateStrike | a whole small world drops on the foe and turns into a forest |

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
| Enter | it falls like a hill, grass runs out from it |
| Windup * | light gathers in its chest: the cue to dodge |
| Charging * | rising rings and sparks while it charges |
| DashIn * | speed lines and a ring behind it |
| DashAway * | a puff and a line of leaves where it was |
| DodgeStep * | a quick side streak |
| PerfectDodge * | time seems to stop: a bright ring and a clear flash |
| Counter * | it turns the blow round and throws it back as leaves |
| Hurt * | a hit star and flying bits |
| StrongHit * | a big gold hit star, cracks in the floor, flying leaves |
| WeakHit * | a small dull puff |
| Blocked * | a shield plate lights where it was hit |
| Clash * | two lights push against each other, sparks everywhere |
| SwapOut * | it turns into light and shoots up |
| SwapIn * | light falls down and it stands in it |
| KnockedOut | it becomes a quiet hill, one flower grows on it |
| Win | a rainbow stands over the island |
| Lose * | a small grey rain cloud |

**Status effects**

| Effect | What the player sees |
|---|---|
| StatusBurn * | flames sit on its back, smoke above |
| StatusStun * | leaves circle its head |
| StatusShield | roots and stones close into a hill |
| ShieldBreak * | the shield cracks and falls as leaves |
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
