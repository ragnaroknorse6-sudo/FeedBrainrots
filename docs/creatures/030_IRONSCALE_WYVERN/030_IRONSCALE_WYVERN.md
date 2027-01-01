# 030 Ironscale Wyvern: complete creature file

Legendary, Metal. Every dragon has a hoard. This one is magnetic, so the hoard follows it.
Egg: Anvil. Baby: Scraplet. Grown: Steelwing. Apex: Chromarch.
There is no reference picture of this one in the project folder; the looks here come from docs/DESIGN_BOOK.md. If you have a picture and it differs, the picture wins.

**Contents:** 1 Skeleton, 2 Stages, 3 Everyday animations, 4 Evolution, 5 Powers, 6 Food, combos and status effects, 7 How to make the images, 8 Normal look, 9 Its 15 mutations at all 4 stages, 10 Build notes, 11 Built VFX. The names of all its pictures, models and clips are in [RESOURCES.md](RESOURCES.md).

## 1. Skeleton
**Creature: `Master_Biped`, the same locked 22 bones as 004, 007, 008, 019, 023, 025 and 029. No new bones.** It stands upright on two strong legs, its four wing bones carry the steel wings, and its two arms are very short and always busy.

```
RootBone                 whole body: stomps, takes off, lands
└ HipBone                hips, belly plates
  ├ SpineBone            chest, gold core ring, the magnet
  │ ├ HeadBone           long dragon head, two swept horns
  │ │ └ JawBone          lower jaw; clanks shut like a mailbox
  │ ├ LeftArm     └ LeftForearm   └ LeftHand      tiny arm, picks things off its belly
  │ ├ RightArm    └ RightForearm  └ RightHand     tiny arm, polishes
  │ ├ LeftWing1   └ LeftWing2                     inner blades, outer blades
  │ └ RightWing1  └ RightWing2                    inner blades, outer blades
  ├ TailBone                                      heavy tail with a hammer head
  ├ LeftLeg       └ LeftShin      └ LeftFoot      strong leg, three claws
  └ RightLeg      └ RightShin     └ RightFoot     strong leg, three claws
```

| Stage | Bones it really uses |
|---|---|
| Baby | all 22; the wings are two tin flaps |
| Grown | all 22; five blades on each side |
| Apex | all 22; nine mirror blades on each side |

**It is magnetic, its signature joke:** things stick to it. Spoons, keys, bottle tops, a scooter, somebody's braces with somebody still attached. It has not noticed. It is looking everywhere for a hoard, because every dragon ought to have one, and it is so sad that it never finds anything. The Baby has got three spoons and a saucepan lid on it. The Grown has a bicycle. The Apex has a whole car park, a tram stop and the left half of a suit of armour. Everybody else can see it. Nobody has the heart to say so.
**The spoons fall down, its signature cue:** to hit anything, it has to let go first. Before each attack the magnet switches off for half a second, and everything that was stuck to it drops to the floor at once: CLATTER. That is the player's cue to dodge: when the spoons fall, jump. Afterwards it all comes flying back, shhhup, tling, tling, and the last one is always a teaspoon.
**Polishing:** it breathes on its chest and rubs it with its elbow. Then it sees another dragon in there, a very good-looking one, and greets it.
**Sneaking:** it believes that it can sneak. It walks on tiptoe. One hears it in the next town.
**Egg: `Master_Egg`:** RootBone (anvil) and ShellBone (shell).
**Attachments:** GroundAttachment, ChestAttachment (core ring and aura), MouthAttachment, LeftHandAttachment and RightHandAttachment. The egg has Ground and Chest only.
**Mutation parts never add bones.** Helmets, hats and horns follow HeadBone, chest pieces SpineBone, wing pieces the four wing bones, belts and bellies HipBone, tail ends TailBone, tools the Hand bones. The stuck things and the core ring are separate small meshes moved by script.

## 2. Stages
| Stage | Model | Levels | Height | Shape | Character | Triangles |
|---|---|---|---|---|---|---|
| 1 Egg, Anvil | Egg | before hatching | 3 | black iron egg with rivets, sitting on an anvil, a hot crack | is waiting for the third blow | under 1,500 |
| 2 Baby, Scraplet | Stage1 | 1-4 | 2 | round tin dragon, dented, with a saucepan lid on its tummy | clanks, sneezes bolts, says sorry | under 4,500 |
| 3 Grown, Steelwing | Stage2 | 5-8 | 4.5 | slim plated wyvern, five long blades on each wing | show-off, polishes itself in every window | under 4,500 |
| 4 Apex, Chromarch | Stage3 | 9-10 | 7 | towering wyvern in mirror armour, nine blades on each wing, a gold ring turning in its chest | king of everything that clinks; still looking for its hoard | up to about 10,000 |

Heights are in studs and are my suggestion.
**Normal colours:** steel #A9B8CC, mirror white #FFFFFF, core gold #FFB52E, black iron #1E232B, ember orange #FF6A1F.
**Legendary rule kept:** wings, armour, and a ring at the Apex. The wings are blades, the armour is its own scales, the ring is the gold core that turns in its chest. Gold shines only in the core, in the eyes and along the edges of the blades.

## 3. Everyday animations (30 frames per second)
Heavy body, quick little hands. Every movement ends with a small rattle of 4 frames, and the rattle comes late.

| Clip | Frames | Bones that carry it | Baby | Grown | Apex | Effect |
|---|---|---|---|---|---|---|
| Idle | 60 loop | Chest heavy, Hands quick | scratches; a bolt falls out; puts it back somewhere else | breathes on a blade, rubs it, greets the handsome dragon in it | looks for its hoard: under a stone, under a house, puts the house back | light slides over its armour |
| Walk | 30 loop | Root stomps, tail swings | CLANK clank clank, lid wobbles | on tiptoe; CLANK | slow; street lamps lean after it | a claw print glows and fades, blades jump up |
| Run | 20 loop | Root forward, wings half open | falls over itself, rolls on, that is faster | claws out, low, like a train | the ground gives way politely | its claws strike sparks from the ground |
| Happy | 45 loop | Wings fan, tail beats | drums on its own lid | fans all ten blades, turns once so that everyone has seen it | fans its blades, and a whole city gets sun in its face | it fans its blades: shhhing |
| Eat | 50 | Jaw 1-38, swallow 39-50 | with one of the spoons on its tummy; whose is that? | flips it up with a blade, snaps it from the air | opens its mouth like a garage | the food's own effect at frame 39 |
| Egg idle | 40 loop | ShellBone breathes | | | | black iron, a hot core, slow sparks |
| Egg wobble | 24 | ShellBone | | | | a hammer rings somewhere |
| Egg hatch | 30, `TriggerVFX` at 18 | ShellBone | | | | three hammer blows, the third one breaks it |

**Battle clips (24 frames each):** in each of them the magnet switches off at frame 1 and everything lies on the floor by frame 6.

| Clip | Motion | Marker |
|---|---|---|
| Ability_Free | clatter 1-6, one short swipe with the edge of a wing 7-10, blows on the edge 11-24 | `TriggerVFX` at 7 |
| Ability_Melee | clatter 1-6, whips round, the hammer on its tail comes down from high above 7-12, the ground jumps, it lifts the tail and looks under it 13-24 | at 9 |
| Ability_Ranged | clatter 1-6, deep breath, cheeks clank open, a ball of sparks out of its throat 7-12, closes its mouth like a letterbox 13-24 | at 10 |
| Ability_AoE | clatter 1-6, slams both wings into the ground in front of it 7-9, plates climb up, one, two, three 10-16, two gold eyes look over the edge 17-24 | at 9 |

## 4. Evolution
| Change | Animation | Effect |
|---|---|---|
| Egg to Baby (60 frames) | CLANG, a dent from inside 1-10; CLANG, a bigger one 11-20; nothing; everybody leans forward 21-29; swap at 30; CLANG; two shells fly off and it sits there in the smoke, holding its head 31-40; clank, it stands; clank, it takes a step; its nose twitches 41-50; sneeze: bolts everywhere, one of them rolls for a long time 51-60 | clank, clank, sneeze: bolts everywhere |
| Baby to Grown (75) | it hops off a small rock, flaps its tin flaps, lands on its face 1-15; climbs up again 16-29; swap at 30; its back splits open along the rivets; one blade 31-38; two 39-45; three 46-51; all of them, shhhing 52-60; it looks left, it looks right; it forgets to jump, it is too busy looking 61-75 | blades fan out from its back, one, two, three, all |
| Grown to Apex (90) | a huge ladle tips over above it, glowing metal pours, it does not move 1-29; swap at 30; a shapeless, shining drop, as tall as a tower 31-48; it cools, tick, tick, orange, red, grey 49-62; two cracks, gold: it opens its eyes, and the whole thing is a mirror 63-74; it sees itself from every side at once; the ring in its chest starts turning; every spoon for miles lifts its head 75-90 | molten metal pours over it, cools, and it opens its eyes in mirror armour |

A mutation keeps these moves and swaps in its own material, colours and gain effect.

## 5. Powers
| Power | Stats | Clip | What happens |
|---|---|---|---|
| Bonk (basic) | 30, no cooldown | Ability_Free | the edge of a wing, one clean sweep; the foe has a very straight fringe now |
| Iron Bash (element 1) | 110, 9 s | Ability_Melee | one hammer blow, sparks to the sky; the foe rings for a while, somewhere between F and G (`Blitz_Slash`) |
| Steel Plate (element 2, level 5) | shield, 14 s | Ability_AoE | plates slam on, one, two, three; on the inside hangs a small picture (`Aegis_Halo`) |
| Food and combo powers | from the food | Free, Melee, Ranged or AoE | use its colours #A9B8CC and #FFB52E, or its mutation's |
| Ultimate move | clip only, no power uses it yet | Ability_Ultimate 36f | clatter; then every blade in the arena stands up, every spoon too 1-14; it is in the air, black against the sun 15-20; a rain of blades all round the foe, exactly round him, like a fence 21-27; and then the dragon, CLANG 28-31; it picks a teaspoon out of its teeth 32-36 |

Strong against Ice and Poison. Weak to Electric and Magma. Golden Hour helps it, a Rainstorm hurts it: it squeaks for days.

## 6. Food, combos and status effects
It is Legendary, so it eats all 15 foods, gets all 15 mutations and can make all combos.

**What it does with each food. The effect fires on the swallow, frame 39 of Eat.** The built effect is the shared food effect, and its scales ripple and ring; the last column also says what sticks to it afterwards. It always sticks somewhere where it cannot look.

| # | Food | Power | Eating animation | Swallow, body and what sticks |
|---|---|---|---|---|
| 1 | Bread Crumb | Crumb Toss | its tiny hands cannot find it; licks the floor, kkkrrr | golden crumbs hop round its head; a cake tin on its back |
| 2 | Taco | Shell Up | bites; one hears who is crunchier | a glowing taco shell snaps shut round it and rings; a tray |
| 3 | Banana | Slip Kick | peels it with one blade, in one go, looks to see if anyone saw | slides on its tummy, sparks; three skates |
| 4 | Noodles | Slurp | takes a fork from its shoulder; where did that come from? | a noodle whirl winds round it; the other eleven forks |
| 5 | Ice Cream | Frost Jab | its tongue sticks to it; hmm; it waits | ice snaps shut on its head and pops off; an ice scoop, still full |
| 6 | Hot Sauce | Pepper Burst | pours it in like oil | it glows dark red from belly to nose; fire; its rivets whistle; a fire bell |
| 7 | Sushi | Blade Roll | tosses it up, shhing, it comes down in eight equal pieces | two clean cuts cross in the air; a very surprised kitchen scale |
| 8 | Pizza | Cheese Wall | with the pizza wheel; the wheel was on its knee | cheese sets into a golden plate; a doorbell, ringing |
| 9 | Energy Soda | Sugar Rush | with the tin; the tin is the best part | it rattles until it is a blur; everything stuck to it rattles too, in time; a tambourine |
| 10 | Dragon Fruit | Dragon Breath | looks at it: cousin? | a curl of pink fire; a garden gate |
| 11 | Golden Burger | Golden Age | wants to keep it for the hoard; cannot wait | a golden sunrise opens behind it; a crown, at the very back; it will never find out |
| 12 | Star Candy | Supernova | rattles it in its mouth, ting, ting, ting | all the light goes in, silence, and it explodes; its knees are on the wrong way round; a weather vane |
| 13 | Moon Cheese | Eclipse | grates it on its own neck | night falls round it, a huge crescent rises; a bicycle lamp, on |
| 14 | Nebula Smoothie | Nebula Veil | drinks; it is leaking a little at the left knee | pink and violet clouds pour out, stars light in them; a watering can |
| 15 | Black Hole Donut | Event Horizon | sniffs at it; the donut sniffs back | the hole swallows everything near it and spits it back; for one second nothing at all sticks to it, and it feels strangely alone |

Lucky Taco (from the pack, no power): for a whole day, things that it has lost come back to it. It had not lost anything. They are somebody else's.

**Combo unlock (45 frames): the foods circle its head 1-14, its wings fold round them like two hands 15-24; it squeezes, everything creaks, light comes out between the blades 25-33; the wings fly open and the effect comes out, a salute of blades 34-45.**

| Combo | Foods | What it does | Effect |
|---|---|---|---|
| Street Feast | Taco, Noodles | turns itself over: it is a good grill | a night market lights up, plates land in a ring |
| Sweet Slip | Banana, Ice Cream | goes down head first, lit up by its own sparks | a frozen banana slide carries it round |
| Snack Box | Bread Crumb, Taco, Banana | is the box; opens its own belly plate | a box of light bursts open full of snacks |
| Spicy Taco | Taco, Hot Sauce | chases it; its tail arrives later | a burning taco races round it |
| Fire Roll | Hot Sauce, Sushi | spins on its hammer like a top | a black and red wheel of fire |
| Party Night | Pizza, Energy Soda | is the mirror ball; hangs itself from the ceiling | coloured spots, notes and confetti on the beat |
| Tropical Inferno | Banana, Dragon Fruit | lies in the sun; too hot to touch; somebody fries an egg on it | a volcano with palms erupts under it |
| Cosmic Diner | Golden Burger, Moon Cheese | the whole diner sticks to it; it drives on | a flying diner beams dinner down |
| Starfall | Star Candy, Black Hole Donut | holds up a bucket: tling, tling, tling | shooting stars rain into a dark pool and leap out again |
| Big Bang | all five legendary foods | holds up a saucepan lid like a cymbal; waits; CLANG | five lights fall together, white, then a new universe |

**Status effects (animation of the body, then the effect):**

| Status | Body | Effect |
|---|---|---|
| Burn | glows; finds it cosy; then not | flames on its back, smoke above |
| Stun | everything on it points in a different direction | blades circle its head |
| Shield | folds both wings in front of it | scales lock into a wall of mirrors |
| Heal | knocks a dent out from the inside, plop | plus signs rise in a ring of light |
| Boost | winds itself up at a small key that somebody lost | arrows climb round it and its core burns |
| Cleanse | shakes itself like a wet dog; you can hear it in the next valley | a clean ring sweeps out and the flames go out |

## 7. How to make the images
Every prompt is complete: paste one, get one image. Save each picture in `images/` with the name in [RESOURCES.md](RESOURCES.md), for example `030_Stage3_Mecha.png`.
1. **Normal look first (section 8).** These prompts need no reference picture. Start with the Apex, choose the one you love, then attach it as image 1 for the Grown, Baby and Egg and add: "The same creature family as image 1."
2. Fix one thing per message, for example: "Make the blades of the wings twice as long. Keep everything else identical."
3. **Two legs, not four.** If it turns into an ordinary dragon on four legs, write: "It stands upright on two strong hind legs like a bird of prey. The front arms are very small and do not touch the ground. Keep everything else identical."
4. **A dragon, not a robot.** If you see screens, cables or wheels in the normal look, write: "Make it a living dragon whose scales are forged steel plates, with a dragon's face, eyes and teeth. Keep everything else identical." Machine parts belong to the Mecha mutation.
5. **The stuck things** only need to be there in a few pictures. On the clean sheet there are none, because they are separate small models.
6. **Then the mutations (section 9).** Attach your finished normal picture of the same stage as image 1. This keeps it the same creature in all fifteen.
7. When you love one, paste this in the same chat to get the picture I build from. Its name ends in `_Clean`:

> Show exactly this creature again as a model sheet for a 3D artist: seen straight from the front, standing upright on both hind legs with the feet apart, both small arms held out to the sides, claws visible, both wings fully spread to the sides and flat, so that every single blade can be seen and none covers the body, tail stretched out to one side, mouth closed. Keep every shape, ornament, colour and surface pattern identical. Show only the solid creature with empty space around it: nothing stuck to it, nothing in the hands, no other figures, no floating pieces, sparks, smoke, beams or floor effects. Even neutral studio light, plain mid-grey background.

(For an egg, replace the pose words with "upright on a plain floor, without the anvil".) Then ask once more: "Show only the ring from its chest, seen from the front, plain mid-grey background." It becomes a separate mesh.

## 8. Normal look

**Egg: Anvil**
> Design a creature egg for a video game, the egg of an iron dragon. A heavy egg of black iron, overlapping plates, thick rivets, two big dents that have been hit from the inside, and between them runs a crack, glowing orange and gold like a forge, the brightest point. It is standing on an old anvil in a dark smithy, slow sparks float up, tongs, bellows, a blacksmith as big as a wardrobe is hiding behind his own water barrel, only his eyebrows can be seen. On the edge of the anvil sits a drawing pin. Small, brass, round head, one very sharp point. She has never done anybody any harm on purpose. But whenever she sits down next to somebody, they jump up and shout. She has got used to it. She always sits at the edge now, point down, and makes herself small. At this moment she is leaning a little towards the egg, because it is so warm there. Low three-quarter view, the whole egg and what it stands on in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold and cold white rim light, dark steel blue background.

