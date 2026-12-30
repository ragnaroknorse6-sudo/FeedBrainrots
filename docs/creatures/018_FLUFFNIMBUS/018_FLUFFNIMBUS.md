# 018 Fluffnimbus: complete creature file

Uncommon, Wind. A hare made of cloud. It weighs nothing at all, and it has never got over that.
Egg: Cloudpuff. Baby: Puffkin. Grown: Driftbun. Apex: Fluffnimbus.
There is no reference picture of this one in the project folder; the looks here come from docs/DESIGN_BOOK.md. If you have a picture and it differs, the picture wins.

**Contents:** 1 Skeleton, 2 Stages, 3 Everyday animations, 4 Evolution, 5 Powers, 6 Food, combos and status effects, 7 How to make the images, 8 Normal look, 9 Its 10 mutations at all 4 stages, 10 Build notes, 11 Built VFX. The names of all its pictures, models and clips are in [RESOURCES.md](RESOURCES.md).

## 1. Skeleton
**Creature: `Master_Hopper`, the same locked 22 bones as 012 and 014. No new bones.** This is the first one that uses the two wing bones.

```
RootBone                 whole body: floats, bounces, drifts off
└ HipBone                round back half
  ├ SpineBone            chest, thick cloud collar, foot of the rainbow
  │ ├ HeadBone           face, ram horns
  │ │ ├ JawBone          mouth: blows, chews
  │ │ ├ LeftEar1       └ LeftEar2       left ear: base, tip
  │ │ └ RightEar1      └ RightEar2      right ear: base, tip
  │ ├ LeftArm          └ LeftHand       left front leg, paw
  │ ├ RightArm         └ RightHand      right front leg, paw
  │ ├ LeftWing1                         left small wing, one piece
  │ └ RightWing1                        right small wing, one piece
  ├ LeftLeg    └ LeftShin    └ LeftFoot      left back leg: thigh, shin, long foot
  ├ RightLeg   └ RightShin   └ RightFoot     right back leg: thigh, shin, long foot
  └ TailBone                            puff of a tail
```

| Stage | Bones it really uses |
|---|---|
| Baby | Root, Hip, Spine, Head, Jaw, all four ear bones, both Foot bones, Tail; its legs are hidden in the fluff, it has no wings |
| Grown | all 22 |
| Apex | all 22; the horns follow HeadBone, the rainbow is a separate mesh |

**Its private cloud, its signature:** a small cloud always floats over its head, and it is its mood. Happy: a tiny sun looks out. Sad: it rains, only on itself. Embarrassed: pink. Tired: mist. It would like to hide what it is feeling. It cannot.
**White, grey, black, its signature cue:** before each attack the little cloud turns white, grey, black. When it is black, there is a tiny flash, and that is the attack. That is the player's cue to dodge: grey means get ready, black means go.
**It weighs nothing, its signature joke:** if it sneezes, it is gone. If somebody opens a door, it is in the next room. The Baby has a pebble tied to its foot, so that it stays here. The Grown holds on to things and acts as if it were only leaning there. The Apex is so big that it is the wind that has to hold on.
**The jump:** up like a ball, down like a feather. It is always in the air three times as long as one thinks.
**Egg: `Master_Egg`:** RootBone (small cushion of cloud, floor) and ShellBone (shell and tufts).
**Attachments:** GroundAttachment, ChestAttachment (collar and aura), MouthAttachment, LeftHandAttachment and RightHandAttachment (front paws). The egg has Ground and Chest only. The private cloud is a separate mesh that follows HeadBone with a script, a little late.
**Mutation parts never add bones.** Hats, horns and masks follow HeadBone, ear pieces the four ear bones, collars and backpacks SpineBone, back pieces HipBone, wing pieces the two wing bones, shoes the Foot bones. Floating parts are separate small meshes moved by script.

## 2. Stages
| Stage | Model | Levels | Height | Shape | Character | Triangles |
|---|---|---|---|---|---|---|
| 1 Egg, Cloudpuff | Egg | before hatching | 3 | white egg wrapped in thick tufts of cloud, on a cushion of cloud | swells when one looks at it, out of shyness | under 1,500 |
| 2 Baby, Puffkin | Stage1 | 1-4 | 2 | a ball of cloud with two ears and two feet, and a pebble on a string | wants to be heavy one day | under 4,500 |
| 3 Grown, Driftbun | Stage2 | 5-8 | 3.5 | slim cloud rabbit, long soft ears, two small wings | dreams, drifts, arrives somewhere else; that is fine too | under 4,500 |
| 4 Apex, Fluffnimbus | Stage3 | 9-10 | 5.5 | an enormous cloud hare, curled ram horns, a rainbow from shoulder to shoulder | the kindest thunderstorm there is | up to about 10,000 |

Heights are in studs and are my suggestion.
**Normal colours:** sky blue #A9DDFF, cloud white #FFFFFF, cheek pink #FFB3D9, horn cream #FFE9C2, storm blue #5B79B0.
**Uncommon rule:** as with 013 and 015, between Common and Rare: one main feature, the cloud, and a few glow spots, here the collar and the horn tips; at the Apex the rainbow too. No armour. The wild effects belong to the mutations.

## 3. Everyday animations (30 frames per second)
Everything takes off fast and lands slowly. Ears, tail and private cloud always arrive last.

| Clip | Frames | Bones that carry it | Baby | Grown | Apex | Effect |
|---|---|---|---|---|---|---|
| Idle | 60 loop | Root bobs, chest breathes, ears drift | lifts off; the string goes tight; is down again | leans on a wall; there is no wall there | lies on itself as on a sofa | a tiny private cloud follows it |
| Walk | 30 loop | long, high hops, small wings steer | hop, float, pebble, bump | every third step is one too many: it is flying | the grass bends away in front, stands up again behind | its own print glows and fades, little clouds jump up |
| Run | 20 loop | legs kick, ears flat | runs very fast, in the air, on the spot | like a flat stone over water, only over air | the wind is running behind it and cannot keep up | puff, puff, puff |
| Happy | 45 loop | Root bounces, ears fly, wings whir | bounces off every wall like a ball | a somersault that does not end | the private cloud gets a sun, and the sun a hat | stars fly out of the fluff |
| Eat | 50 | paws hold it 1-12, Jaw 13-38, swallow 39-50 | at last weighs something! For one moment it stands really firmly | plucks tiny pieces off, lets them float to its mouth | breathes it in | the food's own effect at frame 39 |
| Egg idle | 40 loop | ShellBone swells and sinks | | | | small clouds sail round it |
| Egg wobble | 24 | ShellBone | | | | boing, a cloud puffs out |
| Egg hatch | 30, `TriggerVFX` at 18 | ShellBone | | | | the cloud blows up like a balloon and pops |

**Battle clips (24 frames each):** in each of them the private cloud is white in frame 1, grey in 3, black in 5, and flashes in 6.

| Clip | Motion | Marker |
|---|---|---|
| Ability_Free | cloud 1-6, one hit with both ears like with a pillow 7-11, a feather sinks, everybody watches it 12-24 | `TriggerVFX` at 7 |
| Ability_Melee | cloud 1-6, falls on the foe, very large and very soft 7-12; one sees only his feet; stands up, straightens his hair for him 13-24 | at 8 |
| Ability_Ranged | cloud 1-6, breathes in 7-9, huuuuh, is blown away backward by it itself 10-15, comes back on foot 16-24 | at 10 |
| Ability_AoE | cloud 1-6, wings and ears wide 7-10, a whirl all round 11-16, everything that flew up comes down again, also a cow 17-24 | at 11 |

## 4. Evolution
| Change | Animation | Effect |
|---|---|---|
| Egg to Baby (60 frames) | the tufts swell up, larger, larger, one no longer sees the egg 1-20, it lifts off a bit, creaks 21-29; at 30 POP, the shell falls down, clack, two halves; something small is still up there 31-40; bounces: once, twice, floats away 41-52; a paw reaches down, takes a pebble, sinks to the floor, sighs 53-60 | the cloud pops, bounces twice, floats |
| Baby to Grown (75) | looks up; looks at the pebble; undoes the string, very slowly 1-20; up it goes, like a balloon, a dot 21-29; swap at 30 up there; for a long time there is nothing; then something large, soft comes down like a feather, to the left, to the right, to the left 31-62; it lands on the pebble, on one toe 63-75 | goes up like a balloon, comes down like a feather |
| Grown to Apex (90) | its private cloud turns black and will not stop growing 1-22; it covers everything, thunder 23-29; swap at 30 in the lightning; rain; two horns push out through the cloud, curling 31-50; the clouds part, a sunbeam 51-62; the rainbow draws itself from the left shoulder to the right one, and it holds quite still for it, for it tickles 63-80; the private cloud is back, tiny, white, with a sun 81-90 | clouds part, a sunbeam, the rainbow draws itself |

A mutation keeps these moves and swaps in its own material, colours and gain effect.

## 5. Powers
| Power | Stats | Clip | What happens |
|---|---|---|---|
| Bonk (basic) | 30, no cooldown | Ability_Free | a pillow fight; afterwards somebody has to tidy up |
| Gust (element 1) | 90, 7 s | Ability_Ranged | a tumbling whirl of wind lifts the foe, turns him round, puts him down again the wrong way up (`Vortex_Rain`) |
| Tailwind (element 2, level 5) | raises its attack, 13 s | Ability_AoE | the wind takes its side and streams round it; its fringe looks wonderful (`Vortex_Rain`) |
| Food and combo powers | from the food | Free, Melee, Ranged or AoE | use its colours #A9DDFF and #FFB3D9, or its mutation's |
| Ultimate move | clip only, no power uses it yet | Ability_Ultimate 36f | eats clouds, one more, one more, until it is one 1-15; the shadow over the arena is very round 16-20; it lets itself fall: the softest avalanche in the world 21-28; silence, white; somewhere underneath somebody is snoring 29-36 |

Strong against Magma and Poison. Weak to Ice and Sound. A Snowstorm helps it, Rainbow Night hurts it (of all things).

## 6. Food, combos and status effects
It is Uncommon, so it eats the ten Common and Rare foods. **Legendary food is locked for it (your decision, 2026-12-29)**, and with it Genesis, Supernova, Eclipse, Nebula, Singularity and the combos Cosmic Diner, Starfall and Big Bang.

**What it does with each food. The effect fires on the swallow, frame 39 of Eat.** The built effect is the shared food effect, and it hiccups a cloud; the last column also says what its private cloud looks like then.

| # | Food | Power | Eating animation | Swallow, body and private cloud |
|---|---|---|---|---|
| 1 | Bread Crumb | Crumb Toss | one crumb; it is full, and lies down | golden crumbs hop round its head; cloud: looks like a loaf |
| 2 | Taco | Shell Up | gets in and pulls the shell shut like a blanket | a glowing taco shell snaps shut round it, fluff comes out at the sides; cloud: rains salad |
| 3 | Banana | Slip Kick | slips on it; does not come down for a long time | skids across the air, a yellow streak; cloud: banana moon |
| 4 | Noodles | Slurp | they are heavier than it is; they pull it into the bowl | a noodle whirl winds round it, it is wool now; cloud: a tangle |
| 5 | Ice Cream | Frost Jab | sits next to it; which is the ice cream? | ice snaps shut on its head and pops off; cloud: snows, sprinkles too |
| 6 | Hot Sauce | Pepper Burst | sniffs at it from far away; too close | is red up to the ear tips, shoots off like a rocket; cloud: a volcano |
| 7 | Sushi | Blade Roll | the rice sticks in its fluff, for weeks | two clean cuts, it is two small clouds, they hug; cloud: rolled |
| 8 | Pizza | Cheese Wall | spins it, it lifts off, holds on tight to it | cheese strings hold it on the ground, thank you; cloud: hovers like a UFO |
| 9 | Energy Soda | Sugar Rush | one sip, all the hair on end | is a thundercloud, crackles, shakes into a blur; cloud: has gone to hide |
| 10 | Dragon Fruit | Dragon Breath | thinks that it is a pink cloud, greets it | burps a curl of pink fire, its front is toast; cloud: pink, with small flames |

