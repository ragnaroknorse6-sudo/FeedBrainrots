# 017 Dewdrake: complete creature file

Common, Water. A dragon that is poured. Whatever you put it in, that is the shape it has today.
Egg: Raindrop. Baby: Dripling. Grown: Brookwyrm. Apex: Dewdrake.
There is no reference picture of this one in the project folder; the looks here come from docs/DESIGN_BOOK.md. If you have a picture and it differs, the picture wins.

**Contents:** 1 Skeleton, 2 Stages, 3 Everyday animations, 4 Evolution, 5 Powers, 6 Food, combos and status effects, 7 How to make the images, 8 Normal look, 9 Its 10 mutations at all 4 stages, 10 Build notes, 11 Built VFX. The names of all its pictures, models and clips are in [RESOURCES.md](RESOURCES.md).

## 1. Skeleton
**Creature: `Master_Serpent`, the same locked 15 bones as 009. No new bones.**

```
RootBone                 whole body: height, leaps, loops
└ SpineBone              chest, core
  ├ NeckBone             the raised front part
  │ └ HeadBone           face, crest
  │   └ JawBone          drinks, chews, spits
  ├ LeftWing1   └ LeftWing2        left side fin: base, tip
  ├ RightWing1  └ RightWing2       right side fin: base, tip
  └ Body1                the body behind the chest, the wave starts here
    └ Body2
      └ Body3            carries the sail fin of the Apex
        └ Body4
          └ Body5
            └ TailBone   tail fin
```

| Stage | Bones it really uses |
|---|---|
| Baby | Root, Spine, Neck, Head, Jaw, Body1 to Body5 (short pieces), Tail; its fins are tiny stubs on the wing bones |
| Grown | all 15 |
| Apex | all 15; the pearl is a separate mesh that floats under its chin |

**It takes the shape of whatever it is in, its signature joke:** it is water. Put it in a cup and it is a cup with eyes. Put it in a boot and it is a boot. The Baby gets into every vessel and does not get out again. The Grown sleeps in the garden hose. For the Apex, the valley is the bowl.
**The drop, its signature cue:** before each attack one single drop hangs on the tip of its crest. It swells. It gets heavy. It trembles. Everything else on the creature stands still. When the drop falls, it strikes. That is the player's cue to dodge: watch the drop, and go when it lets go.
**The pearl:** the first raindrop it ever was. The Baby wears it on its head as a crest, the Grown carries it in its throat, one sees it shine through, the Apex lets it float under its chin.
**It leaves things wet:** wherever it has been there is a puddle, and in the puddle, for one second, its face.
**Egg: `Master_Egg`:** RootBone (puddle, floor) and ShellBone (the drop). The skin of the drop wobbles by script.
**Attachments:** GroundAttachment, ChestAttachment (core and aura), MouthAttachment, LeftHandAttachment and RightHandAttachment on the tips of the side fins. The egg has Ground and Chest only.
**Mutation parts never add bones.** Hats, helmets and crests follow HeadBone, collars NeckBone, chest pieces SpineBone, side pieces the wing bones, body pieces Body1 to Body5, tail pieces TailBone. Floating parts are separate small meshes moved by script.

## 2. Stages
| Stage | Model | Levels | Height | Shape | Character | Triangles |
|---|---|---|---|---|---|---|
| 1 Egg, Raindrop | Egg | before hatching | 3 | one gigantic raindrop, tip at the top, that has stopped just above the floor | cannot decide whether to fall | under 1,500 |
| 2 Baby, Dripling | Stage1 | 1-4 | 2 | short fat eel, one round drop on its forehead, stubby fins | curious; is in the vase | under 4,500 |
| 3 Grown, Brookwyrm | Stage2 | 5-8 | 3.5, length 7 | slim river serpent, wide side fins, body like running water | quick, clever, always finds the way downhill | under 4,500 |
| 4 Apex, Dewdrake | Stage3 | 9-10 | 6, length 14 | a crested water dragon, sail fin like a ship, a shining pearl under its chin | the river has remembered that it is a dragon | up to about 10,000 |

Heights are in studs and are my suggestion.
**Normal colours:** river blue #2EB6E8, foam #C2F7FF, mint shine #9CFFC8, deep water #0F4C81, pearl #FFFFFF.
**Common rule kept:** the normal look has one simple feature, the drop, and at most two glow spots: the drop or pearl, and the chest. The wild effects belong to the mutations.

## 3. Everyday animations (30 frames per second)
The head decides, the body follows on the same path, piece by piece, 3 frames apart. And everything it does ends with a small splash.

| Clip | Frames | Bones that carry it | Baby | Grown | Apex | Effect |
|---|---|---|---|---|---|---|
| Idle | 60 loop | wave from Body1 to Tail | looks into its own puddle, waves, the other one waves as well | hangs over an edge that is not there and drips | slow rings; the pearl circles its head once and comes back | a drop goes round its crest |
| Walk | 30 loop | long wave through the whole body | hops like a drop on a hot plate | flows; round every corner twice | the floor is a lake for a moment | its own print glows and fades, drops jump up |
| Run | 20 loop | stretched, fins tight | slides on its tummy | rapids, with two small waterfalls | a flood wave with a face | a small river follows it |
| Happy | 45 loop | Root loop, body in a ring | blows a bubble, sits down in it, up it goes | leaps out of its own back and in again | a double loop, and it rains, only on us | it jumps through its own bubble ring |
| Eat | 50 | strike 1-12, Jaw 13-38, swallow 39-50 | one can see the food floating inside it | turns the food in a little whirlpool | washes it first, dries it, folds the napkin | the food's own effect at frame 39 |
| Egg idle | 40 loop | ShellBone wobbles like jelly | | | | drops run up the shell instead of down |
| Egg wobble | 24 | ShellBone | | | | drip. drip. plop |
| Egg hatch | 30, `TriggerVFX` at 18 | ShellBone | | | | it splashes open like a dropped raindrop |

**You see what it has eaten:** during frames 39-50 the food floats through its body, from NeckBone to TailBone, as a small picture under the surface.

**Battle clips (24 frames each):** in each of them the drop hangs, swells and trembles in frames 1-6 and falls at frame 6.

| Clip | Motion | Marker |
|---|---|---|
| Ability_Free | drop 1-6, a wet slap with the tail 7-11, it wrings its tail out 12-24 | `TriggerVFX` at 7 |
| Ability_Melee | drop 1-6, bursts over the foe like a bucket of water 7-12, gathers itself again behind him, out of his shoe comes the last bit 13-24 | at 8 |
| Ability_Ranged | drop 1-6, sucks its cheeks in 7-9, pffft, straight jet, it is pushed backward by it 10-14, hiccups a bubble 15-24 | at 10 |
| Ability_AoE | drop 1-6, sinks into its own puddle until only the eyes look out 7-10, comes up as a wave all round 11-16, runs back together 17-24 | at 11 |

## 4. Evolution
| Change | Animation | Effect |
|---|---|---|
| Egg to Baby (60 frames) | the drop hangs over the floor, sinks a bit, rises again, does not dare 1-20; it looks down; it closes its eyes 21-29; at 30 it lets go: splash, a perfect crown of water, and on the highest point of it sits the baby like a king 31-42; the crown collapses, plop; it blows a bubble ring, swims through it, bows 43-60 | a crown of water, a bubble ring |
| Baby to Grown (75) | crawls into a bottle much too small for it 1-18; it is stuck; the bottle trembles, swells 19-29; swap at 30, the cork flies, a spiral of water shoots to the sky, longer and longer, that does not stop coming out 31-52; it turns round up there, looks down at the bottle; puts the cork back in, politely 53-75 | a water spiral lifts it to the sky |
| Grown to Apex (90) | it lies down flat, a brook, a river, a lake; it is gone 1-26; quiet; one ring on the water 27-29; swap at 30, a wave rises, as high as a house, and stands still 31-52; two eyes open in it 53-58; the water falls away from it, and what stays standing is a dragon 59-74; the last drop falls upward, under its chin, and is a pearl 75-90 | a great wave rises, stands still, falls away |

A mutation keeps these moves and swaps in its own material, colours and gain effect.

## 5. Powers
| Power | Stats | Clip | What happens |
|---|---|---|---|
| Bonk (basic) | 30, no cooldown | Ability_Free | a wet tail slap; the foe's hairdo is gone |
| Splash Shot (element 1) | 100, 8 s | Ability_Ranged | a spinning ball of water bursts on him in a crown; for a moment he is a king (`Orb_Comet`) |
| Tidal Rest (element 2, level 5) | heals it, 15 s | Ability_AoE | water climbs round it, it lies down in it as in a bathtub, scratches are washed off (`Aegis_Halo`) |
| Food and combo powers | from the food | Free, Melee, Ranged or AoE | use its colours #2EB6E8 and #9CFFC8, or its mutation's |
| Ultimate move | clip only, no power uses it yet | Ability_Ultimate 36f | swims in circles until the arena is a whirlpool 1-15; one drop in the middle, it hangs, it hangs 16-20, it falls; the river remembers that it is a dragon and stands up 21-27; afterwards everything is very clean 28-36 |

Strong against Fire and Magma. Weak to Nature and Electric. A Snowstorm helps it, a Heatwave hurts it.

## 6. Food, combos and status effects
It is Common, so it eats the ten Common and Rare foods. **Legendary food is locked for it (your decision, 2026-12-29)**, and with it Genesis, Supernova, Eclipse, Nebula, Singularity and the combos Cosmic Diner, Starfall and Big Bang.

**What it does with each food. The effect fires on the swallow, frame 39 of Eat.** The built effect is the shared food effect, then a splash, and it drinks the splash; the last column also says what shape it has for a moment afterwards.

| # | Food | Power | Eating animation | Swallow, body and shape |
|---|---|---|---|---|
| 1 | Bread Crumb | Crumb Toss | the crumbs float on it, it circles them like a shark | golden crumbs hop round its head; shape: a duck pond |
| 2 | Taco | Shell Up | the shell goes soft; it is very sorry | a glowing taco shell snaps shut round it, it is filled up to the brim; shape: a taco |
| 3 | Banana | Slip Kick | takes it for a boat, gets in | skids, although it was the wet floor itself; shape: a slide |
| 4 | Noodles | Slurp | already has the soup, now it has the noodles too | a noodle whirl winds round it; shape: a bowl |
| 5 | Ice Cream | Frost Jab | licks it, the front half of it freezes | ice snaps shut on its head and pops off; shape: an ice cube with a tail |
| 6 | Hot Sauce | Pepper Burst | one drop spreads in it like ink | boils, whistles, steam out of the ears; shape: a kettle |
| 7 | Sushi | Blade Roll | the salmon swims round inside it, delighted | two clean cuts, it is in three pieces, runs together again; shape: an aquarium |
| 8 | Pizza | Cheese Wall | wears it as a sun hat | cheese drips and sets into a golden plate; shape: a very round one |
| 9 | Energy Soda | Sugar Rush | it is the soda now | bubbles from below to above, shakes; do not open it; shape: a can |
| 10 | Dragon Fruit | Dragon Breath | reads the name twice, sits up very straight | burps a curl of pink fire, puts it out itself, gets a shock; shape: a real dragon |

