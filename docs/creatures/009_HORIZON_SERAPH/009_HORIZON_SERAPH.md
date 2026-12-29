# 009 Horizon Seraph: complete creature file

Mythic, Wind. A winged serpent that has never touched the ground. It draws with its tail in the air, and what it draws stays there for a moment.
Egg: Aurora. Baby: Wisp Wyrm. Grown: Skycoil. Apex: Horizon Seraph.
The master design is your winged serpent reference (it is not in the project folder, so the looks here come from docs/DESIGN_BOOK.md; if your picture differs, the picture wins).

**Contents:** 1 Skeleton, 2 Stages, 3 Everyday animations, 4 Evolution, 5 Powers, 6 Food, combos and status effects, 7 How to make the images, 8 Normal look, 9 Its 15 mutations at all 4 stages, 10 Build notes, 11 Built VFX. The names of all its pictures, models and clips are in [RESOURCES.md](RESOURCES.md).

## 1. Skeleton
**Creature: `Master_Serpent`, 15 bones. THESE NAMES ARE A PROPOSAL AND NEED YOUR YES.** After that they are locked for every snake-shaped creature: 009, 017, 027 and 033.

```
RootBone                 whole body: height above the floor, loops
└ SpineBone              chest, the middle of everything: wings and core
  ├ NeckBone             the raised front part, like a cobra
  │ └ HeadBone           face, horns or antlers
  │   └ JawBone          chew, yawn, roar
  ├ LeftWing1   └ LeftWing2        wing or fin: shoulder, tip
  ├ RightWing1  └ RightWing2       wing or fin: shoulder, tip
  └ Body1                the body behind the chest, one piece after another
    └ Body2
      └ Body3
        └ Body4
          └ Body5
            └ TailBone   tip of the tail: the pencil
```

**Why 15:** eight names are the ones you know (Root, Spine, Head, Jaw and the four wing bones), plus Tail. New are NeckBone and Body1 to Body5. A snake needs five pieces of body to make a full coil. With only three it bends like a folding ruler, and bones cannot be added later.
**No arms and legs, no HipBone:** none of the four snake creatures needs them. LeftHandAttachment and RightHandAttachment sit on the wing tips, so the shared effects still work.
**The four wings of the Apex:** the front pair uses the wing bones. The back pair is two separate meshes that hang on Body1 and beat half a stroke later, by script. That is enough and needs no extra bones.

**The line, its signature:** its tail is a pencil. Wherever it goes, a glowing ribbon stays in the air for 3 seconds. The Baby scribbles, and is caught in its own scribble. The Grown signs everything. The Apex draws one single line: the horizon.
**The line shows where it will strike:** before each attack it draws a circle in the air or on the floor, round the place that will be hit. When the circle closes, it strikes. That is the player's cue.
**It never touches the ground.** It floats half a stud above it, always. When it sleeps, it lies on its own ribbon as in a hammock. When it is beaten, it touches the ground for the first time, and is astonished how hard it is.
**Egg: `Master_Egg`:** RootBone (small whirl of cloud, floor) and ShellBone (shell and feather tufts). At the hatch the shell unwinds: one ribbon mesh that is scrolled away, moved by script.
**Attachments:** GroundAttachment, ChestAttachment (core and aura), MouthAttachment, the two hand attachments on the wing tips. The egg has Ground and Chest only.
**Mutation parts never add bones.** Masks and horns follow HeadBone, collars NeckBone, chest pieces SpineBone, body pieces Body1 to Body5, tail pieces TailBone. Floating parts are separate small meshes moved by script.

## 2. Stages
| Stage | Model | Levels | Height | Shape | Character | Triangles |
|---|---|---|---|---|---|---|
| 1 Egg, Aurora | Egg | before hatching | 3 | teal and violet egg, a wide ribbon wound round it in a spiral, two feather tufts on top, hovers over a small whirl of cloud | giddy | under 1,500 |
| 2 Baby, Wisp Wyrm | Stage1 | 1-4 | 2.5 | a short thick noodle with a big round head, giant eyes, two feather tufts like ears, two tiny wings | curious about everything that is above | under 4,500 |
| 3 Grown, Skycoil | Stage2 | 5-8 | 4 | long and coiled, small quick wings, golden horns, golden belly plates | a daredevil pilot, never flies straight | under 4,500 |
| 4 Apex, Horizon Seraph | Stage3 | 9-10 | 6 | endless body in great loops, four feathered star wings, golden antlers, a golden ring through which it winds, fringes of light on the tail | calm like the sky in the evening; where it is, there is the horizon | up to about 10,000 |

Heights are in studs, without spread wings, and are my suggestion.
**Normal colours:** wind teal #3FD8C8, cloud white #F2FFFB, aurora violet #B48CFF, sun-rim gold #FFD071, deep sky #0E4A5C.
**Mythic rule kept:** floating parts and the biggest silhouette. The coils of the Apex are wider than it is high, and ring, star feathers and back wings float free.

## 3. Everyday animations (30 frames per second)
The head decides, the body follows on exactly the same path, piece by piece, 3 frames apart. That one rule makes a snake look alive.

| Clip | Frames | Bones that carry it | Baby | Grown | Apex | Effect |
|---|---|---|---|---|---|---|
| Idle | 60 loop | wave from Body1 to Tail, Head stays still | hangs in the air like an S, notices its tail, who is that | lies on its ribbon, wings behind its head | slow rings, wings breathe, the ring turns | feathers float round it, never landing |
| Walk | 30 loop | wave through the whole body, Root stays at the same height | wriggles hard, goes forward very little | glides with an elegant sway | flows, and the last piece arrives a good while later | its own print of light under it |
| Run | 20 loop | body stretched, wings back | shoots off like a balloon that has been let go, pffft | corkscrew | one long straight line, and already gone | it leaves a painted line in the air |
| Happy | 45 loop | Root loop, whole body in a ring | ties itself in a bow, cannot get out, is happy anyway | three loops and a signature | writes a circle round everybody | a full loop in the air, drawn in light |
| Eat | 50 | strike 1-12, Jaw chews 13-38, swallow 39-50 | swallows it whole; one sees it slide down as a bump | winds round the food, squeezes, cork pops | a whirlwind lifts the food, it eats from the air | the food's own effect at frame 39 |
| Egg idle | 40 loop | ShellBone turns, Root bobs | | | | ribbons of wind wrap the shell |
| Egg wobble | 24 | ShellBone, RootBone | | | | it spins like a top, wind whips off it |
| Egg hatch | 30, `TriggerVFX` at 18 | ShellBone | | | | the shell unravels like one long ribbon |

**Battle clips (24 frames each):**

| Clip | Motion | Marker |
|---|---|---|
| Ability_Free | tail tip goes back 1-6, flick like a wet towel 7-11, blows on the tip 12-24 | `TriggerVFX` at 7 |
| Ability_Melee | pulls together like a spring 1-7, shoots forward and winds once round the target 8-12, lets it spin out like a top 13-24 | at 8 |
| Ability_Ranged | breathes in until its chest is a ball 1-9, blows out, and is pushed back by it 10-14, body straightens piece by piece 15-24 | at 10 |
| Ability_AoE | flies a tight circle, faster, until it is one ring 1-10, the ring bursts outward 11-15, it comes to rest, dizzy or not 16-24 | at 11 |

**The bump:** everything it swallows is seen as a round bump that slides from NeckBone to TailBone during frames 39-50 (each bone is scaled up a little, one after another). Children love that; it costs nothing.

## 4. Evolution
| Change | Animation | Effect |
|---|---|---|
| Egg to Baby (60 frames) | spins, faster, hums like a top 1-20; one end of the ribbon comes loose 21-29; at 30 the whole shell unwinds, round and round, up into the air, and at the end of the ribbon hangs the baby, for it *was* the ribbon 31-48; one loop, it looks down, sees how high it is, lands in its own feathers 49-60 | a spiral of ribbon, feathers, one loop of light |
| Baby to Grown (75) | wants to catch a cloud, stretches, cannot reach 1-20; stretches further, much further, plop, plop, plop: a new piece of body every time 21-29; swap at 30 while fully white; a whirlwind takes it up in a corkscrew 31-54; at the top it signs the sky 55-75 | whirlwind, golden plates click shut one after another |
| Grown to Apex (90) | flies straight up, out of the picture 1-15; nothing; only one feather comes down 16-29; swap at 30 out of sight; far, far away a thin line of light appears, right across the whole sky 31-50; it comes nearer; it has four wings 51-65; it draws a full circle, and the circle opens like a gate, aurora falling out of it 66-90 | the line of the horizon, a full circle, aurora ring bursts |

A mutation keeps these moves and swaps in its own material, colours and gain effect.

## 5. Powers
| Power | Stats | Clip | What happens |
|---|---|---|---|
| Bonk (basic) | 30, no cooldown | Ability_Free | a flick of the tail; the air snaps, and a small stroke of light stays there: like a tick on a list |
| Gust (element 1) | 90, 7 s | Ability_Ranged | a tumbling whirl of wind that lifts the foe, turns it once and puts it down the wrong way round (`Vortex_Rain`) |
| Tailwind (element 2, level 5) | attack up, 13 s | Ability_AoE | the wind changes sides; it streams past it from behind, and everything that belongs to the foe flutters in the foe's face (`Vortex_Rain`) |
| Food and combo powers | from the food | Free, Melee, Ranged or AoE | use its colours #3FD8C8 and #B48CFF, or its mutation's |
| Ultimate move | clip only, no power uses it yet | Ability_Ultimate 36f | winds round the whole arena 1-12, the clouds begin to turn with it 13-18, it pulls tight and the horizon folds in from all sides: a hurricane with wings 19-24, and in the eye of the storm, quite quietly, a feather sinks on to the foe's head 25-36 |

Strong against Magma and Poison. Weak to Ice and Sound. Snowstorm helps it, Rainbow Night hurts it.

## 6. Food, combos and status effects
It is Mythic, so it eats all 15 foods, gets all 15 mutations and can make all combos.

**What it does with each food. The effect fires on the swallow, frame 39 of Eat.** The built effect is the shared food effect, and a ribbon of wind loops round it; the last column is what the bump does on its way down.

| # | Food | Power | Eating animation | Swallow, body and effect |
|---|---|---|---|---|
| 1 | Bread Crumb | Crumb Toss | breathes in, and all crumbs fly into its mouth | crumbs hop round its head; the bump is so small that it looks for it |
| 2 | Taco | Shell Up | swallows it lengthwise; now it has a corner | a golden taco shell snaps shut round it, head and tail stick out like a hot dog |
| 3 | Banana | Slip Kick | the banana is bent; so it is bent now too | slips, in mid-air, and slides down its own ribbon |
| 4 | Noodles | Slurp | gets muddled which noodle is itself | it is tied into the noodles; one end is slurped, one end giggles |
| 5 | Ice Cream | Frost Jab | the bump is cold: each piece of body shivers in turn | brain freeze: stiff as a stick from head to tail, falls over sideways, floats on |
| 6 | Hot Sauce | Pepper Burst | the bump glows red and moves faster and faster | tail tip: bang, fire, it goes off like a rocket, backward |
| 7 | Sushi | Blade Roll | rolls itself up like a maki, nori and all | two clean cuts; three rolls of serpent look at one another; it puts itself together |
| 8 | Pizza | Cheese Wall | spins it on its tail tip, very high up | cheese hangs in long threads between all its coils, like a harp |
| 9 | Energy Soda | Sugar Rush | the bump fizzes, bubbles rise to the head again: burp | draws eleven circles before the first one is closed |
| 10 | Dragon Fruit | Dragon Breath | swallows it, the bump has spikes | a pink fire cone; it grows a pink frill for a moment |
| 11 | Golden Burger | Golden Age | opens its jaw wide, wider, too wide | a golden sunrise; the bump shines through like a lamp and warms piece after piece |
| 12 | Star Candy | Supernova | the bump twinkles | light goes in, silence; every plate of its belly lights up in turn, and then all of them at once |
| 13 | Moon Cheese | Eclipse | the bump is a full moon; at Body3 a half; at the tail new moon | night falls round it, a crescent rises in its coil |
| 14 | Nebula Smoothie | Nebula Veil | drinks with the tail as a straw | it changes colour piece by piece, violet clouds pour from its feathers |
| 15 | Black Hole Donut | Event Horizon | flies through the hole, of course | front half gone; the back half looks round; then it comes out of its own tail |

Lucky Taco (from the pack, no power): it ties itself into a four-leaf clover, on purpose, and gets out again, not on purpose.

**Combo unlock (45 frames): the foods circle its head 1-14, it winds round all of them and pulls tight at 15, a glowing ball of serpent that rumbles and wobbles 16-30, then it lets go like a spring and the effect whirls out 31-45, a whirlwind carrying it all into the air.**

| Combo | Foods | What it does | Effect |
|---|---|---|---|
| Street Feast | Taco, Noodles | hangs over all the stands as a string of lanterns | a night market lights up, plates land in a ring |
| Sweet Slip | Banana, Ice Cream | *is* the slide | a frozen banana slide carries it round |
| Snack Box | Bread Crumb, Taco, Banana | jumps out of the box like a jack-in-the-box | a box of light bursts open full of snacks |
| Spicy Taco | Taco, Hot Sauce | chases the burning taco through its own loops | a burning taco races round it |
| Fire Roll | Hot Sauce, Sushi | rolls up like a tape measure and rolls off | a black and red wheel of fire |
| Party Night | Pizza, Energy Soda | the longest wave of the party, all by itself | coloured spots, notes and confetti on the beat |
| Tropical Inferno | Banana, Dragon Fruit | hangs between two palms as a hammock | a volcano with palms erupts under it |
| Cosmic Diner | Golden Burger, Moon Cheese | orders at the window with its head, pays at the next with its tail | a flying diner beams dinner down |
| Starfall | Star Candy, Black Hole Donut | threads falling stars like beads | shooting stars rain into a dark pool and leap out again |
| Big Bang | all five legendary foods | winds round five lights, tighter, until nothing can be seen of them | five lights fall together, white, then a new universe |

**Status effects (animation of the body, then the effect):**

| Status | Body | Effect |
|---|---|---|
| Burn | the flame walks down its body, it blows after it | flames on its back, smoke above |
| Stun | wound up like a question mark | feathers circle its head |
| Shield | bites on to its ribbon and spins | wind circles it so fast that it shines |
| Heal | unrolls itself in the air as in a bath | plus signs rise in a ring of light |
| Boost | stretches straight, all feathers forward | arrows climb round it and its core burns |
| Cleanse | wrings itself out like a towel | a clean ring sweeps out and the flames go out |