*Animation and VFX:* CLANG, goes the egg. CLANG. Careful, says the drawing pin, I am pointed. The anvil shakes, she slips, she grabs hold of a crack. Tling. She is on it, right up to her head. She waits for the shout. Nothing. Did that hurt? she asks. What? says the egg. Nobody has ever said that to her. Then comes the third blow.

**Baby: Scraplet**
> Design a baby iron dragon for a video game. Cute and funny. A small, round dragon of dented tin on two short legs, big gold eyes, two bent horns like coat hooks, two little tin flaps as wings, a saucepan lid on its tummy, held by three different screws. It is creeping through a kitchen at night on tiptoe, one claw at its lips: pssst. On it are stuck: eleven spoons, a cheese grater as a hat, a whisk on its tail, a baking tray, a string of pans that it is dragging along behind it, a radio, switched on, and a very awake cat with a metal collar, feet in the air. Behind it in the lit-up doorway stands the whole family in pyjamas, arms folded. It has not seen them. It is proud: not one sound. A large sneeze is just building up in its nose. The brass drawing pin is shining on its chest like a medal. The gold light that falls out from under the lid is the brightest point. Eye-level three-quarter view, whole creature from the horns to the feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold and cold white rim light, dark steel blue background.

*Animation and VFX:* HATSCHOO! Bolts everywhere. One of them rolls through the kitchen, along the hall, down the stairs, step by step, and out on to the street. Everybody listens until it has finished. Sorry, whispers the baby. It looks in the cupboard, in the drawer, under the rug. I cannot find a hoard here either, it says sadly, and wipes its nose with one of the eleven spoons.

**Grown: Steelwing**
> Design a young iron wyvern for a video game. Clever and dangerous. A slim, fast dragon of polished steel plates on two strong legs, narrow gold eyes, horns swept back, five blades on each wing, as long as boats, sharp, mirror bright. It is diving down between the skyscrapers of a city, one wingtip is drawing a line of sparks across a glass front, straight as a ruler, its tail with the hammer is swinging behind it like a wrecking ball, and after it comes everything that has ever been loose: bicycles, road signs, manhole covers, a tuba, two hundred shopping trolleys in a long glittering swarm like a second, much larger dragon. People are holding on to their belts. In the middle of the dive it has turned its head, for in the windows, floor after floor after floor, a very good-looking dragon is flying along beside it, and it is winking at him. In its open chest a gold core is blazing, white in the middle, the brightest point. The drawing pin is sitting at the very front, point first. Low three-quarter view, dynamic pose, whole body, both wings and both feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold and cold white rim light, dark steel blue background.

*Animation and VFX:* CLATTER. Two hundred shopping trolleys fall out of the sky. So do the spoons. The enemy stands there, and a tuba has landed next to him, upright. He has just time to think: why is it letting go of everything? It is a very good question. He should have jumped first and then asked.

**Apex: Chromarch**
> Design a great iron wyvern for a video game, the key art of a final boss pet. Gigantic, mighty and overwhelming. Above a harbour at sunset a dragon as tall as a mountain rears up on two legs, its armour is one single mirror, the burning sky, the sea, the whole city are standing in it, curved, in red and gold, nine blades on each wing open like two cathedrals, and in its chest a ring of pure gold is turning, as large as a big wheel, white in the middle, dazzling, the brightest point. All the ships have swung their bows round to it. Cranes are bowing. And on its back, its shoulders, down the whole of its tail, where it cannot see it, everything is stuck that has ever been lost: a million keys, rings, bells, trumpets, a tram, a gate, a ferris wheel, glittering like a river of stars. It is bending down with its huge head over a single small shed and is lifting the roof with two claws, very carefully: is there a hoard in there? It looks so hopeful. On the tip of its nose, as small as a spark, sits a drawing pin. Low camera looking up, seen almost from the front, whole body, both complete wings and the ring in the chest in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold and cold white rim light, dark steel blue background.

*Animation and VFX:* Nothing, says the dragon. It puts the roof back. I have looked everywhere. Every dragon has got one. Perhaps I am not one. That goes through all its plates, a very deep note. The drawing pin has known it for a hundred years. She has never said so, she was afraid that it would count them and find that she is only brass. Turn round, she says. It turns round. The hoard turns too. Faster, she says. It turns faster, sees something glitter, it is always just gone. Then she does what she has never done on purpose: she pricks it. OW, says the dragon, and lets go of everything. CLATTER. It takes eleven minutes. It is standing up to its knees in gold light, and is completely silent. Is that for me? it asks. In the evening they come, with lanterns, the whole city: that is my key; that is my bell. It gives everything back. The heap gets smaller and smaller. In the end there is one thing there. That one, it says, I am keeping. Brass does not stick to a magnet, by the way. She has been holding on.

## 9. Mutations
The creature gets the mutation from its first serving of the food, or from a lucky roll. It keeps the mutation and the power, and the mutation grows with it. Each one has a shared set of moves, colours and a gain moment, and then its own look and its own animation at every stage.

| # | Mutation | Food | Power from that food | Idea |
|---|---|---|---|---|
| 1 | Overgrown | Bread Crumb | Crumb Toss | The biggest pumpkin at the village show. It has been practising being heavy all summer. |
| 2 | Gilded | Taco | Shell Up | The present that is wrapped too beautifully. Nobody can bring themselves to open it. |
| 3 | Toxic | Banana | Slip Kick | The lunch box at the bottom of the school bag. It has been in there since before the holidays. It is humming. |
| 4 | Ancient | Noodles | Slurp | The giant wooden dragon outside the city gate. A present! Just wheel it in. What do you mean, it sneezed? |
| 5 | Frozen | Ice Cream | Frost Jab | It started out as a very small snowball. Then there was a hill. |
| 6 | Mecha | Hot Sauce | Pepper Burst | The pocket tool with 400 functions. It has got a tool for everything. It just has to find the right one. |
| 7 | Voidtouched | Sushi | Blade Roll | The lift has stopped. There are 12 floors in this building. The display says 13. |
| 8 | Cosmic | Pizza | Cheese Wall | The vending machine for planets. B7 has been hanging there for four billion years. It just will not fall. |
| 9 | Prismatic | Energy Soda | Sugar Rush | The puzzle cube. It is nearly solved. There is only one little square that is wrong. Do not touch it. You touched it. |
| 10 | Celestial | Dragon Fruit | Dragon Breath | You are small, and everybody in front of you is big, and there is a parade. Then somebody picks you up. |
| 11 | Genesis | Golden Burger | Golden Age | The world came in a flat box, with instructions. It was nearly finished, and then there was one part left over. |
| 12 | Supernova | Star Candy | Supernova | It has got to sneeze. It has had to for six hundred years. It is holding it in. For your sake. |
| 13 | Eclipse | Moon Cheese | Eclipse | The shutter comes down in front of the sun. There is a sign on it: CLOSED. BACK IN 7 MINUTES. |
| 14 | Nebula | Nebula Smoothie | Nebula Veil | The fog machine at the school play. It was supposed to be only a little bit. Nobody has seen the stage since act one. |
| 15 | Singularity | Black Hole Donut | Event Horizon | It is yawning. It cannot stop. You are about to as well. |

### 9.1 Overgrown (Bread Crumb)
**The biggest pumpkin at the village show. It has been practising being heavy all summer.**

**Colours:** pumpkin orange #FF8A1F, leaf green #3E9B35, lime tendril #C6FF3D, show ribbon red #E3343A, soil brown #5A3A22.

**Everyday moves:** Idle: gets a little wider. Walk: on a wheelbarrow, please. Run: it rolls; get the children out of the way. Eat: manure; with a smile.

**Moment it gains the mutation (30 frames):** It drinks a whole watering can (1-12); its belly swells, plate after plate goes round, ribbed, orange, smooth; a stalk pushes up between its horns, tendrils curl round its arms, its blades are huge leaves with silver veins (13-18); the scales under it groan, the needle goes round once, twice, comes off; a man with a clipboard takes his hat off; it holds its breath so as to look bigger (19-30).

**Its powers:** Iron Bash becomes a pumpkin from a great height. The enemy is inside now. Somebody has already cut him two eyes and a friendly mouth. Crumb Toss and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a heavy egg with thick overlapping plates, rivets and one glowing crack, and change the rest as described. The shell is a gigantic pumpkin egg, orange, ribbed, with thick glossy skin, held together by black iron hoops with rivets, a curly stalk at the top, big leaves round the bottom, and through one split the inside is glowing, lime and gold, the brightest point. It is standing on a show bench in a marquee, white tablecloth, a card: No. 14, flowers, jam jars, all of the marrows beside it have gone quite pale. In front of it on a much too large paper plate lies a Brussels sprout. He is as large as a marble. He is No. 15. He has grown as fast as he could. His gardener is six years old and has carried him here in both hands, and has polished him with spit. People have been walking past and saying: ah, a pea. He has decided to say nothing. He has sat up very straight. Low three-quarter view, the whole egg and what it stands on in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* How heavy are you? asks the egg. Eleven grams, says the sprout. I had a big breakfast. The egg has never met anybody who was so exact about it. Hatch: the hoops burst, PLONG, PLONG, PLONG, seeds fly like confetti, the lid with the stalk goes up by itself, and the baby looks out with pulp on its nose: did I win?

**Baby**
> Redesign the baby wyvern in image 1. Keep it a small round upright dragon on two short legs, with a big head, big eyes, stubby arms, two little flap wings and a round lid on its tummy, and change the rest as described. Cute and funny. The baby is training for the show. A small round dragon like a pumpkin with legs, orange, ribbed, a stalk between its horns, two leaves as wings, an iron lid on its tummy with a tape measure round it. It is sitting in the vegetable patch in a zinc bathtub full of compost, a hose in its mouth, turned full on, its cheeks are as large as footballs, its belly is swelling, one hoop has already burst and gone through the greenhouse. Round it the whole village is standing with bated breath: the vicar is reading the tape measure, a farmer is feeding it with a shovel, six old ladies are singing to it, because that helps, a cow has been brought for that other thing that helps. In its eyes one can see that it has needed the toilet for an hour. The Brussels sprout is doing press-ups on the edge of the bathtub. The lime-gold light shining out of its swollen belly button is the brightest point. Eye-level three-quarter view, whole creature from the horns to the feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* Four hundred kilos! calls the vicar. It nods, very carefully, it must not laugh now. Then the sprout falls off the edge, plip, into the compost. It laughs. FFFFFRRRRT, like a balloon, three times round the church. Eleven kilos, says the vicar. And a cow.

**Grown**
> Redesign the young wyvern in image 1. Keep it a slim upright dragon on two strong hind legs, with small arms, two swept-back horns, five long separate blades on each wing and a hammer-shaped tail end, and change the rest as described. Clever and dangerous. There has been sabotage. Somebody has cut its tendril in the night. A slim dragon of pumpkin skin and iron hoops crashes through the canvas roof of the show tent, five gigantic serrated leaves on each wing, tendrils crack like whips, each as thick as a ship's rope, and wherever it lands, it grows: pumpkins shoot up out of the ground, POMP, POMP, as large as cars, houses, they lift the church, a carousel, a whole brass band on their round backs into the sky, vines are climbing up the scoreboard, prize ribbons tear off and fly along like red swallows, the jam jars have taken cover. Its hammer tail is a gourd with a spiked iron band, it has just swung it through the judges' table, clipboards are whirling. In its open mouth, between seeds like teeth, a sun is growing, lime, gold, white in the middle, dazzling, the brightest point. Behind its ear sits a sprout, helmet made of half a walnut shell. Low three-quarter view, dynamic pose, whole body, both wings and both feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* CLATTER: rakes, spades, two hundred tent pegs fall off it. The enemy is hiding behind the cabbages with a pair of scissors. He only wanted to have second place for once, he says. It looks at him. It looks at his cabbage. It is really not a bad cabbage.

**Apex**
> Redesign the giant wyvern in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright dragon on two hind legs, with small arms, swept-back horns, heavy armour, nine long separate blades on each wing and a ring turning in its chest, and change the rest as described. Huge and overwhelming. It has won every year. In the end nobody else brought anything along. A dragon like a mountain of pumpkin stands above the village in the autumn mist, its ribs are hills, orange, glowing, there are sheep on them, its armour is of iron hoops as wide as roads, nine leaves on each wing throw their shade over three valleys. On its chest hang the red ribbons, hundreds, FIRST, FIRST, FIRST, and under them turns the ring, lime, gold, like a harvest moon, the brightest point. At its feet stands the tent. Inside the bench is empty, white tablecloth, a hundred paper plates, nothing on them. The band is playing quietly for the chairs. It has stretched its neck out, right down to the entrance, and is looking in, and its huge eyes are very lonely. And there, at the end of the bench, on the last plate, it says No. 15, somebody is lying who still comes every time, a sprout, small, a bit wrinkled, sitting up very straight. Low camera looking up, seen almost from the front, whole body, both complete wings and the ring in the chest in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* You know that you cannot win, says the dragon. Eleven grams, says the sprout. Last year it was ten. The dragon looks at him for a long time. It has never known what it weighed the year before. It was always just: more. Were you pleased? it asks. I ran once round the plate, says the sprout. The dragon takes off a ribbon, it is about to give it to him, and he shakes his head: that would not be right, that one is for the biggest. So they think of something. The next day there is a notice on the church door. MOST IMPROVED. STRANGEST SHAPE. BEST LOSER. VEGETABLE THAT LOOKS MOST LIKE THE MAYOR. On Sunday there is a queue right down to the river, carrots with legs, a potato with a beard. The dragon came second in its own class: it had lost weight, from happiness. The sprout has got a ribbon, it is larger than he is, he is wearing it as a tent. The enemy won the thing with the mayor. He had not even entered a vegetable.


### 9.2 Gilded (Taco)
**The present that is wrapped too beautifully. Nobody can bring themselves to open it.**

**Colours:** wrapping gold #F7C443, ribbon crimson #C4223B, tissue cream #FFF6E0, tag ivory #FFE9B8, velvet plum #4A1638.

**Everyday moves:** Idle: straightens its bow. Walk: rustles. Run: everybody, careful, this way up. Eat: through a gap in the paper; do not look.

**Moment it gains the mutation (30 frames):** It hears footsteps and holds quite still (1-12); gold paper folds over its plates, one corner, another corner, sharp edges, a strip of tape, a crimson ribbon runs round it, crosses, and ties itself into a bow as large as a sail (13-18); a small tag hangs from its claw; TO: and then nothing; somebody shakes it gently; it goes clonk; ohhh, says everybody; they put it back under the tree (19-30).

**Its powers:** Iron Bash becomes a very large parcel, dropped from above. The enemy lifts the lid. In it is a smaller parcel. He is still busy. Shell Up and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a heavy egg with thick overlapping plates, rivets and one glowing crack, and change the rest as described. The shell is a golden egg, wrapped in heavy gold foil with knife-sharp folds over the plates, rivets like pearls, a crimson silk ribbon crosses it, and at the top sits a bow, each loop perfect, and where the paper does not quite meet, light is falling out, golden, white, the brightest point. It is standing under a Christmas tree at night, fairy lights, needles, next to it lie the others, torn open, paper everywhere. In front of it on the carpet lies a strip of sticky tape. Three centimetres long, see-through, rolled up at one end. He has already got a hair on him, a bit of glitter and something from the cat. He has been left over. Everybody always says: what beautiful paper. Nobody has ever said: and how well it holds. He has seen that the egg has got one corner at the back that is standing up. He is pretending that he has not seen it. He would like so much to be needed. Low three-quarter view, the whole egg and what it stands on in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet plum background.

*Animation and VFX:* Is anything showing? whispers the egg. At the back, whispers the strip, one corner. Could you? He has gone hot and cold. Nobody has ever asked. He puts himself across it, and presses. Hatch: the bow sighs, the loops fall, the gold opens, side by side, without one single tear, and the baby sits in tissue paper and says: surprise! And then: what am I?

**Baby**
> Redesign the baby wyvern in image 1. Keep it a small round upright dragon on two short legs, with a big head, big eyes, stubby arms, two little flap wings and a round lid on its tummy, and change the rest as described. Cute and funny. The baby is a present. It does not know who for. A small round dragon in golden wrapping paper, crumpled at the knees, a crimson bow between its horns, as large as its head, two gift tags as wings, a round box lid on its tummy. It is sitting at a birthday party on the present table between forty parcels, upright, hands folded, and is beaming at everybody, because now, now it will be its turn. In front of it an eight-year-old is tearing everything open like a hurricane, paper, string, cardboard fly, a grandfather has gone under, the dog is wearing a lampshade. The eight-year-old has already got a hand stretched out for the bow, and the whole family has thrown itself in between: NOT THAT ONE, IT IS SO PRETTY, an aunt is taking photos, a second one is ironing its ribbon while it is still on. Its smile is getting a bit tired. The strip of tape is holding its corner down with all his might. The gold light under its lid is the brightest point. Eye-level three-quarter view, whole creature from the horns to the feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet plum background.

*Animation and VFX:* They put it on the sideboard. They always put it on the sideboard. At night there is a pattering of feet. The eight-year-old is standing there in the dark with a torch. I do not care about the paper, he whispers. It gets goose bumps under its foil. It pulls its own ribbon. It was for him. It said so on the inside.

