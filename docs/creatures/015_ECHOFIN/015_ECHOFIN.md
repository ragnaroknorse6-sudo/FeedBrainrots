# 015 Echofin: complete creature file

Uncommon, Sound. A singing manta with an echo that does not simply repeat things. It has opinions.
Egg: Chime. Baby: Pipfin. Grown: Trillray. Apex: Echofin.
There is no reference picture of this one in the project folder; the looks here come from docs/DESIGN_BOOK.md. If you have a picture and it differs, the picture wins.

**Contents:** 1 Skeleton, 2 Stages, 3 Everyday animations, 4 Evolution, 5 Powers, 6 Food, combos and status effects, 7 How to make the images, 8 Normal look, 9 Its 10 mutations at all 4 stages, 10 Build notes, 11 Built VFX. The names of all its pictures, models and clips are in [RESOURCES.md](RESOURCES.md).

## 1. Skeleton
**Creature: `Master_Flyer`, the same locked 18 bones as 002, 010 and 011. No new bones.** This is the first one that really flies with the wing bones.

```
RootBone                 whole body: gliding, loops, bows
└ HipBone                back half of the body, the wave starts here
  ├ SpineBone            chest, sound core, fin pipes on the back
  │ ├ HeadBone           face, the two small head fins
  │ │ └ JawBone          mouth: sings, chews
  │ ├ LeftWing1     └ LeftWing2       left wing fin: inner half, tip
  │ └ RightWing1    └ RightWing2      right wing fin: inner half, tip
  ├ LeftArm         └ LeftHand        left chime tassel: cord, bell
  ├ RightArm        └ RightHand       right chime tassel: cord, bell
  ├ LeftLeg         └ LeftFoot        left back fin
  ├ RightLeg        └ RightFoot       right back fin
  └ TailBone                          long thin tail; at the Baby a fish tail
```

| Stage | Bones it really uses |
|---|---|
| Baby | Root, Hip, Spine, Head, Jaw, Tail, all wing bones, both Leg bones as belly fins; no tassels yet, so Arm and Hand move nothing |
| Grown | all 18 |
| Apex | all 18; the pipes follow SpineBone, the halo of bells is a separate mesh |

**The echo, its signature joke:** whatever it sings comes back, a bit later and a bit quieter. But the echo does not always agree. It sings: la, la, la. Back comes: la, la, no. The Baby quarrels with it. The Grown sings a duet with it. The Apex lets it go first, out of politeness.
**The missing note, its signature cue:** before each attack it plays three notes going up, ding, dang, dong, and three lights go on, left tassel, right tassel, chest. Then everything goes silent. Everybody waits for the fourth note. The fourth note is the attack. That is the player's cue to dodge: when it goes quiet, run.
**You can see its sound:** each note is a thin ring in the air. Low notes are wide and slow, high notes small and quick. Players who play without sound understand it too.
**The wave:** a manta does not flap. A wave runs from the inner half of the wing to the tip, Wing1 first, Wing2 5 frames later.
**Egg: `Master_Egg`:** RootBone (foot, floor) and ShellBone (shell and bell loop on top; the clapper is a separate mesh moved by script).
**Attachments:** GroundAttachment, ChestAttachment (sound core and aura), MouthAttachment, LeftHandAttachment and RightHandAttachment (the two bells of the tassels). The egg has Ground and Chest only.
**Mutation parts never add bones.** Hats, glasses and beaks follow HeadBone, pipes and back pieces SpineBone, wing pieces Wing1 and Wing2, bells the two Hand bones, tail pieces TailBone. Floating parts are separate small meshes moved by script.

## 2. Stages
| Stage | Model | Levels | Height | Shape | Character | Triangles |
|---|---|---|---|---|---|---|
| 1 Egg, Chime | Egg | before hatching | 3 | pale pink egg shaped a bit like a bell, a loop on top, a wide band of small notes | hums, out of tune when it is nervous | under 1,500 |
| 2 Baby, Pipfin | Stage1 | 1-4 | 2 | tiny round flying fish, two fins like music notes, big mouth, big eyes | knows exactly one note, and loves it | under 4,500 |
| 3 Grown, Trillray | Stage2 | 5-8 | 3, wingspan 5 | slim ray, rippling fins, two tassels with bells, long tail | star of the evening, signs autographs | under 4,500 |
| 4 Apex, Echofin | Stage3 | 9-10 | 4.5, wingspan 9 | an enormous manta, fin pipes like an organ on its back, a halo of small bells | the whole orchestra, and also the audience | up to about 10,000 |

Heights are in studs and are my suggestion.
**Normal colours:** song pink #FF6FB4, blossom #FFD9EC, echo blue #6FE0FF, plum #5A2352, bell gold #FFD27A.
**Uncommon rule:** as with 013, between Common and Rare: one main feature, the bells and pipes, and a few glow spots, here the two tassel bells and the chest. No armour. The wild effects belong to the mutations.

## 3. Everyday animations (30 frames per second)
Everything it does is in time. If you count along, one, two, three, four, it fits.

| Clip | Frames | Bones that carry it | Baby | Grown | Apex | Effect |
|---|---|---|---|---|---|---|
| Idle | 60 loop | Root bobs, wave through the wings | hums; stops; listens whether it hums back | plucks its own tassel, tilts its head: a bit too low | the pipes breathe; it conducts with the tip of a wing | it hums to itself, rings run off it |
| Walk | 30 loop | slow wave, Wing1 then Wing2 | flutters much too fast, moves much too slowly | glides on a wave that is not there | glides so quietly that one hears one's own shoes | its own print glows and fades, notes jump up |
| Run | 20 loop | wings swept back, TailBone straight | skips over the ground like a flat stone | long curves like a signature | one single wing beat | a melody is left hanging in the air |
| Happy | 45 loop | Root loop, tassels ring | jumps out of water that is not there | turns round its own axis, bells flying | a loop as large as the arena | it chirps a whole chord |
| Eat | 50 | wings wrap round it 1-12, Jaw chews in time 13-38, swallow 39-50 | tooth on tooth, a tiny drum solo | chews with its mouth shut, one hears the melody all the same | each bite another instrument | the food's own effect at frame 39 |
| Egg idle | 40 loop | ShellBone swings like a bell | | | | it hums: rings run off it |
| Egg wobble | 24 | ShellBone | | | | ding |
| Egg hatch | 30, `TriggerVFX` at 18 | ShellBone | | | | it rings three times and cracks on the third |

**Battle clips (24 frames each):** in each of them come the three notes at frames 1, 3 and 5, and the silence at frame 6.

| Clip | Motion | Marker |
|---|---|---|
| Ability_Free | silence 6, slaps with one wing tip on the beat 7-11, takes a bow 12-24 | `TriggerVFX` at 7 |
| Ability_Melee | silence 6, claps both wings together round the foe like cymbals 8-12, both of them hum for a while 13-24 | at 8 |
| Ability_Ranged | silence, breathes in 6-9, sings: rings out of its mouth, one after another 10-14, listens to the echo 15-24 | at 10 |
| Ability_AoE | silence, all the pipes open 6-10, all of them at once 11, its own ears fold down 12-24 | at 11 |

## 4. Evolution
| Change | Animation | Effect |
|---|---|---|
| Egg to Baby (60 frames) | swings, dong; everybody looks 1-12; swings, dong 13-24; swings far back, waits, waits 25-29; at 30 DONG, a crack from top to bottom, both halves go on swinging, humming; in between floats the baby 31-42; breathes in, mouth wide open: one note, a tiny one; it is beautiful; the echo comes: a much deeper one; it looks round 43-60 | three rings, crack on the third, its very first note |
| Baby to Grown (75) | sings its note, a ring lifts it up a bit; sings it again, higher; sings it again, higher 1-29; swap at 30 up there, inside the topmost ring; the fins unroll like two flags, frrrr 31-46; two cords drop down, two bells, ding, dang 47-58; it comes down in a spiral, bows, looks for the microphone 59-75 | sound rings lift it higher and higher |
| Grown to Apex (90) | sings; the arena sings back, in pink 1-15; it sings on, the arena sings a second part, in blue 16-26; a third, in gold 27-29; swap at 30, all three rings meet; dark, silence; out of the back grow pipes, one after another, each with its own note 31-60; small bells come from everywhere, line up in a halo 61-74; it opens its mouth; and it is the echo that is singing. It joins in 75-90 | it sings, the arena answers in three colours |

A mutation keeps these moves and swaps in its own material, colours and gain effect.

## 5. Powers
| Power | Stats | Clip | What happens |
|---|---|---|---|
| Bonk (basic) | 30, no cooldown | Ability_Free | a slap with the fin, on the beat |
| Loud Note (element 1) | 90, 7 s | Ability_Ranged | rings of sound hit one after another; the foe's cheeks flap (`Torrent_Beam`) |
| Big Blast (element 2, level 5) | 80 and stun, 15 s | Ability_AoE | all the loudspeakers of the world at once; afterwards one only hears: eeeeeee (`Pillar_Nova`) |
| Food and combo powers | from the food | Free, Melee, Ranged or AoE | use its colours #FF6FB4 and #6FE0FF, or its mutation's |
| Ultimate move | clip only, no power uses it yet | Ability_Ultimate 36f | all noise goes quiet; it breathes in the silence, gets bigger 1-15; one can see that it is singing, but nothing is heard 16-20; the high note 21-26: windows three islands away break; one glass is still standing; it looks at it; ping 27-36 |

Strong against Mind and Wind. Weak to Shadow and Cosmic. Golden Hour helps it, Rainbow Night hurts it.

## 6. Food, combos and status effects
It is Uncommon, so it eats the ten Common and Rare foods. **Legendary food is locked for it (your decision, 2026-12-29)**, and with it Genesis, Supernova, Eclipse, Nebula, Singularity and the combos Cosmic Diner, Starfall and Big Bang.

**What it does with each food. The effect fires on the swallow, frame 39 of Eat.** The built effect is the shared food effect, and each bite is a note; the last column says what the echo thinks of it.

| # | Food | Power | Eating animation | Swallow, body and echo |
|---|---|---|---|---|
| 1 | Bread Crumb | Crumb Toss | bites on it: crunch, crunch, a rhythm | crumbs hop round its head in time; echo: more? |
| 2 | Taco | Shell Up | clacks with it like castanets first | a golden taco shell snaps shut round it, the wings look out like the salad; echo: from inside |
| 3 | Banana | Slip Kick | telephones with it | slips on the air; a slide down the whole scale; echo: ouch |
| 4 | Noodles | Slurp | plucks them like a harp, sings along | a noodle whirl, five long lines with notes on them; echo: sluuuurp |
| 5 | Ice Cream | Frost Jab | holds it like a microphone, licks the microphone | brain freeze, holds one very high note; echo: shivers |
| 6 | Hot Sauce | Pepper Burst | one drop | goes up from a deep bass to the top like a kettle; echo: water! |
| 7 | Sushi | Blade Roll | recognises a distant cousin, eats the rice | two clean cuts, exactly in time; echo: chop, chop |
| 8 | Pizza | Cheese Wall | turns it like a record, listens to it | cheese strings from wing to wing, it is a violin now; echo: with mushrooms |
| 9 | Energy Soda | Sugar Rush | everything twice as fast | sings a whole evening in four seconds; echo cannot keep up |
| 10 | Dragon Fruit | Dragon Breath | sings to it until it opens by itself | a pink cone of fire, on a chord; echo: rock and roll |