## 7. How to make the images
Every prompt is complete: paste one, get one image. Save each picture in `images/` with the name in [RESOURCES.md](RESOURCES.md), for example `009_Stage3_Cosmic.png`.
1. **Normal look first (section 8).** For the Egg, Baby, Grown and Apex attach your winged serpent reference as image 1.
2. Fix one thing per message, for example: "Make the body twice as long. Keep everything else identical."
3. If it gets legs or arms, write: "Remove all arms and legs. It is a snake with wings. Keep everything else identical." If the body is broken off or doubled somewhere, write: "Draw the body as one single continuous tube from the head to the tail tip, never cut off, every loop easy to follow. Keep everything else identical."
4. **Then the mutations (section 9).** Attach your finished normal picture of the same stage as image 1. This keeps it the same creature in all fifteen.
5. When you love one, paste this in the same chat to get the picture I build from. Its name ends in `_Clean`:

> Show exactly this creature again as a model sheet for a 3D artist: front three-quarter view, the neck raised upright, the body behind it stretched out in one wide open flat S curve, no part of it covering or touching another, all wings spread wide open and fully visible, mouth closed, tail tip visible. Keep every shape, ornament, colour and surface pattern identical, along the whole length of the body. Show feathers and fringes as large solid chunky shapes with clear edges. Show only the solid creature with empty space around it: no ring, no detached pieces, no ribbon in the air, no particles, beams, smoke or floor effects. Even neutral studio light, plain mid-grey background.

(For an egg, replace the pose words with "upright on a plain floor".)

## 8. Normal look

**Egg: Aurora**
> Design a creature egg for a video game, the egg of the winged serpent in image 1. Use the colours of image 1, moved toward wind teal, cloud white and aurora violet. The shell is really one single wide silky ribbon, teal on the outside, violet on the inside, wound tightly in a spiral from bottom to top like a ball of silk, with thin golden edges and tiny golden stars. Two white feather tufts stand on top like ears. The egg does not stand, it floats over a small fast whirl of white cloud, tilted, spinning, with feathers and one lost paper plane going round it. In one place the ribbon has slipped, and through the gap mint-white light shines out, the brightest point, and two giant dizzy eyes with spirals in them. Down below, on the ground, a tiny snail with a rope tries to hold on to it, and has already been lifted off. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong soft violet and gold rim light, deep teal night background.

*Animation and VFX:* It spins, hums, wobbles like a top at the end, and just before it falls over, it remembers that it cannot fall. The snail goes past, once every second, waving.

**Baby: Wisp Wyrm**
> Redesign the winged serpent in image 1 as a baby pet for a video game. Cute and funny. A short, thick, soft teal noodle with a huge round head, cloud-white belly, two eyes as large as saucers with violet stars in them, two fluffy white feather tufts like ears that show its mood, and two tiny feather wings which cannot possibly carry it. It floats a hand above the ground, without any legs. Its thin tail tip glows mint-white like the point of a pencil, the brightest point, and draws a shining ribbon in the air behind it: it has tried to draw a bird, and it is a potato with a beak, and by the way it has tied itself into it, with a bow round its middle. It has not noticed yet. It is showing us the bird, beaming. A small real bird sits on the ribbon and is looking at its portrait, not saying anything. Eye-level three-quarter view, whole body in frame, one creature only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong soft violet and gold rim light, deep teal night background.

*Animation and VFX:* It wants to fly on: boing, it is stuck on its own line. It looks behind. It pulls. The potato bird blinks, lets go, and flies away, really. All three of them look after it.

**Grown: Skycoil**
> Redesign the winged serpent in image 1 as the young, stronger form of a pet for a video game. Proud and dangerous. A long, muscular serpent without legs in the middle of a corkscrew dive, the body wound in three wide, clearly readable spirals round a pillar of wind. Teal scales like roof tiles, along the belly shining golden plates like armour, violet at the back. Two small, incredibly fast feather wings, bent like a falcon's, two golden horns swept back, a feather collar that stands up in the airstream, aviator eyes, narrowed, one fang over its lip in a grin. The tail tip burns mint-white and has just written its name across the entire sky in one single glowing stroke, with a flourish and a dot, and the dot is a hole in a cloud. Feathers, leaves and a hat that does not belong to it whirl round it. Under it the floor is polished by wind. The white core behind the first golden plate is the brightest point. Low three-quarter view, dynamic pose, whole body from head to tail tip in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong soft violet and gold rim light, deep teal night background.

*Animation and VFX:* It draws a circle in the air, quite lazily. It looks at the enemy through the circle, like through a monocle. It closes one eye. Then it comes through.

**Apex: Horizon Seraph**
> Redesign the winged serpent in image 1 as the key art of a final boss pet for a video game. Huge, light as air and overwhelming. An endless serpent without legs fills the evening sky, its body winding in gigantic calm loops, each loop easy to follow, teal above, golden plates below, deep sky and stars showing along its flanks. Four enormous wings are spread, two and two, of long white, teal and violet feathers, and at the end of each feather floats a small golden star which is not attached. In the middle hangs a great ring of polished gold, turning, engraved with clouds, and the body winds right through it. Golden antlers like two trees at sunrise, a mane of white feathers, a noble long face with closed lips and wide shining eyes that have seen the whole world from above. Its tail, far, far in the distance, has fringes of light, and with its tip it is just drawing the horizon: one single thin, blazing line across the whole picture, mint-white, the brightest point, sky above it, and below it nothing yet. Waves of violet and teal aurora fall from its wings. A tiny bird is flying right beside its eye, as an equal. Low camera looking up, three-quarter view, whole body, all four wings and the ring in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong soft violet and gold rim light, deep teal night background.

*Animation and VFX:* One feather falls. It takes a long time. Where it lands, there is wind. The thin line at the edge of the world begins to move, lifts at both ends, and one understands that this was not the horizon. It has only been resting.

## 9. Mutations
The creature gets the mutation from its first serving of the food, or from a lucky roll. It keeps the mutation and the power, and the mutation grows with it. Each one has a shared set of moves, colours and a gain moment, and then its own look and its own animation at every stage.

| # | Mutation | Food | Power from that food | Idea |
|---|---|---|---|---|
| 1 | Overgrown | Bread Crumb | Crumb Toss | Somebody threw a handful of beans out of the window. By the morning it was through the clouds, and it had eyes. |
| 2 | Gilded | Taco | Shell Up | The Midnight Express. It stops only once, only here, and only for people with a golden ticket. |
| 3 | Toxic | Banana | Slip Kick | A sour gummy worm, best before March 1987. Do not lick. It licks back. |
| 4 | Ancient | Noodles | Slurp | Three old ladies have been knitting it since the beginning of time. They have lost the pattern, but they will not say so. |
| 5 | Frozen | Ice Cream | Frost Jab | A river that froze in the middle of a jump. The fish in it have not been informed yet. |
| 6 | Mecha | Hot Sauce | Pepper Burst | It was only supposed to vacuum. |
| 7 | Voidtouched | Sushi | Blade Roll | That is not a snake. That is a finger. |
| 8 | Cosmic | Pizza | Cheese Wall | It is a wormhole. People thought that was just a word. |
| 9 | Prismatic | Energy Soda | Sugar Rush | The rainbow got pins and needles from always standing in the same bend. It has got up. |
| 10 | Celestial | Dragon Fruit | Dragon Breath | A child let go of the string once. It comes past the window every evening, to see whether they are well. |
| 11 | Genesis | Golden Burger | Golden Age | The first egg wanted to fly. It had no idea with what. So it tried everything. |
| 12 | Supernova | Star Candy | Supernova | Popping candy, only that every grain is a star, and it has just opened its mouth. |
| 13 | Eclipse | Moon Cheese | Eclipse | It has swallowed the sun. You can see exactly how far down it is. |
| 14 | Nebula | Nebula Smoothie | Nebula Veil | Somebody rinsed out their paintbrush in the night sky. The colour did not dissolve. It looked round. |
| 15 | Singularity | Black Hole Donut | Event Horizon | It has tied itself into a knot. The knot has pulled tight. Now not even light can get out. |

### 9.1 Overgrown (Bread Crumb)
**Somebody threw a handful of beans out of the window. By the morning it was through the clouds, and it had eyes.**

**Colours:** beanstalk green #3FB53F, pea lime #C4FF3E, blossom white #FFF7EE, bean purple #7B3FA0, cloud blue #BFE6FF.

**Everyday moves:** Idle: grows; it notices, coughs, shrinks a little. Walk: one pod after another opens and shuts. Run: shoots up, leaves pop out left and right. Eat: plants it first; in three seconds there are ten.

**Moment it gains the mutation (30 frames):** It swallows a small purple bean, hic (1-12), the bump does not go down, it goes in all directions, leaves out of its ears (13-18), then it shoots up, up, up, out of the picture, and from above there comes a crash, a giant's voice says OI, and it comes down again with a slipper on its head (19-30).

**Its powers:** Gust becomes a pod that bursts open: ten peas, each as large as a football, all in a row, all laughing. Crumb Toss and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its two tufts on top, the wide band wound round it in a spiral and the small whirl it floats over, and change the rest as described. The shell is a gigantic shiny purple bean with white freckles in the shape of an egg, and round it winds, instead of the ribbon, a thick young green vine, with curls, tight as a spring. The two tufts on top are the first two leaves, folded like hands. The bean has burst along the vine, glow lime light and roots push out, the brightest point, and an eye presses against the crack. The whirl underneath is a little whirl of earth, worms and watering cans. The vine has already lifted a small cow, a garden gate and half a window sill with a cat on it into the air, and the cat goes on washing itself. A tiny farmer with a hat holds up an axe, then thinks again, and holds up a small sign: BEANS, 3 FOR 1 COW. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* The vine grows a turn further, creak, everybody goes up one floor. The cat: washes. Hatch: ping, the vine springs open, cow, gate and window fly in a beautiful curve, and the baby hangs from the topmost curl, upside down, as a pea pod.

**Baby**
> Redesign the baby serpent in image 1. Keep its short thick body without legs, big round head, two huge round eyes, two tufts like ears, two tiny wings and its thin curled tail tip, and keep it floating above the ground, and change the rest as described. Cute and funny. The baby is a fat green pea pod with a face, a bit open along the belly like a jacket whose buttons have burst, and inside sit five round glowing lime peas in a row, all with little faces of their own, the brightest point, and all want to look out at once. Two leaves for ears, two tiny leaf wings, white blossoms like freckles. Its curly tail tip has wound itself round the first thing it could find, as tendrils do, and that is the player's finger, or the leg of an extremely patient hen. A golden egg sits on its head; it has no idea where it came from. The smallest pea has fallen out and is running after them with tiny legs, waving. Above, from a cloud, a gigantic hand is feeling around for its egg. Eye-level three-quarter view, whole body in frame, one creature only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* It counts: one, two, three, four. Four? It counts again. The fifth pea climbs up panting, puts the zip up from inside. Pop, it bursts open: five. All cheer.

**Grown**
> Redesign the young serpent in image 1. Keep its long coiled body without legs, raised neck, two horns, two small quick wings, plates along the belly and its pointed tail, and keep it floating above the ground, and change the rest as described. Proud and dangerous. Climb up, if you dare; it is coming to meet you. A beanstalk as thick as a tower, twisted from three green trunks like ropes, is shooting out of the ground in wild spirals, and it has a snake's head and a very bad mood. Leaves like shields, thorns like sabres, tendrils like whips that have seized an axe, a ladder and a knight who had only wanted a quick look. The wings are two gigantic torn leaves with holes. Two curved horns of dark wood with white blossoms. The belly plates are rows of pods like magazines, some of them open, purple beans in them, glowing, ready to fire. Broken castle bricks fall from above. Where a bean has hit the ground, the next one is already breaking out. The lime-hot bean in its chest, sprouting, is the brightest point. Low three-quarter view, dynamic pose, whole body from head to tail tip in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* Fee, says a deep voice in the clouds. Fi. The serpent looks up, looks at the enemy, grins. Fo. It pulls on a tendril, and down comes a giant's cooking pot. Fum.

**Apex**
> Redesign the serpent in image 1 as the key art of a final boss pet. Keep it readable as the same endless serpent in great loops, with four huge wings, a crown of antlers, one great ring floating in the middle through which its body winds, and a fringed tail, never touching the ground, and change the rest as described. Huge and overwhelming. It is holding the giants' castle up, and the giants have learned to be polite. An endless living beanstalk winds up out of a tiny village in colossal green loops through one cloud layer after the other until deep into the blue, each of its leaves as large as a field, with cows on them, houses on ropes, waterfalls of rain, birds' nests like towns. The four wings are four gigantic fans of leaves and white blossoms, sunlight shining through their veins, shaking pollen down like snow. The great ring is the golden harp of the giants, bent into a circle, playing all by itself, and the stalk has grown right through it. On its highest loop, on clouds like cushions, stands a whole giant's castle, crooked, smoking, with a huge frightened face at the window. A crown of antlers of twisted wood full of blossom, a proud green head with moss on its brow. Its chest is a pod as large as a cathedral, slightly open, and in it lies one single bean, lime and white, pulsing like a sun, the brightest point. Far below stands a tiny farmer, his head right back, with a cow, and has never regretted it. Low camera looking up, three-quarter view, whole body, all four wings and the ring in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* The harp falls silent. The leaves turn over, all to their pale side, as before a storm. Up there somebody whispers: please not. A single purple bean falls out of the sky, tock, on the ground before the enemy. It takes a tiny little sip of water.


### 9.2 Gilded (Taco)
**The Midnight Express. It stops only once, only here, and only for people with a golden ticket.**

**Colours:** express gold #FFC330, royal blue #1B2F8A, velvet red #B51F33, steam white #F6F2EA, lamp amber #FFA94D.

**Everyday moves:** Idle: lets off steam, pssst; a tiny conductor looks at his watch. Walk: tch, tch, tch, tch. Run: tchtchtchtch, whistle. Eat: in the dining car; the bump is seen passing through all the windows.

**Moment it gains the mutation (30 frames):** Far away a whistle (1-12), golden rails lay themselves over the floor, up over its body, a lamp is coming nearer (13-18), steam, everything white; doors slam all along its body, clack clack clack clack; and there it stands, gold and blue, all its windows lit (19-30).

**Its powers:** Gust becomes a goods waggon of golden steam. It has the right of way, and it whistles beforehand, as is only proper. Shell Up and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its two tufts on top, the wide band wound round it in a spiral and the small whirl it floats over, and change the rest as described. The shell is a splendid golden and royal blue steam boiler in the shape of an egg, with rivets, pipes and brass taps, and instead of the ribbon a golden toy railway track winds round it in a spiral from bottom to top, with a tiny train on it, all lit up, on its way to the top. The two tufts are two little chimneys puffing white cloud. The round boiler door in front stands open, golden amber fire blazing in it, the brightest point, and an eye with a monocle looks out. The whirl underneath is steam. A tiny platform with a clock, a bench, a red carpet and a mountain of tiny suitcases; a tiny conductor with a moustache blows his whistle at a mole who has put his head through between the rails and holds up a golden ticket. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep midnight blue background.

*Animation and VFX:* The little train goes round and round, hoo-hoo, up; at the top it brakes, looks down, and has to back all the way down. The mole gets off. Hatch: full steam, the clock strikes twelve, the boiler door bangs open, and out rolls the baby with one carriage, and its luggage.