Lucky Taco (from the pack, no power): its cloud has a rainbow. Both of them walk about under it all day, very upright.

**Combo unlock (45 frames): the foods sink into its fluff, one after another, one hears it rumbling 1-14, it shuts its eyes at 15, its tummy goes white, grey, black 16-30, a small flash inside, one sees everything as a shadow 31-33, a rainbow lands on it and the effect comes out at the end of it 34-45.**

| Combo | Foods | What it does | Effect |
|---|---|---|---|
| Street Feast | Taco, Noodles | drifts from stall to stall, the smell carries it | a night market lights up, plates land in a ring |
| Sweet Slip | Banana, Ice Cream | goes down the slide so slowly that there is a queue | a frozen banana slide carries it round |
| Snack Box | Bread Crumb, Taco, Banana | is the padding in the parcel | a box of light bursts open full of snacks |
| Spicy Taco | Taco, Hot Sauce | runs away from it, in the air, on the spot | a burning taco races round it |
| Fire Roll | Hot Sauce, Sushi | is the smoke afterwards | a black and red wheel of fire |
| Party Night | Pizza, Energy Soda | is the foam party | coloured spots, notes and confetti on the beat |
| Tropical Inferno | Banana, Dragon Fruit | sits on top of the volcano and says it was always there | a volcano with palms erupts under it |

**Status effects (animation of the body, then the effect):**

| Status | Body | Effect |
|---|---|---|
| Burn | its private cloud rains on it, as hard as it can, brave little thing | flames on its back, smoke above |
| Stun | turns slowly round its own axis, feet up | little clouds circle its head |
| Shield | pulls ears, feet and head in: a ball | wrapped in cotton wool |
| Heal | plumps itself up like a cushion, boff, boff | plus signs rise in a ring of light |
| Boost | its fur stands up and crackles | arrows climb round it and its core burns |
| Cleanse | shakes itself out of the window | a whirl of clean air blows the flames away |

## 7. How to make the images
Every prompt is complete: paste one, get one image. Save each picture in `images/` with the name in [RESOURCES.md](RESOURCES.md), for example `018_Stage3_Frozen.png`.
1. **Normal look first (section 8).** These prompts need no reference picture. Start with the Apex, choose the one you love, then attach it as image 1 for the Grown, Baby and Egg and add: "The same creature family as image 1."
2. Fix one thing per message, for example: "Make the horns twice as thick. Keep everything else identical."
3. **Cloud, but solid.** If the picture is only mist or fine hair, write: "Build the cloud body from large, round, solid puffs with a clear outline, like thick whipped foam. Keep everything else identical." Mist and single hairs cannot be turned into a model.
4. **Then the mutations (section 9).** Attach your finished normal picture of the same stage as image 1. This keeps it the same creature in all ten.
5. When you love one, paste this in the same chat to get the picture I build from. Its name ends in `_Clean`:

> Show exactly this creature again as a model sheet for a 3D artist: front three-quarter view, sitting upright and relaxed on its large back feet, front legs held a little away from the body, both ears up and apart, small wings slightly open. Keep every shape, ornament, colour and surface pattern identical. Show only the solid creature, made of large firm rounded puffs, with empty space around it: no other animals, no small cloud over its head, no rainbow, no detached pieces, mist, particles, beams or floor effects. Even neutral studio light, plain mid-grey background.

(For an egg, replace the pose words with "upright on a plain floor".)

## 8. Normal look

**Egg: Cloudpuff**
> Design a creature egg for a video game, the egg of a cloud hare. A smooth white egg with a soft blue shimmer, thickly wrapped in large, round, firm puffs of cloud, white on top, pink underneath from the evening sun, resting on a cushion of cloud a hand's breadth above a meadow. Two of the puffs at the top stand up a little, like ears that are listening. Through a crack in front falls warm pink light, the brightest point, and in it two round, terribly shy eyes. Over the egg floats a tiny cloud of its own, as large as a fist, and it is blushing. In front of it stands a very small ant with a safety helmet, legs braced against the ground, holding on with all her strength to a string that is tied to the egg, so that it stays here. She has got dug in up to her knees. She can carry fifty times her own weight. This weighs nothing. That is what is so difficult. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong pink and golden rim light, deep evening blue background.

*Animation and VFX:* A breeze. The egg lifts off. The ant lifts off. They fly past, quite slowly, from the right to the left. She waves. She has never seen the meadow from up here.

**Baby: Puffkin**
> Design a baby cloud hare for a video game. Cute and funny. One single round, firm, white ball of cloud, with two soft ears, blue at the tips, gigantic dark shining eyes, pink cheeks, and at the bottom two feet that are much too large. A string has been tied to its left foot, and on it hangs a pebble, painted with a smiling face, for that is its anchor and its best friend. It would so like to be heavy. It has got on to a pair of kitchen scales, it is standing on them, chest out, cheeks puffed up, pressing down with everything it has got. The needle stands at zero. It has put on a woolly hat. Zero. It is holding a cast-iron pan. The scales show the weight of the pan. Over its head hangs its own tiny cloud and is raining on it, quite softly. A small golden light shines in its chest between the puffs, the brightest point. The ant in the safety helmet stands next to it, and secretly puts her foot on the scales. Eye-level three-quarter view, whole creature and its ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong pink and golden rim light, deep evening blue background.

*Animation and VFX:* Click. The needle trembles: one! It stares. ONE! The little cloud gets a sun. It is so happy that it jumps. The ant and the scales look after it. The pebble waves.

**Grown: Driftbun**
> Design a young cloud hare for a video game. Clever and dangerous. A slim, long rabbit made of round, firm white puffs of cloud, blue in the shadows, pink at the edges, comes shooting over the roofs of a town in one endless leap, two small wings spread wide, ears as long as scarves streaming behind it, enormous back feet stretched out toward us. Where its feet have touched a roof, the tiles are whirling up in spirals, washing, hats, a weathercock, a whole garden shed with somebody in it, reading the newspaper. Its eyes are narrow and awake, it is smiling a little bit. Over its head, holding on tight, flies its small private cloud, and it has turned as black as ink, one small, dazzling, golden-white flash is just twitching in it, the brightest point. Its thick collar is crackling. Low three-quarter view, dynamic pose, whole body, both ears, both wings and the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong pink and golden rim light, deep evening blue background.

*Animation and VFX:* The enemy has nailed down his hat. White. He grins. Grey. He grins a little less. Black. The hat stays there. It is the rest that is gone.

**Apex: Fluffnimbus**
> Design a great cloud hare for a video game, the key art of a final boss pet. Gigantic, soft and overwhelming. What had been thought to be a thunderstorm on the horizon has got up. A hare as large as the sky, of mighty round towers of cloud, firm and shining like marble, white on top, pink and gold in the evening light, storm blue below, where it is still thundering quietly. On its head two thick, cream-coloured, curled ram horns, on whose tips light is glowing. Ears like two long banners of cloud, back feet like two hills, on its shoulders two small white wings, much too small, and it is very proud of those. And from one shoulder to the other, high over its back, stretches a rainbow, broad, glossy, solid like glass, and there where it starts, in its thick collar, breaks out golden-white light, the brightest point. Its face is large, round and kind. On the ground, on its giant toe, stands an ant with a safety helmet, holding a piece of string. Low camera looking up, three-quarter view, whole body, both horns, both ears and the arc over its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong pink and golden rim light, deep evening blue background.

*Animation and VFX:* She looks up. She has forgotten how long the string is. She pulls on it, twice, as always. High up the giant looks down, gets small eyes with joy, and sits down very, very carefully. It weighs nothing. It has only learnt not to go.

## 9. Mutations
The creature gets the mutation from its first serving of the food, or from a lucky roll. It keeps the mutation and the power, and the mutation grows with it. Each one has a shared set of moves, colours and a gain moment, and then its own look and its own animation at every stage.

| # | Mutation | Food | Power from that food | Idea |
|---|---|---|---|---|
| 1 | Overgrown | Bread Crumb | Crumb Toss | They had told you it was a cloud. It is broccoli. Nobody is leaving this table. |
| 2 | Gilded | Taco | Shell Up | Popcorn. The film is starting. Yours is the seat right in the middle. |
| 3 | Toxic | Banana | Slip Kick | Hay fever. It is allergic to flowers, to grass, to cats, and, since this morning, to itself. |
| 4 | Ancient | Noodles | Slurp | Ten thousand years ago somebody lay in the grass and said: that one looks like a hare. Since then it has done its very best. |
| 5 | Frozen | Ice Cream | Frost Jab | Half past six in the morning. It is snowing. The radio says it: no school today. |
| 6 | Mecha | Hot Sauce | Pepper Burst | The Cloud. It has got all of your photographs. That one as well. |
| 7 | Voidtouched | Sushi | Blade Roll | You are counting sheep. Forty-one. Forty-two. Forty-three was not a sheep. |
| 8 | Cosmic | Pizza | Cheese Wall | And now the weather for the universe. Tomorrow: scattered planets. In the evening it may come to a sun. |
| 9 | Prismatic | Energy Soda | Sugar Rush | A balloon animal. Squeak, squeak, twist, done. Please do not hug it. Everybody wants to hug it. |
| 10 | Celestial | Dragon Fruit | Dragon Breath | The warmest place in the bed. It is exactly under you. Five more minutes. |

### 9.1 Overgrown (Bread Crumb)
**They had told you it was a cloud. It is broccoli. Nobody is leaving this table.**

**Colours:** broccoli green #3E9B45, stalk #B9DB82, glow lime #CBFF3F, gravy brown #7A4A28, carrot orange #FF8B2C.

**Everyday moves:** Idle: steams a bit. Walk: comes nearer on the fork. Run: here comes the aeroplane. Eat: you first.

**Moment it gains the mutation (30 frames):** It is hungry; there is a plate; on it there is something green, a very little (1-12); it pushes it to the edge; it pushes it under the potatoes; it gives it to the dog, the dog gives it back; well then, one bite, eyes shut (13-18); pff, a floret on its ear; pff, pff, pff, all its puffs turn green, crisp, bushy; it opens one eye; it chews; hm; that is actually not bad at all; from now on everybody has to try it (19-30).