Lucky Taco (from the pack, no power): a four-leaf clover grows out of its head. It waters it, with itself.

**Combo unlock (45 frames): it curls into a bowl, the foods drop in, plop, plop 1-14, it closes over them at 15, turns like the drum of a washing machine, they knock against the inside 16-30, everything stands still, one drop falls 31-33, and a wave rolls out under everything with the effect on it 34-45.**

| Combo | Foods | What it does | Effect |
|---|---|---|---|
| Street Feast | Taco, Noodles | is the soup of the day | a night market lights up, plates land in a ring |
| Sweet Slip | Banana, Ice Cream | goes down the slide; is the slide; goes down itself | a frozen banana slide carries it round |
| Snack Box | Bread Crumb, Taco, Banana | sits in the lunch box; the lunch box leaks | a box of light bursts open full of snacks |
| Spicy Taco | Taco, Hot Sauce | runs after it to put it out, gets lapped | a burning taco races round it |
| Fire Roll | Hot Sauce, Sushi | turns into steam, comes back as rain | a black and red wheel of fire |
| Party Night | Pizza, Energy Soda | is the punch bowl, everybody dances round it | coloured spots, notes and confetti on the beat |
| Tropical Inferno | Banana, Dragon Fruit | lies round the volcano as a lagoon, sunglasses on | a volcano with palms erupts under it |

**Status effects (animation of the body, then the effect):**

| Status | Body | Effect |
|---|---|---|
| Burn | looks at the flame on its back; it is water; how does that work? | flames on its back, smoke above |
| Stun | its eyes float round inside its head | drops circle its head |
| Shield | rolls up small, breathes out | it hides inside one perfect drop |
| Heal | dunks its head in itself, comes up fresh | plus signs rise in a ring of light |
| Boost | it bubbles, from the tail up to the crest | arrows climb round it and its core burns |
| Cleanse | wrings itself out like a cloth, dirt drips out at the bottom | a wave washes the flames off, they hiss out |

## 7. How to make the images
Every prompt is complete: paste one, get one image. Save each picture in `images/` with the name in [RESOURCES.md](RESOURCES.md), for example `017_Stage3_Frozen.png`.
1. **Normal look first (section 8).** These prompts need no reference picture. Start with the Apex, choose the one you love, then attach it as image 1 for the Grown, Baby and Egg and add: "The same creature family as image 1."
2. Fix one thing per message, for example: "Make the sail fin twice as tall. Keep everything else identical."
3. **Water, but solid.** If the picture is too see-through, or nothing but splashes, write: "Make the body solid and glossy like thick blue glass with a clear outline. Keep everything else identical." A body one can see through cannot be turned into a model.
4. **Then the mutations (section 9).** Attach your finished normal picture of the same stage as image 1. This keeps it the same creature in all ten.
5. When you love one, paste this in the same chat to get the picture I build from. Its name ends in `_Clean`:

> Show exactly this creature again as a model sheet for a 3D artist: three-quarter view from the front, head raised, the whole body laid out behind it in one wide open S-curve in which no part covers or touches another, both side fins spread, mouth closed. Keep every shape, ornament, colour and surface pattern identical. Show only the solid, not see-through creature with empty space around it: no other animals, no vessel, no detached pieces, no pearl, splashes, drops, bubbles, beams, mist or floor effects. Even neutral studio light, plain mid-grey background.

(For an egg, replace the pose words with "upright on a plain floor".) The pearl gets a picture of its own: "Show only the pearl of image 1, large, nothing else, plain mid-grey background."

## 8. Normal look

**Egg: Raindrop**
> Design a creature egg for a video game, the egg of a water dragon. One single gigantic raindrop, as tall as a child, round and heavy at the bottom, one curled tip at the top, glossy like thick blue glass, foam-white shine on one side. It has fallen from the sky, and stopped a hand's breadth above the ground, because it has changed its mind. Under it, on the wet cobbles, a small mint-coloured ring of light is already waiting, like a target. Small drops are running up its skin instead of down. Deep inside curls a little dark shape with two wide open, worried eyes that are looking down. In its chest shines a white point like a pearl, the brightest point. Next to it stands a water strider, a thin little insect in a lifeguard's shirt, with a whistle and a tiny rubber ring, his arms wide open: jump, I have got you. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong mint and white rim light, deep river blue background.

*Animation and VFX:* The drop sinks a finger's breadth. The strider nods to it. It shoots up by a whole metre. The strider sits down, and unpacks his sandwiches. He has got time.

**Baby: Dripling**
> Design a baby water dragon for a video game. Cute and funny. A short, chubby eel, river blue, glossy as glass, foam-white tummy, stubby fins, gigantic shining eyes, and on its forehead stands one round drop like a tiny crown. It has crawled into a glass vase, a tall, thin, curly one, and it fits into it exactly, to the last curl: it is the vase now. Only its head looks out at the top, squeezed, cheeks round, and the flowers that were in there are sitting on its head. It is very surprised. It is very proud. Behind it, in a row on the shelf, stand all the things in which it has already been today, and each of them is wet: a boot, a trumpet, a teapot, a hot-water bottle, a trombone. The water strider with the whistle has got hold of its fin with both hands and is pulling. The drop on its forehead, white and mint, is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong mint and white rim light, deep river blue background.

*Animation and VFX:* He pulls. Plop! It is out! And it still has got the shape of the vase. It looks down at itself. It looks at the trombone again.

**Grown: Brookwyrm**
> Design a young water dragon for a video game. Clever and dangerous. A slim, fast river serpent of clear blue water, solid and glossy like glass, with foam along its edges, a pointed crest, two wide side fins like blades of water, comes shooting down a flight of stairs in a ruined tower, and it is a rapid: at each step it breaks, white, and is whole again. Barrels, chairs and a very surprised knight in armour are being swept along on its back. Its throat glows, one sees the pearl shine through. Its narrow mint-coloured eyes are fixed on the enemy, and it is smiling. On the tip of its crest, quite alone in all the roaring, hangs one large round drop, trembling, white, the brightest point, and everything round it seems to stand still. Low three-quarter view, dynamic pose, the whole body from the head to the tip of the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong mint and white rim light, deep river blue background.

*Animation and VFX:* The enemy has shut the door and is holding it from inside with his whole weight. He breathes out. It is quiet. He looks down. Under the door, very slowly, comes a smile.

**Apex: Dewdrake**
> Design a great water dragon for a video game, the key art of a final boss pet. Gigantic, noble and overwhelming. A river has stood up. Out of a valley, whose bed lies empty behind it with all the boats sitting crooked on the ground, rises a serpent dragon as tall as the mountains, river blue, deep and glossy like glass, waterfalls run off it on all sides, foam is its mane. On its head a high crest like a breaking wave, two side fins as wide as bays, on its back an immense sail fin, thin, mint shining, with the evening sun behind it, ribs like the masts of a ship. Its long body winds round three hills. Its eyes are calm and very old. Under its chin floats a pearl, as large as a house, pure white, the first drop that it ever was, the brightest point, and all of the rain in the sky is hanging still in the air round it, a million drops, and in each of them it can be seen, tiny. On the edge of the crest stands a small water strider with a whistle. Low camera looking up, three-quarter view, head, sail fin and the whole winding body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong mint and white rim light, deep river blue background.

*Animation and VFX:* The strider looks down. It is a very long way. For the first time he is the one who does not dare. The dragon opens one fin, far below. Jump, says its look, I have got you.

## 9. Mutations
The creature gets the mutation from its first serving of the food, or from a lucky roll. It keeps the mutation and the power, and the mutation grows with it. Each one has a shared set of moves, colours and a gain moment, and then its own look and its own animation at every stage.

| # | Mutation | Food | Power from that food | Idea |
|---|---|---|---|---|
| 1 | Overgrown | Bread Crumb | Crumb Toss | The garden hose. It has been lying in the grass since spring. Everybody thought that it was a hose. |
| 2 | Gilded | Taco | Shell Up | The wishing well. Four million coins, four million wishes. It is a bit behind with them. |
| 3 | Toxic | Banana | Slip Kick | The washing-up. It has been standing there for three weeks. It has started to have opinions. |
| 4 | Ancient | Noodles | Slurp | The monster of the lake. Everybody has seen it. There are four thousand photographs, and it is blurred in every one. |
| 5 | Frozen | Ice Cream | Frost Jab | The bobsleigh run. It is the run. One goes in at the front, and nobody has told it where one comes out. |
| 6 | Mecha | Hot Sauce | Pepper Burst | The fire brigade. It comes at once. It comes for candles too. Somebody's birthday is over. |
| 7 | Voidtouched | Sushi | Blade Roll | The puddle that was not there yesterday. A pair of boots jumped into it. One has come back up. |
| 8 | Cosmic | Pizza | Cheese Wall | Somebody knocked over a glass of milk. That was thirteen billion years ago. It has never been wiped up. |
| 9 | Prismatic | Energy Soda | Sugar Rush | Rush hour in the coral reef. Everybody has got the right of way. Everybody is in yellow, red, blue, and late. |
| 10 | Celestial | Dragon Fruit | Dragon Breath | It is supposed to rain. It is holding it in until everybody has got home. |

### 9.1 Overgrown (Bread Crumb)
**The garden hose. It has been lying in the grass since spring. Everybody thought that it was a hose.**

**Colours:** hose green #35A84A, leaf #7CCB3F, glow lime #CBFF3F, brass #D8A33A, tomato red #F0452F.

**Everyday moves:** Idle: has a kink; nobody knows where. Walk: gets caught on every corner of the house. Run: somebody has turned the tap right up. Eat: tomatoes, still warm from the sun; says it was the snails.

**Moment it gains the mutation (30 frames):** It lies down in the sun, only for a minute; grass grows over it (1-12); beans climb up it, a pumpkin settles down on its tummy; far away somebody turns a squeaking tap; it gets a tickle in the tail, a bump runs through it, from back to front, larger, larger (13-18), its cheeks; its eyes; a brass nozzle on its nose, click: PFFFFT, seven metres straight up, it is whipping round the garden, everything blossoms at once (19-30).

**Its powers:** Splash Shot becomes the hard jet, setting number four. The enemy is standing among the roses now, and up to his neck, and he is flowering. Crumb Toss and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its outline, one big drop, round and heavy at the bottom with one pointed tip at the top, and change the rest as described. The shell is a big drop, wound from bottom to top out of green garden hose, glossy, neat, coil upon coil, the tip is a brass nozzle that points up. Beans are climbing up it, red tomatoes hang on it, daisies grow from the gaps. Between two coils there is one drop of glow lime light, the brightest point, and behind it one eye that is pretending to be a hole. The nozzle is dripping. It stands on a perfect lawn. In front of it stands a garden gnome with a red cap and a wheelbarrow, chipped at the nose, he has a tiny pair of shears in his hand, he had only wanted to tidy up here. Now he is holding quite still. He is good at that. It is his profession. But a bead of sweat is running down his plaster cheek, because the hose has just breathed. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* The gnome looks straight ahead. The egg looks straight ahead. Whoever moves first has lost. A bee lands on the gnome's nose. Hatch: somewhere the tap squeaks. The coils swell, fast, faster, they whirl apart, and on the jet, right at the top, sits the baby with a tomato in its mouth. The gnome is still standing there. Only his cap is gone.