**Baby**
> Redesign the baby serpent in image 1. Keep its short thick body without legs, big round head, two huge round eyes, two tufts like ears, two tiny wings and its thin curled tail tip, and keep it floating above the ground, and change the rest as described. Cute and funny. The baby is a small golden locomotive with a serpent's face, chubby, and it has exactly three carriages, joined with string: in the first one there is coal, in the second one there is cake, in the third there is a hen, who has a season ticket. A small chimney hat with a cloud, a conductor's cap, cheeks like two brass lamps, two tiny wings with golden wheels at the ends, always turning, in the air, as it does not touch rails on principle. It is blowing its whistle, eyes shut, beaming, cheeks blown up. It has laid its own track in front of it, a very short one; behind it, its tail tip picks up the rails again and passes them forward, in a great hurry. The big round amber headlight on its forehead is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep midnight blue background.

*Animation and VFX:* Tch tch tch tch. The tail is not fast enough. No more rail. It stops. It looks behind. The tail holds up the rail: did you mean this one? The hen looks at her watch.

**Grown**
> Redesign the young serpent in image 1. Keep its long coiled body without legs, raised neck, two horns, two small quick wings, plates along the belly and its pointed tail, and keep it floating above the ground, and change the rest as described. Proud and dangerous. The brakes have been taken out as they spoil the line. An armoured express serpent of polished gold and midnight blue thunders in a wild loop round a pillar of steam, carriage after carriage, each one a segment of its body with golden buffers, red velvet curtains and lit windows, and behind the windows there is a masked ball. The head is a streamlined locomotive with a snake's jaw, cowcatcher like fangs, two swept-back golden horns whistling steam, a single headlight like a cyclops. The two wings are fans of golden connecting rods and wheels that are hammering up and down. Along its belly run iron wheels, red-hot at the rims, that grip on nothing but air and leave burning golden rails there. The tail is a last carriage swinging out, with a lantern and a tiny conductor, holding on to his cap by his moustache. The open firebox in its chest, white-gold, is the brightest point. Low three-quarter view, dynamic pose, whole body from head to tail tip in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep midnight blue background.

*Animation and VFX:* Tickets, please. The conductor looks at the enemy's ticket. He looks at the enemy. He punches a hole in it, very slowly, click. This is the wrong train.

**Apex**
> Redesign the serpent in image 1 as the key art of a final boss pet. Keep it readable as the same endless serpent in great loops, with four huge wings, a crown of antlers, one great ring floating in the middle through which its body winds, and a fringed tail, never touching the ground, and change the rest as described. Huge and overwhelming. All stations change for heaven. An endless train of gold and midnight blue, a serpent, a palace, a city, winds through the night sky over snow-white clouds in gigantic loops, hundreds of carriages: ballrooms, libraries, winter gardens with palm trees, a swimming pool, an opera, a carriage only for cats, all windows shining like honey. The four wings are colossal fans of golden rails that open and shoot out glowing into the darkness on all sides, with signals, bridges and smaller trains on them. The great ring in the middle is a gigantic station clock of gold with a glass dial, five minutes to midnight, and the train is driving right through it between the hands. The head is a locomotive like a cathedral, a crown of golden steam-pipe antlers with banners, bells, a snake's jaw with a red carpet for a tongue. White steam becomes clouds, and the moon is standing at the level crossing, waiting. In the chest burns a furnace like a sun, tiny stokers in front of it, the brightest point. On a tiny lonely platform on a cloud stands one little mole with a suitcase and a golden ticket. Low camera looking up, three-quarter view, whole body, all four wings and the ring in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep midnight blue background.

*Animation and VFX:* It brakes, for a very long time, sparks up to the stars. Silence, pssst. The door opens exactly in front of the mole. Good evening, sir, we have been waiting for you. The mole gets in. The mole points at the enemy. The clock strikes.


### 9.3 Toxic (Banana)
**A sour gummy worm, best before March 1987. Do not lick. It licks back.**

**Colours:** sour lime #B9FF22, gummy violet #A13DFF, cherry slime #FF3B6B, sugar-crystal white #F2FFE0, old-wrapper black #18141C.

**Everyday moves:** Idle: sticks to itself, schlup, comes loose, schlup. Walk: pulls long, snaps after itself. Run: is stretched like a catapult, and lets go. Eat: sucks it in; the bump glows in the dark.

**Moment it gains the mutation (30 frames):** It sticks to the floor, pulls, pulls, long as chewing gum (1-12), it snaps back, splat, sour crystals fall on it like hail, its face screws up, all of it, down to the tail (13-18), one eye opens, lime, then it smiles, and its teeth are glowing (19-30).

**Its powers:** Gust becomes a cloud of sour powder. The enemy's face becomes a dot, and stays like that for quite some time. Slip Kick and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its two tufts on top, the wide band wound round it in a spiral and the small whirl it floats over, and change the rest as described. The shell is a crumpled old sweet wrapper in the shape of an egg, twisted at both ends, black, with neon letters rubbed off: SO..R, and something has bitten through it from inside. Instead of the ribbon a thick gummy worm, half lime, half violet, half see-through, covered in glittering sour crystals, winds round it in a spiral and is sucking its own tail like a dummy. The two tufts on top are the twisted wrapper ends, fluttering. Out of the bite glows wobbling lime jelly, the brightest point, with an eye swimming in it and a hair, there is always a hair. The whirl underneath is melted cherry slime with gummy bears who are doing synchronised swimming, all noses held, extremely serious. One ant, large, green, with muscles, stands guard; it has licked it once. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* The bears dive, one leg up, all together. The ant claps with four hands. Hatch: the wrapper crackles, twists tighter, tighter, and with a plop as from a bottle the baby shoots out and sticks to the ceiling.

**Baby**
> Redesign the baby serpent in image 1. Keep its short thick body without legs, big round head, two huge round eyes, two tufts like ears, two tiny wings and its thin curled tail tip, and keep it floating above the ground, and change the rest as described. Cute and funny. The baby is a gummy worm, wobbly, half see-through, front lime, back violet, and on the inside you can see quite clearly what it has eaten today: a key, a smaller gummy worm, which is waving, and a fly, reading. Glittering sour sugar all over it like frost; it has just licked itself, by accident, and its entire face has pulled together to a tiny point in the middle, eyes crossed, tufts straight up, a shudder is running down it, and it is already putting out its tongue again, for it was very good. It is stuck to a lamp by its tail, stretched long, bobbing up and down like a yo-yo. Fingerprints, fluff and a plaster stick to it. The glowing lime jelly in its middle, shining through, is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* Boing. Boing. The face comes undone. A smile. The tongue comes out. The small worm in its belly holds up a sign: DON'T. Lick. The face is gone again.

**Grown**
> Redesign the young serpent in image 1. Keep its long coiled body without legs, raised neck, two horns, two small quick wings, plates along the belly and its pointed tail, and keep it floating above the ground, and change the rest as described. Proud and dangerous. Chewed up, spat out, and back again. A fat, long serpent of toxic rubber, lime running into violet and cherry red, half see-through, with skeletons of sweets, a set of false teeth and an umbrella swimming in it, is tearing itself off the floor, long threads of slime stretching from it on all sides like a web. Giant sour crystals grow out of its back like broken glass, sharp as knives, smoking. Its mouth is one endless grin with three rows of wrong candy teeth, a tongue like a sour strip, which is forked, and each fork has its own opinion. The two wings are stretched gum, bubbles in them, bursting. Horns like bitten-off liquorice. The tail has got hold of the enemy's shoe, twenty metres away, and is slowly, slowly getting shorter. Where it drips, the ground pulls a face. The boiling lime core in its chest, blurred behind jelly, is the brightest point. Low three-quarter view, dynamic pose, whole body from head to tail tip in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* It is stretched to the very end, humming like a string. It looks at the shoe. It looks at the enemy in the shoe. It says, softly, quite sorry: schlupp.

**Apex**
> Redesign the serpent in image 1 as the key art of a final boss pet. Keep it readable as the same endless serpent in great loops, with four huge wings, a crown of antlers, one great ring floating in the middle through which its body winds, and a fringed tail, never touching the ground, and change the rest as described. Huge and overwhelming. The factory shut in 1987. Nobody ever switched off the machine. A colossal gummy serpent pours itself through the night in gigantic wobbling loops, glassy lime, violet, cherry, so large and so see-through that inside it, lit like in an aquarium, floats everything it has ever had: lorries, a carousel, a whole sweet factory with its lights on, thousands of gummy bears swimming in formation. The four wings are gigantic sheets of slime pulled out like chewing gum between fingers, holes tearing, threads as thick as bridges, sour crystals on them like cities of glass. The great ring is a glowing cola-violet jelly ring, sugared, dripping, large as a stadium, and it has grown right through it. Antlers of twisted sour sticks, hissing. A gigantic face, one eye bigger, melting and coming back up again, with the widest, stickiest, happiest grin in the world. Yellow warning signs are stuck to it, licked clean. In its chest boils the original mixture, lime and white, a sun of acid in jelly, the brightest point. Down on the roof stands one ant, green, huge muscles, a tear in its eye: I have found you. Low camera looking up, three-quarter view, whole body, all four wings and the ring in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* It bends down. It gets quite close. It smells of strawberry, a bit, and of the end of the world. The gigantic tongue, slowly, from top to bottom, over the entire enemy. It thinks. Its whole face disappears.


### 9.4 Ancient (Noodles)
**Three old ladies have been knitting it since the beginning of time. They have lost the pattern, but they will not say so.**

**Colours:** wool red #B8432F, undyed cream #EFE3C8, moss yarn #6E7F3A, fate thread aqua #3FF0DC, bone needle ivory #F7EED6.

**Everyday moves:** Idle: knits on at its own tail, click click. Walk: a thread is trailing; it had better not be pulled. Run: rolls along like a ball of wool, with a cat behind it. Eat: a tea cosy is put over it first.

**Moment it gains the mutation (30 frames):** A single thread hangs out of its tail (1-12), it pulls, it gets shorter, it pulls, shorter, it is only a head and a heap of wool, oh dear (13-18), three pairs of needles from out of the dark, clickclickclickclick, and it is finished, larger, warmer, with a hole somewhere, and there is an aqua light in the hole (19-30).

**Its powers:** Gust becomes a ball of wool as large as a mill wheel. It rolls over the enemy, and now the enemy is a sock. Slurp and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its two tufts on top, the wide band wound round it in a spiral and the small whirl it floats over, and change the rest as described. The shell is an enormous ball of wool in the shape of an egg, thick threads of rusty red, cream and moss green, wound in a spiral band, with ancient signs in the knitting: suns, stags, ships, and one small mistake. The two tufts on top are pompoms. Two long ivory knitting needles, carved with runes, stick right through it, and one single thread, thin, aqua, shining like a live wire, runs through everything and comes out in front, the brightest point, and there an eye is looking out through the stitches as through a keyhole. The whirl below is loose wool, with three pairs of tiny slippers warming in it and a black cat, who has done it, and looks in another direction. A teapot. A label is sewn on: 100 % DESTINY, HAND WASH ONLY. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* The needles knit on by themselves, click click. They stop. They count back. They go click click as if nothing had happened. Hatch: the cat pulls the thread. The egg spins, gets smaller and smaller, and right in the middle, where there should be the end of the wool, sits the baby, with the thread in its mouth.

**Baby**
> Redesign the baby serpent in image 1. Keep its short thick body without legs, big round head, two huge round eyes, two tufts like ears, two tiny wings and its thin curled tail tip, and keep it floating above the ground, and change the rest as described. Cute and funny. The baby is a knitted sock with eyes, and it is very loved. Thick chunky stitches in red, cream and moss, a bit too wide at the back, too tight at the front, two buttons for eyes, one bigger, stitched on with a cross, pompoms for ears, two little mittens for wings, on a string so that it does not lose them. It is wearing a jumper, although it is one. A bobble at the end of its tail glows aqua, the brightest point, it is the end of the thread of fate, and the baby is chewing on it, and somewhere far away a king falls over. A dropped stitch in its middle, you can see straight through, and a mouse is looking through it and nods: draughty. Behind it three gigantic shadows of old ladies with buns, and three pairs of glasses, are leaning in, all proud, and all three with different opinions. Eye-level three-quarter view, whole body in frame, one creature only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* A gigantic wrinkled finger comes from above, wets itself, wipes something off its cheek. It pulls a face. A second one tucks in the label. A third one slips it a sweet.

**Grown**
> Redesign the young serpent in image 1. Keep its long coiled body without legs, raised neck, two horns, two small quick wings, plates along the belly and its pointed tail, and keep it floating above the ground, and change the rest as described. Proud and dangerous. It is the thread that you hang on. A serpent as thick as a ship's rope, knitted, knotted, plaited out of dark red, black and cream yarn, thousands of years old, felted hard like armour, with patterns full of battles, that move: small knitted armies are running along it. Along its belly run plates of old bone buttons as large as shields. The needles, long as lances, ivory, runes burning on them, stick up out of its neck like horns, and two more are crossed in its wings, which are huge shawls with fringes like claws. Its jaw is a pair of black iron scissors with teeth, wide open. One end of its tail has wound round the enemy's ankle, without a hurry. All through it runs the aqua thread of fate, glowing, tight, humming, and gathers in its chest in a knot that nobody can undo, the brightest point. A black cat walks along its back, and all balls of wool in the world roll out of its way. Low three-quarter view, dynamic pose, whole body from head to tail tip in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* It holds up a thread, thin, shining. The other end is in the enemy's pocket. It lifts one eyebrow, or button. The scissors open. Three old voices from above: not yet, dear. All right. Now.

**Apex**
> Redesign the serpent in image 1 as the key art of a final boss pet. Keep it readable as the same endless serpent in great loops, with four huge wings, a crown of antlers, one great ring floating in the middle through which its body winds, and a fringed tail, never touching the ground, and change the rest as described. Huge and overwhelming. Nobody has ever seen all of it, not even the three. A knitted serpent, as long as time, comes out of the dark at the back of the world, in loops as high as mountains, and in its stitches is written everything that has happened: seas of blue wool with whales, burning towns, weddings, dinosaurs, kings, the first wheel, your birthday, all in rows of knitting that move, warm, red, cream, moss and gold. The four wings are four immense tapestries with fringes as long as rivers, one for each season, wind in them. The great ring is a spinning wheel of black oak, turning, the thread runs through it, and the serpent does too. A crown of antlers made out of a hundred ivory needles, still working, sparks at the tips, clickclickclick like rain. An old kind face of felt, crooked, darned, two buttons like moons, and reflected in them the reader of this. In its chest, in an open basket as large as a hall, lies the ball of all threads, aqua, white, blazing, every life there is, the brightest point. Behind it, faint, as large as the night, sit three old ladies with spectacles in three rocking chairs. One of them is holding up the last row to the light: is that a mistake? And we are the mistake. Low camera looking up, three-quarter view, whole body, all four wings and the ring in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* The needles stop. For the first time. There is a silence in which one hears clocks, everywhere. Three heads bend forward. A finger as large as a tower takes hold of one stitch, one single one, that is called like the enemy. And pulls.


