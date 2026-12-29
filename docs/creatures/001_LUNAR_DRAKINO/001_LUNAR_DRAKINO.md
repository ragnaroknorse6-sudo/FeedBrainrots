# 001 Lunar Drakino: complete creature file

Legendary, Cosmic. A star dragon: a clumsy hatchling that grows into the Astral Star Guardian. This one file replaces every earlier 001 file.
Your four sheets in Downloads (`001_Lunar_Drakino_...`) are the master design.

**Contents:** 1 Skeleton, 2 Stages, 3 Everyday animations, 4 Evolution, 5 Powers, 6 Food, combos and status effects, 7 How to make the images, 8 Normal look, 9 All 15 mutations at all 4 stages, 10 Build notes, 11 Built VFX.

Names of all its pictures, models and clips: [RESOURCES.md](RESOURCES.md).

## 1. Skeleton
**Creature: `Master_Quadruped` with wings.** The same 18 bones are used by Baby, Grown and Apex, so one set of animations fits all three.

```
RootBone                 whole body: jumps, floating, spins
└ HipBone                weight and bounce
  ├ SpineBone            breathing, chest, roar
  │ ├ HeadBone           look, nod, bite
  │ │ └ JawBone          chew, roar
  │ ├ LeftFrontLeg  └ LeftFrontFoot
  │ ├ RightFrontLeg └ RightFrontFoot
  │ ├ LeftWing1     └ LeftWing2
  │ └ RightWing1    └ RightWing2
  ├ TailBone
  ├ LeftBackLeg     └ LeftBackFoot
  └ RightBackLeg    └ RightBackFoot
```
**Egg: `Master_Egg`:** RootBone (cup, floor) and ShellBone (shell, ring, gem).
**Attachments:** GroundAttachment, ChestAttachment (core and aura), MouthAttachment, LeftHandAttachment, RightHandAttachment. The egg has Ground and Chest only.
**Mutation parts never add bones.** Attached parts follow an existing bone: crowns HeadBone, wing pieces Wing2, discs and extra hands SpineBone, tail pieces TailBone. Floating parts (spears, drones, planets, blocks) are separate small meshes moved by script.

## 2. Stages
| Stage | Model | Levels | Height | Shape | Character | Triangles |
|---|---|---|---|---|---|---|
| 1 Egg | Egg | before hatching | 3 | violet egg, crystal crown, gold vines, star gem, orbit ring | restless | 1,500 |
| 2 Baby | Stage1 | 1-4 | 3 | big head and eyes, chunky horns, small wings, crystal tail | cannot control its power | 4,500 |
| 3 Grown | Stage2 | 5-8 | 4.5 | lean body, gold chest strap, one leg guard, full wings | shows off | 4,500 |
| 4 Apex | Stage3 | 9-10 | 6 | gold crown and armour, galaxy wings, halo, star tail | calm, total control | about 10,000 |

## 3. Everyday animations (30 frames per second)
The timing is shared; the acting changes with the stage. The body leads, then neck, wings and tail follow 2, 4 and 6 frames later.

| Clip | Frames | Bones that carry it | Baby | Grown | Apex | Effect |
|---|---|---|---|---|---|---|
| Idle | 60 loop | Spine, Head, Tail, Wing1 | looks at its own tail, wobbles | stretches one wing, scans | slow chest rise, wings settle like a cloak | stars drift in the wings |
| Walk | 30 loop | legs, Hip bounce, Head bob | waddle, paws too high | prowl, low head | heavy, one paw at a time | star print under each paw |
| Run | 20 loop | Spine bends and stretches, all legs, wings back | tumbling gallop | sprint, wings tucked | bound, one wing beat per stride | comet trail from the tail |
| Happy | 45 | Root jump, Spine, Tail | spins and falls over | leap and flip | rears, wings wide | star burst |
| Eat | 50 | Head dip 1-12, Jaw chews 13-38, swallow 39-50 | face first into the food | snaps it out of the air | lifts it on starlight, one bite | the food's effect at frame 39 |
| Egg idle | 40 loop | ShellBone tilt | | | | ring turns, gem pulses |
| Egg wobble | 24 | ShellBone, RootBone hop | | | | light leaks from cracks |
| Egg hatch | 30, `TriggerVFX` at 18 | ShellBone | | | | shell bursts into stars |

## 4. Evolution
| Change | Animation | Effect |
|---|---|---|
| Egg to Baby (60 frames) | three hops, each higher; the ring spins until it blurs; burst at 30; the baby rolls out, sits, sneezes | cracks join into a dragon constellation, shell becomes shooting stars |
| Baby to Grown (75) | chases its glowing tail faster and faster until it is a comet ring; swap at 30; skids out and snaps both wings open | comet ring, blast of blue dust, gold armour flies in and clicks on |
| Grown to Apex (90) | looks up, one star falls; it leaps to meet it; swap at 30 in the flash; hangs in the air, wings unfold in two beats, lands softly on one paw | light pillar, halo builds from shards, constellation circle fills the floor |

A mutation keeps these moves and swaps in its own material, colours and gain effect.

## 5. Powers
| Power | Stats | Clip | What happens |
|---|---|---|---|
| Bonk (basic) | 30, no cooldown | Ability_Free 24f | pulls back 1-6, headbutt 7-11, shakes head 12-24; small star pop |
| Star Drop (element 1) | 120, 10 s | Ability_AoE 24f | rears 1-10, slams 11-15; a star falls and leaves a glowing crater |
| Gravity Up (element 2, level 5) | attack boost, 13 s | Ability_AoE 24f | wings close then open; stones rise, rings sink into the chest |
| Food and combo powers | from the food | Free, Melee, Ranged or AoE | use the Cosmic colours, or its mutation's |
| Ultimate move | clip only, no power uses it yet | Ability_Ultimate 36f | leaps, halo opens like a camera, wings snap forward, constellation beam |

Strong against Electric and Sound. Weak to Light and Shadow.

## 6. Food, combos and status effects
**On swallowing (frame 39 of Eat):**
Bread Crumb: crumbs become stars it snaps at. Taco: a star shell closes round it and opens. Banana: slips, saves itself with one wing. Noodles: slurps one so long it spins round. Ice Cream: brain freeze, frost on the nose. Hot Sauce: runs in a circle, blue flame from the mouth. Sushi: slices the air twice with its tail. Pizza: cheese stretches from mouth to paw. Energy Soda: shakes, then blurs. Dragon Fruit: burps a star-shaped fireball. Golden Burger: gold light rises through the belly plates. Star Candy: glows from inside, tries to hold it in. Moon Cheese: eyes become crescents. Nebula Smoothie: violet mist from the nostrils. Black Hole Donut: its cheeks are sucked in, then pop out.

**Combo unlock (45 frames):** the foods orbit its head 1-14, collide at 15, it rears 16-30, effect 31-45.
Street Feast: a table of light, plates land round it. Sweet Slip: skids on a frozen banana, strikes a pose. Snack Box: a gift box of snacks bursts open. Spicy Taco: a burning taco shell spins like a blade. Fire Roll: curls into a flaming wheel. Party Night: dances under a star mirror ball. Tropical Inferno: a palm tree of fire grows and falls. Cosmic Diner: a flying diner beams down dinner. Starfall: catches a falling star in its mouth. Big Bang: five lights fall into its chest, white screen, new stars everywhere.

**Status effects:** Burn: flicks its tail, small flames on back. Stun: sits, eyes roll, three stars circle its horns. Shield: folds its wings round itself, star dome. Heal: belly plates light bottom to top. Boost: claws scrape, core burns brighter, afterimage. Cleanse: shakes like a wet dog, flames fly off.