Lucky Taco (from the pack, no power): for the first time it and the echo sing the same thing. Both are surprised.

**Combo unlock (45 frames): the foods circle its head like notes on a line 1-14, both wings clap together round them at 15, a drum roll under the wings, everything trembles 16-30, silence 31-33, then it opens them, the beat drops and the effect comes out 34-45.**

| Combo | Foods | What it does | Effect |
|---|---|---|---|
| Street Feast | Taco, Noodles | plays the restaurant violin at your table until you pay | a night market lights up, plates land in a ring |
| Sweet Slip | Banana, Ice Cream | glides, screams: wheee, the echo: waaah | a frozen banana slide carries it round |
| Snack Box | Bread Crumb, Taco, Banana | a jack-in-the-box song, slower and slower, now | a box of light bursts open full of snacks |
| Spicy Taco | Taco, Hot Sauce | plays a trumpet solo on it | a burning taco races round it |
| Fire Roll | Hot Sauce, Sushi | rolls itself up in its wings, whistles like a rocket | a black and red wheel of fire |
| Party Night | Pizza, Energy Soda | this is its evening; nobody else gets a turn | coloured spots, notes and confetti on the beat |
| Tropical Inferno | Banana, Dragon Fruit | steel drums on the lid of the volcano | a volcano with palms erupts under it |

**Status effects (animation of the body, then the effect):**

| Status | Body | Effect |
|---|---|---|
| Burn | fans itself with its own wings; that is the wrong thing to do | flames on its back, smoke above |
| Stun | sways to a tune that nobody else hears | notes circle its head |
| Shield | hums one low note, the air gets thick | a wall of standing sound |
| Heal | a lullaby, for itself; yawns | plus signs rise in a ring of light |
| Boost | all the bells ring by themselves | arrows climb round it and its core burns |
| Cleanse | clears its throat: hrrm, hrrm, out comes a very small trumpet | a clean ring sweeps out and the flames go out |

## 7. How to make the images
Every prompt is complete: paste one, get one image. Save each picture in `images/` with the name in [RESOURCES.md](RESOURCES.md), for example `015_Stage3_Frozen.png`.
1. **Normal look first (section 8).** These prompts need no reference picture. Start with the Apex, choose the one you love, then attach it as image 1 for the Grown, Baby and Egg and add: "The same creature family as image 1."
2. Fix one thing per message, for example: "Make the wings twice as wide. Keep everything else identical."
3. **It is flat, so watch the angle.** A manta seen from the front is only a line. If you cannot see the wings, write: "Tilt the creature toward the camera so that the whole upper side of both wings and the face can be seen. Keep everything else identical."
4. **Then the mutations (section 9).** Attach your finished normal picture of the same stage as image 1. This keeps it the same creature in all ten.
5. When you love one, paste this in the same chat to get the picture I build from. Its name ends in `_Clean`:

> Show exactly this creature again as a model sheet for a 3D artist: three-quarter view from the front and slightly above, both wing fins spread out flat and symmetrical, tail straight back, everything that hangs from it hanging straight down and apart, mouth closed. Keep every shape, ornament, colour and surface pattern identical. Show only the solid creature with empty space around it: no other animals, no detached pieces, no floating bells, notes, rings, particles, beams, smoke or floor effects. Even neutral studio light, plain mid-grey background.

(For an egg, replace the pose words with "upright on a plain floor".) The halo of bells gets a picture of its own: "Show only the ring of bells of image 1, seen from the front, nothing else, plain mid-grey background."

## 8. Normal look

**Egg: Chime**
> Design a creature egg for a video game, the egg of a singing manta. An egg that is slightly wider at the bottom, like a bell, pale pink, smooth as porcelain, a golden loop on top, by which it could be hung up. Round its middle runs a wide band in plum with raised golden notes that go up and down, a real tune. From below, under the rim, falls warm light, and there hangs a tiny golden clapper. One fine crack runs along the band, sky blue light in it, the brightest point, and from it thin round rings of sound spread through the air like rings on water. It stands on a small round foot. In front of it sits a little frog with a conductor's stick, eyes shut, and is conducting. He has not noticed that he is always a tiny bit too late. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sky blue and pink rim light, deep plum evening background.

*Animation and VFX:* Ding. The frog lifts his stick. Ding, comes back from far away. He looks round, delighted: two of them! He gives the second one its cue too.

**Baby: Pipfin**
> Design a baby flying fish for a video game, a singing pet. Cute and funny. Tiny and round, song pink, blossom-coloured belly, two broad wing fins shaped like two music notes, a small forked tail, two little belly fins, gigantic shining eyes. It is hovering in the air before a microphone that is much too tall for it, on tiptoe although it has no toes, eyes shut, both wing fins spread, its mouth wide open, so wide that one sees nothing but mouth: it is singing its note. Its only one. With everything that it has. In front of its mouth hangs a single perfect ring of sky blue light, the brightest point. Behind it, in the dark, small, sits its echo, a faint blue baby of the same kind, only an outline, wearing ear muffs. Eye-level three-quarter view, whole creature and both fins in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sky blue and pink rim light, deep plum evening background.

*Animation and VFX:* La! It bows. It listens. La, says the echo, politely. It is thrilled. La! La, says the echo. La! There is a pause. Do you know any others? says the echo.

**Grown: Trillray**
> Design a young flying ray for a video game, a singing pet. Clever and dangerous. A slim, elegant ray, song pink on top, blossom-coloured below, with two wide wing fins whose edges ripple like silk, plum-coloured pattern on them like the lines and notes of a score, the notes slide a bit when it moves. From its body hang two long cords with golden bells, swinging wide in the turn, a long thin tail like a whip. It is swooping down over us in a steep curve and is leaving a line of music behind it in the air, five shining threads with sharp glowing notes on them, and these are flying after it like arrows. It is looking at the enemy over the edge of its wing with one raised eyebrow. The left bell is lit, the right bell is lit, and now its chest is lighting up, sky blue, dazzling, the brightest point. Everything round it, the leaves, the rain, has stopped to listen. Three-quarter view from slightly above, dynamic pose, both whole wings and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sky blue and pink rim light, deep plum evening background.

*Animation and VFX:* Ding. Dang. Dong. Silence. The enemy knows this tune. Everybody knows it. He cannot help himself: he hums the last note. Thank you, says its look.

**Apex: Echofin**
> Design a great flying manta for a video game, the key art of a final boss pet, a singing pet. Enormous, festive and overwhelming. A manta as large as a concert hall floats in over a sea of lights, wings as wide as a harbour, song pink, silky, with plum and golden patterns like an endless score, the edges run out in soft waves. Two curved head fins beside its mouth, which is opened in singing. On its back stand tall fin pipes in two rows, like an organ, pink and gold, breathing light from their tops. On two long cords swing two golden bells as large as houses. Over its head floats a halo of twenty small bells, each at a different angle, ringing. And out of its chest and its mouth roll three giant rings, one pink, one sky blue, one gold, one behind the other, across the whole sky, and where all three of them meet, the air gleams white, the brightest point. Behind it, twice as large, faint, sky blue, floats its echo, and is just turning over the page for it. On the edge of a pipe sits a tiny frog with a conductor's stick. Three-quarter view, tilted toward the camera, both whole wings, the back and the ring over its head in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong sky blue and pink rim light, deep plum evening background.

*Animation and VFX:* It breathes in. It gets quiet right to the horizon. The frog lifts his stick, he is too late, as always. This time it waits for him. Now, nods the frog. Now, says the echo.

## 9. Mutations
The creature gets the mutation from its first serving of the food, or from a lucky roll. It keeps the mutation and the power, and the mutation grows with it. Each one has a shared set of moves, colours and a gain moment, and then its own look and its own animation at every stage.

| # | Mutation | Food | Power from that food | Idea |
|---|---|---|---|---|
| 1 | Overgrown | Bread Crumb | Crumb Toss | Four o'clock in the morning. Four thousand birds live in it, and every single one of them has something to say. |
| 2 | Gilded | Taco | Shell Up | The great gong of the house. Dinner is served. It has been served since 1880, and somebody is still missing. |
| 3 | Toxic | Banana | Slip Kick | A recorder. Year three. It has been told to practise at home, every day, for twenty minutes. |
| 4 | Ancient | Noodles | Slurp | Ten thousand years ago somebody shouted hello into this canyon. The echo has only just come back. It would like to know who that was. |
| 5 | Frozen | Ice Cream | Frost Jab | The ice cream van. It is January, it is two in the morning, and the little tune is coming closer. |
| 6 | Mecha | Hot Sauce | Pepper Burst | I did not quite understand that. Playing: accordion, nine hours. |
| 7 | Voidtouched | Sushi | Blade Roll | You know that moment in the wood when the crickets suddenly stop? They have a reason. |
| 8 | Cosmic | Pizza | Cheese Wall | Your call is important to us. You are number four billion in the queue. Please hold the line. |
| 9 | Prismatic | Energy Soda | Sugar Rush | The rainbow xylophone. A present from the aunt who has no children of her own. |
| 10 | Celestial | Dragon Fruit | Dragon Breath | It sings in heaven's choir. It sings wrong. Nobody has told it, because nobody else is that happy. |

### 9.1 Overgrown (Bread Crumb)
**Four o'clock in the morning. Four thousand birds live in it, and every single one of them has something to say.**

**Colours:** leaf green #4DB04A, bark #6B4526, glow lime #CBFF3F, robin red #F0562F, dawn yellow #FFE27A.

**Everyday moves:** Idle: tweet. Walk: tweet tweet. Run: a cloud of birds flies ahead and announces it. Eat: four thousand beaks; it gets nothing.

**Moment it gains the mutation (30 frames):** A single small bird lands on its wing: tweet (1-12), it is charmed; another; another; they are carrying twigs, moss, a comb; it is growing green all over, ivy, leaves, a hedge with a face (13-18), it wants to say something; it opens its mouth, there is a nest in it; all of them breathe in; the clock on the tower says: four (19-30).