### 9.5 Frozen (Ice Cream)
**A river that froze in the middle of a jump. The fish in it have not been informed yet.**

**Colours:** river ice #6FD3FF, deep-water blue #0D3B78, snow white #F8FCFF, mitten red #EE3B47, stove amber #FFB454.

**Everyday moves:** Idle: gurgles; a fish in its middle swims as far as the wall, turns round, sighs. Walk: slides, always. Run: skaters on it hold on to one another. Eat: a hole is sawn; the food is let down on a string.

**Moment it gains the mutation (30 frames):** Water shoots up round it in a big curve, it dives through (1-12), at the highest point there is a crack: everything stands still, every drop, the fish too, surprised (13-18), a tiny skater in mittens glides down its back, does a pirouette on its nose, and it blinks, frost on its lashes (19-30).

**Its powers:** Gust becomes a snow flurry with one very annoyed frozen trout in it. The trout is what does the damage. Frost Jab and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its two tufts on top, the wide band wound round it in a spiral and the small whirl it floats over, and change the rest as described. The shell is a gigantic frozen drop of river, clear blue ice, with bubbles, water plants and one large orange fish in it, who is looking at us with folded fins: well? The band round it is a frozen little river that winds from bottom to top in a spiral, snow at the banks, and on it tiny people in red mittens are skating, one after the other, all the way to the top, and there they have to turn round. The two tufts are two snow-covered reeds. A crack goes through the ice, cyan-white light in it, the brightest point, a second, much smaller eye above the fish. The whirl underneath is powder snow, a small wooden hut with a stove, amber window, a tiny ice fisherman on a stool with a line hanging into the egg. The fish has it in its fin and is reading what it says on the hook. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* The fish pulls on the line. The fisherman pulls. The fish pulls. The stool goes slowly over the ice. Hatch: crack, the egg becomes water, all of it, whoosh, all on the baby, and freezes again at once, with the baby's tongue out.

**Baby**
> Redesign the baby serpent in image 1. Keep its short thick body without legs, big round head, two huge round eyes, two tufts like ears, two tiny wings and its thin curled tail tip, and keep it floating above the ground, and change the rest as described. Cute and funny. The baby has a fish in it, and they get on well. A short clear blue ice noodle, round, smooth, you can see everything: bubbles, one pebble, one small orange fish, which has put up a lamp and a picture. It wears a red bobble hat with ear flaps, one red mitten on each tiny wing, and has got its lower lip stuck to an iron lamp post; its huge eyes slide over to us: elp. It is pulling very carefully; its body has already got twice as long and thin. The fish has its fins at its mouth and is shouting instructions from inside, you cannot hear a thing. Its tail tip is a small ice skate, and it is drawing eights on the air, out of nerves. The warm amber lamp on the post above it, the only thing that could help, is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* A tiny ice fisherman comes with a tiny cup of tea and pours it over the lip. Plop. It snaps back, all of it, right to the end of the pond. The fish is now upside down, picture too.

**Grown**
> Redesign the young serpent in image 1. Keep its long coiled body without legs, raised neck, two horns, two small quick wings, plates along the belly and its pointed tail, and keep it floating above the ground, and change the rest as described. Proud and dangerous. Thin ice. It has been told so often, it has taken it as a compliment. A wild river, frozen in full rage: a serpent of blue-green ice with foaming rapids, whirlpools and white spray standing still as thousands of blades all along its back, whole tree trunks, a sunken rowing boat and a pike as long as an oar trapped inside, and the pike's eyes follow us. Under the clear skin, deep down, black water is still running, fast. The belly plates are floes of ice, grinding. Two wings like splashes that froze at their widest, sharp as glass. The horns are two frozen branches with snow. Its jaw is a waterfall of icicles, breath rolling out like fog over the floor, and where it runs, there is black ice with white cracks running toward us in stars. Red flags of warning stick in it, all snapped. The current in its chest, cyan-white, spinning behind the ice, is the brightest point. Low three-quarter view, dynamic pose, whole body from head to tail tip in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* A deep sound, far under the ice, like a string: ooooong. The cracks stop just in front of the enemy's shoes. It lays its head on one side. It lifts the tip of its tail, tiny as it is, and taps, tick, on the ice. Once.

**Apex**
> Redesign the serpent in image 1 as the key art of a final boss pet. Keep it readable as the same endless serpent in great loops, with four huge wings, a crown of antlers, one great ring floating in the middle through which its body winds, and a fringed tail, never touching the ground, and change the rest as described. Huge and overwhelming. The biggest river in the world got up one winter's night to look at the sea from above. A gigantic frozen stream rises out of its bed into the starry sky, in loops like mountain passes, glass blue, kilometre after kilometre, waterfalls standing still as organs of ice from one loop to the next, and deep within it, under the clear skin, lit up from the inside, whales, steamers, a sunken town with its church, everything asleep. On the ice of its back a whole winter fair has moved in: hundreds of tiny people skating in red mittens, stalls with amber lamps, a brass band, a carousel, huts, and nobody has noticed that the river has taken off. The four wings are frozen floods, four waves at their very highest, white crests like feathers, spray of diamonds behind. The great ring is the full moon's ring of ice, haloed, turning, the river winds through. Antlers of white frosted trees, a long quiet face of old ice, moss on the ground of its eyes. In its chest the source is still open: a round spring, boiling with cyan-white light, the brightest point, and in it sits one small orange fish at a small table, and looks at the clock: spring. Low camera looking up, three-quarter view, whole body, all four wings and the ring in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* The brass band stops. From far, far below: ooooong. One crack, as thin as a hair, runs under all the skaters, along the whole river, very elegantly, right up to its chin. The fish puts on its hat. It has got packed. It nods.


### 9.6 Mecha (Hot Sauce)
**It was only supposed to vacuum.**

**Colours:** hoover red #F0352B, dust-bag grey #5D6570, chrome #DCE5EC, power-light cyan #29E2FF, warning yellow #FFC61A.

**Everyday moves:** Idle: hums; something rattles in it; it looks innocent. Walk: brings its own plug with it, looks for a socket. Run: the cable is at its end, tock, it flies back. Eat: sucks it off the plate, plate too, table too.

**Moment it gains the mutation (30 frames):** A small robot vacuum cleaner drives up to it, bumps against it, turns, bumps (1-12), it swallows it, a click, a hum in its belly, one hears the small one in there, still bumping (13-18), plates turn, hoses lock, a red light, a green light, a switch in its neck jumps by itself from LOW to HIGH, to a third position, that somebody has added by hand (19-30).

**Its powers:** Gust is switched to blow. Everything it has sucked up in the last week comes out at the front. Pepper Burst and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its two tufts on top, the wide band wound round it in a spiral and the small whirl it floats over, and change the rest as described. The shell is a round red vacuum cleaner in the shape of an egg, chrome trim like an old car, dents, stickers, a big power button with a cyan glow, the brightest point, and the switch reads: OFF, ON, OH DEAR. The band round it is its own thick ribbed grey hose, wound round in a spiral, with a nozzle at the end like a mouth, which is sniffing along the floor on its own. The two tufts are two brushes with bristles. The dust bag window shows an eye and a sock. The whirl underneath is a whirl of dust, crumbs, buttons, single earrings and all the lost remote controls. A hamster in a hamster ball rolls past at full speed, away from the nozzle, for the third time, and the nozzle is enjoying it. The plug trails behind, and is not plugged in anywhere. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* It is off. It hums. The hamster stops, looks at the plug, looks at us. Hatch: the switch goes to OH DEAR. All curtains point at the egg. Plop: silence. The baby rolls out of the dust bag, grey, sneezes, and is red.

**Baby**
> Redesign the baby serpent in image 1. Keep its short thick body without legs, big round head, two huge round eyes, two tufts like ears, two tiny wings and its thin curled tail tip, and keep it floating above the ground, and change the rest as described. Cute and funny. The baby is a small round handheld vacuum cleaner with a long face, bright red, chrome cheeks, two brushes for ears and two tiny dust-flap wings, and it is so good at it. It has sucked in its own tail by mistake, plopp, and is now a ring, humming, spinning on the spot, eyes wide open: how did that happen, and how do you get out. In its see-through dust belly tumble: a sock, three marbles, a goldfish bowl with goldfish, unspilt, a birthday party that was still going on. A hamster is clinging to the nearest table leg, body flying straight out like a flag. The cable, with a plug like a snake's tongue, is looking for something to hold on to. The cyan power light on its forehead, blinking in panic, is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* It looks at the button on its forehead. It cannot reach it. It looks at the hamster. The hamster looks at it, sighs, lets go with one hand, stretches. Click. Silence. The hamster falls.

**Grown**
> Redesign the young serpent in image 1. Keep its long coiled body without legs, raised neck, two horns, two small quick wings, plates along the belly and its pointed tail, and keep it floating above the ground, and change the rest as described. Proud and dangerous. It is thorough. A long, armoured serpent out of ribbed steel hoses, each as thick as an oil drum, red plating with chrome teeth between the segments, hydraulics hissing, shoots round a pillar of its own suction. The head is a brutal industrial nozzle with a snake's jaw, turning brushes of steel wire as teeth in three rings, a cyan scanner for an eye that says: DIRT, and there is a target round us. The horns are two exhaust pipes. The two wings are turbine housings with razor blades for rotors. In its see-through armoured glass belly a hurricane turns, and in the hurricane a garden fence, a police car with its blue light on, a cow, chewing. Tiles, lamp posts, cobblestones and the paint off the walls are flying into its mouth in a long line, and the enemy is holding on to the last thing that is screwed down. Its tail is a plug with two blades, sparks at the tips, and it has found a power station. The turbine core in its chest is the brightest point. Low three-quarter view, dynamic pose, whole body from head to tail tip in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* The scanner goes over the enemy, from the top down, bip. HAIR. Bip. CRUMBS. Bip bip bip. It clicks on another nozzle, the small one. For corners.

**Apex**
> Redesign the serpent in image 1 as the key art of a final boss pet. Keep it readable as the same endless serpent in great loops, with four huge wings, a crown of antlers, one great ring floating in the middle through which its body winds, and a fringed tail, never touching the ground, and change the rest as described. Huge and overwhelming. It has done the living room. It has done the street. It has just been emptied, and it is looking up at the Milky Way: dusty. A titan of a machine, a serpent of red steel hoses with kilometres of ribbed segments, chrome, warning lights, cooling towers steaming on its back, coils through a sky swept absolutely clean, with not a cloud left in it. The four wings are four gigantic turbine wheels in red armour, blades like skyscrapers, roaring blue-white, with whole weather systems being sucked into them in spirals. The great ring is the mouth of its dust bag, a chrome lock as large as a stadium, through which its body winds, with a label: FULL, blinking. The head is a colossal nozzle with rows of rotating brush teeth, cyan visor, antennae antlers, and into it falls in one endless glittering stream: roofs, ships, mountains, the sea bed, road signs and letter boxes. Through the armoured glass of its chest one can see a tidy small planet of everything it has ever swallowed, with lights on, people there have made themselves at home, and in the middle, driving the lot, a white-cyan star, caught by accident, the brightest point. In front of all that stands, tiny, one hamster in a hamster ball, legs apart, plug in its hand. Low camera looking up, three-quarter view, whole body, all four wings and the ring in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* Nothing is left. The sky white. The ground white. It is really clean. It sighs, content, a small puff comes out at the back. One single flake of dust sinks down, quite slowly. It lands on the enemy. The visor goes red.


### 9.7 Voidtouched (Sushi)
**That is not a snake. That is a finger.**

**Colours:** glove black #08070C, seam magenta #FF2C90, skin of night #3B1F57, moon-pale #D8CFE4.

**Everyday moves:** Idle: taps on the air: one, two, three, four; there are only three snakes here. Walk: beckons. Run: comes round the corner; the rest comes round the corner, for quite some time. Eat: picks it up; the bump goes the wrong way, upward, into the dark.

**Moment it gains the mutation (30 frames):** The light behind it goes out, one does not see any more where it ends (1-12), the tail does not come into the picture any more, it goes on, and on, and on, thicker, up into the black (13-18), something up there cracks its knuckles; the snake straightens up, looks as if it had just been put on, and wriggles (19-30).

**Its powers:** Gust becomes a snap of the fingers. Where the enemy was, there is a short pause. Blade Roll and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its two tufts on top, the wide band wound round it in a spiral and the small whirl it floats over, and change the rest as described. The shell is a closed fist in a black leather glove, a black egg of folded fingers, with stitched seams of magenta thread, all lying neatly on top of one another, a spiral band. The two tufts on top are two finger tips, tapping impatiently. Between the fingers there is a gap, hot magenta light breaks out, the brightest point, and in it an eye that has got the wrong way round and is just turning. The whirl underneath is no whirl but a wrist, going down through the floor, without a hole. Small sweets are lying round it, wrapped nicely, one every step, leading from us to it. A tiny sock puppet mouse sits in front, on nobody's hand, and says without any sound: run. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* One finger opens. It points at you. It curls: come. Come. Hatch: it opens like a flower, slowly, one after another, five, six, seven, and on the empty palm lies the baby and pretends to be asleep.

**Baby**
> Redesign the baby serpent in image 1. Keep its short thick body without legs, big round head, two huge round eyes, two tufts like ears, two tiny wings and its thin curled tail tip, and keep it floating above the ground, and change the rest as described. Cute and funny. The baby is a sock puppet. A black, woolly, rather sweet snake with two button eyes sewn on with magenta thread, a small red felt tongue, two tiny felt wings, tufts for ears, and it is doing a show for us in a little cardboard theatre with a curtain, very lively, very funny. It opens and closes its mouth and the words arrive a little late. Its body goes down behind the edge of the stage, as with all puppets. Only the theatre has no back. Behind it is night, and in the night one can make out, moon-pale, very large, a wrist, an elbow, a second elbow. The other puppets lie in a box, all faces to the wall, bar one, that has written something on its hand. A stitch has come open on its side and hot magenta light comes out, the brightest point, and something in there is moving its nail. Eye-level three-quarter view, whole body in frame, one creature only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* It takes a bow. It waves. The curtain closes. One sees its shadow on it, small and funny. One sees the shadow of the hand. It is taking off the glove.

**Grown**
> Redesign the young serpent in image 1. Keep its long coiled body without legs, raised neck, two horns, two small quick wings, plates along the belly and its pointed tail, and keep it floating above the ground, and change the rest as described. Proud and dangerous. It knows where you are ticklish. Out of a black that has no edge comes, bending joint after joint after joint, a serpent as long as an alley, in tight black leather with magenta seams that are nearly bursting, and there are too many joints and all bend both ways. The head is a mask of a snake pulled over the tip, porcelain, pale as the moon, smiling, a crack across it, and out of the crack grows a long, well-cared-for black nail. The wings are two more hands, small, folded at the back, as if they wished to say: after you. The belly plates are rings, and there is a name in each. All round, very quietly, four more smiling masks are coming down out of the darkness, on necks just as long, at the distance that fingers have. Strings hang from the tail, and at the end of one is the enemy's shadow, already dancing. The magenta eye in the middle of the palm behind it all, half open, is the brightest point. Low three-quarter view, dynamic pose, whole body from head to tail tip in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Eeny. The first mask nods. Meeny. The second. Miny. The third. The fourth one does not say anything, it is behind you and it is holding its breath.