## 7. How to make the images
Every prompt is complete: paste one, get one image.
1. Crop the big left-hand pose out of the sheet for that stage. Attach only that crop.
2. Paste the prompt for that stage.
3. Fix one thing per message, for example: "Make the wings twice as large. Keep everything else identical."
4. When you love it, paste this in the same chat to get the picture I build from:

> Show exactly this creature again as a model sheet for a 3D artist: front three-quarter view, relaxed standing pose, legs apart, wings half open and clear of the body, tail curving to one side. Keep every shape, armour piece, colour and surface pattern identical. Show only the solid creature with empty space around it: no detached pieces, particles, beams, smoke or floor effects. Even neutral studio light, plain mid-grey background.

(For an egg, replace the pose words with "upright on a plain floor".)

## 8. Normal look

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star gem, crystals and orbit ring, and change the rest as described. Keep its violet, gold and blue colours. The shell is polished glass with a living purple and blue galaxy turning inside. The crystals on top are taller and blaze from within. The gold ring has broken free and spins round the egg on a steep tilt, trailing golden sparks. The star gem shines white-blue and is the brightest point, throwing a star-shaped light on the floor. A small dragon shadow is curled inside. Low three-quarter view, the whole egg in frame, one egg only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong electric blue rim light, dark indigo background.

*Animation and VFX:* The shadow turns over and bumps the shell; the ring speeds up each time and the gem flares.

**Baby**
> Redesign the baby dragon in image 1. Keep its big head, huge eyes, short legs, two horns, two wings and four-legged body, and change the rest as described. Cute and funny. Keep its purple body, gold horns and blue crystals. The wing skin is a tiny glowing galaxy. The chest star shines far too brightly for its size. Small star freckles glow on the cheeks. It has just sneezed: a burst of golden stars shoots from its nose, its back legs are off the ground and its eyes are wide with surprise. The tail crystal leaves a wobbly comet trail. A glowing core in the chest is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong electric blue rim light, dark indigo background.

*Animation and VFX:* Sneezes stars, tries to catch them, sits down hard. The tail crystal flickers like a torch with a loose battery.

**Grown**
> Redesign the young dragon in image 1. Keep its lean four-legged body, long tail, horns and two wings, and change the rest as described. Cocky and dangerous. Keep its purple body, gold armour and blue crystals. The wings are thrown open, bright blue galaxies with hard glowing edges. Gold armour floats a little off the body with light underneath. It skids sideways, one paw dragging a line of blue star fire. The tail star is a spinning blade with a comet tail. Constellation lines glow along its ribs and legs. The glowing core in the chest is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong electric blue rim light, dark indigo background.

*Animation and VFX:* Draws a star on the floor with its tail blade, stamps on it and it bursts. Wings snap open with a two-frame overshoot.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same winged, four-legged dragon, and change the rest as described. Huge and overwhelming. Keep its purple body, gold crown and armour and blue star gems. The wings are twice as large, living galaxies of violet and electric blue with star clusters inside. A broken halo of golden shards turns behind the head and a second ring orbits the body on a tilt, passing in front of the legs. A comet streams from the tail star. A constellation circle burns on the floor under its paws. It roars with one paw raised. The core in the chest is the brightest point and lights the body around it. Low camera looking up, three-quarter view, whole body and full wings in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong electric blue rim light, dark indigo background.

*Animation and VFX:* Lowers its head, the halo shards lock together with a click, the wings open and every star in them lights from the bone outward.

## 9. Mutations
The creature gets the mutation from its first serving of the food (the first ten can also come from a lucky roll). It keeps the mutation and the power, and the mutation grows with it.

| # | Mutation | Food | Power from that food | Idea |
|---|---|---|---|---|
| 1 | Overgrown | Bread Crumb | Crumb Toss | A forest spirit: living wood split open by glowing sap. |
| 2 | Gilded | Taco | Shell Up | A treasure god: gold that is still molten and still growing. |
| 3 | Toxic | Banana | Slip Kick | A radioactive jelly with the skeleton showing. |
| 4 | Ancient | Noodles | Slurp | A broken temple held together by light. |
| 5 | Frozen | Ice Cream | Frost Jab | A glacier that learned to fly. |
| 6 | Mecha | Hot Sauce | Pepper Burst | A colossal war machine that rebuilds itself. |
| 7 | Voidtouched | Sushi | Blade Roll | A monster from another world is wearing the dragon like a costume. |
| 8 | Cosmic | Pizza | Cheese Wall | A whole galaxy inside a dragon's outline. |
| 9 | Prismatic | Energy Soda | Sugar Rush | A diamond in the middle of exploding. |
| 10 | Celestial | Dragon Fruit | Dragon Breath | The guardian of heaven coming down. |
| 11 | Genesis | Golden Burger (legendary) | Golden Age | The first living thing: new life pouring out of it. |
| 12 | Supernova | Star Candy (legendary) | Supernova | A star in its last second before exploding. |
| 13 | Eclipse | Moon Cheese (legendary) | Eclipse | A black sun: silver armour, no light, one burning ring. |
| 14 | Nebula | Nebula Smoothie (legendary) | Nebula Veil | A dragon made of glowing cloud and silk. |
| 15 | Singularity | Black Hole Donut (legendary) | Event Horizon | A black hole. Space itself bends round it. |

### 9.1 Overgrown (Bread Crumb)
**A forest spirit: living wood split open by glowing sap.**

**Everyday moves:** Idle: leaves rise and fall with each breath. Walk: a flower opens in every footprint, then wilts. Run: petals stream off the mane. Eat: roots pull the food into the ground and a fruit pops out on its horn.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star gem, crystals and orbit ring, and change the rest as described. The shell is rough brown bark, split by deep cracks that pour out lime light. Thick roots replace the gold ring, gripping the egg like fingers and digging into the floor. The top crystals have become curled fern shoots and one glowing pink bud. The star gem is a golden-green seed, the brightest point. One tiny leafy wing pushes out through a crack. Low three-quarter view, the whole egg in frame, one egg only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong bright lime rim light, dark forest green background.

*Animation and VFX:* The seed beats like a heart; with each beat the roots tighten and a new leaf uncurls. Hatch: roots pull the shell apart, flowers race outward in a ring.

**Baby**
> Redesign the baby dragon in image 1. Keep its big head, huge eyes, short legs, two horns, two wings and four-legged body, and change the rest as described. Cute and funny. The skin is soft moss over pale young wood, with lime light glowing through its round belly. The horns are two wobbly saplings, each with too many leaves. The wings are two big heart-shaped leaves, far too floppy to fly. The tail ends in a fat pink bud nearly as big as its head. A mushroom has popped up on its nose and it is going cross-eyed looking at it. A glowing core in the chest is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong bright lime rim light, dark forest green background.

*Animation and VFX:* It sneezes, and a flower explodes out of its head. It shakes, trips over its own tail bud, and the bud opens and closes in surprise. Pollen puffs with every hop.

**Grown**
> Redesign the young dragon in image 1. Keep its lean four-legged body, long tail, horns and two wings, and change the rest as described. Cocky and dangerous. The body is braided vines and bark plates with lime sap glowing between them. The horns have branched into antlers with pink blossom. The wings are layered leaves with blazing veins, half torn at the edges. A ruff of ferns stands up round the neck. Thorned vines coil down the front legs like gauntlets, and a glowing seed sits in a knot of roots on the chest. The glowing core in the chest is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong bright lime rim light, dark forest green background.

*Animation and VFX:* It rakes the ground and thorn vines whip up behind each claw. Every few seconds blossoms drop from the antlers and drift down spinning.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same winged, four-legged dragon, and change the rest as described. Huge and overwhelming. The body is twisted living trunks under emerald moss, split along the ribs so lime light pours out. The horns have grown into a full tree canopy, wider than the shoulders, with pink blossom and hanging lantern fruit. The wings are two enormous leaves with burning veins, trailing vines. The tail ends in a giant open flower with teeth. Roots burst from the floor in a spiral round it, flowers opening along them. The core in the chest is the brightest point and lights the body around it. Low camera looking up, three-quarter view, whole body and full wings in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong bright lime rim light, dark forest green background.

