# Waterpark: bigger island (newest, 2026-12-23)

This part replaces what the older sections below say about land, grass, river water, edge falls, trees, bushes and rocks.

## What changed

- Island is 600 × 558 studs (was 400 × 372). Everything inside the old rim kept its place.
- Nine empty round plots, flat, ringed with road, no trees inside. Centre (x, z), height, radius:
  west (240, 52) 4, 29 · northwest (208, 152) 4, 30 · north (64, 234) 4, 28 · southwest (158, -192) 4, 29 · south (62, -232) 4, 28 · southeast (-178, -178) 4, 29 · east (-252, 22) 4, 28 · terrace (-212, 144) 10, 29 · hilltop (-100, 228) 10, 26
- Grass: the main islands' terrain grass (blade length 0.55, colour 112, 172, 58).
- Roads: small glossy coloured tiles with stone kerbs. Twigs on the lawns.
- Water: real terrain water with the main islands' reflection. Colour (14, 104, 138), transparency 0.72, wave size 0.42, speed 16: deeper blue and livelier than the main islands. Players can swim.
- Under water: pebbles, moving light patterns, coloured lamps, bubbles, blue soft view.
- Falls curve over the real stone rim; foam strands at nine rapids; rings at stones and floating things.
- One closed underside; smooth cliffs with moss; trees and bushes share five meshes.

## Files

| File | Job |
|---|---|
| `assets/waterpark/make_land_textures.py` | Own tileable pictures |
| `assets/waterpark/build_expansion.py` | Builds land and plants in Blender, writes the FBX files and `expansion_layout.json` |
| `studio/BuildExpansionLand.luau` | 1. Stores old land, dresses new land, plants old spots |
| `studio/BuildExpansionTerrain.luau` | 2. Grass and water |
| `studio/BuildExpansionPlanting.luau` | 3. Plants on new land |
| `studio/BuildWaterEffects.luau` | 4. Falls, rapids, slides, under-water lamps |
| `studio/BuildLighting.luau` | Light set-up |
| `studio/WaterparkVfxConfig.luau`, `WaterparkVfx.client.luau` | Motion while playing, in ReplicatedStorage |
| `studio/WaterparkFlow.luau` | Where the currents run and how high the waves are; ModuleScript in ReplicatedStorage |
| `studio/WaterparkFloats.server.luau` | Real physics for the four tubes; Script in ServerScriptService |

`BuildExpansionTerrain` and `BuildWaterEffects` were tuned in pieces in Studio. The saved files hold the same final values but have not been run from start to finish.

Old land is in `ServerStorage.WATERPARK_OLD_LAND`; delete it when it is no longer wanted. The place before this change is `Models/Waterpark_BACKUP_400studs.rbxl`.

## Water physics (2026-12-23)

- Currents carry swimmers from the lake down each river at about 5 to 7 studs a second and die out before the edge falls. Swimming against them works.
- Swimmers float at the surface and bob. The main fall pushes them down and away.
- Four tubes are loose bodies: they float, drift, tip, bump, and carry a player. A hidden rope of 13 studs keeps them near their place.
- Lily pads, logs, trampolines and targets ride the waves, sink and tip under a player, and rock when someone splashes near them. This is drawn on each player's own screen.
- Jump while swimming at a bank to climb out. Before this, none of five tested banks could be climbed.
- Bigger splashes, foam behind swimmers, bubbles under water, drips after climbing out.
- The body forces run on the player's own machine, so a server that limits movement speed must allow for them.

## Native, custom, not supported

- Native: Future/Realistic lighting, soft shadows, Atmosphere, Bloom, ColorCorrection, SunRays, terrain water with reflection, terrain grass that follows the wind.
- Custom: falls and slide water (moving beams), light patterns on the bed (moving textures), wind on trees, foam rings.
- Not in Roblox: custom water shaders, screen-space reflection settings, water that really flows downhill.

## Checked in a play test on this PC

All nine plots, five stairs, one road, both slides, the cave and swimming at three places work. 60 fps, slowest 1% 18 ms, 649 draws, 600k triangles drawn, 1,909 MB in Studio (was about 1,056 MB). Phones not tested.

## Pictures

Cliff 107049090237571, normal 72002953249959 · CliffMoss 118931228447153, normal 128632618525144 · RoadTiles 136789323038213, normal 123468216930891, rough 104102417439094 · RiverBed 128328987850944, normal 87585742742187 · Leaves 116712827148593, normal 131363489319965 · BushLeaves 135035313218407

## Open