**Its powers:** Gust becomes the big spoon, flying in with aeroplane noises. The enemy presses his lips together. That has never helped anybody. Crumb Toss and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline, wrapped round the lower half and the sides in thick round puffs, resting on a cushion, and change the rest as described. The shell is smooth, light green like a stalk, and all round it swell thick, bushy, dark green florets of broccoli, firm, crisp, like tiny trees. It is lying on a cushion of mashed potato, with a lake of gravy. Lime-green light glows out of a gap between two florets, the brightest point, with steam, and two eyes in it, very patient ones. The plate is white, large, everything else has been eaten up long ago; next to it stands a pudding under a glass dome, with a lock. It has got late. The candle has burnt down. In front of the plate, on a pile of three cushions, a napkin round its neck, sits a pea, quite alone, a small one, arms crossed. It has been told that it may get down when the plate is empty. It has only just understood what that means for it. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* The pea looks at the broccoli. The broccoli looks at the pea. It takes the fork away from the edge of the table, quietly. It gives a nod toward the window. Hatch: all the florets shoot open like a parachute, whoosh, and out over the table sails the baby, with the pea in its arms, and the pudding.

**Baby**
> Redesign the baby in image 1. Keep it a round fluffy ball with two soft upright ears, a small face with huge eyes, two large feet and a string with a small weight tied to one foot, and change the rest as described. Cute and funny. The baby has discovered that it is healthy, and wants everybody else to be as well. A chubby ball of dark green broccoli florets with two long ones for ears, light green cheeks, feet like stalks, a potato hangs from the string on its foot. It is sitting in a high chair, but the wrong way round: before it, in a row, sit a knight, a pirate and a dragon with bibs on, and it is feeding them. It is holding a spoon that is larger than it is, with a single tiny floret on it, tongue between its teeth, one eye closed, and it is going: brrrrmmm, chuff chuff chuff, here comes the train. The dragon has his lips pressed together and is shaking his head, there are tears in his eyes. The pea stands beside it on the table with a chart with little stars on it. The knight has already got three. The lime shine on the floret on the spoon is the brightest point. Eye-level three-quarter view, whole creature and its ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* The train stops. It lays its head at an angle. One for grandma? The dragon thinks of his grandma. He opens his mouth. The knight applauds. He gets a star. He would not swap it for any treasure.

**Grown**
> Redesign the young rabbit in image 1. Keep it a slim leaping rabbit built from round puffs, with very long soft ears, strong back legs with large feet, two small wings on its shoulders and a thick round collar, and change the rest as described. Clever and dangerous. There are three kinds of children: those who eat it, those who do not eat it yet, and those who are just looking for the emergency exit. A slim rabbit of crisp green breaks out of a gigantic steaming pot, the lid flying, ears like two whole broccoli trees, back legs of thick peeled stalks, on its feet carrot skates with edges as sharp as graters. The collar is a wreath of florets which are going off like green fireworks, and wherever a crumb lands, a wood shoots up, dense, fork-high, with no way out. The small wings are two cabbage leaves with a net of glowing veins. It is standing on a flying spoon as on a surfboard, hunting along a table as long as a motorway, gravy spraying, sausages are fleeing left and right. The private cloud over it is black with steam, a lime-green flash in it, the brightest point. The pea clings to its ear, wearing goggles. Low three-quarter view, dynamic pose, whole body, both ears, both wings and the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* White. Grey. The enemy has hidden it in his cheek. He smiles, he says something that sounds like: mmhm, finished. Black. Say aaah.

**Apex**
> Redesign the great hare in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic hare built from mighty round puffs, with long ears, two thick curled ram horns, colossal back feet, two small wings, a huge collar and an arc that spans over its back from shoulder to shoulder, and change the rest as described. Huge and overwhelming. On the last evening of the world somebody will be sitting there, and in front of him will be a plate, and on the plate will be this. A hare of broccoli, as high as a mountain with a wood on it, for it is the wood: thousands of round crowns, dark green, dense, birds in them, mist, and the trunks underneath are pale, juicy, thick as towers. The ears rise like two giant trees, the ram horns are two curled pods, bursting, in each stand peas as large as houses, shining. Over its back, from shoulder to shoulder, stretches a bridge of asparagus, bacon and melted cheese, golden, because it knows children. Its feet stand in a sea of gravy with waves on it. In its chest between the florets is a glow lime light, warm, like the lamp over a kitchen table, the brightest point, all who have been out for too long see it. At the edge of the plate sits a pea, wrinkled, dry, in a rocking chair, and is still wearing his napkin. Low camera looking up, three-quarter view, whole body, both horns, both ears and the arc over its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* He is the last one from back then. Nobody has ever eaten him, he had been left over. He used to be proud of that. The great one bends down to him, shoves something over: the pudding. The key is in the lock. You have been sitting here for long enough, says its look. He eats it with the small spoon, all of it. Then he pushes his chair back, for the first time. May I get down? Oh, and that one there, he says, has not even touched his.


### 9.2 Gilded (Taco)
**Popcorn. The film is starting. Yours is the seat right in the middle.**

**Colours:** butter gold #FFC93A, popcorn cream #FFF3CF, cinema red #C5162E, velvet #4A0F1E, caramel #C77A2A.

**Everyday moves:** Idle: rustles; exactly during the quiet scene. Walk: excuse me; excuse me; excuse me. Run: the film has already started. Eat: a handful, eyes on the screen; that was the remote control.

**Moment it gains the mutation (30 frames):** It gets warm; its tummy rumbles; tock; it looks down; tock, tock (1-12); something is hopping about inside it; tocktocktocktock; it is holding its tummy shut with both paws, its cheeks, its ears; it is swelling (13-18), POP, one ear; POP, the other; POPPOPPOPPOP, golden, buttery, right up to the ceiling; a red-and-white striped tub slips over its bottom; it gets dark; a curtain; psst, it says to everybody (19-30).

**Its powers:** Gust becomes a hot whirl of eleven thousand golden popcorns. The enemy only wanted one. One always only wants one. Shell Up and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline, wrapped round the lower half and the sides in thick round puffs, resting on a cushion, and change the rest as described. The shell is of beaten gold, embossed with stars and film reels, and round it swells popcorn, large, round, firm, cream-white and butter-gold with caramel gloss, over the edge of a red-and-white striped tub with golden trim. It sits on a red velvet folding seat, row 1, seat 1, a ticket is lying on it. Out of a crack falls a beam of warm golden light like that of a projector, the brightest point, dust dances in it, and on the wall opposite one sees, large, black and white, what the baby is dreaming: a car chase with carrots. On the arm rest sits a kernel of corn. A hard, small, yellow one in a bow tie. All his brothers have already popped, one after another, he has clapped for each one of them. He has got his eyes shut and is pressing. His head is going red. Nothing. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet red background.

*Animation and VFX:* Tock? All of the popcorn turns round to him. Oh, he says, that was only my chair. They pat him on the back. Hatch: the light goes out, a drum roll, POP, the roof of the cinema opens, gold rains down, and the baby lands in the tub with a splash, looks round, shocked: did I miss the beginning?

**Baby**
> Redesign the baby in image 1. Keep it a round fluffy ball with two soft upright ears, a small face with huge eyes, two large feet and a string with a small weight tied to one foot, and change the rest as described. Cute and funny. The baby is watching its first scary film. A chubby ball of golden buttery popcorn, one of them always hops out when it gets a fright, two ears of twisted caramel, enormous eyes in which the screen is shining, 3D glasses in red and cyan sitting crooked on its nose. It has gone deep into its velvet seat, only the eyes are still looking out over the striped tub, both feet are clamped round it, the golden weight on the string has hidden behind the seat. It is eating with fright, very fast, without looking, it is eating itself, there is already a hole in its tummy. The film light flickers on its face, white and golden, the brightest point. The corn kernel in his bow tie is sitting beside it and is holding its paw, he knows the film: now comes the bit with the door. Eye-level three-quarter view, whole creature and its ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet red background.

*Animation and VFX:* The door creaks. POP, the left ear is gone. It is only the postman. It laughs, it had known it all along. The kernel hands it its ear. Behind the postman stands something else. POP.

**Grown**
> Redesign the young rabbit in image 1. Keep it a slim leaping rabbit built from round puffs, with very long soft ears, strong back legs with large feet, two small wings on its shoulders and a thick round collar, and change the rest as described. Clever and dangerous. Three million viewers on the first weekend. Two came out again. A slim rabbit of glowing popcorn leaps straight through a cinema screen, tearing it from top to bottom, and out of the film behind it everything comes along: burning cars, horses, a train, a spaceship, all golden, all in the middle of a jump. Its ears are two long film reels with razor-sharp edges, whirring, the collar pops nonstop, tocktocktock, and each corn bursts in the air like golden fireworks. The small wings are two clapperboards, and when they go shut, something is cut in half. On its shins golden stars, along its feet red carpet unrolls by itself, just quick enough. Over its head hangs the private cloud, black, with a round hole, out of which a projector beam breaks, dazzling gold, the brightest point, and holds the enemy tight. The kernel stands on its nose, one hand up, a tiny megaphone. Low three-quarter view, dynamic pose, whole body, both ears, both wings and the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet red background.

*Animation and VFX:* White: silence in the studio. Grey: sound? Running. Black: the enemy straightens his collar, he cannot help it, he has waited for this for his whole life. Action. He does his own stunts today.

**Apex**
> Redesign the great hare in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic hare built from mighty round puffs, with long ears, two thick curled ram horns, colossal back feet, two small wings, a huge collar and an arc that spans over its back from shoulder to shoulder, and change the rest as described. Huge and overwhelming. When the lights go on, and all the others are already looking for their jackets, it stays sitting. It reads all the names. A hare as large as the old picture palaces of the whole world, of popcorn, golden, cream, butter runs over it like sunlight in heavy drops, it wears a cloak of red velvet that is the curtain, with tassels as large as bells. The curled horns are two giant rolls of film, shining, on which pictures are running, thousands of evenings, first kisses, last trains. The ears are two search beams over the city. Over its back spans the arc of a golden sign with a thousand light bulbs, and on it, in light, it says: THE END, and the last bulb is flickering. In its collar burns the lamp of the projector, warm, white-gold, the brightest point, its beam reaches over all the roofs. In the front row, seat one, sits a corn kernel. Grey bow tie. He has been at every showing for seventy years. He knows the names by heart, and he claps each time. Low camera looking up, three-quarter view, whole body, both horns, both ears and the arc over its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet red background.

*Animation and VFX:* This evening the names do not stop. After the last one comes one more. It is a small one. AND, it says there, as large as a house: THE ONE WHO STAYED SITTING. He reads it. He reads it again. He gets quite warm. Tock, it goes. And very quietly, in the empty hall, seventy years late: pop. He is so beautiful. Everybody stands up. Only the enemy had been filming with his telephone.


### 9.3 Toxic (Banana)
**Hay fever. It is allergic to flowers, to grass, to cats, and, since this morning, to itself.**

**Colours:** pollen lime #C6FF2E, sneeze violet #9A4BE0, itch pink #FF6FA8, hanky white #F2F5E6, swamp dark #18161F.

**Everyday moves:** Idle: ah; ah; ... no. Walk: with a box of tissues; empty. Run: ah, ah, AH. Eat: does not taste anything; could just as well be a shoe; it is a shoe.

**Moment it gains the mutation (30 frames):** There is a flower; it smells at it, politely (1-12); its nose twitches; its eye twitches; its other eye; it breathes in; ah; it breathes in further; aah; lime-green dust comes out of its ears; everybody takes cover; AAAAH (13-18); no; gone; phew; it wipes its forehead; TSCHOOO, violet, all its fur turns inside out, and on the inside it is lime green; it looks at the flower; the flower has got a handkerchief too (19-30).

