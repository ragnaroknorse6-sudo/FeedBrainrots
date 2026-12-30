# 028 Choirstag: complete creature file

Epic, Sound. A stag with a choir in its antlers. The choir sings everything that it does. Out loud. Also when it is hiding.
Egg: Hymn. Baby: Chimefawn. Grown: Harpbuck. Apex: Choirstag.
There is no reference picture of this one in the project folder; the looks here come from docs/DESIGN_BOOK.md. If you have a picture and it differs, the picture wins.

**Contents:** 1 Skeleton, 2 Stages, 3 Everyday animations, 4 Evolution, 5 Powers, 6 Food, combos and status effects, 7 How to make the images, 8 Normal look, 9 Its 10 mutations at all 4 stages, 10 Build notes, 11 Built VFX. The names of all its pictures, models and clips are in [RESOURCES.md](RESOURCES.md).

## 1. Skeleton
**Creature: `Master_Quadruped`, the same locked 18 bones as 001, 003, 005, 006, 013, 016, 021, 022 and 024. No new bones.** It has no wings, so the four wing bones carry the sound discs at its shoulders.

```
RootBone                 whole body: leaps, rears up, bows
└ HipBone                hind part
  ├ SpineBone            chest, sound core
  │ ├ HeadBone           long gentle face, bell ears, antlers with strings
  │ │ └ JawBone          mouth
  │ ├ LeftFrontLeg  └ LeftFrontFoot
  │ ├ RightFrontLeg └ RightFrontFoot
  │ ├ LeftWing1     └ LeftWing2         left sound disc: holder at the shoulder, disc
  │ └ RightWing1    └ RightWing2        right sound disc: holder at the shoulder, disc
  ├ TailBone                            short tail with a tiny bell
  ├ LeftBackLeg     └ LeftBackFoot
  └ RightBackLeg    └ RightBackFoot
```

| Stage | Bones it really uses |
|---|---|
| Baby | all except the wing bones; the bell ears follow HeadBone |
| Grown | all except the wing bones; it has antlers, but no discs yet |
| Apex | all 18; the wing bones swing out the two golden discs |

**The choir sings everything, its signature joke:** on the strings between its antlers sit eight tiny golden notes with faces and open mouths, and they sing whatever it is doing, in four parts, as in a musical. "HE IS LOOKING FOR HIS KEEEYS." It hides behind a tree: "HE IS BEHIND THE TREEE." It is in love: it holds its breath and shakes its head at them. They have already breathed in.
**The eighth one:** the smallest note always comes in a moment too late and is very proud of itself. "... treee." Baby has one single note (this one), Grown four, Apex eight.
**The choir breathes in, its signature cue:** before each attack all eight open their mouths and breathe in, HHHHH. Its chest swells, all the notes, leaves and dust that are floating nearby are pulled toward its antlers. That takes half a second. That is the player's cue to dodge: when everything drifts toward the stag, run the other way.
**You can see its sound:** every tone is a ring or a line of light. Players who play without sound understand it too.
**Egg: `Master_Egg`:** RootBone (floor) and ShellBone (shell). The strings are part of the shell; a script makes them tremble.
**Attachments:** GroundAttachment, ChestAttachment (sound core and aura), MouthAttachment, LeftHandAttachment and RightHandAttachment (front hooves). The egg has Ground and Chest only.
**Mutation parts never add bones.** Antlers, hats and ears follow HeadBone, collars SpineBone, discs the four wing bones, hooves and shoes the Foot bones, bells TailBone. The little singers are separate small meshes moved by script.

## 2. Stages
| Stage | Model | Levels | Height | Shape | Character | Triangles |
|---|---|---|---|---|---|---|
| 1 Egg, Hymn | Egg | before hatching | 3 | ivory egg, eight golden strings stretched over it from top to bottom | hums; out of tune, if somebody listens | under 1,500 |
| 2 Baby, Chimefawn | Stage1 | 1-4 | 2 | fawn on legs like matches, two golden bells for ears | cannot creep up on anybody: ting, tang | under 4,500 |
| 3 Grown, Harpbuck | Stage2 | 5-8 | 4 | slim buck, young antlers strung like a harp | plays for itself; blushes; the choir sings that it is blushing | under 4,500 |
| 4 Apex, Choirstag | Stage3 | 9-10 | 7 with antlers | mighty stag, antlers like a great lyre, two golden sound discs as large as cartwheels | solemn, grand, permanently embarrassed by its choir | up to about 10,000 |

Heights are in studs and are my suggestion.
**Normal colours:** choir gold #FFCB5C, ivory #FFF5DA, note pink #FF6FAE, chestnut #9A5B3A, velvet plum #5A2347.
**Epic rule kept:** as with 006, 007, 025, 026 and 027, one huge crest, here the lyre antlers with the two discs, and it gets the budget of glow and movement. The body is calm ivory and chestnut with a few golden lines. The wild effects belong to the mutations.

## 3. Everyday animations (30 frames per second)
It moves in time. Every step falls on a beat. If it stumbles, the choir sings the stumble as well.

| Clip | Frames | Bones that carry it | Baby | Grown | Apex | Effect |
|---|---|---|---|---|---|---|
| Idle | 60 loop | chest breathes, head tilts | flicks one ear, ting; is startled by it | strums with a hoof, looks round to see if anybody heard | "HE IS JUST STANDING THEEERE" | a quiet chord hangs round its antlers |
| Walk | 30 loop | legs in time | ting, tang, ting, tang, on tiptoe, that makes it worse | every step another string | strides; the choir hums a march | its own print glows and fades, notes jump up |
| Run | 20 loop | Hip and Spine stretch | bounces, legs in four directions | runs up a scale: do re mi fa | gallops; the choir only sings AAAH and holds on tight | each hoof is a harp string |
| Happy | 45 loop | Head swings to and fro | rings both ears | rears up, one big strum | bows; the choir bows as well; the eighth falls off | it rings both ears |
| Eat | 50 | Jaw 1-38, swallow 39-50 | the bells ring at every bite | tries to eat quietly | "HE IS HAVING SECOOONDS" | the food's own effect at frame 39 |
| Egg idle | 40 loop | ShellBone breathes | | | | golden strings tremble |
| Egg wobble | 24 | ShellBone | | | | pling |
| Egg hatch | 30, `TriggerVFX` at 18 | ShellBone | | | | each string is plucked in turn, on the last the shell parts |

**Battle clips (24 frames each):** in each of them the choir breathes in during frames 1 to 6, HHHHH, and everything loose drifts toward the antlers.

| Clip | Motion | Marker |
|---|---|---|
| Ability_Free | breath 1-6, taps the foe on the head with its antlers 7-10, gong; it says sorry, the choir does not 11-24 | `TriggerVFX` at 7 |
| Ability_Melee | breath 1-6, turns, kicks out with both hind hooves on the beat 7-12: TA DAA 13-24 | at 8 |
| Ability_Ranged | breath 1-6, head down, antlers forward 7-9, one tone shoots out 10-14; the eighth sends a very small one after it 15-24 | at 10 |
| Ability_AoE | breath 1-6, rears up 7, the discs swing out and clash 8, rings in all directions 9-16, silence, somebody coughs 17-24 | at 8 |

## 4. Evolution
| Change | Animation | Effect |
|---|---|---|
| Egg to Baby (60 frames) | somebody plucks from the inside: pling; pling; plong, that was wrong 1-20; the whole row again, correctly 21-29; swap at 30, on the last string the shell opens; a fawn; its left ear rings: ting 31-40; it looks to the left; tang; it looks to the right; it turns in circles until it falls over 41-60 | ting, tang: two small bells |
| Baby to Grown (75) | it has an itch on its forehead; two buds 1-15; it shuts its eyes, hums, the hum gets lower and lower 16-29; swap at 30; the antlers grow in time, one branch on each beat 31-50; strings of light shoot from one side to the other, zing, zing, zing 51-62; it strums carefully; four little notes sit down on it and clear their throats 63-75 | strings of light run between its antlers, it strums |
| Grown to Apex (90) | all of the four hold one tone; from far away others join in 1-20; HHHHH, everything breathes in, even the clouds come nearer 21-29; swap at 30; a chord like a cathedral, golden light in tall pillars 31-52; the antlers rise into a great lyre 53-66; two discs spin up at its shoulders and lock in with a clang 67-80; it is quiet, solemn; the eighth: "... aaah!" 81-90 | a chord like a cathedral, golden discs spin up at its shoulders |

A mutation keeps these moves and swaps in its own material, colours and gain effect.

## 5. Powers
| Power | Stats | Clip | What happens |
|---|---|---|---|
| Bonk (basic) | 30, no cooldown | Ability_Free | an antler tap: gong; the foe vibrates for a while |
| Loud Note (element 1) | 90, 7 s | Ability_Ranged | rings of sound hit one after another; the foe is pushed back a little by each: HE, IS, GO, ING (`Torrent_Beam`) |
| Big Blast (element 2, level 5) | 80 and stun, 15 s | Ability_AoE | the speakers of the world go off at once; the foe stands still with his hair combed back (`Pillar_Nova`) |
| Food and combo powers | from the food | Free, Melee, Ranged or AoE | use its colours #FFCB5C and #FF6FAE, or its mutation's |
| Ultimate move | clip only, no power uses it yet | Ability_Ultimate 36f | it raises its head; the choir breathes in, hats, leaves and the foe's cap drift toward it 1-12; quite quiet 13-15; the last chord of the world, in gold 16-28; the foe is standing there weeping: that was so beautiful 29-31; "... aaah", the eighth; he falls over 32-36 |

Strong against Mind and Wind. Weak to Shadow and Cosmic. Golden Hour helps it, a Rainbow Night hurts it.

## 6. Food, combos and status effects
It is Epic, so it eats the ten Common and Rare foods. **Legendary food is locked for it (your decision, 2026-12-29)**, and with it Genesis, Supernova, Eclipse, Nebula, Singularity and the combos Cosmic Diner, Starfall and Big Bang.

**What it does with each food. The effect fires on the swallow, frame 39 of Eat.** The built effect is the shared food effect with a little fanfare for a good meal; the last column also says what the choir sings.

| # | Food | Power | Eating animation | Swallow, body and choir |
|---|---|---|---|---|
| 1 | Bread Crumb | Crumb Toss | picks it up with the very tip of its lips | golden crumbs hop round its head in time; choir: THAT WAS AAALL? |
| 2 | Taco | Shell Up | CRUNCH; the choir jumps; it goes on chewing very softly | a glowing taco shell snaps shut round it and rings; choir, muffled: IT IS DARK IN HEEERE |
| 3 | Banana | Slip Kick | holds it like a telephone first | all four hooves slip in different directions; choir: a long slide downward |
| 4 | Noodles | Slurp | one noodle gets caught on the antlers; it is a string now | a noodle whirl winds round it; choir plays on it: BOINNNG |
| 5 | Ice Cream | Frost Jab | licks in three-four time | frost flowers on the strings; choir: BRRRRR, in four parts |
| 6 | Hot Sauce | Pepper Burst | one drop; it hits a tone that it did not know it had | fire shoots out, both bells ring like an alarm; choir: WAAATERRR |
| 7 | Sushi | Blade Roll | looks at it respectfully; one bite each for the singers | two clean cuts cross in the air, ching, ching; choir: the eighth is chewing still |
| 8 | Pizza | Cheese Wall | eight slices, eight singers, none left for it | cheese sets into a golden disc, it knocks on it; choir: BRAVOOO |
| 9 | Energy Soda | Sugar Rush | the choir gets some too, a mistake | everything at double speed, very high; choir: HEISRUNNINGHEISRUNNING |
| 10 | Dragon Fruit | Dragon Breath | puts it on one antler as decoration; eats it when nobody is looking | a pink bolt of fire; choir: WE SAAAW THAT |

Lucky Taco (from the pack, no power): for a whole day the choir sings only nice things about it. It walks past mirrors on purpose.

**Combo unlock (45 frames): the foods circle its head 1-14, the choir breathes in and pulls them in between the antlers at 15; they whirl round there, each has got its own tone, they do not fit together 16-27; they do fit together 28-33; the discs clash, the choir comes in, and the effect comes out 34-45.**