- Toy-brick studs are gone from the whole island (`strip_studs.py`, `strip_toy_studs.py`; old pieces in `ServerStorage.WATERPARK_OLD_STUDS`). Metal bolts stay, except on the water wheel. The mini islands still have flat-sided rock sides.
- Memory use on phones.
- In the main world since 2026-12-23 at (0, 40, 1900), published as version 327. The game's own code is in `src/`; the files in `assets/waterpark/studio/` are for the test place.

---

# Waterpark visual upgrade

Place: `Waterpark_Import_Test.rbxl` only. The live game is not touched. Layout, collision and gameplay stay as they are.

## Before and after plan

| Area | Before (inspected 2026-12-23) | After |
|---|---|---|
| Grass | Smooth lawn mesh with 47 stud meshes on top | Stud meshes hidden, native Roblox grass blades growing through the lawn, moved by the wind |
| Lighting | Shadows off, sky light 0, flat grey ambient, Soft style | Realistic style, soft shadows, full sky light and reflections, Atmosphere, gentle bloom and sun rays |
| River | One still picture on a flat sheet | Two ripple layers sliding across each other, moving light pattern, sky reflections |
| Slides | Still blue strip | Water flowing down the real path of each chute, splash at the exit |
| Waterfalls | Still picture, white lumps as foam | Falling streaks, foam, mist, droplets, bubbles |
| Plants | Still | Trees, bushes, flowers and lily pads sway or bob |
| Rocks, tree crowns | Flat, pointed faces | Rounded versions; needs new meshes uploaded, so asked for separately |

## Stages

1. Grass and lighting. 2. River and slides. 3. Waterfalls, foam, mist. 4. Wind, plants, rounded rocks. 5. Player effects and sound. 6. Play test and speed check.

## Results

All stages done in the test place except rounded rocks and tree crowns (see Open).

- Frame rate on this PC: 60 with everything on, 60 with it all off (three alternating 6-second runs). Roblox was capped at 60, so spare room is unknown. Phones untested.
- About 220,000 triangles and 265 draw calls in view; about 1,050 MB in Studio, including the main game's scripts and Studio itself.
- Terrain checked every 4 studs: it is never above a lawn.
- Standing on two logs, a trampoline mat, the lawns and the cliff works, and so do two short walks. Bridges and stairs were walked before this upgrade; their collision has not changed.
- Tested: water splash with sound, slide spray and wider view, trampoline dip (about 1 stud), wheel, river, wind, nine looping sounds.

## Technique tables

Statuses are honest: "NOT SUPPORTED" means Roblox gives no way to turn it on.

### 1. Ambient occlusion

| Technique | What it does | Location | Implementation or alternative | Roblox support | Status | Cost |
|---|---|---|---|---|---|---|
| SSAO / HBAO+ / GTAO | Darkens creases using the screen image | Whole island | Not selectable. Roblox's own light grid darkens enclosed places; soft sun shadows ground the objects | No setting | APPROXIMATED | Built in |
| VXAO / DFAO / RTAO | Contact darkening from 3D data or rays | - | Same alternative as above | No | NOT SUPPORTED | - |
| Specular occlusion | Removes shine from creases | - | Rough, matte rock and wood so creases do not shine | No setting | NOT SUPPORTED | - |
| Micro-shadowing | Tiny shadows from surface bumps | River | Ripple normal map shades small waves | Normal maps only | APPROXIMATED | Low |
| Bent normals | Better sky light in creases | - | None needed for this style | No | NOT SUPPORTED | - |

### 2. Reflections

| Technique | What it does | Location | Implementation or alternative | Roblox support | Status | Cost |
|---|---|---|---|---|---|---|
| SSR / Hi-Z SSR / Stochastic SSR | Reflects what is on screen | River | Sky reflection through EnvironmentSpecularScale 1 and slight Reflectance | No | NOT SUPPORTED | - |
| Planar reflections | True mirror surface | River | Same as above; trees are not mirrored | No | NOT SUPPORTED | - |
| Cubemaps / probes | Reflects surroundings from a stored picture | River, slides, metal | EnvironmentSpecularScale 1; Roblox makes the probe | Automatic, not placeable | IMPLEMENTED | Low |
| Parallax-corrected cubemaps | Fixes probe position | - | No control | No setting | NOT SUPPORTED | - |
| Glossy reflections | Blur by roughness | Slides, tubes, river | Material roughness | Yes | IMPLEMENTED | Low |
| Ray-traced / hybrid reflections | Exact reflections | - | Probe reflections | No | NOT SUPPORTED | - |

### 3. Shadows