**Apex**
> Redesign the serpent in image 1 as the key art of a final boss pet. Keep it readable as the same endless serpent in great loops, with four huge wings, a crown of antlers, one great ring floating in the middle through which its body winds, and a fringed tail, never touching the ground, and change the rest as described. Huge and overwhelming. You were not looking at a serpent in the sky, you were looking at someone feeling around for the light switch. The night has a seam, magenta, and it has come open, and through it a hand is reaching into the world, a hand as large as weather, black, gloved in darkness, and each finger is an endless serpent in slow loops, with a pale smiling mask on the tip. The one in the middle is nearest, it wears the golden antlers of the Horizon Seraph like a ring that is too small, and the great ring itself sits on its lowest joint like a wedding ring. Its four wings are four smaller hands with long moon-pale nails, spread in greeting. In between glittering threads run down to everything there is below: trees, houses, birds, to every person, slack as yet. Behind the seam, enormous, just an edge of it, there is a face that bends down in order to see better, and one eye, magenta, as large as the sea, full of a warm and friendly interest, the brightest point. On the horizon, quite small, sits a sock puppet mouse in the middle of the road and has a very large pair of scissors. Low camera looking up, three-quarter view, whole body, all four wings and the ring in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* All five of them stop. The masks turn to each other, whisper. They have noticed that somebody is watching. The hand turns over, palm up, empty, look, nothing there. It waits. It has time. Then the other hand puts itself over your eyes from behind: guess who.


### 9.8 Cosmic (Pizza)
**It is a wormhole. People thought that was just a word.**

**Colours:** tunnel indigo #1A0F4A, wormhole cyan #4FE3FF, far-sun gold #FFD45E, apple-planet red #E9483F, star white #FFFFFF.

**Everyday moves:** Idle: its head is here, its tail tip looks in at the window on Tuesday. Walk: in through one hole, out of the next. Run: it was already there. Eat: bites into it, and the bite comes out on another planet; they are pleased.

**Moment it gains the mutation (30 frames):** It bites a hole in the air, chews, not bad (1-12), it goes in, all of it, slurp, the hole closes, silence (13-18), behind us: crunch; a second hole, stars fall out, and it, longer than before and with sunburn from another sun (19-30).

**Its powers:** Gust becomes a hole on the left of the enemy and a hole on the right. What goes in on the left is a comet. It was started last week. Cheese Wall and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its two tufts on top, the wide band wound round it in a spiral and the small whirl it floats over, and change the rest as described. The shell is a round red apple planet with a green ice cap like a leaf, tiny oceans, tiny seasons, and little rockets round it like fruit flies. Something has eaten its way through it: instead of the ribbon a glowing cyan tunnel winds round in a spiral, in, out, in again, its edges like bitten fruit, and inside it one sees quite different skies, a pink one, one with three suns. The two tufts are two shooting stars that have got stuck. Out of the uppermost hole shines blinding cyan-gold light, the brightest point, and a round friendly baby worm's head with a space helmet full of apple. The whirl below is a small spiral galaxy. Tiny green people with suitcases stand politely in front of the lowest hole in a queue, there is a sign: SATURN 3 MIN, HOME 5 MIN, MONDAY CLOSED. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan and gold rim light, black navy background.

*Animation and VFX:* Munch munch munch. The planet gets lighter and starts to wobble. One small green man goes in at the bottom, comes out at the top, checks his ticket. Hatch: the last bite; nothing left; burp; and the baby floats there with a planet's stalk in its mouth.

**Baby**
> Redesign the baby serpent in image 1. Keep its short thick body without legs, big round head, two huge round eyes, two tufts like ears, two tiny wings and its thin curled tail tip, and keep it floating above the ground, and change the rest as described. Cute and funny. The baby is a small worm from space who has eaten a hole into the wrong place: head and front half are looking out of a cyan glowing hole in the air on the left, and its back half and the tail out of a quite different one on the right, two metres away, and it has just discovered this tail and thinks it is the sweetest thing it has ever seen. Body of soft indigo with tiny galaxies, cheeks with stardust, round astronaut's helmet with a little apple in it, two tiny wings like solar panels. It is waving at the tail. The tail is waving back; it is thrilled. Out of a third, very small hole a tiny green man looks out with a toothbrush, he lives there. The blazing edge of the hole round its belly is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan and gold rim light, black navy background.

*Animation and VFX:* It creeps up to the tail, quite quietly, on the left. On the right the tail creeps away. Very quietly. It jumps. Both holes: plop. It lies there, all in one piece, and hugs its own tail: got you.

**Grown**
> Redesign the young serpent in image 1. Keep its long coiled body without legs, raised neck, two horns, two small quick wings, plates along the belly and its pointed tail, and keep it floating above the ground, and change the rest as described. Proud and dangerous. The shortest way between two points goes through you. A serpent of deep space, indigo, stars streaming along it at the speed of light, is shooting out of a torn hole in the air, all edges bent and shining cyan, and does not end in it: further back it goes into a second hole, comes out of a third above our heads, passes behind the enemy, five pieces of one single snake in five different lights, a red sun on this loop, a green one on that. Round its body lie rings of bent light like belly plates of gold. Its mouth is round, with three rows of teeth of meteor iron, a star drill, it bites holes in the air as others bite crisps. Two wings like torn star charts, antenna horns with little moons on them. From each hole things fall that have nothing to do with it: snow, a dinosaur's foot, a pizza delivery boy. The white-cyan tunnel in its open chest, going on into the infinite, is the brightest point. Low three-quarter view, dynamic pose, whole body from head to tail tip in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan and gold rim light, black navy background.

*Animation and VFX:* The enemy strikes. The fist goes into a small round hole. Behind the enemy a small round hole opens at the level of the head. It is looking forward to this so much.

**Apex**
> Redesign the serpent in image 1 as the key art of a final boss pet. Keep it readable as the same endless serpent in great loops, with four huge wings, a crown of antlers, one great ring floating in the middle through which its body winds, and a fringed tail, never touching the ground, and change the rest as described. Huge and overwhelming. Space is full of holes, and now we know why. A gigantic world-worm, indigo and full of galaxies, winds through the universe like through an apple: great calm loops, disappearing in blazing cyan holes and coming out of others, and in each loop you see another sky, a golden one, a rose one, one with a sea of stars, one in which it is yesterday. The four wings are four torn-open windows in space with edges like feathers of light, and behind each there is another world, jungle, snow, city, beginning. The great ring is the mother of all gates, a colossal ring of gold and star stone, filled with rushing cyan light like water, and it winds right through and does not come out on the other side as you expect, but larger. A crown of antlers with small planets in bloom. A round, ancient, good-natured face with a mouth like a tunnel, teeth of comets, and crumbs of a moon at the corner of its mouth. In its chest the shining core where all tunnels meet, white, cyan, gold, the brightest point. A tiny green family with suitcases is standing in front of the great gate. On the board: ALL DIRECTIONS. Low camera looking up, three-quarter view, whole body, all four wings and the ring in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan and gold rim light, black navy background.

*Animation and VFX:* It takes a bite out of the darkness, right next to us. In the hole we see the back of our own head. It turns round. Behind it, very large, very close, it is smiling, with crumbs. The announcement: please mind the gap.


### 9.9 Prismatic (Energy Soda)
**The rainbow got pins and needles from always standing in the same bend. It has got up.**

**Colours:** rain-glass white #FFFFFF, red #FF2D45, orange #FF8A1C, yellow #FFE22E, green #25E070, blue #2A8CFF, violet #A03BFF.

**Everyday moves:** Idle: stands in a bend, from habit; someone looks: oh, right. Walk: six stripes, and the blue one is always a little slow. Run: puddles become mirrors under it. Eat: at one end it goes in, at the other there is a pot.

**Moment it gains the mutation (30 frames):** It rains on it, only on it, it looks up, insulted (1-12), one single ray of sun, in the middle of its forehead, it gets see-through like glass (13-18), and bursts apart into six colours that all want to go in a different direction, wrestle, get in line, red, orange, yellow, green, blue, violet, attention! and are one serpent (19-30).

**Its powers:** Gust becomes six ribbons of glass that come from six sides. Each colour does something else. Yellow tickles. Sugar Rush and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its two tufts on top, the wide band wound round it in a spiral and the small whirl it floats over, and change the rest as described. The shell is a gigantic raindrop of cut crystal in the shape of an egg, and round it winds a thick shining glass rainbow in a spiral, all six colours, from bottom to top, as a slide, with a tiny snail on a tiny towel sliding down it, arms up. The two tufts are two small clouds, a white one, a dark one, who are holding hands. The crystal has burst at the front, white light shoots in and rainbows out, the brightest point, and in there, an eye with six coloured rings. The whirl underneath is a puddle, in which the whole thing can be seen once more, better. A tiny leprechaun with a golden pot under his arm walks round and round it with a map and is looking for the end of the thing, sweating. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* He finds the end. He puts the pot down, spits in his hands. The end moves on by one centimetre. He picks up the pot. Hatch: thunder, sun, both at once, the drop bursts, a glass bell sounds in six notes, and the baby lands in the pot. It fits.

**Baby**
> Redesign the baby serpent in image 1. Keep its short thick body without legs, big round head, two huge round eyes, two tufts like ears, two tiny wings and its thin curled tail tip, and keep it floating above the ground, and change the rest as described. Cute and funny. The baby is a very small rainbow which has got caught in the wash. A short round glass noodle in six stripes, but a bit muddled: green has gone in front of yellow, red and blue have mixed at the back and there is violet everywhere, and one stripe is turned inside out. Two little clouds for ears, the left one is raining a little, so it has put up a tiny umbrella on that side. Two tiny wings of cut crystal that throw spots of light. It lives in the leprechaun's pot of gold: only the head and the tail tip are sticking out, coins on its head, and it looks extremely innocent as the leprechaun, bright red in the face, is pulling at the pot on the other side. A coin with a bite in it. The white sparkling light in its middle, before it becomes colourful, is the brightest point. Eye-level three-quarter view, whole body in frame, one creature only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* It hands him a coin. He calms down. He looks at the coin, it is made of chocolate. He looks into the pot. All of them are made of chocolate now. It burps in six colours.

**Grown**
> Redesign the young serpent in image 1. Keep its long coiled body without legs, raised neck, two horns, two small quick wings, plates along the belly and its pointed tail, and keep it floating above the ground, and change the rest as described. Proud and dangerous. Do not stand at the end of it. That is where the mouth is. A serpent of six thick strands of burning glass, red, orange, yellow, green, blue, violet, twisted like a cable, sharp-edged, faceted, breaks through a black thundercloud, rain exploding on it into thousands of prisms. In the strike the strands spread apart: the head becomes six heads, each one colour, each with another face, furious, laughing, ice-cold, all from one neck, then one again. The two wings are splintered rainbows, long blades fanned out. Horns of clear crystal, in which lightning is stuck. Along its belly plates of mirror, and in each we see ourselves in another colour, and in one we are already running. The floor, wet and black, doubles everything. Its tail has knocked over a golden pot, coins flying like shrapnel, a small green hat with them. The white-hot prism in its chest, where the light goes in and is torn apart, is the brightest point. Low three-quarter view, dynamic pose, whole body from head to tail tip in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Red strikes. Orange strikes. Yellow, green, blue. All look at violet. Violet is still doing its hair. All wait. Violet looks up: oh, me?

**Apex**
> Redesign the serpent in image 1 as the key art of a final boss pet. Keep it readable as the same endless serpent in great loops, with four huge wings, a crown of antlers, one great ring floating in the middle through which its body winds, and a fringed tail, never touching the ground, and change the rest as described. Huge and overwhelming. After the worst storm in the world there is a silence, and then this. A serpent of light and glass, so large that both its ends lie behind the horizon, rises in gigantic loops out of black, torn thunder mountains, in six pure burning colours, red, orange, yellow, green, blue, violet, each strip a river of cut crystal as wide as a motorway, in which suns are breaking. The four wings are four rainbows in full spread, feather by feather of glass, double, triple, right across the sky, their reflections lie in a flooded, mirror-smooth world below, and it seems to be flying between two skies. Every raindrop has stopped in the air and burns in its own colour, billions. The great ring is a whole, round rainbow, as only pilots see it, turning, and it winds through. Antlers of clear crystal like frozen lightning, a face cut like a jewel, six colours in each eye. In the chest the sun itself is standing in a prism as large as a cathedral, white, blinding, the brightest point. At the lowest edge, up to his knees in water, stands a tiny leprechaun, the pot has fallen out of his hand, and he takes off his hat: it was not about the gold. Low camera looking up, three-quarter view, whole body, all four wings and the ring in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* It bends down to him. It lays something in his hat: the end. Then it lifts its head, lightning runs through the glass, all the drops in the air turn round, points toward the enemy, each a different colour. Violet too. Violet was even first.


### 9.10 Celestial (Dragon Fruit)
**A child let go of the string once. It comes past the window every evening, to see whether they are well.**

**Colours:** paper white #FFF9EC, sun gold #FFCF5E, dawn rose #F8A9B7, kite-sky blue #7DB9F5.

**Everyday moves:** Idle: stands in the wind, its string hangs down and is looking for a hand. Walk: hops from gust to gust, bows on its tail flutter. Run: dives, catches itself, whoosh. Eat: ties a bow round it first.

**Moment it gains the mutation (30 frames):** A string hangs down from the sky, it sniffs at it, plucks at it (1-12), at the other end something plucks back, quite gently; gold runs down the string (13-18), it gets as light as paper, unfolds, painted wings, bows, bells, and rises, and up there a big warm hand holds the end, and does not let go (19-30).

**Its powers:** Gust becomes a kite's dive: straight down out of the sun, a line of golden light behind it. At the very last moment it pulls up. The light does not. Dragon Breath and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its two tufts on top, the wide band wound round it in a spiral and the small whirl it floats over, and change the rest as described. The shell is a large paper kite folded up into an egg, cream-white silk paper on fine golden sticks, painted by a child: a sun with a smile, a house, a dog with five legs. The band is its long tail with bows in rose, blue and gold, wound round in a spiral. The two tufts are little bunches of white ribbons. A light is burning inside, like in a tent, warm gold, breaking out through a tear mended with a sticking plaster, the brightest point, and one sees the shadow of someone small that is curled up. It does not float over a whirl, but over a little cloud with a golden edge, tied with a string to a small wooden spool. The spool is held by a tiny angel in wellingtons, with both hands, both feet in the air, face very determined. A small label in crooked letters: IF FOUND PLEASE FLY. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* A gust, the angel goes up. The gust stops, the angel comes down. It winds up a turn, ratsch, ratsch, spits in its hands. Hatch: the string jerks. The egg looks up. It opens fold by fold, and in the middle of the paper sits the baby, painted, and jumps out of the picture.