**Grown**
> Redesign the young wyvern in image 1. Keep it a slim upright dragon on two strong hind legs, with small arms, two swept-back horns, five long separate blades on each wing and a hammer-shaped tail end, and change the rest as described. Clever and dangerous. It has been passed on eleven times, still wrapped. This time it is delivering itself. A slim dragon of gold foil and folded edges breaks through the wall of a department store on the twenty-fourth of December, five long blades of stiff gold paper on each wing, each fold sharp as glass, crimson ribbons shoot out from under them, whip round pillars, lorries, a whole escalator, zip, zip, bow, and everything that it touches is wrapped: cars with their drivers in, in stripes, a fountain, still bubbling, in tissue paper, a policeman with a gift tag, a tower block, one sees only by the corners what it used to be. Scissors run along ribbons, curl, curl, curl, everything curls. Shelves collapse like an avalanche, it is riding on it, tape shrieks from forty rolls at once. In its chest the paper has torn open, and there it is, what has always been in there, gold, white, dazzling, the brightest point. At the front on its breast sits a strip of tape and is holding the whole dragon together. Low three-quarter view, dynamic pose, whole body, both wings and both feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet plum background.

*Animation and VFX:* CLATTER: bells, baubles, biscuit tins. The enemy has never been given a present. He is holding one end of the ribbon in his hand. May I? he asks. It has raised its hammer already. It looks at him. He is being so careful with the knot. He is going to take hours.

**Apex**
> Redesign the giant wyvern in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright dragon on two hind legs, with small arms, swept-back horns, heavy armour, nine long separate blades on each wing and a ring turning in its chest, and change the rest as described. Huge and overwhelming. For a hundred years everybody has said: far too good to open. They have built a museum round it. A dragon of gold stands in a hall of plum-coloured velvet, as tall as a cathedral, every scale is folded by hand, every edge is perfect, crimson ribbons as wide as rivers run over its chest and meet in a bow, whose loops touch the dome, nine blades of stiff gold on each wing, without a crease. Under the ribbon, just visible, the ring is turning, gold, white, the brightest point, and shines through the thin paper like a lamp through a hand. Round it stand ropes, guards, and thousands, whispering: how beautiful. Nobody has ever asked what is in it. On the gigantic claw hangs a tag. TO: and a name, washed out, one can no longer read it. It is standing very still, so that nothing tears. Only its eyes, in the gap between two folds, are wandering over the faces, every day, over each one. On the back, where nobody goes, sits an old strip of tape, yellow, brittle, one corner is already lifting. Low camera looking up, seen almost from the front, whole body, both complete wings and the ring in the chest in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet plum background.

*Animation and VFX:* I cannot hold much longer, says the tape. Then the corner comes up, the dragon whispers, and everyone will see that I am only paper. It is quiet. What is in you? asks the tape. In a hundred years he has never dared. I do not know, says the dragon. I have always thought: whoever opens me will tell me. He was made to hold things shut. It is all he can do. He thinks about it all night. In the morning a very small woman is standing there, white hair, a stick, she does not look at the gold at all, she is looking at the gap, in there, at the eyes. There you are, she says. I wrapped you up when I was eight. For my brother. Then we moved. The tape looks at the dragon. Ready? he says. And lets go. It is the loudest noise that there has ever been in this museum: RRRRRRRATSCH. Gold up to the ceiling, the guards are shouting, she is laughing like an eight-year-old. And what is in it? Nobody has told us. But her brother has got to have the door frame widened. He is ninety-one. The enemy still has the second knot to go. He wants to keep the ribbon.


### 9.3 Toxic (Banana)
**The lunch box at the bottom of the school bag. It has been in there since before the holidays. It is humming.**

**Colours:** mould green #9FE52B, fur violet #8E44D0, slime lime #D8FF4A, tin blue #3D6FA8, crust black #17141C.

**Everyday moves:** Idle: hums. Walk: squelch. Run: the bag is running. Eat: it was a cheese sandwich; it is now the one who decides who eats whom.

**Moment it gains the mutation (30 frames):** It remembers that there was something in there still (1-12); a smell comes, first round the corner, then through the wall; its plates turn into old blue tin with a cartoon on them, half rubbed off, at the edges something furry swells out, violet, green, the lid on its tummy goes up by a crack (13-18); two eyes look out; then the lid shuts again; burp; green bubbles; every fly in the neighbourhood lifts its head; the flies decide against it (19-30).

**Its powers:** Iron Bash becomes the lid, opened for one second. The enemy has got no eyebrows any more. He says that he had seen grandma's kitchen in there. Slip Kick and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a heavy egg with thick overlapping plates, rivets and one glowing crack, and change the rest as described. The shell is an egg-shaped tin lunch box, blue, dented, with a faded smiling tiger on it, the clasps are bent outward, violet fur is growing out of the crack all round, and lime-green slime is running down in thick drips, and in the gap it is glowing, lime, pulsing, the brightest point. It is standing on a kitchen table on the last day of the holidays, next to a turned-out school bag, a mother with barbecue tongs and ski goggles has stepped back as far as the wall. In front of it sits a raisin. He is small, black, wrinkled. He has been in there with it since June. He was a grape then, with plans. He wanted to be picked up by somebody at break and eaten with closed eyes. Nobody ever swapped anything for him. He believes that he is over. He has been sitting at the edge in the dark, and has told the sandwich stories, so that it does not get scared. Low three-quarter view, the whole egg and what it stands on in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* What is that light? asks somebody in the tin. September, says the raisin. Is September nice? It starts well, he says. Hatch: the clasps go PLING, PLING, one of them gets stuck in the ceiling, a green sigh pushes the windows open, the mother says: oh dear, and in the tin sits the baby with a slice of bread as a hat, furry, looks at everybody, and is so happy: they have finally come to get it.

**Baby**
> Redesign the baby wyvern in image 1. Keep it a small round upright dragon on two short legs, with a big head, big eyes, stubby arms, two little flap wings and a round lid on its tummy, and change the rest as described. Cute and funny. The baby is going to school for the first time. It has been in school for months, in fact. A small round dragon of blue tin with violet fur in all its joints, slime dripping from its chin, two slices of old toast as wings, a banana peel, black, over one horn, its tummy lid is held shut with a rubber band. It is sitting in the front row of a classroom, arm stretched up: me, me, me! It is the only one. All the others are hanging out of the windows, in a bunch, with pegs on their noses, the skeleton from biology is holding his nose too, he has not got one. The teacher is standing on her desk with a fan. The plants have packed. On the blackboard it says: WHAT DID YOU DO IN THE HOLIDAYS? It has brought an essay with it, eleven pages, they are stuck together, and one of them is moving. The raisin is sitting in the pencil groove and is nodding to it encouragingly. The lime light in the crack of its lid is the brightest point. Eye-level three-quarter view, whole creature from the horns to the feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* In the holidays I grew, it reads aloud. It is so well written that one after another climbs back in. At the end, two of them are crying, and not because of the smell. The teacher gives it an A. She gives it with tongs.

**Grown**
> Redesign the young wyvern in image 1. Keep it a slim upright dragon on two strong hind legs, with small arms, two swept-back horns, five long separate blades on each wing and a hammer-shaped tail end, and change the rest as described. Clever and dangerous. Somebody has said: throw it away as it is, do not open it. That was the wrong sentence. A slim dragon of dented blue tin shoots through the corridors of a gigantic school, five rusty blades on each wing, crusted in violet mould, slime flies from them in strings, behind it the lockers burst open in a row, BANG BANG BANG, and out of every single one comes what has been forgotten there: sports bags on all fours, socks like snakes, a yoghurt, towering, with a beard, a cheese roll that has learned to bark, nine generations of apples, and they all gallop along with it, a furry, glowing flood, violet, green, up the walls, over the ceiling. Three hundred pupils are sliding ahead of it on their satchels, cheering, the caretaker is standing there with his mop like a knight at a bridge. Out of its tummy hatch shoots the beam, lime, white in the middle, dazzling, the brightest point, and where it lands, grass grows, in the wrong colour. The raisin is steering by its left horn. Low three-quarter view, dynamic pose, whole body, both wings and both feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* CLATTER: forks, flasks, somebody's dental brace. The enemy has got a clothes peg on his nose, a mask over it, and a scarf over that. He is safe. He grins. It looks at his own bag. Something has just knocked in there. From the inside.

**Apex**
> Redesign the giant wyvern in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright dragon on two hind legs, with small arms, swept-back horns, heavy armour, nine long separate blades on each wing and a ring turning in its chest, and change the rest as described. Huge and overwhelming. It has become so large, because nobody looked. That is how that happens. A dragon as large as a school stands on the sports field in the rain, blue tin, rusted through, one can still see half of the smiling tiger, violet fur is hanging from its armour like moss from old trees, slime runs off nine blades on each wing and makes lakes in which something is blinking. All round it is a fence with yellow signs. They have moved the lessons. Nobody says its name, they say: that thing. In the middle of its tummy is the lid, as large as a gate, held by one last clasp, and behind it the ring is turning, lime, soft, like a night light, the brightest point. On the lid, under the dirt, there is a label in a child's handwriting, with a heart. FOR MY LITTLE ONE. HAVE A LOVELY DAY. It has never been able to read that, it is on the outside. In its huge palm, out of the rain, sits a raisin. He has read it. He has never known how he should say it. Low camera looking up, seen almost from the front, whole body, both complete wings and the ring in the chest in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* They packed me in a hurry, I expect, says the dragon. Somebody who did not care. The raisin is silent. Then he begins, like always, when it was scared in the dark: once upon a time there was a morning, it was six o'clock. Somebody got up before everybody. She cut off the crusts, because somebody does not like crusts. She drew a tiger's moustache on the banana. She put a grape in, one, the best one. He stops. That was me, he says. It is so quiet that one only hears the rain. She does not know that you were never opened, he says, she asked: was it good? And he said: yes. So as not to hurt her. The dragon lifts a claw, and wipes over its own lid, and bends down a very long way. It reads for a long time. Then there is a boy standing at the fence, he is soaked, eleven years old. I am sorry, he says. I forgot you. He undoes the clasp. Oh dear, he says, and laughs, and holds his nose, and stays. The raisin he has eaten, with closed eyes. It was the sweetest thing. It was meant to be that way: he had only needed time. The enemy has emptied his bag. He has made friends.


### 9.4 Ancient (Noodles)
**The giant wooden dragon outside the city gate. A present! Just wheel it in. What do you mean, it sneezed?**

**Colours:** old oak #8A5A32, bronze #B98A45, sail canvas #EADBB8, tar black #2A1F18, torch aqua #46EFD6.

**Everyday moves:** Idle: is made of wood; completely; cough. Walk: is pushed. Run: downhill; that was not in the plan. Eat: a hatch opens, a hand comes out, takes it, says thank you.

**Moment it gains the mutation (30 frames):** It stands in front of a gate and nobody opens (1-12); it has an idea; planks clap over its plates, bronze nails, ropes, four wheels slide under its feet, its blades are oars now, painted eyes, a very innocent smile (13-18); a card hangs round its neck: FOR YOU, NO REASON; it holds its breath; there is a whispering in its belly; somebody in there has got a cramp; psst; the gate opens by a crack (19-30).

**Its powers:** Iron Bash becomes a battering ram with a bow on it. Knock knock. The enemy says: who is there? That is his mistake, for it is going to be a long joke. Slurp and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a heavy egg with thick overlapping plates, rivets and one glowing crack, and change the rest as described. The shell is an egg as tall as a hut, built from old oak planks, bronze bands, thick nails, it is standing on four clumsy wheels, and painted on the front is a friendly face, a bit too friendly. In the belly there is a little hatch with a crooked edge, and through the crack light is falling, aqua, like a torch under water, the brightest point. It is standing in the dust in front of a gigantic city gate at noon, on top of the wall two hundred helmets in a row are looking down and whispering. Under the left wheel at the back lives a squeak. He is long, thin, high, one can nearly see him, like a small curled feather of sound. They have tried to get rid of him with fat, with oil, with a threat. He means well. Every time that something sets off, he is so pleased that it slips out of him. This time everything depends on it that it is quiet. Low three-quarter view, the whole egg and what it stands on in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* Listen, whispers somebody in the egg, tonight you must not. The squeak nods. He is holding himself with both hands. They push it in through the gate, it rolls, it is quite, quite still; he has gone blue; there is the market place; they have done it. Hatch: EEEEEEEEK! The hatch falls open, and out tumbles the baby with a paper crown: surprise, it says, a bit early.

**Baby**
> Redesign the baby wyvern in image 1. Keep it a small round upright dragon on two short legs, with a big head, big eyes, stubby arms, two little flap wings and a round lid on its tummy, and change the rest as described. Cute and funny. The baby is hiding in there. Nobody must know. A small round dragon of wooden planks with bronze nails, on four castors, two little oars as wings, a ladle as a tail, painted cheeks, a bow on its head. It has been rolled into the middle of a royal dinner as a gift and is standing on the table between roast potatoes, motionless, smiling with all of its painted teeth. Only that its tummy hatch has come open, and out of it, like out of a clown's car, they are looking: three mice, a hen, its friend from next door, a dachshund, a very large uncle with a tuba, he is stuck. The king has got a fork in the air and has leaned forward, one eyebrow raised. The baby is looking straight ahead. A drop of sweat is running down its painted forehead. An arm is reaching out of the hatch and is quite slowly pulling in a roast potato. The squeak is sitting under the wheel and is holding his mouth shut. The aqua light inside the hatch is the brightest point. Eye-level three-quarter view, whole creature from the horns to the feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* It is very lifelike, says the king. Yes, says the baby. Everybody is silent. It closes its eyes. So does the king. He too has once wanted very badly to go somewhere where he had not been invited. Lay eleven more places, he says. And somebody get that uncle out.

**Grown**
> Redesign the young wyvern in image 1. Keep it a slim upright dragon on two strong hind legs, with small arms, two swept-back horns, five long separate blades on each wing and a hammer-shaped tail end, and change the rest as described. Clever and dangerous. It was a good plan for about four minutes. A slim dragon of oak and bronze thunders down the main street of a brightly lit city at night on four smoking wheels, it has come loose, five long oars on each wing beat like the legs of a beetle, sparks spray from the bronze nails, its tail, a battering ram with a ram's head, sweeps market stalls up into the air, melons, awnings, pillars topple, and from every hatch, on the back, on the knees, in the neck, they are looking out with their helmets over their eyes and are screaming: BRAKE! On ropes behind it hang the city watch, on sandals, like water-skiers, leaving smoke trails. Chickens, a wedding, a philosopher in his barrel are already rolling along with it. Out of its painted wooden mouth shoots aqua fire, white in the middle, dazzling, the brightest point, it lights up a thousand astonished faces at the windows. And over everything, higher than every trumpet, happy, finally allowed to, sounds the squeak: EEEEEEEEEEEEE! Low three-quarter view, dynamic pose, whole body, both wings and both feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* CLATTER: forty helmets, shields and one saucepan fall off. Then it is quiet. The enemy walks round the wooden dragon and knocks on it. Hollow, he says over his shoulder. That was the knocking sign. He had not known that there was a knocking sign.

**Apex**
> Redesign the giant wyvern in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright dragon on two hind legs, with small arms, swept-back horns, heavy armour, nine long separate blades on each wing and a ring turning in its chest, and change the rest as described. Huge and overwhelming. It has been standing outside the gate for three thousand years. They never let it in. They had read about that. A dragon of grey oak, as tall as the city wall and twice over, stands in the evening sun on four wheels as large as mill wheels, they have sunk into the ground, grass, poppies, its planks are silver with age, bronze bands as wide as streets, green at the edges, nine oars on each wing like ribs against the sky, swallows live in the painted mouth. On a rope round its neck hangs a card, from parchment: A PRESENT. REALLY. Above, on the battlements, stand the watch in the torchlight, as they do every evening, they have got pikes, they are not taking their eyes off it. In its belly the hatch is open by a hand's breadth, and in there the ring is turning, aqua, warm, like a light in a tent, the brightest point, and one sees shadows, quite small ones, close together. Under the wheel sits the squeak. He has not been allowed to for three thousand years. Low camera looking up, seen almost from the front, whole body, both complete wings and the ring in the chest in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* They think that there are soldiers in me, says the dragon. What is in you, then? asks the squeak. He has always only seen it from underneath. The dragon is silent for a while. Everybody who came too late, it says. When the gate was shut already. There was a storm. They knocked, and nobody opened, so I did. There was an old man with a goat. Then a family. By now there are a whole lot. I said, I will bring you in, I have got a plan. It is a good plan. It is just not working. It gets dark. On the wall somebody is pulling his collar up. Maybe, says the squeak, one should not do it so quietly. He looks up at it. It understands. It leans forward, with its whole three thousand years. And he lets it out, all of it: EEEEEEEEEEEEEEEEEK. In the entire city the lights go on. They all come running up on to the walls in their nightshirts, and for the first time they see it properly, by all that light: the hatch is open, a child is standing there with a goat and is waving. It gets very quiet up there. One hears a bolt. It has not been moved for so long. It squeaks. He has got a wife now. The enemy is on guard at the gate. It stands open.


### 9.5 Frozen (Ice Cream)
**It started out as a very small snowball. Then there was a hill.**

**Colours:** snow white #F6FCFF, glacier blue #69C4FF, cyan shadow #4FE6FF, deep navy #122A5E, ski red #EB3B43.

**Everyday moves:** Idle: picks a village out of its fur. Walk: gets larger. Run: gets LARGER. Eat: whatever is lying on the hill.

