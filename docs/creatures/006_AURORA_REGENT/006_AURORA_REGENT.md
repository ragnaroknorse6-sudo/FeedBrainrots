# 006 Aurora Regent: complete creature file

Epic, Light. A lion with antlers and a mane of living light. It starts as a cub that is afraid of the dark, and in the end the dark is afraid of it.
Egg: Dawnmane. Baby: Glowcub. Grown: Brightmane. Apex: Aurora Regent.
The master design is your antlered lion reference (it is not in the project folder, so the looks here come from docs/DESIGN_BOOK.md; if your picture differs, the picture wins).

**Contents:** 1 Skeleton, 2 Stages, 3 Everyday animations, 4 Evolution, 5 Powers, 6 Food, combos and status effects, 7 How to make the images, 8 Normal look, 9 Its 10 mutations at all 4 stages, 10 Build notes, 11 Built VFX. The names of all its pictures, models and clips are in [RESOURCES.md](RESOURCES.md).

## 1. Skeleton
**Creature: `Master_Quadruped`, the same locked 18 bones as 001, 003 and 005. No new bones.**

```
RootBone                 whole body: leaps, landings
└ HipBone                weight, pounce, sway
  ├ SpineBone            chest, chest gem, the lower half of the mane
  │ ├ HeadBone           face, antlers, the upper half of the mane
  │ │ └ JawBone          yawn, chew, roar
  │ ├ LeftFrontLeg  └ LeftFrontFoot
  │ ├ RightFrontLeg └ RightFrontFoot
  │ ├ LeftWing1     └ LeftWing2         not used, it has no wings
  │ └ RightWing1    └ RightWing2        not used
  ├ TailBone                            tail with a tuft of light
  ├ LeftBackLeg     └ LeftBackFoot
  └ RightBackLeg    └ RightBackFoot
```

**The golden shadow, its signature:** every other creature has a dark shadow. This one is made of light, so its shadow is gold. And the shadow does not show what it is, it shows what it feels. The Baby's shadow is a giant roaring lion with huge antlers. The Grown's shadow combs its mane. The Apex's shadow is still the small cub, holding on to its tail. Just before each attack, the shadow does the move first: that is the player's cue.
**How the shadow works:** one flat glowing picture on the floor under GroundAttachment, 4 to 6 poses in one image, changed and stretched by script. No bones.
**The mane is its face:** calm, it flows like water. Happy, it puffs into a ball. Afraid, it lies flat and goes out. Angry, it stands up straight, and the light runs from the roots to the tips.
**Egg: `Master_Egg`:** RootBone (cloud cushion, floor) and ShellBone (shell and fringe). At the hatch the shell is swapped for an upper and a lower half moved by script, so it can open like a sunrise.
**Attachments:** GroundAttachment, ChestAttachment (gem and aura), MouthAttachment, LeftHandAttachment and RightHandAttachment (front paws). The egg has Ground and Chest only.
**Mutation parts never add bones.** Antlers, crowns, masks and the upper mane follow HeadBone, collars and the lower mane SpineBone, shoes the Foot bones, tail pieces TailBone. Floating parts are separate small meshes moved by script.

## 2. Stages
| Stage | Model | Levels | Height | Shape | Character | Triangles |
|---|---|---|---|---|---|---|
| 1 Egg, Dawnmane | Egg | before hatching | 3 | tall cream egg, a thick golden mane all round its middle, two tiny antler buds on top, a cushion of cloud | purrs | under 1,500 |
| 2 Baby, Glowcub | Stage1 | 1-4 | 2.5 | round cub, huge head and paws, one wild tuft of mane, two soft antler nubs, tail like a night light | afraid of the dark; does not know that it is the lamp | under 4,500 |
| 3 Grown, Brightmane | Stage2 | 5-8 | 4 | long-legged and strong, a mane far too big for it, forked antlers, glowing paws | knows how good it looks, checks in every puddle | under 4,500 |
| 4 Apex, Aurora Regent | Stage3 | 9-10 | 6 | a king of light: antlers like a tree, a two-tone mane that flows behind it like the northern lights, a gem in the chest | quiet; it does not need to roar, and then it does | up to about 10,000 |

Heights are in studs and are my suggestion.
**Normal colours:** dawn gold #FFC95A, warm cream #FFF6D8, aurora mint #8DF0D0, aurora violet #B98CFF, deep honey brown #8A4B1E.
**Epic rule kept:** one huge crest, here the mane, and it gets the budget of glow and movement. The body stays clean fur in cream and gold, so that the mane shows. The wild effects belong to the mutations.

## 3. Everyday animations (30 frames per second)
A big cat: slow, soft, loose, and then very suddenly not. The mane follows the head 4 frames later, the golden shadow is 3 frames early.

| Clip | Frames | Bones that carry it | Baby | Grown | Apex | Effect |
|---|---|---|---|---|---|---|
| Idle | 60 loop | Spine breathes, Head, TailBone tip | hears a noise, makes itself big, it was its own stomach | throws its mane to the left, waits for applause, to the right | stands like a statue; only the mane moves, as if there was wind from the stars | light flecks lift off its mane |
| Walk | 30 loop | shoulders roll, paws cross in front | steps over its own paws, one is always too many | a catwalk, a real one | each step without a sound, and the floor lights up before the paw lands | a glowing paw print under each step |
| Run | 20 loop | Hip and Spine stretch and gather | front legs and back legs are having different races | long leaps, looks to the side to see who is watching | three leaps and it is there | a ribbon of dawn flows from its mane |
| Happy | 45 loop | Hip up, Spine twists, TailBone | catches its tail lamp, burns nothing, is amazed | shakes its mane in slow motion | closes its eyes and purrs, and the whole arena hums | it shakes and light sprays everywhere |
| Eat | 50 | creep 1-12, Jaw chews 13-38, swallow 39-50 | stalks the food for a long time; the food does not run away; victory | turns its head sideways so that nothing gets in its mane | lies down, crosses its paws, eats like a king | the food's own effect at frame 39 |
| Egg idle | 40 loop | ShellBone slow swell, fringe lifts | | | | warm light breathes out through the golden fringe |
| Egg wobble | 24 | ShellBone, RootBone | | | | a ray slips out of the crack |
| Egg hatch | 30, `TriggerVFX` at 18 | ShellBone | | | | it opens like a sunrise, rays fan out |

**Battle clips (24 frames each):**

| Clip | Motion | Marker |
|---|---|---|
| Ability_Free | paw up, claws of light come out 1-6, one swat 7-11, licks the paw as if nothing had happened 12-24 | `TriggerVFX` at 7 |
| Ability_Melee | crouches, bottom wiggles 1-7, pounces with both paws 8-12, rolls off sideways 13-24 | at 8 |
| Ability_Ranged | breathes in, all light runs out of the mane into the mouth 1-9, roars it out 10-14, the mane lights up again from the roots 15-24 | at 10 |
| Ability_AoE | rears up, antlers to the sky 1-10, comes down with both paws 11-15, stands inside the light 16-24 | at 11 |

## 4. Evolution
| Change | Animation | Effect |
|---|---|---|
| Egg to Baby (60 frames) | the purring stops 1-10; a line of light runs round the egg like a horizon 11-29; at 30 the upper half rises slowly, light fans out, the sun comes up out of an egg 31-45; it is a small bottom with a glowing tail, the wrong way round; it turns, yawns, and is frightened by its own light 46-60 | a yawn, a puff of light, a golden paw print |
| Baby to Grown (75) | night falls on the arena 1-15; the cub is afraid, its light gets small, only two eyes are left 16-29; its golden shadow bends down and touches it with its nose; swap at 30 while fully white; the mane catches light hair by hair from the forehead to the chest 31-54; one shake, and it is day 55-75 | sparks run along each strand, then the whole mane flares |
| Grown to Apex (90) | walks up steps of light that are not there 1-20, stops, looks back once 21-29; swap at 30; the antlers grow branch by branch and a star settles on every tip 31-60; it breathes in, and one roar pulls a curtain of aurora up from the floor to the sky 61-90 | the curtain rises behind it, mint and violet, a sun sign burns under its paws |

A mutation keeps these moves and swaps in its own material, colours and gain effect.

## 5. Powers
| Power | Stats | Clip | What happens |
|---|---|---|---|
| Bonk (basic) | 30, no cooldown | Ability_Free | a paw swat that leaves a print of light hanging in the air |
| Bright Beam (element 1) | 100, 8 s | Ability_Ranged | the whole mane goes dark and comes out of its mouth as one clean ray, as wide as the lion (`Torrent_Beam`) |
| Glow Guard (element 2, level 5) | shield, 14 s | Ability_AoE | the golden shadow stands up from the floor and closes round it as a globe with slow turning rings (`Aegis_Halo`) |
| Food and combo powers | from the food | Free, Melee, Ranged or AoE | use its colours #FFC95A and #8DF0D0, or its mutation's |
| Ultimate move | clip only, no power uses it yet | Ability_Ultimate 36f | the arena goes to night, its mane is the only sun 1-12, it closes its eyes and that goes out too 13-18, dawn breaks behind it: a roar of light from one side of the arena to the other 19-24, it is a beautiful morning, only the foe is lying down 25-36 |

Strong against Shadow and Cosmic. Weak to Poison and Mind. Heatwave helps it, Rainstorm hurts it.

## 6. Food, combos and status effects
It is Epic, so it eats the ten Common and Rare foods. **Legendary food is locked for it (your decision, 2026-12-29)**, and with it Genesis, Supernova, Eclipse, Nebula, Singularity and the combos Cosmic Diner, Starfall and Big Bang.

**What it does with each food. The effect fires on the swallow, frame 39 of Eat.** The built effect is the shared food effect, and its mane flashes gold; the last column is what the mane becomes for a moment.