*Animation and VFX:* It plants its paws, roots shoot out, and a whole grove grows in one second and bows to it. Lantern fruit swing late behind each head turn; fireflies circle constantly.


### 9.2 Gilded (Taco)
**A treasure god: gold that is still molten and still growing.**

**Everyday moves:** Idle: gold ripples slowly down the legs. Walk: each paw leaves a gold print that melts away. Run: coins spill off the wings. Eat: the food turns to gold in its mouth, then it crunches it like a biscuit.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star gem, crystals and orbit ring, and change the rest as described. The shell is mirror-polished gold, but the lower half is melting and pooling on the floor. The orbit ring is a thick jewelled crown tilted round the egg. The top crystals are tall cut rubies. The star gem is a blazing crimson diamond, the brightest point. A small golden claw is pressing up from inside, denting the metal outward. Low three-quarter view, the whole egg in frame, one egg only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep crimson black background.

*Animation and VFX:* The claw pushes, the shell bulges and springs back with a ripple. Hatch: the whole egg melts into a pool and the baby stands up out of it wearing the crown.

**Baby**
> Redesign the baby dragon in image 1. Keep its big head, huge eyes, short legs, two horns, two wings and four-legged body, and change the rest as described. Cute and funny. The body is smooth shiny gold like a new toy, still dripping at the paws. It wears a jewelled crown much too big, sliding over one eye. The wings are tiny stubby gold fans. The belly is a round polished mirror. It is hugging a ruby as big as its head and glaring to protect it. A glowing core in the chest is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep crimson black background.

*Animation and VFX:* It drops the ruby, chases it, slips on its own gold puddle and slides on its belly. The crown lands back on a beat later. Glints pop when it is proud.

**Grown**
> Redesign the young dragon in image 1. Keep its lean four-legged body, long tail, horns and two wings, and change the rest as described. Cocky and dangerous. The body is engraved gold plate over glowing molten gold, visible at every joint. The horns have become a sharp royal crown. The wings are fans of golden feather blades with white-hot edges. Ruby chains swing between the shoulders and chest. The tail ends in a golden spiked mace set with a crimson gem. The glowing core in the chest is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep crimson black background.

*Animation and VFX:* The wing blades slide open one after another like a hand of cards, then snap shut with a flash. Coins jump off the floor when it stamps.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same winged, four-legged dragon, and change the rest as described. Huge and overwhelming. The body is liquid mirror gold still flowing, with solid engraved plates on the shoulders and head. The wings are giant peacock fans of separate sword blades, edges white-hot. A towering crown holds a floating ruby the size of its head. A blazing crimson diamond fills the chest. Crimson silk banners whip behind it, and rings of coins spiral up from a pool of molten gold. The core in the chest is the brightest point and lights the body around it. Low camera looking up, three-quarter view, whole body and full wings in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep crimson black background.

*Animation and VFX:* It lifts its chin and the pool rises behind it into a throne wave, freezes solid for a beat, then crashes back to liquid. Red light sweeps across the gold like a lighthouse.


### 9.3 Toxic (Banana)
**A radioactive jelly with the skeleton showing.**

**Everyday moves:** Idle: the body wobbles and settles, bubbles rise inside. Walk: squelches, each step stretches sticky strings. Run: it half melts into a slide. Eat: the food is visible sinking through the jelly and dissolving.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star gem, crystals and orbit ring, and change the rest as described. The shell is thick see-through neon green jelly. A small black dragon skeleton is curled up asleep inside, glowing eyes just opening. The orbit ring is a cracked purple glass tube of gas. The top crystals are swollen glowing sacs. The star gem is a boiling acid-yellow core, the brightest point. Slime runs down and eats holes in the floor. Low three-quarter view, the whole egg in frame, one egg only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong purple rim light, dark violet black background.

*Animation and VFX:* The skeleton turns over in its sleep and the jelly bulges after it. Hatch: the sacs burst, the jelly collapses, and the skeleton stands up with the jelly climbing back on.

**Baby**
> Redesign the baby dragon in image 1. Keep its big head, huge eyes, short legs, two horns, two wings and four-legged body, and change the rest as described. Cute and funny. The body is a wobbly blob of see-through neon green jelly, with a tiny cute black skeleton inside. Its huge eyes float slightly out of place. The horns are two round bubbles. The wings are little slime flaps with holes. One leg has melted into a puddle and it is looking down at it, embarrassed. A purple tongue hangs out. A glowing core in the chest is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong purple rim light, dark violet black background.

*Animation and VFX:* It hiccups, inflates like a balloon, floats for a second, then splats flat and reforms. Bubbles escape from its ears.

**Grown**
> Redesign the young dragon in image 1. Keep its lean four-legged body, long tail, horns and two wings, and change the rest as described. Cocky and dangerous. The jelly body is leaner and stretched over a sharp black skeleton, ribs clear. Cracked black armour floats on the shoulders. Two glowing sacs pulse on the back, joined by purple tubes. The wings are dripping sheets hung on black bones. The jaw opens too wide and long strings of slime connect the teeth. The glowing core in the chest is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong purple rim light, dark violet black background.

*Animation and VFX:* A sac swells until its skin turns white, then bursts, and it shudders with relief. Slime drops leave small smoking holes in the floor.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same winged, four-legged dragon, and change the rest as described. Huge and overwhelming. The body is hunched see-through neon jelly over a huge black skeleton, jaw hanging open and pouring slime. Broken black armour floats on the surface. Three giant pressure sacs strain on the back. The wings are curtains of slime full of holes. The horns are cracked glass tubes spraying green gas. It stands in a boiling pool that eats the floor, purple smoke low around the legs. The core in the chest is the brightest point and lights the body around it. Low camera looking up, three-quarter view, whole body and full wings in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong purple rim light, dark violet black background.

*Animation and VFX:* It melts flat into the pool, silence, then the skeleton rises first and the jelly crawls up its bones. The sacs burst in a one-two-three rhythm.


### 9.4 Ancient (Noodles)
**A broken temple held together by light.**

**Everyday moves:** Idle: blocks drift apart and close again like breathing. Walk: heavy, each step lands with dust and a ring of symbols. Run: the blocks lag behind and catch up. Eat: it places the food on its chest shrine and the flame takes it.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star gem, crystals and orbit ring, and change the rest as described. The shell is carved stone blocks floating slightly apart, with turquoise light burning in the gaps. The orbit ring is a cracked calendar disc covered in symbols. The top crystals are small broken pillars. The star gem is a stone eye, half open, glowing turquoise and the brightest point. Sand pours from the cracks. Low three-quarter view, the whole egg in frame, one egg only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong turquoise rim light, dusty dark brown background.

*Animation and VFX:* The stone eye blinks and looks around; the blocks turn like a puzzle lock. Hatch: the last block clicks in, all the symbols light, and the blocks fly outward and stop in mid-air.

**Baby**
> Redesign the baby dragon in image 1. Keep its big head, huge eyes, short legs, two horns, two wings and four-legged body, and change the rest as described. Cute and funny. The body is a few chunky round stones held together by turquoise light, like a toy that does not fit together properly. Its head is a cute stone mask with one crack and big glowing eyes. The horns are two little pillar stumps. The wings are two flat carved tiles. One foot has rolled away and it is reaching for it. A glowing core in the chest is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong turquoise rim light, dusty dark brown background.

*Animation and VFX:* It sits, falls apart into a pile, and its head looks around on top. The pieces hop back in the wrong order, then swap. Little puffs of dust.

