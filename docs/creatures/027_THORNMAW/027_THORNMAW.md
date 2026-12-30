# 027 Thornmaw: complete creature file

Epic, Poison. A snake that pretends to be a flower. It is very good at it. It owns one sock.
Egg: Venompod. Baby: Nettlet. Grown: Vinecoil. Apex: Thornmaw.
There is no reference picture of this one in the project folder; the looks here come from docs/DESIGN_BOOK.md. If you have a picture and it differs, the picture wins.

**Contents:** 1 Skeleton, 2 Stages, 3 Everyday animations, 4 Evolution, 5 Powers, 6 Food, combos and status effects, 7 How to make the images, 8 Normal look, 9 Its 10 mutations at all 4 stages, 10 Build notes, 11 Built VFX. The names of all its pictures, models and clips are in [RESOURCES.md](RESOURCES.md).

## 1. Skeleton
**Creature: `Master_Serpent`, the same locked 15 bones as 009 and 017. No new bones.** It has no wings, so the four wing bones open and close its petal hood.

```
RootBone                 whole body: height, leaps, bows
└ SpineBone              chest, poison core
  ├ NeckBone             the raised front part, the stem
  │ └ HeadBone           face, small top petals
  │   └ JawBone          the lower flower lip: bites, chews, grins
  ├ LeftWing1   └ LeftWing2        left half of the petal hood: base, tips
  ├ RightWing1  └ RightWing2       right half of the petal hood: base, tips
  └ Body1                the vine behind the chest, the wave starts here
    └ Body2
      └ Body3
        └ Body4
          └ Body5
            └ TailBone   tail tip, wears the sock
```

| Stage | Bones it really uses |
|---|---|
| Baby | Root, Spine, Neck, Head, Jaw, Body1 to Body5 (short pieces), Tail; its leaf frill is two small leaves on the wing bones |
| Grown | all 15; the frill is four long leaves |
| Apex | all 15; the wing bones carry the wide petal hood |

**I am a flower, its signature joke:** it stands in vases. It stands in flower beds, between the tulips, quite still, with a grin. It has been given to somebody's aunt twice. If anybody looks at it for too long, it says: "I am a flower." Everybody believes it.
**The sock:** it has no feet, and it owns one sock. Striped, violet and green, worn on the tip of its tail. It has never been washed. It is very proud of it. This is the Toxic Sock from its second power: it throws it, and it always goes and fetches it back.
**The bud, its signature cue:** before each attack the petal hood folds shut round its head, FLUP. For half a second there is only a tight, harmless flower bud on a stem. That is the player's cue to dodge: when the flower closes, it is not going to sleep.
**Applause:** when it opens again, its petals clap. It claps for itself and bows. It throws itself a bouquet.
**Egg: `Master_Egg`:** RootBone (roots, floor) and ShellBone (pod). The twisted seams are part of the shell.
**Attachments:** GroundAttachment, ChestAttachment (poison core and aura), MouthAttachment, LeftHandAttachment and RightHandAttachment on the tips of the petal hood. The egg has Ground and Chest only.
**Mutation parts never add bones.** Hats and face pieces follow HeadBone, collars NeckBone, chest pieces SpineBone, petals the wing bones, body pieces Body1 to Body5, the sock TailBone. Floating parts are separate small meshes moved by script.

## 2. Stages
| Stage | Model | Levels | Height | Shape | Character | Triangles |
|---|---|---|---|---|---|---|
| 1 Egg, Venompod | Egg | before hatching | 3 | a purple seed pod, twisted like a screw, short thorns, green light in the seams | bites the air from inside | under 1,500 |
| 2 Baby, Nettlet | Stage1 | 1-4 | 2 | small fat snake with a two-leaf frill and one tooth | dangerous; everybody says "aww" | under 4,500 |
| 3 Grown, Vinecoil | Stage2 | 5-8 | 3.5, length 7 | slim vine serpent, big thorns along the back, four long leaves behind the head | tense as a spring, very vain | under 4,500 |
| 4 Apex, Thornmaw | Stage3 | 9-10 | 6, length 13 | a thorny vine as thick as a tree, a petal hood as wide as a stage, a mouth like an open flower | the star of the show, and the show is about it | up to about 10,000 |

Heights are in studs and are my suggestion.
**Normal colours:** poison violet #A93CD6, petal pink #F0A8FF, venom lime #9BE22E, thorn plum #4A1660, leaf green #2F7D3B.
**Epic rule kept:** as with 006, 007, 025 and 026, one huge crest, here the petal hood, and it gets the budget of glow and movement. The body is a plain dark vine with clean thorns, so that the flower shows. The wild effects belong to the mutations.

## 3. Everyday animations (30 frames per second)
It moves like an actor: slow, slow, slow, and then very fast. A wave always runs from Body1 to the sock, two frames per bone.

| Clip | Frames | Bones that carry it | Baby | Grown | Apex | Effect |
|---|---|---|---|---|---|---|
| Idle | 60 loop | Neck sways, petals breathe | stands in a flowerpot, looks straight ahead: I am a flower | admires itself in a drop | the hood opens and closes slowly; it checks who is looking | a green drop falls from a fang |
| Walk | 30 loop | wave through Body1 to Body5 | wriggles, the pot comes along | glides, thorns ticking | sweeps past like somebody in a long dress; the sock last | its own print glows and fades, thorns jump up |
| Run | 20 loop | body flat, hood folded back | rolls downhill as a ring | shoots forward from coil to coil | the floor grows brambles, it slides along them | brambles race along beside it |
| Happy | 45 loop | both halves of the hood clap | claps with two leaves, hits its own nose | claps, bows | claps, bows, bows again, waits, bows | its flower hood claps |
| Eat | 50 | Jaw 1-38, bulge runs down Body1 to Body5 at 39-50 | the food is larger than it is; it manages | wraps the food up first, like a present | the flower closes; the flower chews; the flower knows nothing | the food's own effect at frame 39 |
| Egg idle | 40 loop | ShellBone breathes | | | | the pod breathes, thorns twitch |
| Egg wobble | 24 | ShellBone | | | | it bites the air from inside |
| Egg hatch | 30, `TriggerVFX` at 18 | ShellBone turns | | | | the pod twists open like a screw |

**Battle clips (24 frames each):** in each of them the hood folds shut at frame 1, FLUP, and stays a bud until frame 6.

| Clip | Motion | Marker |
|---|---|---|
| Ability_Free | bud 1-6, opens and bites once, very quickly 7-10, bud again: it was not me 11-24 | `TriggerVFX` at 7 |
| Ability_Melee | bud 1-6, the tail comes round with the sock 7-12, smack; sniffs the sock, content 13-24 | at 8 |
| Ability_Ranged | bud 1-6, leans back like a catapult 7-9, throws from the open flower 10-14, holds a petal in front of its nose 15-24 | at 10 |
| Ability_AoE | bud 1-6, rises up on its whole body 7, the hood bursts open once and throws pollen all round 8-16, bows 17-24 | at 8 |

## 4. Evolution
| Change | Animation | Effect |
|---|---|---|
| Egg to Baby (60 frames) | the pod turns, stops, turns the other way: which way does this open? 1-22; it turns very fast 23-29; swap at 30, it unscrews; two leaves pop up, a face, one tooth 31-44; it looks at the player, takes aim, flicks one tiny green drop: hiss 45-52; it hits its own tail; it waits for the applause 53-60 | it flicks one green drop: hiss |
| Baby to Grown (75) | it coils up, one ring on top of another 1-12; tighter, it creaks 13-22; tighter, it is shaking, its cheeks are round 23-29; swap at 30, BOING: it shoots straight up, long and thin, out of the picture 31-44; it is quiet; it comes back down, coil after coil, elegant, four leaves behind its head 45-62; it finds a sock; it puts it on 63-75 | it coils into a spring, tighter, tighter, tighter |
| Grown to Apex (90) | it lays its head down; it goes dark violet; round its head a bud grows, larger than it is itself 1-20; everything is quiet, like in a theatre 21-29; swap at 30, the first petal falls open, then the second, thump, thump 31-46; the hood blooms, wide as a stage; pollen explodes, gold and lime 47-64; it rises into its own spotlight 65-76; it bows; a bouquet comes flying; it threw it itself 77-90 | the hood blooms, wide as a stage, and pollen explodes |

A mutation keeps these moves and swaps in its own material, colours and gain effect.

## 5. Powers
| Power | Stats | Clip | What happens |
|---|---|---|---|
| Bonk (basic) | 30, no cooldown | Ability_Free | one quick bite; afterwards there is only a flower standing there, whistling |
| Stink Cloud (element 1) | 90, 7 s | Ability_Ranged | a fat bubbling cloud swallows the foe; one sees only his hand still, waving for a window (`Vortex_Rain`) |
| Toxic Sock (element 2, level 5) | 80 and burn, 13 s | Ability_Ranged | the sock splats into his face and keeps eating; then it comes hopping back to its tail by itself (`Orb_Comet`) |
| Food and combo powers | from the food | Free, Melee, Ranged or AoE | use its colours #A93CD6 and #9BE22E, or its mutation's |
| Ultimate move | clip only, no power uses it yet | Ability_Ultimate 36f | it lies down flat and is gone 1-6; a garden opens round the foe, beautiful, with a bench 7-16; he sits down, he smells at a flower 17-20; all the flowers turn round to him, they have the same grin 21-23; the big flower closes 24-29; it chews, thinks, spits him out: too much hair gel 30-32; bow 33-36 |

Strong against Mind and Light. Weak to Wind and Metal. A Rainstorm helps it, Golden Hour hurts it.

## 6. Food, combos and status effects
It is Epic, so it eats the ten Common and Rare foods. **Legendary food is locked for it (your decision, 2026-12-29)**, and with it Genesis, Supernova, Eclipse, Nebula, Singularity and the combos Cosmic Diner, Starfall and Big Bang.

**What it does with each food. The effect fires on the swallow, frame 39 of Eat.** The built effect is the shared food effect, and thorns pop out with delight. Snakes swallow things whole, so the last column also says what shape the bulge has on its way down.

| # | Food | Power | Eating animation | Swallow, body and bulge |
|---|---|---|---|---|
| 1 | Bread Crumb | Crumb Toss | opens its mouth as wide as a barn door, for one crumb | golden crumbs hop round its head; bulge: one can see it with a magnifying glass |
| 2 | Taco | Shell Up | bites from the side, politely, like at a photo session | a glowing taco shell snaps shut round it and rings; bulge: a half moon |
| 3 | Banana | Slip Kick | hello, says it; it takes the banana for a very short snake | skids across the floor in an S; bulge: a second bend, going the other way |
| 4 | Noodles | Slurp | does not know any more which end is noodle and which is itself | a noodle whirl winds round it and ties a bow; bulge: a knot |
| 5 | Ice Cream | Frost Jab | licks with a forked tongue: two flavours at once | frost runs down it ring by ring; bulge: a cone, point first, it walks very carefully |
| 6 | Hot Sauce | Pepper Burst | one drop; it says that it is poisonous itself, thank you; it goes red | fire shoots out, the petals smoke at the edges; bulge: glows, one can read by it |
| 7 | Sushi | Blade Roll | unrolls it, rolls it up again tidier | two clean cuts cross in the air; bulge: seven small ones, evenly spaced |
| 8 | Pizza | Cheese Wall | wears it as a collar first | cheese sets into a golden plate; bulge: flat, square, it is still in the box |
| 9 | Energy Soda | Sugar Rush | through a straw, very ladylike | hiccups from head to sock, one bone at a time; bulge: runs up and down |
| 10 | Dragon Fruit | Dragon Breath | thinks that it is a rival; stares at it; it blinks first | burps a pink fire flower; bulge: with small spikes |

Lucky Taco (from the pack, no power): for a whole day everybody claps wherever it goes. It bows so often that it gets dizzy.

**Combo unlock (45 frames): the foods circle its head 1-14, the hood folds shut round them, a very fat bud, at 15; it shakes, lime light at the seams, muffled drum roll 16-30; the petals tremble 31-33; the hood opens like a stage curtain and the effect comes out 34-45.**

