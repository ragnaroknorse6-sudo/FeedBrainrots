# 008 Solar Phoenix Drake: complete creature file

Legendary, Fire. Half dragon, half phoenix, all show. When something goes wrong it falls into a heap of ash, and rises from it again as if nothing had happened.
Egg: Ember Sun. Baby: Kindlet. Grown: Pyrewing. Apex: Solar Phoenix Drake.
The master design is your fire dragon reference (it is not in the project folder, so the looks here come from docs/DESIGN_BOOK.md; if your picture differs, the picture wins).

**Contents:** 1 Skeleton, 2 Stages, 3 Everyday animations, 4 Evolution, 5 Powers, 6 Food, combos and status effects, 7 How to make the images, 8 Normal look, 9 Its 15 mutations at all 4 stages, 10 Build notes, 11 Built VFX. The names of all its pictures, models and clips are in [RESOURCES.md](RESOURCES.md).

## 1. Skeleton
**Creature: `Master_Biped`, the 22 bones you approved on 2026-12-29, the same as 004 and 007. No new bones. It is the first creature that uses the four wing bones of this rig.**

```
RootBone                 whole body: take-off, landing, falling
└ HipBone                weight, tail end up, strut
  ├ SpineBone            chest, chest armour, sun ring behind the back
  │ ├ HeadBone           beak-like snout, horns, crest of flame
  │ │ └ JawBone          beak: chew, shout, breathe fire
  │ ├ LeftArm     └ LeftForearm   └ LeftHand      small clawed arm
  │ ├ RightArm    └ RightForearm  └ RightHand     small clawed arm
  │ ├ LeftWing1   └ LeftWing2                     big wing: shoulder, tip
  │ └ RightWing1  └ RightWing2                    big wing: shoulder, tip
  ├ TailBone                                      long tail feathers, flame at the end
  ├ LeftLeg       └ LeftShin      └ LeftFoot      bird's leg with big claws
  └ RightLeg      └ RightShin     └ RightFoot
```

**The ash, its signature:** if it is frightened, embarrassed or beaten: poof, a small neat heap of ash with two eyes in it. One spark. Then it rises from it, and acts as if it had planned that. The Baby does it nine times a day. The Grown takes a bow afterwards. The Apex has done it once in a thousand years, and that is its evolution.
**The landing, its other signature:** Baby lands on its face. Grown lands on one knee, wing across, holds the pose, looks up slowly. Apex lands without a sound, and only then the wind arrives.
**The sun ring is its fuse (Apex):** twelve rays stand round the ring. Before each attack they fold in one after another. When the last one is in, it strikes. The Baby and the Grown show the same with the feathers of the crest. That is the player's cue.
**How the ash works:** the body shrinks to nothing in 6 frames behind a cloud of particles while one small ash-heap mesh appears. No bones.
**Egg: `Master_Egg`:** RootBone (nest, floor) and ShellBone (shell and tuft of flame). The ring of sun rays round it is a separate mesh turned by script.
**Attachments:** GroundAttachment, ChestAttachment (core and aura), MouthAttachment, LeftHandAttachment, RightHandAttachment. The egg has Ground and Chest only.
**Mutation parts never add bones.** Wing pieces follow the four Wing bones, crests and masks HeadBone, armour and sun ring SpineBone, tail feathers TailBone, shoes the Foot bones. Floating parts are separate small meshes moved by script.

**How it stays different from 001, the other dragon with wings:** 001 walks on four legs, is smooth and violet, and has skin wings. This one stands on two bird's legs, has feathers of fire, a beak-like snout, tiny arms, and a tail like a bird of paradise.

## 2. Stages
| Stage | Model | Levels | Height | Shape | Character | Triangles |
|---|---|---|---|---|---|---|
| 1 Egg, Ember Sun | Egg | before hatching | 3 | red-gold egg, a ring of golden sun rays round its middle, a tuft of flame on top, a nest of charred twigs | impatient | under 1,500 |
| 2 Baby, Kindlet | Stage1 | 1-4 | 2.5 | a round orange chick with a dragon's snout, wings like two mittens, feet too large, a flame on the tip of its tail | believes that it can fly | under 4,500 |
| 3 Grown, Pyrewing | Stage2 | 5-8 | 4 | lean and long-legged, wings with edges of flame, two horns swept back, long tail | a show-off with talent | under 4,500 |
| 4 Apex, Solar Phoenix Drake | Stage3 | 9-10 | 6 | gigantic wings of fire, golden chest armour, a sun ring behind its back, a train of burning feathers | majesty; it has already died once and knows that it does not hurt | up to about 10,000 |

Heights are in studs, without the spread wings, and are my suggestion.
**Normal colours:** flame orange #FF6A1A, sun gold #FFC21A, pale fire #FFE27A, ember red #C9281B, ash charcoal #2A2224.
**Legendary rule kept:** wings, armour, and a ring at the Apex. The feathers go from ember red at the roots over orange to pale fire at the tips, and there it shines most.

## 3. Everyday animations (30 frames per second)
A bird's head on a dragon's body: the head jerks and stops, the body flows. The wings are always one beat too dramatic.

| Clip | Frames | Bones that carry it | Baby | Grown | Apex | Effect |
|---|---|---|---|---|---|---|
| Idle | 60 loop | Head in small jerks, Spine, wing tips | flaps, counts to three, jumps, is still on the ground | preens a feather, it catches fire, it blows it out like a match | wings half open like a cloak, the sun ring turns | its tail burns like a candle |
| Walk | 30 loop | Leg, Shin, Hip strut, Head nods | runs after its own feet, tail flame bobs | stalks like a rooster on a red carpet | glides more than it walks, the train of feathers behind it | a glowing print under each step |
| Run | 20 loop | Root forward, wings beat | take-off run, take-off run, take-off run, wall | half running, half flying, turns on one wing tip | one beat of the wings | a road of fire behind it |
| Happy | 45 loop | Root hop, wings up, Head thrown back | poof, ash; out of the ash a head: again! | loop, landing, pose | spreads its wings as wide as it can, and it gets warm | a smoke ring, then a loop of fire through it |
| Eat | 50 | peck 1-12, Jaw chews 13-38, swallow 39-50 | pecks at it, burns it, is proud: cooked | throws it up, one breath of fire, catches it well done | holds it between two claws, grills it slowly with one glance | the food's own effect at frame 39 |
| Egg idle | 40 loop | ShellBone turns, rays turn the other way | | | | sun rays turn round the shell, embers float |
| Egg wobble | 24 | ShellBone, RootBone | | | | the rays spin up and flick sparks |
| Egg hatch | 30, `TriggerVFX` at 18 | ShellBone | | | | the shell burns away to embers from top to bottom |

**Battle clips (24 frames each):**

| Clip | Motion | Marker |
|---|---|---|
| Ability_Free | one wing goes back like a hand 1-6, slap 7-11, straightens its feathers 12-24 | `TriggerVFX` at 7 |
| Ability_Melee | jumps up, both feet forward 1-7, kicks with burning claws 8-12, flutters back 13-24 | at 8 |
| Ability_Ranged | wings back, chest out, fire runs up the neck 1-9, spits it out 10-14, wipes its beak on its wing 15-24 | at 10 |
| Ability_AoE | goes up on one beat of the wings 1-10, folds them and drops, lands wings first 11-15, opens them slowly out of the fire 16-24 | at 11 |

## 4. Evolution
| Change | Animation | Effect |
|---|---|---|
| Egg to Baby (60 frames) | taps from inside, taps faster, kicks 1-18; the rays turn until they are one disc 19-29; at 30 the shell burns away from the top like paper; there sits the baby with a bit of shell as a hat, flaps, rises one hand high, falls 31-52; coughs a smoke ring, looks through it 53-60 | burning paper edges, embers, one perfect smoke ring |
| Baby to Grown (75) | climbs on to a stone, breathes in, jumps 1-20; falls; keeps falling, although the stone was not high 21-29; swap at 30 while fully white; a spiral of fire catches it and carries it up 31-54; it lands wings first, on one knee, holds the pose, one eye checks whether you saw it 55-75 | a spiral of fire, burning feathers rain |
| Grown to Apex (90) | its flames go smaller; it looks at its wing, a feather falls as ash, another; it understands, sits down, and is quite calm 1-29; at 30 it falls to ash, swap in the dark; one second of nothing: no sound, no light 31-60; one spark. It rises: neck, wings, wings, wings, and behind it the ring closes like a sun coming up 61-90 | total dark, one spark, sun flare, a ring of twelve rays |

A mutation keeps these moves and swaps in its own material, colours and gain effect.

## 5. Powers
| Power | Stats | Clip | What happens |
|---|---|---|---|
| Bonk (basic) | 30, no cooldown | Ability_Free | a slap with the wing, the fire of it stays in the air |
| Flame Burst (element 1) | 100, 8 s | Ability_Ranged | a rolling fireball with a small beak that screams the whole way (`Orb_Comet`) |
| Scorch (element 2, level 5) | 80 and Burn, 13 s | Ability_Ranged | one long hot beam along the floor, and the floor burns on under the foe (`Torrent_Beam`) |
| Food and combo powers | from the food | Free, Melee, Ranged or AoE | use its colours #FF6A1A and #FFE27A, or its mutation's |
| Ultimate move | clip only, no power uses it yet | Ability_Ultimate 36f | climbs straight up into the sun and is gone 1-12; the sun gets larger 13-18; the sun has wings, and comes down 19-24; ash; the foe looks into the ash; two eyes look back 25-36 |

Strong against Nature and Ice. Weak to Water and Earth. Heatwave helps it, Snowstorm hurts it.

## 6. Food, combos and status effects
It is Legendary, so it eats all 15 foods, gets all 15 mutations and can make all combos.

**What it does with each food. The effect fires on the swallow, frame 39 of Eat.** The built effect is the shared food effect, and its feathers light up from the tips; the last column is what the ash does afterwards.

| # | Food | Power | Eating animation | Swallow, body and effect |
|---|---|---|---|---|
| 1 | Bread Crumb | Crumb Toss | pecks like a chicken, notices that we are looking, pecks like a dragon | crumbs hop round its head; it leaves one for a sparrow |
| 2 | Taco | Shell Up | puts it on its beak like a second beak | a golden taco shell snaps shut round it: an egg again, how cosy |
| 3 | Banana | Slip Kick | flambees it, of course | slides along on its belly, lands in a pose, in front of the wrong side |
| 4 | Noodles | Slurp | pulls them out like a worm out of the ground, foot against the bowl | a noodle whirl becomes a nest; it sits in it |
| 5 | Ice Cream | Frost Jab | it melts before it gets there; third try: beak round it very quickly | brain freeze: every flame on it stands still, blue; poof, ash; it rises with a cold beak |
| 6 | Hot Sauce | Pepper Burst | takes the bottle by the neck and tips it down | nothing; then its tail flame goes white and it is suddenly on the other side of the arena |
| 7 | Sushi | Blade Roll | swallows it whole like a pelican | two clean cuts with the wing tips, a feather falls in two halves |
| 8 | Pizza | Cheese Wall | bakes it with one breath, 2 seconds, perfect edge | cheese runs over its wings and hardens; it cannot fold them; it pretends that is fashion |
| 9 | Energy Soda | Sugar Rush | shakes it with its wing beat | flaps so fast that it stands in the air like a hummingbird |
| 10 | Dragon Fruit | Dragon Breath | looks at it: cousin? | a pink fire cone, and for a moment it has pink scales and is thrilled |
| 11 | Golden Burger | Golden Age | sits on it first, to see whether it hatches | a golden sunrise behind it; it crows |
| 12 | Star Candy | Supernova | sucks it; its cheek shines through | all light goes in, silence, poof: the largest heap of ash in the world, and a very white spark |
| 13 | Moon Cheese | Eclipse | howls at it, wrong animal, bites | night falls round it, its flames go silver, a crescent rises behind its horns |
| 14 | Nebula Smoothie | Nebula Veil | drinks with a tiny finger stretched out | its fire turns to violet smoke, it pulls it round itself like a feather boa |
| 15 | Black Hole Donut | Event Horizon | pecks into the hole; the beak stays in | it is pulled through itself like a glove, poof, ash; the ash falls upward |

Lucky Taco (from the pack, no power): one of its feathers comes back as a four-leaf clover, and does not burn.

**Combo unlock (45 frames): the foods circle its head, it circles after them, dizzy 1-14, it claps its wings together over them at 15, sits on them like on eggs while it rumbles and glows 16-30, then jumps up, and the effect hatches under it 31-45, a sun rising behind it.**

| Combo | Foods | What it does | Effect |
|---|---|---|---|
| Street Feast | Taco, Noodles | serves at the tables, one plate on each feather | a night market lights up, plates land in a ring |
| Sweet Slip | Banana, Ice Cream | slides on one leg, wings out, like a figure skater | a frozen banana slide carries it round |
| Snack Box | Bread Crumb, Taco, Banana | is inside the box and jumps out: surprise | a box of light bursts open full of snacks |
| Spicy Taco | Taco, Hot Sauce | races the burning taco, wins by a beak | a burning taco races round it |
| Fire Roll | Hot Sauce, Sushi | rolls into a ball of feathers | a black and red wheel of fire |
| Party Night | Pizza, Energy Soda | the dance of a bird of paradise, very serious | coloured spots, notes and confetti on the beat |
| Tropical Inferno | Banana, Dragon Fruit | lands on the palm, the palm burns, it stays sitting | a volcano with palms erupts under it |
| Cosmic Diner | Golden Burger, Moon Cheese | thinks the flying diner is a rival and shows it its feathers | a flying diner beams dinner down |
| Starfall | Star Candy, Black Hole Donut | catches falling stars in its beak and lines them up in its nest | shooting stars rain into a dark pool and leap out again |
| Big Bang | all five legendary foods | puts five lights into its nest, sits down on them, and waits, very quietly | five lights fall together, white, then a new universe hatches |

**Status effects (animation of the body, then the effect):**