**Grown**
> Redesign the young dragon in image 1. Keep its lean four-legged body, long tail, horns and two wings, and change the rest as described. Cocky and dangerous. The body is sharp carved blocks with bright gaps at every joint. A stone war mask covers the face, with a tall broken crest. The wings are rows of floating carved slabs with short torn red banners. A spinning stone disc floats behind the shoulders. The front claws are heavy bronze. The glowing core in the chest is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong turquoise rim light, dusty dark brown background.

*Animation and VFX:* It slams a paw, its own blocks jump apart, spin once and lock back. The disc turns one notch each time, like a clock.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same winged, four-legged dragon, and change the rest as described. Huge and overwhelming. The body is huge temple blocks that do not touch, burning turquoise in every gap. The face is a stone king's mask with half broken off and pure light behind it. A carved calendar disc wider than the body turns behind the shoulders like a sun. The wings are lines of floating pillars and slabs hung with torn red banners. The chest is an open shrine with a turquoise flame. The core in the chest is the brightest point and lights the body around it. Low camera looking up, three-quarter view, whole body and full wings in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong turquoise rim light, dusty dark brown background.

*Animation and VFX:* Everything drops to the ground in a heap; the flame alone hovers; then the temple rebuilds itself around the flame from the feet up. Symbols circle the floor.


### 9.5 Frozen (Ice Cream)
**A glacier that learned to fly.**

**Everyday moves:** Idle: breath falls as mist, ice creaks and shifts. Walk: ice spreads under each paw and cracks when it leaves. Run: it skates. Eat: the food freezes solid, it crunches it and gets brain freeze.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star gem, crystals and orbit ring, and change the rest as described. The shell is clear deep-blue ice with a cyan heart glowing inside and the shadow of a sleeping dragon around it. Jagged white ice spikes burst out sideways, all bent one way as if by wind. The orbit ring is a frozen splash of water. The star gem is a sharp snow crystal, the brightest point. Cold mist pours down onto a frozen floor. Low three-quarter view, the whole egg in frame, one egg only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* The shadow inside shivers and frost jumps across the shell. Hatch: one long crack, a pause, then the ice explodes and every piece stops in the air before falling.

**Baby**
> Redesign the baby dragon in image 1. Keep its big head, huge eyes, short legs, two horns, two wings and four-legged body, and change the rest as described. Cute and funny. The body is pale blue ice, rounded like an ice cube that has started to melt, with a warm cyan heart showing through. The horns are two icicles, one snapped short. The wings are two snowflake panes. A giant pile of snow sits on its head like a hat. Its tail is frozen inside a block of ice and it is trying to pull it free. A glowing core in the chest is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Its teeth chatter, it tugs, pops free and slides across the floor spinning. Every sneeze makes a small snowman.

**Grown**
> Redesign the young dragon in image 1. Keep its lean four-legged body, long tail, horns and two wings, and change the rest as described. Cocky and dangerous. The body is sapphire ice with sharp white armour growing backward from the shoulders. The wings are fans of thin ice blades, starting to separate from the body. A ridge of tall spikes runs down the back. A mane of blown snow. The claws are long clear hooks and frozen breath spills from the jaws. The glowing core in the chest is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* It flicks a wing and three ice blades shoot out, hang, and snap back into place. Frost patterns grow across the floor and fade.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same winged, four-legged dragon, and change the rest as described. Huge and overwhelming. The body is see-through sapphire ice with a cyan heart burning inside. Massive white ice armour sweeps backward from the shoulders and spine like a frozen storm. Each wing is ten giant ice spears floating beside the body, not attached. A crown of seven ice spires. Breath pours down as mist, and a ring of ice spikes has burst from the floor, some shattering in mid-air. The core in the chest is the brightest point and lights the body around it. Low camera looking up, three-quarter view, whole body and full wings in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* It inhales, the snow in the air stops moving, then the spears fire outward in a star and return one by one like a clock ticking. Mist hides its feet.


### 9.6 Mecha (Hot Sauce)
**A colossal war machine that rebuilds itself.**

**Everyday moves:** Idle: panels breathe open and shut, the head scans. Walk: heavy servo steps with steam. Run: legs fold and thrusters take over. Eat: the chest opens, a small arm takes the food in, and the reactor glows hotter.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star gem, crystals and orbit ring, and change the rest as described. The shell is white armour panels, several popped open to show glowing cyan machinery. The orbit ring is a spinning launch ring with running lights. The top crystals are folding antennas. The star gem is a reactor with three nested rings, the brightest point. Steam blasts from the sides, and through one gap a red-orange eye lens looks out. Low three-quarter view, the whole egg in frame, one egg only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small orange accents rim light, dark steel blue background.

*Animation and VFX:* Lights count down round the ring, panels open and shut in order. Hatch: 3, 2, 1, the panels blow off and the baby drops out and boots up.

**Baby**
> Redesign the baby dragon in image 1. Keep its big head, huge eyes, short legs, two horns, two wings and four-legged body, and change the rest as described. Cute and funny. The body is a round white toy robot with chunky orange feet and wires showing at one shoulder. Its face is a dark screen with two big cyan eyes, one glitching into a heart. The horns are two bent antennas. The wings are two tiny jets, one smoking. Its head has just popped up on a spring. A glowing core in the chest is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small orange accents rim light, dark steel blue background.

*Animation and VFX:* The spring bounces, it catches its own head and screws it back on. One jet fires alone and spins it in circles. Error icons flash on its face.

**Grown**
> Redesign the young dragon in image 1. Keep its lean four-legged body, long tail, horns and two wings, and change the rest as described. Cocky and dangerous. The body is sleek graphite and white armour with cyan pistons at every joint. The face is a sharp visor mask. The wings are folding metal frames with three separate blades each and small jets. One shoulder cannon is unfolding. Heat glows orange from vents along the back. The tail is a chain of segments ending in a spinning saw. The glowing core in the chest is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small orange accents rim light, dark steel blue background.

*Animation and VFX:* The cannon unfolds, locks, scans, finds nothing and folds away in a huff. The saw tail throws sparks when it touches the floor.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same winged, four-legged dragon, and change the rest as described. Huge and overwhelming. The body is towering white and graphite armour with every panel open, showing cyan machinery and pistons. Each wing is a great metal frame carrying six floating blade-drones, with jets burning behind. Two heavy cannons charge on the shoulders. The mask is split round one burning visor. The reactor has three spinning rings. Target holograms float round it and the floor buckles under its claws. The core in the chest is the brightest point and lights the body around it. Low camera looking up, three-quarter view, whole body and full wings in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small orange accents rim light, dark steel blue background.

*Animation and VFX:* It comes apart in mid-air into a hundred parts, holds the pattern for a beat, then slams together from the tail to the head. The drones fly formation round it.


### 9.7 Voidtouched (Sushi)
**A monster from another world is wearing the dragon like a costume.**

**Everyday moves:** Idle: extra eyes open and close out of time. Walk: its shadow moves a moment before it does. Run: it blinks out and appears one step ahead. Eat: a mouth of shadow rises from the floor and takes the food.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star gem, crystals and orbit ring, and change the rest as described. The shell is glossy black and torn down the middle like cloth. Through the tear, rows of magenta eyes stare out, all different sizes. The orbit ring is a circle of long black thorns. The top crystals are curled black claws holding the egg from above. The star gem is one tall slit eye, the brightest point. Ink runs upward off the shell into the air. Low three-quarter view, the whole egg in frame, one egg only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* All the eyes follow the nearest player, then blink one after another. Hatch: a shadow hand reaches out, looks round, and unzips the egg.