| Combo | Foods | What it does | Effect |
|---|---|---|---|
| Street Feast | Taco, Noodles | the choir calls out the menu, eight dishes at once | a night market lights up, plates land in a ring |
| Sweet Slip | Banana, Ice Cream | slides, sitting upright, with dignity | a frozen banana slide carries it round |
| Snack Box | Bread Crumb, Taco, Banana | opens it: ta daa; shuts it; opens it: ta daa | a box of light bursts open full of snacks |
| Spicy Taco | Taco, Hot Sauce | the choir sings a chase, it runs along | a burning taco races round it |
| Fire Roll | Hot Sauce, Sushi | beats the time with a hoof, one spark a beat | a black and red wheel of fire |
| Party Night | Pizza, Energy Soda | takes off the antler covers; now it is getting loud | coloured spots, notes and confetti on the beat |
| Tropical Inferno | Banana, Dragon Fruit | a flower on every branch, the choir sways its hips | a volcano with palms erupts under it |

**Status effects (animation of the body, then the effect):**

| Status | Body | Effect |
|---|---|---|
| Burn | "HE IS ON FIIIRE", helpful as always | flames on its back, smoke above |
| Stun | the choir sings two different songs | notes circle its head |
| Shield | holds one tone and does not let go of it; it is going blue | a dome of held notes |
| Heal | one string is tuned again, eeeeeee, pling, right | plus signs rise in a ring of light |
| Boost | the choir puts on sunglasses | arrows climb round it and its core burns |
| Cleanse | shakes itself; the choir gargles | a clean ring sweeps out and the flames go out |

## 7. How to make the images
Every prompt is complete: paste one, get one image. Save each picture in `images/` with the name in [RESOURCES.md](RESOURCES.md), for example `028_Stage3_Frozen.png`.
1. **Normal look first (section 8).** These prompts need no reference picture. Start with the Apex, choose the one you love, then attach it as image 1 for the Grown, Baby and Egg and add: "The same creature family as image 1."
2. Fix one thing per message, for example: "Make the discs at the shoulders twice as large. Keep everything else identical."
3. **Antlers like a lyre.** If they become a thicket, write: "Simplify the antlers into two large smooth curved arms like a lyre with three thick branches on each side and eight clear straight strings between them. Keep everything else identical." A thicket cannot be turned into a model.
4. **Do not let it become 006.** The Aurora Regent has a long mane of northern lights. If one grows here, write: "Short smooth coat, no mane, no aurora. Keep everything else identical."
5. **Then the mutations (section 9).** Attach your finished normal picture of the same stage as image 1. This keeps it the same creature in all ten.
6. When you love one, paste this in the same chat to get the picture I build from. Its name ends in `_Clean`:

> Show exactly this creature again as a model sheet for a 3D artist: seen in a clean three-quarter view from the front, standing still on four straight legs with space between them, head raised and looking ahead, mouth closed, antlers fully visible and symmetrical, both shoulder discs folded out flat to the sides. Keep every shape, ornament, colour and surface pattern identical. Show only the solid creature with empty space around it: no singers on the strings, no other animals, no detached pieces, notes, rings, particles, beams or floor effects. Even neutral studio light, plain mid-grey background.

(For an egg, replace the pose words with "upright on a plain floor".) Then ask once more: "Show only the antlers with their strings, seen from the front, plain mid-grey background." And once: "Show only the eight little singers side by side." They become separate meshes.

## 8. Normal look

**Egg: Hymn**
> Design a creature egg for a video game, the egg of a musical stag. A smooth, tall ivory egg with fine chestnut patterns, over which eight golden strings are stretched from top to bottom, thick, shining, held at the top by a small golden comb. One of the strings is trembling, golden light is running along it, the brightest point, and pink rings are spreading out from it through the air. It is standing on the music stand of an empty concert hall, thousands of red seats, one single lamp. In front of it lies a baton. A thin, white one with a cork handle, with a crack stuck together with tape. He belonged to a great conductor. He has made a hundred people play quietly with one twitch. He has never made a sound himself. He has just raised himself, out of habit. The egg has immediately gone quiet and has held its breath. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold and pink rim light, deep plum background.

*Animation and VFX:* He lowers himself. Pling, goes the egg. He goes stiff: that was for him. He gives it a sign, quite small. Pling, pling, plong. The third was wrong. He finds it was the best one of the evening.

**Baby: Chimefawn**
> Design a baby musical stag for a video game. Cute and funny. A tiny fawn, ivory and chestnut with golden dots on its back, enormous dark eyes, legs like matches, each pointing in another direction, and in the place of its ears it has got two polished golden bells. On its head sits a single round golden note with a tiny face and a gigantic open mouth. The fawn is playing hide and seek. It is standing behind a very thin young birch in a sunny wood, one sees it on both sides, it has got its eyes shut tight, it is holding both of its bells still with its front hooves, that is why it is just falling over. It has thought of everything. Only the note on its head is singing, as loud as it can, arms spread wide, in the direction of the seekers: a whole class of bunnies, badgers and one bear, who have all just turned round at the same time. Out of its mouth a golden ring of sound is coming, the brightest point. The white baton lies in the grass and has put himself in front of his face. Eye-level three-quarter view, whole creature from the ears to the hooves in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold and pink rim light, deep plum background.

*Animation and VFX:* HE IS BEHIND THE TREEE! Ting, tang, bump. Found, says the bear, kindly. The fawn looks up at the note. The note beams. It got every single tone right. One cannot be cross with it. It was so high.

**Grown: Harpbuck**
> Design a young musical stag for a video game. Clever and dangerous. A slim, chestnut-brown buck with an ivory chest and golden lines along its legs leaps over the roofs of an old town at night, and between its young golden antlers eight strings of light are stretched like on a harp, it is just tearing its head round and strikes all of them at once: out of there shoot arcs of sound, golden, pink at the edges, sharp as sickles, they are cutting chimneys, weathercocks, the tip of a tower, clean, in time. Wherever its hooves land, a roof tile sounds, a stave of light runs behind it like a road. On the strings four tiny golden singers are holding on tight, mouths wide open, their cheeks are fluttering in the wind. At the middle of the strings, there where all the tones cross, burns a knot of light, gold white, dazzling, the brightest point. The baton is flying in front of its nose and is beating a time that nobody can keep to. Low three-quarter view, dynamic pose, whole body, all of the antlers and all four hooves in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold and pink rim light, deep plum background.

*Animation and VFX:* HHHHH. The leaves are drifting past the enemy, all in the same direction. How strange, he says and holds on to his hat, there is no wind at all. HE IS GOING TO HIT YOU ON THE LEEEFT, sing the four. It sighs. It takes the right.

**Apex: Choirstag**
> Design a great musical stag for a video game, the key art of a final boss pet. Gigantic, mighty and overwhelming. In a valley as wide as a cathedral stands a stag, as tall as the towers, ivory, chestnut, golden lines run over its flanks like staves, its antlers rise up in two mighty curved arms, a lyre of gold, reaching into the clouds, and eight strings of light are stretched between them, as long as bridges. On these sit eight little round golden singers, in evening dress, mouths open. At its shoulders float two golden discs, as large as squares, engraved, turning, and rings of sound are coming out of them, one behind another, one sees how they bend the forests and polish the mountains. Its great head is raised, its eyes are closed, it is singing, one single tone, and in its throat, through the ivory, it is glowing gold white, dazzling, the brightest point. Pillars of light stand in the valley like organ pipes. In front of its hoof is a tiny music stand with a cracked white baton on it. Low camera looking up, three-quarter view, whole body, the entire antlers and both shoulder discs in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold and pink rim light, deep plum background.

*Animation and VFX:* The chord stops. It echoes for a whole minute. The whole valley is silent, nobody dares to breathe, that was the most beautiful thing. "... aaah," sings the eighth, happy, all alone. The seven others look at it. It looks at its feet. The great stag bends its head down. Then the baton raises himself, taps on the stand, very seriously, and shows everybody: that is how it goes. From the beginning. This time with an aaah at the end, all of them together. The eighth is a moment too late. It is perfect.

## 9. Mutations
The creature gets the mutation from its first serving of the food, or from a lucky roll. It keeps the mutation and the power, and the mutation grows with it. Each one has a shared set of moves, colours and a gain moment, and then its own look and its own animation at every stage.

| # | Mutation | Food | Power from that food | Idea |
|---|---|---|---|---|
| 1 | Overgrown | Bread Crumb | Crumb Toss | The tree house. No grown-ups. Password! It is up there in the antlers, and it is held together by eleven nails and a very large promise. |
| 2 | Gilded | Taco | Shell Up | The golden stag's head over the fireplace. It is not a trophy. It is standing in the next room and has only put its head through the wall. |
| 3 | Toxic | Banana | Slip Kick | The earworm. You know the song. You do not even like it. La la la, la-la la. There. Now you have got it. |
| 4 | Ancient | Noodles | Slurp | The anthem of a country that no longer exists. It is standing up. Hand on heart. Please remain standing. There are forty-one verses. |
| 5 | Frozen | Ice Cream | Frost Jab | It was so cold that winter that the words froze in the air. They are still hanging there. In spring everybody will hear what was said. |
| 6 | Mecha | Hot Sauce | Pepper Burst | The sat-nav. In two hundred metres, turn left. That was a lake. Please turn round when possible. |
| 7 | Voidtouched | Sushi | Blade Roll | The baby monitor. Somebody is singing to the baby. How sweet. You are both downstairs. |
| 8 | Cosmic | Pizza | Cheese Wall | The universe has got thin walls. The neighbours are knocking. It is after ten. |
| 9 | Prismatic | Energy Soda | Sugar Rush | The one-man band. Drum on its back, trumpet in front, cymbals between its knees. It has got the rhythm. The rhythm has got it. |
| 10 | Celestial | Dragon Fruit | Dragon Breath | It is getting dark, you are playing outside, and somebody calls your name from the window. Dinner! This is that voice. |

### 9.1 Overgrown (Bread Crumb)
**The tree house. No grown-ups. Password! It is up there in the antlers, and it is held together by eleven nails and a very large promise.**

**Colours:** oak brown #7A4A28, leaf green #46A93C, glow lime #CBFF3F, tin-can red #E8432E, sailcloth #F3E7C6.

**Everyday moves:** Idle: password? Walk: slowly; somebody is on the ladder. Run: hold on tight, it is a pirate ship now. Eat: biscuits; in the basket; pull it up.

**Moment it gains the mutation (30 frames):** It is rubbing its antlers on an oak (1-12); a branch stays there; bark runs over its legs, leaves; from branch to branch planks lay themselves, crooked, bang, bang, a nail, a thumb, ow; a roof out of a door, a window without a pane, a rope ladder rolls down (13-18); two tin cans on a string; the singers have got paper hats on; one of them has drawn a sign with five mistakes: NO GROWNUPS ALOWD; the great stag looks up; it is not allowed in; it is what it is standing on (19-30).

**Its powers:** Loud Note becomes a message through the tin can. The enemy puts it to his ear, he is curious. PASSWORD!! He does not know it. Crumb Toss and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a smooth tall egg with eight tight strings stretched over it from top to bottom, and change the rest as described. The shell is nailed together out of planks, brown, crooked, with knotholes, moss, a small round window with a curtain, and the eight strings are ropes, tight from top to bottom, on one of them hangs a tin can, lime-green light is shining out of the window, the brightest point. It is lying in the fork of a mighty oak, summer, late afternoon, leaves, below on the grass stands a ladder with one rung missing. In front of it on the branch lies a nail. He is bent, right in the middle, a proper corner. He was hit wrongly, by a very small hand with a very large hammer. All the others are in there, they hold something: a plank, a flag, a treasure map. He was pulled out again and put aside. FOR LATER, they said. He has kept himself ready. It has been raining on him for two summers, he has gone a bit red. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* Password? whispers it through the window. The nail thinks hard. He does not know one. Please, he says. The curtain moves. That is the right one. Hatch: the ropes go off like bowstrings, pling, pling, pling, the planks fold out, and the baby is standing on its own shell as if on a raft, with a colander on its head. It hangs its hat on him. He is a hook!