**Its powers:** Gust becomes the sneeze. One metre distance was recommended. It was a kilometre. Slip Kick and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline, wrapped round the lower half and the sides in thick round puffs, resting on a cushion, and change the rest as described. The shell is of a shiny, sore pink with lime-green speckles, and round it swell thick tufts of yellow-green pollen, dense, round, like overripe mimosa balls, dusting with each breath. It rests on a cushion of crumpled tissues, a whole mountain. The crack runs exactly there where a nose would be, it is red round the edges, glistens, and it twitches; behind it a lime light swells and shrinks, swells, the brightest point, with it a violet haze. A scarf has been wound round it twice, a thermometer is sticking out at the top. It is spring. Everything is in flower, terribly, up to the horizon. In front of it hovers a small bumblebee with a peg on her nose, a doctor's bag, her eyes swollen shut. She is allergic too. To flowers. She is a bumblebee. It was not an easy choice of career. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* Ah, goes the egg. The bee holds her breath. Aah. She takes a step back. She has got it too, now: ah. Both of them: aaaah. They look at each other. Hatch: TSCHOOO. TSCHI. The shell is stuck on the wall opposite. The baby is sitting in a tissue, looks up, sniffs. Bless you, says the bee.

**Baby**
> Redesign the baby in image 1. Keep it a round fluffy ball with two soft upright ears, a small face with huge eyes, two large feet and a string with a small weight tied to one foot, and change the rest as described. Cute and funny. The baby has a cold. It has got it all over. A chubby ball of lime-yellow pollen fluff with violet spots, its nose is bright red, shining, as large as its whole face, both of its eyes are small slits with tears in them, a woolly scarf, both ears have a knot in them. The string with the weight has been wound round a table leg several times, for safety. It is sitting in a tub of hot water with camomile, a towel over its head, and is holding a tissue in front of its nose with both feet: here it comes. Its mouth is wide open, its head is far back, not a sound, it has been like this for a whole minute. All the others are already lying behind the sofa: the cat, the lamp, the sofa. The bumblebee in the doctor's coat is holding her tiny finger under its nose with an outstretched arm, sweat on her forehead. The red-lime shine on its nose is the brightest point. Eye-level three-quarter view, whole creature and its ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* It goes away. They all breathe out. The baby smiles gratefully at the bee. She pulls away the finger. On the finger there is pollen.

**Grown**
> Redesign the young rabbit in image 1. Keep it a slim leaping rabbit built from round puffs, with very long soft ears, strong back legs with large feet, two small wings on its shoulders and a thick round collar, and change the rest as described. Clever and dangerous. The spring has come early this year. It is coming through that wall there. A slim rabbit of whirling pollen bursts through a greenhouse, glass, orchids, flower pots flying, lime-yellow, so bright that it hurts, each puff a burr with small hooks, ears like two giant catkins, dusting, whipping. The collar is a wreath of flowers that are opening their mouths and are all breathing in together. The little wings are two violet leaves, dripping. Its eyes are red-rimmed, narrow, streaming, it cannot see who it is hitting, and that is what makes it so dangerous. Out of its nostrils shoot two jets, violet and lime, turning round one another, and behind it a yellow wave has come up over the town, on which cars are floating, everybody is scratching, even the statues. Between its eyes, there where the itch is, burns a dazzling lime dot, the brightest point. The bumblebee with diving goggles throws tissues. Low three-quarter view, dynamic pose, whole body, both ears, both wings and the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* White. Its head goes back. Grey. Its mouth opens. Black. Nothing. The enemy waits. He leans forward. He would like it to be over with as well. Finally he says, quite carefully: do look into the light. That was a mistake.

**Apex**
> Redesign the great hare in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic hare built from mighty round puffs, with long ears, two thick curled ram horns, colossal back feet, two small wings, a huge collar and an arc that spans over its back from shoulder to shoulder, and change the rest as described. Huge and overwhelming. When this one sneezes, it is a different season. A hare of pollen rises over the hills, as large as the month of May, lime yellow, heavy, each of its puffs an entire field of rape in bloom, willows, birches, their catkins hang from its ears as fringes, violet mist flows between its feet. The curled horns are two gigantic morning glories, wide open, trembling, the small wings are painted petals. The arc over its back is made of tissues, tied together, hundreds of thousands, blowing in the wind like little flags at a summer party, washed white, a few with flowers embroidered on them. Its nose is as large and red as a sunset. There, on the very tip, a lime-white light gathers, buzzing, the brightest point, it has been building up since the winter. The towns have pulled in their chimneys. And there, on the back of the nose, sits a bumblebee, old, with reading glasses, no peg on her nose any longer, and she is sitting on a flower. Low camera looking up, three-quarter view, whole body, both horns, both ears and the arc over its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* I have been thinking, she says. She has a sip of tea. For sixty years we have been trying to hold it in. She looks at the hills, they are still quite empty up there, brown, no one ever gets that far. And what if you just let it out for once? That way. It looks at her. It breathes in the whole spring. She holds on to her hat. When one can see again, everything up there is yellow, blue, red, right up to the snow. Its nose is free. It smells it for the first time. Oh, it says. Then the enemy comes along, with a cat.


### 9.4 Ancient (Noodles)
**Ten thousand years ago somebody lay in the grass and said: that one looks like a hare. Since then it has done its very best.**

**Colours:** first white #F1E9D2, ochre #C98A3D, charcoal #2E2723, sky aqua #55F0E0, grass gold #C9B458.

**Everyday moves:** Idle: holds its shape; it has got a cramp in the left ear. Walk: drifts by very slowly, so that one can see it well. Run: is a duck for a moment; gets a fright; hare again. Eat: a small cloud that looks like a carrot.

**Moment it gains the mutation (30 frames):** It drifts; it is nothing in particular, a cloud, a bit round (1-12); from far below comes a tiny voice: look, a hare; it looks behind it; nobody there; me? It looks at itself; it pushes out a bump, that could be an ear; a second one (13-18); a line of charcoal runs round it, somebody is drawing it, ochre, soot, on stone; aqua light in the line; it holds its breath; it is a hare; it does not want to be anything else, ever again (19-30).

**Its powers:** Gust becomes the shape of whatever the enemy is afraid of. He should not have said it out loud. Slurp and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline, wrapped round the lower half and the sides in thick round puffs, resting on a cushion, and change the rest as described. The shell is of warm, rough rock, ochre and cream, and on it drawings have been scratched, as in a cave: a circle, a circle with two lines on it, a circle with two better lines on it, always more like a hare. Round it swell puffs of cloud, creamy, firm, old like marble, outlined with charcoal. One of the lines is glowing aqua, it is just being drawn, by itself, the brightest point. A hill in high golden grass, the first evening light, mammoths in the distance, quite small. In the grass in front of it lies a vole on her back with a stalk in her mouth, her paws behind her head, a fur round her middle, and she is pointing up with one toe. She is the first one ever to have had time. All the others are hunting. She is looking at the clouds. She has just now had an idea that nobody had before. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* That one, she says slowly, looks like something. The egg holds still. A bit further to the left, she says. It pushes a bump to the left. Hatch: like a hare! she shouts; the rock splits, the whole sky draws in its breath, and out of the crack pushes one ear; a pause; a second one; it looks at her: like this?

**Baby**
> Redesign the baby in image 1. Keep it a round fluffy ball with two soft upright ears, a small face with huge eyes, two large feet and a string with a small weight tied to one foot, and change the rest as described. Cute and funny. The baby is practising. A chubby ball of creamy old cloud with a soft charcoal outline, a painted ochre spiral on its tummy, two ears that are not quite sure about it, a stone with a hole on the string on its foot. It is sitting in front of a lake as smooth as glass and is trying to be a hare. In the reflection it is one. Up here it is at the moment a bit more of a teapot. It is pressing its lips together, its left ear has slid down to its bottom, a third foot has appeared, it is pushing it back in with its paw, plop, it comes out on the other side. Aqua light runs along its outline, and shines the most there where it is thinking the hardest, between its eyebrows, the brightest point. The vole lies beside it in the grass, her head at an angle, and is showing it with her two paws over her own head: like this. Longer. Eye-level three-quarter view, whole creature and its ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* There! It has got it! Two ears, a tail, everything! It does not dare to breathe. A breeze comes. It is a boat. The vole looks at the boat for a long time. That is also good, she says.

**Grown**
> Redesign the young rabbit in image 1. Keep it a slim leaping rabbit built from round puffs, with very long soft ears, strong back legs with large feet, two small wings on its shoulders and a thick round collar, and change the rest as described. Clever and dangerous. You are lying in the grass. You say: that one looks like a wolf. It has heard you. A slim rabbit made of storm-old cloud and rock dust jumps down out of a sky of ochre, and it is changing in the middle of the leap: the front half is still a hare, with long flat ears, charcoal lines crackling round it, but the shoulders are a bison, the back a bull with horns, the tail a whole herd of horses, breaking out of it, hoofs of cloud, eyes of aqua. All painted, thick strokes, handprints in red and white on its flanks, they are clapping. The collar is a ring of sharp rays of light. The small wings are two birds. Its shadow on the rock wall has got six legs, and runs faster than the rabbit. The aqua blaze in its eye, narrow, ancient, awake, is the brightest point. The vole on its neck, her fur flying, is shouting out what comes next: MAMMOTH! Low three-quarter view, dynamic pose, whole body, both ears, both wings and the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* White. A sheep, says the enemy, just a sheep, please. Grey. It thinks about it. The sheep has got very many teeth. Black. The enemy shuts his eyes, he thinks of nothing at all, quickly. That is the worst of all. It has no idea what that looks like. It tries it.

**Apex**
> Redesign the great hare in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic hare built from mighty round puffs, with long ears, two thick curled ram horns, colossal back feet, two small wings, a huge collar and an arc that spans over its back from shoulder to shoulder, and change the rest as described. Huge and overwhelming. Each cloud that you have ever seen was somebody practising. This is the one that could do it. Over the plains of the beginning, golden, without roads, lies a hare which goes from one end of the sky to the other, creamy white like old marble, towering, so quiet and so perfect that the mammoths have stopped and are looking up. The line round it is of soot, drawn with one finger, as long as a river, aqua light glows in it. The curled horns are two spiral shells, in them ten thousand rings. In its fur, puff beside puff, are all the other shapes, only for those who look for a long time: ships, a dragon, a grandmother, a loaf of bread, all sleeping. Over its back, from shoulder to shoulder, an arc of handprints, red, ochre, white, thousands, big ones, tiny ones. In its chest is the spot where it was seen for the first time, an aqua, round light, the brightest point. On the hill, in the grass, there is a hollow, small, exactly as large as a vole, the stalks have never stood up straight there again. Low camera looking up, three-quarter view, whole body, both horns, both ears and the arc over its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* She has not been there for ten thousand years. It still drifts over every afternoon, holds quite still, a bit further to the left. Nobody looks up, everybody has got something in their hand. Today somebody has fallen over in the grass, a small somebody, who stays lying there on his back. He looks. He looks for a long time. He lays his head at an angle. Look, he says, although nobody else is there: a hare. All over the sky the charcoal line gets wet. Then the enemy says: that is only water vapour.


### 9.5 Frozen (Ice Cream)
**Half past six in the morning. It is snowing. The radio says it: no school today.**

**Colours:** snow #FFFFFF, morning blue #8FC9FF, night #14275C, mitten red #F23B4C, thermos orange #FFA04A.

**Everyday moves:** Idle: snows; quietly; so that nobody clears it away. Walk: right through the middle, where nobody has been yet. Run: with a sledge; uphill as well. Eat: pancakes; at eleven; in pyjamas.