| Status | Body | Effect |
|---|---|---|
| Burn | enjoys it like a shower; then notices that it is somebody else's fire | flames on its back, smoke above |
| Stun | small birds circle its head; it asks one of them for the way | flames circle its head |
| Shield | wraps both wings round itself, one eye looks out | burning wings close round it |
| Heal | sits in its own ash like a hen in the dust | plus signs rise in a ring of light |
| Boost | every feather stands up, twice as large | arrows climb round it and its core burns |
| Cleanse | poof, ash, a new clean dragon | a clean ring sweeps out and the flames go out |

## 7. How to make the images
Every prompt is complete: paste one, get one image. Save each picture in `images/` with the name in [RESOURCES.md](RESOURCES.md), for example `008_Stage3_Nebula.png`.
1. **Normal look first (section 8).** For the Egg, Baby, Grown and Apex attach your fire dragon reference as image 1.
2. Fix one thing per message, for example: "Make the wings twice as large. Keep everything else identical."
3. If a picture looks like an ordinary four-legged dragon, write: "Stand it upright on two bird's legs, give it a beak-like snout, two tiny arms and wings made of large flame feathers instead of skin. Keep everything else identical."
4. **Then the mutations (section 9).** Attach your finished normal picture of the same stage as image 1. This keeps it the same creature in all fifteen.
5. When you love one, paste this in the same chat to get the picture I build from. Its name ends in `_Clean`:

> Show exactly this creature again as a model sheet for a 3D artist: front three-quarter view, standing upright and relaxed on both legs, both wings spread wide open to the sides and fully visible, small arms held away from the body, beak closed, tail visible. Keep every shape, ornament, colour and surface pattern identical. Show the feathers and flames as large solid chunky shapes with clear edges, not as loose fire. Show only the solid creature with empty space around it: no detached pieces, particles, beams, smoke or floor effects. Even neutral studio light, plain mid-grey background.

(For an egg, replace the pose words with "upright on a plain floor".)

## 8. Normal look

**Egg: Ember Sun**
> Design a creature egg for a video game, the egg of the fire dragon in image 1. Use the colours of image 1, moved toward flame orange, ember red and sun gold. The shell is polished red-gold with raised overlapping feathers on it, glowing between them like coal under ash. A ring of twelve thick golden sun rays floats round its middle like a cogwheel of light. On top stands one tuft of real, bright fire, combed. Near the top there is a small hole, pecked from inside, blazing pale fire out of it, the brightest point, and in the hole one enormous impatient eye. It stands in a nest of charred twigs, somewhat too small, with a bucket of water next to it, a tiny fire station helmet, and a small neat heap of ash with two eyes, which are hoping nobody will ask. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot gold rim light, deep ember red black background.

*Animation and VFX:* Tap tap. The eye looks out: now? The rays go round once. Now? The egg hops, the tuft goes out, poof; a cough from inside, a small spark; it burns again, combed the other way.

**Baby: Kindlet**
> Redesign the fire dragon in image 1 as a baby pet for a video game. Cute and funny. A round fluffy orange dragon chick, more chick than dragon, with a short beak-like snout, eyes like two suns, a crest of three burning feathers on its head, two tiny wings like mittens, and two bird's feet that are much too large. It stands on the very edge of a cooking pot turned upside down, wings spread out, chest out, aviator goggles on, half an eggshell strapped to its head as a helmet: today it will fly. The flame at the tip of its long tail burns like a candle, big and bright, the brightest point, and it is slowly burning through the string that holds up the washing line behind it. In front of the pot there are six small heaps of ash in a row, each with a flag in it, at growing distances: one hand, two hands, almost three. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot gold rim light, deep ember red black background.

*Animation and VFX:* It breathes in, runs, jumps, flaps, flaps, flaps. For a moment it is really flying. It sees that, is so surprised that it forgets to flap. Poof. A seventh heap. A wing comes out of it and puts the flag a finger's width further.

**Grown: Pyrewing**
> Redesign the fire dragon in image 1 as the young, stronger form of a pet for a video game. Proud and dangerous. Lean, long-legged, upright on two bird's legs with black burning claws, it is just landing: one knee down, one fist on the ground, floor cracked, one wing thrown across its body like a cape, the other one straight up. The wings are made of long, sharp feathers, ember red at the root, orange, and pale white-gold fire along the edges like blades. A narrow head with a hooked beak-like snout, a proud grin, one eyebrow up, two long black horns swept back with gold rings, a crest of flame blown backward. Slim muscles, scales like embers on the chest, tiny arms with claws, folded. The tail is a whip of three burning feathers that writes a circle of fire in the air behind it. Burning feathers rain down round it, and one is a chicken feather. The white-gold core shining between the scales of its chest is the brightest point. Low three-quarter view, dynamic pose, whole body and both wings in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot gold rim light, deep ember red black background.

*Animation and VFX:* It holds the pose. It still holds it. One eye goes to the player: did you see? A burning feather lands on its nose. It does not move. It sneezes. Poof.

**Apex: Solar Phoenix Drake**
> Redesign the fire dragon in image 1 as the key art of a final boss pet for a video game. Huge, radiant and overwhelming. It rises out of a mountain of black ash, upright, enormous, and its wings open across the entire picture: hundreds of gigantic feathers of living fire, ember red in the shadow, orange like lava, pale white-gold at the edges, the last ones already turning into flames and sparks. Behind its back stands a great ring of solid sun gold with twelve long rays, turning, solar flares shooting out between them. Golden armour covers its chest like the breast of an eagle, with a round white-hot sun set in it, the brightest point. A noble, narrow dragon's head with a hooked beak-like snout, a crown of black and gold horns, burning crest, eyes calm and golden like evening. A train of tail feathers as long as a river, each with an eye of fire at the end like a peacock's, lies down over the hill of ash. Round its feet green shoots are coming up through the ash. High up in the ring, very small, sits a sparrow and is warm. Low camera looking up, three-quarter view, whole body, both wings and ring in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot gold rim light, deep ember red black background.

*Animation and VFX:* Black. Nothing. Nothing at all, for a whole second longer than you can bear. One spark, quite far down. It breathes. Then the ash opens like a flower, and it is morning, and it has wings.

## 9. Mutations
The creature gets the mutation from its first serving of the food, or from a lucky roll. It keeps the mutation and the power, and the mutation grows with it. Each one has a shared set of moves, colours and a gain moment, and then its own look and its own animation at every stage.

| # | Mutation | Food | Power from that food | Idea |
|---|---|---|---|---|
| 1 | Overgrown | Bread Crumb | Crumb Toss | Every autumn it falls to pieces, beautifully. Every spring somebody has to rake it. |
| 2 | Gilded | Taco | Shell Up | The greatest voice of the golden opera. It dies at the end every evening, and then it takes eleven bows. |
| 3 | Toxic | Banana | Slip Kick | It was not on this wall yesterday. Do not touch it, the paint is still wet, and it is still angry. |
| 4 | Ancient | Noodles | Slurp | Here be dragons, it says at the edge of the old map. That was not a warning. That was its address. |
| 5 | Frozen | Ice Cream | Frost Jab | It has caught a cold. The cold is sorry that it did. |
| 6 | Mecha | Hot Sauce | Pepper Burst | Good evening, this is your captain speaking. On your left you see a missile. It is ours. |
| 7 | Voidtouched | Sushi | Blade Roll | The dragon burned to ash. Something rose from it. It is very polite, it has dust on its wings, and it loves the light. |
| 8 | Cosmic | Pizza | Cheese Wall | The sun is an egg. Nobody noticed, because nobody looks straight at it. Today it is cracking. |
| 9 | Prismatic | Energy Soda | Sugar Rush | Carnival. Twelve hundred feathers, and every one of them wants to dance in the front row. |
| 10 | Celestial | Dragon Fruit | Dragon Breath | Where does the flame go when you blow out the candle on your cake? Here. It has kept every single one. |
| 11 | Genesis | Golden Burger | Golden Age | In the beginning it had some clay left over. It breathed on it, and it has not been able to stop since. |
| 12 | Supernova | Star Candy | Supernova | It is so bright that it has to wear sunglasses against itself. They are the fourth pair today. |
| 13 | Eclipse | Moon Cheese | Eclipse | The sun and the moon are allowed to meet for seven minutes. For seven minutes they are one bird. |
| 14 | Nebula | Nebula Smoothie | Nebula Veil | It once puffed a perfect smoke ring. The smoke ring liked it so much that it puffed a dragon. |
| 15 | Singularity | Black Hole Donut | Event Horizon | It has bitten its own tail. It tasted good. It is now nearly at the shoulders. |

### 9.1 Overgrown (Bread Crumb)
**Every autumn it falls to pieces, beautifully. Every spring somebody has to rake it.**

**Colours:** maple red #E8321E, pumpkin orange #FF8A1F, bud lime #C6FF3C, bark brown #4A2C1A, moss green #4E9A3A.

**Everyday moves:** Idle: loses a leaf, looks after it, sad; a new bud opens, happy. Walk: rustles; it loves that. Run: a storm of leaves with a beak in front. Eat: buries half of it for the winter, and forgets where.

**Moment it gains the mutation (30 frames):** All its flames turn into red leaves and stand still (1-12), one falls, two, all of them, a bare small tree stands there and shivers (13-18), a lime bud, plop, a thousand, and it unfolds two wings of burning autumn (19-30).

**Its powers:** Flame Burst becomes a rolling pile of leaves with a hedgehog in it, who did not ask for this. Crumb Toss and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its tuft on top, the ring of rays round its middle and the nest it stands in, and change the rest as described. The shell is a giant shiny brown chestnut, with half of its spiky green case still on, burst open, lime light and a curious eye in the crack, the brightest point. The ring of rays is a wreath of twelve huge maple leaves in burning red and orange, turning. The tuft on top is a sprig with two acorns and one single lime green bud. The nest is a heap of autumn leaves, raked up neatly, with a rake leaning on it and a hedgehog asleep inside, only its nose showing. A squirrel is standing before the egg with its arms wide open, measuring how it will get this chestnut home. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest brown background.

*Animation and VFX:* The squirrel pushes. The egg does not move. It fetches a friend, a lever, a plan. Hatch: a gust of wind, all the leaves fly up, and the baby stands there under one single leaf, and the hedgehog gives it its nose.

**Baby**
> Redesign the dragon chick in image 1. Keep its round body, big head with a short beak-like snout, two huge round eyes, two small wings like mittens, two bird's legs with feet too large and a tail with a light at the tip, and change the rest as described. Cute and funny. The chick has jumped into the pile of leaves, and only the best bits have come out again. Its fluff is all small red, orange and yellow leaves, sticking out in every direction. Its wings are two big maple leaves, held on with wooden pegs. Its crest is three twigs with a lime glowing bud, the brightest point. Acorn cup as a helmet, a conker on a string in one claw, cheeks full of nuts like a squirrel. Its tail is a fox-red branch, and at the tip hangs the very last leaf, and it is holding on to it with both feet, looking up at it, begging: not you too. A hedgehog with a tiny rake stands waiting beside it, patient, professional. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest brown background.

*Animation and VFX:* The last leaf comes loose. It falls, slowly, left, right. The chick catches it, sticks it back on with spit. It sneezes. All the others fall off.

**Grown**
> Redesign the young dragon in image 1. Keep it upright on two long bird's legs with claws, lean, with a beak-like snout, two horns swept back, tiny arms, two big feathered wings and a long tail, and change the rest as described. Proud and dangerous. It is storm season. Lean limbs of dark twisted oak, bark split like muscles, glowing lime sap in the cracks. The wings are two gigantic branches, and on them, instead of feathers, thousands of maple leaves like razor blades, red, orange, gold, torn off by the wind and always growing again, with a whirl of them behind it like a tornado. The horns are a stag's antlers of bare black branches with a crow on them. A hooked beak of polished chestnut wood, eyes like lanterns in a pumpkin. It stands on one leg on a stump, claws like roots, one wing raised to strike, mushrooms on its shoulder, ivy as a scarf, thrown back. The tail is a whip of brambles with rose hips. The lime green sap fire in its cracked chest is the brightest point. Low three-quarter view, dynamic pose, whole body and both wings in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest brown background.

*Animation and VFX:* The wind stops. All leaves stand still in the air, points forward. One, a small yellow one, floats down between the two of you. When it touches the ground, all the others come.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same giant two-legged phoenix dragon with gigantic spread feathered wings, chest armour with a core, a great ring of rays behind its back and a long train of tail feathers, and change the rest as described. Huge and overwhelming. The last evening of October, the whole of it. A gigantic dragon of ancient oak stands over a burning valley of forests, and the forests are its train. Its wings are two entire autumn woods, each feather a tree in full colour, scarlet, copper, orange, gold, and from their edges a storm of glowing leaves blows across the whole sky and becomes the sunset. The ring behind its back is a colossal wreath of braided branches, corn, pumpkins with burning faces and twelve rays of golden wheat. A crown of mighty antlers, geese flying through it to the south. Beard of moss, bark armour in the shape of an eagle's breast, and in it, behind a hollow like a door, burns the first bud of next spring, lime green, small, incredibly bright, the brightest point. Where the first leaves have fallen from its left wing, there is snow; and through the snow, snowdrops. A tiny hedgehog with a rake looks up, looks at the rake, and goes home. Low camera looking up, three-quarter view, whole body, both wings and ring in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest brown background.

*Animation and VFX:* It breathes out, and every leaf in the world lets go at the same time. For one second it is bare, black and terribly old. Then the lime light runs up through its veins, and spring explodes.


### 9.2 Gilded (Taco)
**The greatest voice of the golden opera. It dies at the end every evening, and then it takes eleven bows.**

**Colours:** stage gold #FFC42E, curtain crimson #B3122D, ivory #FFF4DC, emerald #14A06A.

**Everyday moves:** Idle: warms up its voice, mi mi mi; a glass breaks. Walk: a spotlight follows it, wherever that comes from. Run: late for its cue, holding up its train. Eat: only with a napkin, and only if somebody watches.

**Moment it gains the mutation (30 frames):** It gets dark, a cough in the hall, a baton taps, tick tick (1-12), a red curtain rises between it and us, behind it there is hammering (13-18), it opens, golden light, golden feathers, a pose, and applause, for a very long time (19-30).