**Baby**
> Redesign the fawn in image 1. Keep it a small fawn on four thin wobbly legs with huge eyes, two bell-shaped ears and one tiny round singer with an open mouth sitting on its head, and change the rest as described. Cute and funny. The baby has built its own. Everybody fits in. It says. A tiny fawn, bark brown with mossy dots, two tin cans on strings for ears, a paper hat, on it sits the one singer with a wooden spyglass. On its back it is carrying a tree house, put together out of three planks, an umbrella and the bathroom door, and in it, in there and on top of it and hanging on the outside, sit: nine squirrels, a mole with a lantern, an owl who is squashed against the window, two hedgehogs, everybody is sitting very carefully, and the bear. The bear is only half in there. All four of the fawn's legs have gone apart like a folding table, its tummy is touching the grass, its knees are trembling, it is beaming, it is so proud that they have all come. The singer has just discovered something in the distance with the spyglass: there comes the elephant, with a cushion. The bent nail is holding the entire thing together at one corner, he has got his eyes shut. The lime light of the mole's lantern is the brightest point. Eye-level three-quarter view, whole creature from the ears to the hooves in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* SOMEBODY IS COMING TO VISIIIT! sings the note. Crack. It is quiet. They are all sitting on the grass, one on top of the other, the door is standing upright all alone. The elephant knocks on it. Password? they shout.

**Grown**
> Redesign the young buck in image 1. Keep it a slim buck on four long legs with young antlers strung like a harp and four tiny round singers with open mouths sitting on the strings, and change the rest as described. Clever and dangerous. They had said: be home when it gets dark. It has declared war on the dark. A slim buck of oak and rope races through a gigantic wood, from crown to crown, on its antlers a fortress is growing at full gallop, planks shoot out of its bark, nail themselves together, towers, drawbridges, slides, a crow's nest, a catapult made of a pair of braces, on all the battlements stand children with saucepans on their heads and pillows, the four singers are blowing on kazoos. The strings are rope bridges, it strikes them and out of them come flying: chestnuts, thousands, humming, lime green, mud pies, water balloons, the whole armoury. Oaks bow and join in, ladders walk along beside it by themselves. Behind them the evening is coming over the hills like a wall, navy, with a mother's voice, and it is running straight toward it. On the highest mast stands a torch that has been put together out of all the fireflies, lime white, dazzling, the brightest point: FIVE MORE MINUTES. The bent nail is the figurehead. Low three-quarter view, dynamic pose, whole body, all of the antlers and all four hooves in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* HHHHH, all the leaves fly up into the antlers. The enemy is standing at the ladder. He has got a tie on. Password, sings the choir. He straightens his tie, he thinks: that he had one of these once. That it was in the pear tree. Password, he says quietly, is bumblebee. It is so startled that it lets him up.

**Apex**
> Redesign the great stag in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic stag on four strong legs with antlers like a great lyre with eight strings, eight tiny round singers sitting on them and one large round disc floating at each shoulder, and change the rest as described. Huge and overwhelming. They all grew up. That was the only thing that was forbidden in there. A stag, as large as a wood, stands in an autumn meadow in the evening, bark, moss, its antlers are two mighty oaks grown together above, and in the crowns, from the bottom right to the top, hang all of the tree houses there have ever been, hundreds, crooked, one with a ship's wheel, one made of tins, one is just a plank. The rope ladders have been pulled up. The curtains are quite faded. At its shoulders stand two discs, tree stumps, sawn through, one can count the rings. The eight singers are sitting in front of the biggest of the houses, legs dangling, in paper hats that have gone yellow. A light is burning in one window, lime white, warm, the brightest point, somebody left it on by mistake, thirty years ago, or not by mistake. On the door hangs a sign with five mistakes. It is hanging on a nail, a bent one, rusty through and through. It is the only one of the eleven that has never come loose. Bent ones do not pull out. Low camera looking up, three-quarter view, whole body, the entire antlers and both shoulder discs in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong glow lime rim light, dark forest green background.

*Animation and VFX:* There is somebody down there, says the nail. A man with grey hair is standing in the grass. He has only come to have a look at the plot of land, he has got a folder. HE IS LOOKING UUUP, sings the choir, quite softly. The stag holds still. He walks once round its leg. He puts the folder down. He takes hold of the ladder: it is much too thin for him by now, he weighs a hundred kilos and has got a back. Password, whispers the nail. That was the rule. No grown-ups. The man thinks for a long time. Then he has got to grin, and he is missing a tooth, there at the side, exactly like then. He says it. It is such a silly word. The ladder rolls down, all of it. The sign has fallen off. No: the nail let go of it. It has held for thirty years, now it hangs up a hat. The enemy is standing at the bottom. He has forgotten the word. He is trying them all, in alphabetical order.


### 9.2 Gilded (Taco)
**The golden stag's head over the fireplace. It is not a trophy. It is standing in the next room and has only put its head through the wall.**

**Colours:** trophy gold #F9C546, mahogany #6B2A1C, wallpaper emerald #0F5E4A, candle cream #FFF1CC, ruby plush #B8203F.

**Everyday moves:** Idle: holds still; its nose itches. Walk: takes the wall along. Run: takes the house along. Eat: the olives off the tray, whenever somebody looks at the clock.

**Moment it gains the mutation (30 frames):** It hears a party; music, glasses; there is no door (1-12); it puts its ear to the wall; it leans on it a little; crack; now its head is on the other side; golden, polished, with a wooden plate round its neck, a gigantic golden frame; forty guests turn round (13-18); it freezes; it looks straight ahead, nobly; ah, says somebody, a fine one, seventeen hundred and something; HE IS NOT STUUUFFED, sings the choir; it treads on their toes, in the next room (19-30).

**Its powers:** Loud Note becomes a cough, very discreet. The enemy drops his glass. The golden head on the wall is looking at the ceiling. Shell Up and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a smooth tall egg with eight tight strings stretched over it from top to bottom, and change the rest as described. The shell is of beaten gold, over and over with acorns and oak leaves in relief, eight golden cords as thick as fingers from the top to the bottom, it is set on a polished shield of dark wood with a little brass plate, on which there is: PLEASE DO NOT TOUCH. Warm golden light is coming out between the cords, the brightest point. It is hanging on the wall in the hall of a castle, over a fireplace, emerald wallpaper, and to the left and right of it are others: a very large fish, a pair of crossed spoons, a portrait of an aunt. In front of it on the mantelpiece stands a golden bell, a small one, for the servants. She has not got a servant any more. She has been standing there since the last one left. Whoever comes in here lowers his voice. She has not been rung for sixty years. She would give anything for something to fall over. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet emerald background.

*Animation and VFX:* Psst, says the egg, are you real too? The bell has to hold on to the edge. She does not know, she says, she has not tried for a long time. Hatch: a golden twang, the shield falls down, the portrait of the aunt as well, and the fish, and there in the hole in the wallpaper is the baby with plaster on its nose and says: excuse me, is this the kitchen?

**Baby**
> Redesign the fawn in image 1. Keep it a small fawn on four thin wobbly legs with huge eyes, two bell-shaped ears and one tiny round singer with an open mouth sitting on its head, and change the rest as described. Cute and funny. The baby is a trophy as well now. It is practising. A tiny fawn of shining gold, two golden dinner bells for ears, a little wooden shield round its neck like a ruff. It has put its head through the dining room wall, there is plaster on its eyelashes, it is holding its breath, it has made a very noble face, cross-eyed. Beneath it, on a velvet sofa, two very elegant ladies are looking up through glasses on sticks. What they cannot see, and what we can see, because the wall is cut open from the side like a doll's house: in the room next door is the rest of it, standing on a chair on a table on a pile of books, its hind legs are dancing about, its little tail is wagging like mad, for a cat is just licking its foot. The one singer on its head has got both hands in front of his mouth, he is shaking, his cheeks are as round as apples. The bell is standing on the tray below and is holding her own clapper. Golden light is shining out through the singer's fingers, the brightest point. Eye-level three-quarter view, whole creature from the ears to the hooves in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet emerald background.

*Animation and VFX:* How lifelike! says one of the ladies. One could almost think. HE HAS GOT A TICKLISH FOOOOT! There is a crash next door, books, a chair, a table. The head has gone. There is a hole there. Hm, says the other lady, modern.

**Grown**
> Redesign the young buck in image 1. Keep it a slim buck on four long legs with young antlers strung like a harp and four tiny round singers with open mouths sitting on the strings, and change the rest as described. Clever and dangerous. The baron collects heads. He has just come home and has seen that his wall is empty. A slim buck of gold bursts through the façade of a castle, straight through eleven walls one after another, and it is wearing them all round its neck like a collar, wallpaper, picture rails, windows with the curtains still in them, and behind it come all the others whom it has set free: a golden bear, a boar, a swordfish, a moose, they too have only got their front half through and are dragging whole rooms behind them, a bathroom, a library, a stair, the furniture is flying round their ears. Chandeliers swing on its golden antlers, it is striking the strings, golden arcs of sound shoot down the corridors and stack the empty suits of armour into tidy piles. The four singers are riding on a candlestick. Its hooves throw sparks on the marble. In the big hall the fireplace has come along, it is blazing under its chest, gold white, dazzling, the brightest point. The little bell is ringing, ringing, ringing. Low three-quarter view, dynamic pose, whole body, all of the antlers and all four hooves in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet emerald background.

*Animation and VFX:* HHHHH: all of the napkins fly up. The baron is standing there with his jacket still on. He looks at the hole in the wall. He looks at the wooden plate that is still hanging there, empty. He would only have to put his head in. It looks at him, very politely, and waits.

**Apex**
> Redesign the great stag in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic stag on four strong legs with antlers like a great lyre with eight strings, eight tiny round singers sitting on them and one large round disc floating at each shoulder, and change the rest as described. Huge and overwhelming. They say it is the most precious piece in the collection. For a hundred years people have stood in front of it with their heads back and whispered. Nobody has ever said anything to it. A golden stag's head, as large as a gate, with antlers that fill the whole vault, hangs over a cold fireplace in an endless hall, eight golden cords, dust on them like snow, at its shoulders the wall has given way and one sees two golden discs, huge salvers with a coat of arms, and behind, in the dark, in the hall next door, its great body, standing, patient, one leg a little bent, it has gone to sleep. Emerald silk hangs in strips. The eight singers are gilded, they are sitting there with their hands folded in their laps, they promised. In front of it is a red cord on two posts. Everybody is asleep. Only in its left eye there is something, warm, golden, wet, it is getting larger, it is hanging on the golden lashes, the brightest point. Underneath, on the mantelpiece, stands a little bell with her clapper stuck. Low camera looking up, three-quarter view, whole body, the entire antlers and both shoulder discs in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm gold rim light, deep velvet emerald background.

*Animation and VFX:* Do not cry, whispers the bell, you are the most beautiful one here. Yes, it says, that is just it. Small shoes are coming across the parquet. A girl. She has lost her group. She ducks under the cord. She does not stand in front of it. She looks at it, then she looks at the wall, then she goes out through the door, into the hall next door, along the dusty flank, to the back, right to the very end, where nobody has ever been. There is a small golden tail there. Hello, she says, and scratches it just above. In the great hall on the wall the golden head opens its eyes wide. Its ears go up. HE LIIIKES THAT, sing all eight at once, they cannot help it, a hundred years, and the little bell is so startled that she rings. The enemy has had his portrait painted. He has put a hole in it, in case.


### 9.3 Toxic (Banana)
**The earworm. You know the song. You do not even like it. La la la, la-la la. There. Now you have got it.**

**Colours:** jingle lime #BFFF1F, bubblegum violet #A23BE6, sticky pink #FF4FA0, honey amber #E8B23A, static black #141019.

**Everyday moves:** Idle: la la la. Walk: la-la la. Run: la la la, la-la la. Eat: chews in the rhythm; you know which one.

**Moment it gains the mutation (30 frames):** It is humming something; it does not know where from (1-12); four bars; it stops; it goes on by itself; its coat turns lime green, sticky, its antlers curl into two ears, violet, a fat small worm in sunglasses sits on every string and nods in time (13-18); la la la; it holds its mouth shut; la-la la, go its hooves; a tap is dripping along; the fridge is humming the second voice; the neighbour sings it on the stairs; he looks at us and says: thank you very much (19-30).