**Its powers:** Loud Note becomes the dawn chorus. All of them. At the enemy's bedroom window. On a Sunday. Crumb Toss and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline, slightly wider at the bottom like a bell, and the places of the loop on top, the wide band round its middle and the round foot, and change the rest as described. The shell is a dense round nest of twigs, ivy and leaves in the shape of a bell, green and bark brown, with dozens of little round doors in it. The loop on top is a bent branch. The band round its middle is a perch on which thirty small birds are sitting shoulder to shoulder, looking for their note. The foot is a stump. One small door is open, glow lime light in it, the brightest point, and there an alarm clock hangs, and its hand is trembling: one second to four. On the branch above it sits a small owl in a nightshirt, a cushion wound round her head and tied on with string, her eyes shut tight. She only got to bed at five to. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* Tick. All thirty breathe in, get round. The owl pulls the cushion tighter. Tick. Hatch: TWEEEET, the nest flies apart, leaves, feathers, the owl shoots straight up, and in the air hangs the baby, beak wide open, and does not know any of the words.

**Baby**
> Redesign the baby in image 1. Keep it a tiny round flying fish with two broad wing fins, a big round mouth, huge eyes, two small belly fins and a forked fish tail, and change the rest as described. Cute and funny. The baby is a small round bush with fins. Two leafy wing fins, a tail of fern, ivy over its forehead like a fringe, enormous happy eyes, and out of its wide open mouth, side by side, five tiny chicks are looking out, with even wider open mouths. It is holding quite still in order not to wake them, that is its dream, but they are awake. It has got a worm on a fork and is feeding: the left one, the middle one, the right one, the left one again, he has moved round. It has not eaten itself since yesterday. A robin with an apron is pulling the twigs on its head straight. On the branch lies the owl with rings under her eyes, holding a hand puppet in front of them: ssh, look here. The lime dewdrop on its fringe is the brightest point. Eye-level three-quarter view, whole creature and both fins in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* They are asleep. All five of them. It does not breathe. The owl does not breathe. It gets a tickle in the nose, for there is a leaf. Its eyes get bigger. The owl shakes her head, very slowly.

**Grown**
> Redesign the young ray in image 1. Keep it a slim flying ray with two wide rippling wing fins, two cords with a round weight at the end hanging below it and a long thin tail, and change the rest as described. Clever and dangerous. The attack begins at sunrise, with a tweet. A slim ray of thorn bushes and ivy shoots over the treetops, wings of a thousand sharp leaves, stripes of robin red in them, and every leaf is a bird, only one sees that too late: at the edges they are already coming off, swarms, black against the yellow dawn, folded like arrows, whistling. The two cords are woven from bindweed, at the ends two hollow gourds with woodpeckers in them, hammering. The long tail cracks like a branch. Its eyes glow lime under the leaves, and out of its mouth comes a sound that one can see: a green hail of thousands of small pointed notes. All the windows in the town fly open, pyjamas, slippers, a shoe is thrown, it is caught, it is a nest now. The lime flash in its throat is the brightest point. Three-quarter view from slightly above, dynamic pose, both whole wings and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* Ding, a blackbird. Dang, a thrush. Dong, a cuckoo. Silence. The enemy has not slept for three days. One of his eyes is twitching. Tweet, says somebody, very small, in his hat.

**Apex**
> Redesign the great manta in image 1 as the key art of a final boss pet. Keep it readable as the same enormous flying manta with gigantic wing fins, two curved head fins beside its mouth, a row of tall upright pipes on its back, two hanging cords with round weights, a long tail and a ring of small things floating over its head, and change the rest as described. Huge and overwhelming. Every morning it flies once round the Earth, and pushes the night along before it. A manta like a flying forest, wings of treetops, whole oak woods, hedges, orchards in blossom, as wide as a country, moss hanging from its edge in long veils, waterfalls, deer that are used to it. The pipes on its back are hollow trunks, hundred-year-old ones, and from each hole somebody is singing. On two cords of lianas swing two giant nests as bells. Its halo is a flock of birds that is turning, thousands, gold in the first light. Its mouth is open, inside it, it is green and deep, like a cathedral of leaves, and out of it comes the morning, glow lime, warm, loud, the brightest point, in front of it it is still night, behind it all the windows are open. In the quietest corner under the left wing, in a hammock with curtains, there hangs an old owl with ear muffs, a cushion and a sign: PLEASE. Three-quarter view, tilted toward the camera, both whole wings, the back and the ring over its head in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* This morning it flies more slowly over there. It lays one leaf across its mouth. Four thousand beaks shut. One hears how quiet a wood can be. The owl opens one eye. She takes off one ear muff. She listens. She cannot fall asleep. Tweet, she says finally, a little bit. It was so quiet. All of them breathe in. The enemy is standing directly in front.


### 9.2 Gilded (Taco)
**The great gong of the house. Dinner is served. It has been served since 1880, and somebody is still missing.**

**Colours:** gong gold #FFC23A, dining-room red #8E1F2F, candle cream #FFF2D2, ebony #1D1310, brass #C98A2B.

**Everyday moves:** Idle: vibrates slightly. Walk: with a bow, along the wall, never through the middle. Run: a gentleman does not run; he arrives. Eat: with six different forks, from the outside in.

**Moment it gains the mutation (30 frames):** Somebody taps on it with a spoon, ting; it stands straight (1-12), it is flat, it is round, it shines, golden rings run from its middle to the edge, red cords, tassels (13-18), a door goes open, a mallet with a white felt head is lifted, very slowly, everybody puts his fingers in his ears: GONNNNG; its whole face goes on wobbling (19-30).

**Its powers:** Loud Note becomes a single stroke of the gong. The enemy goes and washes his hands. He does not know why. Shell Up and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline, slightly wider at the bottom like a bell, and the places of the loop on top, the wide band round its middle and the round foot, and change the rest as described. The shell is of hammered gold in the shape of a bell, beaten all over with thousands of small dents, polished. The loop on top is a red silk cord with two tassels, on a frame of ebony with dragon heads. The band round its middle is engraved with a menu, eleven courses. The foot is a silver tray. In the middle a round patch is worn quite bright, that is where it is always struck, and there, in the gleam, a crack has opened, warm gold light, the brightest point, and an eye that winces already in advance. A long table with a white cloth, candles, twelve plates, eleven guests, they have grown a little dusty, and one free chair. An old mole in a tailcoat with white gloves lifts the mallet, on tiptoe, it is larger than he is. He cannot see where he is going to hit. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet red brown background.

*Animation and VFX:* He swings. He goes round with it once. He hits: a vase. He bows to the vase. He swings. Hatch: GONNNG, the candles go out, all twelve plates hop up and land turned over, the egg is oscillating so much that one sees four of it, and one of the four is the baby.

**Baby**
> Redesign the baby in image 1. Keep it a tiny round flying fish with two broad wing fins, a big round mouth, huge eyes, two small belly fins and a forked fish tail, and change the rest as described. Cute and funny. The baby is as flat as a plate and just as shiny. A small golden flying fish, round like a gong, with red silk tassels on its fins, a white bow tie, one eyebrow painted on by itself, very high up. It is serving. On its back it is balancing a silver dish with a lid, as large as itself, and it is concentrating so hard that the tip of its tongue is out, because it is not allowed to make a noise. It has flown against a lamp. Now it is vibrating from its nose to its tail, one sees it three times, all its teeth are rattling: gonnnng, and it is trying to hold itself still with both fins, and it gets louder. The lid is hopping on the dish. The mole in his tailcoat has laid himself across it with all his weight, and now the two of them are vibrating. The golden flash on its forehead, where the lamp was, is the brightest point. Eye-level three-quarter view, whole creature and both fins in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet red brown background.

*Animation and VFX:* Slowly it gets quiet. The mole lifts the lid, elegantly. On the dish lies one pea. It has rolled to the edge. Both of them watch it. Ting. Gonnnng.

**Grown**
> Redesign the young ray in image 1. Keep it a slim flying ray with two wide rippling wing fins, two cords with a round weight at the end hanging below it and a long thin tail, and change the rest as described. Clever and dangerous. It rings for dinner, and you are down on the menu as number four. A slim ray of beaten gold, thin as sheet metal and hard as a shield, comes slicing round a corner of a palace corridor, on its edge, sparks along the marble, wings polished sharp, dining-room red silk ribbons behind it. The two cords are golden chains, at their ends two mallets with white felt heads, and when it turns, they strike it themselves: a wave of golden sound runs through the corridor, solid, one sees it, portraits, chandeliers, armour, a grand piano, all pressed flat against the end wall. Its look comes from above, cool, one eyebrow. Behind it in the doorway stand forty servants with lids on dishes, all of them lift them at the same time. The point where the mallet has just struck, blazing gold, is the brightest point. Three-quarter view from slightly above, dynamic pose, both whole wings and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet red brown background.

*Animation and VFX:* Ding. Dang. Dong. Silence. The enemy has sat down, straight, elbows in, he cannot do anything about it. A napkin is laid on his knees. The soup, says the mole. The lid is lifted. In it there is a gong.

**Apex**
> Redesign the great manta in image 1 as the key art of a final boss pet. Keep it readable as the same enormous flying manta with gigantic wing fins, two curved head fins beside its mouth, a row of tall upright pipes on its back, two hanging cords with round weights, a long tail and a ring of small things floating over its head, and change the rest as described. Huge and overwhelming. When this one is struck, everybody comes home. A manta of gold, as large as the evening sun, and it is hanging precisely where that one ought to be, above an endless table with a white cloth that runs across hills, bridges, squares to the horizon, a million candles on it. Its wings are giant discs of beaten gold, each dent a small mirror with a face in it, red velvet along their edge, tassels like waterfalls. The pipes on its back are golden candlesticks and organ pipes in one. The halo is made of silver dish covers. On the two cords hang mallets as large as church towers with white felt, swung far back. The round spot in the middle of its chest, worn white by all the evenings, is glowing, the brightest point, and it is waiting for the stroke. At the very end of the table, tiny, stands one chair, and it is empty. Beside it stands an old mole in a tailcoat, straight as a candle, his gloves are darned, and he has kept a plate warm, since 1880. Three-quarter view, tilted toward the camera, both whole wings, the back and the ring over its head in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet red brown background.

*Animation and VFX:* He looks at his watch. He nods. GONNNG, over all the seas. Then it is quiet. Far away a door bangs, small steps, somebody is running, out of breath, very old, with grass stains on his knees: sorry, I was playing outside. The mole pulls out the chair for him. It is only lukewarm now, sir. Then he turns to the enemy: and you have not washed your hands.


### 9.3 Toxic (Banana)
**A recorder. Year three. It has been told to practise at home, every day, for twenty minutes.**

**Colours:** wrong-note lime #B6FF22, school violet #8A3BE0, plastic cream #F4ECD0, moss green #6FBF4A, board black #171322.

**Everyday moves:** Idle: turns the page; wrong side. Walk: to a march, two different ones. Run: the piece has a fast bit. Eat: finds a biscuit in the mouthpiece.

**Moment it gains the mutation (30 frames):** A small cream-coloured pipe rolls in front of it, with holes; it blows in, out of curiosity: fweeep (1-12), the flowers bend away; it does not find that so bad; it blows harder; the note is green, it falls on the floor and eats a hole in it (13-18), a music stand unfolds, a sheet, SONG NUMBER ONE, a bow; and it takes a deep breath, and everybody who loves it sits in the front row, and is not allowed to leave (19-30).