**Baby**
> Redesign the baby in image 1. Keep it a short chubby eel with a big round head, enormous eyes, two stubby side fins, a small tail fin and one round drop-shaped piece standing up on its forehead, and change the rest as described. Cute and funny. The baby is a very short piece of garden hose with very big feelings. A chubby green rubber eel with a stripe, two bean leaves for fins, the drop on its forehead is a bright red tomato, the mouth a little brass nozzle. It wants to water the flowers. It has practised. In front of it stands a single tiny daisy, and it is taking aim with one eye shut, tongue out, very serious. Something is wrong: nothing is coming. It has got a kink. It has tied itself in a knot in the middle and has not noticed, and behind the knot everything is piling up, it is already round as a ball there, a balloon, a pumpkin, it is creaking. The gnome has seen it. He has pushed his wheelbarrow over himself as a roof. The lime light of the water behind the knot, about to burst, is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* It bends down and looks into its own nozzle. Hm. The knot goes: plop. When the mist has cleared, the garden is a jungle. The daisy has got a drop on it. Exactly one. It is very satisfied with itself.

**Grown**
> Redesign the young serpent in image 1. Keep it a slim, fast serpent without legs, with a raised neck, a pointed crest, two wide side fins behind its head and a tail fin, and change the rest as described. Clever and dangerous. It hears it when somebody walks across the lawn. A long, slim serpent of green rubber and braided vines bursts out of a trimmed lawn, tearing it open like a seam from one end to the other, clods, daisies, croquet hoops flying. Its scales are leaves, its side fins two rotating lawn sprinklers with brass arms, scattering curved blades of water. The crest is a fan of shears and bean poles, the tail cracks like a whip, and a row of garden gnomes jumps up behind it from the flower bed with rakes, not a trace of plaster on their faces any longer. Its head is a brass spray gun with teeth, the dial just clicks from MIST to STONE, and in the throat it is seething, glow lime, the brightest point. In front of it, on one leg, in the middle of the lawn, stands the enemy. KEEP OFF THE GRASS, it says beside him. Low three-quarter view, dynamic pose, the whole body from the head to the tip of the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* He puts the other foot down, extremely carefully. It crunches. A daisy. The drop on the nozzle swells. All the gnomes breathe in.

**Apex**
> Redesign the great serpent in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic dragon serpent without legs, with a tall crest on its head, two wide side fins, an immense sail fin on its back, a long winding body and one round shining pearl floating under its chin, and change the rest as described. Huge and overwhelming. There was once a garden where it had not rained for a hundred years, and someone who still went out with the can every evening. Now look. A green dragon towers over a landscape that is one single garden, up to the clouds, its long body of living vines, as thick as avenues, winds over hills of roses, cabbages as large as houses, pumpkins like domes. The crest is a fountain of beanstalks, the side fins are giant leaves, and through the veins of the sail fin, as large as a cathedral window, water runs, lime green against the light. From its open mouth, from a brass nozzle, worn smooth, falls no jet, there falls a fine, soft, warm rain over everything. Under its chin floats a drop of glowing lime, as large as a pond, the brightest point, all life is in it. And between its coils, on a small round patch of lawn, stands a garden gnome, the paint washed off him, moss for a beard, a tiny dented watering can in his hand. It is empty. He is just on his way to fetch some more. Low camera looking up, three-quarter view, head, sail fin and the whole winding body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* Every evening he comes, every evening he tips it out over the tip of its tail: so, there you are, my little one. It is one thimbleful. It holds very still for that. It has drunk oceans, but it is waiting for this. This evening he cannot lift the can. The gigantic nozzle bends down and fills it, drop by drop. And holds the handle with him. Then somebody walks over the lawn: the enemy.


### 9.2 Gilded (Taco)
**The wishing well. Four million coins, four million wishes. It is a bit behind with them.**

**Colours:** wish gold #FFCB3D, copper green #3E8F7C, deep velvet #6B1733, cream marble #FFF1D6, sapphire #2556C9.

**Everyday moves:** Idle: goes through the files. Walk: clinks. Run: loses small change; goes back for it. Eat: bites on it to see whether it is real.

**Moment it gains the mutation (30 frames):** Plink: a coin hits it on the head and sinks (1-12); it looks down at itself; there it lies, in its tummy, shining; somebody whispers: I wish for a pony; it looks round: me? Plink, plink, plink, it rains gold, a rim of marble grows up round it, a little roof, a bucket (13-18), it glitters from top to bottom; it puts on a pair of golden glasses, takes out a very long list and a pen: a pony, it writes. Next, please (19-30).

**Its powers:** Splash Shot becomes a jackpot. All the coins at once. Each of them has got a wish on it, and most of them wish that he would go away. Shell Up and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its outline, one big drop, round and heavy at the bottom with one pointed tip at the top, and change the rest as described. The shell is a big drop made of polished gold coins, overlapping like scales, all with different heads on them, and the heads are talking to one another. The tip at the top is a little pointed roof with a crank and a bucket. It rests in a rim of cream-coloured marble with copper-green moss. Between two coins falls a beam of warm golden light, the brightest point, and in it a sapphire-blue eye with a tiny magnifying glass. A slot is there, polished by many fingers: WISHES HERE. In front of it stands a magpie in a waistcoat, with a sack on her back on which it says NOTHING, and in her beak she has got a coin on a string. She is lowering it, very slowly, into the slot. She has been doing this for two years. Every time she pulls the string up, there is another coin hanging on it. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet blue background.

*Animation and VFX:* She lowers it. She waits. She pulls. This time there is a small note on the string. DEAR MAGPIE, it says. She looks to the left. To the right. She reads on. Hatch: all the heads on the coins call out: heads! The shell flips up like a coin, turns, turns, everyone looks up, and the baby lands in the bucket. It has also got a list.

**Baby**
> Redesign the baby in image 1. Keep it a short chubby eel with a big round head, enormous eyes, two stubby side fins, a small tail fin and one round drop-shaped piece standing up on its forehead, and change the rest as described. Cute and funny. The baby grants wishes, and it is doing it exactly as it was told. A chubby little eel, plated with gold coins, a copper-green tummy, the drop on its forehead is a golden bell, small round glasses, a pen behind its fin. Somebody had thrown in a coin and said: I wish I had a big, fat pony. It has thought about it for a long time. Then it did it. In front of it, filling the entire yard, stands the pony, as wide as it is long, round, golden, very contented, on four tiny legs, the house has got a pony-shaped hole. It is ticking it off on the list, tongue between its teeth. The next line says: I WISH GRANDMA COULD FLY. The magpie has looked over its shoulder and is just slowly putting her wings over her eyes. The golden bell on its forehead, ringing, is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet blue background.

*Animation and VFX:* Grandma flies by. She has her handbag with her. She has never been so happy! The baby waves. She does not know how to land; nobody had wished for that. It writes it down as a note.

**Grown**
> Redesign the young serpent in image 1. Keep it a slim, fast serpent without legs, with a raised neck, a pointed crest, two wide side fins behind its head and a tail fin, and change the rest as described. Clever and dangerous. The wishes that people made when they were angry are lying right at the bottom. It has now got to those. A slim serpent of gold bursts from a marble well at midnight, coins are its scales, thousands, with edges ground sharp, they stand up along its back with a rattle, the side fins are fans of gold bars, crest like a crown of a bad king. The well roof is hanging on its neck like a collar, the bucket on its chain whirls round it as a flail. Behind it a tidal wave of money is breaking over the square, cars, statues, lamp posts are gilded in the middle of falling. It holds a list in the tip of its tail, on which one line has been underlined three times, and looks over the edge of its glasses at the enemy. The single coin that it has balanced on its crest, blazing gold, just about to tip, is the brightest point. The magpie is holding on to the bucket with sparkling eyes. Low three-quarter view, dynamic pose, the whole body from the head to the tip of the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet blue background.

*Animation and VFX:* Heads, says the enemy, trembling. The coin turns. It falls. It is standing on its edge. So, says the serpent, and pushes up its glasses: both, then.

**Apex**
> Redesign the great serpent in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic dragon serpent without legs, with a tall crest on its head, two wide side fins, an immense sail fin on its back, a long winding body and one round shining pearl floating under its chin, and change the rest as described. Huge and overwhelming. Who throws a coin into the well of all wells gets no answer. It is not that it does not hear. It has kept each one. On a mountain of gold, which is as high as the night, lies a golden dragon, scale upon scale coins of all lands and all times, worn thin, some are buttons, some are only stones that a child had painted. The crest is a crown of fountains, the side fins hang like curtains of gold chain, the sail fin is a sheet of beaten gold as large as a harbour, in it, engraved, tiny, line by line, four million wishes. Most of them have been ticked off. The long body runs down into a marble basin that is as large as a lake, sapphire-blue, and at the bottom it glitters like a second sky. Under its chin floats a globe of light, warm gold, all the wishes that have not come true yet, the brightest point. At the edge of the basin sits an old magpie with grey feathers, the sack beside her, empty, turned inside out. In her beak is a coin, a very shiny one. It is the first she ever stole. She has never let go of it. Low camera looking up, three-quarter view, head, sail fin and the whole winding body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet blue background.

*Animation and VFX:* She lets it fall. Plink. She does not say anything. It bends down, waits, takes the glasses off. In two years, or was it two hundred, she has never asked for anything. Oh, that, she says, I only wanted you to have somebody who brings you something. It looks for the line in its list for a long time. Then it writes it in itself, right at the top, and ticks it off. Then plink: it is a trouser button. The enemy whistles.


### 9.3 Toxic (Banana)
**The washing-up. It has been standing there for three weeks. It has started to have opinions.**

**Colours:** suds lime #B8FF2B, mould violet #8B45D6, plate white #EFF3E6, greasy olive #66702E, sink black #14171B.

**Everyday moves:** Idle: a bubble comes up; blop. Walk: piled up; do not touch. Run: something has slipped at the bottom. Eat: from its own plate; the one from the week before last.

**Moment it gains the mutation (30 frames):** Somebody puts a cup on its back: only for now (1-12); a plate on the cup; a pan; soak it, says somebody; three weeks go by, day, night, day, night; it has started to bubble; it is lime green, it has fur, the fur is violet (13-18); a fork moves; the lid of a pot goes up, slowly, two eyes: good evening, it says. We have talked about it. It is your turn (19-30).