**Its powers:** Loud Note becomes four bars. That is all. It does not even hurt. The enemy goes home. It is half past three at night. La la la. Slip Kick and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a smooth tall egg with eight tight strings stretched over it from top to bottom, and change the rest as described. The shell is lime green, shining as if with sugar icing, violet stripes, sticky, threads are hanging from it, and the eight strings are chewy, pink, they wobble in time, boing, boing, there is something glowing behind them, lime, in the rhythm, the brightest point, one cannot help but nod along. It is standing on the shelf of a supermarket between the tins, late in the evening, under a loudspeaker, a woman with a trolley is nodding, the fish on the ice are nodding. In front of it on the shelf stands a verse. The second one. That is a small thin thing out of letters, written with a pencil, a bit rubbed out. Nobody knows her. Everybody always knows only the chorus, and when it gets to her, they sing: da da dum, something with sun. She has got such a lovely line in there. About a lamp in a window. She has just cleared her throat. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* La la la, goes the egg. And then, says the verse quickly, comes the bit where. LA LA LA, goes the egg. She closes her mouth. It has noticed. It is not nasty, it only has not got a brake. Hatch: pop, like chewing gum, violet threads, the baby comes out, already dancing, and holds out one hoof to her: come on, it only gets good from here! She has never got further than here.

**Baby**
> Redesign the fawn in image 1. Keep it a small fawn on four thin wobbly legs with huge eyes, two bell-shaped ears and one tiny round singer with an open mouth sitting on its head, and change the rest as described. Cute and funny. The baby has only sung it once. Quite softly. In the queue at the bakery. A tiny fawn, lime green, glossy like a boiled sweet, two violet bells for ears, curled up like snails, a little worm with sunglasses on its head as the singer. It is standing in the middle of a town in the morning, and it has put one hoof in front of its mouth, very startled, for everybody has got it now: the baker is rolling out the dough to it, policemen are directing the traffic with their hips, a very long queue at the post office has turned into a conga, the pigeons are clicking their claws, a very serious professor is standing at the bus stop, his face is quite still, only his left foot is not. In the upstairs window a baby is singing, it cannot talk yet. Everything is sticky and lime. The second verse is running along behind the crowd and is holding herself up on a stick like a sign: AND NOW ME! The lime-green ring coming from the worm's mouth is the brightest point. Eye-level three-quarter view, whole creature from the ears to the hooves in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* Stop, says the baby, please, all of you stop! They do. It is quiet. One hears a tap. Drip drip drip, drip-drip drip. The professor bursts into tears. LA LA LA!

**Grown**
> Redesign the young buck in image 1. Keep it a slim buck on four long legs with young antlers strung like a harp and four tiny round singers with open mouths sitting on the strings, and change the rest as described. Clever and dangerous. They have banned it. In forty countries. The ministers were humming when they signed. A slim buck of glowing lime green bursts out of all the loudspeakers in a big city, at the same time, sticky, stretched, its hooves stamp the beat into the asphalt and the skyscrapers hop along, BOUNCE, BOUNCE, violet waves with teeth roll through the streets and swallow every other sound: car horns, Mozart, thunder, somebody's own thoughts, they are floating about in bubbles, confused. The strings of its antlers are pink chewing gum, it strikes them, and out of there whips the jingle, visible, a lime snake of notes, in at one ear, round once, out at the other, a whole army is lying on the ground with cushions over their heads, their boots are tapping. The four worms on top have got gold chains on. In its throat turns a disc, four bars, only four, faster and faster, lime white, dazzling, the brightest point. The second verse is swinging from its tail and is shouting her line into the wind. Low three-quarter view, dynamic pose, whole body, all of the antlers and all four hooves in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* HHHHH. It is going to start all over again. The enemy has wax in his ears, helmet, headband, on top of that he is singing something else, very loudly, a song about a sailor. He is safe. In the middle of the line about the sailor his voice stops. He looks at us. La, he says.

**Apex**
> Redesign the great stag in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic stag on four strong legs with antlers like a great lyre with eight strings, eight tiny round singers sitting on them and one large round disc floating at each shoulder, and change the rest as described. Huge and overwhelming. It was number one for a whole summer. Then everybody was sick of it. They did not know that it can hear that. A stag of lime and violet, as large as a stadium, stands in the rain on a huge square, all around it hang the posters in shreds, its coat is sticky like old sweets, leaves are caught in it, dust, chewing gum papers. Its antlers are two gigantic curled ears, listening. At its shoulders hang two records as discs, scratched, always at the same place: click, la la la, click. The worms on the strings have taken off their sunglasses. It has got only four bars, it has always had only those, it says them again and again, quietly, like somebody who has forgotten what he wanted to say. In its throat it is still turning, slowly, lime white, small, the brightest point. In front of it in a puddle stands a verse. Thin, in pencil, hardly to be read. She has always run after it. She knows how it goes on. Low camera looking up, three-quarter view, whole body, the entire antlers and both shoulder discs in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong violet rim light, dark violet black background.

*Animation and VFX:* May I now? asks the verse. La la la, it says. It is ashamed. It holds its breath. Click. It is silent. For the first time since that summer it is silent, and into the silence she sings, she has got a voice like a match: that in the window a lamp is burning. That somebody has left it on. So that you will find your way back. Oh, it says. So that is what I am about. In a kitchen, far away, stands an old man, he does not know his own name today, he has not talked for weeks. La la la, he says suddenly. His daughter turns round. She joins in. And then he goes on, all by himself, the second verse, every word, he looks at her: we danced to that. It can hear that too. All night it has been humming the second voice for them. The enemy has got it as well. He has asked for the words.


### 9.4 Ancient (Noodles)
**The anthem of a country that no longer exists. It is standing up. Hand on heart. Please remain standing. There are forty-one verses.**

**Colours:** banner umber #7E5A36, parchment #EFE2BF, faded crimson #9E3B34, trumpet aqua #49F0DB, medal bronze #B07C3C.

**Everyday moves:** Idle: stands to attention; for whom? Walk: in step; with a flag. Run: retreats in good order; still in step. Eat: only after the last verse; it is cold.

**Moment it gains the mutation (30 frames):** Somewhere a trumpet, very far away (1-12); it stands up straight; its coat turns to old cloth, embroidered, umber, crimson, fringes, medals grow on its chest, for bravery, for swimming; from its antlers flags unroll, with an animal on them that nobody knows (13-18); a border post stands beside it; there is only grass on both sides; it puts its hoof on its heart; it clears its throat; all rise, says the choir; a cow gets up (19-30).

**Its powers:** Loud Note becomes the refrain. The enemy has got to stand up. One has to. He is standing with his hat in his hand, for forty-one verses. Slurp and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a smooth tall egg with eight tight strings stretched over it from top to bottom, and change the rest as described. The shell is wound in old embroidered cloth, umber, crimson, golden fringe, a crest is embroidered on it: a hedgehog with a key. The eight strings are cords from uniforms, braided, and at the top sits a very small dented crown, out of a gap between the cords aqua light is falling, the brightest point, as if from far away, and one hears trumpets, as small as mosquitoes. It is lying on a stone table in a ruin on a hill, ivy, bees, a doorway without a wall, one can still see half of a throne, there is a bird's nest in it. In front of it is a stamp. A postage stamp, crimson, with a jagged edge, on her there is the same hedgehog. Value: three pennies. There never were any others. She is worth nothing: the country that she could take a letter to has gone. She has stayed ready. She has still got her glue. She has not licked it, not even secretly. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* State your business, hums the egg. I would like, says the stamp, to go home. There is a pause, trumpets. So would I, it says. Hatch: a fanfare, the cloth drops like at the unveiling of a statue, dust, and there stands the baby in a coat that is four hundred years too large, it salutes, it pokes itself in the eye.

**Baby**
> Redesign the fawn in image 1. Keep it a small fawn on four thin wobbly legs with huge eyes, two bell-shaped ears and one tiny round singer with an open mouth sitting on its head, and change the rest as described. Cute and funny. The baby is having a parade. It is everybody who takes part. A tiny fawn in a crimson uniform jacket, the sleeves are dragging behind, a paper crown, two trumpet-shaped bells for ears, eleven medals, bottle tops. It is marching across an endless meadow of grass, chin up, knees up, terribly serious, and is pulling a string behind it, on this are hanging: a saucepan as artillery, a flag made of a tea towel, a toy horse for the cavalry, a cushion as the crown jewels. The one singer on its head is blowing into a rolled-up leaf. On both sides, where the cheering people ought to be, it has set up stones, in two rows, each has got a small face painted on it and a little flag. And at the very end of the parade some cows have joined on, by now thirty of them, they are in step. The stamp is standing on the biggest of the stones as the queen and is waving, only with her wrist. The aqua light on its paper crown is the brightest point. Eye-level three-quarter view, whole creature from the ears to the hooves in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* Halt! it calls. The cows bump into each other. It turns round, it looks at all the stones, for a long time. Dear people, it says. Its voice breaks. The largest cow says moo. That was what it had wanted to say too.

**Grown**
> Redesign the young buck in image 1. Keep it a slim buck on four long legs with young antlers strung like a harp and four tiny round singers with open mouths sitting on the strings, and change the rest as described. Clever and dangerous. They wanted to put a motorway there. Through a country that does not exist. It has complained, by letter, with a stamp. A slim buck in tattered banners storms over a hill, and out of the grass behind it an entire kingdom rises up, see-through, aqua, made of sound: walls, towers, a cathedral, one hears it building itself, stone by stone in four parts, riders on giant hedgehogs, trumpeters, grandmothers with rolling pins, a king in his slippers, all of them are singing, verse nineteen, that is the one with the boiling soup, the ground is trembling from the boots. Its strings are braided cords, with every stroke a volley of trumpet blasts shoots out, aqua, straight as spears, diggers fold up, bulldozers stand up and take off their roofs, one does not stay seated during it. The flags on its antlers crack, the four singers have got moustaches. In front of its chest the crest is burning, the hedgehog with the key, aqua white, dazzling, the brightest point. The stamp is stuck on its forehead. Low three-quarter view, dynamic pose, whole body, all of the antlers and all four hooves in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* HHHHH, all of the flags lean toward it. On which side are you? asks the enemy, with a map. It shows him the place. There is nothing on there, he says, there it is only green. All the riders take a breath. Verse twenty, says somebody. It is about people with maps.

**Apex**
> Redesign the great stag in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic stag on four strong legs with antlers like a great lyre with eight strings, eight tiny round singers sitting on them and one large round disc floating at each shoulder, and change the rest as described. Huge and overwhelming. The country was so small that the anthem was longer than the border. Then came a treaty, then a road. Now it is the only one who still speaks the language. A stag, as old as the hills, stands in the last evening light over a flat land, its coat is one single gigantic flag, umber, crimson, worn so thin that one sees the stars through it, mended, mended again, thousands of names are embroidered in the hem. The antlers are flagpoles, bare, eight cords clatter in the wind. At its shoulders hang two discs, seals of wax as large as mill wheels, cracked. The singers have got white hair. They are holding the sheet music, there is only one sheet left, they do not need it. It is standing at the barrier, it has stood there for three hundred years, hoof on its heart, and nobody has come across. In front of it burns the lamp of the border post, aqua white, the brightest point, every evening it is lit. On the barrier sits a stamp, crimson, one of her corners is missing. Three pennies. Low camera looking up, three-quarter view, whole body, the entire antlers and both shoulder discs in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong aqua rim light, dusty dark brown background.

*Animation and VFX:* Today there is one verse less, says the stamp. It nods. It could not remember the word for snow. Then there is a light on the road. A bicycle, a young woman, a rucksack. She has got a puncture. She wipes her nose and hums something so as not to be cross. It pricks up its ears. That is not possible. It is wrong, much too quick, it is a nursery rhyme by now, her great-grandmother used to sing it to her when she was peeling potatoes, she thought that they were nonsense words. It joins in, very softly. She stands there. Then all eight. She does not know why she is getting up straight. And in the third line she sings: vellu. She has always believed that that was a made-up word. Vellu, it says. It has begun to snow. She lives in the border post now, she has got a letterbox. The first letter had an old stamp on it. It arrived. The enemy has got to show his passport again. He got a stamp in it, with a hedgehog.


### 9.5 Frozen (Ice Cream)
**It was so cold that winter that the words froze in the air. They are still hanging there. In spring everybody will hear what was said.**

**Colours:** word ice #A6E8FF, snowfield #FAFDFF, deep winter blue #1D4C94, woolly coral #F2705C, breath cyan #5DF1FF.

**Everyday moves:** Idle: opens its mouth; clink. Walk: ducks under a good morning. Run: into a sentence with a lot of commas. Eat: thaws out a compliment first.