**Moment it gains the mutation (30 frames):** It slips (1-12); it rolls; snow sticks to it, one layer, two layers; a fir tree; a fence; one sees its legs, its head, its legs, its head, each time further in; a signpost, a skier, he is waving, a hut, lights on (13-18); it comes to a stop, round, gigantic, white; a crack; its head comes out at the top with a fir tree as a hat; its blades push out like icicles; somebody at the back asks if this is the last stop (19-30).

**Its powers:** Iron Bash becomes a snowball. It is a small one. The enemy laughs. It has still got three hundred metres of hill in front of it. Frost Jab and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a heavy egg with thick overlapping plates, rivets and one glowing crack, and change the rest as described. The shell is a snowball the shape of an egg, packed so hard that it has got plates of blue ice, steel rivets stick out of it, and rolled up in it, half looking out, is everything that was in its way: a fir tree, a glove, a garden gate, a rabbit, he is taking it calmly. In a deep crack it is glowing, cyan, icy, the brightest point. It is lying at the very top of a mountain on the edge, in the moonlight, below it are three thousand metres of slope, and at the bottom some small lights. In front of it a ski is stuck in the snow. A single one, red, scratched, bent up at the tip. She used to be a pair. They were always next to each other, for eleven winters, left and right, then there was a jump, a cloud of snow, and afterwards she was alone. She has stood here ever since and has been looking over the slope. One cannot do anything alone as a ski. One just goes round in circles. Low three-quarter view, the whole egg and what it stands on in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Have you lost something? asks the egg. My other one, says the ski. It thinks. It is looking down. I could, it says, ask on the way down. She looks at it, how round it is. You cannot steer, she says. No, says the egg. Hatch: it only needed to sneeze. RRRRRUMBLE, and with every turn a piece flies off, gate, tree, rabbit, and at the bottom the baby is sitting in the village fountain, dizzy, and has got something red under it.

**Baby**
> Redesign the baby wyvern in image 1. Keep it a small round upright dragon on two short legs, with a big head, big eyes, stubby arms, two little flap wings and a round lid on its tummy, and change the rest as described. Cute and funny. The baby has built a snowman. It was supposed to be a small one. A small round dragon of packed snow with blue ice plates, a fir twig as a tail, two icicle combs as wings, a tin bucket on its head. It is standing at the top of a slope, both paws clapped over its mouth, for it has let go of the lowest ball. That is as high as a church now, and is thundering down into the valley, and rolled into it, round and round, are: a ski class, forty children, all with their arms up in the air, cheering, a lift, a herd of cows, somebody in an outdoor bath, still with his towel on his head, a postman who is handing out letters to the others as they come past, and on top, always just running along, like on a drum, the snowman's head with a carrot. At the bottom in the village everybody has stepped aside and opened the barn doors on both sides. The ski is standing beside it and is covering her tip. The cyan light in its snowy tummy is the brightest point. Eye-level three-quarter view, whole creature from the horns to the feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* RRRRRRRUMMS. Quiet. One single bell. Then forty voices out of the snow: AGAIN! The cows say so too. It takes its paws down. Oh, it says, if that is so. The ski class now has lessons on Thursdays: getting rolled up, for beginners.

**Grown**
> Redesign the young wyvern in image 1. Keep it a slim upright dragon on two strong hind legs, with small arms, two swept-back horns, five long separate blades on each wing and a hammer-shaped tail end, and change the rest as described. Clever and dangerous. An avalanche always has somebody at the front. A slim dragon of snow and blue steel shoots out of a mountain that is breaking apart, beneath it a white wall, as high as the sky, is roaring downhill, and it is surfing on it, upright, on one leg, one single red ski under its claw, five ice blades on each wing are ploughing furrows into the storm, its hammer tail is spinning like a propeller. In the wall, as in a gigantic fist, they are all turning: glaciers, woods, cable cars with people in who are having their lunch, a hotel with balconies, an entire brass band, still playing, and it gets larger with each metre, swallows the next mountain, chews, grows. In front of it the last valley, a lake, tiny houses. It leans into the bend, teeth bared, snow sprays up to the moon. In its throat burns an icy sun, cyan, white in the middle, dazzling, the brightest point. On the left, across the slope, something red has just flashed. Low three-quarter view, dynamic pose, whole body, both wings and both feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* CLATTER: ski boots, cowbells, a cable car. Then it is so quiet that one can hear the flakes. The enemy has built a wall out of snow. It is a good wall. It is made of snow. He sees his mistake at the same moment as it does.

**Apex**
> Redesign the giant wyvern in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright dragon on two hind legs, with small arms, swept-back horns, heavy armour, nine long separate blades on each wing and a ring turning in its chest, and change the rest as described. Huge and overwhelming. It has rolled through every winter that there ever was. Whatever it touched came along. A dragon as large as a mountain range lies across the end of the world, white, round-backed, blue ice plates under deep snow, nine icicles on each wing like frozen waterfalls, and rolled into it, layer upon layer, like rings in a tree, are all the winters: sledges, scarves, a hundred thousand footprints, villages with lit windows, a forest from the time of the mammoths, a pond with skaters, snowmen from all the children who are grown up now. It does not move any more. At the bottom there was no more hill. In its breast, under all of that, the ring is turning, cyan, slow, the brightest point. Its great head is lying on its paws, snow is falling on its eyelids. In front of it, upright, small and red, there is one ski. She has come along the whole way. She has looked at every layer that she could see. Low camera looking up, seen almost from the front, whole body, both complete wings and the ring in the chest in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* I asked everywhere, says the dragon. I am sorry. The ski nods, as well as one can nod. She has known it for a while now. It is the going down that was nice, she says. Like in the old days. It is warm today. Something is dripping. Plop. Spring is coming, says the dragon, I am going to get smaller, you will not recognise me. It melts from the outside inward. Every day a winter comes free. People come and take away what belongs to them, a sledge, a glove, the whole village smells of wet wool. In April it is as large as a house. In May like a cow. On the last day it is as small as it was at the start, a snowball, one could hold it in one hand. And in the middle of it, there where everything had begun, in the very first layer, something red is sticking out. That is what I stumbled over, it says, back then, at the top. I thought it was a twig. It is quiet on the meadow. Left, says the ski. Right, says the other one. There are two lines in the last bit of snow, next to each other. In the fridge at the inn there is a snowball. He is waiting for November. The enemy bought the sledge. It is too small for him. He does not say so.


### 9.6 Mecha (Hot Sauce)
**The pocket tool with 400 functions. It has got a tool for everything. It just has to find the right one.**

**Colours:** handle red #E02A35, steel #D5DEE8, hinge black #1A1F27, signal cyan #2FE4FF, oil gold #E0A63A.

**Everyday moves:** Idle: folds out a tool; no; folds it in. Walk: click. Run: as a unicycle; that is number 211. Eat: fork, spoon, straw, tongs, bib.

**Moment it gains the mutation (30 frames):** Somebody says: has anybody got a tin opener? (1-12); CLICK; red shells clap on to its back left and right, and between them everything folds out, in a fan, saw, file, ruler, comb, magnifying glass, umbrella, its wings are made of tools, each at a different angle, cyan joints light up (13-18); scissors; no; spirit level; no; a small trombone; no; here; no, that is for stones in horses' hooves; the others have been using a door for ages (19-30).

**Its powers:** Iron Bash becomes tool number 88. Nobody has ever seen it used before. The enemy has now got a hole with a thread, two dowels, and a small coat hook. Pepper Burst and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a heavy egg with thick overlapping plates, rivets and one glowing crack, and change the rest as described. The shell is a thick egg with two glossy red half shells, steel in layers between them like in a pocket tool, cyan lines in the joints, half of them are folded out already, a saw, a tiny spoon, a magnifying glass, a flag, and in the middle slit it is glowing, cyan, white, the brightest point. It is standing on a workbench in a cellar between jam jars full of screws, a radio, shavings. Between two blades a small hook is looking out. He is of steel, bent, as long as a fingernail. Everyone has tried him out at some time: for tins, for laces, for parcels. Hm, they said, and folded him in again. In the instructions all of the others have got a picture and a name. Next to him it says: 17. And then a full stop. He practises in secret at night. He has already tried hooking, lifting, being a question mark. He believes that it was a mistake, and that it is only a matter of time until somebody notices. Low three-quarter view, the whole egg and what it stands on in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* What are you for? asks the egg. The hook has been dreading that. I am still deciding, he says. It is impressed. All of the others have known for ages. Hatch: click, click, click, click, everything folds out at once, it cannot do that, they get jammed, the red shells pop off, and the baby is standing there like a Christmas tree of scissors and cannot get through the door.

**Baby**
> Redesign the baby wyvern in image 1. Keep it a small round upright dragon on two short legs, with a big head, big eyes, stubby arms, two little flap wings and a round lid on its tummy, and change the rest as described. Cute and funny. The baby can help! A small round dragon with two red shells on its back, tools stick out everywhere, tiny scissors as horns, two corkscrew-curly springs as wings, a compass lid on its tummy. It is standing in the middle of a picnic, and somebody had only asked: could you open this bottle of lemonade? It has got a saw in one hand, a fishing rod in the other, a drill on its nose, a lamp on its head, its left foot is a whisk, its whole face is glowing with zeal, and round it everything has already been dealt with: the blanket has been hemmed, the tree has got a door, with a bell, the father's hair has been parted and varnished, two ants have bunk beds, the sandwiches have been sanded down. The family is sitting there in a row, hands up. The bottle is standing in front of it, closed. It has got a small cardigan on. The little hook is sticking out at its elbow and is saying something, but nobody is listening. The cyan light in the opened tummy lid is the brightest point. Eye-level three-quarter view, whole creature from the horns to the feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* It was a screw top. The smallest one has turned it, pfff. Everybody looks at the baby. Its tools hang down, one after the other, click, click. The father goes up to the tree. He rings. A squirrel opens. That, he says, is the best door that I have ever seen.

**Grown**
> Redesign the young wyvern in image 1. Keep it a slim upright dragon on two strong hind legs, with small arms, two swept-back horns, five long separate blades on each wing and a hammer-shaped tail end, and change the rest as described. Clever and dangerous. A bridge is breaking, a dam is leaking, the clock in the tower has stopped, all at the same time. It has been waiting for that for its whole life. A slim dragon between two gigantic red shells swings through a collapsing city, steel arms fold out of its back like a fan that never stops, CLICK, CLICK, CLICK, five on each wing, and each one is something: a saw blade as large as a mill wheel, pliers that catch a train, a hammer, a crane hook, a welding flame, umbrellas as large as circus tents above the school class, a screwdriver is turning a whole skyscraper back into the ground, squeak, one more turn. Girders fly, rivets fly like sparks, a helicopter that had only wanted to watch has been repaired as it flew past. It has got forty things in its claws and one between its teeth. In the centre, where all of the joints meet, a cyan star is burning, white, dazzling, the brightest point, red warning lights round it. At its elbow a small hook is stretching as far as he can: me? Low three-quarter view, dynamic pose, whole body, both wings and both feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* CLATTER: four hundred tools snap shut at the same time. The enemy thinks: now it has nothing left. He comes out from behind his wall. It is just looking for the right one. Nail file? No. Egg slicer? It looks at him. It looks at his trousers. Egg slicer.

**Apex**
> Redesign the giant wyvern in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright dragon on two hind legs, with small arms, swept-back horns, heavy armour, nine long separate blades on each wing and a ring turning in its chest, and change the rest as described. Huge and overwhelming. It can do everything. That is why everybody comes, and nobody stays. A dragon as tall as a dockyard kneels at night in the floodlights, two red shells like the hulls of ships on its back, and from them steel opens in layers, nine gigantic arms on each wing, and from each of those another nine, saws, spanners, lenses, ladders, to the clouds, a tree of tools, cyan light in all the joints, small red lamps blink at the tips. Round it stands a queue as far as the horizon, with lamps, with lorries, with a broken moon: could you quickly. It has never said no. It has got oil under its eyes. In its chest the ring is turning, cyan, white in the middle, a bit unevenly, the brightest point, tk, tk, tk, something has come loose in there. It has got a tool for everything, but none of them reaches in there, they are all too short, too thick or point outward. It has not told anybody. Under its left elbow, folded in, sits a small hook. Nobody has unfolded him for years. Low camera looking up, seen almost from the front, whole body, both complete wings and the ring in the chest in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* Tk, goes the dragon. What is that? asks the hook. Nothing, it says, next please. Tk, tk. The light flickers. The queue takes a step back. They look at each other: who repairs that one? Nobody has ever thought about it. It goes through them all, number 1, number 88, number 399, click, click, its claws are trembling: none of them bends inward. It is quiet. Number 17, says somebody at its elbow, very quietly. All the others point outward. I have always thought that I had been put in the wrong way round. He unfolds himself. He is pointing straight at its chest. It fits through the gap, just. There is a spring in there that has come off, as thin as a hair, with a small loop at the end. The loop is exactly as large as he is. Click. The ring turns. Oh, says the dragon. That is so quiet. Somebody had thought of it then, right at the beginning, and had only forgotten to write it down. Now it says so in the instructions, by hand: 17. FOR YOU. And on the gate there is a sign: closed on Sundays. The enemy queued for six hours. He had only wanted to ask how it was.


### 9.7 Voidtouched (Sushi)
**The lift has stopped. There are 12 floors in this building. The display says 13.**

**Colours:** shaft black #07060C, door steel violet #4A3A66, call magenta #FF2E9A, lamp bone #E5DCE6, cable grey #6D6878.

**Everyday moves:** Idle: ding. Walk: going down. Run: going down. Eat: the doors open; the doors close; there was a sandwich on the floor there.

**Moment it gains the mutation (30 frames):** Ding (1-12); two steel doors slide together over its chest; they have got violet edges, dents from the inside; over its eyes a small panel lights up, magenta, 10, 11, 12 (13-18); a soft tune, a bit too slow; its blades are cables, rails, going up further than one can see; the doors open; there is a corridor; it is exactly your corridor; your coat is hanging there; you are not in there yet; please step back (19-30).

**Its powers:** Iron Bash becomes: going down. The floor below the enemy has gone. After a while one hears a ding. He gets out again at the top. He says hello to somebody. Blade Roll and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a heavy egg with thick overlapping plates, rivets and one glowing crack, and change the rest as described. The shell is an egg of brushed steel, dark violet, the front is two sliding doors with a black rubber edge, on both sides black rails and cables hang down out of nowhere, over them is a small row of numbers, and the light is between 12 and nothing, and through the crack falls hot magenta light, the brightest point. It is standing at the end of a hotel corridor at night, carpet with a pattern that one should not look at for too long, a plant, one lamp is flickering, thirty doors, all of them are closed, one was open just now. In front of it in the air hangs a tune. She is made of four bars, for electric organ and a tired drum, one can nearly see her, like thin curls of smoke. She is lift music. People look at their shoes when she comes. She has never got to the end, because everybody always gets out before. She does not know how she goes on. Low three-quarter view, the whole egg and what it stands on in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Which floor? asks somebody in there. I do not mind, says the tune, I always play the same. Ding. She floats in. The doors close. It is very quiet. Then somebody hums along, deep down, a little flat. Hatch: the doors open; there is no egg behind them; there is a mirror; in the mirror stands the baby; it is standing behind you; ding.

**Baby**
> Redesign the baby wyvern in image 1. Keep it a small round upright dragon on two short legs, with a big head, big eyes, stubby arms, two little flap wings and a round lid on its tummy, and change the rest as described. Cute and funny. The baby plays lift with everybody. They do not always know it. A small round dragon of dark violet steel, two sliding doors on its tummy, a panel with glowing buttons on its forehead, cables as wings, a tiny bellboy's hat. It has stationed itself in a department store in the gap between lift 1 and lift 2, doors open, arms at its sides, smiling, and behind it, right down to the ground floor, they have got in: an old lady with a cake, a man with a ladder, two skateboarders, a horse, no one knows from where, and they are all standing in its tummy, close together, looking up at the number, as one does in a lift. Only that the corridor behind them, which one sees in there, has got no walls, and that the horse has noticed it. On the floor display stands: YES. Real lift 1 is standing beside it with its doors open and is quite offended. The tune is playing above its hat. The magenta light of the topmost button is the brightest point. Eye-level three-quarter view, whole creature from the horns to the feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Ding. They get out. They are at the seaside. The man with the ladder looks at his watch. He looks at the sea. He only wanted to go to haberdashery. The old lady cuts up the cake. They were back at closing time. They have all got sand in their shoes. Nobody has asked about it.

**Grown**
> Redesign the young wyvern in image 1. Keep it a slim upright dragon on two strong hind legs, with small arms, two swept-back horns, five long separate blades on each wing and a hammer-shaped tail end, and change the rest as described. Clever and dangerous. Do not use the lift, it says on the sign. The sign is hanging in the lift. A slim dragon of black violet steel drops down an endless shaft, head first, cables whip, five long guide rails on each wing scrape along the walls and spray magenta sparks, above it, below it, in all four walls there are doors, thousands, and as it falls past, they open, DING DING DING DING, and behind each one is a corridor, and in every corridor somebody is standing with his back to us and has just pressed the button. One is an office, one is under water, one is the nursery from before you moved house, the lamp is still on. The cabin is hanging in its claws, crumpled like a tin, the needle of the floor display has spun off and is turning past 13, past 40, past letters. Its jaws are two doors, they slide open, and deep down in its throat there is a light, magenta, white, dazzling, the brightest point. Above all of it a soft, tired little tune is playing. It is playing forward, and something below is playing the answer. Low three-quarter view, dynamic pose, whole body, both wings and both feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* CLATTER, far below; one hears it only after a minute. The enemy is clever, he is taking the stairs. He goes down one floor. 12. He goes down one floor. 12. He goes down one floor. A door opens. It was waiting for him. It has held the door for him.