**Its powers:** Flame Burst becomes a high C. It is golden, it is round, it can be seen, and windows burst for three streets around. Shell Up and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its tuft on top, the ring of rays round its middle and the nest it stands in, and change the rest as described. The shell is a golden jewelled egg in the baroque style, with cherubs, garlands and a tiny balcony on which a tiny old couple sit with opera glasses. The ring of rays is a ring of golden organ pipes and trumpets in the form of a sun. The tuft on top is a plume of ivory ostrich feathers with an emerald. At the front the shell has a little stage with a crimson velvet curtain, opened by a hand's width, blazing light falling out of it, the brightest point, and between the folds a beak: are they here already? The nest is a mountain of roses, with cards. An angry small conductor in tails, a mouse, knocks on it with his baton: you are on in five minutes. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet black background.

*Animation and VFX:* Mi mi mi, very muffled. A crack in the opera glasses. The mouse lifts the baton. Hatch: drum roll, the curtain opens, nothing; the curtain falls, opens again: the baby lies there, dead, terribly beautiful, opens one eye, and takes a bow.

**Baby**
> Redesign the dragon chick in image 1. Keep its round body, big head with a short beak-like snout, two huge round eyes, two small wings like mittens, two bird's legs with feet too large and a tail with a light at the tip, and change the rest as described. Cute and funny. The chick has found the wardrobe of the opera. Golden fluff, an ivory ruff so wide that it cannot see its feet, a crimson velvet cape that three moths are carrying behind it, a golden crown with one point missing, held on with elastic. A beauty spot, on the wrong place, and moving, because it is a beetle. It is singing with all its strength, eyes shut, one mitten wing on its heart, the other one stretched out, beak so wide open that you can see the little bell in its throat, and out of it comes a golden music note, wobbly, with cracks, the brightest point. Around it: broken glasses, a fainting mouse in tails, a potted plant that has turned away, and one bunch of flowers that it has bought itself. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet black background.

*Animation and VFX:* The highest note. It turns red, gold, white. It holds it. It dies, on its back, one leg twitches. It lifts its head: the clapping? It dies again, slower.

**Grown**
> Redesign the young dragon in image 1. Keep it upright on two long bird's legs with claws, lean, with a beak-like snout, two horns swept back, tiny arms, two big feathered wings and a long tail, and change the rest as described. Proud and dangerous. The villain gets the best song. A tall slim dragon of old gold on a burning stage, one foot on the prompter's box, one wing of long golden feathers with crimson lining swept across half its face like a cloak. Each feather is engraved with musical staves and ends in a golden blade. A white half-mask with emerald tears, black and gold horns with candles dripping on them, a smile behind the beak. An emerald brooch as big as a fist, lace at its tiny wrists, and in one hand a rapier that is a conductor's baton. Its tail hits a chandelier, and it is falling, burning crystal, just behind it, and it does not turn round. Crimson petals burn in the air. The golden heart glowing through its costume, like footlights from below, is the brightest point. Low three-quarter view, dynamic pose, whole body and both wings in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet black background.

*Animation and VFX:* A whisper of a song, quite tender. The orchestra goes silent, chair by chair. It bends to the enemy, lifts their chin with one feather, takes the last breath of the aria, and the chandelier arrives.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same giant two-legged phoenix dragon with gigantic spread feathered wings, chest armour with a core, a great ring of rays behind its back and a long train of tail feathers, and change the rest as described. Huge and overwhelming. Last act. The opera house has become too small for it, so it is wearing it. A gigantic golden dragon stands in the middle of a burning stage, wings open wide, and each wing is an entire golden auditorium: five tiers of boxes in crimson velvet instead of rows of feathers, thousands of candles, tiny audiences rising from their seats and throwing roses. Golden feathers like harp strings between them, and they are playing. The ring behind its back is the great golden dome with painted clouds, twelve rays of organ pipes roaring fire. A crown like a cathedral of gold and emeralds, an ivory mask pushed up on the forehead, and under it a real face, with a real tear of liquid gold. A crimson curtain as long as a river is its train. In the golden breast armour, between two small curtains, burns its voice, a white and golden sun, the brightest point. Ash is falling already from the tips of its wings, softly, golden, right on time. Low camera looking up, three-quarter view, whole body, both wings and ring in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet black background.

*Animation and VFX:* It sings the last note so quietly that everybody leans forward. It smiles. It falls to ash, all of it, tier by tier, candle by candle. Dark. Nobody dares to breathe. Then, from the back row, one voice: encore. And the sun comes up on stage.


### 9.3 Toxic (Banana)
**It was not on this wall yesterday. Do not touch it, the paint is still wet, and it is still angry.**

**Colours:** spray lime #AEFF1C, neon violet #8B2CFF, hot orange #FF6B1A, brick black #1C171B, drip pink #FF3FA4.

**Everyday moves:** Idle: shakes itself; you hear a little ball inside: tac tac tac. Walk: leaves its name everywhere. Run: a line of paint, and the line is faster. Eat: sprays a better one next to it, eats that.

**Moment it gains the mutation (30 frames):** Tac tac tac, a hiss, a lime line goes right across it (1-12), more lines, violet, orange, drips, somebody whistles and runs off (13-18), it is a flat picture on a wall now; the picture turns its head, pulls one foot out of the wall, the other one, and the wall behind it is melting (19-30).

**Its powers:** Flame Burst becomes a tag as tall as a house, sprayed in one go, and it eats its way through. The signature is a chick. Slip Kick and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its tuft on top, the ring of rays round its middle and the nest it stands in, and change the rest as described. The shell is a giant spray can bent into an egg, dented, black, covered from top to bottom with stickers, drips and lime and violet graffiti, all of it glowing. The ring of rays is a star sprayed in the air in neon orange, freehand, twelve points, one longer because somebody pushed. The tuft on top is the nozzle, and it is letting off a lime cloud in the shape of a skull with a bow. The label is torn open, bright toxic lime light and paint pour out, the brightest point, and an eye in a gas mask looks out. The nest is a heap of old cans, sneakers tied together and a street sign. The warning sign WET PAINT has been changed to WET PAIN by a rat with a small ladder, who is still up there. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* Tac tac. The rat puts its ear on it. Tac tac tac. It taps back: tac. A long answer. It laughs until it falls off the ladder. Hatch: the nozzle flies off, a fountain of paint, and in the finished picture on the wall behind it the baby is missing. There is a hole in the shape of it.

**Baby**
> Redesign the dragon chick in image 1. Keep its round body, big head with a short beak-like snout, two huge round eyes, two small wings like mittens, two bird's legs with feet too large and a tail with a light at the tip, and change the rest as described. Cute and funny. The chick is made of wet paint. Lime fluff that drips, one wing violet, the other one orange, a bandana over its beak with a painted grin on it, a baseball cap back to front over the three crest feathers. It has sprayed its first work of art on the wall, five times as big as itself: a magnificent roaring dragon with muscles; it looks like a potato with a comb. It stands before it on two paint cans, one hand on its hip, brush behind its ear, and is signing it, and has got stuck to it with its bottom. Paint footprints on the ceiling. The tail is a spray nozzle with a glowing lime cloud, the brightest point. The potato on the wall looks down at it, touched. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* It steps back to look at it. The wall comes with it. It pulls. Schlupp: it is free, and has the potato on its back like a tattoo. The potato waves.

**Grown**
> Redesign the young dragon in image 1. Keep it upright on two long bird's legs with claws, lean, with a beak-like snout, two horns swept back, tiny arms, two big feathered wings and a long tail, and change the rest as described. Proud and dangerous. The city's most wanted. A lean two-legged dragon made of living spray paint on brick, half flat, half solid: its outline is a thick black line with neon behind it, and where it moves too fast, drips fly off and burn holes in the asphalt. The wings are wild lettering, arrows, crowns, spikes, letters nobody can read, lime, violet, orange and pink, each feather a blade of fresh paint. A gas mask with two filters as a beak, eyes sprayed on as two angry crosses, horns like bent pipes, a hood thrown back. Two paint cans in its tiny hands, crossed like pistols, steaming. The tail is a chain with a padlock, painted with teeth. Behind it all the faces on all the posters have turned round. The bubbling lime tank in its chest, shaken, with a cracked gauge, is the brightest point. Low three-quarter view, dynamic pose, whole body and both wings in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* Tac. Tac. Tac. Out of the dark. A hiss, a line of lime light, and it has crossed the enemy out.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same giant two-legged phoenix dragon with gigantic spread feathered wings, chest armour with a core, a great ring of rays behind its back and a long train of tail feathers, and change the rest as described. Huge and overwhelming. It covered the train first, then the bridge, then the town, and tonight it is doing the sky. A gigantic dragon of dripping neon paint tears itself out of the front of a whole row of skyscrapers, half still mural, half already here, windows and fire escapes stuck in its shoulders. The wings are two murals as big as districts, layer upon layer of wild lettering, faces, flames, crowns, tigers and lightning in lime, violet, orange and pink, running, spraying, roaring all at once, the edges dissolving into toxic clouds of colour. The ring behind its back is a gigantic sprayed sun with twelve arrows for rays, dripping, with a crown on top of it. A skull-like gas mask with four filters, horns of twisted street lamps. Its breast armour is a dented manhole cover, and through its holes boils a lime sun of pure paint, the brightest point. Acid rain in six colours, and where it falls, something is painted. On a scaffold on its beak, tiny, stands a rat with a roller and is just doing the last centimetre. Low camera looking up, three-quarter view, whole body, both wings and ring in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* All the lights in the city go out. In the dark you only hear it, gigantic: tac. Tac. Tac. The rat takes a step back, holds up its thumb, closes one eye. Good. And the whole wall comes down on the enemy, still wet.


### 9.4 Ancient (Noodles)
**Here be dragons, it says at the edge of the old map. That was not a warning. That was its address.**

**Colours:** parchment #E9D3A0, iron-gall ink #2B1D16, sea-monster teal #2FB5A5, wax red #B8261E, burnt gold #E39A2B.

**Everyday moves:** Idle: a small ink ship sails over its belly, storm at the elbow. Walk: a dotted line behind it. Run: it folds itself, and it is three countries further on. Eat: marks the place with a cross first.

**Moment it gains the mutation (30 frames):** A quill starts to write on the floor round it, scratch scratch (1-12), coasts, mountains, a compass, it is standing in a map, the ink runs up its legs (13-18), the map rolls itself up, with it inside; a red seal, thump; the seal breaks, and it unfolds, and unfolds, and unfolds (19-30).

**Its powers:** Flame Burst becomes a compass rose thrown like a star, burning at the edges. It always finds north, and the enemy has been moved there. Slurp and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its tuft on top, the ring of rays round its middle and the nest it stands in, and change the rest as described. The shell is an old globe of yellowed parchment in the shape of an egg, with seams, coffee stains and a wrong coast; ink ships sail on it, and really move, and in the south, in curly letters, a small dragon has drawn itself. The ring of rays is a brass compass rose with twelve points, needle trembling. The tuft on top is a quill, writing on its own. A burnt hole with glowing golden edges is eating through the parchment at the front, warm light behind it, the brightest point, and an eye looks out through a tiny telescope. The nest is a heap of rolled-up maps with red seals and a candle that is standing much too near. A tiny cartographer with ink on his nose is just writing next to the hole: LAKE? Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* The telescope finds the cartographer. He finds the telescope. Both draw each other. Hatch: the burnt edge runs round the globe, he runs in front of it, drawing as fast as he can, and the baby falls out on to the empty paper and leaves footprints: NEW LAND.

**Baby**
> Redesign the dragon chick in image 1. Keep its round body, big head with a short beak-like snout, two huge round eyes, two small wings like mittens, two bird's legs with feet too large and a tail with a light at the tip, and change the rest as described. Cute and funny. The chick is folded out of an old map, a bit crooked, with creases, a coffee ring round one eye and a corner missing that it has eaten. Its wings are two small paper sails. Ink runs on it like freckles, and a tiny whale is swimming across its belly from left to right. It wears an admiral's hat of folded paper, sits in half a nutshell as a boat, and is looking for treasure: a big red cross is on the floor, and it stands exactly on it, and is looking for it everywhere else, through the telescope, from the wrong end. The tail is a quill, and its tip is on fire, golden, the brightest point, and it has already burnt off half of the east. A sea monster made of ink points at its feet, politely. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* It looks at the map: left. It turns left. The map turns with it, since it is the map. It turns round eleven times, falls over, dizzy, on the cross: found!

**Grown**
> Redesign the young dragon in image 1. Keep it upright on two long bird's legs with claws, lean, with a beak-like snout, two horns swept back, tiny arms, two big feathered wings and a long tail, and change the rest as described. Proud and dangerous. The place no one came back from. A lean dragon of thick, many times folded parchment, edges sharp as knives and smouldering golden. Iron-black ink drawings run all over it: mountain ranges as muscles, rivers as veins, sinking ships at the ribs. The wings are gigantic sea charts on masts and ropes, with every feather another sheet, burning along the edges. The hooked beak is brass from a sextant, one eye a ship's lantern, the other one a compass needle that points at us. The horns are two narwhal teeth with ribbons. A sea serpent of teal ink winds out of its chest, round its neck and hisses. The claws have ripped the floor open, and under the floor there is water, with stars. The tail is a chain with an anchor. The red wax seal in its chest, broken, with golden light bursting out of the crack, is the brightest point. Low three-quarter view, dynamic pose, whole body and both wings in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* A dotted line appears on the floor. It starts at its claws. It goes round the rock, over the bridge, makes a small detour, dot, dot, dot, and stops between the enemy's feet. A cross.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same giant two-legged phoenix dragon with gigantic spread feathered wings, chest armour with a core, a great ring of rays behind its back and a long train of tail feathers, and change the rest as described. Huge and overwhelming. The edge of the world, and it is looking over it at us. A gigantic dragon rises out of an endless sea of ink, and it is the whole old map of the world, unfolded: its wings are continents of parchment, creased, mended and burning golden along every coast, with mountain ranges that stand up from the paper, forests, cities the size of a thumbnail with bells ringing, rivers of teal light, and countries that have never been found again. Storms with fat-cheeked wind faces blow at its shoulders, hundreds of ink ships sail over its feathers and fall over the edge. The ring behind its back is a colossal brass astrolabe with a compass rose, twelve burning points, planets on rails. A crown of masts and narwhal horns, sails in tatters. Its breast armour is a treasure chest lid, open, and in it the golden sun of the undiscovered land, the brightest point. Sea monsters wind round its feet like cats. At the lower edge, in old writing: HERE. A tiny cartographer in a tiny boat holds up his quill, his hand trembling, and leaves a blank space. Low camera looking up, three-quarter view, whole body, both wings and ring in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* It dips a claw in the ink. The whole sea goes quiet. It draws a line round the enemy, carefully, tongue out, writes a name in it, looks at it, and folds the map up.