**Its powers:** Splash Shot becomes the water from the bottom of the sink. It is lukewarm. There is something soft in it. Slip Kick and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its outline, one big drop, round and heavy at the bottom with one pointed tip at the top, and change the rest as described. The shell is a big drop of piled-up dirty dishes, plates, cups, pans, forks, stuck together with thick lime-green slime, the tip at the top is a turned-over funnel with a spoon in it. Fluffy violet spots grow on it, with small friendly faces, one has got a hat. Bubbles rise, lime green, glowing, and where the largest one is just swelling up between two plates, it shines from inside, the brightest point, and in it an eye floats past. It is standing in a sink, the tap is dripping, plop, plop. On the edge stands a small yellow sponge with a green rough back, sleeves rolled up, a peg on his nose. He is new. It is his first day. He had been told: just a few cups. Behind him, on a hook, hang the sponges that were here before him. They have waved to him. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* He dips one toe in. The toe comes out fluffy. It says hello. Hatch: the bottom plate slips. All of it slips. It takes a very long time and is very loud, and at the end, quite quietly, one lid turns on the floor, wowowowow; and under it is the baby, burps a bubble, and in the bubble floats a pea.

**Baby**
> Redesign the baby in image 1. Keep it a short chubby eel with a big round head, enormous eyes, two stubby side fins, a small tail fin and one round drop-shaped piece standing up on its forehead, and change the rest as described. Cute and funny. The baby has cooked. For us! All by itself! A chubby little eel of shining lime slime, one violet furry patch as a fringe, the drop on its forehead is a soap bubble with a pea in it, a chequered tea towel round its tummy. It is standing on tiptoe on its tail behind a table with a candle and is holding out a plate to us with both fins. What is on it is alive. It has got arms, and it is holding on to the edge of the plate and is looking at us, just as frightened as we are. Round it the kitchen: the ceiling is dripping, the pan has a hole in it, the hole has a hole in it, the wallpaper has gone to live somewhere else. The baby is beaming, it has put a leaf of parsley on top. The sponge is behind it, shaking his head at us slowly, two large eyes: say that you have already eaten. The lime bubble on its forehead is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* We take a spoon. The food takes a spoon too. We look at each other, deep into each other's eyes. In the end the four of us order a pizza.

**Grown**
> Redesign the young serpent in image 1. Keep it a slim, fast serpent without legs, with a raised neck, a pointed crest, two wide side fins behind its head and a tail fin, and change the rest as described. Clever and dangerous. Whose turn is it? A slim serpent of foaming lime water shoots out of a drain, carrying the washing-up of an entire street: plates spin round it, razor-thin, white, chipped, a saw of porcelain, knives and forks stand up along its back as spines, clinking, its side fins are two enormous frying pans, burnt black, the crest is a fan of ladles. Violet mould grows wherever it touches the wall, blossoms, giggles. The tail is a chain with a plug on it, hissing through the air. Between its jaws, on which grease is dripping, thick lime foam is boiling up, glowing, the brightest point. The enemy is standing at the kitchen door, he is wearing an apron, in his hand is a tea towel, somebody has pressed it into it. The sponge, two stripes of ketchup under his eyes, rides on the first plate like a surfer. Low three-quarter view, dynamic pose, the whole body from the head to the tip of the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* I did it yesterday, says the enemy. Everything stops. All the plates turn round to him. Out of the depths of the drain comes the plan with the names on it, wet, stuck together, but readable. His name. His name. His name.

**Apex**
> Redesign the great serpent in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic dragon serpent without legs, with a tall crest on its head, two wide side fins, an immense sail fin on its back, a long winding body and one round shining pearl floating under its chin, and change the rest as described. Huge and overwhelming. If nobody ever does it, it ends like this. Above a drowned city stands a dragon of dirty dishes, towers of plates as high as mountains, leaning, groaning, held together by lime slime, that runs down over them as glaciers do. Bathtubs, pots as large as gasworks, ladles like cranes. The crest is a crown of forks, the side fins are two pan lids as large as squares, violet woods of mould grow in its coils, with lights in them, whole villages of fluffy little beings that have a mayor. The sail fin is one single, trembling, iridescent skin of soap, lime and violet, it stretches from tower to tower. Under its chin hangs, about to fall, a drop of washing-up liquid, luminous, pure, the only clean thing in this world, the brightest point. Before it, at the very bottom, on the edge of a cup, stands a sponge. He is quite worn, only half as large, with a hole through the middle. He is looking up. He is rolling up his sleeves. Low camera looking up, three-quarter view, head, sail fin and the whole winding body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* He starts with a teaspoon. He dries it. He lays it on one side. It shines. The dragon looks at the teaspoon for a long time, it sees itself in it: so that is what I look like? Somebody takes the second spoon. It is one of the fluffy ones. Then the mayor. In the morning there is a kitchen there, one single plate is still left. It is the enemy's. He says he will do it later.


### 9.4 Ancient (Noodles)
**The monster of the lake. Everybody has seen it. There are four thousand photographs, and it is blurred in every one.**

**Colours:** loch slate #4B6470, peat brown #4A3524, rune aqua #48F0DC, heather #A184B8, mist cream #EDE7D6.

**Everyday moves:** Idle: three humps; it could also be a log. Walk: a wave without a boat. Run: is gone when one looks. Eat: takes the sandwiches from the tourists' boat; from below.

**Moment it gains the mutation (30 frames):** Mist falls; water rises, black, quite smooth (1-12); it goes under; one bubble; a hump; a second one, far too far away from the first; a third; water weed hangs over its eyes, old signs glow under it (13-18), it lifts its long neck out of the fog, thousand years old, water runs off it; click, goes somebody; it was just blinking; it asks whether we can do it again (19-30).

**Its powers:** Splash Shot becomes a wave out of nowhere, on a day without wind. In the newspaper it says: swamp gas. Slurp and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its outline, one big drop, round and heavy at the bottom with one pointed tip at the top, and change the rest as described. The shell is a big drop of dark, wet slate, smooth from the waves, with peat and water weed hanging on it, and an old spiral serpent has been scratched into it, winding round it to the very tip. The scratches glow aqua, and in the eye of the serpent the light collects, the brightest point; it has just blinked. The egg stands on a pebble beach by a black lake, mist, heather on the hills. A telescope, a folding stool, forty thermos flasks. In the middle of it all sits an old otter with a deerstalker hat and a camera with an extremely long lens, and he is staring out at the lake without moving, for thirty-one years. He is leaning his back comfortably against something. Against the egg. He has knitted it a little cover, since it was so cold at his back. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* There! He jumps up! A ripple! Click, click, click! It was a duck. He sits down again and leans back. The egg moves a little to the side for him. Hatch: crack, behind his back. Ssh, he says, not now. Something wet looks over his shoulder at the lake too, very interested. What are we looking for?

**Baby**
> Redesign the baby in image 1. Keep it a short chubby eel with a big round head, enormous eyes, two stubby side fins, a small tail fin and one round drop-shaped piece standing up on its forehead, and change the rest as described. Cute and funny. The baby would love to be in a photograph. A chubby small eel, slate grey with aqua spirals on its sides, a fringe of water weed, the drop on its forehead is a round pebble with a rune, and it has made itself pretty: a bow of heather, the weed combed to the side. It is standing on a stone in the shallow water, right in front of the camera, and it is showing its best side, chin up, teeth, a fin on its hip. All round it on a washing line hang the pictures that have already been taken: a blur with a bow. A blur from the left. A thumb. An extremely sharp duck. It has sneezed each time. The old otter is looking through his lens in another direction, he is waving it to one side with his paw, you are standing in the picture, little one. The aqua light of the rune on its forehead is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* He turns round. He sees it. He takes off his hat. Slowly, very slowly, he lifts the camera. It holds its breath, it holds it, it goes blue. Click. There is a finger in front of the lens. It is his.

**Grown**
> Redesign the young serpent in image 1. Keep it a slim, fast serpent without legs, with a raised neck, a pointed crest, two wide side fins behind its head and a tail fin, and change the rest as described. Clever and dangerous. Nobody has ever got a sharp picture of it, because nobody has ever had the time to focus. A slim, ancient serpent shoots out of a black lake through a rowing boat, slate scales, wet, sharp as splinters, in them carved spirals and knots glowing aqua, water weed streams from its crest like the hair of a warrior, side fins like torn sails, with holes in them from old storms. Its body rises out of the water in arches, one, two, three, like the arches of a bridge, and under each one a sunken ship is hanging in the net. A storm tower of mist turns above it. Tourists, tripods, a postcard stand fly through the air. Its eyes, aqua, narrow, are looking straight into the camera, out of its open mouth breaks a white-aqua light like a flash, the brightest point, in which everything stands quite still, for the length of one picture. The otter in his boat, hat on the back of his head: click. Low three-quarter view, dynamic pose, the whole body from the head to the tip of the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* The enemy holds his arms in front of his face. Smile, says the depth. Flash. Afterwards the lake is lying there smooth as a mirror. On the picture there is a very sharp serpent. The enemy is blurred. He has been so ever since.

**Apex**
> Redesign the great serpent in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic dragon serpent without legs, with a tall crest on its head, two wide side fins, an immense sail fin on its back, a long winding body and one round shining pearl floating under its chin, and change the rest as described. Huge and overwhelming. It is not hiding. It has been waiting for somebody to ask it whether they may. From a lake that is deeper than the sea rises a dragon out of the oldest of all stories, slate, peat, heather growing on its shoulders in whole hills, castle ruins stand on its humps, one had thought them to be islands. On its flanks are cut knots and serpents, higher than houses, glowing aqua, and the light runs through them like a slow river. The crest is a circle of antlers of black bog oak, the side fins lie on both shores, the sail fin rises from the mist like a mountain ridge with a waterfall. Its neck bends down, a long way, right down, to a rowing boat, as small as a leaf. The eyes are large, dark, a bit shy. Under its chin floats a pearl, aqua and white, in which one sees a thousand years of evenings, the brightest point. In the boat stands an old otter in a hat, quite white round the muzzle. It is as sharp as anything. He has got the camera in his hand. For fifty years. The lens cap is off. Low camera looking up, three-quarter view, head, sail fin and the whole winding body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* His finger is on the button. He looks through it. He looks over the top of it. Then he puts the camera down on the bottom of the boat. He would only have been busy with the picture. He moves over on his bench, pours out two cups. So, he says, how have you been? At home there is one photograph on the wall, an empty lake, two cups. The next day the enemy is standing on the shore with a very big net.


### 9.5 Frozen (Ice Cream)
**The bobsleigh run. It is the run. One goes in at the front, and nobody has told it where one comes out.**

**Colours:** track ice #A9E6FF, midnight #0F2A66, bob red #FF3B4E, timing yellow #FFE04A, powder #FFFFFF.

**Everyday moves:** Idle: is being resurfaced. Walk: leans into the bend. Run: 0.01 seconds ahead of itself. Eat: opens wide at the start; four gentlemen in a boat; swallow; a new track record.

