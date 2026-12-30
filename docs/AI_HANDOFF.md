# Handoff: write me three prompts

## Your task
You are writing prompts for a Roblox game, **Feed a Brainrot**. From the brief below, write **three separate copy-paste prompts**, each in its own code block:

1. **Gemini**: makes the concept images.
2. **ChatGPT**: turns those images into a build blueprint (JSON).
3. **Claude** (Claude Code with Blender MCP and Roblox Studio MCP): builds the models from that blueprint and adds them to the game.

Each prompt must be self-contained, because none of the three tools can see this brief or the others' chats. Repeat in each the names, bones, sizes and limits it needs, spelled exactly as here. Do not invent anything this brief does not give; list it as a question for me.

Write the prompts so I only change the creature line number for the next run. Start with **line 001**.

## The game
- Bubble generators give capsules. A capsule becomes an egg in an incubator at the base and hatches a creature. Creatures stay on the plot, earn cash, grow by feeding and fight in duels.
- Art style: original creatures, subtle and elegant, not brainrot-style. My reference images are inspiration, not things to copy.

## Stages
| Stage | What it is | Levels | Mutation strength | Model name | Height used for line 001 (studs) |
|---|---|---|---|---|---|
| 1 | Egg | before hatching | 1 | Egg | 3 |
| 2 | Baby | 1 to 4 | 2 | Stage1 | 3 |
| 3 | Grown | 5 to 8 | 3 | Stage2 | 4.5 |
| 4 | Apex | 9 and 10 | 4 | Stage3 | 6 |

The creature keeps its identity through all stages. Each stage adds size and detail.

## Roster
| ID | Tier | Element | Body | Egg | Baby | Grown | Apex | Idea |
|---|---|---|---|---|---|---|---|---|
| 001 | Legendary | Cosmic | Quadruped + wings | Starborn Egg | Starling Drake | Moonscale Drake | Astral Warden | purple and white star dragon, gold horns and trim |
| 002 | Common | Water | Flyer | Tide Pearl Egg | Glimmerbell | Lumibell | Nebula Bloom | jellyfish |
| 003 | Common | Ice | Quadruped | Frostshell Egg | Frostnip | Shardback | Cometclaw | crystal crab-turtle |
| 004 | Rare | Metal | Biped | Cog Egg | Tinker | Brasswright | Orrery Forgemaster | gold golem |
| 005 | Rare | Earth | Quadruped | Mossstone Egg | Pebbleshell | Grovekeeper | Worldshell | island turtle |
| 006 | Epic | Light | Quadruped | Dawnmane Egg | Glowcub | Brightmane | Aurora Regent | antlered lion |
| 007 | Epic | Magma | Biped | Geode Egg | Cragling | Spineridge | Meteor Colossus | crystal-backed rock beast (give it its own head and spines, not a Godzilla look) |
| 008 | Legendary | Fire | Biped + wings | Ember Sun Egg | Kindlet | Pyrewing | Solar Phoenix Drake | fire dragon |
| 009 | Mythic | Wind | Serpent + wings | Aurora Egg | Wisp Wyrm | Skycoil | Horizon Seraph | winged serpent |
| 010 | Mythic | Mind | Flyer | Orbit Egg | Mote | Stargazer | Constellation Oracle | four-armed star weaver |
| 011 | Secret | Shadow | Flyer | Eclipse Egg | Voidling | Riftwatcher | Eventide Sovereign | black-hole lord |

Tier rules: Common has 1 simple feature and at most 2 small glow spots. Rare has armour or shell decoration and a few glow spots. Epic has a large crest, mane or spines. Legendary has wings, armour and a halo or ring at Apex. Mythic and Secret have floating parts and the biggest silhouette.

## Skeletons (locked: never rename or add bones once made)
- **Master_Egg:** RootBone, ShellBone.
- **Pet rigs:** Master_Biped, Master_Quadruped, Master_Flyer, Master_Hopper, Master_Serpent.
- **Combinations:** Biped, Quadruped and Serpent carry the wing bones LeftWing1, LeftWing2, RightWing1, RightWing2 from the start. Wingless creatures leave them unused.
- **Quadruped bones:** RootBone, HipBone, SpineBone, HeadBone, JawBone, TailBone, LeftFrontLeg, LeftFrontFoot, RightFrontLeg, RightFrontFoot, LeftBackLeg, LeftBackFoot, RightBackLeg, RightBackFoot, plus the four wing bones.
- **Flyer bones (approved 2026-12-29):** RootBone, HipBone, SpineBone, HeadBone, JawBone, TailBone, LeftWing1, LeftWing2, RightWing1, RightWing2, LeftArm, LeftHand, RightArm, RightHand, LeftLeg, LeftFoot, RightLeg, RightFoot. Parents are in docs/creatures/002_NEBULA_BLOOM/002_NEBULA_BLOOM.md.
- **Biped bones (approved 2026-12-29), 22:** RootBone, HipBone, SpineBone, HeadBone, JawBone, TailBone, LeftWing1, LeftWing2, RightWing1, RightWing2, LeftArm, LeftForearm, LeftHand, RightArm, RightForearm, RightHand, LeftLeg, LeftShin, LeftFoot, RightLeg, RightShin, RightFoot. Parents are in docs/creatures/004_ORRERY_FORGEMASTER/004_ORRERY_FORGEMASTER.md.
- **Serpent bones (approved 2026-12-29), 15:** RootBone, SpineBone, NeckBone, HeadBone, JawBone, LeftWing1, LeftWing2, RightWing1, RightWing2, Body1, Body2, Body3, Body4, Body5, TailBone.
- **Hopper bones (approved 2026-12-30), 22:** RootBone, HipBone, SpineBone, HeadBone, JawBone, TailBone, LeftEar1, LeftEar2, RightEar1, RightEar2, LeftArm, LeftHand, RightArm, RightHand, LeftWing1, RightWing1, LeftLeg, LeftShin, LeftFoot, RightLeg, RightShin, RightFoot. Parents are in docs/creatures/012_BRAMBLEHARE/012_BRAMBLEHARE.md. All five pet rigs are now named and locked.