**Moment it gains the mutation (30 frames):** It is dark; an alarm clock; it does not want to; it looks out of the window (1-12); one flake; it looks at the clock; one flake is not enough; it presses its nose against the glass, please, please, please; two; three; a hundred; it is coming down like out of a sack (13-18); it is itself white now, thick, up to its ears, mittens, a bobble hat; everything outside is round; the radio crackles; it holds its breath; CLOSED, it says; it goes through the ceiling (19-30).

**Its powers:** Gust becomes a snowball fight against the whole school. The school has got very good arms. Frost Jab and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline, wrapped round the lower half and the sides in thick round puffs, resting on a cushion, and change the rest as described. The shell is of blue ice with frost flowers, and round it lies thick new snow in high, round, untouched puffs, on which not a single step can be seen. A red bobble hat has slipped over the top. It sits on a roof, on the ridge of a school, in the dark before the dawn, all the windows are black, the yard is one single smooth white blanket. Out of a crack falls a warm orange-white light with a cyan edge like out of a kitchen, the brightest point, it is snowing out of it, upward, quite secretly. The hands of the clock on the tower: just before eight. Next to it hangs a small old brass bell under a little roof, with arms and a scarf. It is his job to ring in a moment. He has never been late. He is looking down at the yard. He looks at the egg. The egg puts a mitten on his clapper. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Three. Two. One. The bell swings. Mmpf. He tries again. Mmpf. Oh, he says. What a pity. He is smiling so much that he cracks. Hatch: from all the houses at once: HOORAAAY, the snow slides off the roof, wooomf, right into the yard, and right at the bottom out of the heap look two ears.

**Baby**
> Redesign the baby in image 1. Keep it a round fluffy ball with two soft upright ears, a small face with huge eyes, two large feet and a string with a small weight tied to one foot, and change the rest as described. Cute and funny. The baby has got one whole day. A chubby ball of new snow, blue in the shadows, red bobble hat, red mittens on its ears, much too large a scarf, cheeks red from the cold, on the string on its foot hangs a wooden sledge. It wants to do everything, all at once, before it is over: it has half a snowman under one paw, the snowman is holding the other half, in its mouth a mug of cocoa, skates on, one on its foot, one on its head, a snow angel is stuck to its back, and it has got its tongue out to catch the big flake, that one there, the very fat one, which is tumbling down, sparkling, white and cyan, the brightest point. Behind it the snow has been trodden with a thousand tracks, all of them its own. The little brass bell sits on the sledge under a blanket, sunglasses, a hot-water bottle. It is his first day off since 1911. Eye-level three-quarter view, whole creature and its ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* The flake lands. It closes its mouth, its eyes. It tastes of nothing, but of the best nothing there is. When it opens its eyes, there it is: Monday. The bell gives a small cough: it is only ten o'clock.

**Grown**
> Redesign the young rabbit in image 1. Keep it a slim leaping rabbit built from round puffs, with very long soft ears, strong back legs with large feet, two small wings on its shoulders and a thick round collar, and change the rest as described. Clever and dangerous. On this side of the yard: you. On the other: it. Nobody has said start yet. A slim rabbit of hard-packed snow and blue ice jumps over the wall of a snow fort with battlements, flags, scarves in the wind, its ears are two catapults, bent back, on each a ball of ice as large as a wardrobe, the collar is a belt of snowballs, neatly rowed, hundreds, its feet are sledge runners that cut the ground open in two gleaming lines. The small wings are two shovels. Behind it, over the edge, rises the whole school: caps, goggles, red noses, saucepans as helmets, all arms back. In the dark sky hangs an avalanche from the gymnasium roof, about to come down. Its private cloud is black, and in it a cyan-white crystal is turning, spinning faster, with six points, dazzling, the brightest point. On a pole swings the little bell, he has got to give the signal, he has taken his mitten off. Low three-quarter view, dynamic pose, whole body, both ears, both wings and the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* White. The enemy is making a ball. It is falling apart, he has only got thin gloves. Grey. He looks up. So many. Truce? he asks. A small girl right in front looks at the hare. The hare looks at the girl. Black. DING.

**Apex**
> Redesign the great hare in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic hare built from mighty round puffs, with long ears, two thick curled ram horns, colossal back feet, two small wings, a huge collar and an arc that spans over its back from shoulder to shoulder, and change the rest as described. Huge and overwhelming. Once in every childhood there is that one day on which it does not stop. A hare of snow lies round a small town, as high as the hills, which are its back, round, soft, blue in the first light, no track runs over it. Its breath is quite quiet, and with every breath it is snowing, in thick, slow flakes, each large as a hand. The ram horns are two frozen waves of snow, curled, with icicles, lanterns hanging in them, warm orange. The ears lie across the roads: closed. The small wings cover the railway: closed. Over its back, from shoulder to shoulder, glitters an arc of ice needles, white, cyan, a halo round a sun which is only just coming up behind it, and there where it stands lies the brightest point, everything begins to sparkle at once, millions. In all of the windows are noses. And on the roof of the old school, which has been closed for a long time now, for good, hangs a small brass bell. Green at the edge. There is nobody there whom he could call. Low camera looking up, three-quarter view, whole body, both horns, both ears and the arc over its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* He counts the flakes. That is something to do. Then he hears it: steps, squeaking, heavy ones, slow. Old people are coming up the hill, with sticks, bobble hats, one is pulling a sledge behind him. They stand in the yard. Nobody dares to, it lies there so smoothly. They look up at him. He gets so hot. He throws off his snow: DING, DING, DING. Break! And then they run. By the time the enemy gets there, they have already built the wall.


### 9.6 Mecha (Hot Sauce)
**The Cloud. It has got all of your photographs. That one as well.**

**Colours:** server grey #46505E, cloud cyan #33E3FF, warning red #FF3B47, casing white #EEF3F8, cable black #15191F.

**Everyday moves:** Idle: a little circle turns. Walk: loading; 99 per cent. Run: 99 per cent. Eat: storage almost full; would you like to buy more tummy?

**Moment it gains the mutation (30 frames):** It is drifting along, a harmless cloud; somebody throws a photograph up to it (1-12); it catches it; how nice; a second one; four thousand; holiday, cat, cat, thumb, cat; it does not know where to put it all; flaps open in its fluff, drawers, drives, blinking, cyan (13-18), cables plug themselves in, fans start up, whrrrr, its ears are aerials now; it has seen everything; it looks at us; it remembers our haircut from back then (19-30).

**Its powers:** Gust becomes an upload. The enemy is a file now, a very small one. He is called NEW FOLDER (7). Pepper Burst and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline, wrapped round the lower half and the sides in thick round puffs, resting on a cushion, and change the rest as described. The shell is of white, smooth casing with vents and tiny lamps, and round it swell puffs of cloud made of rounded server boxes, stacked, humming, soft in shape, hard to the touch, little cyan lights run over them. It rests on a cushion of coiled cables. In front, in the crack, a small ring is turning, cyan-white, the brightest point, and under it a bar, almost full: 99%. Behind it a sleepy eye. It has been standing there like that since last spring. In front of it on a camping chair, a rug over its knees, sits a floppy disk, a square, blue, elderly one with a metal shutter and spectacles. He has got a number in his hand. He holds one point four megabytes, he is full, he is carrying one single thing in there and would like to hand it in to be looked after, so that it does not get lost. Everybody has walked past him: is that the save button? Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* 99, says the bar. He nods, he has got time. 99. He offers it a peppermint. 98, says the bar. Hatch: ping! All the lamps go to cyan, all the fans take a deep breath, the boxes fold away like a flower, and there sits the baby: hello! Your session has expired.

**Baby**
> Redesign the baby in image 1. Keep it a round fluffy ball with two soft upright ears, a small face with huge eyes, two large feet and a string with a small weight tied to one foot, and change the rest as described. Cute and funny. The baby has saved everything. It only does not know any more where. A chubby ball of white round boxes with small lamps, two ears like aerials with a red light, cyan eyes in which a little circle is turning, a plug hangs from the string on its foot, it is not in. Somebody had only wanted to have the one picture: grandma, at the lake. It has opened all its drawers to look for it, and now it is standing in the middle of eleven thousand photographs flying about, up to the ceiling, cats, feet, soup, a car park, a car park, a car park, and it is holding one up with both paws, beaming, so sure: here! It is a thumb. A very big one. In the background, behind the thumb, quite small, there is a grandma. The floppy disk is standing on tiptoe next to it, and has got his glasses pushed up. The cyan flash of the photo in its paws is the brightest point. Eye-level three-quarter view, whole creature and its ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* It looks at the picture. It takes hold of the thumb and pulls it to one side, very gently. That does not work. It pulls. It works. There she is. She is waving.

**Grown**
> Redesign the young rabbit in image 1. Keep it a slim leaping rabbit built from round puffs, with very long soft ears, strong back legs with large feet, two small wings on its shoulders and a thick round collar, and change the rest as described. Clever and dangerous. It has found a picture of you. From the school play. You were the tree. A slim rabbit of white and grey steel boxes shoots down out of a dark sky, trailing black cables, fans howl in its flanks, cyan light runs through it in waves. Its long ears are two arms with sockets, sparks between them, its collar is a ring of screens, and on each one is the enemy: asleep, with spinach in his teeth, singing into a hairbrush, dancing with a broom. The little wings are two solar panels, sharp-edged. Small red lamps blink: SHARING. Its feet have flattened the entire town into a grid, houses into tiles, people into small round profile pictures, all of them have turned their heads. From its private cloud, black, humming, angular, falls a cyan-white beam with a pointer at the end, the brightest point, it is hovering over a button: SEND TO ALL. The floppy disk holds on tightly to an ear. Low three-quarter view, dynamic pose, whole body, both ears, both wings and the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* White. Are you sure? Grey. The enemy shouts: NO! CANCEL! He is pressing everything. Black. Did you mean: yes? The bar runs. 97. 98. 99. It stops. All eight billion lean forward.

**Apex**
> Redesign the great hare in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic hare built from mighty round puffs, with long ears, two thick curled ram horns, colossal back feet, two small wings, a huge collar and an arc that spans over its back from shoulder to shoulder, and change the rest as described. Huge and overwhelming. It remembers everything so that you may forget. A hare of white, round towers floats above the nightly Earth, as large as a continent, millions of boxes, stacked into mighty clouds, soft in the light, cyan veins of glass fibre pulse in it, and out of it, like rain, only upward and downward at the same time, fine lines are falling, one to each window. The ram horns are two coiled cables as thick as rivers, the ears two radio masts, red lamps on their tips, for the planes. The small wings are its own first ones, from when it still had only one drawer. Over its back spans an arc, a loading bar, cyan, nearly closed, 99 per cent, for years now. Its large face is tired and mild. In its chest one drawer stands open, a tiny one, old-fashioned, square, and light comes out of it, white and warm, the brightest point. Before it stands a floppy disk on the tip of its paw, yellowed, the label can hardly be read. He has got his shutter pushed to one side. He is a bit embarrassed. Low camera looking up, three-quarter view, whole body, both horns, both ears and the arc over its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* It is not much, he says. It is only the one. They have all got so many now. It takes it out as one takes a chick out of a nest. It is a very small picture, made of large squares, sixteen colours: two people on a sofa, a baby in between. All three are laughing. The baby had grown up, and had looked for it for thirty years. The bar on the back moves. One hundred. All the lines go quiet, and the picture falls through the night, very slowly, into a single window. Then it says: storage full. The enemy has uploaded a film about himself.