**Moment it gains the mutation (30 frames):** A cold wind; its back freezes, smooth as glass (1-12); it wants to turn round, goes into a bend; and into another; it is one single bend now, blue, steep, polished; edges of snow grow up its sides, small lamps along them (13-18), numbers on its belly, a red light on its forehead; beep; beep; beep; it looks back over its shoulder; from up there, behind it, comes a very thin aaaaah; BEEEP (19-30).

**Its powers:** Splash Shot becomes a four-man bob. Empty. The four are still running after it. Frost Jab and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its outline, one big drop, round and heavy at the bottom with one pointed tip at the top, and change the rest as described. The shell is a big drop of clear blue ice, and through it, from the tip down to the foot, winds a bobsleigh run in tight bends, carved in, with tiny lamps along it, banners, little flags. The tip is a small starting hut with an icicle roof. In the lowest bend glows a light, white-cyan, the brightest point, it is circling, always round and round, there something is lying curled up and is dreaming that it is fast. It stands in deep snow by night, floodlights. At the top, in front of the hut, stand four lemmings in much too tight racing suits and helmets with a red bob that is a shoe. They have been pushing it to and fro for a long time to get going, very seriously: hup, hup, hup. They are lemmings. They are the only ones who have ever read the sign that says DANGER and said: oh good. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Hup, hup, HUP! All four jump in. The shoe stays where it is. They look straight ahead, in the racing position. Hatch: the egg lets go. It has always wanted to. The whole drop tips over to the front, turns into a slope, a run, a curve, and the shoe shoots off with a loud wheee, and the wheee is the baby, it is sitting right at the front, and it has got a helmet on.

**Baby**
> Redesign the baby in image 1. Keep it a short chubby eel with a big round head, enormous eyes, two stubby side fins, a small tail fin and one round drop-shaped piece standing up on its forehead, and change the rest as described. Cute and funny. The baby is a bobsleigh run for beginners. A chubby little eel of smooth blue ice, with a snowy fringe, along its back runs a groove with tiny lamps left and right, the drop on its forehead is a red start light, on its tummy hangs a number: 1, written by itself. It is lying on a very small hill in the best bend that it can do. It is a bit wobbly. It is keeping its eyes shut tight, to concentrate, and stretching its tail into the air: that is the jump at the end. It had not planned one, but one was wished for. Over it hang the four lemmings in the air in their shoe, arms up, mouths wide open, scarves standing straight up, one is upside down, and all are shouting the same thing: AGAIN! Before it, a snowdrift with eleven lemming-shaped holes. The red-and-white light on its forehead is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Plop, plop, plop, plop. Four new holes. It opens one eye: how long? The one with the stopwatch digs himself out. He looks at the watch. It is a compass. North, he says. It is over the moon.

**Grown**
> Redesign the young serpent in image 1. Keep it a slim, fast serpent without legs, with a raised neck, a pointed crest, two wide side fins behind its head and a tail fin, and change the rest as described. Clever and dangerous. The bends are where they are waiting for you: fourteen of them, and it can move them. A slim serpent of polished ice shoots down a mountain at night, its body is the run itself, tight steep curves with sharp edges, blue, lit up by floodlights from inside, and it is laying them down in front of the enemy while he is already going, one after another, up over cliffs, upside down through a tunnel of icicles, round a tower. The side fins are two giant blades like skates, showering sparks of ice, the crest a comb of starting flags, frozen stiff. Banners tear, cowbells ring on their own. Its head turns round to us in the last bend, jaws open, that is the finish line: teeth of icicles, over them the clock, 0.01, 0.01, 0.01, and deep in it burns a cold white-cyan light, the brightest point. Behind the enemy, coming closer, in a red bob, crouching low, the four lemmings, visors down. Low three-quarter view, dynamic pose, the whole body from the head to the tip of the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* The enemy is sitting on a tray. He has never asked how he got there. Bend thirteen, says the loudspeaker. The drop on the flag trembles. And now, ladies and gentlemen, we have added one.

**Apex**
> Redesign the great serpent in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic dragon serpent without legs, with a tall crest on its head, two wide side fins, an immense sail fin on its back, a long winding body and one round shining pearl floating under its chin, and change the rest as described. Huge and overwhelming. At the very end of winter there is a run which goes round the whole mountain range, and it goes only uphill. Whoever has ever fallen may ride it. In a night full of northern stars lies a dragon of ice over seven peaks, blue, deep, polished until it shines, in curves like frozen thunder, lamps in endless chains along its flanks, warm yellow, small huts, crowds, steam from a thousand cups. On its head a high crest of icicles like organ pipes, the side fins are two glaciers, and the sail fin is a frozen waterfall, as high as the moon, in it, enclosed in the ice, silver, the lines of all the runs that have ever been ridden. Its eyes are wide and kind. Under its chin floats a ball of light, white and cyan, like the last gate, the brightest point. At the start, quite small, stands a red shoe with new runners. Next to it four old lemmings with crutches, bandages, helmets with dents in. They have got forty-one last places. They have had them framed. Low camera looking up, three-quarter view, head, sail fin and the whole winding body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Hup, says the first one, quite quietly. Hup. They cannot run that fast any more. Then the mountains tilt, very gently, only a little, only for them. The shoe begins to slide. It lays itself into every bend with them. It does not breathe. On the clock is a number, nobody looks at it. AGAIN, call four thin voices. The whole valley is on its feet. The enemy has jumped the queue. He gets the tray.


### 9.6 Mecha (Hot Sauce)
**The fire brigade. It comes at once. It comes for candles too. Somebody's birthday is over.**

**Colours:** engine red #E8212E, siren cyan #2FE4FF, chrome #C9D3DB, hose cream #F3E6C4, asphalt #23272E.

**Everyday moves:** Idle: polishes itself; has one eye on the toaster. Walk: with blue lights, to the kitchen. Run: tatue tata. Eat: blows on it first; for forty minutes; with the big fan.

**Moment it gains the mutation (30 frames):** Somewhere, a very long way off, somebody strikes a match (1-12); its head shoots up; a pole drops out of the sky, it slides down, zzzip, and at the bottom it has boots on, no feet, but boots; red plates snap on to it, chrome, hoses, a ladder unfolds itself from its neck, further, further (13-18), cyan lights, a helmet that is slipping over its eyes: TATUE TATA; it breaks through the door, although it was open: nobody move, where is the candle (19-30).

**Its powers:** Splash Shot becomes the big hose, twelve thousand litres a minute. The enemy was not on fire. Nobody can prove that now. Pepper Burst and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its outline, one big drop, round and heavy at the bottom with one pointed tip at the top, and change the rest as described. The shell is a big drop of riveted engine-red steel, with chrome bands, valves, dials with their needles in the red, the tip is a shiny fireman's helmet with a badge. A small glass window: IN CASE OF EMERGENCY BREAK. Behind it, face pressed flat, eyes gigantic, the baby, and over it turns a cyan warning light, the brightest point, wiuwiuwiu. Cream-coloured hoses lie round it, rolled up with extreme care. It is standing in a fire station with a pole. In front of the glass stands a birthday candle, tiny, pink and white striped, on her head a very small flame, she is holding her hat over it with both hands. She had only wanted to ask whether they had a job here. She did not know what else she could do. She has seen the light turning. The light has seen her. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* She breathes in, she makes her flame as small as possible: a dot. The needle on the dial trembles. She smiles. Hatch: ALARM! The glass breaks from the inside, the ladder shoots out, foam up to the ceiling, twelve hoses at once; then it is quiet; drip; and the baby stands there with its helmet on and salutes. She has got a very small thread of smoke on her head, and is looking at it.

**Baby**
> Redesign the baby in image 1. Keep it a short chubby eel with a big round head, enormous eyes, two stubby side fins, a small tail fin and one round drop-shaped piece standing up on its forehead, and change the rest as described. Cute and funny. The baby has saved a birthday cake. From the candles. A chubby little robot eel of engine-red steel, the drop on its forehead is a cyan siren light, a helmet, yellow boots on its fins, for it had two left over. It is holding the hose like a hero, chest out, and has just turned it off. In front of it is a table, or was: eleven children, their hair hanging straight down, party hats like wet lettuce, and in the middle one plate on which a cake had been. The cake is on the wall. It is sliding down. The baby is saluting: everything under control. Next to the plate stands the little pink candle, dripping, with a towel round her shoulders, and has crossed her arms. The cyan light on its forehead, still turning proudly, is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* The birthday child's lip trembles. The baby looks at the lip. It looks at the cake. It gets something in its throat. It rummages in all its compartments, there are a lot of them, and finds one match. It holds it out to the candle, and turns its own head away, both eyes shut tight. It is so brave.

**Grown**
> Redesign the young serpent in image 1. Keep it a slim, fast serpent without legs, with a raised neck, a pointed crest, two wide side fins behind its head and a tail fin, and change the rest as described. Clever and dangerous. You can hear it from three towns away. That is when you ought to start asking yourself what you have done. A slim, long serpent of red steel and chrome comes tearing round the corner between skyscrapers, on two wheels, each of its body pieces is a fire engine, eight of them, coupled together, tyres smoking, sirens flashing cyan along its flanks. The neck is an extending ladder, rungs like teeth, shooting forward, the side fins are fans of shovels and shields, the crest is a row of helmets, visor down, eyes behind them. Its tail cracks as a fire hose with a brass coupling. Its jaw is a gigantic brass water nozzle, turning, and in it a white-cyan ball of pressed water is gathering, the brightest point. Every traffic light has jumped to green out of respect. The little candle stands on the front bumper, goggles on, her flame bent back by the wind like a flag. Low three-quarter view, dynamic pose, the whole body from the head to the tip of the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* The enemy breathes fire. He is a very big one. All the engines brake. Silence. The jaw opens, the water stops. The candle walks up to him over the asphalt, all by herself. She looks at his flame. Put it away, she says, somebody will get hurt.

**Apex**
> Redesign the great serpent in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic dragon serpent without legs, with a tall crest on its head, two wide side fins, an immense sail fin on its back, a long winding body and one round shining pearl floating under its chin, and change the rest as described. Huge and overwhelming. It has never once been late. Only once, and that is why it never sleeps. A dragon of red steel stands above the roofs of a city by night, so large that whole streets are parked in it: garage doors in its flanks stand open, warm light, hundreds of engines roll in and out, helmets on hooks, bunk beds, boots standing ready. Ladders rise from its back like a forest, the sail fin is spread out of cream-coloured hoses, hung up to dry, as large as a stadium roof, glowing against the smoke. The side fins are two jumping sheets, stretched wide and soft, over whole quarters. On the crest, high up, turns the largest of all the lamps, cyan-white, like a lighthouse, over all the windows, one after another, the brightest point. Under its chin floats a drop of clear water, and in it stands, quite dry, an old little candle, short, there is hardly anything left of her, pink and white, and her flame is no larger than a seed. It is carrying her through the wind like that. It is what it is really here for. Low camera looking up, three-quarter view, head, sail fin and the whole winding body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* All over the world there are fires that nobody needs. And there is one that somebody has got to look after. If I go out, she says. It shakes its giant head. It opens its hatch, inside, at the back, in the dark where nobody is allowed: eleven thousand small candles, on cakes, in lanterns, in windows, all lit from her. She looks for a very long time. Oh, she says. Then there is a smell of burning. It is the enemy, he has got a toaster.