**Moment it gains the mutation (30 frames):** It wants to say something (1-12); its breath comes out white; it does not go away; it gets firm; clack: there is an H lying on the floor; an E; it stares at it; its antlers get icicles, its coat rime, thick, white, its strings are ice; the choir breathes in and sings, and out of eight mouths ice cubes are falling (13-18); it picks up the letters; it wants to put them back in; they do not taste of anything; it sets them up in the snow, nicely, side by side: HELLO; it points at it (19-30).

**Its powers:** Loud Note becomes the word itself, in ice, one metre high. The enemy gets hit by an O. He is standing in it up to his hips. Frost Jab and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a smooth tall egg with eight tight strings stretched over it from top to bottom, and change the rest as described. The shell is of clear blue ice, snow on the top like a cap, eight strings of icicle from the top to the bottom, and in the ice are letters, frozen in, in all directions, white, small bubbles round them, one can nearly read it, cyan light is burning behind them, the brightest point. It is standing on a snowed-up village street, it is so cold that the smoke over the chimneys has stopped, and everywhere in the air, at the height of mouths, hang words of ice, from yesterday: MORNING, COLD ISN'T IT, a very long chat in front of the baker's. In front of it lies a cough sweet. A small, amber-coloured, sticky one, hexagonal, with honey. She is warm inside, she is that by profession. She has rolled out of somebody's coat pocket. She has seen that a word is stuck, right at the front, just behind the shell, a small one. It has been trying for days to say it. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Breathe through your nose, says the cough sweet. She lays herself against the ice. A small hole, honey yellow. Hatch: crack, clink, clink, clink, the entire alphabet rolls down the street, the baby is sitting there in a pile of consonants, opens its mouth, and out comes one single letter, as large as itself. It is an A. It is delighted. It gives it to her.

**Baby**
> Redesign the fawn in image 1. Keep it a small fawn on four thin wobbly legs with huge eyes, two bell-shaped ears and one tiny round singer with an open mouth sitting on its head, and change the rest as described. Cute and funny. The baby has found out what one can do with words. A tiny fawn, white with rime, a coral-red bobble hat with ear holes, two bells of ice as ears. It is snowed in on a hill with a sledge run, and the sledge is a word: WHEEEEEE, with eleven Es, it is sitting at the back on the last one, hooves in the air, and it is whizzing down, the one singer is standing at the front on the W and has got snow goggles on. All around on the slope others are building: two penguins in scarves are stacking up HOHOHO as a wall, a hare has got a snowman out of BRRRR, somebody has put up a roof out of a yawn. At the bottom in the way stands a very serious teacher, he has just called out: STOP THAT AT ONCE, and it is frozen in front of him in the air, in capitals, one after another, and exactly there the sledge is going to go through. The cough sweet has got a tiny seat belt on. The cyan light in the first E is the brightest point. Eye-level three-quarter view, whole creature from the ears to the hooves in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* Crash. There are letters everywhere. The teacher is sitting in the snow, he is wearing a P on his head. He looks at what is lying round him now, quite by chance, in a row: LET US ALL SLIDE. Hm, he says. That is not even spelled wrongly.

**Grown**
> Redesign the young buck in image 1. Keep it a slim buck on four long legs with young antlers strung like a harp and four tiny round singers with open mouths sitting on the strings, and change the rest as described. Clever and dangerous. The loudest quarrel in the world. Two kings on two mountains. All winter long. Everything they said has frozen, and it is coming down now. A slim buck of ice and rime gallops along a valley between two peaks, and above it in the air a battle is hanging, words as large as houses, black ice, spiky, YOU, NEVER, ALWAYS, ALWAYS YOU, they are starting to fall, one after another, whole sentences crash into the forest, splinter, exclamation marks drill into the ground like towers. It is striking its frozen strings, and arcs of cyan sound shoot up and cut them in the air, YOU becomes only an O, NEVER becomes EVER, it catches them on its antlers, throws them round, puts them together again in the leap, its hooves write in the snow, the four singers are sorting letters like mad. Behind it runs a village with saucepan lids on its heads. Over everything, out of its mouth, a new word is growing, still soft, still breath, cyan white, dazzling, the brightest point, one cannot read it yet. The cough sweet is on its tongue. Low three-quarter view, dynamic pose, whole body, all of the antlers and all four hooves in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* HHHHH, snow and commas fly toward its mouth. The enemy has got one too, he has been holding it ready since autumn, a really nasty one. He throws it. It falls down in front of his own feet, clunk. He has got to look at it all day long. In the evening he puts his scarf round it.

**Apex**
> Redesign the great stag in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic stag on four strong legs with antlers like a great lyre with eight strings, eight tiny round singers sitting on them and one large round disc floating at each shoulder, and change the rest as described. Huge and overwhelming. Every spring it is terrible. For then everything thaws. Every good night, every you will see. Every word that somebody did not hear. A stag, as large as the winter, stands over a white plain, ice, rime, its breath rises like clouds and stays where it is, its antlers are a frozen waterfall, branching, eight strings, thin as frost. At its shoulders hang two discs, frozen ponds, there are leaves in them. And in its coat, up to its chest, over its back, thousands and thousands of words are hanging, tiny, clear, it collected them, along the roads, in front of doors, at railway stations: SEE YOU TOMORROW. DRIVE CAREFULLY. It keeps them cold. As long as they are frozen, they have not been said for the last time. The sun is getting higher. It is dripping. At its heart, under the thickest of the ice, it is holding one, very small, it glows cyan, the brightest point: that one never reached anybody at all. On its nose lies a cough sweet, thin as a coin, there is only one lick left of her. Low camera looking up, three-quarter view, whole body, the entire antlers and both shoulder discs in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan rim light, midnight blue background.

*Animation and VFX:* You have got to let them out, says the cough sweet. Then they are gone, it says. Then they are there, she says. It has got a lump in its throat, it has had it for a hundred winters. She slips down there, all of her, warm, honey. That was the last of her. It breathes out. And it thaws: in the entire country it begins to talk, quite softly, out of the gutters, from the trees, everywhere voices, SEE YOU TOMORROW, people open their windows and stand there with their hands in front of their mouths. In a small house lives a woman, there was once a quarrel, he had slammed the door, and he had stopped outside in the snow, she had seen from the window that his mouth moved. She never knew what. It bends down to her window. It opens its mouth, and it is dripping, and it is his voice: sorry, it says, I forgot my hat. And I love you. In that order. She laughs until she cries. The hat is still hanging there. The enemy has got a puddle in front of his door. It said something. He has only heard the end of it: too.


### 9.6 Mecha (Hot Sauce)
**The sat-nav. In two hundred metres, turn left. That was a lake. Please turn round when possible.**

**Colours:** screen navy #101A2E, route cyan #22E8FF, recalculating red #FF3B45, road grey #7C8894, chrome #DDE5EC.

**Everyday moves:** Idle: searching for satellites. Walk: in fifty metres; walk on. Run: you have missed the turning; you have missed it again. Eat: you have reached your destination.

**Moment it gains the mutation (30 frames):** It wants to go to the pond; it knows the way; it has always known the way (1-12); beep; its eyes become screens, cyan, an arrow; plates slide over its flanks, its antlers become aerials with little red lamps, dishes swing out at its shoulders and turn (13-18); calculating route; the pond is directly in front of it; go straight on for four hundred kilometres, says the choir; it looks at the pond; it looks at the arrow; it sighs; it goes straight on for four hundred kilometres (19-30).

**Its powers:** Loud Note becomes a cyan arrow on the floor, very clear: this way. The enemy follows it. He is standing in a car wash, two countries further on. Pepper Burst and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a smooth tall egg with eight tight strings stretched over it from top to bottom, and change the rest as described. The shell is of polished steel, eight cyan cables from the top to the bottom like lanes on a motorway, small red lights along them, and on the front glows a round screen, on it an arrow is turning, turning, cyan, the brightest point, SEARCHING. It is stuck with a suction cup to the windscreen of an old car, the car is standing at night in the middle of a field, up to its axles in cabbages, headlights on, an owl is looking in at the window, a couple are sitting in the front, both with their arms folded. In front of it, in the glove compartment, lies a map. A paper one. She has been folded wrongly, once, in 1994, and never came right again since, she looks like an accordion with a coffee stain. She knows every path here. She has a corner missing exactly where they are now. She has never told anybody what to do. She only ever showed them where they were. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* In fifty metres, says the egg, it does not finish the sentence. It is trembling. You do not know where we are, says the map quietly. The arrow stops. No, it says. Nobody has ever noticed. Hatch: beep, beep, the cables fly off, a red light, recalculating, and the baby is sitting on the dashboard and says very firmly: you have reached your destination. Everybody looks out. There are cabbages.

**Baby**
> Redesign the fawn in image 1. Keep it a small fawn on four thin wobbly legs with huge eyes, two bell-shaped ears and one tiny round singer with an open mouth sitting on its head, and change the rest as described. Cute and funny. The baby knows the way. It has just got it round the wrong way. A tiny robot fawn of white steel, two small satellite dishes for ears, a cyan arrow on its forehead, the singer on its head is a red warning lamp with a mouth. It is walking along at the front with great self-confidence, one hoof stretched out: THIS WAY, and behind it, in one single endless line, are following: forty-two cars, a tour coach with pensioners, the fire brigade, a marathon, number one is looking very worried, two whales, a wedding, a pizza delivery boy, everybody has got the same patient face. They are walking up a flight of steps, through the living room of a family who are just having supper, over the table, one lifts one's foot politely, and out through the window again. The soup is trembling. Grandpa is saluting. The paper map has been tied round its neck like a cape, she is pointing desperately in the other direction with all of her corners. The cyan light of the arrow is the brightest point. Eye-level three-quarter view, whole creature from the ears to the hooves in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* Beep. It stops. All of them stop. It has turned the arrow round, it was upside down. Oh, it says. It looks at the whale. Please, it says in a very small voice, turn round when possible.

**Grown**
> Redesign the young buck in image 1. Keep it a slim buck on four long legs with young antlers strung like a harp and four tiny round singers with open mouths sitting on the strings, and change the rest as described. Clever and dangerous. It has said it eleven times. When possible. Now it is possible. A slim robot buck of chrome and navy glass rips up a motorway, and it takes it along: the asphalt rolls up behind it like a carpet, it throws it out in front again in a different direction, over a river, up the side of a skyscraper, through a loop, straight across the moon, cars hold on to it with squealing tyres, road signs whirl round it like leaves, LEFT, LEFT, LEFT, cyan arrows shoot from its antlers, as long as trains, drill into mountains, and there, where they hit, is a tunnel now. Its dishes turn, howling, a hundred satellites come down out of their orbits and sit on its strings next to the four red singers. Rivers flow uphill, it told them to. The equator has been moved a little to the left. In the middle of its forehead burns the arrow, cyan white, dazzling, the brightest point, and under it, red, there is: RECALCULATING THE WORLD. The map is flapping behind its ears, she would only like to say something. Low three-quarter view, dynamic pose, whole body, all of the antlers and all four hooves in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* HHHHH, all the road signs turn round and point to it. The enemy knows the area. He comes from here, he says, he does not need anything like that. He goes to the right. That was in 2019. His wife has heard that he is well. He is asking nobody.

**Apex**
> Redesign the great stag in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic stag on four strong legs with antlers like a great lyre with eight strings, eight tiny round singers sitting on them and one large round disc floating at each shoulder, and change the rest as described. Huge and overwhelming. Everybody did what it said. Nobody looked out of the window any more. And it only ever wanted to be right. A robot stag, as large as a continent, stands in the night, navy glass, chrome, over its flanks run all of the roads in the world as thin cyan threads, on each of them a small dot is moving, millions, somebody on the way home. Its antlers are masts, red lamps blinking slowly at the tips. At its shoulders turn two gigantic dishes, they are listening upward, but it is quiet up there, the satellites are old, they are falling, one after another, as little shooting stars. SEARCHING. Threads go out. Arrows turn round and round. In four million cars it says at the same time: I do not know. It has never said that before. In the middle of its forehead only one single dot is still shining, cyan white, trembling, the brightest point, that is one car, one, quite small, in the mountains, in the snow, a father, a child at the back, she has got a temperature. In its hoof lies a map, creased, the coffee stain, a hole at the fold. Low camera looking up, three-quarter view, whole body, the entire antlers and both shoulder discs in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong cyan with small red accents rim light, dark steel blue background.