| Combo | Foods | What it does | Effect |
|---|---|---|---|
| Street Feast | Taco, Noodles | is the table decoration; later the plates are empty | a night market lights up, plates land in a ring |
| Sweet Slip | Banana, Ice Cream | is itself the slide | a frozen banana slide carries it round |
| Snack Box | Bread Crumb, Taco, Banana | is in the box; it is a flower box now | a box of light bursts open full of snacks |
| Spicy Taco | Taco, Hot Sauce | bites into its own tail, by mistake, and becomes a tyre | a burning taco races round it |
| Fire Roll | Hot Sauce, Sushi | rolls itself up as well: one very large sushi with a grin | a black and red wheel of fire |
| Party Night | Pizza, Energy Soda | stands on the piano with a petal over one eye and sings | coloured spots, notes and confetti on the beat |
| Tropical Inferno | Banana, Dragon Fruit | is the necklace of flowers; somebody puts it on | a volcano with palms erupts under it |

**Status effects (animation of the body, then the effect):**

| Status | Body | Effect |
|---|---|---|
| Burn | fans itself with one petal, with the back of the other on its forehead, dying, for a very long time | flames on its back, smoke above |
| Stun | wobbles like a cobra to music that nobody else hears | thorns circle its head |
| Shield | curls up; the sock is on the outside | a cage of thorns in flower |
| Heal | stands in a vase and drinks from below | plus signs rise in a ring of light |
| Boost | all its thorns get longer by one finger, clack | arrows climb round it and its core burns |
| Cleanse | sheds its skin like a coat and hangs it up | a clean ring sweeps out and the flames go out |

## 7. How to make the images
Every prompt is complete: paste one, get one image. Save each picture in `images/` with the name in [RESOURCES.md](RESOURCES.md), for example `027_Stage3_Frozen.png`.
1. **Normal look first (section 8).** These prompts need no reference picture. Start with the Apex, choose the one you love, then attach it as image 1 for the Grown, Baby and Egg and add: "The same creature family as image 1."
2. Fix one thing per message, for example: "Make the petal hood twice as wide. Keep everything else identical."
3. **One body, one head.** Image tools like to give snakes three tails. If that happens, write: "One single continuous serpent body that can be followed from head to tail, at most two loops, no other vines. Keep everything else identical."
4. **A flower with a face, not a monster with a flower.** If it looks too nasty, write: "Give it a big proud grin and round, vain, theatrical eyes with long lashes. Keep everything else identical."
5. **Then the mutations (section 9).** Attach your finished normal picture of the same stage as image 1. This keeps it the same creature in all ten.
6. When you love one, paste this in the same chat to get the picture I build from. Its name ends in `_Clean`:

> Show exactly this creature again as a model sheet for a 3D artist: a single serpent, the front third raised upright and seen straight from the front, hood fully open and symmetrical, mouth closed, and the rest of the body lying behind it in one simple flat S-curve that does not cross itself, tail tip visible. Keep every shape, ornament, colour and surface pattern identical. Show only the solid creature with empty space around it: no other animals, no loose vines, nothing in its mouth, no detached pieces, drops, pollen, smoke, particles, beams or floor effects. Even neutral studio light, plain mid-grey background.

(For an egg, replace the pose words with "upright on a plain floor".) Then ask once more: "Show only the open hood without the body, seen from the front, plain mid-grey background." It is modelled as two halves.

## 8. Normal look

**Egg: Venompod**
> Design a creature egg for a video game, the egg of a poison flower serpent. An egg-shaped seed pod, dark violet, glossy, twisted like a screw from the bottom to the tip, short thick plum-coloured thorns along the ridges, and in the deep spiral seams glows venom lime, thick as honey, the brightest point. It is standing in a flower shop at night, in a bucket, in the middle of forty perfectly ordinary tulips, and has put on a price tag so as not to attract attention: 3 FOR 5. The tulips have all moved to the edge of the bucket. In front of it on the counter stands a watering can. She is small, made of tin, dented, a daisy painted on her. She has worked here for thirty years, and she knows every flower. She has bent down, she is looking at it through her handle like through a pair of glasses. SNAP, goes the pod. A piece of her spout is missing. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong lime and violet rim light, dark plum background.

*Animation and VFX:* I am a flower, says the pod. The watering can thinks about it for a long time. They have all been called something else at some point. Then you will be thirsty, she says, and gives it a drink. Nobody has ever fallen for it so kindly.

**Baby: Nettlet**
> Design a baby flower serpent for a video game. Cute and funny. A small, fat, violet snake with a pink tummy, a round head, enormous eyes, one single tooth, two lime-green leaves behind its head like the ears of a rabbit. It is standing bolt upright in a vase on a table with a lace cloth, stiff, staring straight ahead, it is holding its breath, its cheeks are puffed out. It is a flower. Round it sit three old ladies at tea and are admiring it, one has bent forward with her eyes closed and is just about to smell it, her nose is one finger away. On the tip of its tooth hangs a tiny drop, lime green, glowing, the brightest point. On the table a biscuit has a bite out of it. So has the sugar tongs. So has the hat of the lady on the left. The dented tin watering can stands beside the vase and gives us a sign: do not say anything. Eye-level three-quarter view, whole creature from the frill to the tail tip in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong lime and violet rim light, dark plum background.

*Animation and VFX:* What a scent, says the lady. She has gone a bit green. She smells once more. It is the first time that anyone has clapped for it. It bows. It falls out of the vase.

**Grown: Vinecoil**
> Design a young flower serpent for a video game. Clever and dangerous. A slim, long serpent like a thorny vine, dark violet, glossy, a row of thick plum-coloured thorns on its back like the teeth of a saw, four long lime-edged leaves stand behind its head like a collar, and it is just shooting out of a coil like a spring that has been let go, straight across a moonlit greenhouse, panes burst, flowerpots whirl, brambles race along beside it over the floor like a pack of dogs. Its mouth is open, two fangs, and between them a ball of lime-green poison is boiling, bubbling, throwing threads, the brightest point. On the very tip of its tail it is wearing a knitted sock, striped violet and green, with a hole in it, out of which a small stink cloud with a face is coming. The gardener has thrown away his shears and has put up his hands. All of the other flowers are clapping. The watering can hangs from one of its thorns, one eye shut. Low three-quarter view, dynamic pose, whole body with all its loops and the tail tip in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong lime and violet rim light, dark plum background.

*Animation and VFX:* FLUP. There is a bud there. Only a bud, on a stem, in the moonlight. The enemy looks round. Where has it gone? he asks the bud. The bud points with a leaf: that way. Thank you, says the enemy, and turns his back to it.

**Apex: Thornmaw**
> Design a great flower serpent for a video game, the key art of a final boss pet. Gigantic, mighty and overwhelming. Out of the stage of a ruined opera house, overgrown with brambles, rises a serpent as thick as an ancient tree, dark violet, thorns as large as ships' masts, and round its head a petal hood opens, as wide as the entire stage, layer on layer, violet outside, shining pink inside, lime-green veins in it like lightning. Its mouth is itself a flower, opened in three parts, a proud, magnificent grin, long lashes, and deep in its throat burns the core, venom lime, almost white, the brightest point, that is the spotlight that it brings with it. Golden pollen is raining down. Its body loops once round the boxes and out through the roof, and at the very end, up in front of the moon, is the tip of its tail with a little striped sock on it. In the stalls there are a thousand seats. All of them are empty. In the front row stands one small dented watering can. Low camera looking up, seen almost from the front, the whole open hood and the whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong lime and violet rim light, dark plum background.

*Animation and VFX:* It bows. It is quiet. It throws itself a bouquet, it catches it, it bows again. Everybody has always run away before the end. They never saw the last act, it is the best one, it is about somebody who only ever wanted to be put in a vase. In the front row something goes: clank. Clank, clank, clank. She has only got one handle. She is clapping it against her side, she has been to every single performance. It has got something in its eye. That is only the pollen.

## 9. Mutations
The creature gets the mutation from its first serving of the food, or from a lucky roll. It keeps the mutation and the power, and the mutation grows with it. Each one has a shared set of moves, colours and a gain moment, and then its own look and its own animation at every stage.

| # | Mutation | Food | Power from that food | Idea |
|---|---|---|---|---|
| 1 | Overgrown | Bread Crumb | Crumb Toss | A daisy chain. Loves me, loves me not. It is nine metres long and it is going to ask every single petal. |
| 2 | Gilded | Taco | Shell Up | The velvet rope at the door of the party. You are not on the list. It is so sorry. It is not sorry. |
| 3 | Toxic | Banana | Slip Kick | The wasabi. You thought that it was avocado. You took the whole spoon. |
| 4 | Ancient | Noodles | Slurp | The oldest game in the world. You were on ninety-eight. You only needed a two. You threw a one. |
| 5 | Frozen | Ice Cream | Frost Jab | The draught. Somebody has left a door open somewhere. It is not cold. It is only pulling a little. Just there. On the neck. |
| 6 | Mecha | Hot Sauce | Pepper Burst | The roller coaster. Please keep your arms and legs inside. It likes the bit where you say: that was a mistake. |
| 7 | Voidtouched | Sushi | Blade Roll | The wallpaper in the guest room. Flowers and vines. If you look at it for long enough, there is a face. Do not look for long enough. |
| 8 | Cosmic | Pizza | Cheese Wall | The night sky has got a zip. It has been stuck since the beginning. Somebody has caught a bit of galaxy in it. |
| 9 | Prismatic | Energy Soda | Sugar Rush | The rainbow spring. It walks down stairs all by itself. Nobody has ever thought about how it gets up again. |
| 10 | Celestial | Dragon Fruit | Dragon Breath | When the car brakes, an arm shoots out in front of you. You are forty now. It still does it. |

### 9.1 Overgrown (Bread Crumb)
**A daisy chain. Loves me, loves me not. It is nine metres long and it is going to ask every single petal.**

**Colours:** daisy white #FFFFFF, daisy yellow #FFD21F, stalk green #57B947, glow lime #CBFF3F, clover pink #F08BC0.

**Everyday moves:** Idle: pulls out a petal; loves me. Walk: hums; a petal at every step. Run: loves me not; loves me not; it has to be quick now. Eat: it asks the food too.

**Moment it gains the mutation (30 frames):** It has met somebody; it does not say whom (1-12); it picks a petal off itself: loves me; one more: loves me not; its thorns pop, pop, pop, each one is a daisy now, white, yellow, its body is plaited out of green stalks, one through the other (13-18); loves me; loves me not; the floor is white; it has only got one left; it looks at it; it does not pull it out; it puts a new flower next to it; let us start again (19-30).

**Its powers:** Stink Cloud becomes a storm of petals. Each of them asks. The enemy has to answer all of them before he gets out. Crumb Toss and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it an egg-shaped pod twisted like a screw with glowing spiral seams and short thick points on its shell, and change the rest as described. The shell is plaited out of thick green daisy stalks, twisted like a screw, and from every knot a daisy is looking, white with a yellow face, as large as a saucer, lime-green light is shining between the plaits, the brightest point. It is lying in a summer meadow next to a school bag and one sandal, somebody was sitting here just now, there is still a dent in the grass. In front of it on a blade of grass sits a petal. A single one, white, narrow, with a pink tip. She was the last one on her flower. She was pulled out, and it was: loves me not. After that the child got up and went. She would like to say something about that. She has counted: there were twenty-one. They had missed one out at the beginning. It is not her fault. She has been running after them, but she has only got the wind, and that is going the other way. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* What do I do? she says. The egg opens one daisy: tell me the name. Hatch: pop, pop, pop, daisies all the way up to the tip, the plait comes undone, and the baby is sitting there as a crown, on nobody's head, and says: we are going to find him. It falls over its own bow.

