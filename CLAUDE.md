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
- **Respect Negative Constraints:** Strictly build *only* what I explicitly ask for in the current step. Do not add extra props, UI, systems, or polish unless requested.
- **Latest Instruction Wins:** If I correct myself mid-prompt or change direction, discard the overridden detail and follow the newest instruction without asking for confirmation.
- **Engine-Aware Translation:** Adapt terms to the active target environment (e.g., mapping PBR/GI/AO concepts to Roblox Studio's `Future` lighting, `Atmosphere`, `SurfaceAppearance`, and `ScreenGui`, or Blender's Cycles/EEVEE nodes and `bpy` scripts) rather than suggesting unsupported features.
- **Clean, Single-Pass Output:** Output concise technical specs followed immediately by clean, complete, single-script execution—no fluff, repetitive explanations, or unnecessary verification loops.