**Baby**
> Redesign the baby serpent in image 1. Keep its short thick body without legs, big round head, two huge round eyes, two tufts like ears, two tiny wings and its thin curled tail tip, and keep it floating above the ground, and change the rest as described. Cute and funny. The baby was made in an afternoon out of what was there: newspaper, glue, love. A short round paper serpent, cream, painted with wax crayon over the edges, one eye a sun, the other a flower, cheeks as red as only a child can do them, two tiny wings from an old picture book, two bunches of ribbons for ears. Its tail has five bows, each one another cloth: one is from a pyjama. It is at the window, outside, evening, one hand high above the sill, and is pressing its nose flat against the pane; inside, in the warm golden light, the brightest point, somebody small is asleep. It is holding a flower in the end of its string; it has brought it from very far up. It has breathed on the glass and written on it with its tail, back to front, so that you can read it from inside: HELLO. Eye-level three-quarter view, whole body in frame, one creature only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* The somebody turns over, smiles, sleeps on. It holds its breath. It puts the flower on the sill. It weights it down with a pebble. It flies off, comes back once more, straightens the flower, and off.

**Grown**
> Redesign the young serpent in image 1. Keep its long coiled body without legs, raised neck, two horns, two small quick wings, plates along the belly and its pointed tail, and keep it floating above the ground, and change the rest as described. Proud and dangerous. It has cut all other kites out of the sky, one after another, and said sorry to each. A war kite: a long serpent of golden sticks and taut silk, cream, sun gold, dawn rose, painted with clouds, cranes and flames, as light as a breath and as sharp as a paper edge. It stands across the storm, bent like a bow, fluttering, humming, all bells ringing. The two wings are double silk sails with golden blades in the seams, the horns two golden whistles in which the wind is singing, one deep, one high. A painted fierce face, big round eyes, red cheeks still, mouth open. Along its belly gold leaf plates. The tail lashes behind it with rose bows, every bow a knot of lightning. Its string runs down in a wide curve, glowing gold, and all along it stick the broken blades of others. It is wound once round the enemy's sword. A tiny angel with wellingtons and goggles leans into the reel at the other end like an angler with a whale. The light under its breastbone behind the silk is the brightest point. Low three-quarter view, dynamic pose, whole body from head to tail tip in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* It hangs quite still. The bells stop. The angel looks up, holds one finger in the wind, waits, waits. Now. It gives it slack.

**Apex**
> Redesign the serpent in image 1 as the key art of a final boss pet. Keep it readable as the same endless serpent in great loops, with four huge wings, a crown of antlers, one great ring floating in the middle through which its body winds, and a fringed tail, never touching the ground, and change the rest as described. Huge and overwhelming. All the kites that were ever lost did not come down anywhere. They went up. An endless serpent of paper, silk and light fills the evening sky over a sleeping world, and it is made out of all of them: thousands upon thousands of kites, sewn to each other, dragons, fish, diamonds, birds, newspaper, brocade, a bed sheet, painted by children from every age, overlapping like scales, all fluttering, all lit from inside with warm gold. The four wings are four gigantic sails of white silk on golden masts, with dawn, noon, evening and starry night painted on them, and the paintings move. The great ring is a wooden spool, golden, large as a mountain, turning slowly, and from it thousands of fine shining strings run down to the earth, thin as hair, and each one ends at a window. A crown of antlers of golden bamboo with bells and ribbons, a big round painted face with red cheeks and two sun eyes, looking down like someone bending over a bed. Bows as large as villages on its tail. In its chest, between the ribs of gold, hangs the very first one, small, crooked, of brown paper, and shines like the sun, the brightest point. Down on a hill an old person is standing in the wind, their hand lifted, open. And one string, just one, is coming down. Low camera looking up, three-quarter view, whole body, all four wings and the ring in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* The hand closes round the string. A pluck. All bells of heaven. For one moment nobody is old. Then the hand down there points to the enemy: that one, he is not letting me fly my kite. And the whole sky dives.


### 9.11 Genesis (Golden Burger)
**The first egg wanted to fly. It had no idea with what. So it tried everything.**

**Colours:** nest gold #FFD65A, sea green #50E1AA, eggshell blue #BDEBE3, coral #FF8C70, first-air teal #0E5A66.

**Everyday moves:** Idle: hatches something, puts it on its head. Walk: everything that has just hatched follows it in a line. Run: a take-off run for all: fish, frogs, one hedgehog. Eat: shares by beak; everybody wants the same worm.

**Moment it gains the mutation (30 frames):** It gets a goose pimple, then a second, they are eggs, tiny, golden, all over (1-12), tick, tick, tick, tick, tick (13-18), all open at the same time: feathers, fins, moth wings, a propeller, that was a joke, everything flutters, not at the same beat, and it takes off, all its passengers cheering (19-30).

**Its powers:** Gust becomes the first flock there was: birds, flying fish, one tortoise with great ambitions. The tortoise hits. Golden Age and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its two tufts on top, the wide band wound round it in a spiral and the small whirl it floats over, and change the rest as described. The shell is an enormous eggshell-blue egg with golden freckles, and round it, instead of the ribbon, winds a spiral of a hundred smaller eggs, from bottom to top in rows, large, tiny, striped, spotted, one square, all of them warm and golden glowing. The two tufts are the first two feathers in the world, each quite different, for it was still trying. The big egg has a crack in the shape of a branch, sea-green and golden light shining out of it, the brightest point, and an eye is looking and next to it, out of the same crack, eleven smaller ones. The whirl underneath is a nest made of wind, with straw, moss and one spoon. A row of just hatched beings stands at the edge of the nest: a fish with two little wings, a mouse with a cape of skin, a seed with a propeller, and a rock, who says it is just looking. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sea green and gold rim light, deep teal black background.

*Animation and VFX:* The fish jumps. Flap flap flap, plop. The mouse jumps, glides, one hand in its hip. The rock says: later. Hatch: every single egg goes tick at the same time, and it rains babies, and the largest one lands last, on its bottom, with the smallest one on its head.

**Baby**
> Redesign the baby serpent in image 1. Keep its short thick body without legs, big round head, two huge round eyes, two tufts like ears, two tiny wings and its thin curled tail tip, and keep it floating above the ground, and change the rest as described. Cute and funny. The baby has put on everything that flies. A short round noodle in eggshell blue and sea green, down in tufts, and because it did not know which wings one takes, it has two of each: a feather one, a moth one, a leaf, a fin, a maple seed, all tiny, all beating at a different speed, and together they lift it exactly one hand high, tilted. It is blissful. Between its coils it is carrying the last egg, a golden one, as large as its head, shining, the brightest point, wrapped in a scarf, and is listening to it with its whole face. A line of tiny passengers sits on its back with little helmets: fish, mouse, frog, a hedgehog with a balloon, and at the back the rock, eyes shut, holding on tight to the frog. Eye-level three-quarter view, whole body in frame, one creature only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sea green and gold rim light, deep teal black background.

*Animation and VFX:* Tick. It freezes. Tick tick. It shows it to everybody: did you hear? The egg opens. In it there is a second rock. The first rock opens one eye, and has got something in it. A bit of dust.

**Grown**
> Redesign the young serpent in image 1. Keep its long coiled body without legs, raised neck, two horns, two small quick wings, plates along the belly and its pointed tail, and keep it floating above the ground, and change the rest as described. Proud and dangerous. What does not fly gets eaten; so it has learned it quickly. A long, wild serpent, still changing while it strikes: at the back scales of the first fish, in the middle fur, in front feathers, golden, sea-green, coral, every ring of its body one attempt further. The two main wings are of a falcon and a manta ray and a dragonfly in one, feather, skin and glass-clear lattice, and still pushing out new tips. Between the belly plates of golden eggshell something is hatching all the time and flying out screaming with rage: pterosaurs, hornets, swordfish. The horns are coral, budding. A hooked beak has just grown round its jaw, and it seems to like it. It breaks out of a wave, an entire first ocean bursting from its back in drops, and in every drop there is one that has understood. Double strands of light wind round its tail. The golden egg in its chest, cracked, sea-green lightning in it, is the brightest point. Low three-quarter view, dynamic pose, whole body from head to tail tip in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sea green and gold rim light, deep teal black background.

*Animation and VFX:* It has no claws. It looks at its side. It thinks hard, everything goes red. Plop: a claw. Too small. It keeps it, sentimentally. Plop, plop, plop, plop. Those will do.

**Apex**
> Redesign the serpent in image 1 as the key art of a final boss pet. Keep it readable as the same endless serpent in great loops, with four huge wings, a crown of antlers, one great ring floating in the middle through which its body winds, and a fringed tail, never touching the ground, and change the rest as described. Huge and overwhelming. On the morning of the fifth day the sky was empty, and it said: that will not do at all. An endless serpent, made of everything that has ever flown, comes up over the edge of the first ocean, the sun with it, golden, sea green and coral, and the sky fills. Its body is one great living flock: millions of birds, bats, dragonflies, flying fish, seeds, butterflies, pterosaurs, bees, flying so close to one another in the same curve that they are feathers, scales, skin, a single creature in calm gigantic loops. The four wings are the four great migrations, one out of each corner of the world, spread wide, clouds of wings, light between them, song so loud that one can see it. The great ring is a nest, golden, woven out of sunrays, branches and wind, as large as an island, full of glowing eggs, turning, and it winds right through it. A crown of coral trees with herons in them. The face is only a shape in the swarm, two gaps through which the sun is shining, soft and proud like a mother on the first day of school. In its chest hangs the first egg of all, eggshell blue, cracked open, morning streaming out, the brightest point. At the very edge of the last cliff stands a small rock, with a run-up behind it, and two tiny leaves tied on. Low camera looking up, three-quarter view, whole body, all four wings and the ring in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sea green and gold rim light, deep teal black background.

*Animation and VFX:* All fall silent, all the millions, and circle, and look down. The rock swallows. It looks at the abyss. It looks up. From up there, very softly, a beak in every colour: you too. It runs. It jumps. Nothing for a moment. And then the whole sky screams for joy, and dives, and the rock is flying at the head, straight at the enemy.


### 9.12 Supernova (Star Candy)
**Popping candy, only that every grain is a star, and it has just opened its mouth.**

**Colours:** white-hot #FFFBE8, plasma orange #FF7A1F, solar red #D9230F, pan black #17100E, butter gold #FFD24A.

**Everyday moves:** Idle: pop. Pause. Pop. Walk: poppoppop, small steps. Run: a bag that is bursting. Eat: shakes itself, listens, not yet, not yet, now.

**Moment it gains the mutation (30 frames):** A grain in its belly glows (1-12), pop: one ring of its body is twice as large and white and fluffy, it looks at it; pop, pop (13-18), pop pop poppoppoppoppop, from tail to head, faster and faster, and the last one is its face; silence; smoke; pop (19-30).

**Its powers:** Gust becomes a handful of glowing grains. They lie there quite quietly in front of the enemy. The enemy bends down. Supernova and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its two tufts on top, the wide band wound round it in a spiral and the small whirl it floats over, and change the rest as described. The shell is a black iron pan with a lid, bent together to an egg, red-hot at the bottom, lid held down with a chain that is wound round it in a spiral, and all the chain links are jumping. The two tufts on top are two white fluffy clouds of star popcorn that have already got out and look pretty smug. The lid has lifted by a hand's width, white-hot light and glowing golden grains are shooting out, the brightest point, and an eye is looking, eyelid half burst open in the form of a flower. The whirl beneath is a ring of blue-white gas flames, hissing. A tiny moon mouse in a cinema usher's uniform with a torch and a striped paper bag stands there, ear against the pan, one paw up: ssh. A clock in the background says: 2 min 58. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white-hot orange rim light, dark ember red black background.

*Animation and VFX:* Pop. The mouse nods. Pop pop. It holds the bag open. Then nothing. Nothing. It bends over it. It lifts the lid just a tiny little bit. Hatch: white. When one can see again, the arena is up to the knees in popcorn, and somewhere in it the baby is eating its way out.

**Baby**
> Redesign the baby serpent in image 1. Keep its short thick body without legs, big round head, two huge round eyes, two tufts like ears, two tiny wings and its thin curled tail tip, and keep it floating above the ground, and change the rest as described. Cute and funny. The baby has the hiccups, and every hiccup is a small star going off. A round serpent of glowing golden corn grains in a row like a pearl necklace, three have already burst, white, fluffy, huge: one at the tail, one in the middle, and its left ear. The next grain, just behind its head, is swelling, white-hot, light in every crack, trembling, the brightest point, and the baby is looking at it out of the corner of its eye, wings over its ears, lips pressed together, its tail already on the run. A tiny usher mouse with a visor and a fire blanket is creeping up on tiptoe. The floor is full of little black burnt spots and one very tiny crater with a sign: SORRY. Eye-level three-quarter view, whole body in frame, one creature only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white-hot orange rim light, dark ember red black background.

*Animation and VFX:* It gets rounder. Rounder. The mouse throws the blanket. Silence. A soft pfff. It did not go off! Both breathe out. All the others go off.

**Grown**
> Redesign the young serpent in image 1. Keep its long coiled body without legs, raised neck, two horns, two small quick wings, plates along the belly and its pointed tail, and keep it floating above the ground, and change the rest as described. Proud and dangerous. Salty, sweet, and about eleven million degrees. A long serpent like a chain of glowing black-red iron grains as thick as barrels, each cracked, each just before, is lashing across the arena and firing itself off, ring by ring from the tail: exploding stars, white puffed shock clouds of plasma, sharp-edged like flowers made of blades, that shoot it forward with every burst. The head is one burst grain, white jaws folded outward like a cruel tulip, butter-gold fire running from its fangs. The two wings are two explosions that do not stop. The horns: flames, turned back. All round it hang hundreds of small golden grains in the air, very quiet, red spots on them, blinking. The enemy stands in the middle of them. The largest grain in its chest, white-hot, the shell already torn, is the brightest point. Low three-quarter view, dynamic pose, whole body from head to tail tip in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white-hot orange rim light, dark ember red black background.

*Animation and VFX:* It slows down. The gaps between the pops get longer. Pop. Two seconds. Pop. Three. Everybody knows it is done when the gaps get longer. Everybody takes the lid off.

**Apex**
> Redesign the serpent in image 1 as the key art of a final boss pet. Keep it readable as the same endless serpent in great loops, with four huge wings, a crown of antlers, one great ring floating in the middle through which its body winds, and a fringed tail, never touching the ground, and change the rest as described. Huge and overwhelming. The late show: the end of all stars, in one bag, extra large. A titanic serpent, a string of whole suns, orange, red, white, threaded like pearls, winds in gigantic loops through a blackness that has begun to smoke, and from its tail upward they are going off, one after another: supernova on supernova, each opening in a single silent moment to a mountain range of white, gold and orange clouds, puffed, folded, with blazing edges and red caves, more beautiful each time, and the wave of bursts is running along the loops toward the head. The four wings are the four largest blasts, frozen at their widest. The great ring is a red-hot iron edge of the universe's pan, on blue flames of gas nebulae, spinning, and it winds out of it over the rim. A crown of white bursting flowers of light. A huge black-gold face, three-quarters cracked, the light standing out of it like needles, and it is grinning in the most childish joy you ever saw, cheeks blown out. In its chest the last grain, the great one, white, seething, trembling, not yet, the brightest point. In the first row, in red velvet cinema seats that hang in space, sits a single tiny usher mouse, bag on its knees, 3D glasses on, its tail wrapped round the seat. Low camera looking up, three-quarter view, whole body, all four wings and the ring in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white-hot orange rim light, dark ember red black background.