| # | Food | Power | Eating animation | Swallow, mane and effect |
|---|---|---|---|---|
| 1 | Bread Crumb | Crumb Toss | hunts one crumb through half the arena | crumbs hop round its head; the mane goes crisp and golden like a crust |
| 2 | Taco | Shell Up | puts its whole face in, comes out with the taco as a muzzle | a golden taco shell snaps shut round it, the mane sticks out at the sides like salad |
| 3 | Banana | Slip Kick | peels it with one claw, very elegant | slips on the peel, all four paws up; the mane falls over its eyes |
| 4 | Noodles | Slurp | sucks and sucks, and it was its own mane | the mane turns into noodles, hot and steaming, with a fork in it |
| 5 | Ice Cream | Frost Jab | licks once with a tongue as big as a towel, gone | brain freeze: the mane freezes in the shape of a soft ice, with a cherry |
| 6 | Hot Sauce | Pepper Burst | "is that all?", waits, one eye twitches | red from the paws up, then the mane goes off like a match |
| 7 | Sushi | Blade Roll | plays with the fish until it is offended | two clean cuts; the mane falls into a perfect straight haircut |
| 8 | Pizza | Cheese Wall | takes it in its paws and pulls: a very long thread | the cheese flows into the mane and sets hard as a golden collar |
| 9 | Energy Soda | Sugar Rush | shakes the can first, big mistake | every single hair stands up; its shadow is running round without it |
| 10 | Dragon Fruit | Dragon Breath | kills it with a leap, looks proud | it burps pink fire; pink scales run once through the mane |

Lucky Taco (from the pack, no power): four-leaf clovers grow in its mane; it finds that suits it.

**Combo unlock (45 frames): the foods circle its head, it follows them with its eyes, bottom wiggling 1-14, it leaps and catches all of them at 15, holds them under its paws while they glow 16-30, then lifts its paws and lets the light go with the effect 31-45, aurora ribbons rising behind it.**

| Combo | Foods | What it does | Effect |
|---|---|---|---|
| Street Feast | Taco, Noodles | walks from stand to stand with a napkin round its mane | a night market lights up, plates land in a ring |
| Sweet Slip | Banana, Ice Cream | slides past on its back, one paw behind its head | a frozen banana slide carries it round |
| Snack Box | Bread Crumb, Taco, Banana | ignores the snacks, sits in the box | a box of light bursts open full of snacks |
| Spicy Taco | Taco, Hot Sauce | jumps through the burning taco like in the circus | a burning taco races round it |
| Fire Roll | Hot Sauce, Sushi | bites its tail and rolls | a black and red wheel of fire |
| Party Night | Pizza, Energy Soda | its mane is the disco ball | coloured spots, notes and confetti on the beat |
| Tropical Inferno | Banana, Dragon Fruit | lies in front of the volcano and has its belly tanned | a volcano with palms erupts under it |

**Status effects (animation of the body, then the effect):**

| Status | Body | Effect |
|---|---|---|
| Burn | blows on its mane, makes it worse | flames on its back, smoke above |
| Stun | the head circles, the golden shadow lies down and sleeps | lights circle its head |
| Shield | sits up very straight, eyes closed | a golden dome with turning rays |
| Heal | rolls on its back in a patch of sun | plus signs rise in a ring of light |
| Boost | the mane stands up, claws of light come out | arrows climb round it and its core burns |
| Cleanse | licks one paw, washes behind its ear, clean | a clean ring sweeps out and the flames go out |

## 7. How to make the images
Every prompt is complete: paste one, get one image. Save each picture in `images/` with the name in [RESOURCES.md](RESOURCES.md), for example `006_Stage3_Mecha.png`.
1. **Normal look first (section 8).** For the Egg, Baby, Grown and Apex attach your antlered lion reference as image 1.
2. Fix one thing per message, for example: "Make the mane twice as big. Keep everything else identical."
3. **Then the mutations (section 9).** Attach your finished normal picture of the same stage as image 1. This keeps it the same creature in all ten.
4. When you love one, paste this in the same chat to get the picture I build from. Its name ends in `_Clean`:

> Show exactly this creature again as a model sheet for a 3D artist: front three-quarter view, relaxed standing pose on all four legs, head up, mouth closed, legs apart, tail visible. Keep every shape, ornament, colour and surface pattern identical. Show the mane as large solid chunky locks with clear edges, not as loose hair or light. Show only the solid creature with empty space around it: no detached pieces, no golden shadow, particles, beams, smoke or floor effects. Even neutral studio light, plain mid-grey background.

(For an egg, replace the pose words with "upright on a plain floor".)

## 8. Normal look

**Egg: Dawnmane**
> Design a creature egg for a video game, the egg of the antlered lion in image 1. Use the colours of image 1, moved toward warm cream, dawn gold and a little aurora mint. The shell is smooth warm cream with raised golden sun rays on the lower half. All round the middle it wears a real lion's mane, thick chunky golden locks that turn mint at the tips and stand out in every direction as if the egg had just woken up. On top sit two tiny soft antler buds, one a little crooked. Above the mane runs a crack straight round the shell like a horizon, and light like a sunrise fans out of it in broad golden rays, the brightest point. It sits in a cushion of pink dawn cloud, and one very small paw made of light is reaching out of the crack and feeling for the cushion. On the floor its shadow is not dark but glowing gold, and it has the shape of a huge roaring lion. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aurora mint rim light, deep blue violet background.

*Animation and VFX:* The egg purrs, and the mane shakes with it. The golden shadow yawns, stretches, walks once round the egg and lies down again. The small paw pats about, finds the edge of the cloud, and pulls it in like a blanket.

**Baby: Glowcub**
> Redesign the antlered lion in image 1 as a baby pet for a video game. Cute and funny. A round cream cub with a huge head, enormous paws and a fat belly, two soft antler nubs like velvet buttons, and one single wild tuft of golden mane standing up on its forehead like a flame. The tip of its tail is a glowing bulb, and it holds the tail in both front paws in front of itself like a torch, against the dark. Eyes as big as plates, mint green, lower lip trembling, very brave. It is wearing its egg's cloud cushion round its shoulders. Freckles of light on its nose. Behind it, on the floor and up the wall, falls its shadow, glowing gold, and it is the shadow of a gigantic lion with a crown of antlers, roaring. The cub has not seen it. The bulb in its paws is the brightest point. Eye-level three-quarter view, whole body in frame, one lion cub only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aurora mint rim light, deep blue violet background.

*Animation and VFX:* It hears something, swings the lamp round: nobody. The golden shadow looks the other way and whistles. The cub breathes out, sits down on its own tail, and it is dark. A very small scream. Click, light.

**Grown: Brightmane**
> Redesign the antlered lion in image 1 as the young, stronger form of a pet for a video game. Proud and dangerous. A slender strong golden lion with long legs, in the middle of a leap turned toward us, claws of pure light out on one front paw. The mane is far too big for it, a storm of thick golden locks with mint tips thrown to one side as in an advertisement, sparks flying from it. Two forked antlers like polished ivory with gold in the grooves; one has a small chip, and a ring hangs on it. A scar through one eyebrow, a grin on one side with one long fang. All four paws glow and leave burning prints in the air. The tail ends in a whip of light. Its golden shadow on the floor stands on its back legs in front of a mirror and combs itself. The core of light in its chest, shining through the mane, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one lion only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aurora mint rim light, deep blue violet background.

*Animation and VFX:* It lands, throws its mane back, once, slowly, and all the light sprays off it like water. It looks at the opponent. It winks. The opponent is blind for a second, and that is when it leaps.

**Apex: Aurora Regent**
> Redesign the antlered lion in image 1 as the key art of a final boss pet for a video game. Huge, royal and overwhelming. A gigantic cream white lion stands on a cliff of night, chest forward, head high. Its antlers rise like two old golden trees, branch over branch, with a burning star on every tip, and between them the whole night sky turns. The mane begins at its cheeks as molten dawn gold, flows down over its chest and shoulders in locks as thick as rivers, turns mint, turns violet, and does not end: it streams away behind it and up and becomes the northern lights, curtains of light that fill the whole sky. A collar of gold in the form of sun rays holds a large cut gem in its chest that shines like a small sun, the brightest point. A calm, ancient, tender face, eyes like mint green mirrors. Its paws stand on glowing sun signs. On the ground in front of it lies its golden shadow, and it is the shadow of a very small cub that is holding on to the end of its tail. Low camera looking up, three-quarter view, whole body, antlers and mane in frame, one lion only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aurora mint rim light, deep blue violet background.

*Animation and VFX:* Not a sound. The mane stops. All the stars on its antlers go out, one, two, twelve. The small golden cub puts its paws over its ears. Then the roar: no noise at first, only light, a curtain that goes up from the floor to heaven, and after it the thunder.

## 9. Mutations
The creature gets the mutation from its first serving of the food, or from a lucky roll. It keeps the mutation and the power, and the mutation grows with it. Each one has a shared set of moves, colours and a gain moment, and then its own look and its own animation at every stage.

| # | Mutation | Food | Power from that food | Idea |
|---|---|---|---|---|
| 1 | Overgrown | Bread Crumb | Crumb Toss | Dandelion means lion's tooth. Somebody took that seriously. |
| 2 | Gilded | Taco | Shell Up | It has been lying in the desert for five thousand years, waiting for somebody to get the riddle wrong. |
| 3 | Toxic | Banana | Slip Kick | Someone washed its mane with the wrong bottle. It has never felt so good. |
| 4 | Ancient | Noodles | Slurp | The first lion that anybody ever drew. One night the fire was low, and it stepped off the wall. |
| 5 | Frozen | Ice Cream | Frost Jab | It roared on the coldest night of the world, and the roar froze. It has been wearing it ever since. |
| 6 | Mecha | Hot Sauce | Pepper Burst | Nought to a hundred in one roar. Please do not stand behind the mane. |
| 7 | Voidtouched | Sushi | Blade Roll | The shadow has got up. The lion is lying flat on the floor in its place, and it is trying to tell you something. |
| 8 | Cosmic | Pizza | Cheese Wall | It is the constellation of the lion. It has been hanging up there for ages, and it has got down because its foot was asleep. |
| 9 | Prismatic | Energy Soda | Sugar Rush | The great window of the cathedral was tired of saints. It shook itself, and roared. |
| 10 | Celestial | Dragon Fruit | Dragon Breath | Heaven's strongest warrior. It has never lost a battle, and now it has been asked to look after a very small lamb. |