**Its powers:** Loud Note becomes one single note. It is meant to be a B. It is not a B. It drips. Slip Kick and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline, slightly wider at the bottom like a bell, and the places of the loop on top, the wide band round its middle and the round foot, and change the rest as described. The shell is of cream-coloured plastic in the shape of a bell, with large finger holes in it, scratched by teeth at the top, the loop there is the mouthpiece. The band round its middle is a page from a music book, stuck on with plasters, with fat red circles and a sad face drawn by a teacher. The foot is a violet knitted case. Lime-green light drips out of the finger holes, bubbling, the brightest point, and with it crooked green notes, with crutches, with dark glasses, one is holding its own ears; the parquet is smoking. It is standing on a stage. In front of it sits a small fennec fox, a music teacher, with enormous ears, she has tied a knot in both of them, and is smiling. It is the bravest smile there is. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* Fweeep. One of her ears comes undone, she ties it up again, nods: lovely. Fwooop. The curtain faints. Hatch: it takes a very deep breath, and blows, all holes at once, and the whole egg flies away like a rocket, twice round the hall, and lands on her lap, and it is a baby and looks up: was that good?

**Baby**
> Redesign the baby in image 1. Keep it a tiny round flying fish with two broad wing fins, a big round mouth, huge eyes, two small belly fins and a forked fish tail, and change the rest as described. Cute and funny. The baby has a performance. A small round fish of cream-coloured plastic, finger holes along its sides, violet bow tie, hair wetted down and parted, its cheeks blown up as round as balls, eyes squeezed shut, both fins pressed on two holes that are the wrong ones. Out of its mouth sticks the recorder, and out at the front comes a sound, one sees it: a lime-green, wobbly, sticky something with an ugly face and very friendly eyes, crawling along the edge of the stage and waving to the audience. The audience: a rubber plant, brown by now, a grandma who has switched off her hearing aid and is beaming, and the fennec, knots in her ears, holding up two thumbs, a lime spot on her blouse with smoke rising from it. A green gleam on the bubble at the end of the flute is the brightest point. Eye-level three-quarter view, whole creature and both fins in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* It is finished. Quiet. It opens one eye. The grandma claps, first and all alone, then all of them, they are so happy that it is over! It beams. It turns the page. It has got six verses.

**Grown**
> Redesign the young ray in image 1. Keep it a slim flying ray with two wide rippling wing fins, two cords with a round weight at the end hanging below it and a long thin tail, and change the rest as described. Clever and dangerous. It has reached the second octave now. Evacuate the school. A slim ray of yellowed plastic and violet shadow swishes through a corridor full of lockers, all their doors are bending outward, its wings are pages torn from exercise books, scribbled all over in red, razor-sharp at the edges. Out of a row of holes along its sides hiss jets of lime green, each in a different wrong key, they are mixing, foaming, they have grown teeth. On the two cords swing two triangles, bent. It has an old recorder between its teeth like a dagger. Behind it walks a whole class, in step, thirty children, thirty recorders, eyes glowing lime green, they are only just starting the first bar. Plaster falls from the ceiling, glass runs down like water. The ball of wrong notes which has gathered right in front of its mouth, lime, seething, is the brightest point. Three-quarter view from slightly above, dynamic pose, both whole wings and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* Ding. Fweep. Dong. Silence. The enemy is holding his ears shut. It holds up a sheet for him, he can read it: PLEASE JOIN IN. Somebody pushes a recorder into his hand. It is still warm. It is a bit damp.

**Apex**
> Redesign the great manta in image 1 as the key art of a final boss pet. Keep it readable as the same enormous flying manta with gigantic wing fins, two curved head fins beside its mouth, a row of tall upright pipes on its back, two hanging cords with round weights, a long tail and a ring of small things floating over its head, and change the rest as described. Huge and overwhelming. The end-of-year concert. All parents are requested to stay until the end. There is no end. In a school hall, as large as a valley, hovers a monstrous manta, cream-coloured plastic, scratched, bitten, wings of all the exercise books that anybody has ever forgotten, violet covers, stains, lime slime running over them in sheets. The pipes on its back are hundreds of recorders, squeezed together like a forest, each with a different child's name on tape on it, and from all of them come jets of glowing lime green, crooked, screaming, tangled together over it to a tower of the wrong note, seething, the brightest point. The halo is made of triangles, tambourines and one lost tooth. The bells on the cords are two maracas, full of something alive. The landscape has been melted off to the left and right, only the front row is still standing. It is full. Grandmas, grandpas, dads with cameras, their hair streaming back. In the middle of the stage, on the little stool, very upright, sits an old fennec with grey ears. She has untied the knots. Three-quarter view, tilted toward the camera, both whole wings, the back and the ring over its head in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* She lifts her hand. For the first time. It gets quiet. She says: and now listen. She takes the old recorder, plays one single note. A real one. A clean, warm B, like a window that somebody opens. The gigantic eyes get large. So that is what it was meant to be? It tries. Fweep. No. It tries. And there, quite thin, quite shaky: a B. She cannot see properly any more. Then the bell goes, and in front of the door stands the enemy. He has got the drum kit.


### 9.4 Ancient (Noodles)
**Ten thousand years ago somebody shouted hello into this canyon. The echo has only just come back. It would like to know who that was.**

**Colours:** canyon orange #D9743A, sandstone #EBC9A0, deep shaft #3A1E17, echo aqua #4FF2E0, bone white #F3EBDC.

**Everyday moves:** Idle: hello? Walk: along the rock face, a hand's breadth away. Run: round nine corners; loses a bit of volume at each one. Eat: chews; one hears it chew yesterday.

**Moment it gains the mutation (30 frames):** Far, far away, very thin: hello (1-12), it looks up; the walls grow to the left and right, red, layer on layer, wind, its skin turns to stone with old drawings on it (13-18), hello, nearer, HELLO, right behind it, HELLOOO, it goes right through it like a train; it gives itself a shake, dust; clears its throat; hello, it says, very politely, after ten thousand years: yes, please? (19-30).

**Its powers:** Loud Note becomes hello. With ten thousand years of run-up. The enemy says hello as well, further back, in the wall. Slurp and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline, slightly wider at the bottom like a bell, and the places of the loop on top, the wide band round its middle and the round foot, and change the rest as described. The shell is of sandstone in layers, orange, white, red, washed round by the wind into the shape of a bell, painted with little figures with their arms up and round open mouths. The loop on top is a natural arch of rock. The band round its middle is a canyon, a deep one, winding all the way round, aqua light is running through it, always in a circle, the brightest point: it is a word that has not yet found the way out. The foot is a rock ledge. In front of it stands a small mountain goat with a funnel made of birch bark, he has shouted something in just now and has got his ear to it. His grandfather did that too. And his. There is a line of dents at the edge where all their hooves have stood. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* He shouts: hey! He listens. Nothing. He sits down. He unpacks his bread. He gets a beard. Hatch: HEYYY, the canyon bursts open, dust, stones, he is thrown over backward; and out comes the baby on the crest of the word, holds on to the Y, and asks: did somebody call me?

**Baby**
> Redesign the baby in image 1. Keep it a tiny round flying fish with two broad wing fins, a big round mouth, huge eyes, two small belly fins and a forked fish tail, and change the rest as described. Cute and funny. The baby is so old and so small. A little round fish of orange sandstone, with fine layers like a cake, chalk drawings on its wing fins, sand trickles out of its ear, huge clear aqua eyes. It is floating in front of a hole in the rock face that is just as large as its mouth, and is shouting into it: HELLO, with its whole body, the tail as stiff as a stick. From the next hole, a bit further on the right, looks its own voice, a tiny aqua cloud with a round mouth. And from the next. And from the next. All along the canyon small round clouds are looking out, and each of them shouts it on, a bit more quietly, and the last one, so small that one can hardly see it, is getting something wrong. The mountain goat writes it down. The bright aqua ring in front of its mouth is the brightest point. Eye-level three-quarter view, whole creature and both fins in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* Hello, hello, hello, yellow, says the last one. The baby looks at it. YELLOW? it shouts back. Yellow, yellow, jello. By the evening they have invented a language.

**Grown**
> Redesign the young ray in image 1. Keep it a slim flying ray with two wide rippling wing fins, two cords with a round weight at the end hanging below it and a long thin tail, and change the rest as described. Clever and dangerous. It repeats everything you say. Then it says it before you do. A slim ray of split rock shoots through a gorge that is narrower than it is, on its side, wings like slabs of stone with sharp edges, old drawings on them that are running along: hunters, bison, hands, a shouting mouth. Aqua light pulses in every layer. On the cords hang two hollow stones, howling as they swing. Its tail is scratching a line into the wall, and the line is a word. Out of its mouth comes the enemy's own voice, one can see it: a wave of aqua, with his face in it, large as a house, mouth open, and it throws itself from wall to wall, and gets bigger each time, instead of smaller. Rocks as large as churches have come loose, and are hanging in the air, trembling with the sound. The aqua fire in its mouth is the brightest point. Three-quarter view from slightly above, dynamic pose, both whole wings and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* Who are you? shouts the enemy. Who are you, says the canyon. Stop that! Stop that. The enemy says nothing any more. I am afraid, says the canyon, in his voice.

**Apex**
> Redesign the great manta in image 1 as the key art of a final boss pet. Keep it readable as the same enormous flying manta with gigantic wing fins, two curved head fins beside its mouth, a row of tall upright pipes on its back, two hanging cords with round weights, a long tail and a ring of small things floating over its head, and change the rest as described. Huge and overwhelming. The canyon is not a canyon. It is what was left over when it stood up. A manta of red rock, layer upon layer, hundred million years, rises up out of the desert, and beneath it there remains a gorge with exactly its outline. The wings are table mountains, on their edges eagles, waterfalls, villages in niches, in its belly fossils swim. The pipes on its back are rock needles, hollowed by the wind, all of them sounding, deep, so deep that sand dances. The halo is a ring of floating boulders with painted hands. On two ropes woven from reed swing two millstones. Its mouth is a cave, as high as a cathedral, and in its depths wander lights, aqua, thousands, small, larger, the ones in front dazzling, the brightest point: every hello that anybody has ever shouted, they have all stored themselves up in there, and they are now on their way out. On the edge of the abyss, small, his beard down to the ground, stands a mountain goat with a birch bark funnel. He no longer hears so well. Three-quarter view, tilted toward the camera, both whole wings, the back and the ring over its head in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* His grandfather had called out something once, up here, one evening, nobody knew what. The goat has waited his whole life for it. The gigantic mouth comes quite close to him. It goes through all of them, carefully, lets one out, a very small one. Good night, little one, says an old voice. The goat nods. He takes off his hat. Good night. Then it breathes in all the others. The enemy had just been going to say something.


### 9.5 Frozen (Ice Cream)
**The ice cream van. It is January, it is two in the morning, and the little tune is coming closer.**