### 9.7 Voidtouched (Sushi)
**You are counting sheep. Forty-one. Forty-two. Forty-three was not a sheep.**

**Colours:** midnight wool #0A0912, dream violet #42286B, eye magenta #FF2E9A, fence bone #E4DCEB, pillow grey #8C84A0.

**Everyday moves:** Idle: stands in the queue with the others; is a bit taller. Walk: jumps over the fence; does not come down on the other side. Run: jumps the queue. Eat: grass; it is chewing the wrong way round.

**Moment it gains the mutation (30 frames):** It is tired; it lies down; one sheep jumps over it; two; three (1-12); it counts along, its eyes are closing; thirty; it gets dark at the edges; black wool runs up its legs, warm, thick; forty-one, forty-two (13-18); it is its turn; it had not even known that it was standing in the queue; it runs up, jumps, and in the air, right over your bed, it stops; turns its head to you; its eyes go open; you had stopped counting (19-30).

**Its powers:** Gust becomes number forty-four. The enemy has not seen it yet. But he has just counted it. Blade Roll and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline, wrapped round the lower half and the sides in thick round puffs, resting on a cushion, and change the rest as described. The shell is of night-blue black, smooth as a pebble, and round it swells wool, tight, black, violet at the tips, in round firm curls, and it lies on a large, crumpled, grey pillow. A little tag hangs on it: 43. In the middle of the wool two eyes are shut, only a magenta line under the lids, dazzling, the brightest point, they are smiling. A meadow in the moonlight, a white fence that begins nowhere and does not end anywhere. In front of it stand sheep in a long row, white, fluffy, numbers on their backs, all of them looking straight ahead, very stiff. The last one in the row is a small one, 42, with a nightcap. He is a professional, he has done this for years: run-up, jump, next. He has never turned round. But since a moment ago somebody has been breathing on his neck. He pulls the cap lower over his ears. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Forty-one jumps. He moves up. Behind him something moves up as well. It squeaks a bit. He whispers: what number are you? It is quiet. Yes, says something. Hatch: he jumps; and while he is in the air he hears behind him how the fence creaks, although nothing is touching it; and when he lands, there are two in front of him.

**Baby**
> Redesign the baby in image 1. Keep it a round fluffy ball with two soft upright ears, a small face with huge eyes, two large feet and a string with a small weight tied to one foot, and change the rest as described. Cute and funny. The baby would like to be allowed to play too. A chubby ball of black wool with a violet shimmer, big round magenta eyes, it has tied some white cotton wool round itself with a string, very badly, on its head sits a cotton-wool ball, on its back a piece of paper with a number, back to front. A small black moon hangs from its foot. It is standing in the queue. Baa, it is saying. It has practised. It does not sound like that at all. All the sheep are looking straight ahead and have got very big eyes. It is so excited, it is its turn next, it is hopping on the spot, and with each hop everything round it goes dark for a moment, and the grass is on top. Little 42 has turned round, all his wool is standing on end. He sees the string. He sees the bow. Somebody has tried so hard with that bow. The magenta light of its hopeful eyes is the brightest point. Eye-level three-quarter view, whole creature and its ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* 42 swallows. He puts the cotton-wool ball straight. Knees bent, he says, and do not look at the sleeper. It nods. It runs up. It jumps, it is wonderful, much too high. It looks at the sleeper.

**Grown**
> Redesign the young rabbit in image 1. Keep it a slim leaping rabbit built from round puffs, with very long soft ears, strong back legs with large feet, two small wings on its shoulders and a thick round collar, and change the rest as described. Clever and dangerous. You cannot fall asleep if it is there, and you cannot wake up. You had better go on counting. A slim rabbit of black wool jumps across an endless white fence, and in the leap it is getting longer and longer, one no longer sees its back legs, the ears like two torn strips of night, below it lies a bed, tiny, somebody in it has pulled the blanket up to his nose. The collar is a cloud of numbers, bone white, tumbling, wrong ones, seven with too many corners. The small wings are the shadows of two hands on a wall. Every sheep it has jumped over is lying on its back asleep, with a very odd smile. Its private cloud is black, only an eyelid opens in it, slowly, and behind it glows hot magenta, the brightest point, and the light falls on to the bed, exactly in the shape of a door. 42 is hanging on to its tail with his teeth, braced, his nightcap over one eye. Low three-quarter view, dynamic pose, whole body, both ears, both wings and the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* White: forty-four, whispers the enemy. Grey: forty-five. Black. His lips are trembling. What comes after forty-five? He has known it for his whole life. It bends down, quite close, wool in his face, warm. Me, it says.

**Apex**
> Redesign the great hare in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic hare built from mighty round puffs, with long ears, two thick curled ram horns, colossal back feet, two small wings, a huge collar and an arc that spans over its back from shoulder to shoulder, and change the rest as described. Huge and overwhelming. Whoever counts for long enough gets to it. It is the last number. Behind the end of the fence, where all the sheep lie down, stands a hare of black wool, as high as sleep, soft, towering, violet dreams move in its curls like fish beneath ice: a staircase, a train without rails, a house in which one had once lived. The ears hang down as curtains to the left and right of the world. The ram horns, bone white, curl inward and never stop, whoever follows them with his eyes begins to yawn. Over its back an arc spans from shoulder to shoulder, it is the fence, and over it sheep are jumping, tiny, white, one after another, into its wool, and there they stay. Its eyes are half shut, two magenta crescents, very tired, very gentle, the brightest point. Before it on the grass stands an old sheep in a nightcap, grey, 42 on his back, almost worn off. He has got everybody to sleep. Every night, for fifty years. He himself has never slept yet. When he shuts his eyes, he always sees only the back of 41. Low camera looking up, three-quarter view, whole body, both horns, both ears and the arc over its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The great one looks at him. It is quiet, everybody is asleep. It lifts one paw, as large as a hill, and clumsily, like a baby that has practised it once, it jumps over the fence. For him. One, says the old one, astonished. It comes round again. Two. It jumps so badly. It is looking at him all the time to see whether it is working. Seven, he mumbles. Eigh. The nightcap slides down over his eyes. It lies down round him, like a wall. Then somebody's telephone rings, the enemy's, right loud. All the magenta eyes open.


### 9.8 Cosmic (Pizza)
**And now the weather for the universe. Tomorrow: scattered planets. In the evening it may come to a sun.**

**Colours:** studio navy #111A4D, forecast cyan #58E2FF, star white #FFFFFF, tie rose #FF86C2, sun gold #FFD35C.

**Everyday moves:** Idle: waits for its cue; straightens its tie. Walk: along the map; stands in front of Andromeda. Run: a front is coming through. Eat: a little sun with a face; from the magnetic board.

**Moment it gains the mutation (30 frames):** It is hanging about in the dark; somebody shouts: ten seconds! (1-12); it looks round; a comb goes through its fluff, powder, a tie, a small microphone; its fur is full of stars, navy, with sparks, spiral nebulae roll up in it like small lows (13-18); behind it a map lights up, as large as everything; three, two, one, a red lamp; it has not got any idea; it smiles; good evening, it says, and points at something (19-30).

**Its powers:** Gust becomes a cold front with meteor showers. It did say so. For yesterday. Cheese Wall and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline, wrapped round the lower half and the sides in thick round puffs, resting on a cushion, and change the rest as described. The shell is of deep navy blue with fine glowing lines on it as on a weather map, arrows, circles, a tiny H, a tiny L, and round it swell puffs of star mist, firm, round, blue, rose, with sparks. It rests on a cushion of cloud with a ring round it like a small Saturn. Over it hang, on threads, the magnetic symbols for the evening: a sun, a galaxy, a cloud with stars falling out of it. In the crack a small sun is just rising, white, cyan at the edge, the brightest point, with a face that is still yawning. In front of it, on a stepladder, stands an old thermometer, a retired one, thin, glass, with a red bulb as a belly and a cardigan, and he is tapping on the shell with one finger, the way one taps on a barometer. He has been in weather for forty years. He has never yet been right. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Tap, tap. The H turns into an L. He writes it down: dry. A drop falls on to his notepad. Dry, he underlines it. Hatch: a gong; the map flips over, a storm of small stars, papers fly about, and in the middle of the picture hovers the baby with a tie on, upside down, and says very seriously: later on it will be later on.

**Baby**
> Redesign the baby in image 1. Keep it a round fluffy ball with two soft upright ears, a small face with huge eyes, two large feet and a string with a small weight tied to one foot, and change the rest as described. Cute and funny. The baby is on the air! A chubby ball of navy star mist with sparks in it, its ears are two long wisps with small comets on the tips, a tie as long as itself, a tiny microphone, from its foot hangs a little moon. It is standing on three telephone directories in front of the gigantic glowing map of the universe, and it has mixed the symbols up. The sun is stuck on its own nose. The Milky Way is hanging upside down. It is holding the last magnet, a black hole, and has just noticed that it does not hold on the board, the board holds on to it: everything has begun to slide toward it, the arrows, the H, the L, its tie, its smile has stayed where it was, very wide, teeth together, for the camera is running. The thermometer is standing beside the picture, and is making signs to it: go on talking. The sun on its nose, white and gold, is the brightest point. Eye-level three-quarter view, whole creature and its ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Its feet lift off. As you can see, it says, it is getting windy. Its left ear disappears. Put something warm on. The camera disappears. All over the universe people put something warm on. It is the first forecast that has ever been right.

**Grown**
> Redesign the young rabbit in image 1. Keep it a slim leaping rabbit built from round puffs, with very long soft ears, strong back legs with large feet, two small wings on its shoulders and a thick round collar, and change the rest as described. Clever and dangerous. We interrupt this programme for a severe weather warning. The severe weather would like to say a few words itself. A slim rabbit of storm-blue star mist leaps out of a weather map toward us, the map bursts, arrows in cyan shoot out of it, real ones, steel hard, in swarms, and the circles of the lows have begun to turn, each a hurricane with a galaxy as its eye. Its long ears are two tails of comets, hissing, the collar is a ring of planets like hailstones, ice, rings, craters. The small wings are two isobars, bent like bows. On its feet it is wearing two moons, and wherever they land, there is a new sea. Its tie flaps over its shoulder like a rose-coloured blade. The private cloud over it, black, is raining stars, dazzling, thick as arms, straight down, white with a cyan edge, the brightest point. The thermometer rides on its neck, his red belly has risen up to his forehead: PLEASE STAY AT HOME! Low three-quarter view, dynamic pose, whole body, both ears, both wings and the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* White: bright spells. Grey: the enemy looks for his umbrella. Black: he puts it up. It has got a hole in it, there is a sun in the hole. In places, it says, in quite a friendly way, and points at him with the stick. In one place.