**Baby**
> Redesign the little snake in image 1. Keep it a small fat snake with a round head, one single tooth, big eyes and a frill of two leaf shapes behind its head, and change the rest as described. Cute and funny. The baby wants to know exactly. A chubby little snake of plaited daisy stalks, a daisy for each ear, a yellow nose, its one tooth is a white petal. It is sitting in the middle of a huge meadow, and it has plucked it. All of it. From here to the horizon there are only green stalks with yellow buttons still, bare, looking embarrassed, holding their leaves in front of them, and next to it is a mountain of white petals, as high as a house, a cow is standing on the summit. It is holding the last daisy of all in front of its face, its tongue is sticking out, it is squinting, it has got a slate: LOVES ME, 4,011,206. LOVES ME NOT, 4,011,206. The daisy is trembling. In front of the meadow fence stands a very small hedgehog girl with a bunch of clover behind her back, she has been standing there for two hours and has not dared to say anything. The petal is jumping up and down on its head and is pointing. The lime light in the last yellow button is the brightest point. Eye-level three-quarter view, whole creature from the frill to the tail tip in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* Loves me! it calls. Then it sees her. It goes red right down to its tail. It has got nothing to give her any more, everything is bare. It thinks. It puts the entire mountain in front of her feet, with the cow.

**Grown**
> Redesign the young serpent in image 1. Keep it one slim long serpent with a row of big points along its back, a frill of four long pointed shapes behind its head and a sock on the tip of its tail, and change the rest as described. Clever and dangerous. She loves me not, it said. The whole of the last page. Then it will just have to ask louder. A slim serpent of plaited daisies whirls through a grey city of concrete like a garland that has been set free, wherever it touches a wall, stalks shoot out and flowers burst open, white, yellow, clack, clack, clack, up skyscrapers, over bridges, round traffic lights. The points on its back are daisies as large as cartwheels, spinning, sharp as saws, they are throwing off their petals, white blades in a howling spiral, on every one there is a word, YES, NO, YES, NO, they are sticking to asphalt, lorries, clouds. Its sock is a sock of clover. A thousand people have come out onto the balconies, everybody has caught a petal, everybody is looking at somebody, some of them for the first time. In its open mouth the last flower is glowing, its heart is a sun, lime white, dazzling, the brightest point. The petal with the pink tip is riding between its eyes like a feather in a hat. Low three-quarter view, dynamic pose, whole body with all its loops and the tail tip in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* FLUP. A closed daisy, they do that at night. The enemy has got one too, he has secretly plucked it, behind his back. Not, he says quietly. He sniffs. A new one is standing in front of him. With twenty-one petals. It has counted them for him.

**Apex**
> Redesign the great flower serpent in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic serpent with one thick body, a huge round hood of wide petal shapes open round its head like a stage, a mouth like an opened blossom, a proud grin and a sock on the tip of its tail, and change the rest as described. Huge and overwhelming. Every summer somebody made a chain and put it on somebody. In the evening it was wilted. It has kept them all. A serpent of a million daisies lies in the grass, in the evening, as large as a range of hills, its body is plaited from every chain that there has ever been, very small, clumsy ones, with knots, long, careful ones, each has still got the warmth of a pair of hands on it. The hood round its head is a daisy as wide as a village, white petals as long as avenues, the evening makes their tips pink, some are missing. In the yellow, there where its face is, it is glowing lime and gold, soft, the brightest point. It has got no more questions. It has plucked itself down to the last twenty-one, for all of those who were too shy, and it has said each time: loves you. It cheated. Every time. On one of the great petals lies a tiny one, brown at the edge now, with a pink tip. She has been looking for a child with one sandal for sixty years. Low camera looking up, seen almost from the front, the whole open hood and the whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* You could have told the truth, says the petal. I do not know it, it says, I am only flowers. But they ran off so fast then. I would have liked to see their faces, she says. The grass rustles. An old man is coming across the meadow, very slowly, in one hand a stick, in the other the hand of an old woman, she has got her shoes in it. It was here, he says. I was sitting here, and it came out as not. The petal goes stiff. And then? asks the woman. Then I thought, he says: I will go and ask her in person, a flower does not know a thing like that. She laughs. He bends down, that takes a while, and makes a chain. The last flower has got one petal too few. The wind has turned round. The enemy is holding his hand out, with both of his eyes shut.


### 9.2 Gilded (Taco)
**The velvet rope at the door of the party. You are not on the list. It is so sorry. It is not sorry.**

**Colours:** rope gold #FFC83D, velvet red #8E1238, night navy #141A3C, spotlight cream #FFF3CF, stamp ruby #E8274B.

**Everyday moves:** Idle: looks us up and down; stops at the shoes. Walk: everybody else waits. Run: does not run; one is expected. Eat: only the little things on sticks; standing up.

**Moment it gains the mutation (30 frames):** Music behind a door, boom, boom (1-12); it stands in front of it; its body gets thick and soft, dark-red velvet, golden cord round it, heavy; clack, a golden hook on the tail, clack, a golden hook in the mouth, a golden post on the left, on the right (13-18); sunglasses; there are four thousand people standing there suddenly; name? it says to us; it looks at a list; it is a very long list; it looks at us; it opens the hook, just this once (19-30).

**Its powers:** Stink Cloud becomes the red carpet, whoosh, straight under the enemy's feet, and pulled away again at once. That was for somebody else. Shell Up and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it an egg-shaped pod twisted like a screw with glowing spiral seams and short thick points on its shell, and change the rest as described. The shell is of dark-red velvet, thick, padded, twisted like a screw, and in the seams lie golden cords, heavy tassels, round golden studs for thorns, a small golden hook sticks out of the tip, and from the topmost seam warm golden light is falling, boom, boom, in time with a bass, the brightest point. It is standing between two golden posts on a red carpet in front of a black door, at night, in the rain, and there is a queue that goes round the entire block, long coats, top hats, a camel. Right at the front, where she has already been standing since yesterday, is a shoelace. A brown one, frayed at the bottom, a knot in the middle where she tore once. Her shoe is in there. The left one. He was let in, he was shiny, they said to her: you stay outside. She only wants to bring him his other end. She has rolled herself up a bit so as to look like something expensive. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet red background.

*Animation and VFX:* Name? asks the egg. Lace, says the shoelace. It looks through the list. It takes its time over it. You are not on here. She nods, she had thought so. Hatch: the cords spring open, clack, golden light, boom, boom, and the baby in sunglasses that are much too large looks at her, takes a pen in its mouth, and writes something at the very bottom.

**Baby**
> Redesign the little snake in image 1. Keep it a small fat snake with a round head, one single tooth, big eyes and a frill of two leaf shapes behind its head, and change the rest as described. Cute and funny. The baby is on the door for the first time. It is taking it very seriously. A chubby little snake of dark-red velvet, a golden tassel on its tail, two golden cords for ears, enormous sunglasses, an earpiece. It has stretched itself between two chairs in front of the bathroom door, in a perfectly normal flat, early in the morning, and in front of it is the whole family in dressing gowns, towels over their arms, the father has got foam in his beard already, the grandfather is hopping from one leg to the other. It is holding a list, it is holding it upside down. It is shaking its head very slowly. Behind it out of the bathroom comes golden light, music, a rubber duck in a top hat is dancing on the edge of the bath, the brightest point is the glitter ball above the washbasin. The cat has got a stamp on her paw. She walks past the queue without looking at anybody. The shoelace is wearing a small bow tie, she is made of it, and is saying into a teaspoon: we are full. Eye-level three-quarter view, whole creature from the frill to the tail tip in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet red background.

*Animation and VFX:* But I live here, says the father. That is what they all say, says the baby. The grandfather slips it a biscuit. It looks to the left. It looks to the right. The hook goes: clack.

**Grown**
> Redesign the young serpent in image 1. Keep it one slim long serpent with a row of big points along its back, a frill of four long pointed shapes behind its head and a sock on the tip of its tail, and change the rest as described. Clever and dangerous. The most famous one in the world has arrived. He is not on the list. Now there is going to be trouble. A slim serpent of dark-red velvet with a golden cord wound round it shoots across a gala in front of a palace, golden posts with heavy bases whirl along at its sides like hammers, bang, bang, bang, they land in a row, and wherever they stand, velvet ropes snap shut between them, a labyrinth of NO, stretch limousines run into it and fold up, bodyguards in suits hang over the ropes like washing, a helicopter is turned away at the front window. A red carpet unrolls out of its mouth like a tongue, a hundred metres long, rolling over everybody, flashbulbs burst on both sides, and at the end of the carpet stands a gigantic golden hook, open, glowing white gold, dazzling, the brightest point. Its sock is silk. Behind the ropes the whole queue is cheering, the camel as well, for the first time somebody else is not getting in. The shoelace is cracking like a whip. Low three-quarter view, dynamic pose, whole body with all its loops and the tail tip in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet red background.

*Animation and VFX:* FLUP. A closed curtain, with tassels. The enemy is wearing sunglasses. Do you know who I am? he asks. It bends down. It looks at him for a long time, from very close. No, it says kindly. Do you?

**Apex**
> Redesign the great flower serpent in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic serpent with one thick body, a huge round hood of wide petal shapes open round its head like a stage, a mouth like an opened blossom, a proud grin and a sock on the tip of its tail, and change the rest as described. Huge and overwhelming. It has let everybody in who shone. It has never seen what it is like in there. Somebody has got to be on the door. A serpent of velvet and gold, as large as a boulevard, lies in front of a palace of light, from one end of the night to the other, dark ruby red, worn at the bends, there where all the hands were, golden cords, stamps, confetti from ten thousand parties trodden into it. Its hood is a stage curtain of velvet, opened wide, layer on layer, golden fringes as long as rain. The queue is gone, everybody is in, one hears laughing, glasses, a waltz, and out of the crack in the door behind it falls one single strip of light, across its shoulder, white gold, the brightest point, it has shifted a bit so that it lies on its cheek. Before its great face stands a shoelace. She has only got threads left at her ends. She has been waiting out here since the very first night. She never pushed in. She only ever asked whether somebody had seen a left shoe, brown. Low camera looking up, seen almost from the front, the whole open hood and the whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet red background.

*Animation and VFX:* What do they do in there? asks the shoelace. I believe, it says, that they stand about and look to see who else is there. She nods. Out here it is nice as well, she says, one can see the moon. It looks up. Nobody has ever told it that. It has been looking at shoes for forty years. Then the door opens, somebody is coming out, all alone, tired, he has got no shine left, his tongue is hanging out. A left one. Brown. I have been looking for you in there the whole time, he says. She cannot say anything. She goes in at the bottom left, across, up, it takes her a long while, a bow. It has taken the hook out. It has laid the rope down on the pavement in a circle, round the three of them and the camel. Here, it says, is the party now. The enemy is standing outside. He is on the list, it says, at the top, in pencil.


### 9.3 Toxic (Banana)
**The wasabi. You thought that it was avocado. You took the whole spoon.**

**Colours:** wasabi lime #B6F23A, sinus violet #9440D8, porcelain #F3F7EC, ginger pink #FFA9B8, soy black #1A1013.

**Everyday moves:** Idle: sits at the edge of the plate; smiles. Walk: a dab; a dab; a dab. Run: it goes up through the nose. Eat: is not eaten; is regretted.

**Moment it gains the mutation (30 frames):** It is feeling rather mild today (1-12); it is getting greener; a bit creamy; round; it looks delicious; like avocado; somebody comes with a spoon, a big one; wait, it says; mouth shut; it is quiet; one; two (13-18); his eyes get large; violet lightning goes up his nose, out of his ears, his hat rises on a jet of steam; it sits there on a small porcelain dish, lime green, ribbed by a fork, with a pink frill of ginger: I did say wait (19-30).

**Its powers:** Stink Cloud becomes one single dab, on the tip of the nose. The enemy can smell again. Everything. Back to the year 1994. Slip Kick and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it an egg-shaped pod twisted like a screw with glowing spiral seams and short thick points on its shell, and change the rest as described. The shell is of lime-green paste, twisted into a spiral like cream out of a piping bag, glossy, with fine grooves like from a fork, small peaks for thorns, and in the seams a violet light is trembling, burning, the brightest point, the air above it is shimmering. It is sitting on a white porcelain dish in a small restaurant with paper lamps, a wooden counter, and looks like something that melts on the tongue. The lucky charm beside it has fallen over. The flowers have wilted on that side. In front of it lies a grain of rice. He is small, white, plump, a bit sticky, he is the last one from the bowl. He is afraid of everything: chopsticks, sauce, the big white tooth. He has heard them all laughing, one of them said: that is avocado, and took the whole spoon. He has seen what happened to the man then. He is still sitting over there under the table, and is telling the lamp that he loves it. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* Are you dangerous? asks the grain of rice. Only for four seconds, says the egg. After that everything is very clear. Hatch: it does not crack, it puffs, pfff, a violet flash goes through the whole restaurant, all the noses are free, and the baby sits there, licks its own cheek, and has got to hold on to the table.