**Apex**
> Redesign the giant wyvern in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright dragon on two hind legs, with small arms, swept-back horns, heavy armour, nine long separate blades on each wing and a ring turning in its chest, and change the rest as described. Huge and overwhelming. It was built for the people who do not know where they want to go. That is the 13th floor. It has never said so to anybody. A dragon as tall as a building without a top stands in an endless dark stairwell, its armour is made from lift doors, steel, violet, hundreds, dented, each with a small glowing number, nine rails on each wing go up and get lost in the black, cables sway although there is no wind. Most of the doors are shut. People have put planks in front of them, a chair, a sign. Its head is bent down, two magenta eyes, one brighter than the other. In its breast one single pair of doors is open, a hand wide, the ring is turning behind it, magenta, soft, like a lamp at the end of a hallway, the brightest point. In front of it on the landing stands a girl in a coat, with a suitcase, the display says 12. Around its horn, tattered like old smoke, floats a tune. She has still got only four bars. Low camera looking up, seen almost from the front, whole body, both complete wings and the ring in the chest in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* They always scream when they see the 13, says the dragon, and press everything. I only ever wanted to ask. The girl does not scream. She has got red eyes. Where to? it says. Its voice comes up from a very long way down. She wants to say: home. But that is where she has come from, and she wants to say: away. But she has been there as well. I do not know, she says. It is silent for a while. Nobody has ever said that out loud. That is here, says the dragon. Ding. And the doors open, and there is a room. It is not large. There is an armchair, a window, it is raining outside, pleasantly. There is a kettle. One does not have to do anything there. She sits down, in her coat. And the tune comes in, and as nobody gets out, she plays her four bars, and after that, for the first time in her life, she has to go on. She does not know how. She tries one note. Then another. It is quite a lovely middle part. It gets light. First floor, says the girl at some point, I think. Ding. The enemy always takes the lift now. He presses 12 and 1 at the same time. Then it knows.


### 9.8 Cosmic (Pizza)
**The vending machine for planets. B7 has been hanging there for four billion years. It just will not fall.**

**Colours:** casing navy #0B1038, glass black #04050F, star white #FFFFFF, keypad cyan #4FDCFF, planet coral #FF7D5E.

**Everyday moves:** Idle: hums. Walk: rocks from one corner to the other. Run: somebody has kicked it. Eat: coins; it prefers small change.

**Moment it gains the mutation (30 frames):** It hears something roll (1-12); a coin; its eyes light up, cyan; a pane of glass slides down in front of its chest, behind it, in spirals of steel, row by row, hang planets, small ones, striped ones, one with rings, A1, A2, A3, its blades are shelves (13-18); brrrrrr, the spiral turns; B7 leans forward; it leans further; it stops; everybody presses their nose against the glass; somebody suggests shaking it; they shake the universe a little (19-30).

**Its powers:** Iron Bash becomes B7, finally. With rings. The enemy bends down to the flap to take it out. He should not have put his head in there. Cheese Wall and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a heavy egg with thick overlapping plates, rivets and one glowing crack, and change the rest as described. The shell is a navy-blue egg of thick metal with a curved glass front, and behind it in steel spirals hang small glowing planets in rows, each with a price tag, a keypad in cyan next to it, a flap at the bottom, and the topmost one, in row B, is hanging quite far forward, on the very edge, white, glittering, the brightest point. It is standing all alone on an asteroid on a platform, a bench, a lamp, a timetable, the next comet comes in seventy-six years. In front of it on the ground lies a coin. She is small, a bit bent, worn so smooth on one side that one cannot see any head any more. Every machine in the universe has spat her out again. Clink, clonk, clatter, tray. People have rubbed her on the metal, licked her, tried her again. Then they looked for another one. She knows the way through by heart. It is always the same: a small slide, darkness, hope, and then it gets light again. Low three-quarter view, the whole egg and what it stands on in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Do you take me? asks the coin. She does not say it with much hope. I have never had one, says the egg. I do not know how one does that. Clink. She rolls. It is dark. She is waiting for the light. It does not get light. She is staying in. Hatch: brrrrr, all of the spirals turn at the same time, planets roll out like peas, the flap flies up, and the baby climbs out backward and looks for its change.

**Baby**
> Redesign the baby wyvern in image 1. Keep it a small round upright dragon on two short legs, with a big head, big eyes, stubby arms, two little flap wings and a round lid on its tummy, and change the rest as described. Cute and funny. The baby is open. A small round dragon like a navy-blue tin, a round window on its tummy with six tiny planets on springs, a flap under it, a keypad on one cheek, two price tags as wings, a coin slot between its horns. It is standing at a stop in space, and there is a queue: a giant squid with a purse, two astronauts, a comet, out of breath, an old star with a walking stick who has been counting his coppers for a hundred years. They had pressed C3, a sandwich. Brrr. What is standing in its flap is a small moon with a cow on it. They pressed C3 again. A raincoat. Again: somebody's uncle. The squid has already got its arms full, he is holding a canoe, a wedding cake, and a Tuesday. The baby is holding its tummy with both hands, it has got hiccups of the spirals, and with each one something falls out at the bottom. It looks at us: not me. The coin is looking through its window. The cyan light on its keypad is the brightest point. Eye-level three-quarter view, whole creature from the horns to the feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Brrr, clonk. A sandwich! Everybody cheers. It is for the squid. He looks at it. He looks at the canoe, the cake, the uncle. He would like to keep the uncle, he says. They have been getting on so well.

**Grown**
> Redesign the young wyvern in image 1. Keep it a slim upright dragon on two strong hind legs, with small arms, two swept-back horns, five long separate blades on each wing and a hammer-shaped tail end, and change the rest as described. Clever and dangerous. Somebody has kicked it. It has given the wrong change for that: everything. A slim dragon of navy metal and black glass whirls between the stars, behind its chest window the spirals are racing, and out of the flap in its tail, BRRRRRRRRR, it is shooting planets in bursts, striped, ringed, blue, burning, they bounce off moons like pinballs, smash through an asteroid field, a gas giant bursts like a bag of crisps, five shelves on each wing, as long as comets, are tipping, tipping, and everything slides off, shooting stars, tinned suns, a space station with its price tag on. An entire fleet of spaceships has turned back and has got change for nothing. The price displays are going mad, cyan digits flicker across its scales, ENJOY YOUR PURCHASE. In the coin slot between its horns it is blazing, white with a cyan rim, dazzling, the brightest point. B7 is still hanging there. She is swinging. She is laughing so much. The bent coin is being shot out at the front, and comes back every time. Low three-quarter view, dynamic pose, whole body, both wings and both feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* CLATTER: it is raining change. The enemy is lucky, he is picking it up, there is a whole fistful. He cannot believe it. He looks for a slot. There is one right in front of him, it is glowing. He puts one in. He is so curious what it will be.

**Apex**
> Redesign the giant wyvern in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright dragon on two hind legs, with small arms, swept-back horns, heavy armour, nine long separate blades on each wing and a ring turning in its chest, and change the rest as described. Huge and overwhelming. It has sold everything. To everybody. There is only one left, and she is stuck. A dragon as large as a night sky stands at the edge of space on a small platform with a bench, navy, star dust in all its joints, in its breast is a glass front like the window of a cathedral, and behind it thousands of steel spirals, row on row, A to Z, all of them empty. They once had suns in them. Nine shelves on each wing, cleared out. The lamp above the bench is buzzing. The ring is turning round a single place, B7, and there she is hanging, at the very edge, on the last bit of wire, a tiny world, white clouds, a thin cyan rim of air, glittering, the brightest point. Everybody has paid for her at some time. Everybody has shaken, knocked, waited a while and then gone away. In the coin tray below lies a small bent coin. She is the only one that was ever returned. In the window one can see where hands and noses have been. Low camera looking up, seen almost from the front, whole body, both complete wings and the ring in the chest in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Why does she not fall? asks the coin. The dragon is silent for a long while. It is hard to say that to somebody who has always wanted to get in and was never allowed. I am holding her, it says. It has never told anybody. The spiral has got a small bend there, it has been holding its tummy in since the beginning. All of the others just fell down, clonk, and off they went, and nobody ever came back to say how they are. This one has got rain. I can hear it at night. I thought: one may keep one. The coin says nothing for a moment. Does it hurt? Yes, it says. Four billion years. Then she tells it, what it is like: the slide. Dark, and one thinks it is all over. And then it gets light, and there is a hand, every time. Every single time there is a hand, she says. I never thought of it like that either. It is quiet. Down there something is raining. The dragon breathes out. Brrr. Clonk. The flap. And it was so afraid, and then a light blue thing rolls out into the open, and turns, and turns, and the sun is on it. That is where we live. The enemy comes by sometimes, sits on the bench and tells it how she is.


### 9.9 Prismatic (Energy Soda)
**The puzzle cube. It is nearly solved. There is only one little square that is wrong. Do not touch it. You touched it.**

**Colours:** cube red #FF2438, cube orange #FF8A14, cube yellow #FFE51A, cube green #16D46B, cube blue #1F7DFF, cube white #FFFFFF, joint black #14141A.

**Everyday moves:** Idle: turns one shoulder; hm; turns it back. Walk: klack klack klack. Run: all colours at once; that is the other extreme. Eat: a red one, a blue one; the colours must not touch each other.

**Moment it gains the mutation (30 frames):** Its tummy itches (1-12); it turns a plate; now the knee is wrong; it turns the knee; klack, klack; its plates have become squares, black joints, pure colours, all mixed up; its head is at the back; its left wing is a foot (13-18); klackklackklackklack, it turns so fast that it is white; stop; red at the front, blue on the left, green on the right, each colour on its own side, perfect; white light shoots out of the joints; it breathes on it; somebody small comes up and says: can I? (19-30).

**Its powers:** Iron Bash becomes a quarter turn to the right. The enemy's legs are at the top now. He needs fourteen moves. He has found a boy who can do it in four. Sugar Rush and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a heavy egg with thick overlapping plates, rivets and one glowing crack, and change the rest as described. The shell is an egg made of thick little squares like a puzzle cube, black joints, red, orange, yellow, green, blue, white, all pure, shining, all mixed up, and the middle layer is half turned, and out of this crack shoots white light with every colour at its edge, the brightest point. It is standing on a bedside table in the morning sun, glass of water, a book: SOLVED IN 20 MOVES, the last page has been chewed. In front of it lies a sticker. A small square yellow one, one corner is bent up, a bit of fluff on the back. Somebody peeled him off and stuck him on again somewhere else, in order to cheat. Since then nothing has worked out any more. He was on the blue side. They all looked at him there. He has come off at night, of his own accord. He thinks if he is not there, then they can at least manage it without him. Low three-quarter view, the whole egg and what it stands on in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* One is missing here, says the egg, it is draughty. The sticker looks away. Perhaps it was not meant to be there, he says. It is the spot next to the left, says the egg, it is a yellow spot, and it is black. Hatch: klack, a turn, klack, klack, faster, the sides spring open like drawers, colour after colour, and the baby climbs out, feet at the top, looks down at itself, sighs, and begins to turn.

**Baby**
> Redesign the baby wyvern in image 1. Keep it a small round upright dragon on two short legs, with a big head, big eyes, stubby arms, two little flap wings and a round lid on its tummy, and change the rest as described. Cute and funny. The baby has nearly got it. Nobody is allowed to talk now. A small round dragon of colourful squares with black joints, one ear is blue, the other one is a foot, two thin slabs of squares as wings, the lid on its tummy is a side of nine. It is sitting on the carpet, tongue out, holding its own belly with both hands, turning, red is all done, green is all done, and it has not noticed that everything turns with it: the whole house is made of cubes. The ceiling is on the left, the grandmother is sitting in her armchair on the wall and is knitting on, the bath is in the living room, upside down, somebody is in it, the cat is in two halves on two different floors, both are looking annoyed, through the window one sees the cellar. The father has got his newspaper in the kitchen and his legs in the attic. All of them are holding still, because it is concentrating so beautifully. The sticker is standing in front of it with his eyes shut. The white light in the joint at its tummy, every pure colour at its edge, is the brightest point. Eye-level three-quarter view, whole creature from the horns to the feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Klack. Done! Everything is right! It holds its tummy up to the light. The house is standing the right way up. Only the front door is on the first floor now. They have looked at it. They have bought a slide. The cat has insisted on another check.

**Grown**
> Redesign the young wyvern in image 1. Keep it a slim upright dragon on two strong hind legs, with small arms, two swept-back horns, five long separate blades on each wing and a hammer-shaped tail end, and change the rest as described. Clever and dangerous. It has lost its patience. It is now going to tidy up the whole city by colours. A slim dragon of thousands of shining squares races through the skyscrapers, and with each beat of its wings, five long slabs on each side, KLACK, a whole district turns by a quarter: streets stand up vertically, rows of houses slide through each other like drawers, KLACK, a river is flowing across the sky, KLACK, and wherever it was, everything stands sorted: all the red cars, roofs, letterboxes, a fire brigade in one block, all that is yellow in the next, taxis, bananas, a class in raincoats, all the green ones, a park, frogs, a man with a green hat is running after his blue trousers, and its own body is turning against itself in the middle of the flight, head, chest, tail, each in a different direction, so fast that at the edges it is white. In the centre, where all axes meet, there is a light, white, dazzling, every pure colour at its edge, the brightest point. Behind its horn clings a small yellow sticker. Low three-quarter view, dynamic pose, whole body, both wings and both feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* CLATTER: paint pots, sorted. The enemy is wearing striped. Red, white, blue, green, in thin stripes. It stops. It goes round him once. Its eye twitches. It does not know where to put him. It has never come across anything like that. He stands in the middle of the crossroads and is wrong everywhere.

**Apex**
> Redesign the giant wyvern in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright dragon on two hind legs, with small arms, swept-back horns, heavy armour, nine long separate blades on each wing and a ring turning in its chest, and change the rest as described. Huge and overwhelming. In the entire universe there is one thing that is nearly right. You should not look at the top left. A dragon as large as a city of glass towers stands in complete stillness, every scale is a square, red on the chest, blue on the left wing, green on the right, orange, yellow, white, each side pure, flawless, not one wrong one, black joints as straight as if drawn with a ruler, nine slabs on each wing, like the pages of an enormous book of colours. From all the joints white light shines, every pure colour at its edge, and it is brightest at the ring in its chest, the brightest point. Pilgrims have come. Mathematicians are weeping. It does not dare to move, not a claw, not a breath, for with each movement everything would be mixed up. It has been standing like that for a thousand years. And top left, on the yellow side, in the third row, there is a small black square. There is nothing there. It can feel it, day and night, like a missing tooth. On its foot, where nobody looks, sits a sticker, faded, with a bent corner. Low camera looking up, seen almost from the front, whole body, both complete wings and the ring in the chest in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* I am the one who is missing, he says. He has needed a thousand years for that. I thought you would be perfect without me. The dragon only moves its eyes. I know, it says. I saw you go. I did not dare to turn round. Otherwise all of it would have. It falls silent. Both look at all that order. Is it nice? asks the sticker. The dragon thinks for a long time. It is quiet, it says. Then a very small boy climbs over the rope, he has got jam on his fingers, goes up to the big toe and turns. KLACK. The mathematicians scream. KLACK. A red one in the blue. Green, white, orange, it runs up over the knee, over the chest, like laughter, like a market, the dragon lifts one leg, it can lift one leg! It stretches. A thousand years crack out of its shoulders. It DANCES. And as it is all mixed up now, there is a yellow one next to a blue one, next to a red one, and there is a place there, and nobody will look at him strangely. He licks his back. He jumps. He is on crooked. That is fine. The enemy is the only one who was right from the beginning. Everybody wants stripes now.


### 9.10 Celestial (Dragon Fruit)
**You are small, and everybody in front of you is big, and there is a parade. Then somebody picks you up.**

**Colours:** morning gold #FFDF95, cloud white #FFFDF7, sky blue #A4D4F7, warm peach #FFCBA0, balloon rose #FF9FB0.

**Everyday moves:** Idle: looks down; is anybody standing there who cannot see? Walk: carefully; there are eleven on top. Run: no running with children on your shoulders; well, a little. Eat: crumbs fall on its head; it does not mind.

**Moment it gains the mutation (30 frames):** Somewhere somebody says: I cannot see anything (1-12); it bends its knees; its steel turns white, warm, golden at the edges, its blades become broad and soft, like steps, like railings, a halo like a little fence, so that nobody falls off (13-18); two arms go up; hup; there is a small weight; two heels on its chest plate; two hands hold on to its horns; it straightens up, slowly, slowly; OHHH, says somebody up there (19-30).

