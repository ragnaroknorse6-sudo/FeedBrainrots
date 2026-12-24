# Floating Waterpark Island: inventory and production plan

Status: approved 2026-12-22. Stage 1 (block-out, A-frame water wheel), stage 2 (terrain, cliffs, river, waterfalls), stage 3 (bridges, second water wheel), stage 4 (slides, diving, tube), stage 5 (obstacle course), stage 6 (dock, snacks, picnic, campfire), stage 7 (bubble cannon, jetpack station), stage 8 (plants, crystals, props, sky), stage 9 (previews of every moving part), stage 10 (optimisation, collision shapes, final renders) and stage 11 (FBX exports, textures, asset list, guides) are built. The island was imported and walked through in a blank Studio place on 2026-12-23; the animation rigs, phones and gameplay are untested. The fishing dock moved to the calm lower pool. Vines and crystals on the tiles come with the plants stage.
Source: the 26-page PDF specification. All modelling, texturing, animation and reference sheets are done in Blender.

## 1. Problems found in the PDF

Five pictures did not load in the PDF. All five have now been supplied and are saved in `docs/waterpark/references/`:

| Picture | PDF page | File |
|---|---|---|
| Full island layout | 2 | WATERPARK_OVERVIEW_LAYOUT_V01.webp |
| Circular trampoline | 10 | WATERPARK_OBBY_TRAMPOLINE_CIRCULAR_V01.webp |
| Octagonal trampoline | 12 | WATERPARK_OBBY_TRAMPOLINE_OCTAGONAL_V01.webp |
| Fishing gear | 16 | WATERPARK_DOCK_FISHING_GEAR_V01.webp |
| Snacks shop | 18 | WATERPARK_SHOP_SNACKS_V01.webp |

Other conflicts, with the choice I made:

| Conflict | Choice |
|---|---|
| Four IDs are each used for two different designs (bridge, wheel, slide tower, trampoline) | The first design keeps the PDF ID; the second gets its own ID |
| Overview 1 shows a different island from the layout picture and Overview 3 | The layout picture and Overview 3 match each other and set the layout; Overview 1 is mood reference only |
| Several layout labels point at the wrong object (12 at the cannon, 14 at the jetpack pad) and number 8 is missing | The drawn objects set the positions, not the label lines |
| The snacks shop is labelled in the layout but not drawn; its label points at the picnic area | Placed on the picnic terrace, behind the tables |
| The octagonal trampoline is labelled but not drawn; its label points at the stepping stones | Placed in the river beside the stepping stones |
| The PDF text describes a tiled snack pavilion; the new sheet shows a steel-framed shop | The new sheet wins |
| The octagonal trampoline's blue and yellow panels swap between views | The front three-quarter view wins: ladder on a blue panel |
| Overview 3 shows a gable-roof bridge; page 3's sheet shows a pyramid roof | Placed bridge follows its sheet (page 3); the gable version is the cross-deck variant |
| The lighthouse and roofed swing seat appear only in Overview 1 | Left out: they are in neither layout picture nor your inventory |
| Some sheets' views disagree with each other (for example, the cross-deck side views) | The three-quarter and top views win; my sheets are rendered from one model, so they always agree |

## 2. Asset inventory

"Moves" marks parts kept as separate objects with their own pivot.

### BRIDGES

| Asset ID | Asset | Page | Moves |
|---|---|---|---|
| WATERPARK_BRIDGE_MAIN_V01 | Arched wooden bridge deck, teal railings | 3 | |
| WATERPARK_BRIDGE_GAZEBO_V01 | Pyramid-roof gazebo | 3 | |
| WATERPARK_BRIDGE_PIER_V01 | Studded stone support pillar | 3 | |
| WATERPARK_BRIDGE_LANTERN_V01 | Hanging bridge lantern | 3 | Sway |
| WATERPARK_BRIDGE_BUNTING_V01 | Festival bunting | 3 | Sway |
| WATERPARK_BRIDGE_CROSSDECK_V01 | Four-way bridge, gable roof | 4 | |
| WATERPARK_BRIDGE_ROPE_RAIL_V01 | Rope handrail module | 4 | |
| WATERPARK_BRIDGE_LOG_CROSSING_V01 | Log footbridge | 5 | |