**Baby**
> Redesign the little snake in image 1. Keep it a small fat snake with a round head, one single tooth, big eyes and a frill of two leaf shapes behind its head, and change the rest as described. Cute and funny. The baby has been invited to a tasting, and it is the green thing in the middle. A chubby little snake of wasabi paste, lime green, a bit squashed where it has been leaning against something, two slices of pink ginger as ears, a tooth. It is sitting on a rotating table between little bowls, smiling, waving, and there is a sign on a toothpick: TRY ME. Round the table sit seven firefighters, brawny, with moustaches, they never cry. Six of them have already tried it: one is lying on his back and is breathing out rainbows, two are holding each other, a violet flame of steam is coming out of the ears of the fourth, the fifth is phoning his mother, the sixth has drunk the vase with the flowers. The seventh has got his piece in front of his mouth, his mouth is open, he is looking at the others, he cannot go back now. The violet spark on his chopsticks is the brightest point. The rice grain is wearing a tiny helmet and is lying flat. Eye-level three-quarter view, whole creature from the frill to the tail tip in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* He puts it in. He chews. One. Two. Hm, he says. Three. He gets up, he goes to the sea, he puts his head in. It is steaming up to the horizon. When he comes back, he is quite calm. He would like some more, please, for his boss.

**Grown**
> Redesign the young serpent in image 1. Keep it one slim long serpent with a row of big points along its back, a frill of four long pointed shapes behind its head and a sock on the tip of its tail, and change the rest as described. Clever and dangerous. There was a big general who said: that is not hot. A slim serpent of glowing green paste shoots up a gigantic nose of stone, a statue of him, as high as a mountain, in at the left, out at the right, behind it everything bursts, violet lightning, steam jets, medals fly through the air like birds. It is squirting out of the clouds in spirals, it dabs hills with little peaks on them, wherever it lands, the ground breaks into a sweat, trees fan themselves, a river stands up on its hind legs, soldiers have thrown away their helmets, their tongues are hanging out, and all the noses in the country are free: for the first time they can smell the sea, bread, each other. The points on its back are forks. Its sock steams. Out of its open throat breaks the thing itself, no fire, no smoke, only pure hotness, a violet line, white in the middle, hair-thin, dazzling, one hears it, the brightest point. The grain of rice is riding on it with a paper umbrella and shouts wheee the whole time. Low three-quarter view, dynamic pose, whole body with all its loops and the tail tip in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* FLUP. A small green rosette, quite charming. The enemy has brought bread. I am prepared, he says. He takes a dab. He smiles. He is still smiling. One. Two. The bread is toast.

**Apex**
> Redesign the great flower serpent in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic serpent with one thick body, a huge round hood of wide petal shapes open round its head like a stage, a mouth like an opened blossom, a proud grin and a sock on the tip of its tail, and change the rest as described. Huge and overwhelming. They all cried because of it. Then they always said: phew, that was good. Nobody ever stayed to ask how it was doing. A serpent of green, as large as a volcanic island, lies in the sea at night, lime, dark in the furrows, steam rises from its flanks, violet, it has got so hot over the years that nothing grows for miles. The hood round its head is a fan of pink ginger, thin as paper, as wide as sails, light is coming through. Its grin is polite. All round it, at a safe distance, boats lie at anchor, with people in them who could not cry at home. They come at night, one after another, with a spoon. They say that it is because of the hotness. It knows that it is not because of that. It gives each of them exactly as much as he needs. In its throat, very deep down, burns a small thing, violet white, sharp as a star, the brightest point. On its lip sits a grain of rice. He has gone hard and see-through with age. He is no longer frightened of anything. That happened next to it. Low camera looking up, seen almost from the front, the whole open hood and the whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* Have you ever cried yourself? asks the grain of rice. It thinks. It cannot, it says, it is the hot thing. Somebody has to be. He nods. He looks at the small burning star there at the back for quite a long time. Then he says: open wide. No, it says. He has already jumped. One is only a grain of rice, but one is mild, that is the entire job: one takes a little bit of it away. It is dark in there and hot, and he stands next to it and leans against it. Is that better? he calls. It is quiet. Something is rolling down its cheek, as large as a lake, lime green, hissing, and another one. Oh, it says. Phew. The boats rock. Someone in the very last one gets up and holds out a handkerchief to it, with a rowing boat on it. The enemy has only got something in his eye. In both. Since Sunday.


### 9.4 Ancient (Noodles)
**The oldest game in the world. You were on ninety-eight. You only needed a two. You threw a one.**

**Colours:** board clay #B8693C, square ivory #F2E3BF, ladder brown #6E4526, dice aqua #45F2DD, snake indigo #2E3A78.

**Everyday moves:** Idle: lies across four rows; waits. Walk: one square; two; it counts along with its tail. Run: only downward. Eat: whoever lands on it; at the top; he comes out at the bottom.

**Moment it gains the mutation (30 frames):** It lies down for a nap (1-12); under it lines are running through the dust, squares, a hundred of them, ivory, clay, numbers, small pictures; ladders lean against it; its skin becomes paint, indigo, cracked, gold round the scales, two thousand years old; its head lies on ninety-nine, its tail on four (13-18); somewhere a die is rolling, clack, clack, clack; something little is coming up there, blue, full of hope; three more; two more; it opens its mouth: good evening (19-30).

**Its powers:** Stink Cloud becomes the throw of the dice. The enemy goes forward six squares. He is pleased. He is standing on its nose. Slurp and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it an egg-shaped pod twisted like a screw with glowing spiral seams and short thick points on its shell, and change the rest as described. The shell is carved from clay-coloured stone, wound in a spiral, and in the spiral runs a path of small squares, ivory and clay, with numbers in a script that nobody can read, small ladders lead across the seams from one turn to the next, stone pips for thorns, and at the very top the last square is glowing, one hundred, aqua, the brightest point. It is lying in a dug-out room under a desert, dust, a lamp, jars, a table with two chairs, they had to get up in the middle of the game, one sees that: a cup is still there, two thousand years ago. In front of the shell on the first square stands a playing piece. A little wooden peg, blue, with a round head, chipped. He has been standing on square one ever since. The others are already gone. He has not once been thrown. He has looked at the way up so often that he knows it by heart. He is so ready. He would only need a number. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* What have you got to throw? asks the egg. A six, says the peg. The egg rolls over, all by itself, once round its own axis, clack, and stops. It is not a die. It counts. Hatch: the spiral jumps from square to square, one, two, three, aqua, up to a hundred, at the top the baby pops out, sees the little ladder, sees the peg, and lets its tail down to him: hop on. It means well. It is a snake.

**Baby**
> Redesign the little snake in image 1. Keep it a small fat snake with a round head, one single tooth, big eyes and a frill of two leaf shapes behind its head, and change the rest as described. Cute and funny. The baby wants to help everybody up to the top. A chubby little snake painted in indigo with golden rings, chipped like an old toy, two tiny ladders as ears, a die as a rattle on its tail. It is lying on a gigantic board, stretched out as long as it can, its head on square thirty and its tail on three, and is holding out its mouth, invitingly, for it believes that it is a ladder. It has tied rungs on to itself, out of spoons. In front of it is a queue of wooden pieces, red, green, yellow, they have been so relieved: a ladder! And at the back, down at three, there they all are coming out again, plop, plop, upside down, hats askew, they are looking at the number, they are walking round to the front again, with a bit less enthusiasm each time. The red one is there for the ninth time. It is beaming at him: you again! The small blue peg is standing next to it and is holding a sign with an arrow, he is turning it round secretly. The aqua light of the die on its tail is the brightest point. Eye-level three-quarter view, whole creature from the frill to the tail tip in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* It has noticed that they always get out at the bottom. It thinks for a long time. Then it turns round. Head at the bottom, tail at the top. Please, it says. They look at it. They go in at three. At thirty there is: plop. Nobody had ever tried that.

**Grown**
> Redesign the young serpent in image 1. Keep it one slim long serpent with a row of big points along its back, a frill of four long pointed shapes behind its head and a sock on the tip of its tail, and change the rest as described. Clever and dangerous. Ninety-seven. Ninety-eight. One can already see the finish. That is exactly where it lives. A slim serpent of indigo and gold breaks out of a board as large as a country, squares tilt up like tectonic plates, numbers of stone roll down to the valley, its body winds through eight rows, and along it, on its smooth back between the points, whole armies are sliding down, with banners, elephants, a king, he was already on ninety-nine, he had already written his speech. Ladders as high as towers break and whirl round it like matches. Behind it come the dice, as large as houses, ivory, thundering, sparks at every corner, they are rolling through a city, SIX, SIX, SIX, wherever they stop, the ground opens up. Its four neck shapes are ladders, its sock has got numbers. In its wide-open mouth it is not dark: one sees the hundredth square in there, golden, so close, with an aqua light, white, dazzling, the brightest point. The small blue peg is running up its spine, against the stream. Low three-quarter view, dynamic pose, whole body with all its loops and the tail tip in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* FLUP. The board has folded shut. The enemy only needs a one. He has blown on the die, he has kissed it. Three. He walks one, two, three. That would have been two too far, it says, one has got to hit it exactly. It is standing in the rules. It ate the rules.

**Apex**
> Redesign the great flower serpent in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic serpent with one thick body, a huge round hood of wide petal shapes open round its head like a stage, a mouth like an opened blossom, a proud grin and a sock on the tip of its tail, and change the rest as described. Huge and overwhelming. It is square ninety-nine. Everybody has cursed it. But nobody has ever told their grandchildren about the ladders. A serpent, as old as the first game, lies over a board that is as wide as a plain, clay, ivory, the paint has gone from its flanks there where they slid down, two thousand years long, kings, children, sailors on a long night, a sick boy who never wanted to stop. Its hood is a fan of wooden boards, each from a different time, scratched, painted, one is only cardboard. Its great head rests on ninety-nine. Behind it is the last square, one hundred, with a small aqua light on it, soft, the brightest point, nobody has been there for ages: they always play a little less, they always get up, they always mean to come back. Dust. On the plain it is evening. In front of its nose stands a peg. Blue, chipped. He made it. He has needed two thousand years. Nobody threw for him, he walked at night, when nobody was looking. He is standing on ninety-eight. Low camera looking up, seen almost from the front, the whole open hood and the whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* One more square and then I am on you, says the peg. Yes, it says. Then I will be on four. Yes. He looks at the light. He could wait for a two. He sits down. What is there, on one hundred? he asks. Nothing, it says. I have been lying next to it for two thousand years. It is a square. It says END. They looked happy, for a moment. Then they said: again! The peg looks down, across the whole board, the ladders, the places where he stood in the rain. Four was nice, he says, there was a view. He gets up. He takes a run-up. He goes one square. It is laughing, one hears it as far as the hills, it is the longest slide in the world, and he is holding both his arms up. Plop. Again! he calls. Far up there the lamp is still on. A child has found a dusty box. The enemy is red.


### 9.5 Frozen (Ice Cream)
**The draught. Somebody has left a door open somewhere. It is not cold. It is only pulling a little. Just there. On the neck.**

**Colours:** draught blue #9FDDFB, frost white #F9FDFF, curtain grey #8FA3BF, cyan breath #5FF0FF, wool ochre #D99A3A.

**Everyday moves:** Idle: a curtain moves. Walk: under the door; through the keyhole; whistling. Run: BANG, that was the door. Eat: blows on the soup; now it is cold; you are welcome.

**Moment it gains the mutation (30 frames):** Somebody shivers (1-12); is there a window open? No; its body gets long, thin, pale blue, one can see through to its stripes, frost feathers grow on it, its petals are curtains, billowing; it goes round our ankles once; hoo (13-18); a door shuts by itself; a paper falls off the table; it whistles a tune through the keyhole; somebody puts on a cardigan; somebody says: SHUT THE DOOR; it says: I am trying! It shuts it; it is on the inside (19-30).