### 9.5 Frozen (Ice Cream)
**It has caught a cold. The cold is sorry that it did.**

**Colours:** fever blue #3FA7FF, snot ice mint #A8F5E6, frost white #F4FBFF, scarf red #E5323B, hot-water amber #FFB347.

**Everyday moves:** Idle: ah... aah... no. Walk: with a blanket, slippers, and a sigh. Run: sneezes itself along, backward. Eat: only soup. It is noodles? Soup.

**Moment it gains the mutation (30 frames):** It shivers, its flames go blue, teeth clatter (1-12), it holds out one wing: wait... aaah... every creature nearby gets down (13-18), TCHOO: a blizzard, white, silence; a bell of a snowman falls over; it stands there covered in ice, red-nosed, and wants its mummy (19-30).

**Its powers:** Flame Burst becomes a sneeze. It is as cold as January, it has bits of ice in it, and nobody says bless you in time. Frost Jab and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its tuft on top, the ring of rays round its middle and the nest it stands in, and change the rest as described. The shell is frosted pale blue, shaking so hard that it is blurred at the edges, with a hot-water bottle in a knitted cover tied to it with a red scarf. The ring of rays is a ring of twelve huge icicles, pointing outward, a small hanky drying on each. The tuft on top is an ice bag with a knot. A crack in front, mint blue light and freezing fog blowing out of it, the brightest point, and in it a red runny nose with a drop, frozen, like a small lamp. An enormous thermometer sticks out of the egg at an angle, the column has dropped to the very bottom and broken through. The nest is a bed with pillows and a thick blanket. A penguin with a doctor's bag listens to the shell with a stethoscope and its beak has frozen to it. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Shake shake shake. Aaah... the penguin puts up an umbrella... no. It puts it down. TCHOO. Hatch: the shell flies off in all directions, the baby sits there with its nose dripping, holding the penguin tight like a teddy. The penguin writes itself a sick note.

**Baby**
> Redesign the dragon chick in image 1. Keep its round body, big head with a short beak-like snout, two huge round eyes, two small wings like mittens, two bird's legs with feet too large and a tail with a light at the tip, and change the rest as described. Cute and funny. The chick is ill, and it wants everybody to know. Pale blue fluff with frost on the tips, a red nose as large as a cherry, two watery giant eyes, a red scarf wound round it nine times, with only the beak and three limp crest feathers looking out. Its feet are in a tub of hot water, and the tub has frozen solid. A long green-white drop of snot hangs from its beak and has frozen into a beautiful glittering icicle, and a tiny penguin nurse is hanging her coat on it. In one mitten wing it holds a mug of cocoa, steam in the shape of hearts, in the other one a bell, and it is ringing it. The tail flame has gone small and blue, wearing a bobble hat, the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Ring ring. The nurse comes. It sighs, points at the pillow: one centimetre left. Ring ring. One right. It is happy. It sneezes, and the nurse is a very small snowman with a very resigned face.

**Grown**
> Redesign the young dragon in image 1. Keep it upright on two long bird's legs with claws, lean, with a beak-like snout, two horns swept back, tiny arms, two big feathered wings and a long tail, and change the rest as described. Proud and dangerous. Man, does it feel bad, and now so will you. A lean dragon under a coat of cracked glacier ice, steam and frozen fog pouring off it, shaking with fever and fury. The wings are fans of ice blades like broken windows, each feather fringed with icicles, and with every shiver they rattle like sabres. Red rims round two glassy, burning eyes, a hooked beak with a blue icicle beard, a nose like a warning light. The red scarf is as long as a flag, frozen in the wind. The horns are two frozen lightning bolts with an ice bag between them. It has just sneezed: the entire half of the picture in front of it is a wave of frozen spikes, with a street lamp, a tree and one shoe in it. The tail throws a used tissue like a snowball with a stone. The feverish amber core in its chest behind blue ice, much too hot, is the brightest point. Low three-quarter view, dynamic pose, whole body and both wings in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Its head goes back, eyes shut, one claw up. Aaah. The enemy runs. Aaaaah. The enemy has got quite far. It opens one eye, turns fifteen degrees to the left. TCHOO.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same giant two-legged phoenix dragon with gigantic spread feathered wings, chest armour with a core, a great ring of rays behind its back and a long train of tail feathers, and change the rest as described. Huge and overwhelming. Ice ages were not weather. They were this dragon, in bed. A gigantic dragon of blue glacier ice sits enthroned on a mountain range of pillows made of snow, a quilt of white clouds over its shoulders. It is just drawing breath, and everything is being pulled toward it: snow, fog, trees, a lighthouse, the northern lights. Its wings, half open, are two frozen seas, wave upon wave of ice feathers with whole ships stuck in them, edges glittering mint and cyan, and avalanches come loose from them. The ring behind its back is a frozen sun of ice with twelve icicle rays, each as long as a church tower. A crown of ice horns, with a knitted red bobble hat over it, sewn by a thousand penguins, a scarf like a red river across the whole white land. Its nose shines through the snow storm, red and huge, like a lighthouse. The breast armour of ice has cracked from the heat in it, and there glows its fever, amber and white, the brightest point. Penguins in doctors' coats flee on sledges. Low camera looking up, three-quarter view, whole body, both wings and ring in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Aaah... The sky goes dark. Aaaaah... The sea draws back. All the world's penguins hold hands. It stops. It sniffs. It is gone. It smiles with relief. The penguins straighten up. TCHOO.


### 9.6 Mecha (Hot Sauce)
**Good evening, this is your captain speaking. On your left you see a missile. It is ours.**

**Colours:** jet white #E9EEF2, afterburner orange #FF7A1A, cockpit cyan #2BE3FF, gunmetal #232A33, warning red #F2293A.

**Everyday moves:** Idle: goes through its checklist, flap, flap, rudder, beak. Walk: taxis; two tiny marshals with light sticks go ahead. Run: take-off speed. Eat: chicken or pasta? It looks at the tray for a long time, offended.

**Moment it gains the mutation (30 frames):** Two tiny marshals with light sticks wave it in, a bit further, stop (1-12), wings off, wings on, a panel closes, somebody has forgotten his sandwich in there (13-18), the turbines sing, orange, blue, white, the visor comes down: cleared for take-off (19-30).

**Its powers:** Flame Burst becomes a missile with eyes and a small scarf. If it misses, it turns round, apologises, and tries again. Pepper Burst and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its tuft on top, the ring of rays round its middle and the nest it stands in, and change the rest as described. The shell is the nose of a jet plane, white and gunmetal, with rivets, red arrows, NO STEP, and a shark's mouth painted on it, with a dummy in it. The ring of rays is a turbine with twelve blades, turning slowly, cyan light behind it. The tuft on top is a small red flashing light with a wind sock on it. The oval window in the front shows blinding orange afterburner light, the brightest point, and an eye with a headset looks out, and holds a sick bag ready. The nest is a tangle of cables, fuel hoses and small wheel chocks on a yellow helipad mark. Two tiny marshals in orange vests with light sticks stand to the left and right and show it two quite different directions. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with orange fire rim light, dark steel blue background.

*Animation and VFX:* Ding. A tiny voice: please fasten your seat belts. The marshals look for theirs. Hatch: ejector seat. A bang, a white line straight up, and after some time the baby comes down under a parachute, with a tomato juice.

**Baby**
> Redesign the dragon chick in image 1. Keep its round body, big head with a short beak-like snout, two huge round eyes, two small wings like mittens, two bird's legs with feet too large and a tail with a light at the tip, and change the rest as described. Cute and funny. The chick is its own plane, built out of what lay around. White metal fluff of riveted panels, two short wings with tiny jet engines, the left one runs forward, the right one backward, so it is turning on the spot and enjoying the view. A leather flying cap, goggles, a white scarf, a moustache that is glued on for authority. The tail is a rudder with a blinking lamp. Round its neck hangs a life jacket, and it is just showing, very properly, how to blow into it, and it has already gone off: only beak and feet are sticking out. The orange flame of the little engine on the left is the brightest point. Beside it, on a tiny seat with a tiny tray, sits one passenger, a pigeon, and has a few questions. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with orange fire rim light, dark steel blue background.

*Animation and VFX:* The engines find the same direction. It rises. It is flying! The pigeon folds its newspaper, opens its own wings, gets out in mid-air and shakes its head.

**Grown**
> Redesign the young dragon in image 1. Keep it upright on two long bird's legs with claws, lean, with a beak-like snout, two horns swept back, tiny arms, two big feathered wings and a long tail, and change the rest as described. Proud and dangerous. Faster than its own orders. A lean two-legged fighter jet of a dragon: gunmetal and white armour plates, razor-sharp, panels opening, vapour coming off its shoulders. The wings are swept-back delta wings that split into rows of steel feathers, each a blade with a cyan edge, missiles hanging under them like claws. Four afterburners on its back, white, orange, blue rings in the flames. The beak is a needle nose with a painted shark's grin, a cockpit visor in cyan over its eyes with a red target cross in it, and we are in it. Swept horns like air intakes. Its feet are landing gear with talons, sparks on the runway, tyre smoke. Kill marks on its flank: eleven small chickens, crossed out, and a question mark. The turbine core in its chest, white-orange, screaming, is the brightest point. Low three-quarter view, dynamic pose, whole body and both wings in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with orange fire rim light, dark steel blue background.

*Animation and VFX:* The target cross wanders over the enemy, beep, beep, beep, beeeeep. Lock. It lifts its visor for a moment, winks, puts it down again. Two vapour cones, a bang, and only then the wind.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same giant two-legged phoenix dragon with gigantic spread feathered wings, chest armour with a core, a great ring of rays behind its back and a long train of tail feathers, and change the rest as described. Huge and overwhelming. The entire air force is one dragon. A colossal machine rises through the cloud cover into a red evening, so large that its own squadrons are landing on it. The wings are two flying runways, kilometres of steel feathers, each feather a jet of its own that comes loose, flies a loop and slots in again, with thousands of cyan position lights, missile bays opening like gills, a hundred burning engines in rows along the back edge that turn the clouds behind it into a sea of orange fire. The ring behind its back is a gigantic turbine with twelve blades, blue-white plasma in between, howling. Its breast armour of white and gunmetal opens like a hangar, and inside, behind catwalks, hangs a caught sun in clamps, the brightest point. A needle beak like the bow of a rocket, crown of antennas and radar horns, visor blazing cyan with a thousand targets in it. Contrails draw a phoenix over the whole sky. Two tiny marshals on its nose with light sticks give it the all-clear and hold on to their caps. Low camera looking up, three-quarter view, whole body, both wings and ring in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with orange fire rim light, dark steel blue background.

*Animation and VFX:* Ding. This is your captain speaking. We have reached our destination. Please remain seated. Every feather turns its nose in the same direction. The local temperature is about to be six thousand degrees. Thank you for flying with us.


### 9.7 Voidtouched (Sushi)
**The dragon burned to ash. Something rose from it. It is very polite, it has dust on its wings, and it loves the light.**

**Colours:** moth black #0D0A12, wing-dust grey #8B8295, eye magenta #FF2E93, bruise violet #46246B, candle yellow #FFD98A.

**Everyday moves:** Idle: turns its head to each lamp, one after the other, and each one goes out. Walk: without weight, wings trembling. Run: flutters at the edge of the picture, on the left, no, on the right. Eat: puts out a long rolled-up tongue, quite gently, and the food is empty afterwards.

**Moment it gains the mutation (30 frames):** Its flame goes out; ash; and nothing rises (1-12), grey threads wind round the ash, a cocoon, it hangs from nothing, something in it turns round (13-18), it splits from top to bottom, wet wings unfold, larger, larger, with two eyes on them, and they blink (19-30).

**Its powers:** Flame Burst becomes a cloud of grey moths. They sit down on the target, everywhere, very softly, and it gets dark. Blade Roll and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its tuft on top, the ring of rays round its middle and the nest it stands in, and change the rest as described. The shell is a cocoon of grey and black silk, hanging in the air by one thread that goes up into nothing; it is half see-through, and the outline folded up in it is too large for it. The ring of rays is a ring of twelve long feathery feelers, moving, tasting. The tuft on top is a candle stump, burning, yellow, the last bit. A slit down the front is laced up like a corset, hot magenta light in it, the brightest point, and between the laces a huge eye without a lid, and in the eye the reflection of a candle. The nest is a ring of burnt-out lamps, torches and one lighthouse, tiny. Grey moths sit all over the shell and open and close their wings in time, like breathing. A tiny firefly, very bright, is saying in a loud voice that it is not afraid. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* All moths close their wings. The firefly goes out by itself, to be on the safe side. Hatch: the thread breaks, but the cocoon does not fall. It is empty. The candle has moved. It is now behind the player.

**Baby**
> Redesign the dragon chick in image 1. Keep its round body, big head with a short beak-like snout, two huge round eyes, two small wings like mittens, two bird's legs with feet too large and a tail with a light at the tip, and change the rest as described. Cute and funny. Small, fluffy, grey, enormous eyes: it is so sweet that you forget to count the legs. A chick made of thick moth fur with a collar like a fur coat, two feathery feelers in place of the crest, two dusty little wings with an eye on each, and those are looking at two other things. The real eyes are huge, black, shiny, with a magenta ring, and in them there is only one single thing: a small candle, which it is holding in both hands, tenderly, close, as you would hold a kitten, the brightest point. Its tail lamp has long gone out; it has put a knitted hat on it. It has eaten holes into its jumper, in the shape of hearts. A rolled-up tongue trembles at the end of its beak. Behind it on the wall its shadow is holding a candle too, a large one, and it is a street lamp. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* It looks at the flame. It looks at us. It holds it out: you too? It wants so much to share. It bends down to it, just a small kiss. Dark. Many small wings.