**Baby**
> Redesign the baby dragon in image 1. Keep its big head, huge eyes, short legs, two horns, two wings and four-legged body, and change the rest as described. Cute and funny. The body is a black shadow kitten-like dragon that keeps fraying into smoke at the edges. It has two huge magenta eyes and a third on its forehead looking the wrong way. The horns are two curled wisps. The wings are torn scraps. Its shadow on the floor is a huge monster with many teeth, and the baby has not noticed. A glowing core in the chest is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* It turns to look, and the shadow pretends to be small. It tries to pounce on a shard and falls through the floor, then drops from above.

**Grown**
> Redesign the young dragon in image 1. Keep its lean four-legged body, long tail, horns and two wings, and change the rest as described. Cocky and dangerous. The dragon skin is splitting at the shoulders and neck like a suit too small, with glossy black thorn armour underneath. The face has cracked down the middle, four magenta eyes behind it. The wings are ripped black sheets with eyes along the bones. One giant ghost hand has pushed out from its back. Its feet do not quite touch the ground. The glowing core in the chest is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The ghost hand crawls over its shoulder, taps the floor, and is slapped back. For three frames it flickers into its true outline.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same winged, four-legged dragon, and change the rest as described. Huge and overwhelming. The dragon's face is only a broken mask hanging to one side; behind it is one enormous vertical magenta eye. Glossy black thorn armour covers a body that breaks into ink at the edges, dripping upward. Six curved black blades form an uneven crown. The torn wings are lined with open eyes. Two giant see-through violet hands with claws rise behind the shoulders. The air around it is cracked like glass. The core in the chest is the brightest point and lights the body around it. Low camera looking up, three-quarter view, whole body and full wings in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The hands grip the air, tear it open and it steps through itself, bigger. Every eye opens at once on the last frame. Nearby colours fade while it does this.


### 9.8 Cosmic (Pizza)
**A whole galaxy inside a dragon's outline.**

**Everyday moves:** Idle: it floats a hand above the ground, planets circle. Walk: walks on small rings of light in the air. Run: becomes a comet with a dragon's head. Eat: the food joins the orbit, gets smaller each lap and is gone.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star gem, crystals and orbit ring, and change the rest as described. The shell is a window into deep space, with teal and rose clouds turning slowly inside. The orbit ring carries four tiny different planets. The top crystals are small comets frozen in flight. The star gem is a newborn sun, the brightest point. The outline of a sleeping dragon is drawn inside in constellation lines. Low three-quarter view, the whole egg in frame, one egg only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong teal and rose rim light, black navy background.

*Animation and VFX:* The planets speed up and line up one by one. Hatch: when all four line up the shell collapses to a dot, then a small big bang leaves the baby floating.

**Baby**
> Redesign the baby dragon in image 1. Keep its big head, huge eyes, short legs, two horns, two wings and four-legged body, and change the rest as described. Cute and funny. The body is a night-sky plush shape, dark blue with bright stars moving inside it. The eyes are two full moons. A ringed planet has got stuck round its belly like a swimming ring. The horns are two crescent moons. The wings are two puffs of rose cloud. It is floating upside down, paws paddling. A glowing core in the chest is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong teal and rose rim light, black navy background.

*Animation and VFX:* It tries to swim down, bumps the floor and drifts up again. It bites a passing star, and glows from inside for a moment.

**Grown**
> Redesign the young dragon in image 1. Keep its lean four-legged body, long tail, horns and two wings, and change the rest as described. Cocky and dangerous. The body is deep space with a clear spiral galaxy turning across its shoulder and hip. Silver armour floats just off the legs and brow. The wings are nebula clouds with a hard bright cyan edge. The horns are twin comets with tails. Two planets orbit it and meteors streak along the tail. The glowing core in the chest is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong teal and rose rim light, black navy background.

*Animation and VFX:* It swings its tail and a planet whips round like a ball on a string. Constellation lines join up on its body, then fade.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same winged, four-legged dragon, and change the rest as described. Huge and overwhelming. The body has no skin, only deep space inside its outline, with a great spiral galaxy turning in the ribs. The wings are two whole galaxies seen edge-on, dissolving into star dust. Thin silver armour floats off the shoulders, face and paws. The horns are four comets. The chest is a young sun. Five very different planets orbit on tilted rings, one passing in front of the body. The core in the chest is the brightest point and lights the body around it. Low camera looking up, three-quarter view, whole body and full wings in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong teal and rose rim light, black navy background.

*Animation and VFX:* A planet crosses the chest sun and throws a huge moving shadow; the light returns with a flare. When it lands, gravity pulls dust up in a ring.


### 9.9 Prismatic (Energy Soda)
**A diamond in the middle of exploding.**

**Everyday moves:** Idle: a wave of flashes crosses the facets. Walk: chimes, each paw stamps a different colour. Run: leaves seven coloured after-images. Eat: the food turns into a colour that travels down its body to the tail.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star gem, crystals and orbit ring, and change the rest as described. The shell is clear cut diamond with large flat facets. A white beam enters one side and leaves the other as seven thick rainbow rays. The orbit ring is made of floating coloured glass pieces. The top crystals run red to violet. The star gem is pure white, the brightest point. Cracks spread from it in rainbow colours. Low three-quarter view, the whole egg in frame, one egg only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The seven rays turn slowly like a lighthouse. Hatch: it rings like a bell, shatters completely, and the pieces hang and rebuild as the baby.

**Baby**
> Redesign the baby dragon in image 1. Keep its big head, huge eyes, short legs, two horns, two wings and four-legged body, and change the rest as described. Cute and funny. The body is a chunky cut gem that changes from pink at the nose to blue at the tail. The eyes are huge and faceted, showing many tiny reflections. The horns are two stubby prisms. The wings are small stained-glass panes. It has walked into a beam of light, and rainbow beams are shooting out of its ears. A glowing core in the chest is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* It chases the coloured spot it is making itself. It hiccups and turns a new colour each time, then glitter pops.

**Grown**
> Redesign the young dragon in image 1. Keep its lean four-legged body, long tail, horns and two wings, and change the rest as described. Cocky and dangerous. The body is sharp facets in clean bands of colour from red head to violet tail. The wings are stained-glass windows whose panels have begun to float apart. A blade-like prism grows from the forehead. Crystal clusters burst from the shoulders. Hard triangles of coloured light lie across the floor around it. The glowing core in the chest is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The wing panels spin on the spot like cards, flash white together and line up again. It leaves a frozen after-image and walks out of it.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same winged, four-legged dragon, and change the rest as described. Huge and overwhelming. The body is clear diamond with giant facets, each a pure colour, rearing on its hind legs. A solid white beam hits the chest and bursts from its back as seven thick rainbow rays, and those rays are its wings, carrying hundreds of floating glass panels. Crystal spikes run red to violet down the spine. A crown of long prisms. Triangular light fragments fly outward. The core in the chest is the brightest point and lights the body around it. Low camera looking up, three-quarter view, whole body and full wings in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* It shatters into thousands of pieces, which fly in rainbow order around the player and rebuild it. The rays sweep the ground once.


### 9.10 Celestial (Dragon Fruit)
**The guardian of heaven coming down.**

**Everyday moves:** Idle: halos turn, wings breathe one pair after another. Walk: small steps of light appear under its paws. Run: glides, feathers falling behind. Eat: the food rises, shines, and comes down as a small light it breathes in.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star gem, crystals and orbit ring, and change the rest as described. The shell is glowing white marble with veins of molten gold. Six small feathered wings are wrapped round it like a blanket. The orbit ring is a broken halo. The top crystals are rays of a golden sunburst. The star gem is a small white sun, the brightest point. A soft shaft of light falls on it from above and feathers drift down. Low three-quarter view, the whole egg in frame, one egg only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, dusk blue background.

*Animation and VFX:* One wing lifts to peek, then tucks back in. Hatch: the wings open pair by pair, the shell is already gone, and the baby yawns in the light.