### 9.7 Voidtouched (Sushi)
**The puddle that was not there yesterday. A pair of boots jumped into it. One has come back up.**

**Colours:** puddle black #07070D, wet violet #3A2358, eye magenta #FF2E95, boot yellow #FFD23A, rain grey #7F7A90.

**Everyday moves:** Idle: rings run over it; it is not raining. Walk: is always one step in front of you. Run: from puddle to puddle; one does not see it in between. Eat: whatever is reflected in it.

**Moment it gains the mutation (30 frames):** It looks into its puddle, like every day, and waves; the other one does not wave (1-12); it leans forward; the other one leans back; it puts a fin in, up to the shoulder, one does not feel any bottom; something takes the fin and shakes it, politely (13-18); it is pulled in, quite softly, plop; the puddle is smooth; and then something climbs out at the other side that looks precisely the same, only black, and wet, and it waves now (19-30).

**Its powers:** Splash Shot becomes a puddle that is thrown. It lands under him. He does not get wet. He gets deep. Blade Roll and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its outline, one big drop, round and heavy at the bottom with one pointed tip at the top, and change the rest as described. The shell is a big drop of black water, standing upright, glossy like oil, violet shimmer, and in it everything is reflected, the street, the lamp, the rain, only not us. The tip bends over a little, like a finger that is beckoning. It is standing on a puddle that has no edge. Deep, deep in it, much deeper than the egg is thick, two hot magenta eyes, very far apart, are coming up, the brightest point. A few small things float on the puddle, neatly, in a row: a ball, a hat, an umbrella, a dog lead. In front of it, on the kerb, stands one single yellow rubber boot, a small one, for the left foot, with eyes, and has got a LOST notice in its hand on which it has painted a yellow rubber boot, for the right foot. It has not brought a torch. It is shaking so much that one hears it clatter. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Hello? says the boot. Hello, hello, goes the puddle, a bit lower. Is that you? A ring spreads. Something yellow gleams, quite deep down, for a moment. Hatch: not a sound; the drop falls upward, into the sky, and there where it had stood sits the baby and holds a boot out to him. It is a green one. Size forty-six.

**Baby**
> Redesign the baby in image 1. Keep it a short chubby eel with a big round head, enormous eyes, two stubby side fins, a small tail fin and one round drop-shaped piece standing up on its forehead, and change the rest as described. Cute and funny. The baby finds lost boots, and wants to give them all back. A chubby black eel of shining water, violet at the edges, big round magenta eyes, the drop on its forehead hangs upside down. Only its front half can be seen, it is looking out from a puddle which is not even as deep as a finger, with its elbows on the edge as in a swimming pool. Behind it everything that is being reflected in the puddle is a different sky, with three moons, and somebody very tall is standing there and has got a towel ready for it. It has put a long row of boots on the kerb, by size, all single, polished, and is holding a red one up to the little yellow boot: this one? It has got such hopeful eyes. The yellow boot shakes itself. It has already said no three hundred times. The magenta shine of its eyes on the wet stones is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Its lower lip trembles. It dives. For a long time there is nothing. Then two bubbles, and it pushes up, with all its strength, a bathtub. With feet on. Four! it is beaming.

**Grown**
> Redesign the young serpent in image 1. Keep it a slim, fast serpent without legs, with a raised neck, a pointed crest, two wide side fins behind its head and a tail fin, and change the rest as described. Clever and dangerous. Do not step in it. It has just stepped out of the way of somebody who did. A slim serpent of black water arches from one puddle to the next through a night street in the rain, and in the gap in between it is not there: a neck here, a coil there, the tail across the road from below out of a manhole, and all of it moves together. The surface is like wet varnish, in it neon signs are reflected that do not exist, in a writing that one can almost read. The side fins are torn umbrellas, black, with ribs like claws, the crest is a comb of rain, standing still. Every reflection in every window has turned its head round to us. Its mouth rises under the enemy: he is standing on the surface like on glass, and under him, in the depth, it opens, very large, ring in ring, and in there burns a hot magenta light, the brightest point. A yellow boot is hopping toward him along the kerb, waving its arms. Low three-quarter view, dynamic pose, the whole body from the head to the tip of the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The enemy does not move. As long as he does not move, he is not going to sink in. He knows it. It knows it. A drop hangs from the gutter over him. It swells. It is going to fall into the puddle, and then there will be a ring.

**Apex**
> Redesign the great serpent in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic dragon serpent without legs, with a tall crest on its head, two wide side fins, an immense sail fin on its back, a long winding body and one round shining pearl floating under its chin, and change the rest as described. Huge and overwhelming. Underneath every city lies the same city, upside down, and it is raining there as well. In the evening one sees it, if the street is wet. A black dragon fills the night from the asphalt up to the clouds, and precisely the same down again, in the wet square in front of it, only there it is lifting its head at a different time. Its body is deep water, one looks into it as into a well, and down there windows burn, trams run, people walk along the ceiling, tiny, with umbrellas. The crest is of black umbrellas, hundreds, opening like a flower, the side fins hang as curtains of rain, the sail fin is the shimmer of oil on water, violet, magenta, as large as a district. Its eyes are two magenta traffic lights in the fog. Under its chin hangs a black pearl with a burning magenta rim, the brightest point, it is the one puddle where it all began. And on the kerb, small, stands a yellow boot, cracked, faded, in the hundredth autumn. The notice has long since become unreadable. Low camera looking up, three-quarter view, head, sail fin and the whole winding body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The dragon bends down. It opens its mouth, very carefully, like somebody who has practised it, and on the tip of its tongue lies something. Yellow. Right foot. It has been grown out of for ages, it has moss in it, and a small fish. The two of them stand side by side. Neither says a word. After a while they splash about in it a bit, left, right, left. The puddle laughs, very deep. Then the enemy jumps in with both feet, to show off.


### 9.8 Cosmic (Pizza)
**Somebody knocked over a glass of milk. That was thirteen billion years ago. It has never been wiped up.**

**Colours:** milk white #F7FAFF, space navy #0D1240, star cyan #66E4FF, cookie brown #B9773E, nebula rose #E48BD6.

**Everyday moves:** Idle: runs slowly over the edge of the table. Walk: leaves a trail; the trail has planets. Run: a comet with a milk moustache. Eat: dunks it first.

**Moment it gains the mutation (30 frames):** There stands a glass of milk, full to the brim, at the edge of the dark; it only wants to look; its tail wags (1-12); the glass tips; it tips for a long time; oh no; the milk runs out over nothing, further, further, it does not stop, white, with small sparks in it, it is swimming in it, it is itself the milk (13-18), stars go on in it, thousands; it looks at the glass; it looks up; from somewhere above, extremely loud: WHO WAS THAT? It puts on a very innocent face made of galaxies (19-30).

**Its powers:** Splash Shot becomes a splash of milk with four hundred stars in it. The enemy gets a moustache. A moon orbits it. Cheese Wall and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its outline, one big drop, round and heavy at the bottom with one pointed tip at the top, and change the rest as described. The shell is a big drop of milk, white, thick, glossy, and standing upright in space, in it glitters star dust, cyan, rose, spirals turn quite slowly, like in a cup that has just been stirred. The tip is curled like cream. Small drops that have flown off it are hanging round it, and they are moons already. In the middle of the largest spiral there is a white light, the brightest point, and around it curls something small, asleep, with a milk moustache. It hangs over the edge of a gigantic dark table, one sees the grain of the wood, light years long. On the edge stands a biscuit. A round one with chocolate chips, little arms and legs, a scarf, a suitcase. He is standing there with his toes over the edge, looking down into the white. All his life they have told him that this is his destiny. He would have liked to be an astronaut. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* He holds one foot in. It goes soft at once. He pulls it out, looks at it. It has got a star on it. Hatch: the drop stretches itself, plop, a crown of milk, with a planet on each point; one drop goes on flying and hits the biscuit in the face; it is the baby; it has never seen anything as beautiful; it opens its mouth. He says very quickly: I am a friend.

**Baby**
> Redesign the baby in image 1. Keep it a short chubby eel with a big round head, enormous eyes, two stubby side fins, a small tail fin and one round drop-shaped piece standing up on its forehead, and change the rest as described. Cute and funny. The baby has promised that it will not eat him. It is very hard. A chubby little eel of milk, white and shiny, in its body glitter galaxies, big dark eyes full of stars, the drop on its forehead is a small ringed planet, and it is wearing a milk moustache, as large as its face. It is floating in space. On its head it is carrying a teaspoon as an aerial, and in the teaspoon sits the biscuit with a fish bowl on his head as a space helmet, saluting, he is trembling with happiness: he is an astronaut. The baby is steering him from star to star. It smells him. It smells chocolate. One eye looks straight ahead, on course. The other one has turned upward, all on its own, as far as it goes, and a drop is hanging out of the corner of its mouth, white, shining, the brightest point. Behind them hangs a small flag on a planet: it has got crumbs on it. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Only one little crumb, says its look. The biscuit thinks. He breaks off a chocolate chip. He holds it out. It takes it with such care. It lets it melt for a hundred years. From then on each evening there is one, and in the mornings, nobody knows how, it has always grown again.

**Grown**
> Redesign the young serpent in image 1. Keep it a slim, fast serpent without legs, with a raised neck, a pointed crest, two wide side fins behind its head and a tail fin, and change the rest as described. Clever and dangerous. There was a whole tin of biscuits once. It says it has got no idea. A slim serpent of white, thick, whirling milk tears through a field of asteroids, and they are biscuits, thousands, cracking, crumbling, chocolate chips as large as houses whirl like comets. Its body is a spiral galaxy that has been pulled out long, cyan and rose sparks, the side fins two splashes, frozen in the very moment they burst, with sharp edges, the crest a crown of milk. It has got a black hole by the edge like a plate, and is using it to fling itself round the bend. Cracks run through the sky, there one sees the kitchen behind it. In its jaws it is foaming up, white as a star, the brightest point, everything is bending toward it, light, time, the enemy's toast. The biscuit in his helmet stands on its forehead, a bite missing at the side, one hand up: not yet. Not yet. Low three-quarter view, dynamic pose, the whole body from the head to the tip of the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* The enemy hides behind a planet. The planet is a wafer. He notices it as it becomes softer. Something white runs over the horizon. It has already got a spoon with it.