**Its powers:** Stink Cloud becomes one icy breath, right down the back of the collar. The enemy has got a stiff neck. For three weeks he can only fight to the left. Frost Jab and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it an egg-shaped pod twisted like a screw with glowing spiral seams and short thick points on its shell, and change the rest as described. The shell is of frosted glass, pale blue, blown very thin, twisted like a screw, frost flowers for thorns, and out of the seams a cold wind is coming, one sees it as fine white lines, and it is glowing cyan in there, the brightest point, whoo, a very small note. It is lying in the hall of an old house in January, in front of the front door, right on the threshold, on both sides of the crack at once, half inside, half outside. In front of it lies a draught stopper. That is a long sausage of cloth, ochre-coloured, filled with sand, a dachshund with button eyes, one is hanging by a thread, somebody's grandmother sewed him. He lies along the bottom of the door, and he lets nothing through. That is what he is there for. It is a serious job. He has been doing it for thirty winters, his back is always cold, his tummy is always warm. He has put one paw on the egg. Halt. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* I only want to come in, whistles the egg, it is cold out here. You are the cold, says the dachshund. It is quiet for a moment. I know, it says. He has got a duty. He has also got only a very old heart of sand. Hatch: tinkling, the glass flies up as snow, and something slips through under him, tiny and long, and gets warm on his tummy side for the first time. He has not noticed anything, he says.

**Baby**
> Redesign the little snake in image 1. Keep it a small fat snake with a round head, one single tooth, big eyes and a frill of two leaf shapes behind its head, and change the rest as described. Cute and funny. The baby is trying to be no bother. A chubby little snake of pale-blue breath and frost, two scraps of curtain as ears, a drop on its nose, frozen. It has rolled itself up on an armchair in a warm living room, quite small, quite quiet, it is holding its breath. In front of it the family is sitting round the table in the lamplight, and all of them are wearing coats, bobble hats, mittens, the soup has got a layer of ice, the grandfather a beard of icicles, the budgie has got a scarf on, the flames in the fireplace are bent over completely, toward it, and are trying to get up the chimney. They are all looking at the window: it must be the window. The father is just sticking the ninth layer of tape on it. It feels so sorry. It is smiling as warmly as it can. When it smiles, one more pane freezes. The ochre-coloured dachshund has lain down round it, in a circle, like a wall. The cyan puff from its nose is the brightest point. Eye-level three-quarter view, whole creature from the frill to the tail tip in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Is it better now? asks the father. Yes, says everybody, with chattering teeth. It goes to the window. It breathes on it, very carefully, a flower. Then a wood. Then a deer. They all come closer. They have forgotten to be cold.

**Grown**
> Redesign the young serpent in image 1. Keep it one slim long serpent with a row of big points along its back, a frill of four long pointed shapes behind its head and a sock on the tip of its tail, and change the rest as described. Clever and dangerous. They have locked it out, everywhere, triple glazing. But somewhere there is always a crack. A slim serpent of icy wind rushes through a skyscraper of glass, through the keyhole of the ground floor and out of the roof, and between the two there are ninety floors and four thousand doors, BANG, BANG, BANG, BANG, all of them at the same time, paper is standing in the corridors like a blizzard, contracts, ties, a managing director has frozen to his chair, with a pen in his hand, a frost flower as large as a car is growing on every pane. Its body is of white lines and glassy ribs, points of ice, its frill four torn curtains, cracking like sails, its sock hangs frozen stiff. The whistling is so high that glasses are bursting and street lamps go out one after another in the whole city. In front of its open mouth the breath is piling up, a lance of cold, cyan white, dazzling, the brightest point, it is only as wide as a crack under a door. The cloth dachshund is galloping along behind: HALT! Low three-quarter view, dynamic pose, whole body with all its loops and the tail tip in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* FLUP. A curtain, closed. It is not even moving. The enemy stands there in his armour, everything is sealed, he has put rubber round it. He is laughing. There is one hole. That is where one looks out. Whoo, says somebody, quite softly, inside.

**Apex**
> Redesign the great flower serpent in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic serpent with one thick body, a huge round hood of wide petal shapes open round its head like a stage, a mouth like an opened blossom, a proud grin and a sock on the tip of its tail, and change the rest as described. Huge and overwhelming. It has been in every house. Nobody has ever said: come in. Only ever: where is that coming from? A serpent of wind and frost, as long as the winter, lies round a village by night, round every chimney, along each lane, blue white, see-through, stars shine through its ribs, its hood is a hundred curtains, lace, linen, velvet, from a hundred windows at which it stood, they billow slowly round its large thin face. In all of the houses there is light, yellow, behind the shutters, felt on the doors, wool in the keyholes. It is not angry. It has laid its eye against the smallest crack, below a front door, there falls a strip of warm light on it, and where that meets its breath, it is glowing cyan, the brightest point. In front of the crack lies a dachshund of cloth. He is empty nearly. His seam split, the sand has been running out for years, a little trail along the whole hall. There is hardly anything of him still there. He is still lying in front of it. Low camera looking up, seen almost from the front, the whole open hood and the whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* You can go through, says the dachshund, I cannot hold you any longer. It could. It has been waiting for that for sixty winters. It looks at the strip of light, at a pair of small slippers standing in there. No, it says. It is warm in there. It turns round. It lies down in front of the door itself, with its long back to the night, from one side to the other, the way it has seen him do it. Behind it a real storm is coming over the fields, a big one, black, without a face. Halt, it says. All night. In the morning the grandmother opens up. The snow is as high as the roofs, only in front of her door there is not one single flake. She finds the dachshund. She takes him in, she sews him up, she has still got the same thread. Then she stops. She leaves the door open by a crack. There is a cushion on the floor there. The enemy says: it is pulling. Yes, say all of them, that is ours.


### 9.6 Mecha (Hot Sauce)
**The roller coaster. Please keep your arms and legs inside. It likes the bit where you say: that was a mistake.**

**Colours:** track steel #C3CED8, coaster red #FF2E3A, signal cyan #27E6FF, girder navy #1C2740, ticket yellow #FFD53A.

**Everyday moves:** Idle: clack; clack; clack; uphill. Walk: loop. Run: there is no brake; there is a photo. Eat: candy floss; hats; a wig; nobody has ever come to collect it.

**Moment it gains the mutation (30 frames):** It is pulled backward, clack, up a hill, clack, clack (1-12); its scales are little carriages now, red, polished, one behind the other, its spine is a rail, its thorns are signal lamps; clack; it is quite high up; one can see the car park; clack; clack (13-18); it is standing still; it is wonderfully quiet; a bird; it turns its head round to us with a smile that is much too wide: are you strapped in? Oh, it says. And tips over the edge (19-30).

**Its powers:** Stink Cloud becomes the first drop. Ninety metres. The enemy sits right at the front. There is a photo of his face at the exit, fifteen for one, twenty with a frame. Pepper Burst and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it an egg-shaped pod twisted like a screw with glowing spiral seams and short thick points on its shell, and change the rest as described. The shell is of steel, red and gleaming, twisted like a corkscrew, along the spiral a real rail is running with sleepers and bolts, up, round, round, tiny lamps, small signal horns for thorns, and up at the tip stands a small red carriage, half over the edge, with one headlight on, cyan, the brightest point. It is standing on a fairground at night after closing time, everything is dark, covered up, a lost balloon, sawdust. In front of it stands a sign. It is of wood, a painted clown, a bit chipped, he has got one arm stretched straight out: YOU MUST BE THIS TALL. He is exactly this tall. He has stood at the entrance for forty years with his arm out, and watched all the others getting in. He has heard them scream with joy. He has never been on. Nobody has asked him, a sign does not go on rides. He has got a ticket. He found it. It has been in his sleeve since 1986. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* How tall are you? asks the egg. This tall, says the sign. The headlight goes along his arm. That is enough, it says. Hatch: clack, clack, clack, the little carriage goes over the edge, whizzes down the spiral, three loops, red sparks, and at the bottom sits the baby with its hair blown back and one thought: AGAIN.

**Baby**
> Redesign the little snake in image 1. Keep it a small fat snake with a round head, one single tooth, big eyes and a frill of two leaf shapes behind its head, and change the rest as described. Cute and funny. The baby has built itself one. In the kitchen. A chubby little robot snake out of five tiny red carriages, one behind the other, a headlight on its nose, two small red flags as ears, a safety bar over its tummy. It has made rails out of forks, rulers and the slats of the bed, they are going up over the fridge, once round the lamp, through the letterbox, a loop out of a colander, and in its carriages sits the household: an egg in a cup, two eyes wide open, a cactus, arms already up, the hamster has got his cheeks full, that was not a good idea, the grandmother with a handbag on her lap, much too large, she has knitted a helmet for herself. They are standing right at the top, on the cupboard, exactly over the edge. It has turned round and is grinning. Down below everyone sees now that it ran out of forks: the track ends above the sink. The wooden clown sign has got both arms up. The cyan headlight that is shining on the sink is the brightest point. Eye-level three-quarter view, whole creature from the frill to the tail tip in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* Clack. It is very quiet. The egg says: I have changed my mind. Then the grandmother says: well, come on, child, I have not got all day. WHEEE. Later they are all sitting in the washing-up. The egg would like to go again.

**Grown**
> Redesign the young serpent in image 1. Keep it one slim long serpent with a row of big points along its back, a frill of four long pointed shapes behind its head and a sock on the tip of its tail, and change the rest as described. Clever and dangerous. The track was built up to here. It has gone on a bit further. A slim robot serpent of red carriages tears itself off its scaffolding, a whole roller coaster of steel, sleepers rain down, bolts, it is racing over the roofs of a city and is laying its own rail in front of it, glowing, from its own mouth, corkscrew, corkscrew, a loop round the television tower, straight down a skyscraper, through a tunnel that is a cinema, there is still a film on. Red points like signal horns are howling on its back, its frill is four turnstiles, spinning like blades, its sock is a windsock. In its carriages sit hundreds, arms up, hair straight back, faces like flags in the wind: a mayor, a bride, a football team, a pastry cook, wheeeee. Its headlight is boring through the night, cyan white, dazzling, the brightest point, and beside it a red flash is always going off: that was the photo. Right at the front, arm stretched out, sits a wooden sign, and at last he is allowed to shout wheee. Low three-quarter view, dynamic pose, whole body with all its loops and the tail tip in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* FLUP: the safety bar shuts. The enemy is sitting there. He had only wanted to ask where the toilets are. Clack, clack, clack. I have got a bad back, he says. I have got a cold. I have got a cake in the oven. Clack. It has read the sign as well. He is this tall.

**Apex**
> Redesign the great flower serpent in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic serpent with one thick body, a huge round hood of wide petal shapes open round its head like a stage, a mouth like an opened blossom, a proud grin and a sock on the tip of its tail, and change the rest as described. Huge and overwhelming. They pulled down the fair. In the place where it stood they want to build a car park. It is still going round. A robot serpent of steel, as large as a mountain range, winds through the night over an abandoned fairground, rust on the red, girders like a forest, the grass has grown up high between the sleepers, its hood is a gigantic wheel of lights, half of the bulbs have failed, they light up in turn, slowly, like thinking. In the thousand little carriages nobody is sitting. It is polished in there. It goes round all the same, every evening at eight, one round, gently, so that the joints do not rust, and at the place with the steep drop it says quietly: whee. On its forehead it has still got one headlight, cyan white, that shines on the gate, the brightest point: perhaps somebody is coming. By the gate stands a sign, a clown, all the paint has peeled off, his arm is only a slat. He was allowed to get off last of all. He has stayed. He has got a photo. Low camera looking up, seen almost from the front, the whole open hood and the whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* Tomorrow the diggers are coming, says the clown. It nods. Did I frighten them very much? it asks. He shows it the photo, 1986, a girl, eyes shut, mouth wide open, beside her her father, he is holding on to her, not to the bar. She was so frightened, says the clown, look how she is laughing. It looks at it for a long time. Then at the gate there is a beam of light, a car, two, a hundred, people get out, in the dark, grown up, in coats, somebody is carrying a child on her shoulders. Somebody had said that today was the last night. They have brought bulbs. They are all screwing them in. The woman stands in front of the sign with her child. The child stands up against it, on tiptoe. There is a finger missing. The clown looks at the woman. He lets his arm sag, by a finger, that is what forty years are good for. Clack, clack, clack. The diggers are parked outside. The drivers are in the third carriage. The enemy would like to buy the photo.