## Model rules
- Triangles: egg under 1,500, each creature under 4,500, including mutation pieces.
- Flat material slots only (SmoothPlastic, Neon, Glass, Foil). No image textures, so galaxy shading and fine scales become colour bands and raised shapes.
- Egg attachments: GroundAttachment, ChestAttachment.
- Creature attachments: GroundAttachment, ChestAttachment, MouthAttachment, LeftHandAttachment, RightHandAttachment.
- Coordinates: 1 unit = 1 stud, Z up, creature faces -Y, its left is +X, origin on the ground at the centre. Neutral pose, wings half open.
- FBX export: use_selection=True, global_scale=0.01, apply_unit_scale=True, bake_anim=False.

## Mutations
A mutation is a **removable kit** (colour and material swap plus add-on pieces on the bones and attachments), not a new model. It gets stronger from strength 1 to 4. The creature keeps its anatomy.

| Mutation | Look | Egg |
|---|---|---|
| Overgrown | greens, moss, leaves, bark, vines, flowers, mushrooms | moss shell with roots and a sprout |
| Gilded | polished gold, engraved plates, gold horns and trim | gold shell with engraved bands and gems |
| Toxic | acid green, glossy slime, bubbles, toxic sacs | translucent green with bubbles and a glowing core |
| Frozen | icy blue and white, frost, icicles, crystals | frosted shell with crystal spikes |
| Ancient | weathered stone, carved runes, moss, floating fragments | carved stone with runes and a glowing core |
| Mecha | steel and graphite panels, pistons, vents, cyan lenses | metal casing with seams and indicator lights |
| Voidtouched | black and violet, purple cracks, floating fragments | dark shell with purple fractures |
| Cosmic | deep blue and violet, stars, orbiting planets and rings | galaxy shell with star formations |
| Prismatic | translucent iridescent crystal, rainbow reflections | pearl shell with rainbow crystal veins |
| Celestial | pearl, ivory and soft gold, halos, feathers, star motifs | pearl shell with gold filigree |

Five more mutations exist (Genesis, Supernova, Eclipse, Nebula, Singularity). They come only from legendary food, and their current in-game looks are in Config.MutationFx. Do not redesign them unless I ask.

## Animation (30 FPS)
- Egg: Egg_Idle (40 frames, loop), Egg_Wobble (24), Egg_Hatch (30, TriggerVFX marker at frame 18).
- Each pet rig: Idle (60, loop), Walk (30, loop), Run (20, loop), Happy (45), Eat (50), Ability_Free, Ability_Melee, Ability_Ranged, Ability_AoE (24 each), Ability_Ultimate (36).
- Combat clips carry Charge and TriggerVFX markers. Export each action on its own.

## What each prompt must do

**Gemini:** one image per creature line showing Egg, Baby, Grown and Apex side by side, same character, same camera, plain background, no text, neutral four-view-friendly poses. Also say how to ask for front, side, back and top views of one stage, and for one stage with one mutation applied.

**ChatGPT:** I attach Gemini's images. It outputs only one JSON block: for each of the egg and three stages, the materials (slot, hex, type), bone positions, parts (name, shape, centre, size, rotation, points, slot, bone, mirrorX, bevel) and attachment positions. Include eyes, pupils, horns, claws, crystals and armour. For mirrored parts it gives only the left one.

**Claude:** I paste ChatGPT's JSON. It must:
1. Read CLAUDE.md and docs/ROSTER.md, docs/STAGES_DESIGN.md and docs/MUTATION_PLAN.md in the project first.
2. Build the egg and three stages in Blender, take a screenshot to check them, and export the FBX files.
3. Import them into Studio itself. Stage models go in ServerStorage.Creatures as `<modelName>_Stage1`, `_Stage2`, `_Stage3`.
4. Add what is still missing for stages and mutations. Much is already built (Config.Stages, Math/Stage, stage swap, reveal, egg mutation look), so read before writing. Art kits for the mutations and duel models per stage are still open.
5. Ask me before adding the new line to the game's creature list, capsule odds or prices.
6. **Not** build the food, powers, combos or weather spec. A separate session is doing that.
7. Keep every tuning number in src/shared/Config, use --!strict, and not publish the game.