*Animation and VFX:* I have got no signal, it says. It is shaking so much that all the lamps are clinking. The map has never told anybody what to do. She unfolds herself. For the first time in thirty years, all of her: crack, crack, she tears at two of her folds, she does not care. Here, she says. Ask him what he sees. What do you see? it asks. In the car it is quiet. A tree, says the father, split in two, like a fork. A stream. There, says the map, with her very last corner. A small chapel with a red door. Then it must smell of sheep. It does, says the child. She laughs. It takes no arrow. It goes along beside them, curve by curve, what do you see now? An hour. Then lights, a sign with a cross, somebody is running toward them with a blanket. It knows what it has to say now. It has said it a million times, it has never meant it: you have, it says, reached your destination. The map hangs behind glass now, unfolded. The enemy has rung up. He is standing next to a chapel.


### 9.7 Voidtouched (Sushi)
**The baby monitor. Somebody is singing to the baby. How sweet. You are both downstairs.**

**Colours:** nursery black #0B0910, dusk violet #4A2C70, monitor magenta #FF3096, crib ivory #E2D8E0, plush grey #787086.

**Everyday moves:** Idle: crackles. Walk: up the stairs; the third one creaks; it knows that. Run: it is already up there. Eat: tests the bottle on its wrist; too hot; blows.

**Moment it gains the mutation (30 frames):** It is evening; on the shelf stands a small white box with a lamp (1-12); crackle; somebody is breathing, a small one, regularly; then somebody larger; its coat turns black, soft, violet, threadbare like an old cuddly toy, its antlers a mobile with moons, turning slowly (13-18); it is humming; one does not know the song, one has only forgotten it; the lamp jumps from green to magenta; hush now, says it out of the box; shhh; it is turning up the volume: it means us (19-30).

**Its powers:** Loud Note becomes a lullaby, very quiet, out of a very small loudspeaker. The enemy yawns. He has heard this voice before. He was four. Blade Roll and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a smooth tall egg with eight tight strings stretched over it from top to bottom, and change the rest as described. The shell is black and soft, like velvet that has been cuddled bald, violet moons embroidered on it, and the eight strings are bars, upright, ivory, worn, like on a cot, and in there, behind them, something is lying curled up, one sees only that it is breathing, and next to it a small round lamp is glowing hot magenta, the brightest point, brighter whenever there is a noise. It is standing in the corner of a nursery at three o'clock at night, a mobile, a rocking chair, that is just stopping, a bear, a curtain. In front of it on the carpet lies a dummy. A small, ivory-coloured one with a ring, chewed. He had fallen down. That is the worst thing that can happen at night. He knows what is going to come now: first it goes quiet, then the lower lip, then everybody wakes up. He tries to roll himself back. He is not getting any nearer to the bed. Something picks him up. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* It has got very long fingers, says the dummy later, it wiped me first. The bars go apart. Hatch: crackle, crackle; the lamp is magenta; there is one more little breath in the room than before; on the carpet stands the baby, black, on four legs that are too thin, and has got one hoof in front of its mouth: shhh.

**Baby**
> Redesign the fawn in image 1. Keep it a small fawn on four thin wobbly legs with huge eyes, two bell-shaped ears and one tiny round singer with an open mouth sitting on its head, and change the rest as described. Cute and funny. The baby is babysitting. A tiny black fawn, plush, bald at the elbows, one ear has been sewn on again, two violet bells that do not ring, they are wrapped in cotton wool, big magenta eyes, the singer on its head has got a sleeping cap on and a finger to his lips. It is standing on a pile of picture books next to a cot, and in the bed is lying a very small child, wide awake, rosy, squealing with pleasure, it is stretching out both its arms. For the fawn is performing something with shadows on the wall, one lamp, one hoof: a rabbit. A bird. A crocodile. The whole wall is full of them, violet, large, they have got off the wallpaper and are sitting round the bed on the carpet like at the theatre, politely, all with their hands in their laps, there are quite a lot of them, one has brought a cushion. Behind it the door is standing open by a crack, light from the corridor, a grandmother in a dressing gown is standing there with a bottle. She is not frightened. She is nodding to it. It was here when she was small. The magenta lamp on the shelf is the brightest point. Eye-level three-quarter view, whole creature from the ears to the hooves in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Is she asleep? whispers the grandmother. Almost, whispers it, she wants the crocodile again. The crocodile does not mind. In the morning the parents say: she slept straight through! The dummy is lying on the pillow. He has got a tiny scarf on.

**Grown**
> Redesign the young buck in image 1. Keep it a slim buck on four long legs with young antlers strung like a harp and four tiny round singers with open mouths sitting on the strings, and change the rest as described. Clever and dangerous. There was something else in the house. Something that did not come to sing. A slim black buck with threadbare velvet and violet edges stands on a dark staircase, very large, it does not fit in here, its antlers are a mobile with sickle moons, spinning, humming, so fast that they are cutting through the night like blades, and it is standing between a door with a paper star on it, and a thing. The thing is coming up the stairs, it is made of all the noises that a house makes, creaking, knocking, dripping, a thousand small teeth of darkness, and it has got as far as the third step. The strings between its antlers are bars, it strikes them, and out of all of the loudspeakers, radios, telephones and dolls in the house it is singing at once, deep, wrong, black waves roll down the stairs, they tear the wallpaper off, magenta flashes on every one of them. The four singers have got their eyes shut and are humming along. Its mouth is open very wide, much wider than a stag's, hot magenta in there, dazzling, the brightest point. And one hoof, at the back, is rocking a cradle. Low three-quarter view, dynamic pose, whole body, all of the antlers and all four hooves in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* HHHHH, the curtains are drawn toward it, the dust, the light. The thing on the stairs has become quite small. It did not know, it says. It is looking for its room. It breathes out. It looks at it for a long time. Come here, then, it says. Have you brushed your teeth?

**Apex**
> Redesign the great stag in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic stag on four strong legs with antlers like a great lyre with eight strings, eight tiny round singers sitting on them and one large round disc floating at each shoulder, and change the rest as described. Huge and overwhelming. They all heard it once. They forgot it. One does forget that, it is meant to be like that. A stag, as large as the night in a house, stands in a nursery that has no walls any longer, black, soft, worn through at the chest there where all the heads lay, violet, its antlers are a mobile as wide as the sky, moons, sheep, an aeroplane, a button, slowly, slowly turning. At its shoulders float two discs, music boxes, they are wound up. Under it stand beds, thousands, in rows into the dark, in every one there is somebody, and they are no longer children: one snores, one has got a beard, one is a general. It goes from one to another every night, it bends down, it straightens the blanket. They do not know that. They only sometimes say in the morning: I dreamed of something. On the shelf stands a small white box, cracked, held together by tape, the lamp is glowing, magenta, the brightest point. It is listening. Beside it lies a dummy with a ring. It has not been needed since a certain night. It has kept him. Low camera looking up, three-quarter view, whole body, the entire antlers and both shoulder discs in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong hot magenta rim light, near-black violet background.

*Animation and VFX:* Number four is awake, says the dummy. It knows. She is eighty-one. She is lying there with her eyes open, she has been doing that since he is no longer lying next to her. She has put the old box on her bedside table, she does not know why, it was in a crate. Crackle, it goes. She turns her head. One hears somebody breathing. She is not afraid. Is somebody there? she asks. It has never been allowed to answer. It thinks of all the rules. Yes, it says. It is quiet, for a long time. You have got a bit hoarse, she says. That is from singing, it says. She moves over a bit, out of habit. Then sing, she says. It takes the one from then, with the crocodile. In the second verse she joins in, she has still got all the words. In the third she is asleep, she is snoring a little. The lamp goes green. The dummy has got something in his eye. The enemy has moved into a flat without a corridor. He has asked if it would come all the same.


### 9.8 Cosmic (Pizza)
**The universe has got thin walls. The neighbours are knocking. It is after ten.**

**Colours:** party navy #141653, lamp white #FFFFFF, comet cyan #5FE6FF, wallpaper mauve #B48AE8, slipper orange #FF9A4A.

**Everyday moves:** Idle: in felt slippers. Walk: on tiptoe; a planet squeaks. Run: does not; they are asleep underneath. Eat: crisps; one; very, very slowly.

**Moment it gains the mutation (30 frames):** It is singing, it is a lovely evening (1-12); THUMP, THUMP, THUMP; it comes from below; it looks down; there is only the universe; THUMP; dust falls from the galaxies; its coat gets navy, stars switch on in it like windows in a block of flats, one light goes on after another, it was rather loud (13-18); a voice, muffled: PEOPLE ARE TRYING TO SLEEP HERE; it puts slippers on, four of them; it bends down to the floor: sorry! THUMP; do not shout like that (19-30).

**Its powers:** Loud Note becomes a THUMP from the other side. The wall bulges. The enemy gets the complaint, in writing, for noise. He had not even said anything. Cheese Wall and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a smooth tall egg with eight tight strings stretched over it from top to bottom, and change the rest as described. The shell is deep navy, full of tiny lit windows, small lamps, curtains, somebody is standing at one of them in a dressing gown, eight strings are pipes, cyan, one hears water running in them, and out of the largest of the windows at the front falls white light with a cyan edge, the brightest point, music, laughing. It is standing on the floor of the universe, that is an old parquet, dark, with planets that somebody has left lying about, and one can see now that there is a wall there, mauve wallpaper with little stars, a crack in the plaster. In front of it lies a felt pad. A small round brown one, sticky on one side, with fluff. One sticks something like that under chairs. She has been holding a leg of the universe for a very long time, so that it does not scrape. She slipped off. Since then, whenever anyone moves a galaxy: EEEEEK. She has got no bad conscience. She has got a very bad one. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Could you turn it down a bit? says the felt pad, it is because of the ones below. It goes quiet at once in the egg. One window after another goes out. One can still hear somebody giggling. Hatch: very, very slowly, on tiptoe, the shell opens like a front door in the night, psst, the baby puts out one hoof, and treads on a planet. SQUEAK.

**Baby**
> Redesign the fawn in image 1. Keep it a small fawn on four thin wobbly legs with huge eyes, two bell-shaped ears and one tiny round singer with an open mouth sitting on its head, and change the rest as described. Cute and funny. The baby is having its birthday party. As quietly as it can. A tiny fawn in navy with small twinkling windows in its coat, four orange felt slippers that are much too large, two bells tied up in socks as ears. It is dancing, in slow motion, tongue between its teeth, one leg up, and round it dance all the guests, just as quietly: Saturn has taken his ring off and is holding it under his arm so that it does not clatter, two suns have put themselves under a lampshade, a comet has got a sock over his tail, a black hole is eating crisps, one hears nothing at all, he is ideal. The one singer has got a cushion in front of his mouth. Everybody is watching the balloon. It is a large one, white, cyan at the edge, bursting full, glowing, the brightest point, and it is sinking, very slowly, toward the point of a star. The felt pad has thrown herself forward, she is flying, arms stretched out, she is a bit too short. Eye-level three-quarter view, whole creature from the ears to the hooves in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* PANG. It is terribly quiet. All of them look at the floor. Nothing. They breathe out. Then, from below, quite faintly, a muffled voice: happy birthday. And after a while: is there any cake left?

**Grown**
> Redesign the young buck in image 1. Keep it a slim buck on four long legs with young antlers strung like a harp and four tiny round singers with open mouths sitting on the strings, and change the rest as described. Clever and dangerous. From above comes music now as well. And from the side a drill. That is enough. A slim buck in navy, a hundred windows in its coat brightly lit, slippers flying off, charges through the walls between the universes, CRASH, mauve wallpaper hangs in shreds, plaster made of stars, behind it there is another one, there everything is green and somebody is just having his soup, sorry, CRASH, the next, there time is running backward, everybody has just said goodbye and is coming in, CRASH, one in which there are only spoons, and they are all awake, all of them are leaning out in their nightshirts and are shouting, broomsticks as long as comets' tails thump from below through the parquet, THUMP, THUMP, galaxies hop into the air. Its strings are heating pipes, it is beating on them with a planet, cyan rings, clang, clang, clang, the four singers are hammering with saucepans. Its mouth is open to the great, the one, the last shout, white, cyan, dazzling, the brightest point: QUIIIET! The felt pad is holding her ears shut. Low three-quarter view, dynamic pose, whole body, all of the antlers and all four hooves in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* HHHHH, curtains from eleven universes are blowing toward it. The enemy lives directly above it. He has got a new pair of clogs. He is wearing them. He is practising the tap dance. It looks up. He stops. One foot is still in the air. One waits for the second one, says it very quietly. All night. Please. Put it down.