### 9.1 Overgrown (Bread Crumb)
**Dandelion means lion's tooth. Somebody took that seriously.**

**Colours:** sunflower yellow #FFC800, meadow green #3DB53A, poppy red #FF3B30, glow lime #D4FF4A.

**Everyday moves:** Idle: its mane turns after the sun, all day, the head has to follow. Walk: a flower bed opens under each paw. Run: petals, bees, more bees. Eat: chews, and buds open behind its ears.

**Moment it gains the mutation (30 frames):** It sneezes and a flower is sitting on its nose (1-12), it sneezes again, its whole mane flies off as white fluff, and it stands there bald and horrified (13-18), then giant yellow petals shoot out all round its face, lime light in the middle, and it roars pollen (19-30).

**Its powers:** Bright Beam becomes a beam of pure midday sun out of the heart of a sunflower, full of angry bees. Crumb Toss and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its tall egg outline and the places of its two antler buds on top, the thick mane all round its middle, the crack like a horizon and the cushion under it, and change the rest as described. The shell is a giant striped sunflower seed, black and cream, stood on its end. The mane round its middle is a ring of huge blazing yellow sunflower petals, thick as cushions. The two buds on top are two curled green shoots with a ladybird on each. The crack like a horizon has burst open in a zigzag, bright green roots and glow lime light push out, the brightest point, and in the light a small nose with pollen on it. The cushion under it is a molehill, with a mole in it wearing sunglasses. Fat bumblebees fly round it with tiny crowns. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark meadow green background.

*Animation and VFX:* The petals close like a hand, and open: peekaboo. The mole counts the bees with one claw and starts again from the beginning. Hatch: a sneeze from inside, all petals fly off at once, and the baby sits in the middle as a dandelion clock, not daring to breathe.

**Baby**
> Redesign the lion cub in image 1. Keep its huge head and paws, big round eyes, one wild tuft of mane, two small antler nubs and its tail with a glowing tip, and change the rest as described. Cute and funny. The cub's whole head is a perfect round dandelion clock, a huge ball of white shining fluff with a face in it, and it is holding its breath with fat cheeks, eyes wide open and crossed, because a butterfly has just landed on its nose and it is going to sneeze. A third of the fluff has already gone and floats round it as tiny parachutes, each one with a little glowing seed. Two green leaves in place of its ears, a grassy green body with daisies like freckles, a tail like a flower stalk with one yellow bud, glowing. Paws covered in mud and in one paw a watering can, which it has been using on itself. The lime light deep inside the ball of fluff is the brightest point. Eye-level three-quarter view, whole body in frame, one lion cub only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark meadow green background.

*Animation and VFX:* Aa... aaa... the butterfly leaves. Nothing. It smiles, breathes out in relief, and with that breath blows away all the rest. Bald. It looks up. Plop: one yellow petal.

**Grown**
> Redesign the young lion in image 1. Keep its long strong legs, forked antlers, a mane far too big for it and its long tail with a tuft, and change the rest as described. Proud and dangerous. The mane is one gigantic sunflower, petals like golden swords in three rows, turning like a circular saw. Its face is the dark heart of the flower, two lime eyes burning in it, pollen on its fangs like gunpowder. The antlers are thorny rose wood with red poppies burning on them like torches. The body is made of twisted green stems like muscles, ivy plates on its shoulders, thistles on its elbows. Its claws are long white thorns and rip the floor, and where they rip it a row of wheat shoots up. The tail is a whip of brambles with a bee's nest on the end, a swarm streams out of it in the shape of a fist. The lime sun in its chest behind crossed roots is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one lion only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark meadow green background.

*Animation and VFX:* The great flower closes over its face. Dark. Buzzing. You go nearer to listen. That was the mistake: it opens, and it is noon in there.

**Apex**
> Redesign the lion in image 1 as the key art of a final boss pet. Keep it readable as the same giant lion with a tall crown of antlers, an enormous flowing mane and a gem in its chest, and change the rest as described. Huge and overwhelming. Summer itself has got up, and it has a mane. A lion as large as a hill, its body a wild meadow, wheat fields running down its flanks in waves, poppies, a stream, an old tree on each shoulder. The mane is a hurricane of sunflowers, thousands of them, each as large as a cartwheel, bursting outward from its face in a blazing yellow storm and trailing behind it across the sky, petals, swallows and bees like golden smoke. The antlers are two oaks in full leaf, grown together at the top round a real burning midsummer sun, lime at the edges, the brightest point. Its beard is honey, dripping. Its roar bends all the trees on the horizon, and flowers break through the rock where the sound hits. In the wheat between its paws a tiny scarecrow lifts its hat. Low camera looking up, three-quarter view, whole body, antlers and mane in frame, one lion only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark meadow green background.

*Animation and VFX:* Every sunflower on it turns its face to the enemy. All of them. Slowly. The bees stop. It is very hot and very quiet, a perfect afternoon, and then ten thousand flowers open their eyes.


### 9.2 Gilded (Taco)
**It has been lying in the desert for five thousand years, waiting for somebody to get the riddle wrong.**

**Colours:** pharaoh gold #FFB300, lapis blue #1746C9, carnelian red #E0402B, sand cream #F6DDA6.

**Everyday moves:** Idle: lies like a sphinx; when nobody looks, it scratches. Walk: in profile only. Run: a sandstorm with two paws in front. Eat: twenty tiny golden beetles carry the food up some steps to it.

**Moment it gains the mutation (30 frames):** Sand runs in from all sides and buries it (1-12), only a dune, wind, silence, five thousand years later (13-18), a gold paw comes out, then the striped headdress, and it shakes off the desert and asks you something (19-30).

**Its powers:** Bright Beam becomes a beam from the third eye on its headdress that writes a picture sentence on the target: wrong. Shell Up and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its tall egg outline and the places of its two antler buds on top, the thick mane all round its middle, the crack like a horizon and the cushion under it, and change the rest as described. The shell is a pharaoh's golden mummy case in the shape of an egg, with a painted face, black lines round the eyes, a very superior smile, and arms crossed over the belly. The mane round its middle is the striped royal headdress in gold and lapis blue, spread out like a cobra's hood. The two buds on top are a small gold cobra and a small gold vulture who are not talking to each other. The crack like a horizon has pushed the lid up a finger's width, blazing golden light and curling bandages come out, the brightest point. The cushion is a heap of sand with a tiny pyramid, slightly wrong. Golden beetles roll a ball of light up a ramp to it. Picture writing glows all over the shell; one of the pictures is a taco. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep lapis black background.

*Animation and VFX:* The painted eyes move after a beetle. The beetle stops, they look straight on again. Hatch: the lid opens with a creak, dust, a long solemn moment, and the baby rolls out as a parcel of bandages, all the way, and is quite small at the end.

**Baby**
> Redesign the lion cub in image 1. Keep its huge head and paws, big round eyes, one wild tuft of mane, two small antler nubs and its tail with a glowing tip, and change the rest as described. Cute and funny. The cub is a mummy, wrapped by itself, badly: bandages everywhere, one ear out, three legs in one hole, a long tail of bandage with a beetle holding on to the end. On its head sits a golden headdress for an adult, over one eye. A stuck-on golden pharaoh's beard hangs from its chin on a string, and it is chewing on it. Black eye lines, smudged, like a panda's. The antler nubs have little golden caps like egg warmers. It lies in the sphinx pose on a sandcastle, terribly serious, tongue out. The tail lamp is a small oil lamp of gold, the brightest point, and a tiny ghost genie looks out of it, says no, and goes back in. Eye-level three-quarter view, whole body in frame, one lion cub only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep lapis black background.

*Animation and VFX:* It holds up a paw: riddle! It thinks. It has forgotten the riddle. It looks into its paw, where it had written it down. It has licked it off.

**Grown**
> Redesign the young lion in image 1. Keep its long strong legs, forked antlers, a mane far too big for it and its long tail with a tuft, and change the rest as described. Proud and dangerous. The mane is a huge fan of golden blades and lapis stripes, a war headdress, each blade ending in a hook, opening with the ring of a hundred swords. The antlers are two golden cobras with their hoods spread, hissing, a red sun disc held between them. A cat goddess's smile, one eye a carnelian, painted eye lines as sharp as knives. The body is black polished stone with golden joints and rings, on its shoulders falcon wings of enamel as armour. The front paw with gold claws lies on a cracked sphinx who has lost this duel. Its tail is a chain with the royal hook. Behind it a wave of sand rises in the shape of jackals. The winged golden beetle in its chest, holding a ball of white-hot sun, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one lion only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep lapis black background.

*Animation and VFX:* It lies down, crosses its paws and asks. A sand glass turns over. The last grain. It sighs, really sorry, not at all sorry, and all hundred blades of its mane open.

**Apex**
> Redesign the lion in image 1 as the key art of a final boss pet. Keep it readable as the same giant lion with a tall crown of antlers, an enormous flowing mane and a gem in its chest, and change the rest as described. Huge and overwhelming. The last pharaoh was a lion, and this is not a statue. It lies across the whole desert, larger than the pyramids at its feet, and it has just lifted its head. Solid gold, five thousand years of wind in it, sand pouring off its shoulders in rivers. The mane is a royal headdress as wide as the sky, stripes of gold and glowing lapis, each stripe full of carved armies, boats and gods who are moving. The antlers are two towering obelisks that grow into golden branches, cobras winding round them, and between them hangs the disc of the sun, enormous, red-gold, with a burning eye in it, the brightest point. In its chest a door stands open, stairs, endless golden treasure in the lamplight. A long plaited golden beard, a smile that has known the answer since the beginning. Its shadow falls over a city. A caravan of tiny camels stops and all the camels bow. Low camera looking up, three-quarter view, whole body, antlers and mane in frame, one lion only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep lapis black background.