### WATER_SYSTEM

| Asset ID | Asset | Page | Moves |
|---|---|---|---|
| WATERPARK_WATER_WHEEL_V01 | Wheel, axle and 8 paddles, bearing blocks | 5 | Spin |
| WATERPARK_WATER_WHEEL_AFRAME_V01 | Wheel on A-frame stand (placed on the island) | 6 | Spin |
| WATERPARK_WATER_RIVER_SURFACE_V01 | River and splash pool surface | 3 | Flow |
| WATERPARK_WATER_RAPIDS_V01 | River rapids module | 22 | Flow |
| WATERPARK_ENV_WATERFALL_MODULE_V01 | Waterfall drop and pool | 22 | Flow |
| WATERPARK_WATER_EDGE_FALL_V01 | Long waterfall off the island edge | 22 | Flow |

### WATER_ACTIVITIES

| Asset ID | Asset | Page | Moves |
|---|---|---|---|
| WATERPARK_SLIDE_TOWER_V01 | Slide tower, stairs, roof | 7 | |
| WATERPARK_SLIDE_FLUME_V01 | Enclosed spiral tube slide | 7 | Water |
| WATERPARK_SLIDE_TOWER_DUAL_V01 | Dual-flume tower (placed on the island) | 7 | |
| WATERPARK_SLIDE_STRAIGHT_V01 | Straight open chute | 7 | Water |
| WATERPARK_SLIDE_SPIRAL_OPEN_V01 | Spiral slide for the dual tower | 7 | Water |
| WATERPARK_OBBY_INFLATABLE_TUBE_V01 | Donut tube, handles, valve | 8 | Bob |
| WATERPARK_DIVING_PLATFORM_V01 | Two-tier tower with mid-level board | 9 | Board flex |
| WATERPARK_DIVING_HIGH_BOARD_V01 | High-dive board and top deck | 9 | Board flex |

### OBBY

| Asset ID | Asset | Page | Moves |
|---|---|---|---|
| WATERPARK_OBBY_TRAMPOLINE_CIRCULAR_V01 | Circular trampoline: 8-panel blue and yellow collar, 4 chains, handles, ladder | 10 | Bob |
| WATERPARK_OBBY_TRAMPOLINE_OCTAGONAL_V01 | Octagonal trampoline: 8 straight collar sections, 4 chains, handles, ladder | 12 | Bob |
| WATERPARK_OBBY_JUMP_MAT_V01 | Black jump mat with spring clips, round and octagonal | 13 | Compress |
| WATERPARK_OBBY_LOGS_STONES_V01 | Assembled log and stone course | 13 | |
| WATERPARK_OBBY_FLOATING_LOG_V01 | Rope-tethered floating log | 13 | Bob, tilt |
| WATERPARK_OBBY_STEPPING_STONE_V01 | Stepping stones, 3 shapes | 13 | |
| WATERPARK_OBBY_LILY_PAD_V01 | Plain lily pad | 13 | Bob |
| WATERPARK_OBBY_CARGO_NET_V01 | A-frame, timber supports, rope net | 14 | |

### SOCIAL_ZONES