**Its powers:** Iron Bash becomes: hup. The enemy is sitting on its shoulders. From up here he sees his own castle. He had not known that it is so small, and that there is a light on in the kitchen. Dragon Breath and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a heavy egg with thick overlapping plates, rivets and one glowing crack, and change the rest as described. The shell is a white egg of soft metal, warm like a stove, golden rivets, broad plates like steps lead up round it in a spiral, a little golden railing at the top, and on the topmost step there is light, white gold, warm, as if the sun were just coming up there, the brightest point. It is standing at the very back of a crowd, one sees only coats, backs, bags, hats, hundreds, and above them, far away, the tip of something marvellous, a feather, a balloon, music. In front of it on the pavement stands a footstool. She is of wood, three legs, a bit wobbly, a flower has been painted on her. People stand on her to get at the jam. She has never seen what is up there. It is always somebody else who says oh. She knows a great many soles. She has walked here, on her own, on three legs, as she has heard that today somebody will need her. Low three-quarter view, the whole egg and what it stands on in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* Could you see anything if you stood on me? asks the stool. I do not know, says the egg. I am round. Nobody has ever tried it the other way round. So then it makes itself small, and she climbs up, step for step, tock, tock, tock. Hatch: light, white gold, the plates unfold like a staircase, and at the top, between two small horns, sits a footstool, and under her is a baby, and she says it, for the first time: OH.

**Baby**
> Redesign the baby wyvern in image 1. Keep it a small round upright dragon on two short legs, with a big head, big eyes, stubby arms, two little flap wings and a round lid on its tummy, and change the rest as described. Cute and funny. The baby is carrying somebody. It has insisted on it. A small round dragon of white metal with golden edges, two little steps as wings, a halo that has slipped down round its tummy like a swimming ring. It is standing at the edge of the street at a carnival procession, its legs are trembling, its cheeks are puffed out, red with effort, for on its shoulders sits a snail, and on the snail's shoulders sits, no larger than a pea, a ladybird, and above her, they all wanted to see something too, a whole tower: a mouse with a flag, a guinea pig, a toddler with an ice cream, his father, a policeman, a giraffe. The tower is swaying as high as the third floor, and the baby at the very bottom sees only the knees of the man in front of it, and is beaming, as if it could see everything, since every one of them is calling down what is coming: an elephant! A drum! The footstool has pushed herself under its feet. The white-gold light round its little horns is the brightest point. Eye-level three-quarter view, whole creature from the horns to the feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* And what can you see? calls the giraffe. Knees, says the baby happily, very good ones! Then the parade stops. The biggest drummer of them all has seen it. He takes his drum off. Hup. Now the tower is on him. Now it sees the elephant as well. She waves. She has seen it for ages.

**Grown**
> Redesign the young wyvern in image 1. Keep it a slim upright dragon on two strong hind legs, with small arms, two swept-back horns, five long separate blades on each wing and a hammer-shaped tail end, and change the rest as described. Clever and dangerous. The water came in the night. Everybody has to go up. A slim dragon of white gold stands in a roaring flood up to its breast, its feet braced against the riverbed, trees, roofs, a whole bridge break against its armour, and its wings, five broad golden steps on each side, are stretched up like stairs to the sky, and on them they are climbing: families with bedding, a school class hand in hand, a baker with his dough, dogs, a piano is being passed from hand to hand, firemen, hens. It is holding a house over its head, with its light on, there is somebody in the window who is a hundred years old and is giving directions. Lightning, black water, waves like walls, and it is not taking one step back, its teeth are clenched. Between its horns, there where the very smallest are sitting, in a row, wrapped in blankets, it has made them a light so that they look there and not down, white gold, dazzling, the brightest point. The footstool is the lowest step. It is she who stands in the water. Low three-quarter view, dynamic pose, whole body, both wings and both feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* CLATTER, it has put everything down, but very gently, one after the other. Then the last one is the enemy. He is standing on his tower, the water is up to his chin, he has folded his arms. I do not need any help, he says. It bends its knees. It does not say anything. It just waits. Its back is very warm.

**Apex**
> Redesign the giant wyvern in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright dragon on two hind legs, with small arms, swept-back horns, heavy armour, nine long separate blades on each wing and a ring turning in its chest, and change the rest as described. Huge and overwhelming. It has lifted everybody up, once, at some time. You no longer remember it. You only remember what you saw. A dragon of white and gold stands at the edge of the morning, as large as the sky behind it, its armour is worn down on the shoulders, polished by all of the trouser seats, nine broad steps on each wing lead up like the stairs of a stadium, and there they are sitting, thousands, tiny, close together, pointing: THERE! The ring in its chest turns like a warm wheel, and its light falls upward, white gold, on to all of the faces, the brightest point. In front of them, behind the hills, the sun is coming up, the first of this year, they all see it. Only the dragon does not. Somebody who carries has got to keep his head down, otherwise the small ones slip off. It sees what it always sees: its own feet, a bit of grass. Beside it stands a footstool, her flower has almost been worn away. She sees shoes. Low camera looking up, seen almost from the front, whole body, both complete wings and the ring in the chest in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* What is it like? asks the dragon. Orange, they call, and now pink, and now it is like, like, oh. And then they have got no word for it, and it is quiet up there, and it nods. It is the quiet that it likes. Is it worth it? the stool has never asked that. She has never seen it either. Sometimes, says the dragon, I would have liked. It does not go on. Then somebody climbs down. One step, then another. It is a man with a grey beard, he had been up there once with sticky fingers and had screamed with joy. He stops in front of it. He looks at the great bent neck. He is as large as its little toe. He bends his knees. He holds his hands behind him, like a stirrup. Hup, he says. The dragon has to laugh, everything clinks. But behind him there is a second one, a woman with a pram, and then the baker, then the whole stadium comes down the steps, and they all push their shoulders underneath, and one, two, HUP, it has lost its footing, it is as light as it was when it was small. It lifts its head. Oh, says the dragon. They had got no word for it either. On the top, on its nose, stands a stool. The enemy is standing right at the bottom. He is not letting go.


### 9.11 Genesis (Golden Burger)
**The world came in a flat box, with instructions. It was nearly finished, and then there was one part left over.**

**Colours:** first green #4FE2AA, life gold #FFD55C, cardboard #C99B62, drawing blue #2D7FA8, deep teal #0C4A55.

**Everyday moves:** Idle: turns the instructions round. Walk: on the other side of the box it says something else. Run: that bit there belongs on the left. Eat: the dowels; it thought they were biscuits.

**Moment it gains the mutation (30 frames):** A box lands in the nothing, THUD (1-12); WORLD, MEDIUM, 2 PERSONS; it opens the lid, sea-green light; parts fly out and click into it: coastlines on its plates, a river as a groove, screws of gold, forests with a little plug underneath, its blades are boards, drilled, numbered (13-18); click, mountain in hole A; click, sea in hole B; it reads; it has put the sky in upside down; it is staying like that, blue looks better; there is a small part left over; it looks round; it pushes it under the rug (19-30).

**Its powers:** Iron Bash becomes step 4: insert enemy in slot C, do not tighten yet. He is a bit wobbly. Afterwards somebody puts a folded bit of cardboard under him. Golden Age and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a heavy egg with thick overlapping plates, rivets and one glowing crack, and change the rest as described. The shell is an egg that has been put together from numbered pieces, a strip of sea, a strip of desert, a strip of jungle, gold screws, dowels, holes that are still empty, half of it still lies beside it, and through the unfinished spot one looks in, sea green and gold light is flowing out like a warm spring, the brightest point. It is standing in an enormous nothing on a torn-open cardboard box, polystyrene, a sheet as large as a meadow with small drawings on it: a little man is smiling, next to him a crossed-out little man is crying. In front of it lies a hex key. He is small, bent, steel, one comes in every box. He has built everything here, every mountain, with his own hands, or rather with his one foot. Afterwards he is always thrown into a drawer, to the other forty. Nobody has ever fetched one out again. So he is working as slowly as he can. He has been on the last screw for a while. Low three-quarter view, the whole egg and what it stands on in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sea green and gold rim light, deep teal black background.

*Animation and VFX:* Nearly done, says the egg. Yes, says the hex key, nearly. He turns. He turns a bit back. It has noticed it. It says nothing, it loosens a screw at the back with its tail and says: oh, look, there is another one. Hatch: step 12: clonk; all of the sides fall outward, meadows roll out, a small sea runs over the edge, and there sits the baby on the instructions and has got step 13 in its mouth.

**Baby**
> Redesign the baby wyvern in image 1. Keep it a small round upright dragon on two short legs, with a big head, big eyes, stubby arms, two little flap wings and a round lid on its tummy, and change the rest as described. Cute and funny. The baby is building. It does not need any instructions. A small round dragon in green and gold, a continent on its tummy as a lid, dowels as horns, two leaves of cardboard as wings, a pencil behind its ear. It is sitting in the middle of half a world on the floor and is hammering, with its tongue out, a last piece into a gap where it does not belong, and everything round it is finished, in its way: a fish has got legs and is looking down at them, an elephant has been put together with the trunk at the back, he is smelling things he did not want to know, a tree is growing out of a cow, a waterfall is running upward, neatly, into the cloud, the zebra lies there in two bags, black and white. The penguins got the wings from the wrong bag. On the edge of the box lies a big heap of screws that were left over, it has put a daisy on top. The hex key is standing on its head. The gold and sea-green light under its tummy lid is the brightest point. Eye-level three-quarter view, whole creature from the horns to the feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sea green and gold rim light, deep teal black background.

*Animation and VFX:* Done! It gives the world a push. It turns. It wobbles a bit. It goes dark on one side. Oh, it says. Something must have come loose there. It looks at it for a while, how the light travels round, how it gets dark, and then light again. It decides that it was meant to be like that.

**Grown**
> Redesign the young wyvern in image 1. Keep it a slim upright dragon on two strong hind legs, with small arms, two swept-back horns, five long separate blades on each wing and a hammer-shaped tail end, and change the rest as described. Clever and dangerous. DO NOT SHAKE, it says on the box. It fell down the stairs. A slim dragon in sea green and gold dives through an exploding building kit as large as a galaxy, parts whirl round it, mountain ranges with drill holes, a folded ocean opens up like a sail, WHOOSH, jungles on boards, five numbered planks as long as rivers on each wing, it is catching everything in flight and banging it in, CLACK, Alps, CLACK, Africa fits into the other one, just about, CLACK, its hammer tail is driving volcanoes into their holes like nails, and every time lava sprays gold, and wherever something clicks into place, there is life at once: herds gallop off over the edge before the next piece is there, birds spill out of a bag, a whale is waiting on the cardboard for his sea, hurry, hurry. Instructions in all languages burn up in the glow. In its chest turns the core, number one, the first part, gold, sea green at the edge, dazzling, the brightest point. Between its teeth, glowing from so much turning, the hex key. Low three-quarter view, dynamic pose, whole body, both wings and both feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sea green and gold rim light, deep teal black background.

*Animation and VFX:* CLATTER: eight thousand screws. The enemy is standing on step 9. Step 9 has not been tightened yet. He notices it by the noise. He remains very, very still. Do you have, he says, without moving his lips, that little bent thing?

**Apex**
> Redesign the giant wyvern in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright dragon on two hind legs, with small arms, swept-back horns, heavy armour, nine long separate blades on each wing and a ring turning in its chest, and change the rest as described. Huge and overwhelming. It is finished. It has been finished for ages. It is only that it has never told anybody that there was a part left over. A dragon as large as the morning lies curled round a young world, its armour is green hills, rivers of gold run in the grooves, woods on its shoulders, sheep, nine wide boards on each wing, with numbers, overgrown with flowers. The whole sky is light blue, everything is going as it should, tides, bees, cherry trees. Only the dragon does not sleep. It is holding its great claw closed, it has been doing that since the first evening. In its chest the ring is turning, gold and sea green, the brightest point. Before it, trodden into the meadow, soft from rain, lie the instructions, open at the last page, a little man is smiling there, arms up. And beside it in the grass, half in the earth, stands a small bent key. He had been given a drawer. He went back. He knew as well that something was not right. Low camera looking up, seen almost from the front, whole body, both complete wings and the ring in the chest in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sea green and gold rim light, deep teal black background.

*Animation and VFX:* Show me, says the hex key. The dragon opens its claw. A tiny part is lying in there, smooth, gold, no number. I have looked on every page, it says, I have taken apart half of Norway. I believe it holds everything together. Some day it will all collapse, and it was me. That is why I hold it so tight. The key turns it over. He has held every screw in this world, he knows each of them, he has been so slow. That does not belong to any hole, he says. That is a spare. What for? For when something breaks. It looks at it. But everything does break, it says, all the time, something, somewhere. Yes, says the hex key. They look down at the world. There a small girl is sitting on a step, something has just broken, one cannot see it from here. The dragon lowers its claw, quite slowly, and puts the golden thing in her pocket. She has not noticed it. She gets up after a while. In the claw there is another one. And another. That is what it has been like since then, it never runs out. You have got one too. Feel for it. The hex key has never been back in the drawer. Something always needs tightening. The enemy is still on step 9. He has made himself comfortable.


### 9.12 Supernova (Star Candy)
**It has got to sneeze. It has had to for six hundred years. It is holding it in. For your sake.**

**Colours:** white-hot #FFFBE6, tickle orange #FF7C1C, nose red #DC2412, pepper black #160A08, hanky gold #FFD34F.

**Everyday moves:** Idle: ah. Walk: aaah. Run: AAAH; false alarm. Eat: no pepper; WHO PUT PEPPER ON THAT?

**Moment it gains the mutation (30 frames):** Something flies past, a tiny bit of fluff (1-12); its nose twitches; it holds a claw under it; its plates turn black, and orange light runs up inside its neck, to the front, more, more; ah; its eyes close to slits; aah; everybody in the street lies down (13-18); aaaah; its blades stand straight up; the clouds are being sucked in; the sun holds on to something; quiet; it opens one eye; gone; it was a false one; everybody gets up, dusts themselves down (19-30).

**Its powers:** Iron Bash becomes HATSCHOO. The enemy is in Portugal. He writes that the weather is fine, and: bless you. Supernova and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a heavy egg with thick overlapping plates, rivets and one glowing crack, and change the rest as described. The shell is an egg of pepper-black iron, swollen, it has got a nose, one can see that it is a nose, red-hot at the tip, all the rivets are trembling, orange light is running up in the joints, always further to the front, and at the nostril, tiny, sits a spark, white hot, blazing, the brightest point. It is lying on a pillow in a very quiet library, all of the readers have stopped breathing, a book is sliding quite slowly out of its shelf, towards the nose. In front of it lies a hanky. He is white, ironed, folded into a square, an initial is embroidered on him: T. Nobody knows who T is. He has been lying in a breast pocket for forty years, the tip looking out, for show. He has seen weddings. He has never been used. Once somebody cried next to him and took their sleeve. He knows what he is for. He has always been a bit afraid of it. Low three-quarter view, the whole egg and what it stands on in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white-hot orange rim light, dark ember red black background.

*Animation and VFX:* Ah, goes the egg. You can, says the hanky, use me, if you like. AAH. I have been ironed, he says, but that does not matter. Nobody in the library is moving. Hatch: HATSCHOOO! The lid of the egg goes through eleven storeys of poetry, all the books are open now, all at the best page, and the baby is sitting there with a surprised face. Bless you, says the hanky. He has got a crease. He is trembling with joy.

**Baby**
> Redesign the baby wyvern in image 1. Keep it a small round upright dragon on two short legs, with a big head, big eyes, stubby arms, two little flap wings and a round lid on its tummy, and change the rest as described. Cute and funny. The baby has got a cold. Everybody has been warned. A small round dragon of black metal with a thick, glowing red nose, a scarf, two little heater flaps as wings, a hot-water bottle as a tummy lid. It is sitting in bed, legs in a tub, its head tipped back, mouth open: aaaah. In front of it, in a straight line, as far as one can see through the house, they are standing prepared: the family behind the turned-over dinner table with colanders on their heads, windows open on both sides, the neighbours have taken their front door off, so that it can go through, then a field, a second village, they have put their washing out, it dries better that way, then the sea, a sailing boat is already lying in position, the sailor is holding up his thumb. A doctor with a very long spoon is standing by the bed, his moustache has begun to smoke. The hanky is holding himself stretched out between the bedposts like a goalkeeper. In its red nose it is glowing, white-hot and orange, the brightest point. Eye-level three-quarter view, whole creature from the horns to the feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white-hot orange rim light, dark ember red black background.

*Animation and VFX:* HATSCHI! The washing is dry. The sailing boat is in America. Everybody looks over the edge of the table. There it sits, and its hot-water bottle is steaming. Once more, it says. It always sneezes twice. They had forgotten that. They have only just put the door back in.

**Grown**
> Redesign the young wyvern in image 1. Keep it a slim upright dragon on two strong hind legs, with small arms, two swept-back horns, five long separate blades on each wing and a hammer-shaped tail end, and change the rest as described. Clever and dangerous. Aaaaaaah. That is what it is like when a mountain breathes in. A slim dragon, pepper black, orange glow in all its joints, stands on the roof of a skyscraper, leaning back, back, five blades on each wing stretched out straight, mouth wide open, and everything is being sucked in: clouds, flags, hats, a swarm of pigeons flying backward, cars are rolling up the walls, a helicopter, windows bulge outward, the lights of the city stretch into long threads, the whole sky has got a dent. Down in the streets a million people are holding on to lamp posts, legs in the air, and are pulling the same face: mouth open, eyes screwed up, it is catching. In its throat it is gathering, white, whiter, smaller, a dot, orange at the edge, dazzling, the brightest point, the night is as bright as noon all round it. The moon has pulled up her collar. In front of its nose, on a flagpole, tied on by two corners, flaps a small white hanky, embroidered with a T, and calls: I AM HERE! Low three-quarter view, dynamic pose, whole body, both wings and both feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white-hot orange rim light, dark ember red black background.

*Animation and VFX:* CLATTER: everything that it has sucked in falls to the ground. It has stopped. It has got one claw in the air. Everybody is waiting. The enemy has pressed his finger under its nose, he once read that this helps. It helps. He may not take the finger away now. He realises that slowly.