**Grown**
> Redesign the young dragon in image 1. Keep it upright on two long bird's legs with claws, lean, with a beak-like snout, two horns swept back, tiny arms, two big feathered wings and a long tail, and change the rest as described. Proud and dangerous. The lamp is broken. It is not what the moths were coming for. A tall thin thing made of black fur and silk hangs in the air upside down, upright, it is hard to say, two bird's legs with too many joints drawn up, a cloak of wings round it, dusty, torn, magnificent like a burnt curtain. The cloak is opening: on the inside there are eyes, dozens, painted on, one would think, magenta, with wet highlights, and they all have found us. The dragon's old skull sits on its head as a hood, hooked beak, horns with cobwebs, and under it only two feelers and a rolled tongue like a watch spring. From its tiny hands hang lamps on threads, and in every lamp there is something small that is knocking. Wing dust falls like snow, and where it falls colours go out. The captured flame in its chest behind ribs of silk, the last real fire of the dragon, beating against the bars, is the brightest point. Low three-quarter view, dynamic pose, whole body and both wings in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The dust falls. It is quite beautiful. A lamp goes out. All the eyes close, row by row, so that you do not get frightened. When they open again, there is no room any more between you.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same giant two-legged phoenix dragon with gigantic spread feathered wings, chest armour with a core, a great ring of rays behind its back and a long train of tail feathers, and change the rest as described. Huge and overwhelming. They all came to the light, always, all through the ages. This is where they went. A moth as large as the night sinks down over a town, and its wings reach from horizon to horizon: black, violet, grey velvet with patterns like burnt-out cities, and in the middle of each a gigantic eye, magenta, wet, alive, with a pupil that is narrowing on us. The edges are fraying into millions of small moths, storms of them, and each one is carrying off a light: a window, a star, a street lamp. The ring behind its back is a halo of twelve endless feelers, bent like ribs, with thousands of stolen lamps hanging on them like a chandelier. The skull of the Phoenix Drake sits on it like a crown that is too small. Between the arms, very long, very many, folded as if in prayer, it is holding in front of its chest a cage of silk, and in it, tiny, whole, golden, burning with rage, the real Solar Phoenix Drake is beating its wings, the brightest point. Below in the dark town a single child stands at a window with a torch. Low camera looking up, three-quarter view, whole body, both wings and ring in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Silence, and wings, like breath on your ear. All the lights of the town go out. The torch flickers. The thousand eyes turn round to it, full of longing. The child looks at the cage, understands, and turns the torch off. And in the total dark, for the first time, one can see how bright it is in there. The cage begins to smoke.


### 9.8 Cosmic (Pizza)
**The sun is an egg. Nobody noticed, because nobody looks straight at it. Today it is cracking.**

**Colours:** solar yellow #FFD21F, corona orange #FF7B1C, deep space #0B0D2B, planet turquoise #39D6C8, moon rose #E9A0C8.

**Everyday moves:** Idle: small planets circle it; it moves one a bit, better. Walk: the seasons change with every step. Run: eight minutes ahead of its own light. Eat: draws the food into orbit and lets it get ripe.

**Moment it gains the mutation (30 frames):** It curls up, wings round itself, and glows, rounder, rounder, a ball (1-12), it rises, everything gets long shadows, planets come from everywhere and get in line (13-18), a crack runs over the sun, an eye looks out, and it hatches from it, much larger than it was (19-30).

**Its powers:** Flame Burst becomes a small planet, taken out of its orbit, polished on its chest, and bowled. Strike. Cheese Wall and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its tuft on top, the ring of rays round its middle and the nest it stands in, and change the rest as described. The egg is a real sun: a round-oval ball of boiling golden plasma, with sun spots like freckles and loops of fire along the edge. The ring of rays is the solar system itself, thin golden rings with eight small colourful planets on them, one with a hat of ice, one with a ring, one blue one with a sign HELP, WE ARE LOOKING STRAIGHT AT IT. The tuft on top is a solar flare in the shape of a comb. A jagged crack goes through the middle of the sun, white light and turquoise sparks shoot out, the brightest point, and in it sits a gigantic baby eye, blinking, and all the planets get a second shadow. The nest is woven out of comet tails. A tiny astronomer with a tiny welding mask sits on the rose moon, has knocked over his tea, and is ringing up somebody. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong corona gold and turquoise rim light, black navy background.

*Animation and VFX:* The sun hiccups. All the planets hop. The astronomer says into the phone: no, from inside. Hatch: a second of night on every planet. Then: peep.

**Baby**
> Redesign the dragon chick in image 1. Keep its round body, big head with a short beak-like snout, two huge round eyes, two small wings like mittens, two bird's legs with feet too large and a tail with a light at the tip, and change the rest as described. Cute and funny. The chick has just hatched out of the sun and still has pieces of sun on its head. Body like a small soft star, yellow, glowing, fluffy with little flames, cheeks like two sunsets, wings like two mittens of deep space with stars in them. It is bigger than it looks: round its belly, like a rubber ring, a ring system is turning with eight tiny planets, and it is balancing one on its beak, the blue one, with crossed eyes, very carefully. On the blue one you can see tiny people holding on to trees. The turquoise planet it has sucked, it is wet. Behind it the empty sunshell is floating, bent over like a cap. A yellow raincoat hangs over its arm, mummy said so. The burning tip of its tail, a tiny white sun, with a moth of rock circling round it, is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong corona gold and turquoise rim light, black navy background.

*Animation and VFX:* It lets the blue one roll down its wing, over its back, up the other one, catches it on its beak. The tiny people: applause, somewhat pale. Again! No, please, say the tiny people. Again!

**Grown**
> Redesign the young dragon in image 1. Keep it upright on two long bird's legs with claws, lean, with a beak-like snout, two horns swept back, tiny arms, two big feathered wings and a long tail, and change the rest as described. Proud and dangerous. The young sun has learned how to bite. A lean dragon of dark space, its skin covered with stars, and over it a second skin of flowing plasma that breaks open at the joints. The wings are two solar storms, gigantic arcs of golden fire that rise up from its shoulders, bend, and fall back, feathers of plasma at the edges, magnetic field lines glowing turquoise in between. The hooked beak is of white-hot iron, the horns are two solar flares, swept back. Round its fist, no larger than plums, three planets are turning like brass knuckles, Saturn in the middle. Its foot has just kicked a moon and the moon is breaking. Sun spots on its flank like a leopard's. A tail like a comet's, forty million kilometres, folded up a little for the picture. The hydrogen heart, seething white in its chest, is the brightest point. Low three-quarter view, dynamic pose, whole body and both wings in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong corona gold and turquoise rim light, black navy background.

*Animation and VFX:* It weighs Jupiter in its claw. It breathes on it, polishes it. It looks at the enemy, looks at Jupiter, puts it back, too good for that. It takes Mars.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same giant two-legged phoenix dragon with gigantic spread feathered wings, chest armour with a core, a great ring of rays behind its back and a long train of tail feathers, and change the rest as described. Huge and overwhelming. Dawn, seen from the other side. Behind the thin blue curve of the Earth rises what we have always taken for the sun: a gigantic dragon of golden plasma, still half in its egg, the broken shell of the old sun hanging round it in glowing continents. Its wings open and reach past the planets on both sides: sheets of fire, storm over storm, feathers as arcs of solar flares, each one large enough for ten Earths, white at the root, gold, orange, and at the tips the violet and turquoise dust of new worlds. The ring behind its back is the whole solar system on golden rails, twelve rays of light, planets like beads. A crown of flares, a beak like a white-hot mountain, and two calm, young eyes that are seeing everything for the first time. In the golden breast armour of cooled star iron sits its core, the brightest point. In front of all that, minute, on the night side of the Earth, the lights of the cities go out one after another: they are no longer needed. A tiny astronomer on his moon takes off his welding mask, and waves. Low camera looking up, three-quarter view, whole body, both wings and ring in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong corona gold and turquoise rim light, black navy background.

*Animation and VFX:* The broken shell glides away, soundless. It stretches itself. On all the planets it is suddenly spring. It looks round, finds a small blue ball, bends down over it, quite close, breath held: is there somebody in there, too? Peep?


### 9.9 Prismatic (Energy Soda)
**Carnival. Twelve hundred feathers, and every one of them wants to dance in the front row.**

**Colours:** mirror white #FFFFFF, red #FF2D45, orange #FF8A1C, yellow #FFE22E, green #25E070, blue #2A8CFF, violet #A03BFF.

**Everyday moves:** Idle: hips. Walk: hips, drums. Run: the whole parade has to run too. Eat: shakes it like a rattle first, cha cha cha.

**Moment it gains the mutation (30 frames):** A drum, very far off, its foot taps, it looks at the foot: stop that (1-12), the foot does not stop, the hip joins in, the tail, whistles, more drums (13-18), and feathers of coloured crystal burst from its back like a fan, row over row over row, and confetti, and it is not to be stopped now (19-30).

**Its powers:** Flame Burst becomes a samba kick that throws a disc of six-coloured glass feathers. They land on the beat, all of them. Sugar Rush and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its tuft on top, the ring of rays round its middle and the nest it stands in, and change the rest as described. The shell is a huge egg-shaped rattle of polished crystal, cut in facets like a mirror ball, and hundreds of coloured beads are jumping inside it. The ring of rays is a fan of twelve gigantic glass feathers in all six colours, standing up like the back of a carnival costume, shaking. The tuft on top is a pineapple of cut yellow glass with sunglasses. A crack in the shape of a zigzag shoots white light out, and it breaks into rainbow beams, the brightest point, and in the crack an eye with glitter and very long lashes keeps the beat. The nest is a big drum. Three tiny toucans are playing on it with their beaks, one plays the triangle, always one beat too late, and has the time of its life. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Tak-a-tak, bumm. The egg swings to the left, tak-a-tak, to the right. The triangle: ting. Everybody looks. It is embarrassed. The egg answers: ting. Hatch: drum roll, the shell bursts into confetti, and the baby stands with one leg up, both wings out: taa-daa. One bit of confetti lands on its beak.

**Baby**
> Redesign the dragon chick in image 1. Keep its round body, big head with a short beak-like snout, two huge round eyes, two small wings like mittens, two bird's legs with feet too large and a tail with a light at the tip, and change the rest as described. Cute and funny. The chick wears a carnival costume that is meant for five grown-ups. Behind its little back towers a fan of crystal feathers in red, orange, yellow, green, blue and violet, three times as tall as itself, and it is slowly tipping backward with it. A headdress with glass fruit that has fallen over one eye, bangles on its ankles up to the knees, glitter everywhere, also on its tongue. It is shaking its small round bottom at lightning speed, blurred, with an extremely serious face, for it is counting: five, six, seven, eight. The tail lamp is a mirror ball that throws white and coloured dots round the whole room, the brightest point. A toucan is standing behind it with outstretched wings, ready to catch the feathers. It has been doing that for quite some time. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Five, six, seven... it tips over. Legs in the air, still on the beat. The toucan sighs, puts it up again, blows a whistle: from the top.

**Grown**
> Redesign the young dragon in image 1. Keep it upright on two long bird's legs with claws, lean, with a beak-like snout, two horns swept back, tiny arms, two big feathered wings and a long tail, and change the rest as described. Proud and dangerous. It dances, and you will be hurt. A slim two-legged dragon of mirror and cut crystal, caught in the wildest turn, one long leg high in the air, claws of glass, hips somewhere else. The wings and the back are exploding with feathers: layer upon layer of long glass blades in all six burning colours, light racing through them from root to tip on every drum beat, and they cut the air into ribbons. A mask of diamonds in front of its eyes, golden teeth in a hooked laughing beak, horns like two bent trumpets with streamers shooting from them. Bells on its ankles; every stamp throws a ring of coloured light across the floor, and the floor is a dance floor and is jumping. Its tail is a chain of glass beads, long as a street. Smoke, whistles, sweat like diamonds. The white burning drum in its chest, with a skin of light, beating, is the brightest point. Low three-quarter view, dynamic pose, whole body and both wings in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Hey! The drums stop. It stands still on one toe, everything stands still, even the confetti. It looks over its shoulder. One feather trembles. Tak. Tak-a-tak. BUMM.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same giant two-legged phoenix dragon with gigantic spread feathered wings, chest armour with a core, a great ring of rays behind its back and a long train of tail feathers, and change the rest as described. Huge and overwhelming. The parade has no end, because it is the parade. A gigantic dragon of crystal and mirrors dances down out of the night sky on to a street full of light, and its feathers open behind it like the greatest carnival float of all times: rank after rank of glass feathers, high as skyscrapers, thousands, in pure red, orange, yellow, green, blue and violet, fanned out from horizon to horizon, a wave of light rolling through them with each beat, tiny dancers, drummers, toucans and glass flamingos on balconies between them. The ring behind its back is a giant turning wheel of mirrors with twelve searchlights as rays, which sweep over the clouds in six colours. A crown like a crystal palace with fountains, a diamond mask, a laughing beak. Its breast armour is a gigantic golden drum, and in it the white heart of the feast is beating, the brightest point, and with every beat rings of light burst across the whole city. Confetti like snow. Right in front, all alone, tiny, one toucan with a triangle, waiting for its moment. Low camera looking up, three-quarter view, whole body, both wings and ring in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The whole world drums. Faster. Faster. Then a wing goes up, and it is silent, a hundred thousand feathers stand still. It bends down to the toucan. The toucan swallows. Ting. And the colours go off.


### 9.10 Celestial (Dragon Fruit)
**Where does the flame go when you blow out the candle on your cake? Here. It has kept every single one.**

**Colours:** candle gold #FFCB52, icing white #FFFAF0, sugar rose #FFB3CB, sky lilac #B9A4F2.

**Everyday moves:** Idle: counts its flames, loses count, starts again, contentedly. Walk: small flames hop along behind it like ducklings. Run: a string of lights through the evening. Eat: a slice for everyone first.

**Moment it gains the mutation (30 frames):** It gets dark, voices whisper: now! (1-12), one small birthday flame comes flying up out of nowhere, out of breath, sits down on its beak; then a second one, a hundred (13-18), they all find a feather, wax and icing and gold close round them, and it stands there glowing softly and holds one claw to its beak: surprise (19-30).