| Asset ID | Asset | Page | Moves |
|---|---|---|---|
| WATERPARK_DOCK_FISHING_PLATFORM_V01 | Fishing dock, rope rails, bollards, barrel | 15 | |
| WATERPARK_DOCK_LADDER_V01 | Dock ladder | 15 | |
| WATERPARK_DOCK_FISHING_GEAR_V01 | Assembled gear set | 16 | |
| WATERPARK_DOCK_FISHING_ROD_V01 | Bent rod, teal reel, line, red and white bobber, hook | 16 | Reel, bobber |
| WATERPARK_DOCK_TACKLE_BOX_V01 | Red tackle box, grey corners and latches | 16 | Lid |
| WATERPARK_DOCK_FISH_BUCKET_V01 | Metal bucket, rope handle, blue fish | 16 | Fish |
| WATERPARK_DOCK_CRATE_V01 | Planked crate, riveted metal corners | 15 | Lid |
| WATERPARK_SHOP_SNACKS_V01 | Snacks shop: teal steel frame, wall panels, corrugated teal and coral roof, doors, rear ladder, pipes | 18 | Doors |
| WATERPARK_SHOP_SNACKS_SIGN_V01 | Yellow SNACKS sign with bulbs and struts | 18 | Bulb glow |
| WATERPARK_SHOP_SNACKS_AWNING_V01 | Striped scalloped awning | 18 | |
| WATERPARK_SHOP_SNACKS_AIRCON_V01 | Roof air-conditioning unit and duct | 18 | Fan |
| WATERPARK_SHOP_SNACKS_COUNTER_V01 | Counter, food case, till, sauces, drinks machines, menu boards; taco, burger, drink | 18 | |
| WATERPARK_SOCIAL_PICNIC_BENCH_V01 | Picnic table with benches and tableware | 19 | |
| WATERPARK_SOCIAL_BENCH_V01 | Bench with a back | 20 | |
| WATERPARK_CAMPFIRE_SET_V01 | Fire pit, logs, flame, marshmallow sticks | 20 | Flame |
| WATERPARK_CAMPFIRE_SEAT_LOG_V01 | Seating log | 20 | |

### INTERACTIVE_OBJECTS

| Asset ID | Asset | Page | Moves |
|---|---|---|---|
| WATERPARK_BUBBLE_CANNON_TARGET_V01 | Assembled cannon and target set | 20 | |
| WATERPARK_BUBBLE_PEDESTAL_V01 | Rotating pedestal and yoke | 20 | Yaw |
| WATERPARK_BUBBLE_BARREL_V01 | Barrel, gauge, handles | 20 | Pitch |
| WATERPARK_BUBBLE_TARGET_RING_V01 | Floating star-topped target | 20 | Bob |
| WATERPARK_BUBBLE_PROJECTILE_V01 | Bubble projectile | 21 | Flight |
| WATERPARK_TECH_JETPACK_STATION_V01 | Assembled station and base | 21 | |
| WATERPARK_TECH_LAUNCH_PAD_V01 | Launch pad, cyan and magenta rings | 21 | Ring pulse |
| WATERPARK_TECH_FUEL_CONSOLE_V01 | Console and screen | 21 | Screen |
| WATERPARK_TECH_CHARGING_ARM_V01 | Robotic arm and jetpack unit | 21 | 3 joints |
| WATERPARK_TECH_FUEL_INDICATOR_V01 | Crystal fuel cell and hoses | 21 | Fuel level |

### ENVIRONMENT

| Asset ID | Asset | Page | Moves |
|---|---|---|---|
| WATERPARK_ENV_ISLAND_BASE_V01 | Main terrain, roots, underside crystals | 22 | |
| WATERPARK_ENV_CLIFF_TIER_V01 | Tiered cliff modules | 22 | |
| WATERPARK_ENV_PATH_GRASS_V01 | Studded grass tile with curved path | 23 | |
| WATERPARK_ENV_GRASS_TILE_V01 | Plain studded grass tile | 23 | |
| WATERPARK_ENV_PATH_STONE_V01 | Curved and straight path stones | 23 | |
| WATERPARK_ENV_CRYSTALS_ROCKS_V01 | Assembled cliff rock with crystals | 24 | |
| WATERPARK_ENV_ROCK_V01 | Rock modules, 4 shapes | 24 | |

### DECORATION

| Asset ID | Asset | Page | Moves |
|---|---|---|---|
| WATERPARK_ENV_TREES_FLORA_V01 | Assembled flora set | 24 | |
| WATERPARK_ENV_TREE_V01 | Tree, 2 sizes | 24 | |
| WATERPARK_ENV_BUSH_V01 | Bush | 24 | |
| WATERPARK_ENV_FLOWERS_V01 | Flower cluster | 24 | |
| WATERPARK_ENV_VINE_V01 | Hanging vine | 23 | |
| WATERPARK_ENV_CRYSTAL_CYAN_V01 | Cyan crystal cluster | 24 | |
| WATERPARK_ENV_CRYSTAL_MAGENTA_V01 | Magenta crystal cluster | 24 | |
| WATERPARK_ENV_PROPS_SET_V01 | Assembled park props | 23 | |
| WATERPARK_ENV_SIGNBOARD_V01 | Slide, Dock and Bridge sign | 23 | |
| WATERPARK_ENV_FENCE_V01 | Wooden fence | 23 | |
| WATERPARK_ENV_LANTERN_POST_V01 | Lantern post | 23 | Sway |
| WATERPARK_ENV_LILY_FLOWER_V01 | Lily pad with flower | 23 | Bob |
| WATERPARK_ENV_SKY_DECOR_V01 | Assembled sky set | 25 | |
| WATERPARK_ENV_MINI_ISLAND_V01 | Distant floating island | 25 | Drift |
| WATERPARK_ENV_CLOUD_V01 | Cloud | 25 | Drift |