*Animation and VFX:* One question, in a voice like stone on stone. Wind. The eye in the sun closes, slowly, tick, tick. Nobody has ever got it right. The eye opens. Every pyramid opens with it, and each one is a cannon of light.


### 9.3 Toxic (Banana)
**Someone washed its mane with the wrong bottle. It has never felt so good.**

**Colours:** acid lime #B8FF1F, shampoo violet #9A35FF, bubblegum pink #FF5AC8, bottle black #16121F.

**Everyday moves:** Idle: its hair moves on its own, it slaps it, it slaps back. Walk: squelch in the rhythm of a bass guitar. Run: a rail of foam with bubbles that burst and smell. Eat: the mane eats too, and first.

**Moment it gains the mutation (30 frames):** A single drop falls on its head from above, plink (1-12), foam, more foam, violet, lime, only a mountain of foam, and singing out of it (13-18), then the foam explodes and it stands there with a slime mohawk and a guitar solo that nobody is playing (19-30).

**Its powers:** Bright Beam becomes a pressure hose of lime hair gel that sets hard at once, in an interesting hairstyle for the foe. Slip Kick and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its tall egg outline and the places of its two antler buds on top, the thick mane all round its middle, the crack like a horizon and the cushion under it, and change the rest as described. The shell is a fat black shampoo bottle bent into an egg, with a crooked label: a lion with a skull's face and a thumbs up. The mane round its middle is a thick fringe of lime and violet slime in spikes like wet hair, moving, with a comb stuck in it, half dissolved. The two buds on top are the pump, bent like two horns, and it drips. The crack like a horizon foams over: pink and lime bubbles with glowing light behind them push out, the brightest point. In each bubble a small copy of the cub makes a different face. The cushion under it is a pink bath sponge with an eye, which is not happy with its life. A rubber duck lies on its back with its feet up. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* The pump goes down by itself, pffft, a bubble with a burp in it floats up, bursts, burp. The eye on the sponge rolls. Hatch: the whole bottle is squeezed by an invisible hand, and the baby shoots out of the top on a jet of foam, screaming with joy.

**Baby**
> Redesign the lion cub in image 1. Keep its huge head and paws, big round eyes, one wild tuft of mane, two small antler nubs and its tail with a glowing tip, and change the rest as described. Cute and funny. The cub has been let into the bathroom alone. Its one tuft of mane has become a slime mohawk three times as tall as itself, lime with violet tips, bending over with its weight and looking at the cub from in front, with its own two little eyes and a grin: best friends. The antler nubs are two hair curlers, pink. Half of its fur is dyed, in spots, one paw has been put into the pot up to the shoulder. A safety pin as an earring, foam beard, no regrets. It holds a hairbrush as a microphone, mouth wide open, and singing in it is a green bubble. The tail is a dripping bottle brush. The glowing bottle in its other paw with a skull on the label is the brightest point. Eye-level three-quarter view, whole body in frame, one lion cub only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* The mohawk bends down and whispers in its ear. Both giggle. Both look at the player's hair.

**Grown**
> Redesign the young lion in image 1. Keep its long strong legs, forked antlers, a mane far too big for it and its long tail with a tuft, and change the rest as described. Proud and dangerous. Punk is not dead, it is contagious. The mane is a giant crest of hardened slime spikes, lime with violet roots, one metre each, bubbling at the tips and spitting. The antlers are two bent microphone stands wound in barbed wire and cables, with sparks. A leather jacket of old tyres with studs, chains, badges, one of the badges bites. Violet eye shadow, one eye lime, one pink, a split tongue out, a ring in its nose. It holds an electric guitar made from a rusty radiator across its chest, standing on its back legs, one paw high for the last chord. The amplifier behind it is melting. Its tail is a live cable. Acid footprints burn through the stage. The boiling lime heart in a cage of studs in its chest is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one lion only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* One, two. One, two, three, four: it hits the strings, and the sound comes out green. The first row melts, very happy. It throws its guitar away. The guitar crawls back.

**Apex**
> Redesign the lion in image 1 as the key art of a final boss pet. Keep it readable as the same giant lion with a tall crown of antlers, an enormous flowing mane and a gem in its chest, and change the rest as described. Huge and overwhelming. The greatest hair in the history of the world has escaped from the salon. An enormous lion on a melting stage of loudspeakers, and its mane is a tidal wave: a mountain of living slime, lime, violet and hot pink, breaking over everything behind it, with thousands of glowing bubbles, spikes, plaits as thick as trains, and faces that come up, sing one line and go down again. Brushes, scissors, a dryer and a whole hairdresser's chair turn in it, half dissolved. The antlers are two lightning-shaped towers of stage lights, dripping. Make-up like war paint, a pink star over one eye, a smile with a gold tooth and acid running down from it, eyes like laser shows. Its chest is an open glass tank with a boiling lime sun in it, a skull made of bubbles laughing at the top, the brightest point. Violet rain falls and hisses. The crowd are tiny slimes with lighters. Low camera looking up, three-quarter view, whole body, antlers and mane in frame, one lion only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* The lights go out. A comb falls, somewhere, and dissolves. A single spotlight. The mane rises up behind it higher and higher, all the faces open their mouths, and on the beat the whole wave comes down, singing.


### 9.4 Ancient (Noodles)
**The first lion that anybody ever drew. One night the fire was low, and it stepped off the wall.**

**Colours:** red ochre #B5442A, charcoal #1E1714, chalk white #F4E9D8, ember orange #FF8A2B, spirit teal #45E6D0.

**Everyday moves:** Idle: its lines are drawn again and again, never twice the same. Walk: it moves in five drawings, as on a cave wall. Run: a herd of painted bison runs away in front of it. Eat: the food becomes a drawing, it eats the drawing.

**Moment it gains the mutation (30 frames):** The light goes, a fire crackles, on the floor a hand draws a lion round it with ochre (1-12), the hand is not there, the drawing closes, all colour leaves the lion and goes into the lines (13-18), the painted lion stands up from the floor, blows chalk out of its nose, and a drum begins (19-30).

**Its powers:** Bright Beam becomes a burning spear, drawn with three strokes, and the third stroke hits. Slurp and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its tall egg outline and the places of its two antler buds on top, the thick mane all round its middle, the crack like a horizon and the cushion under it, and change the rest as described. The shell is a round piece of cave rock, rough and warm, cracked, painted all over with ochre and charcoal: running bison, small hunters, and many red handprints, one of them with six fingers. The mane round its middle is dry golden grass, bones, teeth and feathers bound with cord, with ember light glowing up through it. The two buds on top are two burnt pieces of antler, still smoking. The crack like a horizon glows like a camp fire, orange with sparks, the brightest point, and throws the shadows of the painted animals dancing on the wall behind. The cushion under it is a nest of fur, with a flat stone and a half-eaten drawing of a fish. Spirit teal lines light up where somebody has just painted, and nobody is there. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong ember orange rim light, dark cave brown background.

*Animation and VFX:* The painted hunters creep up on the painted bison. The bison turns round. The hunters run back, right round the egg, and come up behind it again. Hatch: drums, one red handprint lights up from inside, push, and the baby falls out with paint on its paws, and prints everything.

**Baby**
> Redesign the lion cub in image 1. Keep its huge head and paws, big round eyes, one wild tuft of mane, two small antler nubs and its tail with a glowing tip, and change the rest as described. Cute and funny. The cub was drawn by a child: the body a wobbly charcoal potato, five legs, one crossed out, a sun with a face for a head, the mane sticks drawn all round it, and all this real, thick, three-dimensional and terribly proud. It is just painting the last thing itself, with its tail as a brush, glowing teal at the tip, the brightest point: a much too big roaring mouth, over its own small one. Red ochre handprints on its belly, chalk dust, a bone in its mane like a hair slide. One eye is larger because the hand slipped. Beside it stand its other works, alive: a mammoth like a cloud with sticks, and a stick man who is afraid. Eye-level three-quarter view, whole body in frame, one lion cub only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong ember orange rim light, dark cave brown background.

*Animation and VFX:* It draws a butterfly, it flies. It draws a fish, it eats it. It draws a much bigger lion, and hides behind the stick man.

**Grown**
> Redesign the young lion in image 1. Keep its long strong legs, forked antlers, a mane far too big for it and its long tail with a tuft, and change the rest as described. Proud and dangerous. Ochre red, scratched into the dark with rage. The body is made of thick layered brush strokes, charcoal, blood-red earth and chalk, always one stroke behind the movement, so that it has eight legs when it leaps, all of them real. The mane is a storm of black strokes, dry grass and burning spears, thrown at it long ago by someone who has not come back. The antlers are real, huge, those of a giant deer from the ice age, hung with teeth and shells. A skull of white chalk is painted over its face and burns from behind. War handprints on its shoulders glow teal like magic. Claws of flint that strike sparks. On the wall behind it the shadows of a hundred hunters are running the wrong way. The camp fire in its ribs, with drums beating inside it, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one lion only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong ember orange rim light, dark cave brown background.

*Animation and VFX:* Darkness. Someone strikes flint: a spark, and it is far away. A spark: it is closer. A spark: nothing. Then the fire flares, and it has been painted on the wall directly behind you the whole time.

**Apex**
> Redesign the lion in image 1 as the key art of a final boss pet. Keep it readable as the same giant lion with a tall crown of antlers, an enormous flowing mane and a gem in its chest, and change the rest as described. Huge and overwhelming. The first god there was. Before words, before wheels, people sat in the dark and it was outside. A colossal lion comes out of a cave wall as high as a mountain, half still painting, ochre, charcoal, chalk, half flesh, stone and fire. Its mane is the whole hunt: mammoths, bison, wild horses and deer in glowing red and black, running round its face in a roaring circle for ever, a stampede with dust and sparks. The antlers are two forests of ancient horn, and between them burns the first fire that a human ever made, small in truth, enormous here, white and orange, the brightest point. Thousands of handprints cover its chest, every one glowing teal, every one from somebody who once stood here. Eyes like two caves with a fire far in. Tiny painted people dance round its paws. Pieces of the wall fall and become birds. Low camera looking up, three-quarter view, whole body, antlers and mane in frame, one lion only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong ember orange rim light, dark cave brown background.