### 9.7 Voidtouched (Sushi)
**The wallpaper in the guest room. Flowers and vines. If you look at it for long enough, there is a face. Do not look for long enough.**

**Colours:** wallpaper black #0B0812, faded violet #54307A, petal magenta #FF2D92, old lace #DDD0DC, paste grey #726B80.

**Everyday moves:** Idle: a pattern; that repeats itself; that repeats itself; that does not. Walk: round the corner of the room; one hears paper. Run: it is on the ceiling. Eat: the picture of the ship is empty.

**Moment it gains the mutation (30 frames):** It leans on the wall; it gets flat (1-12); it is a pattern now, vine, flower, vine, flower, black, violet, a bit yellowed, very pretty, like at a great-aunt's; it goes once round the entire room and joins up at the door (13-18); we count the flowers, because we cannot sleep; eleven in a row; eleven; eleven; twelve; the twelfth one has got its eyes shut; it is quiet; we count again; eleven; oh good; eleven; now they have all got their eyes open (19-30).

**Its powers:** Stink Cloud becomes a strip of wallpaper, unrolled with a slap. The enemy is part of the pattern now. He repeats himself every forty centimetres. Blade Roll and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it an egg-shaped pod twisted like a screw with glowing spiral seams and short thick points on its shell, and change the rest as described. The shell is stuck all over with old wallpaper, black, violet flowers on twining stalks, twisted like a screw, at one corner the paper has come loose and is rolling up, slowly, and underneath, there where a wall ought to be, it is glowing hot magenta, deep, the brightest point. It is standing on the chest of drawers in a guest room, a high narrow bed, a lace cover, a clock, a glass for teeth, the wallpaper on the wall is the same one, exactly, one hardly sees the egg, one only sees that there is a place where the pattern breathes. In front of it, stuck in the wall, is a nail. A small one, crooked, rusty. A picture used to hang on him, of a ship, they took it down. Now he is only holding himself. He is the only thing in this room that is not in the pattern. That is why he sees it. He has been looking at it for fifty years. It has been looking at him for fifty years, too. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* You are not repeated anywhere, says the wallpaper. No, says the nail, there is just the one of me. It thinks about that for a whole night. It is one thousand four hundred flowers. Hatch: krrrr, the paper tears off quite slowly in one single strip, all the way round, and beneath it there is nothing, and out of the nothing the baby puts its head, black, with lace, and asks him: can one learn that?

**Baby**
> Redesign the little snake in image 1. Keep it a small fat snake with a round head, one single tooth, big eyes and a frill of two leaf shapes behind its head, and change the rest as described. Cute and funny. The baby is playing find me. A chubby little snake, black, printed all over with faded violet flowers, two paper leaves as ears, curling at the edges, round magenta eyes. It is sitting in the middle of the guest room on the carpet, clearly visible, and is holding the tip of its tail in front of its eyes and is counting. That is not the strange thing. The strange thing is the wall behind it: a pattern of vines, and in the pattern, hidden, violet on black, are all of the others who are playing too: a boy with his hands over his mouth, giggling, a cat, a postman with his bag, a great-aunt behind a blossom, a policeman who had come to look for the postman, they are very good at it, one only sees them if one squints. The bed is made, quite flat, and there are still slippers standing in front of it. The nail is showing it with his tip where one of them is. That is cheating. Its magenta eye, looking out behind the tail, is the brightest point. Eye-level three-quarter view, whole creature from the frill to the tail tip in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Found you! calls the baby. The boy peels off the wall, krrr, he is still a bit flowery on one side. They laugh. Now it is your turn, it says to us, you can hide. The wallpaper has moved over a bit. There is just enough room.

**Grown**
> Redesign the young serpent in image 1. Keep it one slim long serpent with a row of big points along its back, a frill of four long pointed shapes behind its head and a sock on the tip of its tail, and change the rest as described. Clever and dangerous. They wanted to paint over it. White. Three coats. By the morning it had come through. A slim serpent, flat as paper, printed with violet flowers, shoots along the walls of a gigantic old hotel, down endless corridors, round corners, over doors, over the ceiling, and everything over which it goes becomes a pattern: lamps, fire extinguishers, a page with a tray, flat, flowery, every forty centimetres, four, eight, sixty pages, all with the same shocked face. Its points are torn paper edges, its frill four long strips that slap, the whole house peels, krrrrr, strips as wide as streets roll down from the walls, and behind them one sees that there are no walls there, only more wallpaper, older, darker, and in this one the flowers are larger, and are looking round to us. Painters are running with their ladders. Its head is just coming off the wall, it is becoming round, deep, real, mouth open, hot magenta in it, dazzling, the brightest point. The nail is stuck in its tail, he has pulled along the entire corner. Low three-quarter view, dynamic pose, whole body with all its loops and the tail tip in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* FLUP. It is quite flat. A bud, printed, on a wall. The enemy goes along the corridor. There is a flower, there is a flower, there is a flower. He has got a feeling. He walks a bit faster. He has just come past himself.

**Apex**
> Redesign the great flower serpent in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic serpent with one thick body, a huge round hood of wide petal shapes open round its head like a stage, a mouth like an opened blossom, a proud grin and a sock on the tip of its tail, and change the rest as described. Huge and overwhelming. Nobody has slept in this room for a long time. It has kept the bed warm. A serpent goes round a room, as large as a house, as large as a night, one no longer sees where the wall ends, black, violet, a pattern of a thousand vines, its hood opens over the head end of the bed, blossom behind blossom behind blossom, lace, dust, each one the size of a door, and right in the middle is the face, very wide, very old, a bit torn at the seam, where they had not matched the strips up properly. It is watching. It knows them all, those who lay here awake: a man before a very long journey, a child with measles, a woman who had said that everything was fine. They all counted the flowers. In every blossom one sees somebody, small, violet, asleep. Moonlight does not get in here. There is only one spot which shines: a pale rectangle on the wall, where a picture used to hang, and in it, right at the top, a rusty crooked nail, hot magenta light round him like a small lamp, the brightest point. Low camera looking up, seen almost from the front, the whole open hood and the whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Why did you always look like that? asks the nail. I was counting too, it says. How often they breathed. Whether it got slower. Then I knew that they had gone to sleep. The nail thinks of fifty years. It must have been difficult, he says, with their eyes always open like that, looking at you. It was the nicest part, it says. Downstairs a door opens. A suitcase. You are in the guest room, says somebody, sorry about the wallpaper. She is tall, she is tired, she had measles here once. She lies down. She looks at the wall. She squints. Oh, she says, there you are. You have still got the crooked eye. One, she counts. It holds quite still, all of its flowers. Two. At nine it has shut one eye, that was the measles sign between them. At eleven she is asleep. In the morning she hangs a picture up on the nail, she painted it when she was seven: a flower, with a face. The enemy has booked a room with plain walls. He has counted himself, twice, to be on the safe side.


### 9.8 Cosmic (Pizza)
**The night sky has got a zip. It has been stuck since the beginning. Somebody has caught a bit of galaxy in it.**

**Colours:** night cloth navy #101850, zip silver #D8E2F2, starlight white #FFFFFF, seam cyan #55E6FF, lining peach #FFC49A.

**Everyday moves:** Idle: jiggles a bit at the top. Walk: zzzip; closed behind it. Run: zzzzzzzip; one can see the lining. Eat: threads; loose ends; the corner of a cape.

**Moment it gains the mutation (30 frames):** It feels a bit tight round the tummy today (1-12); a small silver tongue is hanging under its chin; it pulls at it; zzzz; its thorns are teeth now, silver, left, right, left, right, they fit into each other exactly, its body is night cloth, navy, with stars sewn on; zzzip; it is open right down to its sock (13-18); there is morning in there; peach-coloured; oh, it says; that is the lining; it quickly shuts it again; now it is stuck; there is a comet in it; do not pull (19-30).

**Its powers:** Stink Cloud becomes: zzzip. In the air in front of the enemy something opens, he looks in, another enemy is just having his breakfast in there. SORRY. Zzzip. Cheese Wall and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it an egg-shaped pod twisted like a screw with glowing spiral seams and short thick points on its shell, and change the rest as described. The shell is of heavy navy cloth, embroidered with stars, twisted like a screw, and in the seam runs a silver zip, all the way round, from the bottom right up to the tip, thick teeth, a pull tab like a small bell, and right up at the top it does not quite close, there white light is shining out with a cyan edge, the brightest point. It is hanging on a coat hanger in the universe, between a nebula and a very old moon, a paper label: DRY CLEAN ONLY. In front of it, in a tiny transparent bag, floats a button. A navy-blue one with four holes and a thread still through her. SPARE is written on her bag. She has been hanging on the inside of the universe since it was sewn, in case one of them comes off. None has ever come off. She does not even know whether there are any others. She has practised holding things together, all alone, with two fluffs of dust. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Are you a zip? asks the button. I think so, says the egg, but I do not close. Button and zip do not normally speak to each other. She looks at the gap at the top. She does fit there, more or less. Hatch: zzzzzzzip, round, round, round, the cloth falls down like a dressing gown, light, the baby is standing there in a woolly vest and a bobble hat: is it cold out here, or is that me?

**Baby**
> Redesign the little snake in image 1. Keep it a small fat snake with a round head, one single tooth, big eyes and a frill of two leaf shapes behind its head, and change the rest as described. Cute and funny. The baby has dressed all by itself. A chubby little snake in navy star cloth, a silver zip up its tummy, it has done it up one tooth wrong, everything is crooked, one ear is sticking out of the collar at the bottom. It is beaming. It is standing in the middle of the solar system, and it has helped the others to get dressed as well: the sun is wearing Saturn's ring as a belt, it does not close, Mars has got a bobble hat on, the earth is in there back to front, on the wrong side all the people are holding on to lamp posts, one sees all of the seams, the moon has got one arm in the sleeve and is looking for the other one, and at the back at the bottom a zip is still open on the night: one can see a strip of the universe's lining, peach-coloured, with little hearts. An astronomer has dropped his telescope laughing. The button in her bag is pressing her hand to her mouth. The white-cyan glint on the tab under its chin is the brightest point. Eye-level three-quarter view, whole creature from the frill to the tail tip in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Finished! it says. It has only got one thing left over, a sock. They all check. Everybody has only got one. Then the sun sneezes, and the belt flies off, ping. There it is quiet. The button has gone quite straight. Now, she says.

**Grown**
> Redesign the young serpent in image 1. Keep it one slim long serpent with a row of big points along its back, a frill of four long pointed shapes behind its head and a sock on the tip of its tail, and change the rest as described. Clever and dangerous. Somebody pulled at it. With all his strength. Now it is off its track. A slim serpent of silver teeth and star cloth races through the universe, and where it goes, space comes open, zzzzzzzzip, a tear as straight as a street, from one galaxy to the next, its edges flap like coats in the storm, and out of it falls peach-coloured light, warm, morning, it falls on planets where it has never been anything except three o'clock at night, whole peoples are standing there in nightshirts, shielding their eyes. Everything that is in the inside pockets tumbles out: lost suns, umbrellas, keys, a second moon, a shopping list for the big bang: FLOUR? The points on its back snap into each other, clack, clack, clack, ships jump aside. Between its teeth is stuck the whole tail end of a galaxy, it is jerking its head, there it is white, cyan at the edges, crackling, dazzling, the brightest point. The button is flying behind it on her thread like a wrecking ball. Low three-quarter view, dynamic pose, whole body with all its loops and the tail tip in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* FLUP: closed right up to the chin. The enemy is looking down at his feet, very slowly. It has only bent forward a bit and whispered it to him, so that nobody else hears: your shoelace is undone. He is wearing boots. He looks all the same. Everybody always looks.