**Apex**
> Redesign the giant wyvern in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright dragon on two hind legs, with small arms, swept-back horns, heavy armour, nine long separate blades on each wing and a ring turning in its chest, and change the rest as described. Huge and overwhelming. Once every star has to sneeze. Afterwards there is a new one. But before that it makes such an effort. A dragon as large as a solar system sits at the edge of the dark, bent over, both claws pressed over its nose, its armour is pepper black, cracked, and behind it boils light, orange, red, white in the joints, nine blades on each wing are trembling so that they sing. Its eyes are squeezed shut, one tear is running, it is glowing. Before it lies everything that it does not want to blow away: small planets, blue ones, with washing lines, lit windows, sailing boats, somebody has just got a house of cards up to the seventh floor. Between its claws it is forcing its way out, white-hot, in thin rays, the brightest point. For six hundred years it has not said a word, since to speak one has to let go of one's nose. In front of it floats a hanky, tiny, ironed, folded. He has got a T on him. He has been practising for a long time how he should say it. Low camera looking up, seen almost from the front, whole body, both complete wings and the ring in the chest in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white-hot orange rim light, dark ember red black background.

*Animation and VFX:* You can let go, says the hanky. It shakes its head, quite fast. I know, he says. All of that there. But I have looked at it. It is not one that one can hold in. It is one that one has to hold OUT. Into something. He unfolds himself. He has never done that in front of anybody. Once. Twice. He is larger than one would think, he had been folded so small, he unfolds himself for a whole night, he covers half the sky, white, with old creases, like a map. In one corner there is a T. It is for: trust me, he says. He has only just thought of that. The dragon looks at him over its claws. Ah, it says. It lets go. HAAAAAAAA. All the lights go out. TSCHOOOOOOOOOO. In seven thousand years one will still be able to see it. And then it is silent, and on a small blue planet somebody is sitting in front of a house of cards, and it is still standing. He has put the eighth floor on. Outside the window hangs something in the night sky, gold, orange, white, huge, it is embroidered with young stars, all over. Bless you, say the worlds, a bit late, one after the other. The enemy is still standing there with his finger. Nobody has told him that it is over.


### 9.13 Eclipse (Moon Cheese)
**The shutter comes down in front of the sun. There is a sign on it: CLOSED. BACK IN 7 MINUTES.**

**Colours:** shutter black #06070D, slat silver #DCE5F2, corona white #FFFEF2, thin gold #E9B94C, awning blue #1E2A55.

**Everyday moves:** Idle: jingles a bunch of keys. Walk: rattles. Run: it is one minute to. Eat: its sandwich; exactly seven minutes.

**Moment it gains the mutation (30 frames):** It looks at its watch (1-12); it is time; RRRRRRRRR, a roller shutter of black slats runs down over its armour from the neck to the feet, silver edges, the light goes with it, strip for strip, its blades are awnings that fold in (13-18); clack; night; only at the edges, all the way round, a thin white ring is still squeezing out; a small sign swings; somebody knocks; he only wanted a pound of daylight; he looks at his watch as well; behind it somebody is unwrapping a sandwich (19-30).

**Its powers:** Iron Bash becomes the shutter: RRRRRRRRRUMMS. The enemy had his foot in the door. Now he has a very flat shoe. He is going to wear it on special occasions. Eclipse and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a heavy egg with thick overlapping plates, rivets and one glowing crack, and change the rest as described. The shell is an egg of black metal slats like a closed roller shutter, silver edges, a heavy padlock at the bottom, and behind it somebody has left the light on: all the way round the edge a thin white ring with a golden rim is squeezing out, dazzling, the brightest point. It is standing in a street in the middle of the day, only that it is night, just here, as wide as a shop, people with shopping bags are standing in front of it and look at their watches, a cockerel has shrugged. In front of it on the step lies a sign. Of enamel, with a little chain, on the front it says OPEN and on the back CLOSED. He has never known which of the two is his face. They turn him round every morning, every evening. He says what he is told. When he is hanging there, he can only ever see one side: when he says OPEN, he looks into the shop. When he says CLOSED, he looks in there as well, and it is dark. Low three-quarter view, the whole egg and what it stands on in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong silver white with a thin gold edge rim light, blue-black background.

*Animation and VFX:* What am I today? asks the egg. The sign looks down at himself. He cannot see it. Wait, he says, I will turn round. He jingles. What does it say? You are going round and round, says the egg, I can read both. Hatch: key, clack, RRRRRRRR, the shutter shoots up, daylight falls out into the street like a load of oranges, and the baby is standing there in an apron: please do not push.

**Baby**
> Redesign the baby wyvern in image 1. Keep it a small round upright dragon on two short legs, with a big head, big eyes, stubby arms, two little flap wings and a round lid on its tummy, and change the rest as described. Cute and funny. The baby has been given the key for today. Only for today. A small round dragon of black slats with silver edges, a little roller shutter on its tummy, two striped awnings as wings, a bunch of keys as large as itself. It is standing in the sky in front of the sun at a cord and is pulling: RRRRR, down, RRRRR, up, RRRRR, down, it thinks that it is fantastic. Underneath is the world, day, night, day, night: cows lie down, stand up, lie down, a grandfather is sitting on his bed with one sock on, for the eleventh time, hens lay egg after egg, in a chain, a bride and groom are saying good evening, good morning, good evening, a sunflower has tied a knot in herself, an owl and a cockerel are screaming at each other. Two children do not have to go to bed, they have got to go to bed, they do not have to. It has got a huge grin on its face. The sign is flapping on its chain, and is feeling sick. The thin white-gold ring round the shutter is the brightest point. Eye-level three-quarter view, whole creature from the horns to the feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong silver white with a thin gold edge rim light, blue-black background.

*Animation and VFX:* Then the cord comes off. It is holding it in its hand. The shutter is stuck in the middle. So half of the world has evening. Everybody comes out on to the doorstep, sits down, somebody has got a guitar. It looks at the cord. It puts it in its pocket. Nobody has to know that yet.

**Grown**
> Redesign the young wyvern in image 1. Keep it a slim upright dragon on two strong hind legs, with small arms, two swept-back horns, five long separate blades on each wing and a hammer-shaped tail end, and change the rest as described. Clever and dangerous. WE ARE CLOSED, and he has still got a foot in the door. A slim dragon of black steel slats with silver edges brakes in front of the burning sun, wings spread, five gigantic shutters on each side, and they come thundering down, RRRRRR-BANG, RRRRRR-BANG, one after another, strips of night fall across continents like a blind, towns go out in stripes, light, dark, light, dark, rays of sun are being cut off and fall to the ground like planks, a thief was just making off with a sack full of noon, he is standing in the sea now, glowing, caught in the one last strip. A bunch of keys as large as a cathedral bell is whirling on its tail. All round it the last light is pushing out through the one gap that is still open, a ring of white flames, one single diamond at the edge, golden, dazzling, the brightest point. At its neck swings a sign, madly, OPEN, CLOSED, OPEN, he cannot decide any more. Low three-quarter view, dynamic pose, whole body, both wings and both feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong silver white with a thin gold edge rim light, blue-black background.

*Animation and VFX:* CLATTER: a hundred padlocks, all of them shut. The enemy rattles at the door. There is a light on in there, he calls, I can see you! Inside it has gone quite quiet. Somebody is chewing. Come back in seven minutes, says a voice with its mouth full. He counts out loud.

**Apex**
> Redesign the giant wyvern in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright dragon on two hind legs, with small arms, swept-back horns, heavy armour, nine long separate blades on each wing and a ring turning in its chest, and change the rest as described. Huge and overwhelming. It has been on duty since the sun has had a shop. It has never once been inside. A dragon of black shutters, as large as the night, kneels before the sun, back to us, its wings, nine endless slatted panels on each side, silver at the edges, closed round her like two hands, and it is dark on all the worlds, stars have come out, dogs are silent, people are standing on roofs with their heads thrown back. All round its outline the light stands, a crown of white threads, a thin golden edge, trembling, the brightest point. Everybody believes that it is swallowing her. They beat saucepans to frighten it off. Its great head is laid on one side, against the black, it is listening. In front on its chest hangs the sign, enamel, chipped. CLOSED, he is saying to the whole universe. He has been shouted at so often for that. He is looking in the other direction, inward, as always. And he is the only one who has ever seen what happens there. Low camera looking up, seen almost from the front, whole body, both complete wings and the ring in the chest in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong silver white with a thin gold edge rim light, blue-black background.

*Animation and VFX:* Say, asks the dragon, what does she do in there? It has never asked. That is not done. It has only ever held the door. The sign is silent for a while. He has never told anybody, it says CLOSED on him after all. She takes her shoes off, he says. She sits down on a crate. She closes her eyes. She says nothing. For seven minutes she does not have to shine for anybody. Then she looks over at the door, every time, and says: thank goodness there is somebody standing there. Outside they are beating on saucepans. The dragon does not move. Something is running down its slats, silver. It had always thought that it was the one who turns off the light. It pulls its wings a little tighter, so that there is no draught. Eight minutes, today. Nobody has noticed it. Then, RRRRRRR, quite slowly, so as not to startle her, and the light comes, and everybody cheers, and not one of them means the dragon. It is holding the sign in its claw. What does it say on me now? he asks. On the back, in tiny letters, with a finger that was very hot, somebody has written something: THANK YOU, YOU TWO. The enemy has written off for a shutter. He has hung it in front of his mother's armchair.


### 9.14 Nebula (Nebula Smoothie)
**The fog machine at the school play. It was supposed to be only a little bit. Nobody has seen the stage since act one.**

**Colours:** stage violet #8C5AD8, spotlight pink #FF74C6, curtain plum #2B0F3F, footlight cream #FFF2D2, glitter mint #8BEBD6.

**Everyday moves:** Idle: pffff. Walk: one sees only the horns. Run: into the scenery. Eat: in the wings; that was the cake from act three.

**Moment it gains the mutation (30 frames):** Somebody whispers: and now, the fog (1-12); pfff; a small cloud, very pretty; pfffff; its plates loosen, become violet, pink, soft, curtains hang down over its blades, a spotlight hunts for it; PFFFFFFFFF (13-18); one sees nothing; one hears a crash; a king says his line to a broom; somebody is treading on somebody; in the cloud stars light up, they were meant for the ending; the audience is clapping, to be on the safe side (19-30).

**Its powers:** Iron Bash comes out of the fog from the wrong side. The enemy has bowed to the wall. Afterwards somebody hands him flowers. Nebula Veil and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a heavy egg with thick overlapping plates, rivets and one glowing crack, and change the rest as described. The shell is a dented stage machine in the shape of an egg, curved plates, rivets, violet lacquer, and out of a nozzle at the front fog is pouring, violet, pink, thick as cream, glitter in it, it is falling over the edge of the stage into the lap of the front row, and deep in the nozzle there is a light, white, pink at the edge, the brightest point. It is standing behind a red curtain in a school hall, ropes, a bucket, thirty children in costumes are holding hands from fear. In front of it on a string, slightly crooked, hangs a cloud. She is of plywood, painted light blue, on the back it says CLOUD, THIS WAY UP. She is allowed to come down in act two, stay for a minute, and then go up. She was so proud. Then she saw what is coming out of there. Real ones. That move. That are soft. She has got a splinter and two screw eyes. She is turning her back to the wall, so that one does not see the writing. Low three-quarter view, the whole egg and what it stands on in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet and pink rim light, deep plum black background.

*Animation and VFX:* Oh, says the egg, are you a real cloud? I only make steam. The plywood cloud looks over her shoulder. There is nobody else there. Well, she says. I have been painted. By hand? says the egg, in awe. Hatch: PFFFFFF, the curtain goes up on its own, far too early, the whole hall is violet, and somewhere in there it goes clonk, and then somebody says in the silence, very clearly: is it my turn?

**Baby**
> Redesign the baby wyvern in image 1. Keep it a small round upright dragon on two short legs, with a big head, big eyes, stubby arms, two little flap wings and a round lid on its tummy, and change the rest as described. Cute and funny. The baby has got a part. It is the third fog from the left. A small round dragon of violet metal, fog swells out of every joint, two little curtains as wings, a nozzle as a nose, a bedsheet with holes for the eyes, sewn for it by its mother. It is standing on the stage of a school hall, and from sheer excitement it cannot stop, pfff, pfff, pfff, the cloud has already filled everything right up to the ceiling, and one only sees what is looking out of it: Romeo's hat, he is kissing a floor lamp. The back half of the horse, alone, it is turning in a circle. A tree that is looking for its mother. The headmaster has wandered in from the side, and has now been crowned by mistake, he is taking it very seriously. The fathers in the front row are filming white. The plywood cloud is hanging over it on her string, and is lighting the way for it with a pocket torch. The white-pink spotlight that falls exactly on its little nozzle is the brightest point. Eye-level three-quarter view, whole creature from the horns to the feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet and pink rim light, deep plum black background.

*Animation and VFX:* Your line, whispers the cloud. It takes a deep breath. It has practised for six weeks. FOG, it says. It is quiet. Then the audience stands up. They cannot see one another, but one can hear that all of them are standing. Somebody in the third row is crying. That is its mother. She has recognised the voice.

**Grown**
> Redesign the young wyvern in image 1. Keep it a slim upright dragon on two strong hind legs, with small arms, two swept-back horns, five long separate blades on each wing and a hammer-shaped tail end, and change the rest as described. Clever and dangerous. The critic had yawned. In act one. A slim dragon of violet steel breaks through the back wall of the opera, fog explodes out of every joint, violet, pink, as tall as houses, it floods the stalls, the boxes, rolls down the marble staircase, out into the city, and whatever was only scenery now gets up in it: cardboard waves swell and have got real spray, a painted wood is rustling, wooden horses rear up, a knight of papier mache has drawn his umbrella and is charging, four hundred extras are suddenly an army, five velvet curtains on each wing crack like sails, the ropes whip, sandbags swing, spotlights cut through the steam in bright stripes. Singers hold on to their top notes. The chandelier is swinging over everything, somebody in armour is on it. In its wide-open nozzle throat the very last effect is building up, the one that was forbidden, white, pink at the edge, dazzling, the brightest point. Above it, on her string, full speed ahead, flies the cloud of plywood. Low three-quarter view, dynamic pose, whole body, both wings and both feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet and pink rim light, deep plum black background.

*Animation and VFX:* CLATTER, backstage. Somebody says a word that is not in the script. The enemy is standing in the fog, he has lost his bearings, he calls: where are you? A voice, very close: behind you! The audience is joining in, all eight hundred of them. He does not believe them. Nobody ever does.

**Apex**
> Redesign the giant wyvern in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright dragon on two hind legs, with small arms, swept-back horns, heavy armour, nine long separate blades on each wing and a ring turning in its chest, and change the rest as described. Huge and overwhelming. It was called in when nothing was finished. When the forest was missing, or the end. Then they said: put some fog there. A dragon like a theatre of steam rises up in an empty opera house at night, violet, plum, pink at the edges, as tall as the fly loft, its plates are old scenery, one still sees painted windows, half a Venice, nine curtains on each wing, worn at the folds, fog is flowing from it over all the rows of red seats like a quiet sea. In its chest the ring is turning like a spotlight that is looking for somebody, white, pink at the edge, the brightest point. It has always been there where there was a gap. Nobody has ever seen it. That was the whole point. On the stage one single lamp is burning. And from above, out of the darkness, on a frayed string hangs a cloud of plywood, light blue, chipped, and the spot where it says THIS WAY UP has been turned to the front for a long time. She does not mind any more. Low camera looking up, seen almost from the front, whole body, both complete wings and the ring in the chest in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet and pink rim light, deep plum black background.

*Animation and VFX:* Tomorrow they are pulling it down, says the cloud. I know, says the dragon. Pfff, a small one. I would have liked to see a play, just once. I have been in all of them. But one sees nothing from the inside. The cloud looks down at the eight hundred empty seats. She has got a line. She has known it since act two in nineteen fifty-eight, they cut it at the time. Sit down, she says. It sits down, in the middle, it takes up four rows. It holds its breath, and for the first time ever the fog clears. One sees the stage. There is a gap in it, as wide as everything. The cloud comes down, squeaking, into the lamplight. I, she says, and has to clear her throat, am the weather. It is the worst play in the world. She plays all the parts. There is a storm, she does it with one screw. There is a dragon in it, nobody ever sees him, but without him they would all have fallen into the hole. At the end it is so quiet. Then it claps, its great velvet claws, paff, paff, and the whole house is full of stars, which were meant for the ending. They have not pulled it down. Somebody had heard the clapping. The enemy has got a season ticket, behind a pillar. He sees nothing. He says it is marvellous.


### 9.15 Singularity (Black Hole Donut)
**It is yawning. It cannot stop. You are about to as well.**

**Colours:** nothing #000000, disc orange #FF9A3C, disc white #FFF1D6, stretched blue #5B7BFF, pillow rose #F0A6B8.

**Everyday moves:** Idle: blinks; longer each time. Walk: with its blanket. Run: it nodded off while running; it is still running. Eat: with its eyes closed; that was the plate.

**Moment it gains the mutation (30 frames):** It wants to say something (1-12); its jaw goes down; and further; its plates turn black, without any shine, its blades bend forward, everything leans toward its mouth, the lamp, the curtain, the word that you were about to say; a ring of light lies round its jaws, orange, white, slow (13-18); HAAAAAAAAAA; the walls get long; time stretches; it is still going on; clap; it smacks its lips; where were we? It is Thursday (19-30).