**Baby**
> Redesign the baby dragon in image 1. Keep its big head, huge eyes, short legs, two horns, two wings and four-legged body, and change the rest as described. Cute and funny. The body is fluffy white with rosy cheeks and tiny gold paws. A halo too big for it hangs over one horn. It has six stubby wings that all flap at different times. The tail is a puff of feathers. It glows from inside like a night light and is asleep in mid-air, slowly tipping over. A glowing core in the chest is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, dusk blue background.

*Animation and VFX:* It drops, wakes, flaps madly and lifts off backward. The halo slips down round its neck and it cannot see why.

**Grown**
> Redesign the young dragon in image 1. Keep its lean four-legged body, long tail, horns and two wings, and change the rest as described. Cocky and dangerous. The body is white marble with thin gold veins and gold anklets. Four long feathered wings, sunrise gold at the tips. A sunburst crest behind the horns and one whole halo turning. A gold blindfold is pushed up on its brow, showing calm glowing eyes. The tail is a fan of long feathers. The glowing core in the chest is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, dusk blue background.

*Animation and VFX:* It bows, the wings cross in front, then open with a ring of warm light. A feather lands, and a small gold flower of light grows there.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same winged, four-legged dragon, and change the rest as described. Huge and overwhelming. The body is glowing white marble split by veins of molten gold, hovering. Six gigantic feathered wings in three pairs fill the frame, the lowest wrapped round it like a cloak. A towering sunburst stands behind the head with three broken halos turning. A gold blindfold covers the eyes and a third eye of light burns above. A white sun floats inside an open gold rib-cage. Nine long tail feathers with golden eyes. The core in the chest is the brightest point and lights the body around it. Low camera looking up, three-quarter view, whole body and full wings in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, dusk blue background.

*Animation and VFX:* The wings close, all light goes out, then each pair opens and brings one part of the light back. The floor crest is drawn last, ring by ring.


### 9.11 Genesis (Golden Burger (legendary))
**The first living thing: new life pouring out of it.**

**Everyday moves:** Idle: tiny creatures of light swim over its skin. Walk: grass, shells and coral sprout and fade behind it. Run: a wave of water and leaves carries it. Eat: the food becomes a tiny glowing animal that scampers off.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star gem, crystals and orbit ring, and change the rest as described. The shell is clear like a drop of the first ocean, held in the air by nothing. Inside, a sea-green spark splits again and again, building a tiny dragon. The orbit ring is a twisting double strand of light, like DNA. The top crystals are young coral. The star gem is a golden-green spark of life, the brightest point. Moss and shells grow where drops fall. Low three-quarter view, the whole egg in frame, one egg only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sea-green and gold rim light, deep teal black background.

*Animation and VFX:* The dragon inside changes shape: fish, lizard, bird, dragon. Hatch: the drop falls, splashes, and a small island grows under the baby.

**Baby**
> Redesign the baby dragon in image 1. Keep its big head, huge eyes, short legs, two horns, two wings and four-legged body, and change the rest as described. Cute and funny. The body is smooth sea-green, half see-through, with golden light dots swimming inside. It has not decided what it is: little gills, one feathered ear, one finned ear, a leaf on the tail. The wings are half fin, half leaf. The horns are coral buds. It is staring in delight at a tiny glowing copy of itself on its paw. A glowing core in the chest is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sea-green and gold rim light, deep teal black background.

*Animation and VFX:* Its tail changes from fish to leaf to feather while it is not looking. The tiny copy imitates each move a beat late.

**Grown**
> Redesign the young dragon in image 1. Keep its lean four-legged body, long tail, horns and two wings, and change the rest as described. Cocky and dangerous. The body is sea-green hide with golden spiral lines glowing along it. One wing is a great fin with coral bones, the other is feathers and leaves. Horns of branching coral. A twist of double-strand light coils round the neck and chest. Small light creatures, fish and birds, circle the legs. The glowing core in the chest is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sea-green and gold rim light, deep teal black background.

*Animation and VFX:* It breathes on the floor and a small animal of light stands up, runs a lap and joins its body again.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same winged, four-legged dragon, and change the rest as described. Huge and overwhelming. The body is a living world: ocean moves under see-through skin on the belly, forest and coral grow along the back, gold spiral lines burn between. The wings begin as waves, become leaves, then end as giant feathers. A crown of white coral with a golden sprout. A double strand of light spirals round the whole body. The chest holds the first spark of life. Whales, deer and birds of light pour out behind it. The core in the chest is the brightest point and lights the body around it. Low camera looking up, three-quarter view, whole body and full wings in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sea-green and gold rim light, deep teal black background.

*Animation and VFX:* It roars with no sound and life runs outward in a wave: water, then grass, then flowers, then animals of light, all fading as it breathes in.


### 9.12 Supernova (Star Candy (legendary))
**A star in its last second before exploding.**

**Everyday moves:** Idle: it swells and shrinks as if about to blow. Walk: the floor melts and cools under each paw. Run: a fireball with claws. Eat: the food burns up in a flash before it touches its mouth.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star gem, crystals and orbit ring, and change the rest as described. The shell is black star-crust, cracked all over, with blinding orange light bursting out of every crack in long straight beams. The orbit ring is a loop of solar flame. The top crystals are jets of fire. The star gem is white-hot, the brightest point. Pieces of the crust are lifting away and the air ripples with heat. Low three-quarter view, the whole egg in frame, one egg only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white-hot orange rim light, dark ember red black background.

*Animation and VFX:* It shrinks, swells more each time, and shakes. Hatch: it shrinks to nearly nothing, one silent white frame, then a ring blast throws the crust outward.

**Baby**
> Redesign the baby dragon in image 1. Keep its big head, huge eyes, short legs, two horns, two wings and four-legged body, and change the rest as described. Cute and funny. The body is a round little ball of orange star fire with a dark crust on its back like a shell. The cheeks are puffed out, holding in an explosion. The horns are two sparks. The wings are two small solar flares. Its tail is a lit fuse, burning shorter, and it has just seen it. A glowing core in the chest is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white-hot orange rim light, dark ember red black background.

*Animation and VFX:* It runs in a circle from its own fuse, trips, and goes off with a tiny pop that leaves it black with soot, blinking.

**Grown**
> Redesign the young dragon in image 1. Keep its lean four-legged body, long tail, horns and two wings, and change the rest as described. Cocky and dangerous. The body is cracked black crust plates floating on bright orange plasma. The horns are curved jets of fire. The wings are torn sheets of flame with white edges. Loops of solar fire leap from shoulder to hip and back. The tail ends in a small spinning star. The glowing core in the chest is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white-hot orange rim light, dark ember red black background.

*Animation and VFX:* A loop of fire jumps off its back and it snaps it out of the air like a treat. The plates open and shut to let heat out.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same winged, four-legged dragon, and change the rest as described. Huge and overwhelming. The body is a dying star in dragon shape: white-hot at the chest, orange at the limbs, with the last black crust plates blowing outward and hanging in the air. The wings are two gigantic solar flares curling forward. Rings of flame leap round the body. The horns are towers of plasma. A flat shock ring of orange light cuts through the scene behind it. The floor is glass. The core in the chest is the brightest point and lights the body around it. Low camera looking up, three-quarter view, whole body and full wings in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white-hot orange rim light, dark ember red black background.

*Animation and VFX:* All the plates suck in tight, the light goes out for half a second, then a huge flat ring blasts out and the plates fly back slowly. Save the biggest flash in the game for this.


### 9.13 Eclipse (Moon Cheese (legendary))
**A black sun: silver armour, no light, one burning ring.**