**Apex**
> Redesign the great flower serpent in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic serpent with one thick body, a huge round hood of wide petal shapes open round its head like a stage, a mouth like an opened blossom, a proud grin and a sock on the tip of its tail, and change the rest as described. Huge and overwhelming. It holds the night together. One half is on the left, one on the right. If it lets go, it is only two pieces of cloth. A serpent, as long as the Milky Way, lies in the middle of the sky, from one end to the other, millions of silver teeth, a sun on each, closed, tight, navy cloth hangs from it to the left and the right in heavy folds, whole galaxies are embroidered on it. Its hood is a collar, turned up, as wide as a nebula, white fluff of stars. Its face is thin with effort. For the cloth is old. It is stretching, a bit more each day, they say that is quite normal. The teeth are getting further apart. And there, in the middle, under its heart, one has broken out. One single one. A hole, no larger than a hand, light is falling through it, white, a cyan edge, the brightest point, a cold draught, and it is getting larger: a row of stars is already hanging by threads. It is holding it shut from both sides, with its entire body. In front of it floats a very small bag. SPARE. Low camera looking up, seen almost from the front, the whole open hood and the whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* I cannot hold it any longer, it says, it is only one tooth, isn't that silly. The button looks at the hole. She has waited for that for thirteen billion years, and now her knees are trembling, all four holes. I am not a tooth, she says, I would look ridiculous there. Navy on navy, but round. It has to laugh, everything shakes. You are on the label, it says. She tears open her bag herself. The thread is still through her, the first one, from when it was all sewn. In, and out, and across, in, and out, it pulls the knot tight with its teeth. It holds. One hears nothing at all, only everything breathing out. If you look up there tonight, a bit to the left of the middle, there is a star that is rounder than the others. She is so proud. She is looking whether there are any more of them. On all the coats on earth, everywhere, inside, in a little bag, there is one hanging who knows about it now. The enemy has lost his. He has kept the bag.


### 9.9 Prismatic (Energy Soda)
**The rainbow spring. It walks down stairs all by itself. Nobody has ever thought about how it gets up again.**

**Colours:** red #FF2B40, orange #FF8D1C, yellow #FFE625, green #1AD86A, blue #1E8CFF, violet #A23BFF, white #FFFFFF.

**Everyday moves:** Idle: from one hand to the other; shh, shh. Walk: over its own head; flop; flop. Run: stairs! Eat: gets it stuck between two rings; for ever.

**Moment it gains the mutation (30 frames):** It is standing at the top of the stairs; it looks down (1-12); its body gets round, ring by ring, red, orange, yellow, green, blue, violet, shining, a hundred rings, a thousand, it is a spring from the head to the sock; shh, shh; it bends over; its head lands on the next step, boing; the rest thinks about it; it comes after it (13-18); flop; flop; flop; it is getting quicker; thirteen steps; it stands at the bottom, trembling with joy: did you see that? It looks up; oh (19-30).

**Its powers:** Stink Cloud becomes: boing. The enemy is sent off as far as the horizon. He comes back. He goes off again. That lasts until lunch. Sugar Rush and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it an egg-shaped pod twisted like a screw with glowing spiral seams and short thick points on its shell, and change the rest as described. The shell is wound out of one single shiny spring, ring on ring on ring, pressed tight together, red, orange, yellow, green, blue, violet, pure and bright, it is trembling as if it were holding in a laugh, and between the rings white light is showing with every colour at its edge, the brightest point. It is standing at the very top of a staircase, on the topmost step, a long wooden one with a runner, morning sun, a banister that has been slid on a lot. In front of it on the step lies a toy brick. A single one, yellow, with four studs and very sharp corners. He was left lying there. At night people step on him, barefoot, then they hop and shout, and throw him into the corner. He does not do it on purpose. He wanted to be a castle. He has been waiting on this step for somebody who has got the box. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Do you want to come down with me? asks the egg, and is hopping already. How do we get up again? asks the brick. It had not thought of that. Hatch: it does not hold it in any longer, BOING, up to the ceiling, all the colours, it comes down on the step, flop, on the next, flop, with a head, with a grin, and at the bottom the baby lies in a completely mixed-up heap: carry me!

**Baby**
> Redesign the little snake in image 1. Keep it a small fat snake with a round head, one single tooth, big eyes and a frill of two leaf shapes behind its head, and change the rest as described. Cute and funny. The baby has got tangled up. It is not saying with what. A chubby little snake out of shiny rings, red, orange, yellow, green, blue, violet, two rings stand out as ears, one tooth. It is sitting at the foot of a staircase, and it is no longer a spring, it is a knot, as large as a sofa, loops, twists, one no longer sees where it begins, its head is looking out at the bottom left, its tail with a tiny sock at the top right, and they are waving to each other. In the knot are also: the hatstand, a bicycle, the uncle, he has got one foot on the banister and a ring round each ear, he is saying to somebody: pull the green one. NOT THE GREEN ONE, says the aunt from the middle. The dog has got five colours round his tummy and goes shh, shh when he walks. A man with a toolbox has come in specially, he has just looked at it, now he is sitting on the floor and is eating his sandwich. The yellow brick is on the top as the tip. The white light in the middle of the knot, every pure colour round it, is the brightest point. Eye-level three-quarter view, whole creature from the frill to the tail tip in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Everybody breathes in. Nobody moves. The baby gets the hiccups. BOING. It is quiet. It is lying there, perfectly tidy, ring on ring. The uncle is hanging from the lamp. Again, says the dog.

**Grown**
> Redesign the young serpent in image 1. Keep it one slim long serpent with a row of big points along its back, a frill of four long pointed shapes behind its head and a sock on the tip of its tail, and change the rest as described. Clever and dangerous. There is a staircase in the capital that has got a thousand steps. It has bought itself a ticket. A slim serpent of blazing rings, red, orange, yellow, green, blue, violet, each colour clean, strides over a city, for it is not crawling, it is stepping, over its own head, in gigantic arcs, one foot on the cathedral, the other on the stadium, every arc is a rainbow of steel, singing, SHHH, and where it lands, everything hops, houses jump up off their foundations and come down again a little further to the left, buses, cows, the river, everybody has got both feet in the air at the same time, forty thousand people, with their coffee. The points on its back are rings that come off and whirl through the air like hoops, zing, zing. Its frill is four springs. It is just crouching down for the great leap, pressed together so tightly that the colours are getting white, light is squirting out between the rings, pure white with every colour, dazzling, the brightest point. The yellow brick has put a helmet on. Low three-quarter view, dynamic pose, whole body with all its loops and the tail tip in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* FLUP. It is quite small now, quite flat, a colourful disc. Oh, a biscuit tin, says the enemy, and bends over it. He opens the lid. One should never do that. That is the oldest trick in the world.

**Apex**
> Redesign the great flower serpent in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic serpent with one thick body, a huge round hood of wide petal shapes open round its head like a stage, a mouth like an opened blossom, a proud grin and a sock on the tip of its tail, and change the rest as described. Huge and overwhelming. It has gone down every staircase in the world. At the bottom it was always quiet. Somebody had to come and carry it up. They came every time, for a while. A serpent out of a million rings, red, orange, yellow, green, blue, violet, as tall as a tower, stands at the foot of a staircase that goes up to the clouds, marble, worn down in the middle, its hood is a wheel of circles, each a pure colour, one inside another, as wide as a square, turning slowly. But it is hanging a bit. It has been stretched too often. There is a bend in it, at the green, that one never gets out again, somebody pulled too hard at some point, they did not mean any harm. A spring with a bend in it does not walk any more. It is lying there, ring over ring, and is looking up. In its middle, there where one can look through all of the rings at once, stands a light, white, every pure colour round it, the brightest point. On the lowest step lies a yellow brick. The corners have gone round. Nobody hops now when they step on him. Low camera looking up, seen almost from the front, the whole open hood and the whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* A thousand steps, says the brick. I would have to be carried, it says, I weigh as much as a street. He does not say anything. He lies down in front of the first step. That is half a step, he says. It does not understand. Then something goes clack: a red one has come from under a cupboard. A blue one, out of a coat pocket. Out of sofas, heating shafts, hoovers they come, out of forty years, all of those that were ever lost, clack, clack, clack, a million, each one has been waiting for a box. They do not make a castle. They make a staircase, a new one, each step only as high as a finger. For somebody who has got a bend. It lays its head on the first. The rest thinks about it. Flop. It is going up! It takes the whole night, it is the first spring that ever went up. In the morning it is standing at the top, in the sun, crooked, shining. He is the topmost step. Now, says the yellow brick. BOING. The enemy is standing at the bottom with his arms wide open. He is good at catching.


### 9.10 Celestial (Dragon Fruit)
**When the car brakes, an arm shoots out in front of you. You are forty now. It still does it.**

**Colours:** belt cream #FFF7E6, buckle gold #FFD98A, dusk blue #9FC3EE, tail-light coral #FFA08E, map peach #FFDDB8.

**Everyday moves:** Idle: lies across you; click. Walk: holds your hand at the kerb; looks left; looks right; looks left. Run: only when it is green. Eat: the sandwich in tinfoil; you can have the bit without a crust.

**Moment it gains the mutation (30 frames):** Evening; a motorway; rain; somebody small is asleep on the back seat with his mouth open (1-12); its thorns fall off; it is getting soft, woven, cream, golden edges, a golden buckle like a small sun at its chest, two wide petals like wings, a halo like the light round a street lamp (13-18); it lies down across him, not too tight; click; in front red lights go on; it is there already; it was there before anybody braked; he has not even woken up (19-30).

**Its powers:** Stink Cloud becomes an arm in front of the enemy's chest. He would have fallen into the hole there. He had only come to fight. He stays behind the arm for a while. Dragon Breath and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it an egg-shaped pod twisted like a screw with glowing spiral seams and short thick points on its shell, and change the rest as described. The shell is woven, cream-coloured, like a broad soft strap that has been rolled up in a spiral, golden stitches at the edges, rounded golden studs instead of thorns, two tiny wings, a halo, and in front, there where the end is, sits a golden buckle, out of its slot shines warm light, white gold, the brightest point. It is lying on the back seat of an old car, at dusk, in a car park beside the sea, a blanket, sand, shells, a wet bathing suit, the windows are steamed up. In front of it from the mirror hangs a little tree. She is of cardboard, green, flat, she is supposed to smell of forest. She has not smelled of anything for six years. She turns to the left when they drive to the right. She knows all the songs. She has never been in a forest. She sees them all from behind and from the front, how they sing, quarrel, fall asleep. If somebody brakes, she is always the first to fly forward, on her string. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* That must hurt, says the egg. One gets used to it, says the little tree. It looks at her string. It would like to get the hang of that, holding somebody. Hatch: the strap unrolls, soft, along the whole back seat, click, and in the middle sits the baby and has buckled itself in, the blanket, two shells, and very carefully also the air. So that nothing happens to it.

**Baby**
> Redesign the little snake in image 1. Keep it a small fat snake with a round head, one single tooth, big eyes and a frill of two leaf shapes behind its head, and change the rest as described. Cute and funny. The baby is buckling everything in. A chubby little snake woven out of cream-coloured strap, two stubby petal wings, a halo that is always slipping down over one eye, a golden buckle on its tummy, a round STOP sign in its tail. It is standing in the middle of a zebra crossing, very upright, wing out, and has stopped the traffic, all of it, for half an hour, and nobody is hooting, because it is looking so serious. Across the road are walking, in pairs, hand in hand, each fastened to the next one with a little belt: twelve ducklings, a snail, he has only just started, an old man with a cake, the cake has got its own belt and a helmet, a leaf that was blown along, one never knows. A lorry driver has already got down and is walking along at the end, he has got the hand of a duckling. The little green cardboard tree is hanging from its halo and turns to the left, to the right, to the left. The white-gold light of its buckle is the brightest point. Eye-level three-quarter view, whole creature from the frill to the tail tip in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* Look left, it says, look right. They all do. The snail has got to the middle. It gets evening. The lamps come on. Somebody has brought soup for the traffic. When he is over there, they applaud, up to the motorway. He has forgotten something.