**Apex**
> Redesign the great stag in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic stag on four strong legs with antlers like a great lyre with eight strings, eight tiny round singers sitting on them and one large round disc floating at each shoulder, and change the rest as described. Huge and overwhelming. It has got quiet over the years. It moves nothing now. It has stuck felt under everything. A stag in navy, as large as the universe, stands in the dark in its slippers, windows in its flanks, almost all of them dark, those who live there have moved out or are asleep. Its antlers touch the ceiling. Eight strings hang there, it has put a cloth over them. At its shoulders are two discs, tables with their legs up, with felt on every leg. The singers are sitting round a candle and are playing cards, without a sound. It used to be cross about that: THUMP, THUMP. That has not come for a long time. It has caught itself dropping something, a moon, by accident, once, and standing there and listening. Nothing. In the wall with the mauve wallpaper is a crack, and through it falls one ray of light, white, cyan at the edge, quite thin, the brightest point: somebody is still awake over there. By its hoof lies a felt pad. She does not stick any longer. She has got quite flat from being quiet. Low camera looking up, three-quarter view, whole body, the entire antlers and both shoulder discs in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong star white and cyan rim light, black navy background.

*Animation and VFX:* Do you think that they are well? it asks. One would hear if they were not, says the felt pad. One hears nothing, it says. Exactly, she says. They look at each other. It has never done that. It goes up to the wall. It lifts its hoof, it takes the slipper off. Knock, it goes. Knock knock. For a long time there is nothing. Then, very weak, from quite far down: knock. It lays its great head on the parquet. I am sorry about the music, it says. There is a cough. It was, says an old voice, the only thing that I had. In the evening. I knocked in time, did you never hear? It thinks back. Thump, thump, thump. It had always been on the beat. It has pulled the cloth off the strings. All eight have jumped up. It is after ten, it is after everything, and one by one the windows are going on again. The felt pad has let go. The table leg goes EEEEEK. That is the second violin. The enemy knocks: could it be a little louder.


### 9.9 Prismatic (Energy Soda)
**The one-man band. Drum on its back, trumpet in front, cymbals between its knees. It has got the rhythm. The rhythm has got it.**

**Colours:** red #FF2D3F, orange #FF911A, yellow #FFE620, green #1BD96B, blue #1F8DFF, violet #A43EFF, white #FFFFFF.

**Everyday moves:** Idle: does not work; something always clinks. Walk: boom, tish, toot. Run: boomtishtootboomtishtoot. Eat: with a spoon; that is an instrument too.

**Moment it gains the mutation (30 frames):** It is only wearing one drum, a red one (1-12); there is still room there; an orange trumpet; a yellow accordion for its tummy; green cymbals on its knees, a blue tuba round its hips, violet bagpipes under its arm; it is buckled up, tied on, held by braces, it scratches its ear: BOOM TISH; it is frightened: TOOT; it jumps: everything (13-18); it stands quite still; a last little bell rolls down its back; ting; a hat falls down in front of it; there is already a coin in it (19-30).

**Its powers:** Loud Note becomes the whole concert in one second. The enemy gets a tambourine. He is in the band. He starts tomorrow, at eight. Sugar Rush and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a smooth tall egg with eight tight strings stretched over it from top to bottom, and change the rest as described. The shell is a drum as large as a barrel, taut skin, with zigzag bands all round it, red, orange, yellow, green, blue, violet, pure and shining, the eight strings are real ones, tuned, with pegs, a small trumpet is sticking out at the top, a rubber horn at the side, and out of the trumpet white light is coming with every colour at its edge, the brightest point. It is standing on a street corner in the sun, on a suitcase, in front of it a hat with three coins and a button. Next to it stands a triangle. Not a shape, an instrument: a thin silver one, with a gap in one corner, she is holding her little stick tightly. She has been in every orchestra. She sat there for two hours with her hands in her lap and counted: three hundred and eleven bars' rest. Then: ting. Then everybody clapped, for the violins. She is not complaining. She has got a very good ting. She has only never known what one does in the meantime. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* Can you do anything? asks the egg, it has got one place still free. I can wait, says the triangle. TOOT, it says, that is exactly what none of us can do. Hatch: boom, tish, the skin bursts, the baby falls out with a cymbal on its head, everything rattles for a very long time, on, on, on, then it is quiet for a moment. Ting.

**Baby**
> Redesign the fawn in image 1. Keep it a small fawn on four thin wobbly legs with huge eyes, two bell-shaped ears and one tiny round singer with an open mouth sitting on its head, and change the rest as described. Cute and funny. The baby has got everything on at once. It cannot get through the door. A tiny fawn in the middle of a mountain of instruments, one sees only its nose and four thin legs still: a red drum on its back, an orange trumpet, a yellow accordion, that has just got its ear, green cymbals on its knees, a blue tuba as a hat, violet bagpipes that are looking round by themselves. It has a performance: in the library. It is standing there in the reading room under a sign QUIET PLEASE, a hundred people have raised their heads from their books, the librarian has got her finger at her lips, she is growing very tall, and it is holding its breath, eyes wide open, on one leg, it is not moving, sweat is on its forehead, it has nearly managed it. Only a fly is just about to sit down on its nose. The singer on top has got both of his hands clasped. The triangle is sitting on the desk and is holding out one finger to the fly: come here instead. The white light in the mouth of the trumpet, every pure colour round it, is the brightest point. Eye-level three-quarter view, whole creature from the ears to the hooves in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* It sneezes. BOOMTISHTOOTCLANGWHEEEZE. Books fall off the shelves, three floors. It is quiet. The librarian is standing there with her hair back. She has not had her finger at her lips for a while. She takes off her glasses. She has got, she says, a trombone at home.

**Grown**
> Redesign the young buck in image 1. Keep it a slim buck on four long legs with young antlers strung like a harp and four tiny round singers with open mouths sitting on the strings, and change the rest as described. Clever and dangerous. A whole orchestra has laughed at it: all alone? It has unpacked. A slim buck shoots across a gigantic concert stage like an exploding music shop, everything is on it, everything is playing: red drums whirl round its hips, BOOM, BOOM, orange trumpets, twelve of them, out of its shoulders, blast straight beams, yellow accordions whip out like springs, green cymbals fly off and come back, tishhh, a blue tuba howls like a storm, violet bagpipes have got away and are chasing the first violins, bows whizz, the velvet curtain is glowing in every colour. Red, orange, yellow, green, blue, violet, each sound its own clean stripe, they plait themselves, they wind round the chandelier, tear off the roof, out there stands the whole city and jumps. Its four singers are on the kettledrums. It strikes its strings with one hoof, one trombone and its forehead, and there, where all the stripes meet, it is white, dazzling, every pure colour at the edge, the brightest point. The triangle is counting: three hundred and nine. Three hundred and ten. Low three-quarter view, dynamic pose, whole body, all of the antlers and all four hooves in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* HHHHH, even the sheet music is drifting toward it. The conductor has thrown away his baton. The enemy is sitting there in a tailcoat and has his fingers in his ears. It stops. In the middle. In the entire hall one hears nothing. Everybody looks at her. She stands up, she raises her little stick, she takes her time. Ting. He falls off his chair.

**Apex**
> Redesign the great stag in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic stag on four strong legs with antlers like a great lyre with eight strings, eight tiny round singers sitting on them and one large round disc floating at each shoulder, and change the rest as described. Huge and overwhelming. It has always played all of the parts itself. That way nobody can be missing. A stag, as large as a fairground, stands in the evening on an empty square, hung all over with instruments, tower on tower, drums red, trumpets orange, accordions yellow, cymbals green, tubas blue, bagpipes violet, polished, dented, patched with tape, each pure colour as clear as on the first day, its antlers carry organ pipes and bells, eight strings between them, at its shoulders two discs, cymbals as large as ponds. It started with four friends. They had one drum. Then one got married, one had to work, one moved to the sea, one did not come any more, and every time it took over their instrument, only until they were back. It weighs a lot. It is no longer able to dance. It plays what they played, exactly like they did, including the mistake in the third bar. The hat lies in front of it, there is rain in there. In the trumpet, right up at the top, stands a light, white, every pure colour round it, the brightest point. On the edge of the hat sits a triangle. She is counting. Low camera looking up, three-quarter view, whole body, the entire antlers and both shoulder discs in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong white with every pure colour rim light, dark charcoal background.

*Animation and VFX:* How many still? it asks. I have never known, she says, I just say a number. It is so tired. It has lifted one leg for the boom, and holds it, and there is a rest. It has never made one, it was afraid of how quiet it would be. Quiet. The rain. And into the quiet somebody goes, at the other end of the square: boom. It is an old man, he has only got an upturned bucket. In the third bar he makes a mistake. It knows that mistake. Then someone with a comb and paper gets off the tram. One comes from the sea. For the fourth one his granddaughter comes, she has got his trumpet lesson behind her, she cannot do it at all yet. It has unbuckled the drum. It gives it to him. Then the accordion. It gets lighter with each one. In the end it is only wearing its antlers, and it does not know what to do with its hooves. Dance, says the triangle. Three hundred and eleven. TING. The enemy is still playing the tambourine. He is off the beat. He has been given a solo.


### 9.10 Celestial (Dragon Fruit)
**It is getting dark, you are playing outside, and somebody calls your name from the window. Dinner! This is that voice.**

**Colours:** kitchen gold #FFD885, tablecloth white #FFFCF2, street-lamp peach #FFC79A, evening blue #8FB4E8, tomato rose #FF9C94.

**Everyday moves:** Idle: looks at the clock; looks out of the window. Walk: with an oven glove. Run: it has boiled over. Eat: only when everybody is sitting down. Hands?

**Moment it gains the mutation (30 frames):** The light changes (1-12); the street lamps go on, one after another; its coat turns warm, white, golden, a checked cloth round its neck, its antlers are window frames, in every one a lamp, steam rises, it smells of something with onions; a halo like the rim of a plate (13-18); it puts its hooves to its mouth like a funnel; it breathes in, so that all of the leaves in the street are moving; DIIIINNER! And everywhere, out of bushes, trees, from behind garages, heads come up; five more minutes, they call (19-30).

**Its powers:** Loud Note becomes your full name. All of it. With the middle one. The enemy did not know that anybody knew that. He goes and washes his hands. Dragon Breath and its other powers use the colours above.

**Egg**
> Redesign the egg in image 1. Keep it a smooth tall egg with eight tight strings stretched over it from top to bottom, and change the rest as described. The shell is white and gold, round like a tureen, with a small lid at the top, steam is curling out there, eight golden strings like the handles of a basket, two tiny wings, a halo as thin as the rim of a plate, and through a little window in the front warm light is falling, white gold, the brightest point, one can see a laid table in it, very small. It is standing on a window ledge on the ground floor, in a street of houses, summer, dusk, blue, swifts, chalk on the pavement. In front of it, in the flower box, lies a football. He is flat. Leather, scuffed, white and brown, he looks like a hat. He flew in there three summers ago, over a garage, over a hedge, somebody shouted: I will get it tomorrow. In the evenings they were always all called in, one name after another. He has listened every time, right to the end. He has got no name, he is only the ball. Low three-quarter view, the whole egg in frame, one egg only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* Who do you belong to? asks the egg. The football tries to look round, he has not got enough air for that. To all of them, he says. It is quiet, one hears cutlery. Hatch: the lid goes up, clink, a cloud that smells of Sunday, the baby is standing there with a bib on, and it calls the first thing that comes into its head, very loud, right across the street: BALL! DIIINNER!