| Technique | What it does | Location | Implementation or alternative | Roblox support | Status | Cost |
|---|---|---|---|---|---|---|
| Shadow mapping | Sun shadows | Everything | GlobalShadows on, Realistic style | Yes | IMPLEMENTED | Medium; water and mist cast none |
| CSM | Sharper shadows nearby | Everything | The engine handles distance itself | No setting | APPROXIMATED | Built in |
| PCF / PCSS / VSM | Soft shadow edges | Everything | ShadowSoftness 0.35 | One softness value only | APPROXIMATED | Low |
| Ray-traced shadows | Exact soft shadows | - | Shadow maps | No | NOT SUPPORTED | - |

### 4. Global illumination and ray tracing

| Technique | What it does | Location | Implementation or alternative | Roblox support | Status | Cost |
|---|---|---|---|---|---|---|
| GI | Bounced light | Whole island | Sky and ambient light: OutdoorAmbient, EnvironmentDiffuseScale 0.7 | Partly | APPROXIMATED | Low |
| Baked lightmaps | Pre-computed light | - | Dynamic lighting | No | NOT SUPPORTED | - |
| Light probes / SH | Stored light points | - | Roblox's own light grid | No control | APPROXIMATED | Built in |
| SSGI / VXGI / Lumen / DDGI | Live bounced light | - | Tuned ambient colours | No | NOT SUPPORTED | - |
| Hardware RT / inline RT / path tracing | Traced light | - | None in Roblox. Blender renders used it for previews only | No | NOT SUPPORTED | - |

### 5. Materials and shaders

| Technique | What it does | Location | Implementation or alternative | Roblox support | Status | Cost |
|---|---|---|---|---|---|---|
| PBR | Realistic response to light | All meshes | SurfaceAppearance | Yes | IMPLEMENTED | Medium memory |
| Albedo | Base colour | All meshes | ColorMap; lawns tinted for variation | Yes | IMPLEMENTED | - |
| Roughness / metallic / specular | Matte, shiny or metal | All meshes | Roughness and metalness maps; no separate specular | Roughness, metalness | IMPLEMENTED | - |
| Normal / bump | Small surface relief | River, meshes with maps | NormalMap on two sliding river layers | Yes | IMPLEMENTED | Low |
| POM | Deep-looking surface | - | Real geometry | No | NOT SUPPORTED | - |
| Subsurface scattering | Light through leaves or skin | - | Bright leaf colours | No | NOT SUPPORTED | - |
| Anisotropic | Stretched highlights | - | Not needed: no brushed metal or hair | No | NOT REQUIRED | - |
| Clear coat | Second glossy layer | Slides | Low roughness gives the wet shine | No | APPROXIMATED | - |
| Caustics | Light net under water | River | Moving light pattern on two layers at different speeds | Texture only | APPROXIMATED | Low |
| Fresnel | Water shinier at low angles | River | The engine's own response; strength cannot be set | Automatic | APPROXIMATED | - |

### 6. Geometry and optimisation

| Technique | What it does | Location | Implementation or alternative | Roblox support | Status | Cost |
|---|---|---|---|---|---|---|
| LOD | Simpler far meshes | All meshes | Automatic RenderFidelity. SLIM needs a published place | Yes | IMPLEMENTED | Saves GPU |
| Nanite | Virtual geometry | - | Sensible triangle counts (about 220,000 in view) | No | NOT SUPPORTED | - |
| Tessellation / displacement | Extra real relief | - | Relief modelled in Blender | No | NOT SUPPORTED | - |
| Frustum culling | Skips what is off screen | All | Engine; the script also skips moving things past 280 studs | Automatic | IMPLEMENTED | Saves GPU and CPU |
| Occlusion culling | Skips what is hidden | All | Engine | Automatic | IMPLEMENTED | Saves GPU |
| GPU instancing | Draws copies together | Repeated pieces | Engine, only for pieces sharing one mesh id. Trees, bushes and rocks were imported as separate meshes, so they do not gain from it | Automatic | APPROXIMATED | Room to improve |
| World Partition / streaming | Loads nearby parts only | - | StreamingEnabled is off in the test place; decide it in the live game | StreamingEnabled | NOT REQUIRED | - |

### 7. Post-processing and upscaling