*Animation and VFX:* One drum. A thousand hands clap in the dark. The painted herd stops, turns, and looks at the enemy. Every handprint lights up, and with a sound like the first thunder the whole wall comes down, running.


### 9.5 Frozen (Ice Cream)
**It roared on the coldest night of the world, and the roar froze. It has been wearing it ever since.**

**Colours:** ice blue #58C8FF, deep polar blue #0B2A66, frost white #F5FCFF, aurora rose #FF7AC6.

**Everyday moves:** Idle: a hair breaks off, rings like a glass, grows back. Walk: the floor freezes, it slides, it meant to. Run: skates on four blades. Eat: breathes on it first, then bites through it, crack.

**Moment it gains the mutation (30 frames):** It takes a deep breath and it gets cold, colder, its breath stops in the air (1-12), it roars and there is no sound, only a wave that freezes on its way out, ring after ring (13-18), it stands behind a wall of frozen roar, taps on it with one claw, and it bursts into a crown (19-30).

**Its powers:** Bright Beam becomes a frozen shout: a spear made of rings of ice, and you hear it only when it breaks. Frost Jab and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its tall egg outline and the places of its two antler buds on top, the thick mane all round its middle, the crack like a horizon and the cushion under it, and change the rest as described. The shell is a tall drop of polar blue ice, clear as glass, and inside it you see the cub upside down, asleep, a bubble at its nose, frozen as well. The mane round its middle is an explosion of long ice spikes in white and cyan, all bent to one side by a wind that stopped in the middle. The two buds on top are two snow crystals, large as hands. The crack like a horizon is a frozen yawn: rings of ice pushing out from it, one in front of the other, bigger and bigger, with rose and cyan light behind them, the brightest point. The cushion is a deep snow drift with two small penguins, who have put a scarf round the egg and one another. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* A ring of ice breaks off, falls, and when it bursts you hear it: a small yawn. The penguins look at each other. They break the next one: mama? Hatch: crack, all rings burst, and all the yawns of a hundred years are heard at the same time.

**Baby**
> Redesign the lion cub in image 1. Keep its huge head and paws, big round eyes, one wild tuft of mane, two small antler nubs and its tail with a glowing tip, and change the rest as described. Cute and funny. The cub has roared for the first time. What came out is a tiny snowflake, frozen in the air in front of its nose, and it is staring at it, cross-eyed, half proud, half insulted. Its mane tuft is a frozen wave with an icicle that hangs down over its eye. Its cheeks are blue, its nose rosy, all four paws have frozen to the ice and it has not noticed. It wears a bobble hat that a penguin has knitted, with two holes for the antler nubs. Its tail lamp has frozen into a lolly and it has already licked it: the tongue is stuck. The light in the frozen tail is the brightest point, rose and cyan. A small penguin holds up a card with a very good mark for the roar. Eye-level three-quarter view, whole body in frame, one lion cub only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* It breathes in again, deep, deeper, the hat lifts. ROAR. Pling: a slightly larger snowflake. The penguin faints with excitement.

**Grown**
> Redesign the young lion in image 1. Keep its long strong legs, forked antlers, a mane far too big for it and its long tail with a tuft, and change the rest as described. Proud and dangerous. The mane is a frozen explosion: hundreds of ice blades, each as long as a sword, flying out from its face and stopped in the same moment, light breaking in every edge, cyan to rose. The antlers are frozen lightning. The fur is hoar frost over polar blue muscle, a scar of clear ice across its nose. Its mouth is wide open in a roar, and out of it, in the air, stand the sound waves themselves, thick rings of blue ice, one behind the other, the last one smashed. Skate blades of ice on its paws; it stands in a hard curve and a fan of ice splinters shoots up from the floor. The tail is a morning star of icicles. The heart in its chest, frozen in the middle of a beat, rose red deep inside blue ice, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one lion only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* It roars. Silence. The rings of ice hang between the two of you. It walks up to them, puts its head on one side, lifts a paw, and flicks the first one with a claw. Ting. Then you hear it. All of it.

**Apex**
> Redesign the lion in image 1 as the key art of a final boss pet. Keep it readable as the same giant lion with a tall crown of antlers, an enormous flowing mane and a gem in its chest, and change the rest as described. Huge and overwhelming. The night the north froze, this is what it looked like. A lion of blue ice as large as a cathedral stands on a frozen ocean, and round its head stands its last roar: a gigantic crown of frozen sound, ring over ring of glittering ice blades, a hundred metres wide, spikes, waves and splinters flying outward in all directions and not one of them moving. The northern lights themselves have frozen in it, curtains of rose, mint and cyan as thin sheets of ice hanging from the sky to the horizon like glass banners. The antlers are two white frozen trees of lightning. The body is glacier, clear, whales asleep deep inside it. In its open mouth, behind teeth like icebergs, burns the piece of the roar that has not come out yet, white and rose, the brightest point. Ships stand on frozen waves. Its eyes are the only thing in the picture that moves. Low camera looking up, three-quarter view, whole body, antlers and mane in frame, one lion only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* A crack, thin as a hair, runs through the lowest ring. The eyes follow it. It runs through the second. The sky begins to hum. It has waited a thousand years to finish this roar. Crack. It finishes it.


### 9.6 Mecha (Hot Sauce)
**Nought to a hundred in one roar. Please do not stand behind the mane.**

**Colours:** racing red #FF1F2D, carbon black #15171C, chrome #DDE6EE, headlight cyan #2DE4FF, brake orange #FF8A1F.

**Everyday moves:** Idle: engine running, brm, brm, the whole body shakes a little. Walk: first gear. Run: second, third, fourth, a bang, fifth. Eat: opens the tank flap on its side and simply throws it in.

**Moment it gains the mutation (30 frames):** Four tiny mechanics run in, jack it up, wheels off, wheels on (1-12), a welding mask comes down, sparks, somebody holds a stop sign (13-18), sign up, green light, headlights on, and its mane fires out of twelve exhaust pipes (19-30).

**Its powers:** Bright Beam becomes full beam: two headlights, one horn, and then the truck of light that belongs to them. Pepper Burst and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its tall egg outline and the places of its two antler buds on top, the thick mane all round its middle, the crack like a horizon and the cushion under it, and change the rest as described. The shell is a racing helmet as large as a barrel, red lacquer with white stripes and the number 6, glossy, scratched from a win. The mane round its middle is a ring of twelve chrome exhaust pipes, bent outward like locks of hair, small cyan flames at the ends. The two buds on top are two side mirrors, and in one you see a small paw waving. The crack like a horizon is the visor, a hand's width open, cyan headlights blazing out of it, the brightest point, and behind them two very determined eyes. The cushion under it is a pile of four hot tyres in a cloud of smoke. Four tiny robot mechanics with spanners are arguing about whether an egg needs winter tyres. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, dark steel blue background.

*Animation and VFX:* Brrrm. The egg shakes and turns once on its tyres and leaves a black circle. The mechanics lift their caps. Hatch: three red lights, two, one, out; the visor flies up, and the baby shoots out, brakes, and stops with its nose one centimetre before the wall.

**Baby**
> Redesign the lion cub in image 1. Keep its huge head and paws, big round eyes, one wild tuft of mane, two small antler nubs and its tail with a glowing tip, and change the rest as described. Cute and funny. The cub is a go-kart. Its paws are four small fat wheels, each of a different size, its bottom is a tiny engine tied on with string and a chewing gum, and it is on fire a little, and nobody has told it. Its mane tuft is an air scoop with flames painted on it by itself. The antler nubs are two handlebar grips with ribbons. It wears goggles much too large, one glass cracked, fly on its teeth, tongue flying in the wind, although it is standing still. A learner's plate on its back. The tail is an aerial with a fox tail and a lamp. The two crooked headlight eyes, one bright, one brighter, are the brightest point. A small snail stands next to it at the start line and is very calm. Eye-level three-quarter view, whole body in frame, one lion cub only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, dark steel blue background.

*Animation and VFX:* Brm brm brm! Three, two, one, go: the engine drives off, alone. The cub stays where it is. The snail wins.

**Grown**
> Redesign the young lion in image 1. Keep its long strong legs, forked antlers, a mane far too big for it and its long tail with a tuft, and change the rest as described. Proud and dangerous. Red lacquer, carbon and chrome over a frame of pure bad temper. The mane is a crown of chrome exhaust pipes and razor-sharp spoilers that fold out in three rows, with blue-white jets of flame out of every single one. The antlers are two forked rear wings with cyan strip lights. Its jaw is a radiator grille with fangs, oil on its lips. Long legs with hydraulic pistons, claws like brake calipers, glowing orange, and in each shoulder a spinning wheel with smoking tyres. The number 6 on its flank, three rival's bonnets as trophies on its tail, a chain with a wheel nut. Burning tyre marks on the floor, straight up the wall and back. The V12 engine in its chest, open, white-hot, with twelve pistons hammering, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one lion only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, dark steel blue background.

*Animation and VFX:* It stands. The rev counter in its eye goes up, up, red. It lets go of the handbrake. You see a red line. The sound arrives, looks round, and runs after it.

**Apex**
> Redesign the lion in image 1 as the key art of a final boss pet. Keep it readable as the same giant lion with a tall crown of antlers, an enormous flowing mane and a gem in its chest, and change the rest as described. Huge and overwhelming. The machine that beat the light and has gone back to do it properly. A gigantic racing lion of red lacquer, black carbon and mirror chrome, low, stretched, in full leap over a night city, everything behind it drawn out into lines. Its mane is an inferno of jet engines: ring round ring of turbines, chrome pipes like an organ and folding wings, and from it a tail of cyan and orange fire streams back over the whole horizon like a comet's. The antlers are two towering racks of blades and light strips that cut the clouds. In its chest turns a gigantic glass turbine with a captured white-hot star as its engine, the brightest point. Its eyes are banks of searchlights. The road under it melts, bends upward and becomes a loop. A chequered flag is burning on its shoulder. Four tiny mechanics hang on to its tail, screaming, one of them is still checking the tyre pressure. Low camera looking up, three-quarter view, whole body, antlers and mane in frame, one lion only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, dark steel blue background.