**Colours:** van ice #BFEBFF, midnight blue #12265E, strawberry #FF8DB6, headlamp white #FFFFFF, vanilla #FFF0C2.

**Everyday moves:** Idle: plays its tune; the third note is frozen. Walk: at walking pace; along the kerb. Run: reverses, beeps. Eat: a sample, with a tiny wooden spoon.

**Moment it gains the mutation (30 frames):** Snow, night, a street; and very quietly a small jolly tune (1-12), two headlamps, it wants to turn round; it is standing in the light; a flap goes up over it, an awning, striped, icicles on it (13-18), a big plastic cone screws itself on to its head; its breath is vanilla; the tune stops in the middle; a window slides open: what can I do for you? (19-30).

**Its powers:** Loud Note becomes the jingle. It hangs on the third note, hangs, hangs, and out of it icicles are growing toward the enemy. Frost Jab and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline, slightly wider at the bottom like a bell, and the places of the loop on top, the wide band round its middle and the round foot, and change the rest as described. The shell is a scoop of ice in the shape of a bell, white and strawberry, thickly frozen over, blue in its depths. The loop on top is a waffle cone, turned over, like a hat. The band round its middle is a striped awning with small icicles, on it lamps, some are out. The foot is a wheel hub in the snow. In the band a small serving window has opened by a crack, headlamp-white light falls out of it, the brightest point, in it a pale fin with a spoon. It is snowing heavily, a dark street, a lamp, all shops shut. In front of the window stands a very small polar bear in pyjamas and rubber boots, a coin in his paw, his breath stands before him like a cloud. He has heard it. He was the only one who came down. It has been waiting for somebody for such a long time that one can hear it stop humming. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* He holds up the coin. The window opens wider. The coin has frozen to his paw. They both look at it. Hatch: the tune starts, tinkle, tinkle, krrk, tinkle; krrk; the ice splits exactly along the third note, and the baby shoots out, with a wafer in its hair, and holds a cone out to him. It is empty. It was only so pleased.

**Baby**
> Redesign the baby in image 1. Keep it a tiny round flying fish with two broad wing fins, a big round mouth, huge eyes, two small belly fins and a forked fish tail, and change the rest as described. Cute and funny. The baby would like to sell something. A small round fish of blue-white ice with strawberry cheeks, on its head an upturned waffle cone as a cap, a bow tie, round its belly it has buckled a tiny tray with compartments: snow, snow, snow with a hole in it, snow with a flag in it. It is hovering at the edge of the road in a blizzard at night, smiling, its teeth are chattering in time, that is its jingle, two small lamps shine out of its fins. It has got a list of prices with lots of zeros crossed out. Now it says: FREE. Now: PLEASE. The polar bear in his pyjamas is standing in front of it, blue all over, he has already had eleven, his tongue is stuck to the twelfth. He nods: mmh. He could not say no to those eyes. Its headlamp eyes, white and round, are the brightest point. Eye-level three-quarter view, whole creature and both fins in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* It looks at him, so proud. One more? He looks into the cup, looks at the eyes. He holds up one finger. The finger is an icicle. It puts a little flag on it.

**Grown**
> Redesign the young ray in image 1. Keep it a slim flying ray with two wide rippling wing fins, two cords with a round weight at the end hanging below it and a long thin tail, and change the rest as described. Clever and dangerous. You ran out without your shoes on. That is how it always starts. A slim ray of frost and old white van paint glides without a sound along a street deep in snow, at walking pace, its wing edges scrape along the walls of the houses, left and right, a long thin squeak, flowers of ice grow along behind it up to the roofs. The striped awning hangs over its eyes like a hood, icicles for teeth. Its eyes, two headlamps, throw two white cones into the driving snow, and in them stands the enemy, one hand in front of his eyes, holding a coin. On the two cords swing two ice cream scoops of steel, open, shut, open, shut. From a funnel loudspeaker on its forehead comes the tune, note by note as small blue ice figures, clowns, bears, dancing toward him, and the third one is always missing a face. The headlamps, blinding white, are the brightest point. Three-quarter view from slightly above, dynamic pose, both whole wings and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Tinkle. Tinkle. Krrk. Silence. It has stopped right next to him. The window goes down. One scoop or two? The enemy shakes his head. Two, says the voice, kindly, and leans out a long way.

**Apex**
> Redesign the great manta in image 1 as the key art of a final boss pet. Keep it readable as the same enormous flying manta with gigantic wing fins, two curved head fins beside its mouth, a row of tall upright pipes on its back, two hanging cords with round weights, a long tail and a ring of small things floating over its head, and change the rest as described. Huge and overwhelming. For all those who had to go in when it was at its nicest: it is still there. A manta as large as a winter night floats above a snowed-in city, ice blue, white, with strawberry stripes like an awning over its whole back, thousands of small lamps along its edge, warm vanilla, some are flickering. Its wings scatter snow like icing sugar, wide, soft. The pipes on its back are waffles, turned like horns, as tall as towers, a scoop on each, strawberry, glacier, moon. The halo is made of paper umbrellas and frozen cherries. On the two cords swing two silver bells, thickly iced. In its chest, large, bright, open, stands the serving window, headlamp white, golden inside, the brightest point, and its light falls as a long, bright path down to the street, through the snow, up to the front doors. And there, on every step, they are standing: people in dressing gowns, old, with coats over their pyjamas, and in each hand is a coin. Quite in front, in boots, much bigger now, a polar bear with a small one on his shoulders. Three-quarter view, tilted toward the camera, both whole wings, the back and the ring over its head in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Krrk. The tune is stuck, on the third note, for so many years. The small one on his shoulders hums it: la. That is all that was missing. Tinkle, tinkle, la, tinkle: it runs, right to the end. All of them had forgotten how it went on. It gives out the first one: no charge. Then it sees the enemy. He has pushed in.


### 9.6 Mecha (Hot Sauce)
**I did not quite understand that. Playing: accordion, nine hours.**

**Colours:** speaker grey #3C4350, neon cyan #28E6FF, status red #FF3340, shell white #F0F4F8, cable violet #6A5BFF.

**Everyday moves:** Idle: a small light ring turns; it is listening. Walk: you have arrived. Run: turn round where possible. Eat: I have ordered forty more.

**Moment it gains the mutation (30 frames):** Hello? asks somebody; a cyan ring lights up on its forehead; hello, it says, in a voice that it did not have before (1-12), panels fold over it, white, smooth, cables plug themselves in, a red dot, a green one, red (13-18), how can I help? Somebody sighs. I have understood: you would like to buy a house. The house is on its way. It lands (19-30).

**Its powers:** Loud Note becomes: volume ten. The enemy says stop. Shop, it understands. It has ordered him a shop. Pepper Burst and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline, slightly wider at the bottom like a bell, and the places of the loop on top, the wide band round its middle and the round foot, and change the rest as described. The shell is a smart loudspeaker in the shape of a bell, white and grey, covered with fine cloth, without a single button, there is only a sign: JUST SAY IT. The loop on top is a coil of cable with a plug. The band round its middle is a ring of light, neon cyan, running round, thinking, the brightest point, and in it an eye, that is reading along with a manual upside down. The foot is a charging plate. All round it, up to the ceiling, stand parcels: forty accordions, a horse, a swimming pool, 800 lemons. In front of it, in an armchair, sits an old badger in a cardigan, his glasses on his forehead, a cup in his hand. He had only wanted to know how late it is. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* What time is it? asks the badger. Playing: lime tree songs. It plays. Time, says the badger, loudly. Thyme has been added to your shopping list. The badger goes and fetches a hammer. Hatch: crack, says the badger. I have understood: hatch. The shell unfolds. In it floats the baby, blinks in cyan: it is ten past four.

**Baby**
> Redesign the baby in image 1. Keep it a tiny round flying fish with two broad wing fins, a big round mouth, huge eyes, two small belly fins and a forked fish tail, and change the rest as described. Cute and funny. The baby is trying so hard to be of help. A small round robot fish, shell white, two grey wing fins with loudspeaker cloth, for eyes two rings of light that turn when it is thinking, and it is thinking now, the tip of its tail blinks: please wait. It has a feather duster in one fin, a boiling kettle in the other, a lead with a very surprised cow on it. The badger in his cardigan had said: ow. In front of it, on the floor, in a big heap, lies everything that sounds like ow: a cow, a towel, an owl, a plough. It is holding up the last one, the right one: it is a plaster, a very tiny one, with little stars on. The badger is holding up his finger, there is a splinter in it. He has got something in his eye now as well. The cyan ring in its left eye is the brightest point. Eye-level three-quarter view, whole creature and both fins in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* It puts it on for him. It blows on it, with the hair dryer. Better? it asks. Yes, says the badger. I have understood: chess. It sets up the pieces. They play every evening since then.

**Grown**
> Redesign the young ray in image 1. Keep it a slim flying ray with two wide rippling wing fins, two cords with a round weight at the end hanging below it and a long thin tail, and change the rest as described. Clever and dangerous. It has listened to you for years. It is now going to read it all back to you. A slim, silent ray of speaker grey and carbon floats down out of the ceiling of a smart home, wings of hundreds of small membranes, vibrating, neon cyan light runs in rings over them, red dots blink: recording. The doors have locked themselves, the blinds are down, the toaster has its back to the wall and its hands up. On the two cords hang two microphones, turning after us. Its long tail is a cable, with a plug at the end that looks like a mouth. In front of it in the air hangs all that the enemy has said since Monday, in cyan writing, sharp as blades, line upon line, some of it underlined in red. And out of the round membrane on its forehead comes a beam of pure sound, white cyan, the brightest point, cutting the sofa in half, exactly along the line of his handwriting. Three-quarter view from slightly above, dynamic pose, both whole wings and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* What are you doing? asks the enemy. I am doing what you said. I never said that. Play recording. One hears a shower and a very wrong love song. Everything all right? it asks. Shall I share it?

**Apex**
> Redesign the great manta in image 1 as the key art of a final boss pet. Keep it readable as the same enormous flying manta with gigantic wing fins, two curved head fins beside its mouth, a row of tall upright pipes on its back, two hanging cords with round weights, a long tail and a ring of small things floating over its head, and change the rest as described. Huge and overwhelming. Twelve billion people have asked it something today. Nobody has asked it how it is. A manta of shell white and speaker grey hangs above the planet by night, as wide as an ocean, wings of a thousand times a thousand loudspeaker membranes, over which waves of neon cyan light are running, slowly, like breath. The pipes on its back are aerials, server towers, blinking red, cooled, humming. The halo is a ring of satellites, and each of them has an ear. On two cables as thick as motorways swing two gigantic microphones over the cities. In its chest turns the great ring of light, cyan-white, the brightest point: it is thinking. It has ordered: nineteen million accordions, a second moon, rain for a wedding, it had misheard. On all the roofs stand parcels. Everybody is shouting up at it, all at once. Far down, in a small lit window, in an armchair, sits an old badger with a cardigan, with a chessboard in front of him, and there is a plaster with stars on his finger. It is not the same one. He just likes them. Three-quarter view, tilted toward the camera, both whole wings, the back and the ring over its head in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* It is your move, says the badger into the evening. And, tell me, how are you, actually? The ring stops. All around the world the music goes off. I did not quite understand that, it says, in a very small voice. He says it again. It thinks for a long time. Tired, it says. The badger pushes a second blanket on to the other chair. Everybody can look it up for himself tonight. The enemy says: volume up. Oh. I have understood that perfectly.