**Apex**
> Redesign the great hare in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic hare built from mighty round puffs, with long ears, two thick curled ram horns, colossal back feet, two small wings, a huge collar and an arc that spans over its back from shoulder to shoulder, and change the rest as described. Huge and overwhelming. Before anything at all began, it had said: tomorrow nothing much. Since then it has been rather careful. A hare of star clouds, larger than the galaxies, which it is wearing in its fur like snowflakes, stands in the dark and has one paw raised: it is showing us something. Navy blue, violet, rose, mighty towers of mist, in them lightning that takes a thousand years, new suns glow through. The ram horns are two spiral nebulae, star white. The ears are two long solar winds, waving, the small wings two crescents. Over its back, from shoulder to shoulder, stands an arc, on it, in order, all of the days: one sees them quite small, with a sun, with a cloud, with a sun. The last few are blank. In front of its chest it is holding one single symbol, a round, white-golden one with a cyan edge, the brightest point, it does not know yet where to put it. On the edge of the map sits a thermometer, his glass has a crack in it. He is quite cold. He has got his cardigan done up to the top. Low camera looking up, three-quarter view, whole body, both horns, both ears and the arc over its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Your forecast for tomorrow, please, the red lamp is lit. It looks at the cracked glass. It does not look at the map, it knows what is on it. It lays its paw over it. Tomorrow, says the greatest voice there is, will be nice. All day long. Especially there, at the edge. And it takes the sun and puts it down beside the old one, quite close. His red line climbs. One degree. Three. Twenty-one. Well, well, he says, and undoes a button: for once I would have said just the same. The enemy has planned a picnic.


### 9.9 Prismatic (Energy Soda)
**A balloon animal. Squeak, squeak, twist, done. Please do not hug it. Everybody wants to hug it.**

**Colours:** red #FF2740, orange #FF8A1C, yellow #FFE21F, green #16D765, blue #1F8AFF, violet #A238FF, white #FFFFFF.

**Everyday moves:** Idle: squeaks; has moved by a finger's breadth on its own. Walk: boing, squeak, boing. Run: somebody has undone the knot. Eat: very soft things; nothing with corners.

**Moment it gains the mutation (30 frames):** Fff; fff; fff; somebody is blowing it up (1-12); one ear, red; twist, squeak; the other, yellow; a leg, green, twist; blue; violet; it is getting tighter and tighter, shinier, it can see its own face in its foot (13-18); fff; careful; fff; that will do; one more; everybody puts his fingers in his ears; a knot, squeeeak, done; it does not burst; it looks at us, glossy, full to the brim; and then somebody comes round the corner with open arms: a cactus (19-30).

**Its powers:** Gust becomes the balloon that has slipped out of somebody's fingers: PFFFRRRRT, eleven loops, all colours, last stop: the enemy's nose. Sugar Rush and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline, wrapped round the lower half and the sides in thick round puffs, resting on a cushion, and change the rest as described. The shell is a big, tight, shiny white balloon, and round it wind long thin balloons in pure colours, red, orange, yellow, green, blue, violet, twisted together to thick round puffs, so tightly that they squeak, light mirrors itself in each as a small window. It rests on a cushion of folded party blowers. At the front there is a knot, and the light collects in it, white, bursting, the brightest point, one hears it: fff. Behind the skin two round eyes, pressed quite flat against it. Confetti, a fairground in the evening. In front of it stands a small cactus in a pot, in a bow tie. He has got a bunch of flowers in his hand, they are all hanging, for he has stood there for so long. He has wrapped himself in bubble wrap. He has put a cork on each prickle, one hundred and eleven corks. He would only like to say hello. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* He takes a step. Plop, a cork. He stops. He puts it on again. He takes a step. Plop, plop. Hatch: the knot undoes itself, PFFFRRRT, the shell flies off through the tent, over the big wheel, back again, and there sits the baby, glossy, twisted out of six colours, sees him, throws its arms wide: SQUEAK! The cactus takes one very big step back.

**Baby**
> Redesign the baby in image 1. Keep it a round fluffy ball with two soft upright ears, a small face with huge eyes, two large feet and a string with a small weight tied to one foot, and change the rest as described. Cute and funny. The baby loves everybody, and that is why it is living so dangerously. A chubby ball of tight shiny balloons, tummy red, ears yellow and blue, feet green, cheeks orange, tail violet, all pure, with white lights on them, a tiny lead weight on the string. It is bouncing through the world with its arms out. It has already hugged the cat, gone well, the hedgehog, gone well, he had curled up the other way round out of fright, and it is just bouncing in slow motion toward the next one, eyes shut with joy: it is a sewing kit. All round it things are being cleared away in panic: a fork is being bent, a rose is biting off its own thorns, the cactus in his bow tie has thrown himself across the room with a cushion in front of him, flying, horizontal, noooo. The white star of light on its red tummy, exactly there where the needle is pointing, is the brightest point. Eye-level three-quarter view, whole creature and its ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The cushion. In between. Phew. The baby opens its eyes, hugs the cushion, the cactus is behind the cushion. It is the first time that anybody has hugged him. Something goes: fff. Very quietly. It has got a plaster on now. It shows it to everybody.

**Grown**
> Redesign the young rabbit in image 1. Keep it a slim leaping rabbit built from round puffs, with very long soft ears, strong back legs with large feet, two small wings on its shoulders and a thick round collar, and change the rest as described. Clever and dangerous. Three hundred metres long, twisted out of one piece, and somebody is still pumping. A slim rabbit of glossy bursting balloons bounces off the front of a tower block, which gives way like rubber, and shoots back, squeaking so shrilly that glasses crack, ears of red and yellow whipping, legs green and blue, back orange, collar violet, every colour pure, so tight that light bursts on it in sharp stars. Out of its collar whole animals are being twisted while it flies, squeak, twist, squeak: a blue tiger, a yellow shark, a red T. rex, a green sausage dog, all with shiny teeth, and they are biting. The small wings are two balloon swords, crossed. A knot at the end of its tail has just undone itself, and white, whistling air shoots out of it, the brightest point, and drives it forward like a rocket. The cactus stands in a catapult behind it, without corks, without bubble wrap, one hundred and eleven prickles, helmet on: he is plan B. Low three-quarter view, dynamic pose, whole body, both ears, both wings and the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* White: pfff, the enemy laughs, it is only air. He holds up a pin. Grey: it has seen the pin. It gets larger. It comes quite close. Black: do it, then, says its look. The enemy has a think about how much air that is.

**Apex**
> Redesign the great hare in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic hare built from mighty round puffs, with long ears, two thick curled ram horns, colossal back feet, two small wings, a huge collar and an arc that spans over its back from shoulder to shoulder, and change the rest as described. Huge and overwhelming. In every hall at the end of each party there is one balloon left that has not gone down. A hare of balloons hovers over a town square in the first light, as high as the cathedral, twisted out of giant shining sausages and balls, red, orange, yellow, green, blue, violet, not a scratch, the whole town, upside down, tiny, colourful, is reflected in each. The ram horns are two spirals like lollipops, tight as a drum, the ears lean on the clouds. The small wings flutter, squeaking. Over its back stretches an arch of ten thousand balloons, sorted by colour, tugging upward, it is hovering on it. Ropes run down to the ground, nobody is holding them any more. In its chest, in the big white one, all the breath is glowing that has ever been blown into birthday balloons, white, warm, with every colour at its edge, the brightest point. And below on the empty square, among the confetti and the paper cups, stands a cactus, in a pot, in a bow tie. He is keeping his distance. He has always kept his distance, exactly eleven metres. He has marked it with chalk. Low camera looking up, three-quarter view, whole body, both horns, both ears and the arc over its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* It has got smaller lately. One hardly sees it. A bit wrinkled, there at the ear. He has seen it. He knows it better than anybody. He looks at the chalk line. And today it comes down, squeak by squeak, right up to him, it is soft enough now. It lays both arms round him. Not a single thing happens. All the corks fall over. So that is what it is like, he thinks. They stand there until evening. On the next morning somebody comes with a pump: fff. It is the birthday of the enemy.


### 9.10 Celestial (Dragon Fruit)
**The warmest place in the bed. It is exactly under you. Five more minutes.**

**Colours:** quilt white #FFFDF4, morning gold #FFDF8E, sleepy blue #B3D8F6, cheek rose #FFC9D1, toast #EBC08A.

**Everyday moves:** Idle: mmmh. Walk: with the blanket round its shoulders. Run: back again; it had only been to the toilet. Eat: breakfast in bed; crumbs; it is sorry about it; not really.

**Moment it gains the mutation (30 frames):** Somewhere it is morning; it is cold out there; it looks for a place, turns round once, twice (1-12); there, that is it; it sinks in; it gets warm, first the feet; a quilt, white and golden, thick as a cloud, sinks down on to it from above, tucks itself in at the sides (13-18), two small wings pull it up to the chin; a ring of light, dimmed; it yawns; everybody yawns; you as well now; it lifts up one corner: come on, there is still room (19-30).

**Its powers:** Gust becomes a very long yawn. The enemy yawns too. He sits down for a moment. The battle is on Thursday. Dragon Breath and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline, wrapped round the lower half and the sides in thick round puffs, resting on a cushion, and change the rest as described. The shell is white and golden, soft shining like an alabaster lamp at the bedside, and round it swell thick quilts and pillows, round, firm, plump, with small golden stitches, in a carved wooden bed among the clouds. It has been tucked in up to the tip. From a fold falls warm, honey-coloured, white-gold light, the brightest point, and a paw is hanging out of it, exactly the one foot that always has to hang out. Slippers stand in front of it. On the bedside table stands an alarm clock, a round one, golden, two bells on his head, little legs, and he is holding on to the small hammer with both hands with all his strength. It is one minute to seven. He was made to do this. Nobody has ever asked him whether he likes it. Every morning he sees how they are lying there, and every morning they look at him like that. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* Tick. He pulls at the hammer. Tick. It is trembling. He bites into it. Seven. Rrr, he whispers. Rrr. Hatch: a yawn, a very large one, all the quilts lift, golden, warm, feathers, and in the hollow lies the baby, all crumpled from sleeping, blinks at him, lifts the blanket and moves over a bit.

**Baby**
> Redesign the baby in image 1. Keep it a round fluffy ball with two soft upright ears, a small face with huge eyes, two large feet and a string with a small weight tied to one foot, and change the rest as described. Cute and funny. The baby is awake. It is only not showing it. A chubby ball of white quilt with a golden seam, two ears like pillow corners, one bent, pillow creases on its cheek, tiny wings, a halo that has slipped over its eyes like a sleeping mask, a golden hot-water bottle on the string on its foot. It has rolled itself up in the blanket like a pancake, only the feet are looking out at the bottom and the tip of its nose at the top. Four angels are pulling at the end of the blanket, feet against the bed frame, heave, it is not giving way by an inch, it is snoring: rrr, puh, rrr, and it is looking at us with one eye: psst. The alarm clock is lying beside it under the pillow, very stiff, very guilty, he has got a sock over his bells. He put it on himself. A ray of morning sun, gold and white, on the tip of its nose, is the brightest point. Eye-level three-quarter view, whole creature and its ears in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* Pancakes! calls somebody from below. Silence. The nose twitches. The blanket falls together, empty. The angels are lying on the floor. The clock is still lying there. He has never lain down before. So that is what it is like.