**Its powers:** Iron Bash becomes a yawn. The enemy knows that one must not join in. He presses his lips together. His nostrils are quivering. He is thinking of pineapples. Event Horizon and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a heavy egg with thick overlapping plates, rivets and one glowing crack, and change the rest as described. The shell is an egg of the deepest black, one sees no plates, only that the stars behind it are bent, a pillow is under it, a nightcap hangs on its tip, pulled quite long, and across the front goes a slit like a mouth that is just opening, round it turns a thin ring, orange, white, blazing, the brightest point, and everything nearby is leaning toward it: the bedside lamp, a slipper, a glass of water, lying on its side in mid-air. In front of it on a book sits a bookmark. She is of ribbon and card, a small bear is painted on her, she is frayed at the edge. She lives on page three. It is a very thick book, with a dragon on the cover. Every evening it goes as far as page three, then somebody falls asleep. She has been living there for years. She knows that page by heart: and then the door opened and. She would give anything to know who was standing there. Low three-quarter view, the whole egg and what it stands on in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong thin orange-white rim light, pure deep black with faint stars background.

*Animation and VFX:* Are you asleep? whispers the bookmark. Nearly, says the egg. It is very deep down. Would you, she asks, perhaps want to read on for a little? Of course, it says, I am wide awa. Hatch: HAAAAAAA, the shell turns itself inside out, very slowly, the room gets longer, the slippers are coming past, clap, and there lies the baby on page three, with its thumb in its mouth. And then the door opened and, it murmurs. It is snoring.

**Baby**
> Redesign the baby wyvern in image 1. Keep it a small round upright dragon on two short legs, with a big head, big eyes, stubby arms, two little flap wings and a round lid on its tummy, and change the rest as described. Cute and funny. The baby is not tired. Not a bit. A small round dragon, black as a hole, a thin orange ring round its mouth, two corners of a blanket as wings, its tummy lid is a small round pillow. It is standing in the living room in front of the grown-ups, arms folded, late in the evening, and has just said: I am not ti, and now it has happened, its mouth is open, wider than itself, and everything is flying in: the cushions, the television with the news, he is still reading it out, sideways, the grandfather's slippers, a pudding, pulled out quite long, the cat with her claws in the carpet, the carpet. And all of the others are yawning too, in a chain, the parents, the goldfish, a portrait of the grandfather, outside a lamp post, the moon is holding a hand in front of her mouth. It has still got one finger raised: it had not finished speaking. The bookmark is hanging on to the curtain. The thin orange-white ring round its mouth is the brightest point. Eye-level three-quarter view, whole creature from the horns to the feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong thin orange-white rim light, pure deep black with faint stars background.

*Animation and VFX:* Clap. It is very tidy in the living room now. Everybody is standing there in their socks. Red, it finishes. Then it falls over forward. They carry it to bed. Halfway there it puts the news back, one hears it from under the blanket: and now the weather.

**Grown**
> Redesign the young wyvern in image 1. Keep it a slim upright dragon on two strong hind legs, with small arms, two swept-back horns, five long separate blades on each wing and a hammer-shaped tail end, and change the rest as described. Clever and dangerous. Somebody yawned in a theatre once. It was passed on. It has been round the world twice and has grown. A slim black dragon hangs over a city at midnight, motionless, its blades, five on each wing, bent forward like lashes, and its jaws are open, as wide as a stadium, perfectly black in there, round it a wheel of light is whirling, orange, white, dazzling, the brightest point, and they are all being drawn in, slowly, softly, quite without fear: whole rows of houses get up in their nightshirts, stretch, long, longer, blue at the front, bridges roll themselves up like cats, ships, a football team with its goal, aeroplanes with little sleep masks on, and everyone who sees it has to do it too, down in the streets they stand in their thousands, mouths open, the hippopotamus at the zoo is in the lead, clock hands droop. Sheep are flying past by the million, no one is counting them any more. The bookmark is clutching the corner of a page that is flapping in the storm: and then the door opened and. Low three-quarter view, dynamic pose, whole body, both wings and both feet in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong thin orange-white rim light, pure deep black with faint stars background.

*Animation and VFX:* CLATTER, very slowly, like in a dream, every spoon takes a whole minute. The enemy has thought of everything: he has had eleven cups of cocoa. He is wide awake. He is trembling. It looks at him kindly. It does not say anything. It just opens its mouth. A tiny bit.

**Apex**
> Redesign the giant wyvern in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic upright dragon on two hind legs, with small arms, swept-back horns, heavy armour, nine long separate blades on each wing and a ring turning in its chest, and change the rest as described. Huge and overwhelming. It has been awake since the very beginning. Somebody has got to turn the light off, when all of the others are asleep. A dragon of blackness lies round the end of the world, curled up like a dog, so large that stars run round its back, its armour without any shine, nine blades on each wing folded in, heavy, its eyelids are down to a slit. Its mouth is open a little. Round it turns a ring, orange, white, slowly, like the light of a night lamp on a ceiling, the brightest point. And in front of it lies everything that is still left: a handful of galaxies, tucked in, breathing. It is fighting. One sees how its head sinks, jerks up, sinks. If it yawns now, then everything is gone. If it goes to sleep, nobody is keeping watch. Between its claws lies a thick book, open at page three. And on it sits a bookmark, the bear has faded, the ribbon has got only three threads left. She has never pushed it. She knows what it is like when one is so tired. Low camera looking up, seen almost from the front, whole body, both complete wings and the ring in the chest in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong thin orange-white rim light, pure deep black with faint stars background.

*Animation and VFX:* And then the door opened and, it reads. It is the billionth time. Its eyes fall shut. It gives a start. Sorry, it says. From the start. The bookmark looks at page three. Then she does something that bookmarks never do: she lets go. She slides down, over the edge, and lies down on page four. I will read, she says. You just listen. She has never seen any of these words before. She reads badly. She stumbles. And then the door opened, and there was nobody standing there who wanted anything. There was only somebody who said: I have slept enough, I will take over now. You can lie down. The dragon has raised its head by one inch. Does it really say that? it asks. She looks down at the page. It says something about a postman. Yes, she says. It breathes out, for a long time. HAAAAAAAAAA. But it is a quite soft one, and it goes inward only as far as the blanket: that gets pulled up, round all of them. Clap. The ring goes dimmer. It is asleep. And nothing ends. It only gets nice and dark. The bookmark is sitting at the edge with a torch. She has read right through. We cannot tell you who the postman was for. You were just about to fall. The enemy lasted until the third cup.


## 10. Build notes
- **Order:** normal Apex, Grown, Baby, Egg first, then mutations. No image, no model: I need your picture of each one before I build it.
- **Rig:** the same `Master_Biped` as 004, 007, 008, 019, 023, 025 and 029. Nothing new to make. The inner blades follow Wing1, the outer blades Wing2, so that the fan opens in two steps.
- **The arms are short, the bones are not missing:** a wyvern usually has no arms. This one has two tiny ones, because the locked rig has arm bones and because it is funny. They must never touch the ground.
- **Wings that fan:** each blade is its own hard piece, pinned to one wing bone with full weight. Blades never bend. Overlap them by a hand's breadth, or gaps show when they open.
- **The stuck things:** up to 6 small models on a phone and 10 on a computer: spoon, key, pan, bell, fork, bicycle lamp, each under 80 triangles. They are held at fixed points on its back and tail by script, never on its face.
- **The cue, the spoons fall:** in frames 1 to 6 the script drops them to the ground with a short bounce, at frame 24 they fly back one by one, the teaspoon last. They only belong to it. Never pull in real things of the arena or of other players.
- **If nothing is stuck to it at this moment:** the cue still has to be seen. Then it drops three spoons that appear from under its plates.
- **Mirror armour:** no real mirrors. Use a painted texture with sky, horizon and ground in it, plus a little `Reflectance` on the largest plates only. That looks better on phones and costs nothing.
- **The core ring:** a separate flat ring, under 300 triangles, turned by script in front of the chest. Baby shows only light under its lid, Grown a core without a ring, Apex the ring.
- **Model:** 3D shape from your `_Clean` image, cleaned in Blender to the triangle limits in section 2, painted texture plus a glow map. Nine blades on each side are the biggest part of the budget: under 120 triangles each. Mutation pieces count toward the limit.
- **Do not mix up:** 001 is a dragon with a treasure, 006 is golden, 019 wears a helmet and clacks, 022 has screws. 030 is the one that stands on two legs, has separate blades as wings and has things sticking to it.
- **Words in the pictures:** image tools often spell badly. If the writing on a sign goes wrong, write: "Remove the text from the sign. Keep everything else identical." No real brand names on the lunch box, the pocket tool, the puzzle cube or the vending machine.
- **Blades are wings:** in this game nobody gets cut. Foes end up with a straight fringe, ringing ears or a flat shoe. Keep it like that in the clips.
- **Swarms:** trolleys, planets, tools and furniture are at most 12 small pieces at the same time, half of that on phones. The stuck things count as well.
- **Black mutations:** Voidtouched, Supernova, Eclipse and Singularity need a bright edge on the texture or a `Highlight`, or the shape is lost on a dark arena.
- **Effect size:** Egg shows the core only, Baby one funny accident, Grown one floor or drawing effect, Apex everything. Lower the particles on phones.
- **Bright light:** keep full-screen white under a quarter of a second and never flash quickly several times in a row, above all with Prismatic, Supernova and the day and night of Eclipse; it can be dangerous for some players.
- **Loud sounds:** the clatter comes before every single attack. Make it short, under half a second, not too high, with three different versions, or it gets annoying.
- **Sounds that are missing:** the clatter with the teaspoon at the end, and the tling when something sticks. Neither is made yet.
- **Timing:** about half a second of wind-up, brightest in the first quarter, quick fade. The largest flash belongs to evolution, gaining a mutation and the ultimate.
- **Not tested yet:** no image, model, sound or animation has been made from this file. The falling spoons as a cue and the fan of hard blades on two wing bones are ideas that have to be built. Only the effects in section 11 are built.

## 11. Built VFX for every interaction
These effects exist: 117 for this creature, plus 60 for its 15 mutations. They are in `assets/vfx/creatures/CreatureVfx.rbxm`, and a picture of each is in [vfx/030_VFX.jpg](vfx/030_VFX.jpg) (mutations: [Mutations_VFX.jpg](../_SHARED/Mutations_VFX.jpg)).
17 are made for this creature alone; change them in `LineRecipes.luau`. Names with ^ are shared by Metal creatures and names with * by all creatures, in this creature's colours and shapes; change them in `Recipes.luau`. Shared foods and combos also play this creature's own twist on top. Then run `lune run BuildCreatureVfx`.
Not done yet: the game does not play them (a separate step), nobody has looked at them in Roblox Studio, and the pictures in `sprites/` need uploading, with their ids in `Sprites.luau`.

**Egg**

| Effect | What the player sees |
|---|---|
| EggAura | black iron, a hot core, slow sparks |
| EggWobble | a hammer rings somewhere |
| EggTouch * | a soft ring and a few blades answer the hand |
| EggHatch | three hammer blows: the third one breaks it |

**Everyday**

| Effect | What the player sees |
|---|---|
| Idle | light slides over its armour |
| Walk * | its own print glows and fades under each step, blades jump up |
| Run | its claws strike sparks from the ground |
| Jump * | a ring stays where it left the ground |
| Land * | dust ring and a small bounce of blades |
| Happy | it fans its blades: shhhing |
| Bored * | it blows out a few blades and watches them |
| EatBite * | blades chip off at each bite |

**Growing**

| Effect | What the player sees |
|---|---|
| GainXp * | a few blades fly into its chest |
| LevelUp * | its sign opens on the floor, blades lift it in a pillar of light |
| EvolveBaby | clank, clank, sneeze: bolts everywhere |
| EvolveGrown | blades fan out from its back, one, two, three, all |
| EvolveApex | molten metal pours over it, cools, and it opens its eyes in mirror armour |
| ApexAura | a gold ring in its chest, blades hang in the air |
| LearnPower * | blades fly into its head and light up |
| GainMutation * | it goes dark, then bursts out in its new colours |
| EmpoweredGlow * | a bright outline of light and slow gold sparks that stay on |
| FavouriteFood * | hearts burst out with its blades |
| RefuseFood * | a grey puff; the food bounces off |

**Player and base**

| Effect | What the player sees |
|---|---|
| Petted * | hearts float up |
| Placed * | its sign lights up on the floor under it |
| PickedUp * | a short trail of blades from the floor |
| GiveMoney * | coins jump out of it |
| Stolen * | a red alarm ring and sweat drops |
| Saved * | a shield flashes, then hearts |
| Sold * | it turns into light and coins |
| Fused * | light is drawn in, a pause, then a huge flash |

**Swallowing a food**

| Effect | What the player sees |
|---|---|
| FoodBreadCrumb * | golden crumbs hop round its head; its scales ripple and ring |
| FoodTaco * | a glowing taco shell snaps shut round it and rings; its scales ripple and ring |
| FoodBanana * | it skids, a yellow streak under its feet; its scales ripple and ring |
| FoodNoodles * | a noodle whirl winds round it; its scales ripple and ring |
| FoodIceCream * | brain freeze: ice snaps shut on its head and pops off; its scales ripple and ring |
| FoodHotSauce * | it turns red and fire shoots from its mouth; its scales ripple and ring |
| FoodSushi * | two clean cuts cross in the air; its scales ripple and ring |
| FoodPizza * | melted cheese drips and sets into a golden plate; its scales ripple and ring |
| FoodEnergySoda * | fizz, lightning, and it shakes into a blur; its scales ripple and ring |
| FoodDragonFruit * | it burps a curl of pink fire; its scales ripple and ring |
| FoodLuckyTaco * | four-leaf clovers spin round it; its scales ripple and ring |
| FoodGoldenBurger * | a golden sunrise opens behind it; its scales ripple and ring |
| FoodStarCandy * | all the light goes in, silence, and it explodes; its scales ripple and ring |
| FoodMoonCheese * | night falls round it and a huge crescent rises; its scales ripple and ring |
| FoodNebulaSmoothie * | pink and violet clouds pour out, stars light in them; its scales ripple and ring |
| FoodBlackHoleDonut * | the hole swallows everything near it and spits it back; its scales ripple and ring |

**Finding a combo**

| Effect | What the player sees |
|---|---|
| ComboMix * | the foods circle its head and are crushed together; a salute of swords |
| ComboStreetFeast * | a night market lights up, plates land in a ring; a salute of swords |
| ComboSweetSlip * | a frozen banana slide carries it round; a salute of swords |
| ComboSnackBox * | a box of light bursts open full of snacks; a salute of swords |
| ComboSpicyTaco * | a burning taco races round it; a salute of swords |
| ComboFireRoll * | it curls into a black and red wheel of fire; a salute of swords |
| ComboPartyNight * | coloured spots, notes and confetti on the beat; a salute of swords |
| ComboTropicalInferno * | a volcano with palms erupts under it; a salute of swords |
| ComboCosmicDiner * | a flying diner beams dinner down; a salute of swords |
| ComboStarfall * | shooting stars rain into a dark pool and leap out again; a salute of swords |
| ComboBigBang * | five lights fall together, white, then a new universe; a salute of swords |

**Own battle powers**

| Effect | What the player sees |
|---|---|
| PowerBasic | a wing edge: clean cut |
| PowerFirst ^ | Iron Bash: one hammer blow, sparks to the sky |
| PowerSecond ^ | Steel Plate: plates slam on, one, two, three |
| UltimateCharge | every blade in the arena stands up |
| UltimateStrike | a rain of swords, and then the dragon |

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
| Enter | a sword falls. It was a wing |
| Windup * | light gathers in its chest: the cue to dodge |
| Charging * | rising rings and sparks while it charges |
| DashIn * | speed lines and a ring behind it |
| DashAway * | a puff and a line of blades where it was |
| DodgeStep * | a quick side streak |
| PerfectDodge * | time seems to stop: a bright ring and a clear flash |
| Counter * | it turns the blow round and throws it back as blades |
| Hurt * | a hit star and flying bits |
| StrongHit * | a big gold hit star, cracks in the floor, flying blades |
| WeakHit * | a small dull puff |
| Blocked * | a shield plate lights where it was hit |
| Clash * | two lights push against each other, sparks everywhere |
| SwapOut * | it turns into light and shoots up |
| SwapIn * | light falls down and it stands in it |
| KnockedOut | armour drops, plate after plate |
| Win | swords crossed over its head, gold light |
| Lose * | a small grey rain cloud |

**Status effects**

| Effect | What the player sees |
|---|---|
| StatusBurn * | flames sit on its back, smoke above |
| StatusStun * | blades circle its head |
| StatusShield | scales lock into a wall of mirrors |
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
| Genesis | one drop divides again and again into new life | cells and small leaves of light swim round it | grass and coral sprout and fade | life runs out in rings: water, grass, flowers |
| Supernova | it goes black and small, then a flat ring of fire | fire arcs and embers | the floor glows and cools | half a second of black, then the biggest flash |
| Eclipse | a black disc covers it; one diamond flash | crescents circle; only its edge shines | a round moon shadow slides ahead | all dark, the shadows tick, the diamond strikes |
| Nebula | a cocoon of silk with stars in it is pulled away | cloud and silk drift, stars light up | a puff of violet cloud | it becomes a cloud over the arena, stars switch on in it |
| Singularity | everything slides in to a dot, then a thin ring snaps out | sparks fall inward, a thin disc turns | the floor dips like a sheet | sound stops, all is dragged in, a ring of light blasts out |