**Its powers:** Flame Burst becomes a birthday cake, three tiers, thrown with love. All candles are burning. Every one is a wish of somebody who does not like the enemy. Dragon Breath and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its tuft on top, the ring of rays round its middle and the nest it stands in, and change the rest as described. The shell is a round tall birthday cake in the shape of an egg, white shining icing like marble, with sugar roses, pearls and golden ribbon. The ring of rays is a ring of twelve golden candles, burning, floating round it. The tuft on top is a single big candle in the shape of a zero with a flame that has a face and is just waking up. A slice has been cut out in front, and you can see layers of clouds, dawn and sponge, and in the middle warm heavenly gold light, the brightest point, with a small beak, crumbs on it, very innocent. The nest is wrapping paper with golden bows. A queue of tiny lost flames stands in front with little suitcases, each one from another cake; a small angel with a clipboard ticks them off. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, dusk lilac blue background.

*Animation and VFX:* Name? The flame whispers. Cake? Chocolate. Wish? The flame shakes its head: may not say. The angel nods: correct. Hatch: a deep breath from inside, pfff, all the candles go out. They all come on again: surprise! And the baby has icing up to its ears.

**Baby**
> Redesign the dragon chick in image 1. Keep its round body, big head with a short beak-like snout, two huge round eyes, two small wings like mittens, two bird's legs with feet too large and a tail with a light at the tip, and change the rest as described. Cute and funny. The chick is hosting, and it has not slept since. Icing-white fluff with sugar pearls, two small wings like piped cream, a golden paper crown with a zero on it, slipped down. It has taken in seven lost birthday flames, and they sit all over it: one on each crest feather, one in its cheek, two on a wing, playing cards, and one very small one, which is crying because it does not know whose wish it was. The chick is holding this one in its mitten wings, right against its cheek, its own eyes full of tears, too, and is singing to it. A slice of cake with a bite out of it lies on its foot. Its tail candle leans over them both like a bedside lamp, warm and gold, the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, dusk lilac blue background.

*Animation and VFX:* It sings happy birthday, all wrong. The little flame giggles. It gets a bit larger. All the others come and hold hands. A wax tear falls, ting, and is a star.

**Grown**
> Redesign the young dragon in image 1. Keep it upright on two long bird's legs with claws, lean, with a beak-like snout, two horns swept back, tiny arms, two big feathered wings and a long tail, and change the rest as described. Proud and dangerous. The paladin of all good birthdays. A slender white and golden dragon in armour like glazed porcelain with gold rims, long legs, one knee forward, a gigantic sword in its tiny hands: it is a cake knife, blazing. The wings are two fans of long slender golden candles instead of feathers, hundreds, every flame leaning into the wind, wax running down them like silver. Horns of twisted white and gold like birthday candles, a halo of twelve little flames above. A hooked, noble beak, eyes like two warm windows in winter, and really, really angry, for somebody has blown out a candle that was not theirs. A cape of rose-coloured silk ribbon with a bow. Burning paper streamers. Behind its leg, safe, hides one tiny flame and sticks its tongue out at us. The great light in its breast, behind a little golden oven door, is the brightest point. Low three-quarter view, dynamic pose, whole body and both wings in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, dusk lilac blue background.

*Animation and VFX:* It lifts the knife, slowly, and all the flames of its wings run along it to the tip. It says one sentence, very quietly: it was his birthday. Then it cuts the cake.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same giant two-legged phoenix dragon with gigantic spread feathered wings, chest armour with a core, a great ring of rays behind its back and a long train of tail feathers, and change the rest as described. Huge and overwhelming. All the birthdays there ever were are burning at once. A gigantic dragon of white, rose and gold stands above the clouds of evening, soft and enormous like the memory of being little, its wings wide open, and instead of feathers they carry candles: millions of them, row above row, thin ones, crooked ones, some shaped like numbers, every single one burning with its own small golden flame, so that the wings are two warm shining oceans of light which light up the whole underside of heaven. In front of it lies a cake like a mountain range, clouds of cream, towers of sugar, with waterfalls of honey. The ring behind its back is a golden crown of twelve giant candles, their flames joined to one halo, and small angels fly round with matches and ladders. Icing-white armour with golden filigree, and in its middle, under a glass dome like a cheese dish, burns the very first birthday candle of the world, the brightest point. A wise, moved face with wax tears of gold. Tiny, right at the front on a cloud, sits somebody on a small chair, with a paper hat on, all alone, and in front of them a cupcake. The whole gigantic creature is bending down and holding out a flame to them on the tip of one claw. Low camera looking up, three-quarter view, whole body, both wings and ring in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, dusk lilac blue background.

*Animation and VFX:* It gets very still. A million flames lean forward. Make a wish, it says. Somebody closes their eyes. Somebody breathes in, deep. And blows. And everything it has ever kept safe flies out, at the enemy, singing.


### 9.11 Genesis (Golden Burger)
**In the beginning it had some clay left over. It breathed on it, and it has not been able to stop since.**

**Colours:** clay terracotta #D9774A, sea green #50E1AA, life gold #FFD65A, wet earth #5B3424, first-sky blue #9BE0FF.

**Everyday moves:** Idle: makes a small animal, looks at it, adds a leg. Walk: its footprints get up and walk along behind it. Run: a herd of things that have no names yet. Eat: breathes on it first; it runs away; oh; goes after it.

**Moment it gains the mutation (30 frames):** Its fire goes out and it turns to wet brown clay, soft, thumbprints everywhere (1-12), a great golden breath from above, haaa, the clay cracks (13-18), sea-green light in every crack, grass, feathers, fins sprout out of it, and it opens its eyes and says the first word there ever was: oops (19-30).

**Its powers:** Flame Burst becomes a warm breath with a lump of clay in it. In the air it decides what it wants to be. It is usually a rhinoceros. Golden Age and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its tuft on top, the ring of rays round its middle and the nest it stands in, and change the rest as described. The shell is a big wet lump of terracotta clay in the shape of an egg, with thumbprints as wide as shovels and a potter's grooves. The ring of rays is a potter's wheel of golden light with twelve spokes, on which the egg is turning. The tuft on top is the first green shoot in the world with a drop on it. Cracks with sea-green and golden light, in the largest one a very old, very young eye, the brightest point. The nest is a workbench: brushes, a bucket of stripes, a box of ears in various sizes, a list with LION done, CAT the same but smaller, and next to it lots of small half-finished animals of clay: an elephant with no trunk yet, looking at the box hopefully, a flat fish, that was an accident with an elbow, and something with a duck's beak and a beaver's tail, extremely content. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sea green and gold rim light, deep teal black background.

*Animation and VFX:* The wheel turns. The elephant pushes the box over: all ears. It takes the largest. Hatch: a golden breath from the inside, the clay blows up like a balloon, plopp, and the baby stands there, soft, warm, with a thumbprint on its belly, and laughs.

**Baby**
> Redesign the dragon chick in image 1. Keep its round body, big head with a short beak-like snout, two huge round eyes, two small wings like mittens, two bird's legs with feet too large and a tail with a light at the tip, and change the rest as described. Cute and funny. The chick is made of soft warm clay and is allowed to help. Terracotta body with fingerprints, little sprouts for a crest, two leaf-green wings that are still growing, clay up to the armpits. It is making its first animal, tongue out at the side of its beak, and it is a very great deal: it has the head of a frog, giraffe's legs of four different lengths, a handle, and it already loves it. It is just breathing life into it, cheeks round, a stream of golden and sea-green light out of its beak, full of tiny seeds and butterflies, the brightest point. Beside it the finished ones are lined up, all looking at the new one: a spider that got what was left of the legs, a flamingo that wants a word about its knees, a snail with a good solution. Its tail is a paintbrush with a golden tip. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sea green and gold rim light, deep teal black background.

*Animation and VFX:* The animal opens its eyes. It looks at its legs. It looks at the handle. It looks at the chick, and licks it from top to bottom. The chick writes on the list, in wobbly letters: GOOD.

**Grown**
> Redesign the young dragon in image 1. Keep it upright on two long bird's legs with claws, lean, with a beak-like snout, two horns swept back, tiny arms, two big feathered wings and a long tail, and change the rest as described. Proud and dangerous. The sixth day, and it is late, and it has too much power. A lean dragon whose body is being made while it leaps: feet still wet clay, legs baked terracotta with golden cracks, further up already alive, scales, fur, bark, coral, feathers. The wings are the great family tree: from the shoulders branches grow, and each feather is another first animal that is just breaking out with golden eyes, eagle, stag, shark, tiger, moth, roaring in a wave toward us. Horns of growing coral and bone. A hooked beak, sea-green breath boiling from it, everything it touches is getting up: stones with legs, the floor with a face. One clay fist has stretched into a mammoth. The tail is a double strand of golden light, twisted, with a scorpion's sting that has only just thought of it. The kiln in its chest, door burst open, golden and white, is the brightest point. Low three-quarter view, dynamic pose, whole body and both wings in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sea green and gold rim light, deep teal black background.

*Animation and VFX:* It hits the ground with a flat hand. It lifts it. A handprint. The handprint opens an eye. It opens all five fingers, gets up, shakes itself, and looks for its first breakfast.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same giant two-legged phoenix dragon with gigantic spread feathered wings, chest armour with a core, a great ring of rays behind its back and a long train of tail feathers, and change the rest as described. Huge and overwhelming. The first morning. There is nothing yet, only it. A gigantic dragon rises from an ocean of clay and light, as large as a continent and becoming one: mountains fold up on its thighs, rain is falling for the first time and does not know how. Its wings open over the empty blue world, and they are life itself, all of it: feathers of palms, ferns, coral, schools of fish, flocks, herds, whales sailing out between them, dinosaurs, butterflies, everything that ever was and will be, breaking out of the golden edge of its wings in one endless warm storm and running, flying, swimming down on to the new land. The ring behind its back is the potter's wheel of the world, golden, with twelve spokes, spinning, and on it, still wet, the moon. A face of clay, old, smiling, full of thumbprints, moss as a beard, corals and antlers as a crown. In the breast armour of baked earth stands the first kiln, wide open, and in it the first fire is burning, sea-green and gold, the brightest point. On the tip of its gigantic claw, held up to its eye, stands the very last figure, quite small, on two legs, made of wet clay and shivering; it is thinking about it for a long time. And breathes. Low camera looking up, three-quarter view, whole body, both wings and ring in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sea green and gold rim light, deep teal black background.

*Animation and VFX:* No sound yet, sound has not been made. It draws breath. The seas lean toward it. Then one long warm golden breath goes over everything, and everything takes it up, and roars, sings, barks, buzzes, blossoms, and runs at the enemy, all of it, at once, for the first time.


### 9.12 Supernova (Star Candy)
**It is so bright that it has to wear sunglasses against itself. They are the fourth pair today.**

**Colours:** white-hot #FFFBE8, plasma orange #FF7A1F, solar red #D9230F, shades black #0D0B10, heat-haze yellow #FFE14A.

**Everyday moves:** Idle: leans on nothing, arms folded; the nothing melts. Walk: in slow motion, with its own wind. Run: it never runs; the others are simply late. Eat: looks at it over the edge of its glasses; done; medium rare.

**Moment it gains the mutation (30 frames):** It gets brighter, too bright, everybody shields their eyes, it too (1-12), white, only an outline, whistling like a kettle (13-18), clack: two black sunglasses fall out of the sky on to its beak; the picture is there again; it is ten times hotter and it knows it (19-30).

**Its powers:** Flame Burst becomes one look. It pushes the glasses down a finger's width. There was a rock there. Supernova and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its tuft on top, the ring of rays round its middle and the nest it stands in, and change the rest as described. The shell is black star crust like cooled lava, bursting at every seam with blinding white-orange light in long hard beams, the brightest point the huge white crack in the middle, and on it, as if it was quite normal, sits an enormous pair of black sunglasses, already melting a little at the left corner. The ring of rays is twelve jets of solar plasma, straight as rulers. The tuft on top is a white flame, gelled back. The nest is a deckchair, burning, with a towel, also burning, and a lemonade with a tiny umbrella, boiling. Everything in the picture has a hard black shadow pointing away from it. Three tiny lizards in tiny sunglasses lie in front on tiny towels and are getting a tan; one has forgotten to turn over and is a biscuit. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white-hot orange rim light, dark ember red black background.

*Animation and VFX:* The glasses slip down. White. When you can see again, all three lizards are gone, there are only three light patches in the shape of lizards. Somebody puts the glasses back up. Hatch: the glasses crack, a very soft uh-oh, everything goes white, and the baby is wearing two halves, one per eye.

**Baby**
> Redesign the dragon chick in image 1. Keep its round body, big head with a short beak-like snout, two huge round eyes, two small wings like mittens, two bird's legs with feet too large and a tail with a light at the tip, and change the rest as described. Cute and funny. The chick is as hot as the inside of a star and just wants to be stroked. It is white-hot and round like a light bulb, fluff of little solar flares, and it wears sunglasses for grown-ups, hanging on it by one ear it does not have. It is walking along being cool, chest out, wings in pockets it does not have either, and behind it goes a trail of molten things: a lamp post bent like a flower, a puddle that used to be a bicycle, an ice cream van, only the bell is left. It stops in front of a tiny snowman, who is wearing sunglasses too, and holds out a wing for a high five. The snowman is thinking about it. The white-hot belly is the brightest point, and you can see its tiny skeleton through it, dancing. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white-hot orange rim light, dark ember red black background.

*Animation and VFX:* High five! A hiss. A carrot, two buttons, sunglasses, in a puddle. It looks at the puddle. It takes off its glasses, white, everything melts; it puts them on again quickly. Sniff. It sticks the carrot in its own face: now you are always with me.

**Grown**
> Redesign the young dragon in image 1. Keep it upright on two long bird's legs with claws, lean, with a beak-like snout, two horns swept back, tiny arms, two big feathered wings and a long tail, and change the rest as described. Proud and dangerous. Too cool to explode. For now. A lean dragon, its armour of black star crust cracked all over by the pressure, white light standing out of the cracks like blades. The wings are two frozen explosions: shock waves of plasma in layers, orange, red, white at the edge, pieces of crust flying apart in them and never arriving. It wears black mirrored wrap-around sunglasses with a small crack, and in the crack is the sun. The horns are swept back like two welding flames, a toothpick in the corner of its hooked beak, a match in fact, and it has never been lit, out of respect. Its tiny arms are folded. It walks toward us, the floor behind it is glass, the car behind it is just exploding, the building behind that too. Its tail draws a white line, a cut through the picture. The collapsing white core in its chest, sucking in its own flames, is the brightest point. Low three-quarter view, dynamic pose, whole body and both wings in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white-hot orange rim light, dark ember red black background.