*Animation and VFX:* Pop. Half the sky. Pop. The other half. It gets quiet. Smoke. The mouse reaches into the bag. It has one left. It looks at it: it is glowing. It looks up. The gigantic face nods, eyes wide: go on, do it.


### 9.13 Eclipse (Moon Cheese)
**It has swallowed the sun. You can see exactly how far down it is.**

**Colours:** black sun #07070F, silver #DCE4F2, corona white #FFFDF0, thin gold #E8B84A, noon blue #8FC7FF.

**Everyday moves:** Idle: a light goes slowly from left to right in it; it burps, for one second it is day. Walk: carefully, for with such a thing in your stomach. Run: the sun sloshes. Eat: no thank you, it really could not; well, all right.

**Moment it gains the mutation (30 frames):** The arena gets dark; it is sitting there, with fat cheeks, looking in another direction (1-12), a glow in its throat, gulp, the glow goes down, the whole body lights up from the inside like a lamp, ribs, bones, a clock (13-18), it closes its silver scales over it, clack clack clack, one after another, and only a thin ring of light remains, there where it does not fit (19-30).

**Its powers:** Gust becomes a burp. It is very short, very hot, and it is bright as noon. It says excuse me. Eclipse and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its two tufts on top, the wide band wound round it in a spiral and the small whirl it floats over, and change the rest as described. The shell is black as a new moon, polished, and round it winds a silver serpent band in a spiral, in which a glowing bump the size of a fist is moving upward, slowly, one turn after another. Where it is, the silver scales stand apart and a ring of white corona fire breaks out, the brightest point. The two tufts on top are two silver crescents like ears, listening. In a small round window in the front an eye is looking, black, with a thin golden ring, and it looks guilty. The whirl beneath is a little dusk, with first stars, bats and a cock who does not understand the world any more; he has got his beak open, looks at the clock, shuts it again. A tiny sun with a suitcase, last month's, is climbing out by a rope of knotted sheets at the back. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong silver white with a thin gold edge rim light, blue-black background.

*Animation and VFX:* The bump goes up, day in front, night behind. The cock: cock-a-doo... night. He sits down. Hatch: the bump gets to the top, does not fit, the egg gets longer, thinner, plop: the baby, and it is swallowing hard.

**Baby**
> Redesign the baby serpent in image 1. Keep its short thick body without legs, big round head, two huge round eyes, two tufts like ears, two tiny wings and its thin curled tail tip, and keep it floating above the ground, and change the rest as described. Cute and funny. It was not me, says its whole face. The baby, a small, velvety black noodle with silver freckles, two crescents for ears, is so round in the middle that its short ends no longer touch anything: it has a sun in its belly, a real one, you can see its rays through the skin, a halo of white and gold light round its tummy like a rubber ring, the brightest point. It is lying on it and rocking, tiny wings folded innocently on top, lips pressed shut, and from the corners of its mouth light is coming. Everything round it is in darkness: people with torches, a sunflower with a missing poster, a cock with crossed arms. A single small sunbeam is still sticking out of its mouth like the tail of a mouse, and is wriggling. It is slowly pulling it in, slurp, looking us in the eye. Eye-level three-quarter view, whole body in frame, one creature only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong silver white with a thin gold edge rim light, blue-black background.

*Animation and VFX:* The cock taps its foot. It shakes its head. The belly says from inside, quite clearly: hello? It coughs loudly over it, very loudly. Day, night, day, night.

**Grown**
> Redesign the young serpent in image 1. Keep its long coiled body without legs, raised neck, two horns, two small quick wings, plates along the belly and its pointed tail, and keep it floating above the ground, and change the rest as described. Proud and dangerous. It started with a small light bulb. A long serpent, blacker than the night round it, in armour of silver scales like crescent moon blades that lie on top of one another, tight, and under them it boils: in the middle of its body sits a captured sun, huge, the scales are glowing white at the edges, standing apart, bending, and through each gap shoot blades of corona light, turning as it moves, and cut the arena into slices of day and night, the brightest point. It has wound the coil tight around it like a strangler round a prey that is still winning. The jaw is unhinged, silver fangs, a throat full of gold. The two wings are thin, black, with a rim like an eclipse. Two silver sickles as horns. All shadows run away from it, in a circle. At its tail hang the lamps, candles and street lights it has had as a starter, on a chain, all out. It is not black by nature. That is soot. Low three-quarter view, dynamic pose, whole body from head to tail tip in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong silver white with a thin gold edge rim light, blue-black background.

*Animation and VFX:* It gets its breath. The light goes up its neck, plate by plate, up, up, its jaw begins to glow. It holds a wing in front of its mouth, politely. It takes the wing away.

**Apex**
> Redesign the serpent in image 1 as the key art of a final boss pet. Keep it readable as the same endless serpent in great loops, with four huge wings, a crown of antlers, one great ring floating in the middle through which its body winds, and a fringed tail, never touching the ground, and change the rest as described. Huge and overwhelming. Old stories say that a serpent in the sky eats the sun, and that you have to make a noise, with pots, so that it lets go. This time nobody had a pot. A gigantic serpent of blackest night, silver scales like a sea of moon crescents, lies in immense loops round the whole of the sky, and has just closed its jaws. In the third loop, there where its body is thickest, the sun is burning inside it, enormous, one sees it as an outline through ribs like cathedral arches, and round this loop stands the corona, white streaming fire in all directions, a blazing wreath, the only light in the world, the brightest point. The four wings are four black moons with silver feathers, edged with thin gold, that shut one after the other like lids. The great ring is the golden diamond ring of the last ray, through which it has wound itself, and it no longer gets back through. A crown of silver sickles, a long, noble, ashamed face; its eyes are watering, from the heat. Below it lies the earth in dark blue, stars at noon, the birds on the ground, millions of tiny people with lanterns, all looking up, all silent. Then one small cock flies up on to the highest church tower, puffs himself up, and takes a saucepan and a spoon out from under his wing. Low camera looking up, three-quarter view, whole body, all four wings and the ring in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong silver white with a thin gold edge rim light, blue-black background.

*Animation and VFX:* Tock. One single pot. The gigantic eye wanders down. Tock tock. Somewhere a second one. A lid. A thousand. All pots of the world. It holds its belly. It is terribly loud, and it has such a tummy ache. Oh no, says its face. And opens its mouth, in the direction of the enemy. Good morning.


### 9.14 Nebula (Nebula Smoothie)
**Somebody rinsed out their paintbrush in the night sky. The colour did not dissolve. It looked round.**

**Colours:** wash violet #8F5DE0, hot pink #FF6EC7, ink plum #2A0F3E, wet turquoise #59D9E0, newborn star #FFF4D6.

**Everyday moves:** Idle: runs a bit; a drop at its chin; pulls itself up again. Walk: leaves wet strokes that dry to small clouds. Run: a line in one go. Eat: takes on the colour; with pizza it was yellow for days.

**Moment it gains the mutation (30 frames):** A gigantic drop falls on it from above, plink, violet (1-12), its colours run, it gets blurred, a puddle with two eyes (13-18), a brush comes, thick, wet, takes it up, and paints it back on to the air in one stroke, larger, with a flourish and stars out of the splashes (19-30).

**Its powers:** Gust becomes a brush stroke, ten metres wide, wet, right over the enemy. The enemy is now a lovely sunset. Nebula Veil and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its two tufts on top, the wide band wound round it in a spiral and the small whirl it floats over, and change the rest as described. The shell is a big round glass of painting water in the shape of an egg, and in the clear water a violet and pink cloud of ink is sinking and curling, unbelievably slowly and beautifully, and in it are forming, out of pure chance, a small face, a wing, new stars. The band round it is a wet stroke of violet watercolour, painted right round it in a spiral, with drips. The two tufts are two brushes stuck in, bristles up. A crack runs through the glass, shining star-white and pink light pours out, the brightest point. The whirl beneath is a paint box, open, twelve little pans, all dried up, but one, which is a tiny galaxy. A tiny artist snail with a beret and a moustache made of paint looks at the egg, thumb up, one eye closed, and paints a picture of it, on a snail shell, on her husband. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet and pink rim light, deep plum black background.

*Animation and VFX:* A bubble. The cloud in the glass turns over in its sleep and gets a little more pink. The artist: hold still, darling. Hatch: the glass tips over. Oh no. The puddle spreads across the entire arena, gets a horizon, stars, depth, and out of the middle of it, dripping, the baby pops up.

**Baby**
> Redesign the baby serpent in image 1. Keep its short thick body without legs, big round head, two huge round eyes, two tufts like ears, two tiny wings and its thin curled tail tip, and keep it floating above the ground, and change the rest as described. Cute and funny. The baby has not been told where to stop. A short, thick, soft blot of violet and hot pink watercolour, darker at the rims where it has dried, running pale into the paper, with tiny gold stars in it where salt was scattered; two big shiny ink eyes, the left one has run a bit. Two brushes for ears, with dripping tips, two tiny wings like finger prints. It has wanted to paint a cat, and has brushed against it, now the cat is half violet nebula with stars and does not know if it has permission to be that beautiful. The end of its tail is a fine wet brush with a star shining at the point, the brightest point, and it is just adding a moustache to itself, tongue out. Behind it the entire wall, ceiling, floor, in small pink prints. A tiny sheet of blotting paper is standing in the corner; it is afraid of that. Eye-level three-quarter view, whole body in frame, one creature only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet and pink rim light, deep plum black background.

*Animation and VFX:* It shakes itself, like a wet dog. All colour on the walls. It is white, only an outline. It looks down at itself. The cat comes, sighs, rubs against it once. It is violet again, with some cat.

**Grown**
> Redesign the young serpent in image 1. Keep its long coiled body without legs, raised neck, two horns, two small quick wings, plates along the belly and its pointed tail, and keep it floating above the ground, and change the rest as described. Proud and dangerous. Fluid, and not to be washed out. A long serpent, painted wet in wet in a single furious stroke, violet, magenta, turquoise, ink plum, you can see the bristles in it, the splashes, the places where the brush was pressed so hard that it screamed. It flows round the enemy, runs apart into clouds, tightens again, edges drying to blades. Stars break out in the wet as if gold had been thrown on. The two wings are two backwashes that have exploded into feathers with dark sharp rims. The face is only three brush strokes, and it is the most frightening face in the picture. The horns are two split old brushes, crusted with colours. Drops fall from its fangs, and where they land, the grey floor turns to deep glowing space, and one has to be careful not to step into it. Its tail has already begun to paint over the enemy from the feet up: the legs are sky. The star-white wet light in its chest is the brightest point. Low three-quarter view, dynamic pose, whole body from head to tail tip in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet and pink rim light, deep plum black background.

*Animation and VFX:* It steps back. It looks at the enemy, head on one side. It is not bad. But something is missing. It takes a very large brush, dips it in the darkest pot, and signs.

**Apex**
> Redesign the serpent in image 1 as the key art of a final boss pet. Keep it readable as the same endless serpent in great loops, with four huge wings, a crown of antlers, one great ring floating in the middle through which its body winds, and a fringed tail, never touching the ground, and change the rest as described. Huge and overwhelming. One drop, and there was a universe. An endless serpent out of wet, glowing colour winds through a sky that is still white paper at the edges: violet runs into hot pink, into plum, into turquoise, clouds on clouds, folds, veils, deep dark pools, everything flowing, spreading, growing while you look, and in the wet, where the pigment gathers, thousands of stars light up. Its loops are gigantic brush strokes, you see the grain of the paper through them, tall as mountains. The four wings are four huge blooms of ink in water, unfolding in slow motion, feather out of feather out of feather, pink light in the middle. The great ring is the wet ring that a glass left behind on the sheet, perfect, violet, large as a planetary orbit, and it winds through as if that had been meant. A crown of antlers of thousands of brushes, dripping stars. The face, half finished, drawn with an incredibly fine line, the eyes already done, soft, old, wet, the mouth only sketched in pencil. In its chest, where the first drop fell, the colour is still white from light, the brightest point. Outside, at the edge of the paper, hangs a gigantic hand with a brush, quite still, and a snail with a beret sits on its thumb and shakes her head: leave it. It is finished. Low camera looking up, three-quarter view, whole body, all four wings and the ring in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet and pink rim light, deep plum black background.

*Animation and VFX:* The eyes move. They look at the hand. They look at the empty mouth. The hand trembles, sets down the tip, one small curve. A smile. It thanks it. It turns to the enemy, breathes in, and everything that is wet comes with it.


### 9.15 Singularity (Black Hole Donut)
**It has tied itself into a knot. The knot has pulled tight. Now not even light can get out.**

**Colours:** nothing #000000, disc orange #FF9A3C, disc white #FFF1D6, stretched blue #5B7BFF, shoelace pink #FF7EB6.

**Everyday moves:** Idle: pulls at one end; the other end gets shorter. Walk: rolls, slowly; the floor rolls with it. Run: falls, and calls it that. Eat: puts it next to the knot; the knot has it.

**Moment it gains the mutation (30 frames):** It wants to make a bow, over, under, through (1-12), it pulls, it is a bit tight, it pulls at the other end, tighter; everything in the arena slides one step nearer (13-18), it pulls with all its strength; click; it is black in the middle; round it runs a ring of light and cannot find the way out; a small voice from inside: um (19-30).

**Its powers:** Gust becomes a tiny black knot, thrown underarm. It hangs in the air. The enemy, the floor and the sentence that somebody was just about to say tie themselves round it. Event Horizon and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline and the places of its two tufts on top, the wide band wound round it in a spiral and the small whirl it floats over, and change the rest as described. The shell is a knot. A thick black cord without shine, without surface, wound round itself, over, under, through, a hundred times, pulled together to the shape of an egg, and between the turns blazes thin orange-white light, spinning in the grooves like in a racetrack, and does not get out, the brightest point is where the two ends disappear in the middle. The two tufts on top are the ends of a pink shoelace, a bow, perfectly innocent. One turn is somewhat loose, and there an eye looks out, stretched very long, bent once round the corner. The whirl beneath is the floor itself, tiles pulled up into a spiral like water at a plug. A tiny boy scout badger with a book, 1000 KNOTS, holds it the wrong way round, is already bent like a banana toward the egg, scarf first, and turns the page: number 1001, DO NOT. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong thin orange-white rim light, pure deep black with faint stars background.