*Animation and VFX:* The start lights hang in the sky, as large as moons. Red. Red. Red. The turbine sings, higher, until you cannot hear it any more. The lights go out. It is already standing on the other side of the arena, ticking as it cools, and only now does the shock wave come.


### 9.7 Voidtouched (Sushi)
**The shadow has got up. The lion is lying flat on the floor in its place, and it is trying to tell you something.**

**Colours:** shadow black #060409, eye magenta #FF2A8F, bruise violet #4B2A8C, pale gold #E9C97A.

**Everyday moves:** Idle: it stands still, only the flat gold lion on the floor bangs with its paws from below. Walk: from wall to wall, never across the light. Run: the lamps go out one after another, toward you. Eat: the food's shadow is gone; the food is still there, and grey.

**Moment it gains the mutation (30 frames):** The light behind it goes out, and its golden shadow stops moving with it (1-12), the shadow turns its head; it has teeth; it takes the lion by the paw, politely, and they change places (13-18), now the lion is flat and gold on the floor, and something black shakes itself, tries out a smile, too wide, and then a smaller one (19-30).

**Its powers:** Bright Beam becomes a beam of darkness: whatever it touches is still there, but nobody can find it. Blade Roll and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its tall egg outline and the places of its two antler buds on top, the thick mane all round its middle, the crack like a horizon and the cushion under it, and change the rest as described. The shell is matt black without a single reflection, like a hole in the shape of an egg. The mane round its middle is made of long thin shadow fingers, waving slowly, combing one another. The two buds on top are two horns that are longer in the shadow than on the egg. The crack like a horizon is a long smile, thin teeth, and hot magenta light behind it, the brightest point; at the very left a second, smaller smile is just beginning. The cushion under it is a child's night light, switched off, its cable bitten through. On the floor lies the shadow, glowing pale gold, and it is the real egg, with a crack, and a small golden paw is pressed against the floor from below like against a window. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The golden paw knocks. The smile says shhh. The night light goes on by itself, and there is no egg. It goes off, and there is the egg, nearer. Hatch: nothing comes out. The smile closes. Then something purrs, behind the player.

**Baby**
> Redesign the lion cub in image 1. Keep its huge head and paws, big round eyes, one wild tuft of mane, two small antler nubs and its tail with a glowing tip, and change the rest as described. Cute and funny. It is a cub, nearly. Somebody has described a cub to it. Pitch black, soft, fluffy at the edges like smoke, two round magenta eyes, a little too far apart, that blink one after the other. The smile goes right round the head, and it is wearing it with great effort and good will. Its mane tuft is a small hand that waves. It has read that cubs play with wool, so it is holding a ball of wool, and it is made of the shadows of other pets, whose little legs still stick out. On the floor, flat, pale gold and sweet, lies the real cub as its shadow, tongue out, showing us with both paws: this is not me. The lamp on its tail shines black, and round it a ring of magenta, the brightest point. Eye-level three-quarter view, whole body in frame, one lion cub only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* It says: miau. It thinks. It takes it back. It says: roar? The golden cub on the floor puts a paw over its face.

**Grown**
> Redesign the young lion in image 1. Keep its long strong legs, forked antlers, a mane far too big for it and its long tail with a tuft, and change the rest as described. Proud and dangerous. It has practised. A lean black lion made of torn darkness, edges that smoke, too many joints in its long legs, moving like a cat's shadow when a candle falls over. The mane is a storm of long black arms with thin fingers, and between them open eyes, magenta, dozens, looking in different directions, all of them finding you. The antlers are the shadows of trees on a bedroom wall at night. Its face is smooth, there is nothing on it, until it needs a mouth. Claws like cuts in the picture, and you can see magenta through them. On the floor the proud golden lion lies stretched as its shadow, chained, and holds on to its paw with its teeth. All other shadows in the picture lean toward it. The wide open magenta eye in its chest, with a tiny frightened lamp in its pupil, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one lion only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* One lamp. It stands under it. The lamp flickers: it is not there. Flickers: two of them. Flickers: your own shadow has got up as well, and is standing next to it, and does not look back.

**Apex**
> Redesign the lion in image 1 as the key art of a final boss pet. Keep it readable as the same giant lion with a tall crown of antlers, an enormous flowing mane and a gem in its chest, and change the rest as described. Huge and overwhelming. When the last light in the world goes out, this is what has been standing round it. A lion of darkness, as high as the night, its body has no surface, only depth, and far inside it small windows are lit and go out. Its mane is all the dark there is: a towering flood of black flames, arms, wings, crooked trees, staircases and hands, spreading over the whole sky and swallowing the stars row by row, hundreds of magenta eyes opening in it like a second, wrong sky. The antlers are two bare black forests where something climbs. A pale mask of a kind lion's face, cracked, hangs a little in front of where the face should be. Behind it, slowly, a mouth like a horizon, and in its throat burns the sun it ate, hot magenta, struggling, the brightest point. On the ground in front of it, small and golden and flat, lies the real Aurora Regent, still roaring, and round it alone there is a circle of light. Low camera looking up, three-quarter view, whole body, antlers and mane in frame, one lion only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Every lamp in the arena goes out. In the dark, breathing, from all sides. A very small golden paw on the floor lights up. A second. The golden lion under the floor has found its way to the switch. Click. For one moment everybody sees how big it really is.


### 9.8 Cosmic (Pizza)
**It is the constellation of the lion. It has been hanging up there for ages, and it has got down because its foot was asleep.**

**Colours:** midnight indigo #14103F, star white #FFFFFF, line gold #FFD36B, comet cyan #57D9FF, nebula rose #FF6FB5.

**Everyday moves:** Idle: its stars twinkle; one goes out, it knocks on it. Walk: it stays in the sky, only its feet are down here. Run: its lines stretch, the stars catch up. Eat: a new star goes on in its belly, and gets a name.

**Moment it gains the mutation (30 frames):** It is night and it is not there, there are only stars (1-12), a hand with chalk joins two of them, then the next, a paw, a back, a giraffe, no, rubbed out (13-18), the last line closes, the drawing blinks, and a lion made of sky falls out of the sky (19-30).

**Its powers:** Bright Beam becomes a line from its chest star to the foe, and the foe is now part of a constellation: the Loser. Cheese Wall and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its tall egg outline and the places of its two antler buds on top, the thick mane all round its middle, the crack like a horizon and the cushion under it, and change the rest as described. The shell is a round star globe of dark indigo glass, and in it hangs real deep space with small galaxies. Golden lines join thick shining stars all over it to pictures: a fish, a crown, a pizza. The mane round its middle is a ring of comets with cyan and rose tails, flying round it in the same direction and overtaking. The two buds on top are the two ends of the brass axle, with a tiny telescope looking out. The crack like a horizon shines star white, with golden lines growing out of it into the air and joining star to star, the brightest point; they are just drawing a very small paw. The cushion under it is an observatory with the roof open and an owl in slippers taking notes. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black indigo background.

*Animation and VFX:* The owl looks through the telescope. On the other side an eye looks in. Both step back. Hatch: every star slides to the crack, the lines pull tight like strings, and lift the baby out of the sky like a puppet that immediately gets tangled up.

**Baby**
> Redesign the lion cub in image 1. Keep its huge head and paws, big round eyes, one wild tuft of mane, two small antler nubs and its tail with a glowing tip, and change the rest as described. Cute and funny. The cub is a constellation, and whoever joined the dots was not paying attention. Its body is clear dark night with tiny stars and milky ways, its outline golden lines from star to star, thick and shining, and they go wrong: one leg is joined to an ear, the tail begins at the elbow, and there is one star left over, which it holds in its paw and does not know where it belongs. The mane is seven small comets that have been told to stay and are fidgeting. Two antler nubs like little crescent moons. A nose that is a small red planet. It floats, tilted, hind legs up. The left-over star in its paw, bigger and whiter than all the others, is the brightest point. Eye-level three-quarter view, whole body in frame, one lion cub only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black indigo background.

*Animation and VFX:* It tries the star on its nose. On its tail. It puts it on its chest: pling, all lines jump into the right place at once, it is a perfect lion! It is happy, claps, and drops the star.

**Grown**
> Redesign the young lion in image 1. Keep its long strong legs, forked antlers, a mane far too big for it and its long tail with a tuft, and change the rest as described. Proud and dangerous. Drawn by something that hates straight lines and loves speed. Deep indigo space in the shape of a leaping lion, edges burning gold, hard angles, star to star like a bent spear. The mane is a meteor shower, hundreds of burning stones with cyan and rose tails rushing backward from its face, and craters all over the arena. The antlers are two lightning-shaped constellations that go on growing, joining themselves to real stars in the sky. Its claws are four thin crescent moons. Two white dwarf stars for eyes, small, heavy, they bend the light round them. The legs step out of the picture and in again on the other side. The tail is a whip of golden line with a spinning pulsar on it. Golden lines are already going out to the opponent and measuring them. The star in its chest, the Heart of the Lion, blue-white, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one lion only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black indigo background.

*Animation and VFX:* Its stars go out from back to front, and it is gone, there are only seven points in the dark, moving. They spread out. They are all round you. The lines close.