**Baby**
> Redesign the fawn in image 1. Keep it a small fawn on four thin wobbly legs with huge eyes, two bell-shaped ears and one tiny round singer with an open mouth sitting on its head, and change the rest as described. Cute and funny. The baby is allowed to call today. It has called everybody. A tiny fawn, white and gold, an apron that reaches to the floor, two golden dinner bells for ears, a small halo with a fork stuck in it, stubby wings, the singer on its head is using a saucepan lid as a megaphone. It is standing on a stool at the open front door, and it has got a list, it reaches right down the steps, for it did not want to leave anybody out. And they are coming. The whole street is full in the evening light: children with grass in their hair, all the cats, the postman, two football teams, a pirate with an eye patch, he has taken his boots off, a lost sailor, one dinosaur, nobody knows from where, he is holding a bunch of dandelions, everybody has got combed hair, clean hands, they are holding them up to show. Behind it in the tiny kitchen stands one pot. One. In it are four potatoes. It has just looked in there. The flat ball is lying on its head as a cap. The warm golden light from the kitchen door is the brightest point. Eye-level three-quarter view, whole creature from the ears to the hooves in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* It counts the potatoes. It counts the street. It counts the potatoes. Then the dinosaur puts his dandelions in the pot. The pirate has got a cabbage in his treasure chest. The sailor an onion. In the end they are carrying the table out into the street, and then a second. It has to go on calling until eleven.

**Grown**
> Redesign the young buck in image 1. Keep it a slim buck on four long legs with young antlers strung like a harp and four tiny round singers with open mouths sitting on the strings, and change the rest as described. Clever and dangerous. It got dark. One is missing. It has counted three times. A slim buck of white and gold leaps out of a lit window into a night that is much too large, over roofs, woods, a black river, its antlers full of burning lamps, its wings beat sparks, an apron is flying behind it like a flag, and it is calling. The call is a wave of gold, one sees it run across the land, over the hills, into every hole, under each bridge, there where it passes, windows light up and porches, dogs join in, bells, foghorns, a hundred thousand mothers and fathers and grandpas in doorways, hands to their mouths, all the same call, all a different name. The dark is pulling back, hissing, it lets things fall that it had hidden: mittens, a bicycle, a kitten, three whole scout groups. Its four singers are hoarse. In the middle of its open mouth stands the name itself, short, only one syllable, gold white, dazzling, the brightest point, and over there, very small, in the farthest field, somebody has turned his head. The ball is flying in front, he is quite round with wind. Low three-quarter view, dynamic pose, whole body, all of the antlers and all four hooves in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* HHHHH, all of the leaves in the street fly toward it. The enemy is in the middle of a snail race with somebody from next door, he is winning. And from very far away, across all the gardens, somebody calls. He puts his snail down. He looks at the other one. I have got to go, he says. Me too, says the other one. Tomorrow?

**Apex**
> Redesign the great stag in image 1 as the key art of a final boss pet. Keep it readable as the same gigantic stag on four strong legs with antlers like a great lyre with eight strings, eight tiny round singers sitting on them and one large round disc floating at each shoulder, and change the rest as described. Huge and overwhelming. It calls every evening. For a long time now nobody has been coming. They have all got their own kitchens. A stag of warm light, as tall as the evening, stands at the end of a street, white, gold, its coat like a tablecloth with old stains, one from every birthday, its antlers are all the windows of the houses, stacked, with crosses, curtains, geraniums, behind each of them it is light. Two white wings, wide open like doors. At its shoulders hang two discs, plates, large, with a crack and a blue rim. The halo has got a chip. The eight singers have got napkins round their necks, they are holding spoons, they are looking at the clock. The table is set: it goes from one end of the street to the other, a thousand plates, steam over it, it cooks for everybody, every evening, it cannot do smaller amounts. In front of it on the step stands a pot, light is coming out from under the lid, white gold, warm, the brightest point. Next to it a football is lying, flat, he is wearing a bib. He is always there. He always takes seconds. Low camera looking up, three-quarter view, whole body, the entire antlers and both shoulder discs in frame, one main creature only. Bold shapes, strong contrast and a clear glow, nothing subtle. Stylized 3D game render, clean chunky forms, glossy hand-painted surfaces, strong warm white gold rim light, soft dusk blue background.

*Animation and VFX:* You could stop calling, says the ball, they are fifty now. It wipes its hooves on its apron. Yes, it says. It goes to the edge of the light all the same. It breathes in, one can hear that it is no longer so much. DIIINNER. It echoes off the garages. Nothing. It turns the pot down. In a tall building, very far away, in an office on the thirtieth floor, somebody is sitting, everything round him has been dark for a long time, he has got a sandwich out of a machine. He lifts his head. He could not say why. He looks out, it is getting dark, the lamps are going on. It smells of onions. He takes his coat. On the stairs he meets a woman from the floor below, she too has got her coat on. Did you also, she says. They come from all directions, in cars, with suitcases, grey, they ring, they are standing there in the door and do not know what to do with their hands. Show me, it says. They hold them out. Off you go, wash, it says, and has got to turn round for a moment, the onions. There was a chair short. The enemy brought one.


## 10. Build notes
- **Order:** normal Apex, Grown, Baby, Egg first, then mutations. No image, no model: I need your picture of each one before I build it.
- **Rig:** the same `Master_Quadruped` as 001, 003, 005, 006, 013, 016, 021, 022 and 024. Nothing new to make. The four wing bones carry the discs of the Apex: Wing1 the holder, Wing2 the disc, which can turn on its own axis.
- **Antlers:** one solid mesh on HeadBone, at the Apex about 1,500 triangles. The eight strings are thin square rods, not hairs, at least 0.06 studs thick, or they vanish at a distance.
- **The singers:** one small note mesh with a face, under 150 triangles, used eight times. A script sets them on the strings and opens their mouths with two swapped faces. In mutations only colour and hat change.
- **What the choir sings:** sound is not needed for the joke. A short line in a small speech bubble above the antlers is enough, at most once every 20 seconds and never during a fight, and players must be able to turn it off. Text shown to players has to be your own fixed lines, never player names or chat.
- **The cue, HHHHH:** twelve small notes and leaves appear about 8 studs away and fly to the antlers in frames 1 to 6. They are effect parts. Nothing in the arena is moved and no player is pulled.
- **Discs:** two flat round meshes, engraved, about 400 triangles each. They clash together only in Ability_AoE.
- **Do not mix up:** 006 is a stag as well, with a long two-tone mane of northern lights and a gem in its chest. 028 has a short coat, strings, singers and discs. 015 is Sound too, but it is a manta.
- **Model:** 3D shape from your `_Clean` image, cleaned in Blender to the triangle limits in section 2, painted texture plus a glow map. Mutation pieces count toward the limit.
- **Everybody stays unhurt:** foes get blown back, combed, or asked to join in. The golden head in Gilded is alive and only stands behind the wall; never show a hunted animal.
- **Songs:** all melodies have to be your own or bought. The little tune in Toxic must not sound like a real song, and the anthem in Ancient belongs to an invented country with an invented flag.
- **Words in the pictures:** image tools often spell badly. If the writing on a sign goes wrong, write: "Remove the text from the sign. Keep everything else identical." With Frozen the ice letters are the point: ask for one short word only.
- **Swarms:** notes, letters, road signs and instruments are at most 12 small pieces at the same time, half of that on phones. The rest is painted on.
- **Black mutation:** Voidtouched needs a bright edge on the texture or a `Highlight`, or the shape is lost on a dark arena.
- **Effect size:** Egg shows the core only, Baby one funny accident, Grown one floor or drawing effect, Apex everything. Lower the particles on phones.
- **Volume:** it is a loud creature, so its sounds need an upper limit. Several of them in one place must not add up.
- **Bright light:** keep full-screen white under a quarter of a second and never flash quickly several times in a row, above all with Prismatic; it can be dangerous for some players.
- **Sounds that are missing:** the breath, HHHHH, the gong tap and the late "aaah" of the eighth. None of them is made yet.
- **Timing:** about half a second of wind-up, brightest in the first quarter, quick fade. The largest flash belongs to evolution, gaining a mutation and the ultimate.
- **Not tested yet:** no image, model, sound or animation has been made from this file. The breath as a cue and the singers with their lines are ideas that have to be built. Only the effects in section 11 are built.

## 11. Built VFX for every interaction
These effects exist: 101 for this creature, plus 40 for its 10 mutations. They are in `assets/vfx/creatures/CreatureVfx.rbxm`, and a picture of each is in [vfx/028_VFX.jpg](vfx/028_VFX.jpg) (mutations: [Mutations_VFX.jpg](../_SHARED/Mutations_VFX.jpg)).
17 are made for this creature alone; change them in `LineRecipes.luau`. Names with ^ are shared by Sound creatures and names with * by all creatures, in this creature's colours and shapes; change them in `Recipes.luau`. Shared foods and combos also play this creature's own twist on top. Then run `lune run BuildCreatureVfx`.
Not done yet: the game does not play them (a separate step), nobody has looked at them in Roblox Studio, and the pictures in `sprites/` need uploading, with their ids in `Sprites.luau`.

**Egg**

| Effect | What the player sees |
|---|---|
| EggAura | golden strings tremble |
| EggWobble | pling |
| EggTouch * | a soft ring and a few notes answer the hand |
| EggHatch | each string is plucked in turn, on the last the shell parts |

**Everyday**

| Effect | What the player sees |
|---|---|
| Idle | a quiet chord hangs round its antlers |
| Walk * | its own print glows and fades under each step, notes jump up |
| Run | each hoof is a harp string |
| Jump * | a ring stays where it left the ground |
| Land * | dust ring and a small bounce of notes |
| Happy | it rings both ears |
| Bored * | it blows out a few notes and watches them |
| EatBite * | notes chip off at each bite |

**Growing**

| Effect | What the player sees |
|---|---|
| GainXp * | a few notes fly into its chest |
| LevelUp * | its sign opens on the floor, notes lift it in a pillar of light |
| EvolveBaby | ting, tang: two small bells |
| EvolveGrown | strings of light run between its antlers, it strums |
| EvolveApex | a chord like a cathedral, golden discs spin up at its shoulders |
| ApexAura | a choir you can nearly hear |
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
| FoodBreadCrumb * | golden crumbs hop round its head; a little fanfare for a good meal |
| FoodTaco * | a glowing taco shell snaps shut round it and rings; a little fanfare for a good meal |
| FoodBanana * | it skids, a yellow streak under its feet; a little fanfare for a good meal |
| FoodNoodles * | a noodle whirl winds round it; a little fanfare for a good meal |
| FoodIceCream * | brain freeze: ice snaps shut on its head and pops off; a little fanfare for a good meal |
| FoodHotSauce * | it turns red and fire shoots from its mouth; a little fanfare for a good meal |
| FoodSushi * | two clean cuts cross in the air; a little fanfare for a good meal |
| FoodPizza * | melted cheese drips and sets into a golden plate; a little fanfare for a good meal |
| FoodEnergySoda * | fizz, lightning, and it shakes into a blur; a little fanfare for a good meal |
| FoodDragonFruit * | it burps a curl of pink fire; a little fanfare for a good meal |
| FoodLuckyTaco * | four-leaf clovers spin round it; a little fanfare for a good meal |

**Finding a combo**

| Effect | What the player sees |
|---|---|
| ComboMix * | the foods circle its head and are crushed together; the choir comes in |
| ComboStreetFeast * | a night market lights up, plates land in a ring; the choir comes in |
| ComboSweetSlip * | a frozen banana slide carries it round; the choir comes in |
| ComboSnackBox * | a box of light bursts open full of snacks; the choir comes in |
| ComboSpicyTaco * | a burning taco races round it; the choir comes in |
| ComboFireRoll * | it curls into a black and red wheel of fire; the choir comes in |
| ComboPartyNight * | coloured spots, notes and confetti on the beat; the choir comes in |
| ComboTropicalInferno * | a volcano with palms erupts under it; the choir comes in |

**Own battle powers**

| Effect | What the player sees |
|---|---|
| PowerBasic | an antler tap: gong |
| PowerFirst ^ | Loud Note: rings of sound hit one after another |
| PowerSecond ^ | Big Blast: the speakers of the world go off at once |
| UltimateCharge | it raises its head; the choir breathes in |
| UltimateStrike | the last chord of the world, in gold |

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
| Enter | a fanfare |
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
| KnockedOut | a string snaps |
| Win | standing ovation |
| Lose * | a small grey rain cloud |

**Status effects**

| Effect | What the player sees |
|---|---|
| StatusBurn * | flames sit on its back, smoke above |
| StatusStun * | notes circle its head |
| StatusShield | a dome of held notes |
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