**Everyday moves:** Idle: only its bright outline moves; the middle stays dark. Walk: silent, a moon shadow slides ahead of it. Run: a thin silver crescent slash. Eat: a shadow covers the food like an eclipse, and it is gone.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star gem, crystals and orbit ring, and change the rest as described. The shell is a perfectly dark ball with a thin blazing ring of white-gold light round its edge, like an eclipsed sun. Silver crescent blades wrap round it in place of the gold vines. The orbit ring carries one pale moon. The star gem is covered by a black disc with light leaking round it, the brightest point. Everything near it is lit only from behind. Low three-quarter view, the whole egg in frame, one egg only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong silver white with a thin gold edge rim light, blue-black background.

*Animation and VFX:* The moon slides across the gem; the ring blazes when they line up. Hatch: total darkness, one diamond flash on the edge, and the baby is sitting there.

**Baby**
> Redesign the baby dragon in image 1. Keep its big head, huge eyes, short legs, two horns, two wings and four-legged body, and change the rest as described. Cute and funny. The body is soft blue-black with a glowing silver outline. The eyes are two crescents that wax and wane. One horn is a sun, the other a moon. The wings are two small dark discs with bright rims. It is hiding under a dark cloak of its own shadow with only its eyes and paws showing, thinking no one can see it. A glowing core in the chest is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong silver white with a thin gold edge rim light, blue-black background.

*Animation and VFX:* It tiptoes under the shadow, bumps into something, and the shadow falls off. It pulls it back over its head like a blanket.

**Grown**
> Redesign the young dragon in image 1. Keep its lean four-legged body, long tail, horns and two wings, and change the rest as described. Cocky and dangerous. The body is black with polished silver armour in crescent shapes. The wings are fans of crescent blades, dark in the middle with bright edges. A moon disc floats behind the head, half covering a small sun. Long silver chains hang from the forelegs. Its eyes are thin white slits. The glowing core in the chest is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong silver white with a thin gold edge rim light, blue-black background.

*Animation and VFX:* The disc slides to cover the sun and it turns into a black outline; one wing beat later it is lit again, standing in a different pose.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same winged, four-legged dragon, and change the rest as described. Huge and overwhelming. The body is pure black, seen mainly by a burning white-gold edge. Vast silver crescent armour frames the shoulders like two moons. A giant black disc with a blazing ring stands behind it, wider than the wings. The wings are rows of long crescent blades. The face is a half black, half silver mask. The chest is a dark sun with light leaking round it. Long hard shadows spread from it across the floor like clock hands. The core in the chest is the brightest point and lights the body around it. Low camera looking up, three-quarter view, whole body and full wings in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong silver white with a thin gold edge rim light, blue-black background.

*Animation and VFX:* The disc covers the sun, the arena goes dark, and only its outline and eyes remain. The shadows turn like clock hands, stop, and the diamond flash strikes.


### 9.14 Nebula (Nebula Smoothie (legendary))
**A dragon made of glowing cloud and silk.**

**Everyday moves:** Idle: its shape loosens into cloud and gathers again. Walk: the paws form just before they land. Run: a ribbon of cloud with a face. Eat: the cloud wraps the food and changes to its colour for a while.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star gem, crystals and orbit ring, and change the rest as described. There is hardly a shell: thick violet and pink cloud swirls in an egg shape, held by thin glowing silk ribbons. The orbit ring is a flowing veil. The top crystals are soft plumes. The star gem is a cluster of tiny newborn stars, the brightest point. A small sleepy face forms in the cloud and fades. Low three-quarter view, the whole egg in frame, one egg only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet and pink rim light, deep plum black background.

*Animation and VFX:* The face forms, yawns and drifts apart. Hatch: the ribbons untie, the cloud spreads over the floor, then gathers into the baby.

**Baby**
> Redesign the baby dragon in image 1. Keep its big head, huge eyes, short legs, two horns, two wings and four-legged body, and change the rest as described. Cute and funny. The body is a fluffy violet and pink cloud with a face, soft edges and three small stars blinking inside. The horns are two curls of mist. The wings are wisps. The legs end in puffs. It has sneezed, and its bottom half has floated off on its own, still wagging its tail. A glowing core in the chest is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet and pink rim light, deep plum black background.

*Animation and VFX:* The two halves look at each other and hug back together. When it is happy it rains a little glitter on itself.

**Grown**
> Redesign the young dragon in image 1. Keep its lean four-legged body, long tail, horns and two wings, and change the rest as described. Cocky and dangerous. The body is solid at the chest and head, but turns to flowing violet cloud at the legs and tail. Long see-through silk veils stream from the horns and wings. The wings are layered pink to violet clouds with new stars lighting inside. A veil covers the lower face. The glowing core in the chest is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet and pink rim light, deep plum black background.

*Animation and VFX:* It spins, the veils wrap it completely, and it steps out from behind them somewhere else.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same winged, four-legged dragon, and change the rest as described. Huge and overwhelming. The body is a towering dragon of glowing cloud, pink inside and deep violet at the edges, with thin pearl armour only at the face, chest and claws. The wings are two vast curtains of silk and cloud that fold over each other and fill the background. Clusters of newborn stars light it from inside. A long veil trails from a pearl crown. The tail dissolves into a river of mist and stars. The core in the chest is the brightest point and lights the body around it. Low camera looking up, three-quarter view, whole body and full wings in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet and pink rim light, deep plum black background.

*Animation and VFX:* It breathes out and becomes a cloud covering the arena, stars light up one by one in it, then it all pours back into the chest and the body forms from the eyes outward.


### 9.15 Singularity (Black Hole Donut (legendary))
**A black hole. Space itself bends round it.**

**Everyday moves:** Idle: everything near it leans toward the chest. Walk: the floor dips under it like a sheet. Run: space folds and it is already there. Eat: the food stretches into a long thread and spirals in.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its star gem, crystals and orbit ring, and change the rest as described. The egg is a perfect black sphere with no surface detail at all, wrapped in a thin spinning disc of orange-white light that also bends up and over the top. The gold vines and crystals are stretched into long curved threads, falling in. The star gem is a dent where the light bends hardest, the brightest point. The floor tiles curve up toward it. Low three-quarter view, the whole egg in frame, one egg only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong thin orange-white rim light, pure deep black with faint stars background.

*Animation and VFX:* Small objects near it slide closer. Hatch: the disc spins up, everything is pulled in, the egg closes to a point, and the baby pops out backward.

**Baby**
> Redesign the baby dragon in image 1. Keep its big head, huge eyes, short legs, two horns, two wings and four-legged body, and change the rest as described. Cute and funny. The body is a small, perfectly black dragon shape with a thin orange-white outline. The eyes are two tiny rings of light. A spinning ring of light sits round its middle like a hoop. The wings are bent strips of light. A sock, a spoon, a coin and a leaf orbit it, and it is trying to look innocent. A glowing core in the chest is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong thin orange-white rim light, pure deep black with faint stars background.

*Animation and VFX:* It burps and one of the objects flies out. It chases its hoop, and its own tail stretches long like noodles before snapping back.

**Grown**
> Redesign the young dragon in image 1. Keep its lean four-legged body, long tail, horns and two wings, and change the rest as described. Cocky and dangerous. The body is flat black with no visible inside, only a bright bent outline. The horns and claws are pulled into long curved points. The wings are arcs of bent starlight. The disc of orange-white light spins round the chest at a tilt. Broken pieces of floor stretch into thin strands and spiral into it. The glowing core in the chest is the brightest point. Low three-quarter view, dynamic pose, whole body in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong thin orange-white rim light, pure deep black with faint stars background.

*Animation and VFX:* It taps the ground and everything jumps a step toward it. For an instant you can see its back and front at once.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same winged, four-legged dragon, and change the rest as described. Huge and overwhelming. The chest is a huge perfect black sphere with a blazing thin disc round it that bends over the top and under the bottom. The body is black armour being pulled inward, its edges stretched into long threads that spiral into the sphere. The wings are great arcs of bent light, showing the same stars twice. The horns curve into the hole. Broken pillars, coins and rock stretch into strands around it. The floor curves up on every side like a bowl. The core in the chest is the brightest point and lights the body around it. Low camera looking up, three-quarter view, whole body and full wings in frame, one creature only. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong thin orange-white rim light, pure deep black with faint stars background.