**Apex**
> Redesign the lion in image 1 as the key art of a final boss pet. Keep it readable as the same giant lion with a tall crown of antlers, an enormous flowing mane and a gem in its chest, and change the rest as described. Huge and overwhelming. It is not in front of the sky. It is the sky. A lion of night fills the picture from edge to edge, made of deep space, galaxies slowly turning in its shoulders, star nurseries glowing rose under its ribs, and all of it held together by a net of burning golden lines between giant stars, as on an old map of heaven, with fine circles, numbers and small angels at the edges, holding it in place, sweating. Its mane is the Milky Way, all of it, pulled round its face like a storm, a hundred billion stars, with comets for combs. The antlers are two golden star charts that branch on without end, a new constellation at each tip: a dragon, a scale, a turtle that winks. In its chest burns the Heart of the Lion, a blue-white giant star, blinding, the brightest point. One paw has come down out of the drawing and stands on Earth, on a mountain, with great care. A tiny astronomer on the peak drops the telescope. Low camera looking up, three-quarter view, whole body, antlers and mane in frame, one lion only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black indigo background.

*Animation and VFX:* One after another the stars leave their places and go to it, all of them, until the sky behind it is empty and black. It holds the whole universe in its mane. It breathes in. Then it roars, and that, says the astronomer later, is how it began.


### 9.9 Prismatic (Energy Soda)
**The great window of the cathedral was tired of saints. It shook itself, and roared.**

**Colours:** lead black #1A1A20, then glass red #FF2D45, orange #FF8A1C, yellow #FFE22E, green #25E070, blue #2A8CFF, violet #A03BFF.

**Everyday moves:** Idle: the sun goes past behind it, although there is no sun, and its colours walk over the floor. Walk: clink, clink. Run: a kaleidoscope with paws. Eat: the food becomes a small pane in its belly, with the date.

**Moment it gains the mutation (30 frames):** A single ray of white light hits its chest, it looks down (1-12), black lines run over it like lead, it goes flat, it is a window, it falls over (13-18), smash, a thousand coloured pieces stand up as a lion again, not all of them in the same place, organ music (19-30).

**Its powers:** Bright Beam goes in through its back as white light and comes out in front as six coloured beams, each from another side. Sugar Rush and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its tall egg outline and the places of its two antler buds on top, the thick mane all round its middle, the crack like a horizon and the cushion under it, and change the rest as described. The shell is made of stained glass, hundreds of thick glowing panes in red, blue, yellow, green and violet held by black lead lines, and they tell a story in pictures from left to right: a lion, a lion eats a taco, a lion is sorry. The mane round its middle is a ring of long pointed glass flames like a sunburst, each another pure colour. The two buds on top are two small Gothic towers with a bell each. The crack like a horizon lets out blazing white light that breaks into broad rainbow beams and paints the whole floor, the brightest point. The cushion under it is a red velvet kneeler, on which a church mouse in glass spectacles is sweeping up a splinter. A small gargoyle holds the egg upright and is making a great fuss about it. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The figures in the panes climb over into the next picture to see how it ends. The mouse taps on the glass: back. Hatch: the bells ring, an organ chord, a crack jumps from pane to pane, and everything falls out in a shower of colours except the baby, who still has a pane round its neck.

**Baby**
> Redesign the lion cub in image 1. Keep its huge head and paws, big round eyes, one wild tuft of mane, two small antler nubs and its tail with a glowing tip, and change the rest as described. Cute and funny. The cub is made of coloured glass panes and has already been broken at least twice: the pieces have been put together again by itself, with a lot of glue, and a green ear is where a knee belongs. Its mane tuft is a fan of glass splinters like a paper crown, one of them is obviously from a jam jar. Round, shining, see-through, with a white light in its belly that throws six coloured spots all over the room, and it is hunting them: it is about to jump on the red one on its own nose. One eye blue, one eye yellow. The tail is a small bell on a rope, and the church mouse is hanging on it. A sticker on its bottom says: FRAGILE. The white light in its belly is the brightest point. Eye-level three-quarter view, whole body in frame, one lion cub only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* It jumps, clink. It looks under its paw: the spot is now on the paw. It looks under the other paw. A little piece falls off it. It looks round, puts it back quickly, wrong way round, and hums.

**Grown**
> Redesign the young lion in image 1. Keep its long strong legs, forked antlers, a mane far too big for it and its long tail with a tuft, and change the rest as described. Proud and dangerous. A war window. Panes like blades, thick, sharp-edged, burning from inside, black lead like armour over the joints. The mane is a rose window that has exploded: ring after ring of pointed arches and glass spears in all six colours, turning against one another like a saw. The antlers are two flying buttresses with glass flames, on each point a small crystal gargoyle with its tongue out. One half of its face is a saint's, peaceful, with a halo, the other half a roaring beast. Cracks run over its shoulder with white light blazing through them, and it does not mind, it gets sharper every time. Each paw leaves a mosaic in the floor. Its tail is a whip of loose panes on a wire. The white star in its chest, in a quatrefoil of black iron, throwing six hard beams through the dust, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one lion only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Hit it. Please. It shatters into a thousand pieces, the pieces stay in the air, turn their points outward, and in every single one of them you see a lion, smiling.

**Apex**
> Redesign the lion in image 1 as the key art of a final boss pet. Keep it readable as the same giant lion with a tall crown of antlers, an enormous flowing mane and a gem in its chest, and change the rest as described. Huge and overwhelming. Somebody built a cathedral for the light, and the light has moved in. A gigantic lion of stained glass rises out of a dark nave as high as a mountain, and its mane is the greatest rose window in the world: circle upon circle of burning glass, a hundred metres across, thousands of panes in pure red, orange, yellow, green, blue and violet with black lead between them, and in every pane a tiny scene that moves: battles, picnics, dragons, all your fights. Organ pipes of crystal stand up along its spine. The antlers are Gothic towers of glass with bells, buttresses and swarms of glass doves. Behind the great window, hidden by its head, stands a white sun, and in the gem in its chest all that light comes together, blinding, the brightest point, and shoots out in broad hard rainbow beams that cut the darkness from wall to wall. The floor is a mirror and shows it upside down. A tiny organist plays with hands, feet and nose. Low camera looking up, three-quarter view, whole body, antlers and mane in frame, one lion only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The organ takes a breath. The colours go out one by one, violet, blue, green, yellow, orange, red, and there is a great grey window in the dark. One low note. The sun comes up behind it. And every pane, every story, every colour falls through the hall at once, with the full organ.


### 9.10 Celestial (Dragon Fruit)
**Heaven's strongest warrior. It has never lost a battle, and now it has been asked to look after a very small lamb.**

**Colours:** cloud white #FFFDF6, halo gold #FFDF7A, sky blue #8CC8FF, blush pink #FFC2D4.

**Everyday moves:** Idle: holds its breath, so as not to wake it. Walk: on tiptoe, on clouds it brings with it. Run: the lamb flies behind it like a balloon, fast asleep. Eat: warms the milk first, tries it on its wrist, then eats.

**Moment it gains the mutation (30 frames):** A small lamb of cloud falls out of the sky, plop, on its head, asleep (1-12), it looks up, looks left and right for somebody whose lamb this is, a golden scroll unrolls: IT IS YOURS (13-18), its mane puffs up into the softest cloud in heaven, wings and a halo click into place, and it glares at everyone: shhh (19-30).

**Its powers:** Bright Beam becomes a whispered roar: very quiet, pure white light, tidy at the edges. The lamb does not wake up. Dragon Breath and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its tall egg outline and the places of its two antler buds on top, the thick mane all round its middle, the crack like a horizon and the cushion under it, and change the rest as described. The shell is mother-of-pearl with thin golden stars, wrapped in a knitted blanket with a pattern of tiny swords. The mane round its middle is a thick ring of white and pink cloud, like whipped cream, with golden curls. The two buds on top are two little harps, with a sleeping dove between them. The crack like a horizon is open a little, golden morning light comes out, the brightest point, and in it you see two noses, one of a lion, one of a lamb, breathing in turn. The cushion under it is a cradle of cloud on golden runners. A fully armoured, very large glove of light rocks it with one finger. A golden sign on a chain hangs on it: DO NOT WAKE. There is also a trumpet, with a sock in it. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* The cradle rocks. A star falls down, ting. The glove points at the star: out. Hatch: it opens without a sound, on purpose, a long golden yawn, and the baby climbs out backward on tiptoe, treads on a squeaky toy, and all of heaven holds its breath.

**Baby**
> Redesign the lion cub in image 1. Keep its huge head and paws, big round eyes, one wild tuft of mane, two small antler nubs and its tail with a glowing tip, and change the rest as described. Cute and funny. The cub is the bodyguard, and this is its first day. White fluffy fur, a tuft of mane like a small cloud, a golden helmet much too big, a wooden sword, and on its back two very small wings that only beat when it is excited, they are beating. The antler nubs hold a halo between them that hangs crooked and flickers. On its head, sunk deep in the cloud, sleeps a tiny round lamb made of cloud, with a dummy in its mouth, dribbling into its left eye. The cub is not moving. Its whole face trembles with duty. In front of it stands a very small beetle, and it is showing it the sword: not one step further. The warm light of the halo is the brightest point. Eye-level three-quarter view, whole body in frame, one lion cub only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* The lamb sneezes. The cub panics without a sound, in all directions, fetches a blanket, fetches a second one, tells the wind to stop. The lamb smiles in its sleep. The cub salutes, and falls asleep standing up.

**Grown**
> Redesign the young lion in image 1. Keep its long strong legs, forked antlers, a mane far too big for it and its long tail with a tuft, and change the rest as described. Proud and dangerous. A knight of heaven with a baby sling. White lion, muscles like marble, golden armour with wings on the shoulders, each feather a blade, one scar for every battle. The mane is a thundercloud, white on top, dusk pink below, golden lightning in it, and in the middle of it a nest, and in the nest the lamb, asleep, one hoof in its mouth. The antlers carry a halo of spinning golden swords, and a mobile with little felt stars hangs down from it over the lamb. One paw raised with claws of light toward the enemy, the other one holds a bottle at exactly the right angle. Its eyes burn with holy rage and with three nights without sleep. A dummy hangs on its sword belt like a medal. The golden core in its breastplate, half covered by a burp cloth, is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one lion only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* It roars! No: it only opens its mouth, terribly, no sound comes, it points at the lamb. The enemy whispers: sorry. It nods. Then it hits them, very, very quietly.