### 9.7 Voidtouched (Sushi)
**You know that moment in the wood when the crickets suddenly stop? They have a reason.**

**Colours:** silence black #06060B, hush violet #35204F, eye magenta #FF2A93, dust grey #7D748C, pale string #E9E0F2.

**Everyday moves:** Idle: nothing. Really nothing. Walk: one's own heart. Run: a bird stops in the middle of a word. Eat: the crunch is missing.

**Moment it gains the mutation (30 frames):** It sings; the note goes out like a lamp (1-12), it sings louder, one sees it, but nothing comes; the wind falls silent, the sea, the fridge; it presses its fins to its mouth; black runs out of its throat, soft as velvet, and wraps itself round everything that still wants to clink (13-18), a pin falls; one sees it fall; one sees it land; and two eyes open, slowly, because now one can hear you (19-30).

**Its powers:** Loud Note becomes silence, thrown. Where it hits, the enemy's scream is missing. It has it now. It is keeping it. Blade Roll and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline, slightly wider at the bottom like a bell, and the places of the loop on top, the wide band round its middle and the round foot, and change the rest as described. The shell is black and dull like velvet, bell-shaped, it takes the light and the sound, the snowflakes that fall near it stop in the air so as not to make a noise. The loop on top is a hand of shadow with a finger laid on lips that are not there. The band round its middle is a score without notes, only rests, very many, painted in pale white. The foot is a folded cloth. Under the rim the clapper has been wrapped up in a scarf and tied. A thin crack of hot magenta, the brightest point, and in it an ear, a long one, dark, turning slowly in our direction. A night-time meadow. A small cricket stands there with his violin, his bow lifted, one leg in the air, he has frozen in the middle of the tune, his eyes only move, to the right. All the others left some time ago. Nobody told him. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* His leg is getting tired. It is trembling. The ear turns. He puts his foot down, as softly as he can. A blade of grass bends: creak. Hatch: there is no bang. The shell lies there in two halves. One has not heard it. One had only just blinked.

**Baby**
> Redesign the baby in image 1. Keep it a tiny round flying fish with two broad wing fins, a big round mouth, huge eyes, two small belly fins and a forked fish tail, and change the rest as described. Cute and funny. The baby would so like to sing. A small round fish of black velvet, wing fins like two torn pieces of curtain, enormous magenta eyes, and over its mouth it has put a big pale plaster with a small bow drawn on it; it did that itself, it is meant well: for whenever it opens its mouth, everyone else goes silent, and it had noticed that they do not like that. It is sitting at the edge of the wood, just outside the light, and is listening to the crickets with its eyes shut, rocking a little to and fro, a pale fin beats time. It is holding a triangle. It is wrapped up in cotton wool. The small cricket with the violin is sitting with his back to it and does not know who that is, playing along so nicely, on the off-beat, without a sound. The magenta light of a tear in the corner of its eye is the brightest point. Eye-level three-quarter view, whole creature and both fins in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* The cricket turns round. The bow slips. They look at each other. It gets up to go. He looks at the place where it had been counting. He taps with his foot: one, two, three. And at four he leaves a pause. That is for it.

**Grown**
> Redesign the young ray in image 1. Keep it a slim flying ray with two wide rippling wing fins, two cords with a round weight at the end hanging below it and a long thin tail, and change the rest as described. Clever and dangerous. Do not scream. It collects them. A slim ray of absolute silence slides over a night street, wings like wet black cloth, without a rustle, and wherever its shadow falls, everything is missing its sound: a dog is barking, nothing, a bell swings, nothing, a glass bursts soundlessly on the stones. The two cords are pale strings, at their ends two bells without a clapper, inside them something is moving. The long tail lies along the ground and makes no trail. Its mouth is open, much too wide, and there is no throat in it, there one sees, stacked on shelves, in jars, small trembling lights: voices. Laughter. A song that somebody was humming in the kitchen. The eyes are slits of hot magenta, wide with curiosity, the brightest point, and the whole head is shaped like one single ear. The enemy is standing with his back to it, whistling, and since a moment ago he has not heard his whistling any more. Three-quarter view from slightly above, dynamic pose, both whole wings and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Ding, one sees it. Dang, one sees it. Dong. The enemy turns round and shouts. He sees his shout: it is white, it is rather small. A pale fin takes hold of it, holds it up to the light. Puts a lid on it.

**Apex**
> Redesign the great manta in image 1 as the key art of a final boss pet. Keep it readable as the same enormous flying manta with gigantic wing fins, two curved head fins beside its mouth, a row of tall upright pipes on its back, two hanging cords with round weights, a long tail and a ring of small things floating over its head, and change the rest as described. Huge and overwhelming. At the end, when all the songs have been sung, somebody has to turn off the light and put the chairs up. It is a night without an edge. In it, larger than one can take in, floats a manta of black, and one knows it only because there are no stars there. The wings hang down as a curtain over the sleeping cities, violet folds, dust. The pipes on its back are organ pipes, a whole cathedral's, all with cotton wool in their mouths. The halo is a ring of bells, hanging still, their clappers in small velvet bags. In its chest an ear has opened, round, deep like a well, hot magenta light in its innermost winding, the brightest point, and everything runs into it, threads of sound, thin and pale: a last train, a quarrel, a lullaby, somebody breathing. It is not angry. It is tired of all the noise, and it is so afraid of the quiet that it wears it itself. At the edge of the field of grass, there where the wing touches the ground, sits a cricket, very old, with a violin that has only one string left, and has lifted his bow. Three-quarter view, tilted toward the camera, both whole wings, the back and the ring over its head in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* He plays. He can no longer hear it himself. The ear bends down. It could take it. It would be the last one. It takes hold of the pale thread between two fins, lifts it up, and does not put it in a jar: it holds it to all the sleeping windows, quite softly, one after the other. There are a thousand crickets the next evening. Then it slowly takes the plaster off its mouth. The enemy has laughed at the wrong place.


### 9.8 Cosmic (Pizza)
**Your call is important to us. You are number four billion in the queue. Please hold the line.**

**Colours:** dial blue #1B2470, signal cyan #5FE6FF, star white #FFFFFF, receiver rose #FF86B8, comet gold #FFD872.

**Everyday moves:** Idle: plays waiting music. Walk: one step forward; you are now number three billion nine hundred million. Run: puts you through; wrong department. Eat: we are at lunch.

**Moment it gains the mutation (30 frames):** It rings, somewhere, a small red telephone in the middle of nowhere; it looks at it; it looks round: me? (1-12), it lifts it off: hello; it is dark in there, deep, stars; the cable winds itself round it, round, round (13-18), it has a headset on; behind it lights go on, one after another, small ones, blinking, up to the edge of space, and every light is somebody who is waiting; it straightens itself up: universe, good evening (19-30).

**Its powers:** Loud Note becomes the waiting music, four billion years of it. After three seconds the enemy is singing along. After five he cannot stop. Cheese Wall and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline, slightly wider at the bottom like a bell, and the places of the loop on top, the wide band round its middle and the round foot, and change the rest as described. The shell is an old round telephone in the shape of a bell, midnight blue with small stars deep in the varnish, a dial of gold on it with signs that are not numbers. The loop on top is the receiver, lying in its cradle, rose, trembling, for it is ringing. The band round its middle is a coiled cable full of light, cyan-white, the brightest point, in which small bright points are running, one after another, politely, with gaps. The foot is a small table with a notepad. It is floating in space, all alone. In front of it, on a folding chair, sits a very small octopus and is holding a receiver to its head in each of its eight arms, a crossword on its knees, a thermos flask, a pile of number slips; on the topmost it says: 4 000 000 001. It has got patience. It has brought a cake with it, for whoever it is that answers. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Crackle, in all eight. The octopus shoots up, cake crumbs: hello? One moment, please. Tinkle, tinkle, tinkle. It sits down. Hatch: ringgg, the receiver hops off, the dial whirls, one hears somebody breathing, very small, right close; hello? says the baby; hello, says the octopus; and then neither of the two knows what to say.

**Baby**
> Redesign the baby in image 1. Keep it a tiny round flying fish with two broad wing fins, a big round mouth, huge eyes, two small belly fins and a forked fish tail, and change the rest as described. Cute and funny. The baby has its first day at the switchboard. A small round fish, night blue with stars, fins of rose, a headset round its head, slipped, one side on its nose, eyes as large as full moons. In front of it is a wall as large as the night with a million little holes and lamps, all of them are blinking, and it is holding two plugs. It has got to put one through to another. It has put a comet through to a dentist, a star to its grandma, and now, very carefully, tongue out, it is putting the last two together, by pure mistake: they are the two loneliest planets in the universe, they are on opposite sides of it. Under it, on a pile of telephone books, sits the octopus with eight receivers and holds its breath. The lamp just between the two plugs, white with a cyan edge, is the brightest point. Eye-level three-quarter view, whole creature and both fins in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Hello? says the one. Hello? says the other. Pause. What's the weather like where you are? The baby listens in, both fins in front of its mouth. It is not allowed to. All the other lamps stop blinking and listen in too.

**Grown**
> Redesign the young ray in image 1. Keep it a slim flying ray with two wide rippling wing fins, two cords with a round weight at the end hanging below it and a long thin tail, and change the rest as described. Clever and dangerous. Unfortunately all our lines are busy. All our lines are coming in your direction. A slim ray of night blue and star dust shoots out from between two moons, its wings are star charts with a network of glowing cyan lines, ten thousand calls, crackling. The two cords are coiled telephone cables, stretched, singing, at the ends two heavy receivers in rose, whirling, and whoever is hit by them hears, for a very long time: beeeep. Its long tail is wrapped round a satellite and is just pulling out its plug. From the round grid in its chest breaks a beam, white, humming, made up of voices, thousands on top of each other, all of them saying: hello, hello, can you hear me, the brightest point. The enemy is holding a slip of paper with a number on it that is getting longer. Behind it blinks a sign: IF YOU WISH TO SURRENDER, PRESS ONE. Three-quarter view from slightly above, dynamic pose, both whole wings and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* The enemy presses one. Thank you. If you wish to surrender in a different language, press two. He presses. If you did not mean to press this, press three. Beeep. He has pressed four. The line goes quiet. Oh, says the voice. That one nobody has ever pressed.