**Grown**
> Redesign the young rabbit in image 1. Keep it a slim leaping rabbit built from round puffs, with very long soft ears, strong back legs with large feet, two small wings on its shoulders and a thick round collar, and change the rest as described. Clever and dangerous. Whoever wakes up a child here has got to deal with it first. A slim rabbit of white quilts and gold leaps over a ridge of pillows, the blanket streaming from its shoulders as a cloak, a mile long, golden tassels cracking like whips, the ears two bolsters, swung back, the collar a storm of feathers that are standing in the air like a thousand white blades. The small wings are wide open, the halo is glowing. In front of its feet everything is breaking up that is loud: pneumatic drills, trumpets, a leaf blower, and a rooster is raising both wings to surrender. And behind it, there where the cloak hangs down, it is quite still, there a row of little beds stands in golden half-light, small feet, a teddy. Its eyes are narrow and not in the least sleepy. In its private cloud, black velvet, burns a white-golden star like a night light, the brightest point. The alarm clock sits on its shoulder, he is holding his finger to his lips. Low three-quarter view, dynamic pose, whole body, both ears, both wings and the feet in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* White: the enemy breathes in. He has got a tuba. Grey: he puts it to his mouth. Black: he hears it behind him, very soft, very near: psst. In his tuba there is a pillow. And his knees are so heavy.

**Apex**
> Redesign the great hare in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic hare built from mighty round puffs, with long ears, two thick curled ram horns, colossal back feet, two small wings, a huge collar and an arc that spans over its back from shoulder to shoulder, and change the rest as described. Huge and overwhelming. In the morning, when it is still dark, and you turn round once more, and it is just right, everything: that is where it lives. A hare of quilts and clouds has lain down round the whole world, white, golden from the first sun, which has only got as far as its ears. Hills of pillows, valleys of soft folds, golden stitches run over it like country roads. The ram horns are two rolled bolsters with golden cords, the little wings are tucking in a mountain range at the edge. Over its back, from shoulder to shoulder, bends an arc of morning light, still quite pale, and it is holding it down with one paw, gently: just a moment. Its eyes are shut, it is smiling. In the crook of its arm, exactly in the middle, is the place, a hollow, warm, white-golden, the brightest point, it belongs to whoever needs it the most. On the edge of the world, on his small bedside table, stands an alarm clock, his gold worn away, he has woken everybody up, every day, for a hundred years, for school, for the trains, for the bread. He was the first one up each day. He is so tired that he is going wrong. Low camera looking up, three-quarter view, whole body, both horns, both ears and the arc over its back in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* Seven, he says, or eleven. The hand slips from the hammer. The great paw comes, picks him up, lays him in the hollow, tucks him in, right up to the bells. But who, he murmurs, who is going to. It draws in a breath, looks at the sun, looks at all the windows. And lets go of the arc. It gets light. Quite slowly, nobody gets a fright. All over the world people wake up on their own, stretch, have slept well. Five more minutes, it says to him. The enemy has been allowed to sleep in as well. That is why he is late.


## 10. Build notes
- **Order:** normal Apex, Grown, Baby, Egg first, then mutations. No image, no model: I need your picture of each one before I build it.
- **Rig:** the same `Master_Hopper` as 012 and 014. Nothing new to make. This is the only one of the three that has wings in its normal look; they are small and only whir.
- **Puffs are balls:** build the body from about 12 large rounded puffs grown together into one closed surface, not from single hairs and not from see-through layers. Each puff gets one main bone, with soft weights only at the seams.
- **Model:** 3D shape from your `_Clean` image, cleaned in Blender to the triangle limits in section 2, painted texture plus a glow map for the collar and the horn tips. Round shapes eat triangles: put them on the outline, not on the belly. Mutation pieces count toward the limit.
- **Private cloud:** one small separate mesh of 4 puffs, under 200 triangles, script on HeadBone with 6 frames of delay. Its colour changes by script: white, grey, black, plus a tiny flash. In every mutation it keeps the same shape and the same white, grey, black, or the cue is lost. On a dark arena it gets a thin bright edge.
- **Rainbow of the Apex:** a separate bent strip with a painted texture, both ends inside the collar, turned off on small screens if needed.
- **The jump:** Root goes up in 6 frames and comes down in 18. In battle it only looks like that; the position in the game stays where the game puts it.
- **Pebble on the string:** at the Baby only. The string is a thin tube, the pebble swings by script. In the mutations it is swapped for another small weight.
- **Do not mix up:** 012 is wood and leaf, quick and lucky; 018 is round, slow and weightless. The silhouette tells them apart: branches there, curled horns and puffs here.
- **Words in the pictures:** image tools often spell badly. If the writing on a sign goes wrong, write: "Remove the text from the sign. Keep everything else identical."
- **Swarms:** popcorn, feathers, photographs and pollen are at most 12 small pieces at the same time, half of that on phones. The rest is painted on.
- **Black mutation:** Voidtouched needs a bright edge on the texture or a `Highlight`, or the shape is lost on a dark arena. It must stay cosy and odd, never cruel.
- **Effect size:** Egg shows the core only, Baby one funny accident, Grown one floor or drawing effect, Apex everything. Lower the particles on phones.
- **Bright light:** keep full-screen white under a quarter of a second and never flash quickly several times in a row, above all the tiny flash in the cloud and Prismatic; it can be dangerous for some players.
- **Timing:** about half a second of wind-up, brightest in the first quarter, quick fade. The largest flash belongs to evolution, gaining a mutation and the ultimate.
- **Not tested yet:** no image, model or animation has been made from this file. The private cloud with its moods and the cue are ideas that have to be built. Only the effects in section 11 are built.

## 11. Built VFX for every interaction
These effects exist: 101 for this creature, plus 40 for its 10 mutations. They are in `assets/vfx/creatures/CreatureVfx.rbxm`, and a picture of each is in [vfx/018_VFX.jpg](vfx/018_VFX.jpg) (mutations: [Mutations_VFX.jpg](../_SHARED/Mutations_VFX.jpg)).
17 are made for this creature alone; change them in `LineRecipes.luau`. Names with ^ are shared by Wind creatures and names with * by all creatures, in this creature's colours and shapes; change them in `Recipes.luau`. Shared foods and combos also play this creature's own twist on top. Then run `lune run BuildCreatureVfx`.
Not done yet: the game does not play them (a separate step), nobody has looked at them in Roblox Studio, and the pictures in `sprites/` need uploading, with their ids in `Sprites.luau`.

**Egg**

| Effect | What the player sees |
|---|---|
| EggAura | small clouds sail round it |
| EggWobble | boing, a cloud puffs out |
| EggTouch * | a soft ring and a few little clouds answer the hand |
| EggHatch | the cloud blows up like a balloon and pops |

**Everyday**

| Effect | What the player sees |
|---|---|
| Idle | a tiny private cloud follows it |
| Walk * | its own print glows and fades under each step, little clouds jump up |
| Run | puff, puff, puff |
| Jump * | a ring stays where it left the ground |
| Land * | dust ring and a small bounce of little clouds |
| Happy | it bounces, stars fly out of the fluff |
| Bored * | it blows out a few little clouds and watches them |
| EatBite * | little clouds chip off at each bite |

**Growing**

| Effect | What the player sees |
|---|---|
| GainXp * | a few little clouds fly into its chest |
| LevelUp * | its sign opens on the floor, little clouds lift it in a pillar of light |
| EvolveBaby | it bounces twice and floats |
| EvolveGrown | it goes up like a balloon and comes down like a feather |
| EvolveApex | the clouds part, a sunbeam, and the rainbow draws itself |
| ApexAura | it stands on its own weather, with a rainbow |
| LearnPower * | little clouds fly into its head and light up |
| GainMutation * | it goes dark, then bursts out in its new colours |
| EmpoweredGlow * | a bright outline of light and slow gold sparks that stay on |
| FavouriteFood * | hearts burst out with its little clouds |
| RefuseFood * | a grey puff; the food bounces off |

**Player and base**

| Effect | What the player sees |
|---|---|
| Petted * | hearts float up |
| Placed * | its sign lights up on the floor under it |
| PickedUp * | a short trail of little clouds from the floor |
| GiveMoney * | coins jump out of it |
| Stolen * | a red alarm ring and sweat drops |
| Saved * | a shield flashes, then hearts |
| Sold * | it turns into light and coins |
| Fused * | light is drawn in, a pause, then a huge flash |

**Swallowing a food**

| Effect | What the player sees |
|---|---|
| FoodBreadCrumb * | golden crumbs hop round its head; it hiccups a cloud |
| FoodTaco * | a glowing taco shell snaps shut round it and rings; it hiccups a cloud |
| FoodBanana * | it skids, a yellow streak under its feet; it hiccups a cloud |
| FoodNoodles * | a noodle whirl winds round it; it hiccups a cloud |
| FoodIceCream * | brain freeze: ice snaps shut on its head and pops off; it hiccups a cloud |
| FoodHotSauce * | it turns red and fire shoots from its mouth; it hiccups a cloud |
| FoodSushi * | two clean cuts cross in the air; it hiccups a cloud |
| FoodPizza * | melted cheese drips and sets into a golden plate; it hiccups a cloud |
| FoodEnergySoda * | fizz, lightning, and it shakes into a blur; it hiccups a cloud |
| FoodDragonFruit * | it burps a curl of pink fire; it hiccups a cloud |
| FoodLuckyTaco * | four-leaf clovers spin round it; it hiccups a cloud |

**Finding a combo**

| Effect | What the player sees |
|---|---|
| ComboMix * | the foods circle its head and are crushed together; a rainbow lands on it |
| ComboStreetFeast * | a night market lights up, plates land in a ring; a rainbow lands on it |
| ComboSweetSlip * | a frozen banana slide carries it round; a rainbow lands on it |
| ComboSnackBox * | a box of light bursts open full of snacks; a rainbow lands on it |
| ComboSpicyTaco * | a burning taco races round it; a rainbow lands on it |
| ComboFireRoll * | it curls into a black and red wheel of fire; a rainbow lands on it |
| ComboPartyNight * | coloured spots, notes and confetti on the beat; a rainbow lands on it |
| ComboTropicalInferno * | a volcano with palms erupts under it; a rainbow lands on it |

**Own battle powers**

| Effect | What the player sees |
|---|---|
| PowerBasic | a pillow fight |
| PowerFirst ^ | Gust: a tumbling whirl of wind lifts the foe |
| PowerSecond ^ | Tailwind: the wind takes its side and streams round it |
| UltimateCharge | it eats clouds until it is one |
| UltimateStrike | the softest avalanche in the world |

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
| Enter | it rides in on a cloud, which leaves |
| Windup * | light gathers in its chest: the cue to dodge |
| Charging * | rising rings and sparks while it charges |
| DashIn * | speed lines and a ring behind it |
| DashAway * | a puff and a line of little clouds where it was |
| DodgeStep * | a quick side streak |
| PerfectDodge * | time seems to stop: a bright ring and a clear flash |
| Counter * | it turns the blow round and throws it back as little clouds |
| Hurt * | a hit star and flying bits |
| StrongHit * | a big gold hit star, cracks in the floor, flying little clouds |
| WeakHit * | a small dull puff |
| Blocked * | a shield plate lights where it was hit |
| Clash * | two lights push against each other, sparks everywhere |
| SwapOut * | it turns into light and shoots up |
| SwapIn * | light falls down and it stands in it |
| KnockedOut | it rains a little, then it naps on itself |
| Win | double rainbow |
| Lose * | a small grey rain cloud |

**Status effects**

| Effect | What the player sees |
|---|---|
| StatusBurn * | flames sit on its back, smoke above |
| StatusStun * | little clouds circle its head |
| StatusShield | wrapped in cotton wool |
| ShieldBreak * | the shield cracks and falls as little clouds |
| StatusHeal * | plus signs rise in a ring of light |
| StatusBoost * | arrows climb round it and its core burns |
| Cleanse ^ | a whirl of clean air blows the flames away |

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