**Apex**
> Redesign the great serpent in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic dragon serpent without legs, with a tall crest on its head, two wide side fins, an immense sail fin on its back, a long winding body and one round shining pearl floating under its chin, and change the rest as described. Huge and overwhelming. So that is why there is that white streak in the sky at night. Nobody dared to say. A dragon of milk and stars lies across the entire night, from one end to the other, a hundred thousand light years, white, soft, flowing, in it burn suns by the billion, nebulae in rose, cyan arms that are turning slowly. The crest is a splash the size of a galaxy, stopped at its most beautiful, the sail fin is a thin veil of cream through which one sees the stars behind it, and the side fins trail off into drops, and each drop is a world, with seas, with somebody on it who is just looking up. Beneath it, enormous, dark, lies the glass, on its side, as it has been from the beginning. Under its chin floats a white, round light, the brightest point, the very first drop. And on the edge of the glass sits a biscuit in a dented helmet, he is stale by now, his chocolate has gone grey, he has seen everything that there is to see. He is dangling his legs. Low camera looking up, three-quarter view, head, sail fin and the whole winding body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Then a cloth comes. It is as large as the end of the world, chequered, damp, and there is a hand on it, tired, kind: well, what have we got here? It gets quite small, the whole galaxy. The biscuit stands up in front of it. All of him. It was me, he says. The hand stops for a long time. It sees the little lights. Oh, it says, and puts the cloth away, and switches off the lamp so that one can see it better. Then the enemy asks whether there is any milk left.


### 9.9 Prismatic (Energy Soda)
**Rush hour in the coral reef. Everybody has got the right of way. Everybody is in yellow, red, blue, and late.**

**Colours:** red #FF2B45, orange #FF8B1F, yellow #FFE31C, green #17D66B, blue #1C8BFF, violet #A035FF, white #FFFFFF.

**Everyday moves:** Idle: roundabout. Walk: a school crossing; two hundred thousand children. Run: the current; lane three. Eat: the little ones clean its teeth afterwards; tips welcome.

**Moment it gains the mutation (30 frames):** A tiny yellow fish swims into its ear and does not come out again (1-12); it knocks on the other side; out come two; a red one; a whole blue school with satchels; corals pop out of its skin, orange, violet, green, pop, pop, pop (13-18); starfish as traffic lights: white; everybody hoots; it no longer knows where it stops and the traffic begins; it lifts a fin, very carefully, in all this: left-hand side only, please (19-30).

**Its powers:** Splash Shot becomes the yellow line at half past eight. Six thousand fish with briefcases go through him. Sorry. Sorry. Excuse me. Sorry. Sugar Rush and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its outline, one big drop, round and heavy at the bottom with one pointed tip at the top, and change the rest as described. The shell is a big drop made of corals, tight, knobbly, branched, each branch in one pure colour, red, orange, yellow, green, blue, violet, clean and glossy like sugar. The tip is a violet sea fan. In all the holes there are windows, balconies, washing lines, in each lives somebody and is just looking out. Out of the largest hole, in the middle, shines pure white light, the brightest point, and a round eye, with two small fish sweeping its eyelashes. Traffic goes round it: schools in bright ribbons, a sea horse with a taxi sign, a turtle as a bus, full to the last seat. In front of it, at the bus stop, stands a sardine. A small, grey one. With a small grey bag. All the rest are so colourful. The bus has stopped, and has not seen it. That happens to it every day. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The sardine lifts a fin. The bus drives off. It nods, it does not mind, it is used to it. It waits for the next one. Hatch: all the lights go to white, every single one, brakes, silence; the corals open like a curtain, and out swims the baby, straight past all of the reds and blues, stops in front of the sardine: oh! You are SILVER!

**Baby**
> Redesign the baby in image 1. Keep it a short chubby eel with a big round head, enormous eyes, two stubby side fins, a small tail fin and one round drop-shaped piece standing up on its forehead, and change the rest as described. Cute and funny. The baby has got tenants. A chubby little eel, its sides of soft coral in red, orange, yellow, green, blue, violet, like cushions, pure and shining, the drop on its forehead is a white glowing sea anemone, and in it lives a striped fish with a broom who is complaining. It is having a bath, which it ought not to do: it lives in the sea. All over it little doors have opened, and everybody is brushing his teeth at the same time. It is trying to hold still. It is ticklish. Its eyes have gone very round, its cheeks are blown up, it is violet in the face from not laughing, for under its left fin twelve shrimps are just moving a piano up the stairs. The grey sardine is sitting on its nose with its bag and is reading it something from the newspaper to distract it. The white anemone on its forehead is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Do not think of the piano, reads the sardine. One of the shrimps drops a hammer. PFFFHAHAHA. All the doors fly open, everybody is swimming about in his pyjamas, the piano is on the roof. It says sorry to each one separately. It takes till the evening.

**Grown**
> Redesign the young serpent in image 1. Keep it a slim, fast serpent without legs, with a raised neck, a pointed crest, two wide side fins behind its head and a tail fin, and change the rest as described. Clever and dangerous. The most dangerous thing in the sea is not a shark. It is the green phase. A slim serpent shoots through the reef, and it consists of nothing but fish: a red school is its head, an orange one the neck, then yellow, green, blue, violet, each colour clean and closely packed, sharp-edged, thousands of small bodies, that all turn at the same time, flash, and it is somewhere else. The side fins are two swarms like opened fans, the crest is of red lionfish spines, the tail a violet whip with a sound like hail. Rocks through which it goes have holes afterwards with neat edges. A real shark is lying on his back beside it with tyre marks on. In front, there where the mouth is, they all open their mouths together, and there it is white, blinding, the brightest point. At the very tip, as the only silver one, swims a small sardine with a bag, a whistle between its lips. Low three-quarter view, dynamic pose, the whole body from the head to the tip of the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The enemy raises his hand: stop. All of them stop. Six thousand times: mmh? A drop hangs on the whistle. He has got no light with him, no bell, and he is on the left. The sardine takes out a small grey notebook.

**Apex**
> Redesign the great serpent in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic dragon serpent without legs, with a tall crest on its head, two wide side fins, an immense sail fin on its back, a long winding body and one round shining pearl floating under its chin, and change the rest as described. Huge and overwhelming. From up there, they say, it is the only thing one can see of us. A dragon as large as a coast, built by the very smallest. Its body is reef, tower on tower of coral, red domes, orange forests, yellow globes, green organ pipes, blue staghorns, violet fans, every colour pure as on the first day, and in all of it lights, windows, streets, a city that never sleeps, by the billion. The crest is a crown of red coral, the side fins wave as two meadows of anemones, the sail fin is a giant sea fan, and through it falls the sun in clean beams, one of each colour. Round it, like a halo, runs the traffic, rings of fish, glittering. Under its chin hangs a pearl, from which all of the colours come and into which they all go, white, dazzling, the brightest point. And quite below, in the shade of the last coral, there is a grey patch. No light, no windows. There a small grey sardine has set up a lamp and a stool. Low camera looking up, three-quarter view, head, sail fin and the whole winding body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Something has gone pale there. White, quite silent. Nobody had noticed it, everyone was late. The sardine is sitting beside it. Every day after work. It is reading the newspaper aloud. The great dragon turns its head round, it has got to stop all the traffic for it. It is quiet, for the first time. Then everybody hears it: how it is reading. A red one comes and sits down. A yellow one. On the pale branch, right at the tip, a dot is silver. The enemy drops an anchor.


### 9.10 Celestial (Dragon Fruit)
**It is supposed to rain. It is holding it in until everybody has got home.**

**Colours:** warm gold #FFDB85, pearl white #FFFDF5, soft rain blue #A6D2F5, evening rose #FFC6CC, lamp peach #FFDCA8.

**Everyday moves:** Idle: holds its breath; round cheeks. Walk: over us; we have dry shoes. Run: somebody has left the washing out. Eat: only a tiny bit; it is so full already.

**Moment it gains the mutation (30 frames):** It gets dark; the first drop falls; it catches it with its nose (1-12); below it somebody small is hurrying along without a jacket; it looks at him; it looks at the sky, everything is hanging there, grey, heavy; it breathes in, deep, deeper, all of the rain goes into it, it gets round, it gets golden (13-18), two white wings of cloud, a ring of light over its crest; it presses its lips together; its eyes are watering; quickly, says its look, quickly (19-30).

**Its powers:** Splash Shot becomes everything that it has been holding in since the morning. It had been a very long day. Dragon Breath and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its outline, one big drop, round and heavy at the bottom with one pointed tip at the top, and change the rest as described. The shell is a big drop, pearl white, soft and warm as a lamp, filled up to the brim: one sees how full it is, the skin is stretched, it trembles, golden light swims in it, thick grey-blue rain clouds are folded very small in there like blankets. The tip at the top is tied up with a golden bow, twice. A small paper seal: NOT YET. Two folded wings of cloud. Behind the skin glows a warm white-golden point, the brightest point, and round it, cheeks blown up, eyes shut tight, holds something very small with all its strength. It is hanging over a garden path in the evening light. Down there walks a baby hedgehog with a school bag that is larger than he is, and tiny shoes. He is not hurrying. He has found a beetle. He is showing him his lunch box. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* The hedgehog says goodbye to the beetle. He goes three steps. He turns round. He has forgotten to say something. The bow creaks. Hatch: the garden gate shuts, the door shuts, the light goes on in the kitchen. There. The bow undoes itself: aaaaah, all over the garden, warm, golden, and the baby falls down laughing in it, and lands on the doormat.

**Baby**
> Redesign the baby in image 1. Keep it a short chubby eel with a big round head, enormous eyes, two stubby side fins, a small tail fin and one round drop-shaped piece standing up on its forehead, and change the rest as described. Cute and funny. The baby is so full. A chubby little eel, pearl white, golden shimmer, small wings of cloud, a crooked halo, the drop on its forehead is a golden bow, and its body is as round as a balloon, it is sloshing, it is hovering, tilted, over a crossing, and has crossed its tail. Its cheeks are huge, its lips a thin line, its eyes round like plates, and it is nodding to somebody below, very fast, very friendly: please, do go on, take your time. Down there the little hedgehog is tying his shoe. He has learnt it today. Rabbit goes round the tree. Rabbit goes into the hole. He starts again. The other tail end is holding a small dry circle of golden light over him like a lamp, all round it one already sees one, two, three dark dots on the pavement. They slipped out. The golden light in its full tummy is the brightest point. Eye-level three-quarter view, whole creature in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* The bow is done! He looks at it. He is proud. He looks at the other shoe. A sound comes from the baby like a kettle, very high.

**Grown**
> Redesign the young serpent in image 1. Keep it a slim, fast serpent without legs, with a raised neck, a pointed crest, two wide side fins behind its head and a tail fin, and change the rest as described. Clever and dangerous. You may well shout at the sky. But look first at who is standing under it. A slim serpent of white and gold races just ahead of a thunderstorm, and is dragging it behind it, a wall of black-blue clouds, as high as the world, harnessed to it with golden ropes, lightning tears at them, and it is leaning into it with its whole body. Two white wings, wide, sharp like sails, the side fins golden shields, the crest a crown of rays that breaks the hail into light. Under it runs a strip of dry road, exactly as wide as one small hedgehog with a school bag, who is walking along it, humming, and does not know anything about it all. The enemy has stepped out on to the road in front of him. The serpent has seen it. Its eyes, white gold, get wide, burning, the brightest point, and very slowly, one after another, it lets go of the ropes. Low three-quarter view, dynamic pose, the whole body from the head to the tip of the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* He looks up. One rope left. The drop on its crest trembles. The hedgehog says good evening and goes round him. The garden gate shuts. The door shuts. The light goes on. Now.

