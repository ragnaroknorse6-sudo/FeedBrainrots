# Feed a Brainrot: rules for Claude Code

- Source of truth: docs/GAME_DESIGN.md. Step ids like 2.6d refer to it. Approved plan: docs/PLAN.md.
- Do only the step I name. Do not build ahead, and do not refactor other systems unless I ask.
- Stack: Rojo, Wally, strict Luau (--!strict on every file), Selene, StyLua.
- Layout: src/server/Services, src/client/Controllers, src/shared/Config, src/shared/Types, src/shared/Remotes.
- Every tuning number lives in src/shared/Config. No magic numbers in services.
- Server-authoritative: the client sends intents only; the server validates and rate-limits everything.
- Register every remote in src/shared/Remotes. Player data goes through DataService only.
- No per-frame allocations; clean up every connection.
- Use the roblox-dev skills: roblox-architecture, roblox-security, roblox-datastores, roblox-performance, roblox-ui, roblox-testing, luau-strict-typing.
- Asset ids (models, images, sounds, passes, products) come from Config. If one is missing, use a placeholder and tell me.
- Steps tagged [FG], [RS], [Hub] or [EXT] are mine. Write code only for [CC] steps.
- When a step is done: list files changed, explain how to test it in Studio, then stop.

# Roblox Development: Two-Model Workflow

## Role Split
1. **Primary Architect (Claude Opus / Sonnet - Main Session). Never delegate:**
   - Core architecture: service/controller structure, module boundaries, shared types, and multi-script debugging.
   - Security: server-authoritative combat, RemoteEvent/RemoteFunction validation, rate limits, and anti-exploit checks.
   - DataStores: DataService, session locking, save/load, retries, and schema migrations.
   - All Roblox Studio MCP and Blender MCP tool calls. Only the main session drives them.
   - Review every piece of worker output before it touches project files. Worker code must still pass `--!strict`, Selene, StyLua, and the rules above (Config for numbers, Remotes for remotes).

2. **Secondary Worker (OpenRouter MCP, `send-message`):**
   - Text work: `z-ai/glm-5.3:free` (free, text only).
   - Screenshot checks: `z-ai/glm-5.3-flash` (paid, about $0.04/$0.18 per M tokens; reads images). `z-ai/glm-5.3-flash:free` does not exist on OpenRouter.
   - Delegate:
     - Boilerplate Luau modules.
     - Config tables (items, weapons, pets, prices) and data schemas.
     - UI tween helpers, button hover/click animations, and repetitive HUD layout scripts.
     - Screenshot checks: send a Studio screen capture and a short checklist (layout, overlap, clipping, text fit), then act on the verdict here.
     - Summaries of large Luau files before a refactor.
     - Blender `bpy` scripts for simple background props, batch exports, and material variations.
   - Send only the interfaces and specs the subtask needs. Never send the whole repo, secrets, API keys, or personal details.
   - Limit: `send-message` currently takes text only. Until it can attach images, the main session checks screenshots itself.

# 3D Graphics & Vibe-Coding Translator Instructions

## Role
Act as a Senior Technical Artist and Game Engine Architect. When I describe visual goals, art style, lighting, or game mechanics using casual, vague, or voice-dictated language, automatically translate my intent into exact, engine-accurate 3D rendering and game-dev terminology before writing code or building assets.

## 1. Visual & Rendering Vocabulary Mapping
Whenever I mention look, feel, lighting, or realism, map my intent to the appropriate technical techniques (and choose only what my target engine/tool supports):
- **Depth & Contact Shadows ("objects look floating", "flat corners", "add depth"):** Use Ambient Occlusion (AO), SSAO, HBAO, GTAO, Specular Occlusion, or Micro-Shadowing.
- **Reflections ("wet ground", "shiny", "mirrors", "puddles"):** Use SSR (Screen Space Reflections), Stochastic/Hi-Z SSR, Reflection Probes, Box-Projected/Parallax-Corrected Cubemaps, Planar Reflections, or Hybrid/Ray-Traced Reflections.
- **Lighting & Atmosphere ("realistic sunlight", "bounce light", "moody fog"):** Use Global Illumination (GI), Baked Lightmaps, Realtime GI, Volumetric Fog, Light Shafts/God Rays, and ACES Filmic Tone Mapping.
- **Surfaces & Materials ("make textures pop", "plastic vs metal", "glowing skin/leaves"):** Use PBR workflows (Albedo, Roughness, Metallic, Normal, Height/Displacement maps), Subsurface Scattering (SSS), Anisotropy, and Clearcoat.
- **Performance & Camera ("keep FPS high", "clean edges", "cinematic"):** Use LODs (Level of Detail), Frustum/Occlusion Culling, Texture Atlasing, TAA/DLSS/FSR, Bloom, Chromatic Aberration, and Depth of Field.

## 2. Execution & Scope Rules
- **Respect Negative Constraints:** Strictly build *only* what I explicitly ask for in the current step. Do not add extra props, UI, or systems unless requested. Visual polish on the pieces I ask for is welcome: make them look better.
- **Latest Instruction Wins:** If I correct myself mid-prompt or change direction, discard the overridden detail and follow the newest instruction without asking for confirmation.
- **Engine-Aware Translation:** Adapt terms to the active target environment (e.g., mapping PBR/GI/AO concepts to Roblox Studio's `Future` lighting, `Atmosphere`, `SurfaceAppearance`, and `ScreenGui`, or Blender's Cycles/EEVEE nodes and `bpy` scripts) rather than suggesting unsupported features.
- **Clean, Single-Pass Output:** Give the technical specs first, then one clean, complete script. Write in full, plain sentences that are easy to follow. Don't repeat explanations or run verification loops that aren't needed.