*Animation and VFX:* It stops. It takes the glasses between two claws, very slowly. All the shadows get longer. The enemy says: wait. It says nothing. Click, it folds up the left side.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same giant two-legged phoenix dragon with gigantic spread feathered wings, chest armour with a core, a great ring of rays behind its back and a long train of tail feathers, and change the rest as described. Huge and overwhelming. The last pair of sunglasses in the universe, and it is taking them off. A giant star dying in the shape of a dragon, and it is doing it with style. The gigantic body of black star crust is falling inward, and from every crack beams of white-hot light stab out as far as the edge of the world. The wings are the supernova itself, already begun: colossal double shells of plasma, white, yellow, orange, deep red, with filaments, shock rings, whole burnt planets flying through them like leaves, filling the sky from one end to the other, feathers of pure explosion. The ring behind its back is the first shock wave, twelve jets cutting the darkness. A crown of white welding flames. And on the hooked, smiling, half-molten beak sits a pair of sunglasses as large as an eclipse, black, mirrored, and in the left lens we see ourselves, tiny, with a hand before our face, and in the right one everything that comes after. One gigantic claw is already lifting them by one side. Under the raised edge there is light, so white that the picture is burning through at that place, the brightest point. In the foreground three tiny lizards on towels put down their books, look at one another, nod, and turn over. Low camera looking up, three-quarter view, whole body, both wings and ring in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white-hot orange rim light, dark ember red black background.

*Animation and VFX:* It lifts the glasses. No sound. White, pure white, for one breath only. Black. On the black, an afterimage, a dragon, violet. Then the sound comes, and with it the wind, and at the very end, spinning, quite slowly, one pair of sunglasses, clack. It fits.


### 9.13 Eclipse (Moon Cheese)
**The sun and the moon are allowed to meet for seven minutes. For seven minutes they are one bird.**

**Colours:** sun gold #FFC93C, moon silver #DCE4F2, corona white #FFFDF0, black sun #07070F, dusk violet #4A3B7A.

**Everyday moves:** Idle: the left wing strokes the right one. Walk: one footprint gold, one silver. Run: day, night, day, night. Eat: each side offers the other the last bite; it falls down.

**Moment it gains the mutation (30 frames):** A silver line comes from the left, a golden one from the right, they circle it, shy (1-12), nearer, slower, the whole arena goes dark, stars at noon (13-18), they touch, one ring of white fire: and there is one dragon with two wings, one of them day and the other night, and it holds its own hand (19-30).

**Its powers:** Flame Burst becomes two birds, one of gold and one of silver, that fly round each other, tighter and tighter. When they meet, it is not wise to stand in between. Eclipse and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its tuft on top, the ring of rays round its middle and the nest it stands in, and change the rest as described. The shell is perfectly black, and where its edge is, burns a thin blazing ring of white, the brightest point, with one single diamond of light at the upper right, as in a real eclipse. The left half is covered in golden sun feathers, the right half in silver moon feathers, and in the middle they grip into each other like fingers. The ring of rays has six golden rays and six silver crescents, turning in opposite directions and meeting on time. The tuft on top is one flame, half gold, half silver, leaning on itself. The nest is dusk: half meadow at noon with a sunflower, half snow at midnight with an owl. The two are looking at each other over the border. The owl has brought something, a flower that opens only at night; the sunflower has kept a bit of afternoon for it. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong silver white with a thin gold edge rim light, blue-black background.

*Animation and VFX:* From inside two hearts, tock, tick, not together. Tock-tick. Closer. Tick. Together. Hatch: the diamond gets brighter, the black disc slides away, and there sits the baby, and is looking from one wing to the other, and cannot believe that it is allowed to keep both.

**Baby**
> Redesign the dragon chick in image 1. Keep its round body, big head with a short beak-like snout, two huge round eyes, two small wings like mittens, two bird's legs with feet too large and a tail with a light at the tip, and change the rest as described. Cute and funny. The chick is two, and there is only one chair. Left half golden fluff, warm, wide awake, with sun freckles, right half silver, with a moon on its cheek and a sleepy half-closed eye. The left foot wears a sandal, the right one a slipper. The left wing is waving at everybody, the right one is holding a small blanket. On its head sits half a crown and half a nightcap. The left side has just picked a flower for the right side, and the right side has gone quite pink in the face, on the left too, that cannot be helped, they share it. The tail divides into two tips, one golden, one silver, and they have twisted round each other and made a heart, by chance, and where they touch a white ring burns, the brightest point. A tiny owl and a tiny lark behind it hold up a clock: six minutes left. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong silver white with a thin gold edge rim light, blue-black background.

*Animation and VFX:* The right side falls asleep. The left side holds perfectly still, for it, on one leg, for hours, for a whole minute. It pulls up the blanket, for both.

**Grown**
> Redesign the young dragon in image 1. Keep it upright on two long bird's legs with claws, lean, with a beak-like snout, two horns swept back, tiny arms, two big feathered wings and a long tail, and change the rest as described. Proud and dangerous. Two swords, one hand. A slim black dragon, its body so dark that you see only its edge, a hair-thin line of white fire. The left wing is of golden blade feathers, daylight pouring off it like dust, the right wing of silver ones like crescent moons, and starlight dripping from it. It is dancing with itself: the wings are crossed like two fencers' blades, the head thrown back, one leg stretched out, a tango on the floor of a clock face. Half a mask in gold, half in silver, one eye like noon, one like midnight, both looking only at each other in the mirror of its own claw. One golden horn, one silver one, wound round each other at the tips. A rose of black glass in its beak. The light round it is falling in rings. The black disc in its chest, with the corona bursting out all round it, is the brightest point. Low three-quarter view, dynamic pose, whole body and both wings in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong silver white with a thin gold edge rim light, blue-black background.

*Animation and VFX:* The left one attacks. The right one says no. The right one attacks. The left one says: together. It gets dark, birds stop singing, and the ring closes.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same giant two-legged phoenix dragon with gigantic spread feathered wings, chest armour with a core, a great ring of rays behind its back and a long train of tail feathers, and change the rest as described. Huge and overwhelming. Seven minutes in a hundred years, and you are standing in them. In the sky above a silent, darkened sea hangs a gigantic black sun, and it is the body of a dragon. To the left its wing opens over half the world, golden, feathers like the light of a thousand summer afternoons, with wheat, swallows and sails; to the right the other wing, silver, over the other half, feathers like snow in moonlight, wolves, tides, sleeping cities. Below, on the water, a golden path and a silver path run toward each other. The ring behind its back is the corona, streamers of white fire reaching across the whole sky, with twelve points, and at the top the diamond. Two horns, one gold, one silver, crossed like joined hands, form the crown. The black face has two eyes, sun and moon, and they are turned inward, to each other, full of such tenderness that you want to look away. In the breast armour of black glass the two lights are lying in each other's arms, one single white star, the brightest point. On the beach, tiny, stand a lark and an owl with a clock, and the owl puts its wing over the dial. Low camera looking up, three-quarter view, whole body, both wings and ring in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong silver white with a thin gold edge rim light, blue-black background.

*Animation and VFX:* The clock strikes the seventh minute. The light at the edge begins to pull them apart. One golden claw, one silver claw, holding on. No, says the sun. No, says the moon. And they turn round, both, to whoever has disturbed them.


### 9.14 Nebula (Nebula Smoothie)
**It once puffed a perfect smoke ring. The smoke ring liked it so much that it puffed a dragon.**

**Colours:** smoke violet #8E5BD6, hot pink #FF6EC7, deep plum #2A0F3E, pearl smoke #F1E6FF, newborn star #FFF4D6.

**Everyday moves:** Idle: drifts apart; notices; collects itself. Walk: does not walk, is blown, but wherever it wants. Run: through the keyhole. Eat: the food disappears in it, and one can see it floating about for a while.

**Moment it gains the mutation (30 frames):** It puffs a smoke ring, a good one (1-12), the ring turns round, looks at it, breathes in (13-18), and sucks it up like a noodle; only the ring is left; it thinks; and puffs out a dragon of violet silk, with a small bow at the end (19-30).

**Its powers:** Flame Burst becomes three smoke rings, one through the other, and through all three a kiss. It is a poisonous little kiss of stars. Nebula Veil and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its tuft on top, the ring of rays round its middle and the nest it stands in, and change the rest as described. The shell is an old brass and purple oil lamp in the shape of an egg, chased all over with clouds and moons, a spout on one side, a handle on the other, rubbed shiny in one place. The ring of rays is twelve smoke rings, violet and pink, hanging round it like a necklace, and through each one flies a small star. The tuft on top is a slow curl of pearl-coloured smoke, looking at its nails. From the open lid boils thick shining cloud with newborn stars in it, the brightest point, and in the cloud two half-closed eyes with long lashes that have seen everything. The nest is a heap of silk cushions with tassels. A tiny camel is just rubbing its itchy bottom against the lamp and has no idea what it is about to have three of. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet and pink rim light, deep plum black background.

*Animation and VFX:* The smoke yawns: and what do you wish? The camel thinks. Hay, says the camel. Hatch: a sigh, the lamp breathes out for a long time, out and out, it cannot all have been in there, and right at the end, with a small plop, the baby. And hay. Everywhere.

**Baby**
> Redesign the dragon chick in image 1. Keep its round body, big head with a short beak-like snout, two huge round eyes, two small wings like mittens, two bird's legs with feet too large and a tail with a light at the tip, and change the rest as described. Cute and funny. The chick is made of candyfloss-coloured smoke and has not got the hang of edges. Its round body is violet cloud with little stars, its wings two puffs of pink, and half of its left foot has just drifted off to look at something; it is holding the string on which it has tied it. It is wearing a much too grand turban with a feather, and little silk slippers, one on each cloud. It is trying to blow a smoke ring, cheeks like balloons, eyes crossed, and it has worked, but it was its own head, which is now floating as a ring with a beak, very surprised, above its collar. Three earlier tries are hanging in the air: a square one, one with ears, and one which looks exactly like the camel. The newborn star in its middle, twinkling pinkly through it, is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet and pink rim light, deep plum black background.

*Animation and VFX:* The ring with the beak and the body look at each other. The body points up. The ring points down. A small wind comes by: both grab the string.

**Grown**
> Redesign the young dragon in image 1. Keep it upright on two long bird's legs with claws, lean, with a beak-like snout, two horns swept back, tiny arms, two big feathered wings and a long tail, and change the rest as described. Proud and dangerous. Try and hit it. A long-legged dragon of violet smoke and pink silk that flows, stretches, dissolves and comes together again in one single movement, like a dance with eight veils and no dancer. The wings are huge sweeping scarves of glowing cloud with newborn stars caught in them like sequins, trailing off across the picture, and every one of the ends has a claw. A narrow face of pearl smoke behind a veil, only the eyes are sharp, golden, painted, amused. The horns are two curls of incense. Jewellery holds it together: brass rings, chains, bells, floating where the body has just been. One leg is in front of us, the other one already behind the enemy. Smoke rings lie round the enemy's lost sword like bracelets. The tail pours out of a small brass lamp at its hip. The star cluster in its chest, turning slowly in pink cloud, is the brightest point. Low three-quarter view, dynamic pose, whole body and both wings in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet and pink rim light, deep plum black background.

*Animation and VFX:* The sword goes through it. It looks at the hole, touched. It closes it with one finger. It leans forward, takes the enemy's face in two hands of cloud, and puffs a tiny ring over their nose.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same giant two-legged phoenix dragon with gigantic spread feathered wings, chest armour with a core, a great ring of rays behind its back and a long train of tail feathers, and change the rest as described. Huge and overwhelming. Somebody has rubbed the lamp a third time, and it did not want to go back in. Out of a tiny brass lamp on a desert dune rises a dragon that fills the entire night: smoke turned to nebula, towers and curtains of violet, plum and hot pink cloud climbing up to the stars, thousands of newborn suns lighting up inside like lamps in tents. The wings are two gigantic silk sails of glowing gas, with palaces, caravans, minarets and sleeping tigers appearing in them and dissolving again, all the wishes it has ever granted. The ring behind its back is one single perfect smoke ring, large as the moon's orbit, pearl white, with twelve comets passing through it. A crown of incense curls, veils, golden bells as big as churches. The face, far up, beautiful, a little cruel, with half-closed golden eyes, is leaning on one cloud hand and looking down at us with great interest. Its breast armour is of chased brass, a filigree of moons, and through it shines the cluster of young stars that is its heart, the brightest point. On the dune, before the lamp, sits the tiny camel, chewing hay, and has still got two wishes left. Low camera looking up, three-quarter view, whole body, both wings and ring in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet and pink rim light, deep plum black background.

*Animation and VFX:* It bends down from the stars, the whole sky comes with it. Its voice is warm and is everywhere: and what do you wish? The camel looks at it. The camel looks at the enemy. The camel stops chewing.


### 9.15 Singularity (Black Hole Donut)
**It has bitten its own tail. It tasted good. It is now nearly at the shoulders.**

**Colours:** nothing #000000, disc orange #FF9A3C, disc white #FFF1D6, stretched blue #5B7BFF, sugar-glaze pink #FF8FC4.

**Everyday moves:** Idle: chews. Walk: rolls. Run: has already been here, comes past again, a bit earlier. Eat: finally something else; no, that was its foot.

**Moment it gains the mutation (30 frames):** Its tail tip hits it on the beak, snap, by reflex (1-12), mm, it thinks, another bite, it pulls, it goes round, and round, faster, a wheel of fire (13-18), there is a hole in the middle, and nothing in the hole, and the nothing looks back; the arena bends a little toward it (19-30).