*Animation and VFX:* Sound and particles stop, everything is dragged in, the dragon folds into the sphere, one frame of nothing, then a thin ring of light blasts outward and it unfolds.

## 10. Build notes
- **Order:** normal Egg, Baby, Grown, Apex first, then mutations.
- **Model:** 3D shape from your CLEAN image, cleaned in Blender to the triangle limits in section 2, painted texture plus a glow map for cores, cracks and wing galaxies.
- **Rig:** UniRig makes the first skeleton and weights, but names its bones `bone_0`, `bone_1`. They are then mapped to the names in section 1.
- **Mutations in game:** new surface texture, replacement horns, wings and tail pieces, floating parts, then effects. See-through bodies (Toxic, Frozen, Genesis) need their own body mesh.
- **Effect size:** Egg shows the core only, Baby one funny accident, Grown one floor or wing effect, Apex everything. Lower the particles on phones.
- **Timing:** about half a second of wind-up, brightest in the first quarter, quick fade. The largest flash belongs to evolution, gaining a mutation and the ultimate.

## 11. Built VFX for every interaction
These effects exist: 117 for this creature, plus 60 for its 15 mutations. They are in `assets/vfx/creatures/CreatureVfx.rbxm`, and a picture of each is in [vfx/001_VFX.jpg](vfx/001_VFX.jpg) (mutations: [Mutations_VFX.jpg](../_SHARED/Mutations_VFX.jpg)).
To change one, edit its line in `Recipes.luau` and run `lune run BuildCreatureVfx`. Names with * use a recipe shared by all creatures, in this creature's colours and shapes.
Not done yet: the game does not play them (a separate step), and the pictures in `sprites/` need uploading, with their ids in `Sprites.luau`.

**Egg**

| Effect | What the player sees |
|---|---|
| EggAura | a constellation glows, small stars circle the gem |
| EggWobble | star light leaks out of the cracks |
| EggTouch * | a soft ring and a few stars answer the hand |
| EggHatch | the cracks draw a dragon constellation, the shell flies off as shooting stars |

**Everyday**

| Effect | What the player sees |
|---|---|
| Idle | tiny stars drift out of the wings |
| Walk | a glowing star paw print under each step |
| Run | a comet tail streams behind it |
| Jump * | a ring stays where it left the ground |
| Land * | dust ring and a small bounce of stars |
| Happy | a ring of gold stars bursts and rains back |
| Bored | it sneezes a puff of stardust |
| EatBite | each bite pops two stars out |

**Growing**

| Effect | What the player sees |
|---|---|
| GainXp * | a few stars fly into its chest |
| LevelUp | a star rises through it and opens over its head |
| EvolveBaby | it rolls out in a shower of shooting stars |
| EvolveGrown | it chases its tail into a comet ring; blue dust blasts out, gold armour clicks on |
| EvolveApex | one star falls, it leaps into the flash, a constellation circle fills the floor |
| ApexAura | a slow star compass turns under it, two comets circle |
| LearnPower | stars join into a line and sink into its forehead |
| GainMutation | all its stars go out, then come back in the new colour |
| EmpoweredGlow * | a bright outline of light and slow gold sparks that stay on |
| FavouriteFood * | hearts burst out with its stars |
| RefuseFood * | a grey puff; the food bounces off |

**Player and base**

| Effect | What the player sees |
|---|---|
| Petted * | hearts float up |
| Placed * | its sign lights up on the floor under it |
| PickedUp * | a short trail of stars from the floor |
| GiveMoney * | coins jump out of it |
| Stolen * | a red alarm ring and sweat drops |
| Saved * | a shield flashes, then hearts |
| Sold * | it turns into light and coins |
| Fused * | light is drawn in, a pause, then a huge flash |

**Swallowing a food**

| Effect | What the player sees |
|---|---|
| FoodBreadCrumb | crumbs become stars that it snaps at |
| FoodTaco | a star shell closes round it and opens |
| FoodBanana | a yellow skid under it, stars round the head |
| FoodNoodles | one noodle becomes a golden spiral galaxy |
| FoodIceCream | brain freeze: frost on the nose, one cold star |
| FoodHotSauce | blue star fire shoots from the mouth |
| FoodSushi | two silver tail cuts cross in the air |
| FoodPizza | cheese stretches out and becomes an orbit ring |
| FoodEnergySoda | lightning runs over the wings, then it blurs |
| FoodDragonFruit | a burp of pink fire in the shape of a star |
| FoodLuckyTaco | clovers turn like small green stars |
| FoodGoldenBurger | gold light climbs the belly plates to a crown of rays |
| FoodStarCandy | it holds the light in, holds it, and pops |
| FoodMoonCheese | the light dims; a crescent slides over it |
| FoodNebulaSmoothie | violet mist from the nostrils fills with new stars |
| FoodBlackHoleDonut | its cheeks and all the stars are sucked in, then pop out |

**Finding a combo**

| Effect | What the player sees |
|---|---|
| ComboMix * | the foods circle its head and are crushed together |
| ComboStreetFeast | a night market drawn in stars, plates land round it |
| ComboSweetSlip | it skids on a frozen banana down a star slide |
| ComboSnackBox | a gift box drawn in light bursts open |
| ComboSpicyTaco | a burning taco circles it like a comet |
| ComboFireRoll | it curls into a wheel of blue and red star fire |
| ComboPartyNight | a mirror ball of stars, coloured beams, notes |
| ComboTropicalInferno | a palm of fire grows and drops shooting stars |
| ComboCosmicDiner | a flying diner beams dinner down on the dragon |
| ComboStarfall | it catches a falling star in its mouth |
| ComboBigBang | five lights fall into its chest, white, then new stars everywhere |

**Own battle powers**

| Effect | What the player sees |
|---|---|
| PowerBasic | headbutt: a small star pops off the foe |
| PowerFirst | Star Drop: the sky opens, one great star falls and leaves a glowing crater |
| PowerSecond | Gravity Up: stones and stars rise, three rings sink into its chest |
| UltimateCharge | its halo opens like a camera, every star nearby bends in |
| UltimateStrike | a constellation beam as wide as the dragon; the foe is written into the sky |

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
| Enter | it lands inside a ring of comets, wings open |
| Windup * | light gathers in its chest: the cue to dodge |
| Charging * | rising rings and sparks while it charges |
| DashIn * | speed lines and a ring behind it |
| DashAway * | a puff and a line of stars where it was |
| DodgeStep * | a quick side streak |
| PerfectDodge * | time seems to stop: a bright ring and a clear flash |
| Counter | it catches the blow on a wing and throws it back as stars |
| Hurt * | a hit star and flying bits |
| StrongHit * | a big gold hit star, cracks in the floor, flying stars |
| WeakHit * | a small dull puff |
| Blocked * | a shield plate lights where it was hit |
| Clash * | two lights push against each other, sparks everywhere |
| SwapOut * | it turns into light and shoots up |
| SwapIn * | light falls down and it stands in it |
| KnockedOut | its stars fall off one by one, the last one winks |
| Win | it draws its own constellation in the sky |
| Lose * | a small grey rain cloud |

**Status effects**

| Effect | What the player sees |
|---|---|
| StatusBurn * | flames sit on its back, smoke above |
| StatusStun | three gold stars circle its horns |
| StatusShield | its wings fold into a dome of star sky |
| ShieldBreak | the dome cracks along star lines and falls |
| StatusHeal * | plus signs rise in a ring of light |
| StatusBoost * | arrows climb round it and its core burns |
| Cleanse | it shakes like a wet dog, flames fly off as sparks |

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