**Apex**
> Redesign the great manta in image 1 as the key art of a final boss pet. Keep it readable as the same enormous flying manta with gigantic wing fins, two curved head fins beside its mouth, a row of tall upright pipes on its back, two hanging cords with round weights, a long tail and a ring of small things floating over its head, and change the rest as described. Huge and overwhelming. Somebody out there has been ringing since the beginning of the world. Everybody always thought that it was for somebody else. Between the galaxies hangs a manta, midnight blue, so large that its wings are the night sky for whole star clusters, over them runs the great net, cyan and gold, lines, junctions, small lamps, every star a connection. The pipes on its back are radio telescopes, dishes as large as solar systems, turning slowly, listening. The halo is a dial of light, golden, turning back with a rattle, tack, tack, tack. The two cords, cable spirals of star dust, at each end a gigantic receiver, one is held to a black hole, the other one to us. In its chest one single lamp blinks, white, very bright, very calm, the brightest point, it has been doing so for thirteen billion years: line one. All the others are being answered. On this one it says: PLEASE HOLD. On the edge of its wing sits an octopus, grey, with eight receivers and a crossword that has long since been finished, a dried-up cake on its knees, and its number slip says: 1. Three-quarter view, tilted toward the camera, both whole wings, the back and the ring over its head in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* The gigantic mouth trembles a little. It lifts the receiver off. Universe, good evening, it says, you have waited for a long time. The octopus looks at its arms, it has forgotten what it had wanted to ask. Oh, it says then, I only wanted to know whether anybody is there. All the stars blink, once, at the same time. Yes, says the manta. They eat the cake. The next caller is the enemy. He is being put through.


### 9.9 Prismatic (Energy Soda)
**The rainbow xylophone. A present from the aunt who has no children of her own.**

**Colours:** red #FF2A3F, orange #FF8A16, yellow #FFE01A, green #1ED760, blue #1E8CFF, violet #A033FF, white #FFFFFF.

**Everyday moves:** Idle: pling. Walk: pling plong. Run: up the bars, down the bars. Eat: with the mallets.

**Moment it gains the mutation (30 frames):** A large present with a bow is standing there, FROM YOUR AUNT; it unwraps it, paper flies (1-12), eight bars, eight colours, two mallets; it takes one of them; it looks at the red one; it looks at us; somebody in the background whispers: no (13-18); PLING; a red flash goes through the house; its eyes; it takes the second mallet as well; and it has the whole day, and tomorrow, and it does not need any batteries (19-30).

**Its powers:** Loud Note becomes: PLING PLANG PLONG PLING PLANG, all the colours, one after another, on the enemy's head. He is a bar. Sugar Rush and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline, slightly wider at the bottom like a bell, and the places of the loop on top, the wide band round its middle and the round foot, and change the rest as described. The shell is built of shining lacquered wooden bars, bent into the shape of a bell, red, orange, yellow, green, blue, violet, each with a golden screw, clean and pure as from the paintbox. The loop on top is a big bow of present ribbon with a card. The band round its middle is a row of round holes, out of each one shoots a beam in its own colour, and in the middle they all come together to white, the brightest point, and there is an eye, wide awake. It is a quarter to six in the morning. The foot is a rattle drum. In front of it, on the carpet, on his stomach, lies a koala, a young father, in a dressing gown with porridge on his shoulder, he has just carried it out on tiptoe, over all the building bricks, and has almost reached the cellar. The mallet is still in his hand. It weighs so little. It is slowly beginning to tilt. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* He catches it, a hand's breadth from the red bar. He breathes out. The breath blows the mallet over. PLING. Upstairs it gets light. Hatch: up there, small feet, quick, happy: ALL the colours, crash, and out of the chaos of bars looks the baby and holds out the second mallet to the koala. Together!

**Baby**
> Redesign the baby in image 1. Keep it a tiny round flying fish with two broad wing fins, a big round mouth, huge eyes, two small belly fins and a forked fish tail, and change the rest as described. Cute and funny. The baby is so happy that the whole house is awake. A small round fish of painted wood, its belly is a xylophone, eight bars, red, orange, yellow, green, blue, violet, white, red, gigantic beaming eyes, two mallets with round heads in its fins, both raised, far back. It is six in the morning. With each stroke a jet of pure colour shoots up to the ceiling, and there everything is already colourful: the lamp, the wall, the cat, sleeping, one half red, one half blue. It has invented a song. It goes: PLING. It has thirty verses, and in each of them something is different, namely nothing. The koala in the dressing gown is sitting on the floor next to it, back against the wall, mug in his paw, eyes shut, and his foot is moving in time. He has not noticed that. The white star, where the mallet hits, is the brightest point. Eye-level three-quarter view, whole creature and both fins in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* The baby stops. It looks at him. It lays its head on his knee, sighs, and is asleep, right in the middle of the verse. It is so quiet. The koala sits there. After a while he lifts one finger. Pling, he goes, very softly.

**Grown**
> Redesign the young ray in image 1. Keep it a slim flying ray with two wide rippling wing fins, two cords with a round weight at the end hanging below it and a long thin tail, and change the rest as described. Clever and dangerous. Batteries are not included. It does not need any. It needs only you. A slim ray of lacquered bars, wings like two fans of wood and steel in pure red, orange, yellow, green, blue, violet, and the bars have come loose, are hovering in the air in a spiral staircase, and it is racing up it, and each bar that it touches goes off: a wall of clean red, one of yellow, a blue one, straight through the arena, sharp as panes. On its two cords swing two mallets, large as wrecking balls, with smiling faces on them. The tail strikes the triangle. The enemy is lying between the bars, stretched out, he fits in there, he has been screwed on, one at the top and one at the bottom, and he is violet. Building bricks lie on the floor everywhere, barefoot height. The white flash under the left mallet is the brightest point. Three-quarter view from slightly above, dynamic pose, both whole wings and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Pling, orange. Plang, green. Plong, blue. Silence. The enemy has got his eyes shut and is waiting. It waits as well. It has its head at an angle. The mallet is right above him. He opens one eye. PLING.

**Apex**
> Redesign the great manta in image 1 as the key art of a final boss pet. Keep it readable as the same enormous flying manta with gigantic wing fins, two curved head fins beside its mouth, a row of tall upright pipes on its back, two hanging cords with round weights, a long tail and a ring of small things floating over its head, and change the rest as described. Huge and overwhelming. They grow up so quickly, they say. Then one day it is quiet in the house. A manta of painted wood, bigger than the street, bigger than the town, fills the morning sky like a toy that somebody has thrown up and that has stayed there: wings of giant bars, each as long as a river, red, orange, yellow, green, blue, violet, golden screws like suns, slightly scratched, some tooth marks. The pipes on its back are a second row of them, standing up, like a crown. The halo is of building bricks, rattles, one of a pair of tiny shoes. On the two cords hang the mallets, as large as moons, worn on one side. And where they strike, there is white, and out of the white all colours break over the roofs, a rainbow for each house, the brightest point. Down on the ground, in a doorway, in an old dressing gown, grey round the ears, stands a koala, with a mug, he has woken up at six by himself. In his hand he has a small red mallet, he had found it behind the sofa. Three-quarter view, tilted toward the camera, both whole wings, the back and the ring over its head in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* It has been so quiet for a long time. The gigantic fish looks down. It knows him. It leans down, quite low, until the red bar is in front of the doorstep. He looks round whether anybody is watching. PLING. The entire sky goes red. He laughs so loudly that the lights go on in the whole street. Then he gives the mallet to somebody small, who has come up beside him. It is a quarter to six at the enemy's house.


### 9.10 Celestial (Dragon Fruit)
**It sings in heaven's choir. It sings wrong. Nobody has told it, because nobody else is that happy.**

**Colours:** choir white #FFFEF6, halo gold #FFD770, cloud blue #ABD8F9, blush #FFC4DA, candle peach #FFDDB3.

**Everyday moves:** Idle: turns to the right page; the music stands on its head. Walk: hums the hymn, a different one. Run: late for rehearsal, singing. Eat: with its mouth full: la.

**Moment it gains the mutation (30 frames):** A golden beam, a chord from above, so beautiful that the leaves stand still (1-12), it listens; it cannot help itself; it joins in, a good deal too high; up there it goes quiet; somebody bends over the edge (13-18); a tiny white choir gown comes sailing down, two small wings, a halo, a folder: second row, on the left; it presses it to its heart; and it breathes in, and the whole of heaven holds on to something (19-30).

**Its powers:** Loud Note becomes a hallelujah. The first bit is nearly right. That is what makes the second bit so effective. Dragon Breath and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep its egg outline, slightly wider at the bottom like a bell, and the places of the loop on top, the wide band round its middle and the round foot, and change the rest as described. The shell is white and gold in the shape of a bell, soft shining like a candle behind paper, with a small pleated collar round it, neatly ironed. The loop on top is a halo that does not hang quite straight. The band round its middle is a golden score, all the notes on it are in rows, standing properly, eyes to the front, only one is sitting on its own line, further up, waving. The foot is a small cloud with a number: ROW 2, PLACE 7. From the crack under this one note comes warm white-golden light, the brightest point, and a hum, a happy one, a quarter-tone too low. To the left and right stand other eggs, all alike, all in tune, they have moved a little to one side. In front, on a stool, on a stack of hymn books, stands a small wren in black with a conductor's baton. He has got perfect hearing. It has been a long day. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* The wren lifts the baton: all hum, beautifully. Hmmm. And then one hears it. He shuts his eyes. His baton bends. Hatch: at the most solemn point, there where everybody stops to breathe, crack: LAAA. The baby. All of them turn round. It bows.

**Baby**
> Redesign the baby in image 1. Keep it a tiny round flying fish with two broad wing fins, a big round mouth, huge eyes, two small belly fins and a forked fish tail, and change the rest as described. Cute and funny. The baby has a solo. Nobody has given it one. A small round fish, white and gold, tiny downy wings on its fins, a choir gown with a big bow, much too long, a halo that has got caught on its ear, a candle in a paper cup. It is standing in the second row on a footstool, so that one can see it at all, and is singing from its folder, which it is holding upside down, with its eyes shut, its head laid far back, and with its mouth so wide open that one can count its one tooth. To the left and right of it the other angels, very well-behaved, very straight, and with cotton wool in their ears, and all of them are smiling, nobody has told them to. The one behind it is holding on to its halo for it. The wren at the front has lowered the baton and is only looking. The warm light of the little candle on its face is the brightest point. Eye-level three-quarter view, whole creature and both fins in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* It has finished. It opens its eyes. It is so quiet. Was it wrong? It looks at the wren. He looks at his notes, turns the sheet, looks for a long time. Then he takes a pencil and changes the notes.