*Animation and VFX:* The badger pulls at one end of the bow, just to look. The whole room moves up by a metre. He puts the end back, pats it. Hatch: the bow opens by itself. All light goes in, plop. Dark. Then from the inside, a small voice: is it done like that? And the baby holds up both ends, proud, and is the knot.

**Baby**
> Redesign the baby serpent in image 1. Keep its short thick body without legs, big round head, two huge round eyes, two tufts like ears, two tiny wings and its thin curled tail tip, and keep it floating above the ground, and change the rest as described. Cute and funny. The baby has wanted to tie its shoe, it has no shoes, and that is where the trouble began. A short thick deep black noodle, drawn only by a thin orange-white rim of light, has got itself knotted up: the head sticks out at the bottom left, upside down, the tail tip top right with a pink shoelace bow, one tiny wing out at the front, one at the back, and in the middle of the knot it is so tight that light bends round it in a bright little ring, the brightest point. It is smiling bravely. Everything loose in the room has slid up to it and hangs on it, stretched thin: a sock, a biscuit, a pencil, a duck, long as a flute, who is taking it with dignity. It is holding out one end to us with its tail tip, very friendly: could you just pull here, please? Eye-level three-quarter view, whole body in frame, one creature only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong thin orange-white rim light, pure deep black with faint stars background.

*Animation and VFX:* One pulls. It gets smaller. Tighter. A dot. It says from the dot, very high: other end. One pulls the other end. Pling, it is out, straight as a ruler, all the way across the room. It is so happy. It makes a bow.

**Grown**
> Redesign the young serpent in image 1. Keep its long coiled body without legs, raised neck, two horns, two small quick wings, plates along the belly and its pointed tail, and keep it floating above the ground, and change the rest as described. Proud and dangerous. You will not get out of this one, it does not either. A lean serpent of absolute blackness throws itself in loops across the arena, and each loop is a noose, and each noose is a small dark hole with a burning rim, pulling tight. Its body is seen only from the light, thin orange-white and blue lines racing along the edges, bent, twisted, faster than one can look. Head through the third loop, tail through the seventh, no beginning. The two wings are two bows of stretched starlight, pulled into threads. The horns are bent backward right round to its own neck, and have grown on. Everything is being tied up in it: the horizon is a cord, a street lamp has a reef knot, a cloud a bow, the shadow of the enemy is already threaded. Fangs like shoelace tips, silver, sharp. In the middle of the knot in its chest, there where all ends come together, light burns so thin and white that it hurts, the brightest point. Low three-quarter view, dynamic pose, whole body from head to tail tip in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong thin orange-white rim light, pure deep black with faint stars background.

*Animation and VFX:* It stretches out the enemy's arm, politely. It lays it over the other one. Under. Through. It takes the two ends in its teeth, looks up once more: comfortable? And leans back.

**Apex**
> Redesign the serpent in image 1 as the key art of a final boss pet. Keep it readable as the same endless serpent in great loops, with four huge wings, a crown of antlers, one great ring floating in the middle through which its body winds, and a fringed tail, never touching the ground, and change the rest as described. Huge and overwhelming. At the bottom of everything there is a knot. Whoever undoes it lets the universe fall apart; so it holds on tight. In a black sky, whose stars are all bent to arcs, hangs a serpent without a beginning, blacker than what lies behind it, tied in one gigantic, perfect, terribly beautiful knot, over, under, through, loops as large as solar systems, and into each groove light falls, races, blazes, orange, white, blue, as thin as wire, thousands of rings of it, and none ever comes out. Whole galaxies run into it as shining threads, turning, being twisted into cord. The four wings are four colossal bows of torn starlight, fraying at the ends into sparks. The great ring is the last light that circles there, a perfect blinding ring round the middle, the brightest point, and the knot is pulled through it, tight, creaking. Two antlers of bent space. Far within it, between two loops, very small, stretched, tired, kind, a face, holding both its own ends between its teeth, eyes wide open, since the beginning, without ever having blinked. Before it floats a tiny badger in a scout's scarf and a space helmet, the book under his arm, page 1001, and he salutes. Low camera looking up, three-quarter view, whole body, all four wings and the ring in frame, one serpent only, no legs and no arms. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong thin orange-white rim light, pure deep black with faint stars background.

*Animation and VFX:* Its lips tremble. It has got an itch on its nose. It has had it for thirteen billion years. It looks at the badger. It looks at the enemy. It thinks: only for one second. It lets go with one tooth. And everything, everything, everything there ever was, comes undone in the direction of the enemy. The badger holds one end. It scratches itself. Ah. Thank you.


## 10. Build notes
- **Order:** your yes to the bone names in section 1, then normal Egg, Baby, Grown, Apex, then mutations. No image, no model: I need your picture of each one before I build it.
- **Model:** 3D shape from your `_Clean` image with the body in an open S, never coiled. Coils that touch grow together in the 3D shape and cannot be pulled apart. If the image tool makes the body too short, I build the body as a tube along a curve in Blender and take only head, wings and tail from the picture.
- **Bind pose:** body straight, neck a little raised, wings out. The coils come only from the animation.
- **Body:** a tube with 10 sides (Baby 8), at least 3 rings of edges for each Body bone, so that it bends round. Weights run softly from one bone to the next, 50/50 in the middle. Belly plates are painted, only their edges are real.
- **Follow the path:** each Body bone takes the angle of the bone before it, 3 frames later. For Walk and Run this can be a script later (the head moves, the rest follows); the clips are baked at first.
- **Not through itself:** check coils in Studio from above. Leave a gap of half a body's thickness.
- **Wings:** front pair on the wing bones. Back pair of the Apex: two separate meshes on Body1, turned by script. The small stars at the feather tips: one mesh with all stars, floating, not joined.
- **Ring:** separate mesh, no bone. The body does not really pass through it in every pose: place it round Body2 and let it turn, that looks the same.
- **The line in the air:** a `Trail` between two attachments on TailBone, lifetime 3 seconds, light. Drawings (circle, signature) are ready-made flat pictures that are faded in; a real drawing is not needed. On phones lifetime 1 second.
- **The bump:** scale the bones a little, one after the other; check that the wings do not grow with it.
- **Off the floor:** half a stud of space under it, plus a soft shadow, otherwise it looks as if it was standing wrong.
- **Rig:** `Master_Serpent` does not exist yet. It is made once, after your yes, and used again by 017, 027 and 033.
- **Black mutations:** Voidtouched, Eclipse and Singularity need a bright edge on the texture or a `Highlight`, or the shape is lost on a dark arena.
- **Effect size:** Egg shows the core only, Baby one funny accident, Grown one floor or line effect, Apex everything. Lower the particles on phones.
- **Bright light:** keep full-screen white under a quarter of a second and never flash quickly several times in a row, above all with Supernova and Eclipse; it can be dangerous for some players.
- **Timing:** about half a second of wind-up, brightest in the first quarter, quick fade. The largest flash belongs to evolution, gaining a mutation and the ultimate.
- **Not tested yet:** no image, model or animation has been made from this file. The line in the air, the circle before an attack and the bump are ideas that have to be built. Only the effects in section 11 are built.

## 11. Built VFX for every interaction
These effects exist: 117 for this creature, plus 60 for its 15 mutations. They are in `assets/vfx/creatures/CreatureVfx.rbxm`, and a picture of each is in [vfx/009_VFX.jpg](vfx/009_VFX.jpg) (mutations: [Mutations_VFX.jpg](../_SHARED/Mutations_VFX.jpg)).
17 are made for this creature alone; change them in `LineRecipes.luau`. Names with ^ are shared by Wind creatures and names with * by all creatures, in this creature's colours and shapes; change them in `Recipes.luau`. Shared foods and combos also play this creature's own twist on top. Then run `lune run BuildCreatureVfx`.
Not done yet: the game does not play them (a separate step), nobody has looked at them in Roblox Studio, and the pictures in `sprites/` need uploading, with their ids in `Sprites.luau`.

**Egg**

| Effect | What the player sees |
|---|---|
| EggAura | ribbons of wind wrap the shell |
| EggWobble | it spins like a top, wind whips off it |
| EggTouch * | a soft ring and a few feathers answer the hand |
| EggHatch | the shell unravels like one long ribbon |

**Everyday**

| Effect | What the player sees |
|---|---|
| Idle | feathers float round it, never landing |
| Walk * | its own print glows and fades under each step, feathers jump up |
| Run | it leaves a painted line in the air |
| Jump * | a ring stays where it left the ground |
| Land * | dust ring and a small bounce of feathers |
| Happy | a full loop in the air, drawn in light |
| Bored * | it blows out a few feathers and watches them |
| EatBite * | feathers chip off at each bite |

**Growing**

| Effect | What the player sees |
|---|---|
| GainXp * | a few feathers fly into its chest |
| LevelUp * | its sign opens on the floor, feathers lift it in a pillar of light |
| EvolveBaby | it shoots up, loops once, lands in its own feathers |
| EvolveGrown | a whirlwind takes it up in a corkscrew |
| EvolveApex | it draws a full circle in the sky, and the circle opens into aurora |
| ApexAura | a ring of wind through its coils, aurora on its wings |
| LearnPower * | feathers fly into its head and light up |
| GainMutation * | it goes dark, then bursts out in its new colours |
| EmpoweredGlow * | a bright outline of light and slow gold sparks that stay on |
| FavouriteFood * | hearts burst out with its feathers |
| RefuseFood * | a grey puff; the food bounces off |

**Player and base**

| Effect | What the player sees |
|---|---|
| Petted * | hearts float up |
| Placed * | its sign lights up on the floor under it |
| PickedUp * | a short trail of feathers from the floor |
| GiveMoney * | coins jump out of it |
| Stolen * | a red alarm ring and sweat drops |
| Saved * | a shield flashes, then hearts |
| Sold * | it turns into light and coins |
| Fused * | light is drawn in, a pause, then a huge flash |

**Swallowing a food**

| Effect | What the player sees |
|---|---|
| FoodBreadCrumb * | golden crumbs hop round its head; a ribbon of wind loops round it |
| FoodTaco * | a glowing taco shell snaps shut round it and rings; a ribbon of wind loops round it |
| FoodBanana * | it skids, a yellow streak under its feet; a ribbon of wind loops round it |
| FoodNoodles * | a noodle whirl winds round it; a ribbon of wind loops round it |
| FoodIceCream * | brain freeze: ice snaps shut on its head and pops off; a ribbon of wind loops round it |
| FoodHotSauce * | it turns red and fire shoots from its mouth; a ribbon of wind loops round it |
| FoodSushi * | two clean cuts cross in the air; a ribbon of wind loops round it |
| FoodPizza * | melted cheese drips and sets into a golden plate; a ribbon of wind loops round it |
| FoodEnergySoda * | fizz, lightning, and it shakes into a blur; a ribbon of wind loops round it |
| FoodDragonFruit * | it burps a curl of pink fire; a ribbon of wind loops round it |
| FoodLuckyTaco * | four-leaf clovers spin round it; a ribbon of wind loops round it |
| FoodGoldenBurger * | a golden sunrise opens behind it; a ribbon of wind loops round it |
| FoodStarCandy * | all the light goes in, silence, and it explodes; a ribbon of wind loops round it |
| FoodMoonCheese * | night falls round it and a huge crescent rises; a ribbon of wind loops round it |
| FoodNebulaSmoothie * | pink and violet clouds pour out, stars light in them; a ribbon of wind loops round it |
| FoodBlackHoleDonut * | the hole swallows everything near it and spits it back; a ribbon of wind loops round it |

**Finding a combo**

| Effect | What the player sees |
|---|---|
| ComboMix * | the foods circle its head and are crushed together; a whirlwind carries it all into the air |
| ComboStreetFeast * | a night market lights up, plates land in a ring; a whirlwind carries it all into the air |
| ComboSweetSlip * | a frozen banana slide carries it round; a whirlwind carries it all into the air |
| ComboSnackBox * | a box of light bursts open full of snacks; a whirlwind carries it all into the air |
| ComboSpicyTaco * | a burning taco races round it; a whirlwind carries it all into the air |
| ComboFireRoll * | it curls into a black and red wheel of fire; a whirlwind carries it all into the air |
| ComboPartyNight * | coloured spots, notes and confetti on the beat; a whirlwind carries it all into the air |
| ComboTropicalInferno * | a volcano with palms erupts under it; a whirlwind carries it all into the air |
| ComboCosmicDiner * | a flying diner beams dinner down; a whirlwind carries it all into the air |
| ComboStarfall * | shooting stars rain into a dark pool and leap out again; a whirlwind carries it all into the air |
| ComboBigBang * | five lights fall together, white, then a new universe; a whirlwind carries it all into the air |

**Own battle powers**

| Effect | What the player sees |
|---|---|
| PowerBasic | a tail flick, the air snaps |
| PowerFirst ^ | Gust: a tumbling whirl of wind lifts the foe |
| PowerSecond ^ | Tailwind: the wind takes its side and streams round it |
| UltimateCharge | it coils round the whole arena, the clouds turn |
| UltimateStrike | the horizon folds: a hurricane with wings |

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
| Enter | the clouds open and it winds down a sunbeam |
| Windup * | light gathers in its chest: the cue to dodge |
| Charging * | rising rings and sparks while it charges |
| DashIn * | speed lines and a ring behind it |
| DashAway * | a puff and a line of feathers where it was |
| DodgeStep * | a quick side streak |
| PerfectDodge * | time seems to stop: a bright ring and a clear flash |
| Counter * | it turns the blow round and throws it back as feathers |
| Hurt * | a hit star and flying bits |
| StrongHit * | a big gold hit star, cracks in the floor, flying feathers |
| WeakHit * | a small dull puff |
| Blocked * | a shield plate lights where it was hit |
| Clash * | two lights push against each other, sparks everywhere |
| SwapOut * | it turns into light and shoots up |
| SwapIn * | light falls down and it stands in it |
| KnockedOut | the wind drops; feathers rock slowly down |
| Win | it writes a ribbon of aurora across the sky |
| Lose * | a small grey rain cloud |

**Status effects**

| Effect | What the player sees |
|---|---|
| StatusBurn * | flames sit on its back, smoke above |
| StatusStun * | feathers circle its head |
| StatusShield | wind circles it so fast that it shines |
| ShieldBreak * | the shield cracks and falls as feathers |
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
| Genesis | one drop divides again and again into new life | cells and small leaves of light swim round it | grass and coral sprout and fade | life runs out in rings: water, grass, flowers |
| Supernova | it goes black and small, then a flat ring of fire | fire arcs and embers | the floor glows and cools | half a second of black, then the biggest flash |
| Eclipse | a black disc covers it; one diamond flash | crescents circle; only its edge shines | a round moon shadow slides ahead | all dark, the shadows tick, the diamond strikes |
| Nebula | a cocoon of silk with stars in it is pulled away | cloud and silk drift, stars light up | a puff of violet cloud | it becomes a cloud over the arena, stars switch on in it |
| Singularity | everything slides in to a dot, then a thin ring snaps out | sparks fall inward, a thin disc turns | the floor dips like a sheet | sound stops, all is dragged in, a ring of light blasts out |