**Apex**
> Redesign the lion in image 1 as the key art of a final boss pet. Keep it readable as the same giant lion with a tall crown of antlers, an enormous flowing mane and a gem in its chest, and change the rest as described. Huge and overwhelming. All of heaven's armies in one lion, and it is humming a lullaby. It lies across the clouds like a mountain range, white and golden, six gigantic wings spread, every feather as long as a ship and edged with light, and its mane is the whole sky at evening: towers of cloud in cream, gold and pink, thousands of small stars, swallows, choirs of tiny angels in nightcaps, pouring round its face and down over the edge of the world. The antlers are two trees of pure gold with a gigantic halo resting between them, ring in ring, runes, swords, all turning slowly and well oiled, so that nothing squeaks. And between its paws, which could break the moon, in a hollow of cloud, lies the lamb, no bigger than its smallest claw, asleep, and shines, warm, white, soft, so brightly that it lights the whole gigantic face above it, the brightest point. The face looks down at it with a tenderness that is frightening. Behind the wings, in the dark, stand the shadows of all who wanted to come closer, and have thought better of it. Low camera looking up, three-quarter view, whole body, antlers and mane in frame, one lion only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* The lamb opens one eye. Everything stops: stars, wind, enemies. It looks up at the huge face, says baa, very softly, and goes on sleeping. The lion lifts its head. A tear, a single one. Then it looks at the opponent, for they are standing on the blanket, and six wings open without a sound.


## 10. Build notes
- **Order:** normal Egg, Baby, Grown, Apex first, then mutations. No image, no model: I need your picture of each one before I build it.
- **Model:** 3D shape from your `_Clean` image, cleaned in Blender to the triangle limits in section 2, painted texture plus a glow map for mane tips, eyes, paws and gem. Mutation pieces count toward the limit.
- **The mane is the budget:** build it from 12 (Baby: 3) to 40 (Apex) thick solid locks, not from hair strips or see-through cards. Give it about a third of all triangles.
- **Moving the mane without bones:** the upper locks follow HeadBone and the lower ones SpineBone, with a soft change of weight between them, so it bends when the head turns. The flowing look comes from light running along the locks: a glow map that moves, or two `Beam`s, not from bones.
- **The part that streams away:** on the Apex the last piece of the mane is 2 to 4 `Beam`s with a moving aurora texture. They are not part of the mesh.
- **The golden shadow:** one flat neon-coloured picture just above the floor, 4 to 6 poses, shown only on the pet you own and in battle. On slopes it is hidden, or it cuts into the floor. Turn off the normal shadow (`CastShadow`) while it is on.
- **Antlers:** hard, HeadBone only (weight 1). Build one side and mirror it, except the chip on the Grown one.
- **Glass and ice:** see-through meshes sort badly in Roblox. Make Prismatic and Frozen solid, with painted depth and glow, and use real transparency for one or two parts at most.
- **Rig:** the same `Master_Quadruped` as 001, 003 and 005. The walk needs its own version: a cat's shoulders roll and its paws cross.
- **Effect size:** Egg shows the core only, Baby one funny accident, Grown one floor or mane effect, Apex everything. Lower the particles on phones.
- **Bright light:** keep full-screen white under a quarter of a second and never flash quickly several times in a row; it is uncomfortable and can be dangerous for some players.
- **Timing:** about half a second of wind-up, brightest in the first quarter, quick fade. The largest flash belongs to evolution, gaining a mutation and the ultimate.
- **Not tested yet:** no image, model or animation has been made from this file, and the golden shadow is an idea that has to be built. Only the effects in section 11 are built.

## 11. Built VFX for every interaction
These effects exist: 101 for this creature, plus 40 for its 10 mutations. They are in `assets/vfx/creatures/CreatureVfx.rbxm`, and a picture of each is in [vfx/006_VFX.jpg](vfx/006_VFX.jpg) (mutations: [Mutations_VFX.jpg](../_SHARED/Mutations_VFX.jpg)).
17 are made for this creature alone; change them in `LineRecipes.luau`. Names with ^ are shared by Light creatures and names with * by all creatures, in this creature's colours and shapes; change them in `Recipes.luau`. Shared foods and combos also play this creature's own twist on top. Then run `lune run BuildCreatureVfx`.
Not done yet: the game does not play them (a separate step), nobody has looked at them in Roblox Studio, and the pictures in `sprites/` need uploading, with their ids in `Sprites.luau`.

**Egg**

| Effect | What the player sees |
|---|---|
| EggAura | warm light breathes out through a golden fringe |
| EggWobble | a ray slips out of the crack |
| EggTouch * | a soft ring and a few lights answer the hand |
| EggHatch | it opens like a sunrise, rays fan out |

**Everyday**

| Effect | What the player sees |
|---|---|
| Idle | light flecks lift off its mane |
| Walk * | its own print glows and fades under each step, lights jump up |
| Run | a ribbon of dawn flows from its mane |
| Jump * | a ring stays where it left the ground |
| Land * | dust ring and a small bounce of lights |
| Happy | it shakes its mane and light sprays everywhere |
| Bored * | it blows out a few lights and watches them |
| EatBite * | lights chip off at each bite |

**Growing**

| Effect | What the player sees |
|---|---|
| GainXp * | a few lights fly into its chest |
| LevelUp * | its sign opens on the floor, lights lift it in a pillar of light |
| EvolveBaby | a yawn, a puff of light, a paw print of gold |
| EvolveGrown | the mane catches light hair by hair, then flares |
| EvolveApex | one roar, and a curtain of aurora rises behind it |
| ApexAura | northern lights sway behind it, a sun sign underfoot |
| LearnPower * | lights fly into its head and light up |
| GainMutation * | it goes dark, then bursts out in its new colours |
| EmpoweredGlow * | a bright outline of light and slow gold sparks that stay on |
| FavouriteFood * | hearts burst out with its lights |
| RefuseFood * | a grey puff; the food bounces off |

**Player and base**

| Effect | What the player sees |
|---|---|
| Petted * | hearts float up |
| Placed * | its sign lights up on the floor under it |
| PickedUp * | a short trail of lights from the floor |
| GiveMoney * | coins jump out of it |
| Stolen * | a red alarm ring and sweat drops |
| Saved * | a shield flashes, then hearts |
| Sold * | it turns into light and coins |
| Fused * | light is drawn in, a pause, then a huge flash |

**Swallowing a food**

| Effect | What the player sees |
|---|---|
| FoodBreadCrumb * | golden crumbs hop round its head; its mane flashes gold |
| FoodTaco * | a glowing taco shell snaps shut round it and rings; its mane flashes gold |
| FoodBanana * | it skids, a yellow streak under its feet; its mane flashes gold |
| FoodNoodles * | a noodle whirl winds round it; its mane flashes gold |
| FoodIceCream * | brain freeze: ice snaps shut on its head and pops off; its mane flashes gold |
| FoodHotSauce * | it turns red and fire shoots from its mouth; its mane flashes gold |
| FoodSushi * | two clean cuts cross in the air; its mane flashes gold |
| FoodPizza * | melted cheese drips and sets into a golden plate; its mane flashes gold |
| FoodEnergySoda * | fizz, lightning, and it shakes into a blur; its mane flashes gold |
| FoodDragonFruit * | it burps a curl of pink fire; its mane flashes gold |
| FoodLuckyTaco * | four-leaf clovers spin round it; its mane flashes gold |

**Finding a combo**

| Effect | What the player sees |
|---|---|
| ComboMix * | the foods circle its head and are crushed together; aurora ribbons rise behind it |
| ComboStreetFeast * | a night market lights up, plates land in a ring; aurora ribbons rise behind it |
| ComboSweetSlip * | a frozen banana slide carries it round; aurora ribbons rise behind it |
| ComboSnackBox * | a box of light bursts open full of snacks; aurora ribbons rise behind it |
| ComboSpicyTaco * | a burning taco races round it; aurora ribbons rise behind it |
| ComboFireRoll * | it curls into a black and red wheel of fire; aurora ribbons rise behind it |
| ComboPartyNight * | coloured spots, notes and confetti on the beat; aurora ribbons rise behind it |
| ComboTropicalInferno * | a volcano with palms erupts under it; aurora ribbons rise behind it |

**Own battle powers**

| Effect | What the player sees |
|---|---|
| PowerBasic | a paw swat leaves a print of light |
| PowerFirst ^ | Bright Beam: a clean ray, wide as the creature |
| PowerSecond ^ | Glow Guard: a globe of light with slow turning rings |
| UltimateCharge | the arena goes to night, its mane is the only sun |
| UltimateStrike | dawn breaks: a roar of light sweeps the arena |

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
| Enter | a sunbeam finds it, the mane flares |
| Windup * | light gathers in its chest: the cue to dodge |
| Charging * | rising rings and sparks while it charges |
| DashIn * | speed lines and a ring behind it |
| DashAway * | a puff and a line of lights where it was |
| DodgeStep * | a quick side streak |
| PerfectDodge * | time seems to stop: a bright ring and a clear flash |
| Counter * | it turns the blow round and throws it back as lights |
| Hurt * | a hit star and flying bits |
| StrongHit * | a big gold hit star, cracks in the floor, flying lights |
| WeakHit * | a small dull puff |
| Blocked * | a shield plate lights where it was hit |
| Clash * | two lights push against each other, sparks everywhere |
| SwapOut * | it turns into light and shoots up |
| SwapIn * | light falls down and it stands in it |
| KnockedOut | the light in its mane goes out like a lamp |
| Win | a crown of antlers in the sky, aurora all round |
| Lose * | a small grey rain cloud |

**Status effects**

| Effect | What the player sees |
|---|---|
| StatusBurn * | flames sit on its back, smoke above |
| StatusStun * | lights circle its head |
| StatusShield | a golden dome with turning rays |
| ShieldBreak * | the shield cracks and falls as lights |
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