**Grown**
> Redesign the young ray in image 1. Keep it a slim flying ray with two wide rippling wing fins, two cords with a round weight at the end hanging below it and a long thin tail, and change the rest as described. Clever and dangerous. There are the trumpets that brought down the walls. They had got the note from it. A slim ray of white light and gold rushes down between two towers of cloud, wings spread, feathers of gold on their edges, sharp, the choir gown is flying behind it like a flag. On the two cords swing two golden handbells, trailing burning circles. It has a hymn book open under one wing, pages are tearing off and are turning into white doves with very determined faces. Its mouth is open, and out of it comes the note, one sees it: a golden wave, broad, magnificent, and with one single crooked spike in it, and it is exactly there that the gate of the fortress is bursting, the brightest point. Behind it, in V formation, the entire heavenly choir, robes, trumpets, all of them with sunglasses and cotton wool in their ears. The wren is sitting on its head and is conducting with both wings. Three-quarter view from slightly above, dynamic pose, both whole wings and the tail in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* Ding. Dang. Dong. Silence. The enemy has got a good ear. That is his bad luck. He knows which note has to come now. He is looking forward to it. It is not that one.

**Apex**
> Redesign the great manta in image 1 as the key art of a final boss pet. Keep it readable as the same enormous flying manta with gigantic wing fins, two curved head fins beside its mouth, a row of tall upright pipes on its back, two hanging cords with round weights, a long tail and a ring of small things floating over its head, and change the rest as described. Huge and overwhelming. When the day is over, somebody sings it to an end, and if you listen carefully, there is always one there that is a bit off. That one means you. Above the evening, over the last golden edge of the clouds, lies a manta as large as the sky, white, soft, shining from inside like a lamp in a window, wings of feathers and light, on which thousands are standing, row above row, in white gowns, with small candles, a choir up to the stars. The pipes on its back are organ pipes of gold, tall as mountains, warm light in every mouth. The halo of a hundred bells does not hang quite straight. The two great bells swing on their cords, slowly. Its eyes are shut, its mouth is open, and in it stands the light, white-gold, round, the brightest point, and it is singing, with all its heart, with all its power, and quite wrong. And down there, in all of the houses, people who had been sad lift up their heads. They do not know what it is. They have to smile. Right in front, on a tiny stool, stands an old wren, in black, and he has not got a baton any more. Three-quarter view, tilted toward the camera, both whole wings, the back and the ring over its head in frame, one creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* Once a year it is ill, and the others sing alone. It is perfect, every note. The wren listens to it to the end. It is terrible, he thinks. He walks through the whole of heaven with a cup of tea with honey. Tomorrow? he asks. LAAA, comes from under the blanket. He has to sit down, he is so relieved. Then somebody down there says: that was wrong. All the angels turn round to the enemy.


## 10. Build notes
- **Order:** normal Apex, Grown, Baby, Egg first, then mutations. No image, no model: I need your picture of each one before I build it.
- **Rig:** the same `Master_Flyer` as 002, 010 and 011. The rig is made once. Here the wing bones really are wings, the Arm and Hand bones the tassels, the Leg and Foot bones the two back fins.
- **Wing weights:** they are the heart of this creature. Soft weights from SpineBone over Wing1 to Wing2, with at least eight rows of points along each wing, or the wave gets corners. The back edge follows with the Leg bones.
- **Wave:** Wing1 leads, Wing2 follows 5 frames later. If both move at the same time, it looks like a bird.
- **Tassels:** the cord is a thin tube along the Arm bone, the bell is on the Hand bone, weight 1. They swing 4 frames late.
- **Halo and pipes:** pipes are part of the body and follow SpineBone. The halo is a separate mesh turned by script; one ring with the bells on it, not twenty single ones.
- **Model:** 3D shape from your `_Clean` image, cleaned in Blender to the triangle limits in section 2, painted texture plus a glow map. The flat body needs few triangles, spend them on the wing edges. Mutation pieces count toward the limit.
- **The echo creature:** the faint blue second one in the normal pictures is an effect, a transparent copy, only at the Apex and never on phones. It is not a model of its own.
- **The three notes:** real sounds are needed for this: three rising notes and, for the fourth, the hit. They are not made yet. The three lights (left bell, right bell, chest) and the three rings show the same without sound, always at frames 1, 3 and 5.
- **Silence:** at frame 6 turn down only the music of the player who is in this fight, for a third of a second. Never the sound of the whole server.
- **Volume:** funny wrong notes, never painful. No high whistling sounds, nothing louder than the other powers, above all with Toxic and Prismatic.
- **Voices and songs:** do not use any real song, not even an old one, without checking the rights. Make short tunes of your own.
- **Black mutation:** Voidtouched needs a bright edge on the texture or a `Highlight`, or the shape is lost on a dark arena.
- **Swarms:** birds, doves and notes are at most 12 small flat pictures at the same time, half of that on phones.
- **Effect size:** Egg shows the core only, Baby one funny accident, Grown one floor or drawing effect, Apex everything.
- **Bright light:** keep full-screen white under a quarter of a second and never flash quickly several times in a row, above all with Prismatic; it can be dangerous for some players.
- **Timing:** about half a second of wind-up, brightest in the first quarter, quick fade. The largest flash belongs to evolution, gaining a mutation and the ultimate.
- **Not tested yet:** no image, model, sound or animation has been made from this file. The echo, the three notes and the silence are ideas that have to be built. Only the effects in section 11 are built.

## 11. Built VFX for every interaction
These effects exist: 101 for this creature, plus 40 for its 10 mutations. They are in `assets/vfx/creatures/CreatureVfx.rbxm`, and a picture of each is in [vfx/015_VFX.jpg](vfx/015_VFX.jpg) (mutations: [Mutations_VFX.jpg](../_SHARED/Mutations_VFX.jpg)).
17 are made for this creature alone; change them in `LineRecipes.luau`. Names with ^ are shared by Sound creatures and names with * by all creatures, in this creature's colours and shapes; change them in `Recipes.luau`. Shared foods and combos also play this creature's own twist on top. Then run `lune run BuildCreatureVfx`.
Not done yet: the game does not play them (a separate step), nobody has looked at them in Roblox Studio, and the pictures in `sprites/` need uploading, with their ids in `Sprites.luau`.

**Egg**

| Effect | What the player sees |
|---|---|
| EggAura | it hums: rings run off it |
| EggWobble | ding |
| EggTouch * | a soft ring and a few notes answer the hand |
| EggHatch | it rings three times and cracks on the third |

**Everyday**

| Effect | What the player sees |
|---|---|
| Idle | it hums to itself |
| Walk * | its own print glows and fades under each step, notes jump up |
| Run | a melody is left hanging in the air |
| Jump * | a ring stays where it left the ground |
| Land * | dust ring and a small bounce of notes |
| Happy | it chirps a whole chord |
| Bored * | it blows out a few notes and watches them |
| EatBite * | notes chip off at each bite |

**Growing**

| Effect | What the player sees |
|---|---|
| GainXp * | a few notes fly into its chest |
| LevelUp * | its sign opens on the floor, notes lift it in a pillar of light |
| EvolveBaby | its very first note |
| EvolveGrown | sound rings lift it higher and higher |
| EvolveApex | it sings, and the arena sings back in three colours |
| ApexAura | a halo of bells, music on the floor |
| LearnPower * | notes fly into its head and light up |
| GainMutation * | it goes dark, then bursts out in its new colours |
| EmpoweredGlow * | a bright outline of light and slow gold sparks that stay on |
| FavouriteFood * | hearts burst out with its notes |
| RefuseFood * | a grey puff; the food bounces off |

**Player and base**

| Effect | What the player sees |
|---|---|
| Petted * | hearts float up |
| Placed * | its sign lights up on the floor under it |
| PickedUp * | a short trail of notes from the floor |
| GiveMoney * | coins jump out of it |
| Stolen * | a red alarm ring and sweat drops |
| Saved * | a shield flashes, then hearts |
| Sold * | it turns into light and coins |
| Fused * | light is drawn in, a pause, then a huge flash |

**Swallowing a food**

| Effect | What the player sees |
|---|---|
| FoodBreadCrumb * | golden crumbs hop round its head; each bite is a note |
| FoodTaco * | a glowing taco shell snaps shut round it and rings; each bite is a note |
| FoodBanana * | it skids, a yellow streak under its feet; each bite is a note |
| FoodNoodles * | a noodle whirl winds round it; each bite is a note |
| FoodIceCream * | brain freeze: ice snaps shut on its head and pops off; each bite is a note |
| FoodHotSauce * | it turns red and fire shoots from its mouth; each bite is a note |
| FoodSushi * | two clean cuts cross in the air; each bite is a note |
| FoodPizza * | melted cheese drips and sets into a golden plate; each bite is a note |
| FoodEnergySoda * | fizz, lightning, and it shakes into a blur; each bite is a note |
| FoodDragonFruit * | it burps a curl of pink fire; each bite is a note |
| FoodLuckyTaco * | four-leaf clovers spin round it; each bite is a note |

**Finding a combo**

| Effect | What the player sees |
|---|---|
| ComboMix * | the foods circle its head and are crushed together; the beat drops |
| ComboStreetFeast * | a night market lights up, plates land in a ring; the beat drops |
| ComboSweetSlip * | a frozen banana slide carries it round; the beat drops |
| ComboSnackBox * | a box of light bursts open full of snacks; the beat drops |
| ComboSpicyTaco * | a burning taco races round it; the beat drops |
| ComboFireRoll * | it curls into a black and red wheel of fire; the beat drops |
| ComboPartyNight * | coloured spots, notes and confetti on the beat; the beat drops |
| ComboTropicalInferno * | a volcano with palms erupts under it; the beat drops |

**Own battle powers**

| Effect | What the player sees |
|---|---|
| PowerBasic | a fin slap, on the beat |
| PowerFirst ^ | Loud Note: rings of sound hit one after another |
| PowerSecond ^ | Big Blast: the speakers of the world go off at once |
| UltimateCharge | all noise goes quiet; it breathes in the silence |
| UltimateStrike | the high note: windows three islands away break |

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
| Enter | a drum roll of rings, ta-da |
| Windup * | light gathers in its chest: the cue to dodge |
| Charging * | rising rings and sparks while it charges |
| DashIn * | speed lines and a ring behind it |
| DashAway * | a puff and a line of notes where it was |
| DodgeStep * | a quick side streak |
| PerfectDodge * | time seems to stop: a bright ring and a clear flash |
| Counter * | it turns the blow round and throws it back as notes |
| Hurt * | a hit star and flying bits |
| StrongHit * | a big gold hit star, cracks in the floor, flying notes |
| WeakHit * | a small dull puff |
| Blocked * | a shield plate lights where it was hit |
| Clash * | two lights push against each other, sparks everywhere |
| SwapOut * | it turns into light and shoots up |
| SwapIn * | light falls down and it stands in it |
| KnockedOut | a sad slide down the scale |
| Win | encore! a whole orchestra of light |
| Lose * | a small grey rain cloud |

**Status effects**

| Effect | What the player sees |
|---|---|
| StatusBurn * | flames sit on its back, smoke above |
| StatusStun * | notes circle its head |
| StatusShield | a wall of standing sound |
| ShieldBreak * | the shield cracks and falls as notes |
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