**Apex**
> Redesign the great serpent in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic dragon serpent without legs, with a tall crest on its head, two wide side fins, an immense sail fin on its back, a long winding body and one round shining pearl floating under its chin, and change the rest as described. Huge and overwhelming. At some time in the evening it starts to rain, and you are lying in bed and hear it on the roof. That is it. That is when it knows that all of them are in. A dragon of cloud and pearl rests over the whole evening land, as wide as the sky, white, golden at the edge, round, heavy with all the rain in the world, that glows in it like lamplight behind curtains. The wings hang down softly on both sides as far as the hills, the side fins are held like hands over the last roads, the sail fin is a veil of golden evening, the crest carries a ring of warm light. Below it lies a town with a thousand windows, and one after another they are going on. Under its chin hangs the drop, the very big one, gold and white, the brightest point, and it is holding it, trembling with tiredness, with closed lips, looking for the last dark window. Out there, on the long road through the fields, walks a hedgehog, an old one, with a stick, a small bag. He does not have anybody any more who would put the light on for him. That is why he is not hurrying. Low camera looking up, three-quarter view, head, sail fin and the whole winding body in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* It could let go now. Nobody would notice. It stays. All night it goes along above him, step by step. At his gate he stops, it is dark in there. He takes off his hat, looks up. You were always there, he says, weren't you? It cannot answer, or it would all come out. It bends down, puts one golden drop on the lamp by his door. It is lit. The door shuts. And then, very softly, it rains, on all the roofs. Except on the enemy. There it comes down all in one go.


## 10. Build notes
- **Order:** normal Apex, Grown, Baby, Egg first, then mutations. No image, no model: I need your picture of each one before I build it.
- **Rig:** the same `Master_Serpent` as 009, later also for 027 and 033. Nothing new to make. Here the wing bones are side fins, they swing gently and never beat.
- **Weights:** soft along the whole body, each ring of points shared between two neighbouring body bones, at least 4 rings of points per bone, or the coils get corners. The sail fin follows Body2, Body3 and Body4, so it bends along.
- **Solid, not see-through:** the body is a normal solid mesh with a painted water look: dark core, light edge, white shine. Real see-through material costs a lot on phones and shows the back faces. Only the drop of the shield may be see-through.
- **Model:** 3D shape from your `_Clean` image, cleaned in Blender to the triangle limits in section 2, painted texture plus a glow map for crest, chest and pearl. Mutation pieces count toward the limit.
- **Water that runs:** if there is time later, a texture that slides along the body slowly. It is an extra, the creature works without it.
- **The drop:** a small separate mesh on the crest, scaled by script from 0 to full in frames 1-5, falls at frame 6. It must be easy to see: at the Apex as large as a player's head, bright, with a thin dark edge. No other particles before frame 7. In a mutation it takes that mutation's colour, but always the same shape.
- **Pearl:** separate mesh under the chin at the Apex, moved by script. At Baby and Grown it is painted in the glow map.
- **The food that floats through it:** a small flat picture that moves along the body bones in 12 frames. The same script as the bump of 009.
- **Vessels:** vase, boot, bottle and trombone are only in the pictures and in the Baby to Grown clip (one bottle, a separate mesh). The creature itself is never really deformed into other shapes in the game.
- **Fish, coins, plates and biscuits:** at most 12 small pieces at the same time, half of that on phones. The rest is painted on.
- **Do not mix up:** 009 draws a line and flies, 017 drips and flows. Keep 017 low, with the tail on the ground, and never give it feathers.
- **Black mutation:** Voidtouched needs a bright edge on the texture or a `Highlight`, or the shape is lost on a dark arena. The puddle always lets go of everybody.
- **Effect size:** Egg shows the core only, Baby one funny accident, Grown one floor or drawing effect, Apex everything. Lower the particles on phones.
- **Bright light:** keep full-screen white under a quarter of a second and never flash quickly several times in a row, above all with Mecha (siren) and Prismatic; it can be dangerous for some players. The siren turns slowly, about once a second.
- **Timing:** about half a second of wind-up, brightest in the first quarter, quick fade. The largest flash belongs to evolution, gaining a mutation and the ultimate.
- **Not tested yet:** no image, model or animation has been made from this file. The drop as a cue and the food in the body are ideas that have to be built. Only the effects in section 11 are built.

## 11. Built VFX for every interaction
These effects exist: 101 for this creature, plus 40 for its 10 mutations. They are in `assets/vfx/creatures/CreatureVfx.rbxm`, and a picture of each is in [vfx/017_VFX.jpg](vfx/017_VFX.jpg) (mutations: [Mutations_VFX.jpg](../_SHARED/Mutations_VFX.jpg)).
17 are made for this creature alone; change them in `LineRecipes.luau`. Names with ^ are shared by Water creatures and names with * by all creatures, in this creature's colours and shapes; change them in `Recipes.luau`. Shared foods and combos also play this creature's own twist on top. Then run `lune run BuildCreatureVfx`.
Not done yet: the game does not play them (a separate step), nobody has looked at them in Roblox Studio, and the pictures in `sprites/` need uploading, with their ids in `Sprites.luau`.

**Egg**

| Effect | What the player sees |
|---|---|
| EggAura | drops run up the shell instead of down |
| EggWobble | drip. drip. plop |
| EggTouch * | a soft ring and a few drops answer the hand |
| EggHatch | it splashes open like a dropped raindrop |

**Everyday**

| Effect | What the player sees |
|---|---|
| Idle | a drop goes round its crest |
| Walk * | its own print glows and fades under each step, drops jump up |
| Run | a small river follows it |
| Jump * | a ring stays where it left the ground |
| Land * | dust ring and a small bounce of drops |
| Happy | it jumps through its own bubble ring |
| Bored * | it blows out a few drops and watches them |
| EatBite * | drops chip off at each bite |

**Growing**

| Effect | What the player sees |
|---|---|
| GainXp * | a few drops fly into its chest |
| LevelUp * | its sign opens on the floor, drops lift it in a pillar of light |
| EvolveBaby | it spits a bubble ring and swims through |
| EvolveGrown | a water spiral lifts it to the sky |
| EvolveApex | a great wave rises, stands still, and falls away from it |
| ApexAura | its pearl shines, a ring of water flows round it |
| LearnPower * | drops fly into its head and light up |
| GainMutation * | it goes dark, then bursts out in its new colours |
| EmpoweredGlow * | a bright outline of light and slow gold sparks that stay on |
| FavouriteFood * | hearts burst out with its drops |
| RefuseFood * | a grey puff; the food bounces off |

**Player and base**

| Effect | What the player sees |
|---|---|
| Petted * | hearts float up |
| Placed * | its sign lights up on the floor under it |
| PickedUp * | a short trail of drops from the floor |
| GiveMoney * | coins jump out of it |
| Stolen * | a red alarm ring and sweat drops |
| Saved * | a shield flashes, then hearts |
| Sold * | it turns into light and coins |
| Fused * | light is drawn in, a pause, then a huge flash |

**Swallowing a food**

| Effect | What the player sees |
|---|---|
| FoodBreadCrumb * | golden crumbs hop round its head; a splash, and it drinks the splash |
| FoodTaco * | a glowing taco shell snaps shut round it and rings; a splash, and it drinks the splash |
| FoodBanana * | it skids, a yellow streak under its feet; a splash, and it drinks the splash |
| FoodNoodles * | a noodle whirl winds round it; a splash, and it drinks the splash |
| FoodIceCream * | brain freeze: ice snaps shut on its head and pops off; a splash, and it drinks the splash |
| FoodHotSauce * | it turns red and fire shoots from its mouth; a splash, and it drinks the splash |
| FoodSushi * | two clean cuts cross in the air; a splash, and it drinks the splash |
| FoodPizza * | melted cheese drips and sets into a golden plate; a splash, and it drinks the splash |
| FoodEnergySoda * | fizz, lightning, and it shakes into a blur; a splash, and it drinks the splash |
| FoodDragonFruit * | it burps a curl of pink fire; a splash, and it drinks the splash |
| FoodLuckyTaco * | four-leaf clovers spin round it; a splash, and it drinks the splash |

**Finding a combo**

| Effect | What the player sees |
|---|---|
| ComboMix * | the foods circle its head and are crushed together; a wave rolls out under everything |
| ComboStreetFeast * | a night market lights up, plates land in a ring; a wave rolls out under everything |
| ComboSweetSlip * | a frozen banana slide carries it round; a wave rolls out under everything |
| ComboSnackBox * | a box of light bursts open full of snacks; a wave rolls out under everything |
| ComboSpicyTaco * | a burning taco races round it; a wave rolls out under everything |
| ComboFireRoll * | it curls into a black and red wheel of fire; a wave rolls out under everything |
| ComboPartyNight * | coloured spots, notes and confetti on the beat; a wave rolls out under everything |
| ComboTropicalInferno * | a volcano with palms erupts under it; a wave rolls out under everything |

**Own battle powers**

| Effect | What the player sees |
|---|---|
| PowerBasic | a wet tail slap |
| PowerFirst ^ | Splash Shot: a spinning ball of water bursts in a crown |
| PowerSecond ^ | Tidal Rest: water climbs round it and closes its wounds |
| UltimateCharge | it swims in circles until the arena is a whirlpool |
| UltimateStrike | the river remembers it is a dragon |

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
| Enter | a puddle, a ripple, a leap |
| Windup * | light gathers in its chest: the cue to dodge |
| Charging * | rising rings and sparks while it charges |
| DashIn * | speed lines and a ring behind it |
| DashAway * | a puff and a line of drops where it was |
| DodgeStep * | a quick side streak |
| PerfectDodge * | time seems to stop: a bright ring and a clear flash |
| Counter * | it turns the blow round and throws it back as drops |
| Hurt * | a hit star and flying bits |
| StrongHit * | a big gold hit star, cracks in the floor, flying drops |
| WeakHit * | a small dull puff |
| Blocked * | a shield plate lights where it was hit |
| Clash * | two lights push against each other, sparks everywhere |
| SwapOut * | it turns into light and shoots up |
| SwapIn * | light falls down and it stands in it |
| KnockedOut | it melts to a puddle with two eyes |
| Win | it rains only where it dances, with a rainbow |
| Lose * | a small grey rain cloud |

**Status effects**

| Effect | What the player sees |
|---|---|
| StatusBurn * | flames sit on its back, smoke above |
| StatusStun * | drops circle its head |
| StatusShield | it hides inside one perfect drop |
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