| Technique | What it does | Location | Implementation or alternative | Roblox support | Status | Cost |
|---|---|---|---|---|---|---|
| FXAA / MSAA / SMAA / TAA / DLAA | Smooth edges | Screen | Roblox picks by quality level; no control | No setting | NOT SUPPORTED | - |
| DLSS / FSR / XeSS / TSR | Upscaling | - | None | No setting | NOT SUPPORTED | - |
| HDR | Wide light range | Screen | Engine | Automatic | IMPLEMENTED | - |
| Tone mapping (ACES / AgX) | Fits brightness to the screen | Screen | ColorGradingEffect, Default preset. Not ACES or AgX by name | Presets only | APPROXIMATED | Low |
| Bloom | Soft glow | Neon and sun glints | BloomEffect 0.35, threshold 1.6 | Yes | IMPLEMENTED | Low |
| Lens flare | Camera flare | - | Left out to avoid excess glow | No | NOT REQUIRED | - |
| DOF / bokeh | Blurred distance | - | Left out: it blurs what players must see | DepthOfFieldEffect | NOT REQUIRED | - |
| Volumetric fog / god rays | Hazy air, sun beams | Sky | Atmosphere 0.2 and SunRaysEffect 0.05; not true volumetrics | Partly | APPROXIMATED | Low |
| Chromatic aberration | Colour fringes | - | Unwanted for this look | No | NOT SUPPORTED | - |
| Vignette | Dark corners | - | Unwanted: you asked for no dark light | Screen image only | NOT REQUIRED | - |
| Color grading / LUT | Final colours | Screen | ColorCorrection and ColorGrading; no custom LUT | Partly | IMPLEMENTED | Low |

### 8. Animation, effects and game feel

| Technique | What it does | Location | Implementation or alternative | Roblox support | Status | Cost |
|---|---|---|---|---|---|---|
| Control Rig / full-body IK | Procedural body posing | - | Not in this step: no characters were made. Roblox has IKControl | IKControl | NOT REQUIRED | - |
| Strand hair | Hair fibres | - | No hair in the park | No | NOT SUPPORTED | - |
| GPU particles | Mist, drops, bubbles, rings | Falls, slides, rapids, wheel, pools | ParticleEmitter with own textures | ParticleEmitter | IMPLEMENTED | Low to medium |
| Global wind | One gust crosses the island | Grass, trees, bushes, flowers, vines, bunting, lanterns | GlobalWind 4 to 13 plus script sway | Yes | IMPLEMENTED | No measurable cost |
| Hitstop | Short freeze on impact | - | Left out: it feels like lag when landing in water | By script | NOT REQUIRED | - |
| Screen shake | Small jolt | Fast water landings, own screen only | 0.35 studs for 0.3 s | By script | IMPLEMENTED | None |
| Reverb zones | Echo in closed places | Cave behind the fall | AudioReverb on the cave's water sound; other sounds are not changed inside | AudioReverb | APPROXIMATED | Low |
| Frame budget / GPU profiling | Keeps it fast | Whole island | Frame rate measured with effects on and off. GPU time could not be read by script | MicroProfiler | APPROXIMATED | - |

## How it is built

| File (`assets/waterpark/studio/`) | Job | Where it runs |
|---|---|---|
| `BuildGrassAndLighting.luau` | Grass blades, wind start value, lighting | Once, Studio command bar |
| `BuildWaterEffects.luau` | Slide and fall streams, foam, mist, bubbles, glow | Once, Studio command bar |
| `WaterparkVfx.client.luau` | Motion, splashes, sound | ReplicatedStorage, Script with RunContext = Client |
| `WaterparkVfxConfig.luau` | Every number for the script above | ReplicatedStorage, ModuleScript |

The two build scripts were run in pieces while tuning. The saved files hold the same final values but have not been run from start to finish as one file.

## Pictures and sounds

| Name | Asset id |
|---|---|
| WP_Ripple_Normal | 81006890753298 |
| WP_Caustic | 72078931150029 |
| WP_FlowDown | 138598687635285 |
| WP_Foam | 128989576739110 |
| WP_MistPuff | 108063257133734 |
| WP_BubbleSprite | 81290481694323 |
| WP_RippleRing | 118734025539669 |
| WP_Droplet | 132738044193152 |
| WP_FlowStreak (unused, streaks ran sideways) | 134986064042398 |
| Waterfall loop (Roblox library) | 9120550276 |
| Birds and wind (Roblox library) | 9112832297 |
| Splash (Roblox library) | 9125703162 |

`make_vfx_textures.py` was changed after the first upload, so the bubble, foam and other random pictures on disk differ slightly from the uploaded ones.

## Open

- Water trails behind inner tubes: the tubes cannot be ridden yet.
- Faint thin lines where stream pieces join on the edge falls, seen only up close.
- Objects and land have no normal or roughness maps since 2026-12-23 (texture packs failed); ids are kept as attributes to restore them.
- In the main world since 2026-12-23 at (0, 40, 1900), published as version 327. The game's own code is in `src/`; the files in `assets/waterpark/studio/` are for the test place.