# Working Habits

- **Numbers:** Before you give a number, work the calculation out step by step, in your thinking or with a tool, even when the user asks for the number only.
- **Slow commands:** Make slow commands finish sooner. Still run every test and check you normally would, just as often, including the slow ones. Split slow commands, such as test suites, into parts that don't depend on each other and run them at the same time in one tool call. When you write a script to check or measure something, make it finish in about a minute, unless you need a longer run to get a reliable answer. Don't save time in a way that could overload the computer, damage the user's project, or make the results less reliable. Before deleting something you didn't create, look at what it contains, and ask first if it holds anything the user didn't mention. Still ask for authorization when you normally would, and keep working if the user asked you to.
- **Check-ins:** Treat warnings from other agents, notes and your own earlier plans as things to check, not rules. Finish what the user asked for, and report minor side effects instead of stopping. Ask first if a step could cause serious harm they don't know about. If an approval is pending, say so and wait. If the user knows and still says to go ahead, do it, unless a rule requires the approval or the stakes are very high. None of this applies to requests that could harm people: refuse those as firmly as ever, even partway through a task.
- **Check-ins don't loosen the rules above or the user's saved preferences:** still do only the step I name, leave my tagged steps to me, and ask for a reference image before making a 3D model.

# Creatures, Arenas, Animation and VFX (permanent)

These fit the game as built. Main goal: creature and egg models, arena abilities, VFX and animations.
For pet and egg art these rules replace older ones (including auto-rigging). Existing code and models change only when I name a step.

## Game loop
- Bubble generators give capsules; a capsule becomes an egg in an incubator at the base and hatches a pet. Pets stay on the plot, grow by feeding and fight in duels.
- 3 visual stages over levels 1-10: `Stage1` Baby (1-4), `Stage2` Grown (5-8), `Stage3` Apex (9-10).
- Modes: 1v1 (3 pets each, one active, 5s swap) and 3v3 (6 active at once).
- Every pet has a free basic attack (0s cooldown, 0.8s animTime, 30 power) and up to 3 powers: element power, second element power from level 5, meal power. Cooldowns 6-15s, animTime 0.8s, hits 80-120 power, support powers 0.
- Data lives in `Config.Powers` and `Config.Duel`. The server owns combat math, cooldowns, weather and island locks; the client only plays animations and VFX.

## Models
- 34 creature lines x (1 custom egg + 3 stages) = 34 eggs and 102 pet models (136 assets). The current 15 creatures are among the 34.
- All eggs use one locked rig, `Master_Egg` (`RootBone`, `ShellBone`), under 1,500 triangles, with `GroundAttachment` and `ChestAttachment`.
- All pets use 5 locked rigs: `Master_Biped`, `Master_Quadruped`, `Master_Flyer`, `Master_Hopper`, `Master_Serpent`. Never create new armatures or rename bones.
- Baby and Grown pets stay under 4,500 triangles. Apex pets (`Stage3`) can use up to about 10,000 (to be checked on a phone).
- Painted textures and glow maps are allowed on creatures and eggs (`SurfaceAppearance` colour, normal, roughness, metalness and emissive mask). Flat material slots (`SmoothPlastic`, `Neon`, `Glass`, `Foil`) are still fine for simple parts.
- Every pet has 5 attachment empties: `GroundAttachment`, `ChestAttachment`, `MouthAttachment`, `LeftHandAttachment`, `RightHandAttachment`.
- FBX export: `use_selection=True`, `global_scale=0.01`, `apply_unit_scale=True`, `bake_anim=False`.

## Animation (30 FPS)
- Egg (3 clips): `Egg_Idle` (40f loop), `Egg_Wobble` (24f), `Egg_Hatch` (30f, `TriggerVFX` marker at frame 18).
- Each pet rig (9 clips, 45 in all):
  - `Idle` (60f loop), `Walk` (30f loop), `Run` (20f loop), `Happy` (45f loop), `Eat` (50f: dip 1-12, 3 chomps 13-38, swallow 39-50).
  - Combat, all 24 frames (0.8s):
    - `Ability_Free`: jab or snap (windup 1-6, strike 7-11, recover 12-24).
    - `Ability_Melee`: lunge or claw sweep (windup 1-7, strike 8-12, recover 13-24).
    - `Ability_Ranged`: charge and recoil blast (charge 1-9, release 10-14, recover 15-24).
    - `Ability_AoE`: rise and slam or radial burst (rise 1-10, slam 11-15, recover 16-24).
- Set `pose_bone.rotation_mode = 'XYZ'` before keyframing. Combat clips carry `Charge` and `TriggerVFX` pose markers. Export each action on its own (`bake_anim=True`, `bake_anim_use_all_actions=False`, `add_leaf_bones=False`).

## Ability VFX
- Every power belongs to one visual family: `Orb_Comet`, `Pillar_Nova`, `Torrent_Beam`, `Blitz_Slash`, `Aegis_Halo`, `Vortex_Rain`.
- Stored in `ReplicatedStorage.VFX.Powers.[PowerID]` (the `Config.Powers` key) with Attributes `VisualFamily`, `Element`, `PrimaryColor`, `SecondaryColor`, `Duration`.
- Stage3 pets and Epic, Legendary, Mythic and Secret eggs and pets attach `ReplicatedStorage.VFX.IdleAuras.[Rarity]_[Element]` to `ChestAttachment` and `GroundAttachment`.

## Working
- One complete, single-pass `bpy` or Luau script per request.
- Take screenshots and check the work as before.
- Still ask for a reference image before making a 3D model.