**Its powers:** Flame Burst becomes a thrown ring. It comes back. Whatever was inside the ring does not. Event Horizon and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its tuft on top, the ring of rays round its middle and the nest it stands in, and change the rest as described. The egg is a perfect black ball without any surface, so black that it looks like a hole in the picture, and round it lies the ring of rays: twelve flames, orange, white, pulled long into one thin racing disc that bends up over the top as well. The tuft on top is a flame that is burning downward, into the egg. At the front the light is bent hardest into a bright narrow crescent, the brightest point, and it looks like a mouth that is just closing on something: on the egg itself; a clean round bite is missing at the bottom left, and the bite is on the inside. The nest has already been stretched into long threads, spiralling in, with one teaspoon. A tiny mouse holds on to the edge of the picture with both paws, tail stretched out long toward the egg, and in front of it the pink sprinkles of a donut are floating past in a row. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong thin orange-white rim light, pure deep black with faint stars background.

*Animation and VFX:* Crunch. The egg is smaller. Crunch. Smaller. It is a dot. It swallows, burp: and it is there again, large, and the mouse is on the other side of the picture. Hatch: it does not open. It eats itself up from outside, to the very end, and what is left over is the baby.

**Baby**
> Redesign the dragon chick in image 1. Keep its round body, big head with a short beak-like snout, two huge round eyes, two small wings like mittens, two bird's legs with feet too large and a tail with a light at the tip, and change the rest as described. Cute and funny. The chick has put its tail in its beak and it is the best thing that ever happened to it. It lies there curled up as a perfect ring, round, black, soft, sugar-glaze pink on top with coloured sprinkles, because it has fallen into the donut box, two blissful half-moon eyes, cheeks full. Orange-white light runs round it in a circle like icing that has caught fire. In the middle of the ring there is no floor any more, but a small deep black hole, and in it, pulled long like chewing gum: a sock, a clock, a spoon, one of its own feet. The two mitten wings are trying to reach the box for one more donut, and the donut is already leaning toward it, long, longer, a noodle. The thin blazing edge of the hole is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong thin orange-white rim light, pure deep black with faint stars background.

*Animation and VFX:* It wants to say something. For that it would have to let go. It thinks. Mmpf, it says. Its eyes follow itself round once. Its bottom comes past; it waves to it.

**Grown**
> Redesign the young dragon in image 1. Keep it upright on two long bird's legs with claws, lean, with a beak-like snout, two horns swept back, tiny arms, two big feathered wings and a long tail, and change the rest as described. Proud and dangerous. It has worked it out: if it eats fast enough, it gets there before you hit it. A lean dragon, blacker than black, only drawn by the light that bends round it, racing in a ring, beak in its own tail, so fast that it is in five places at once: claws, claws, wing, eye, claws, stretched long and thin by gravity like pulled toffee, blue in front, red behind. The wings have become two blazing discs of orange-white fire, feathers pulled into endless threads, crossing like a gyroscope. The horns point inward. Everything in the picture falls toward it: tiles, a street lamp bent like a flower, the horizon, the corner of the picture itself is folded over. In the centre of the ring there is nothing at all, round, calm. One eye of thin white light in it, and it is hungry. The edge where the light goes round and round and cannot get away is the brightest point. Low three-quarter view, dynamic pose, whole body and both wings in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong thin orange-white rim light, pure deep black with faint stars background.

*Animation and VFX:* It stops with a jerk. The enemy is standing opposite. The enemy is also standing behind themselves, a little earlier, and waving their arms. It opens its beak and lets go of its tail. That was the brake.

**Apex**
> Redesign the dragon in image 1 as the key art of a final boss pet. Keep it readable as the same giant two-legged phoenix dragon with gigantic spread feathered wings, chest armour with a core, a great ring of rays behind its back and a long train of tail feathers, and change the rest as described. Huge and overwhelming. This is how it ends, and how it begins, there is no difference, it is a ring. A gigantic dragon of absolute black hangs in space, bent round into a circle larger than a solar system, its beak closed round its own tail feathers, swallowing itself, for ever. Round it blazes the disc, its wings, unfolded and pulled apart by gravity: an ocean of orange and white fire in thin, racing, razor-sharp lines, bent up and over the whole black circle like a crown, with twelve long rays, and whole galaxies being pulled into it as threads of glittering blue and pink sugar. The great ring behind its back and its body have long been the same. Behind it all the stars are bent into arcs. The scales are only outlines of light. The eye is open, calm, old, a thin white crescent; it has seen us arrive and it has seen us leave. The inside of the ring is total nothing, and at its edge the last light runs round and round, blazing, the brightest point. In the middle of the nothing, impossibly small, untouched, there is one single golden spark, and it has wings. Next to our corner a tiny mouse in a tiny space suit is holding a donut out at arm's length. It has a very long arm. Low camera looking up, three-quarter view, whole body, both wings and ring in frame, one dragon only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong thin orange-white rim light, pure deep black with faint stars background.

*Animation and VFX:* It takes the last bite. Beak, eye, ring: gone. No light. No stars. No sound. Not even dark. Longer than you would like. Then, in the middle of nothing, somebody goes: peep. And everything it has ever eaten comes back, in the reverse order, at the enemy, starting with the donut.


## 10. Build notes
- **Order:** normal Egg, Baby, Grown, Apex first, then mutations. No image, no model: I need your picture of each one before I build it.
- **Model:** 3D shape from your `_Clean` image with the wings spread, cleaned in Blender to the triangle limits in section 2, painted texture plus a glow map for feather edges, core and ring. Mutation pieces count toward the limit.
- **Wings are the budget:** Apex about 45 percent of all triangles. Build 8 to 12 thick single feathers per wing (Baby: one mitten), solid and with their own thickness, not hundreds of thin cards. Inner feathers follow Wing1, outer ones Wing2.
- **Folding:** test the pose with closed wings early. With only two bones per wing the feathers have to slide over one another; give neighbours slightly different heights so that they do not cut through each other.
- **Fire on the feathers:** painted shape plus a glow map that moves. Real `Fire` or many particles only at the tail tip and the crest.
- **Sun ring:** ring and twelve rays are 2 separate meshes, or 13 if the rays fold in one by one. Behind the back, turned by script, no bone. It must not cut into the wings when they beat: leave half a stud of space.
- **Ash:** one small heap mesh of about 150 triangles with two eyes. One mesh for all mutations, only recoloured (leaves, paint, wax, clay, sprinkles).
- **Two on one:** Eclipse needs one texture split down the middle. Do not mirror the texture for this one.
- **Black mutations:** Voidtouched, Eclipse and Singularity need a bright edge on the texture or a `Highlight`, or the shape is lost on a dark arena.
- **Rig:** `Master_Biped` does not exist yet. It is built once and shared with 004 and 007. This is the first creature that tests its wing bones, so check them here before 019 and later ones.
- **Effect size:** Egg shows the core only, Baby one funny accident, Grown one floor or wing effect, Apex everything. Lower the particles on phones.
- **Bright light:** keep full-screen white under a quarter of a second and never flash quickly several times in a row, above all with Supernova; it can be dangerous for some players.
- **Timing:** about half a second of wind-up, brightest in the first quarter, quick fade. The largest flash belongs to evolution, gaining a mutation and the ultimate.
- **Not tested yet:** no image, model or animation has been made from this file. The ash heap, the landing pose and the folding sun rays are ideas that have to be built. Only the effects in section 11 are built.

## 11. Built VFX for every interaction
These effects exist: 117 for this creature, plus 60 for its 15 mutations. They are in `assets/vfx/creatures/CreatureVfx.rbxm`, and a picture of each is in [vfx/008_VFX.jpg](vfx/008_VFX.jpg) (mutations: [Mutations_VFX.jpg](../_SHARED/Mutations_VFX.jpg)).
17 are made for this creature alone; change them in `LineRecipes.luau`. Names with ^ are shared by Fire creatures and names with * by all creatures, in this creature's colours and shapes; change them in `Recipes.luau`. Shared foods and combos also play this creature's own twist on top. Then run `lune run BuildCreatureVfx`.
Not done yet: the game does not play them (a separate step), nobody has looked at them in Roblox Studio, and the pictures in `sprites/` need uploading, with their ids in `Sprites.luau`.

**Egg**

| Effect | What the player sees |
|---|---|
| EggAura | sun rays turn round the shell, embers float |
| EggWobble | the rays spin up and flick sparks |
| EggTouch * | a soft ring and a few flames answer the hand |
| EggHatch | the shell burns away to embers from top to bottom |

**Everyday**

| Effect | What the player sees |
|---|---|
| Idle | its tail burns like a candle |
| Walk * | its own print glows and fades under each step, flames jump up |
| Run | a road of fire behind it |
| Jump * | a ring stays where it left the ground |
| Land * | dust ring and a small bounce of flames |
| Happy | a smoke ring, then a loop of fire through it |
| Bored * | it blows out a few flames and watches them |
| EatBite * | flames chip off at each bite |

**Growing**

| Effect | What the player sees |
|---|---|
| GainXp * | a few flames fly into its chest |
| LevelUp * | its sign opens on the floor, flames lift it in a pillar of light |
| EvolveBaby | it flaps, falls, and puffs a smoke ring |
| EvolveGrown | a spiral of fire lifts it, it lands wings first |
| EvolveApex | it falls to ash. One second of nothing. Then it rises |
| ApexAura | a sun ring turns behind it, burning feathers fall |
| LearnPower * | flames fly into its head and light up |
| GainMutation * | it goes dark, then bursts out in its new colours |
| EmpoweredGlow * | a bright outline of light and slow gold sparks that stay on |
| FavouriteFood * | hearts burst out with its flames |
| RefuseFood * | a grey puff; the food bounces off |

**Player and base**

| Effect | What the player sees |
|---|---|
| Petted * | hearts float up |
| Placed * | its sign lights up on the floor under it |
| PickedUp * | a short trail of flames from the floor |
| GiveMoney * | coins jump out of it |
| Stolen * | a red alarm ring and sweat drops |
| Saved * | a shield flashes, then hearts |
| Sold * | it turns into light and coins |
| Fused * | light is drawn in, a pause, then a huge flash |

**Swallowing a food**

| Effect | What the player sees |
|---|---|
| FoodBreadCrumb * | golden crumbs hop round its head; its feathers light up from the tips |
| FoodTaco * | a glowing taco shell snaps shut round it and rings; its feathers light up from the tips |
| FoodBanana * | it skids, a yellow streak under its feet; its feathers light up from the tips |
| FoodNoodles * | a noodle whirl winds round it; its feathers light up from the tips |
| FoodIceCream * | brain freeze: ice snaps shut on its head and pops off; its feathers light up from the tips |
| FoodHotSauce * | it turns red and fire shoots from its mouth; its feathers light up from the tips |
| FoodSushi * | two clean cuts cross in the air; its feathers light up from the tips |
| FoodPizza * | melted cheese drips and sets into a golden plate; its feathers light up from the tips |
| FoodEnergySoda * | fizz, lightning, and it shakes into a blur; its feathers light up from the tips |
| FoodDragonFruit * | it burps a curl of pink fire; its feathers light up from the tips |
| FoodLuckyTaco * | four-leaf clovers spin round it; its feathers light up from the tips |
| FoodGoldenBurger * | a golden sunrise opens behind it; its feathers light up from the tips |
| FoodStarCandy * | all the light goes in, silence, and it explodes; its feathers light up from the tips |
| FoodMoonCheese * | night falls round it and a huge crescent rises; its feathers light up from the tips |
| FoodNebulaSmoothie * | pink and violet clouds pour out, stars light in them; its feathers light up from the tips |
| FoodBlackHoleDonut * | the hole swallows everything near it and spits it back; its feathers light up from the tips |

**Finding a combo**

| Effect | What the player sees |
|---|---|
| ComboMix * | the foods circle its head and are crushed together; a sun rises behind it |
| ComboStreetFeast * | a night market lights up, plates land in a ring; a sun rises behind it |
| ComboSweetSlip * | a frozen banana slide carries it round; a sun rises behind it |
| ComboSnackBox * | a box of light bursts open full of snacks; a sun rises behind it |
| ComboSpicyTaco * | a burning taco races round it; a sun rises behind it |
| ComboFireRoll * | it curls into a black and red wheel of fire; a sun rises behind it |
| ComboPartyNight * | coloured spots, notes and confetti on the beat; a sun rises behind it |
| ComboTropicalInferno * | a volcano with palms erupts under it; a sun rises behind it |
| ComboCosmicDiner * | a flying diner beams dinner down; a sun rises behind it |
| ComboStarfall * | shooting stars rain into a dark pool and leap out again; a sun rises behind it |
| ComboBigBang * | five lights fall together, white, then a new universe; a sun rises behind it |

**Own battle powers**

| Effect | What the player sees |
|---|---|
| PowerBasic | a wing slap that leaves fire in the air |
| PowerFirst ^ | Flame Burst: a rolling fireball blows up on the foe |
| PowerSecond ^ | Scorch: a long hot beam, then the ground burns under the foe |
| UltimateCharge | it climbs into the sun and becomes one |
| UltimateStrike | the sun itself comes down with wings |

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
| Enter | a burning comet spreads its wings at the last moment |
| Windup * | light gathers in its chest: the cue to dodge |
| Charging * | rising rings and sparks while it charges |
| DashIn * | speed lines and a ring behind it |
| DashAway * | a puff and a line of flames where it was |
| DodgeStep * | a quick side streak |
| PerfectDodge * | time seems to stop: a bright ring and a clear flash |
| Counter * | it turns the blow round and throws it back as flames |
| Hurt * | a hit star and flying bits |
| StrongHit * | a big gold hit star, cracks in the floor, flying flames |
| WeakHit * | a small dull puff |
| Blocked * | a shield plate lights where it was hit |
| Clash * | two lights push against each other, sparks everywhere |
| SwapOut * | it turns into light and shoots up |
| SwapIn * | light falls down and it stands in it |
| KnockedOut | a heap of ash with one warm spark in it |
| Win | a phoenix of light rises over it |
| Lose * | a small grey rain cloud |

**Status effects**

| Effect | What the player sees |
|---|---|
| StatusBurn * | flames sit on its back, smoke above |
| StatusStun * | flames circle its head |
| StatusShield | burning wings close round it |
| ShieldBreak * | the shield cracks and falls as flames |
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