ANIMATION_RIGS holds the controls for every moving part. COLLISION_MESHES holds one simple collider per asset, named with the same ID plus `_COL`.
Assembled sets reuse the individual parts; they are not modelled twice.

## 3. Style rules

- **Shape:** chunky blocks with bevelled edges. Smooth, rounded forms only for slides, inflatables, the cannon and clouds.
- **Studs:** one shared stud shape, at one spacing for terrain and one for props. Real geometry, not a texture.
- **Colours, sampled from the PDF before modelling:** warm wood, teal trim, gold brackets, grey stone, bright green grass, turquoise water, cyan and magenta crystals, yellow and orange accents.
- **Materials:** a small shared set, so every asset looks like the same game.
- **Trees and rocks:** faceted as drawn in the PDF, with studs added on grass, moss and bases.

## 4. Size and geometry targets

These are starting targets, checked against your existing world models before modelling starts.

| Item | Target |
|---|---|
| Scale | 1 Blender unit = 1 Roblox stud |
| Main island | About 400 studs across (raised from 240 on 2026-12-23 so players can explore) |
| Empty explorable places | Cave behind the waterfall, clifftop, lookout hill, lower cliff ledge, grove hill, south-east overlook, lake islet, south shore. Kept empty for hidden content later |
| Any single mesh | Under 20,000 triangles |
| Large structures (bridge, towers) | 8,000 to 15,000 triangles in total |
| Medium props | 1,500 to 5,000 |
| Small props | 200 to 1,500 |
| Terrain | Split into sections, each under the single-mesh limit |

## 5. Production stages

| Stage | Work | You check |
|---|---|---|
| 0 | Project folders, palette, shared stud, materials | |
| 1 | Grey block-out of the whole island, plus one finished asset: the A-frame water wheel | **Layout, scale and style** |
| 2 | Terrain, cliffs, river, waterfalls | Island render |
| 3 | Bridges and water wheels | Sheets and render |
| 4 | Slides, diving, tube | Sheets and render |
| 5 | Obstacle course | Sheets and render |
| 6 | Dock, snacks, picnic, campfire | Sheets and render |
| 7 | Cannon and jetpack station | Sheets and render |
| 8 | Plants, crystals, props, sky | Sheets and render |
| 9 | Animation of every moving part | Preview videos |
| 10 | Full island assembly, optimisation, colliders | Final renders |
| 11 | FBX exports, textures, registry, guides | Final files |

Each asset is modelled first, then its sheets are rendered from that model. This swaps steps 5 and 6 of the brief, and guarantees all eight views match.

### Reference sheets

Per asset: one labelled eight-view sheet, plus close-up sheets for studs, joints, materials, moving parts and detachable pieces where the asset has them. All rendered in Blender with the same neutral background and lighting.

### Animation in Blender

Spin, bob, tilt, compress, sway, arm movement, ring pulse, water flow, flame, mist, splashes and bubbles are animated or previewed in Blender. Water flow, particles, lights and glow do not carry over in an FBX file; the documentation will list the Roblox feature that replaces each one.

## 6. On hold because of "all in Blender"

- Importing into Roblox Studio and testing there.
- Luau scripts for fishing, buffs, cannon scoring, jetpack fuel, trampoline launch and slide movement.

FBX files, colliders, pivots, the asset registry and written import guides are still included. Nothing will be described as working in Studio until it has been tested there.

## 7. Delivery

Folder: `C:\Users\Krishive\Downloads\Brainrot Models\Floating_Waterpark_Project\`, using the structure in the brief. Existing world files are not changed.