**Grown**
> Redesign the young serpent in image 1. Keep it one slim long serpent with a row of big points along its back, a frill of four long pointed shapes behind its head and a sock on the tip of its tail, and change the rest as described. Clever and dangerous. The bridge has given way. There were nine hundred on it. A slim serpent of cream-white strap and gold rushes down out of an evening sky, broken concrete, cables whip, cars tilt over the edge, a school bus, a circus, a removal van with a piano, and it shoots through the middle, one single endless belt, round every bumper, through every window, across each chest, click, click, click, click, nine hundred golden buckles snap shut in one second, a line of small suns, and everything STOPS, in mid-air, the bus with its nose down, all the pencils, a lion, a cup of tea, not one drop comes over the edge. Its petals are two pairs of wings of light, braced against the wind, humming with strain, the woven body is as tight as a bowstring. The little tree is flying forward on her string and it has got her too. At its chest is the big buckle to which all of them are fastened, it is glowing, white gold, dazzling, the brightest point. It has got its eyes shut tight, it is whispering: I have got you, I have got you. Low three-quarter view, dynamic pose, whole body with all its loops and the tail tip in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* FLUP: it has laid itself round something. The enemy has got a good grip on his sword, he jumps, he slips. Click. He is hanging there with his toes over the edge. It has not even looked. It is just explaining something to somebody else. It just does that.

**Apex**
> Redesign the great flower serpent in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic serpent with one thick body, a huge round hood of wide petal shapes open round its head like a stage, a mouth like an opened blossom, a proud grin and a sock on the tip of its tail, and change the rest as described. Huge and overwhelming. They buckle themselves in now. They drive themselves, far too fast. It sits beside them and puts its foot down on a brake that is not there. A serpent of woven light lies along a motorway at night, from one end of the country to the other, cream, gold, soft, frayed at the edges by all those jolts, tail lights run along its flanks like red pearls, in each car somebody it has held. Its hood is of wide wings like petals, open over all of the lanes, that keep out the rain. The halo is one of those old orange street lamps, there are moths there. Its face is tired and friendly, it has stayed awake, so that the one at the wheel does not fall asleep, it has told him things: look, a windmill. In its lap, in the middle of all the light, stands one single small car in a lay-by, the lamp in it is on, white gold, warm, the brightest point. In there an old woman is sitting on the passenger side. At the wheel sits her son. He has got grey hair. On the mirror hangs a little tree, completely white, only cardboard now. Low camera looking up, seen almost from the front, the whole open hood and the whole body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* They do not need us any more, says the little tree. They have got airbags. It nods. It has got a hole in the weave, there where the old woman always held on. She has got to go to the doctor tomorrow, one can see that nobody is talking about it. He starts up. He drives very carefully. Then something runs across the road, a hare, he brakes. It throws itself forward. It is too late. For the first time in its life it is too late: there is already an arm there. His. Stretched out right across in front of her, quite by itself. It is quiet in the car. The hare looks. The old woman looks at the arm. She has got to smile. That is my arm, she says. Yes, he says, I have got it from you. It leans back, for the first time, over all of the lanes. Click. The little tree has flown forward on her string, and swings, and swings, and suddenly the whole car smells of forest. The enemy is walking on the side where the cars are.


## 10. Build notes
- **Order:** normal Apex, Grown, Baby, Egg first, then mutations. No image, no model: I need your picture of each one before I build it.
- **Rig:** the same `Master_Serpent` as 009 and 017. Nothing new to make. Wing1 is the base of each half of the hood, Wing2 its outer petals.
- **The cue, FLUP:** the bud is made with the four wing bones, no second model is needed. Both halves fold forward and meet in front of the face in frames 1 to 3 and stay closed until frame 6. For that the petals need a finished inside, and in the closed pose they may overlap a little.
- **The hood:** about ten thick petals at the Apex, five a side, solid, two-sided, about 0.15 studs thick. The small petals on top of the head follow HeadBone and stay still.
- **The mouth:** a normal upper and lower jaw, painted and shaped like petals. "Opened in three parts" in the pictures is only the look, because there is only one JawBone.
- **The sock:** a separate small mesh on TailBone. For Toxic Sock a script hides it at frame 10, throws a copy, and shows it again when that comes back. In mutations it gets the new material.
- **The bulge after eating:** animations do not make bones thicker. A script pushes a short, soft ring along Body1 to Body5 for 11 frames, or it is left out. It is a joke, not a must.
- **Do not mix up:** 009 is a long ribbon in the sky, 014 is a toad with a swamp flower, 017 is water, 012 is a hare with thorns. 027 is always a snake with a flower round its face and a sock.
- **Model:** 3D shape from your `_Clean` image, cleaned in Blender to the triangle limits in section 2, painted texture plus a glow map. Mutation pieces count toward the limit.
- **Everybody stays unhurt:** it swallows foes and spits them out, whole and ruffled. The poison is green, bubbling and smells of socks, nobody gets ill from it. Never show anyone eating wild plants or berries.
- **Toxic mutation:** wasabi is a real food. It is only drawn as extremely hot. Please do not turn it into a dare for players.
- **Words in the pictures:** image tools often spell badly. If the writing on a sign goes wrong, write: "Remove the text from the sign. Keep everything else identical."
- **Swarms:** petals, dice, carriages, bricks and pollen are at most 12 small pieces at the same time, half of that on phones. The rest is painted on.
- **Black mutation:** Voidtouched needs a bright edge on the texture or a `Highlight`, or the shape is lost on a dark arena. It looks flat in its story, but it is built as a normal round serpent with a printed pattern.
- **Effect size:** Egg shows the core only, Baby one funny accident, Grown one floor or drawing effect, Apex everything. Lower the particles on phones.
- **Bright light:** keep full-screen white under a quarter of a second and never flash quickly several times in a row, above all with Prismatic; it can be dangerous for some players.
- **Sounds that are missing:** FLUP, soft like an umbrella that shuts, and the clapping of its petals. Neither is made yet.
- **Timing:** about half a second of wind-up, brightest in the first quarter, quick fade. The largest flash belongs to evolution, gaining a mutation and the ultimate.
- **Not tested yet:** no image, model, sound or animation has been made from this file. The bud as a cue and the flying sock are ideas that have to be built. Only the effects in section 11 are built.

## 11. Built VFX for every interaction
These effects exist: 101 for this creature, plus 40 for its 10 mutations. They are in `assets/vfx/creatures/CreatureVfx.rbxm`, and a picture of each is in [vfx/027_VFX.jpg](vfx/027_VFX.jpg) (mutations: [Mutations_VFX.jpg](../_SHARED/Mutations_VFX.jpg)).
17 are made for this creature alone; change them in `LineRecipes.luau`. Names with ^ are shared by Poison creatures and names with * by all creatures, in this creature's colours and shapes; change them in `Recipes.luau`. Shared foods and combos also play this creature's own twist on top. Then run `lune run BuildCreatureVfx`.
Not done yet: the game does not play them (a separate step), nobody has looked at them in Roblox Studio, and the pictures in `sprites/` need uploading, with their ids in `Sprites.luau`.

**Egg**

| Effect | What the player sees |
|---|---|
| EggAura | the pod breathes, thorns twitch |
| EggWobble | it bites the air from inside |
| EggTouch * | a soft ring and a few thorns answer the hand |
| EggHatch | the pod twists open like a screw |

**Everyday**

| Effect | What the player sees |
|---|---|
| Idle | a green drop falls from a fang |
| Walk * | its own print glows and fades under each step, thorns jump up |
| Run | brambles race along beside it |
| Jump * | a ring stays where it left the ground |
| Land * | dust ring and a small bounce of thorns |
| Happy | its flower hood claps |
| Bored * | it blows out a few thorns and watches them |
| EatBite * | thorns chip off at each bite |

**Growing**

| Effect | What the player sees |
|---|---|
| GainXp * | a few thorns fly into its chest |
| LevelUp * | its sign opens on the floor, thorns lift it in a pillar of light |
| EvolveBaby | it flicks one green drop: hiss |
| EvolveGrown | it coils into a spring, tighter, tighter, tighter |
| EvolveApex | the hood blooms, wide as a stage, and pollen explodes |
| ApexAura | thorns circle, poison perfume |
| LearnPower * | thorns fly into its head and light up |
| GainMutation * | it goes dark, then bursts out in its new colours |
| EmpoweredGlow * | a bright outline of light and slow gold sparks that stay on |
| FavouriteFood * | hearts burst out with its thorns |
| RefuseFood * | a grey puff; the food bounces off |

**Player and base**

| Effect | What the player sees |
|---|---|
| Petted * | hearts float up |
| Placed * | its sign lights up on the floor under it |
| PickedUp * | a short trail of thorns from the floor |
| GiveMoney * | coins jump out of it |
| Stolen * | a red alarm ring and sweat drops |
| Saved * | a shield flashes, then hearts |
| Sold * | it turns into light and coins |
| Fused * | light is drawn in, a pause, then a huge flash |

**Swallowing a food**

| Effect | What the player sees |
|---|---|
| FoodBreadCrumb * | golden crumbs hop round its head; thorns pop out with delight |
| FoodTaco * | a glowing taco shell snaps shut round it and rings; thorns pop out with delight |
| FoodBanana * | it skids, a yellow streak under its feet; thorns pop out with delight |
| FoodNoodles * | a noodle whirl winds round it; thorns pop out with delight |
| FoodIceCream * | brain freeze: ice snaps shut on its head and pops off; thorns pop out with delight |
| FoodHotSauce * | it turns red and fire shoots from its mouth; thorns pop out with delight |
| FoodSushi * | two clean cuts cross in the air; thorns pop out with delight |
| FoodPizza * | melted cheese drips and sets into a golden plate; thorns pop out with delight |
| FoodEnergySoda * | fizz, lightning, and it shakes into a blur; thorns pop out with delight |
| FoodDragonFruit * | it burps a curl of pink fire; thorns pop out with delight |
| FoodLuckyTaco * | four-leaf clovers spin round it; thorns pop out with delight |

**Finding a combo**

| Effect | What the player sees |
|---|---|
| ComboMix * | the foods circle its head and are crushed together; its hood opens like a stage curtain |
| ComboStreetFeast * | a night market lights up, plates land in a ring; its hood opens like a stage curtain |
| ComboSweetSlip * | a frozen banana slide carries it round; its hood opens like a stage curtain |
| ComboSnackBox * | a box of light bursts open full of snacks; its hood opens like a stage curtain |
| ComboSpicyTaco * | a burning taco races round it; its hood opens like a stage curtain |
| ComboFireRoll * | it curls into a black and red wheel of fire; its hood opens like a stage curtain |
| ComboPartyNight * | coloured spots, notes and confetti on the beat; its hood opens like a stage curtain |
| ComboTropicalInferno * | a volcano with palms erupts under it; its hood opens like a stage curtain |

**Own battle powers**

| Effect | What the player sees |
|---|---|
| PowerBasic | one quick bite |
| PowerFirst ^ | Stink Cloud: a fat bubbling cloud swallows the foe |
| PowerSecond ^ | Toxic Sock: a dripping bundle splats and keeps eating |
| UltimateCharge | a garden opens round the foe. It is not a garden |
| UltimateStrike | the flower closes |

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
| Enter | a flower opens in the floor, and bows, and grins |
| Windup * | light gathers in its chest: the cue to dodge |
| Charging * | rising rings and sparks while it charges |
| DashIn * | speed lines and a ring behind it |
| DashAway * | a puff and a line of thorns where it was |
| DodgeStep * | a quick side streak |
| PerfectDodge * | time seems to stop: a bright ring and a clear flash |
| Counter * | it turns the blow round and throws it back as thorns |
| Hurt * | a hit star and flying bits |
| StrongHit * | a big gold hit star, cracks in the floor, flying thorns |
| WeakHit * | a small dull puff |
| Blocked * | a shield plate lights where it was hit |
| Clash * | two lights push against each other, sparks everywhere |
| SwapOut * | it turns into light and shoots up |
| SwapIn * | light falls down and it stands in it |
| KnockedOut | it wilts, petal by petal |
| Win | a bouquet, thrown to itself |
| Lose * | a small grey rain cloud |

**Status effects**

| Effect | What the player sees |
|---|---|
| StatusBurn * | flames sit on its back, smoke above |
| StatusStun * | thorns circle its head |
| StatusShield | a cage of thorns in flower |
| ShieldBreak * | the shield cracks and falls as thorns |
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
