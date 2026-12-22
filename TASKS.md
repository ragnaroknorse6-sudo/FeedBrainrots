

## Sky Bow model + archer pose (2026-12-22)
- Done: FantasyBow replaces the placeholder Sky Bow. Left hand carries it at the side; right arm is free until the draw, then solved onto the string (Weapons/BowRig, ArmSolver). Numbers in Config.SkyBow. Playtested solo.
- The arrow was lengthened in the Studio template too: save the place. studio_setup.luau not re-run since that edit.
- TODO: two-client test; cables do not bend with the limbs; about 48k triangles.
## Bow quiver + draw animation (2026-12-21)
- Done: WeaponService wears ServerStorage.ArcherQuiver (RootPart at torso centre, welded to UpperTorso) while the Sky Bow is held. Client DrawAnim plays the draw (reach over left shoulder at Grab, arrow copy in LeftHand, hold at Aim). Config.Weapons.Quiver/DrawAnimation. KeyframeSequence ServerStorage.BowDrawAnim built in Studio.
- TODO: import ArcherQuiver_Backpack.fbx (needs an approved upload folder) and build ServerStorage.ArcherQuiver; publish BowDrawAnim and put its id in Config.Weapons.DrawAnimation.AnimationId.
## Capsule bag + egg hatching (2026-12-21)
- Delivered capsules go to a saved bag (Config.Hatch.MaxCapsules), not opened. Equip/unequip from the bar (click or 1-9); shown in hand.
- Use an incubator (3 beside CollectPad) with a capsule equipped: it opens, egg incubates for Config.Hatch.HatchSeconds[rarity]; use again when ready to hatch.
- Schema v4 (capsules, incubators). New: HatchService, ItemController, Config/Hatch, remote ItemAction.
- Capsule model is built from parts (no FBX: no Blender here). Egg is a simple sphere. TODO: import real FBX, tune incubator offsets in Studio.

## Arena paths, ponds, fish (2026-12-21)
- Done: PathKit + Fish imported; `assets/world/paths_setup.luau` builds brick paths (curved ring, 4 rows, patterns per 48 studs, star medallions, kerb trim, gap grass, leaf nodes), plaza, edge-pond bridges/planting/fish. Config in `Config.World.Paths/Ponds`. `PondController` animates fish + splashes.
- Rebuild: copy paths_setup.luau to src/shared/TmpPathsBuild.luau, require a clone via execute_luau (Edit), delete it. Rerun after studio_setup/scenery_setup.
- TODO: ~52k path instances (check mobile fps; thin via Paths.GapGrass/EdgeSpacing/KerbLength); fish leap splash not yet seen on screen; inner wedge ponds removed on request (user will ask to add back); rim pools scaled 1.7x in place (rerun scenery_setup uses Config radius 34).

## Hub leaderboard (2026-12-21)
- Done: 3D board imported and placed beside the spin stage (assets/world/leaderboard; Workspace.Leaderboard, tag Leaderboard). LeaderboardService (OrderedDataStore Config.Leaderboard.StoreName, cash per sec) publishes every 60 s, redraws rows every 20 s, merges live server scores with the store. Math/Leaderboard + spec (4 pass). Verified in a playtest: row 1 showed the player, name, avatar and $41.3M/s.
- TODO: other boards (most steals this week, rebirths, pops, fastest players) and the Monday weekly reset with top 100 rewards; Master Thief title (6.6f). Board is one stat; add more boards by cloning the model and adding a StatAttribute per board in Config.

## HD path kit (2026-12-21)
- Done: plaza gap fixed (rings end on rim, spokes start there). `assets/world/paths/build_path_kit_hd.py` -> PathKitHD.fbx (smooth beveled bricks/kerb/stepping stones, curved blade grass, cupped flowers, lathe mushrooms/posts, neon arrow/star inlays). paths_setup.luau now uses it (KitName PathKitHD): kerb mesh, neon sections, stepping stones at bridge ends, double-sided leaves.
- TODO (user): import PathKitHD.fbx via Home > Import 3D (name PathKitHD, Add to Workspace). Then rebuild (see rebuild note above) and check fps; tris: brick/kerb 300, tuft 280, flower 560.
- 3D designs (2026-12-21): patterns use Config.World.Paths.DesignColors/Rainbow, design bricks raised by Paths.Raise; medallion is layered (rays, top star, gems, neon heart); new Motif + Rainbow styles; paths_setup falls back to old PathKit pieces until PathKitHD is imported. Built with the old kit.

## UI kit (2026-12-21)
- Done: `assets/ui/build_ui_kit.py` (Blender 5.3 headless) renders 70 transparent PNGs to `assets/ui/png` (buttons x default/hover/pressed, HUD, frame, tabs, card, hotbar, 21 icons, popups). `src/client/UI/ButtonFx.luau` + `Config.UiFx` give tap/hover/press/idle/pop/shake/panel animations.
- TODO (user): upload PNGs as Images, put ids in Config; then `ButtonFx.bind(btn)` (set attrs ImageDefault/ImageHover/ImagePressed). Dynamic text (cash, XP, prices, tab names) is not baked: overlay TextLabels. Art is first pass: food/creature thumbnails and wrench/taco glyphs are simple shapes.

## Playtest: bubbles, camera, capsule (2026-12-21)
- Works: bubbles spawn/rise; real blaster shot pops (server hit, BubblePopped, CapsuleSpawned); capsule parachutes and lands; pickup slows walk 16->13.6; delivery to CollectPad adds to bag + toast; key 1 equips capsule; incubator opens it ("Common egg hatching 0:30").
- BUG: bubbles hover ~206 studs above ground (RiseHeight 120 + nozzle height) but blaster Range 150 -> unreachable from ground.
- BUG: client removes a bubble on a predicted hit even when the server rejects the shot (no bubbleId) -> ghost pops.
- BUG: player kicked mid-session "data was opened on another server" (ProfileStore session lock) -> egg lost.
- BUG: camera floor clamp pulls camera inside the character when looking steeply up (aiming at bubbles).
- UI: HUD title shows "Label" before data loads; "Next wave"/"SP"/"Speed" labels overlap; capsule bag slot overlaps tank bar; no visible egg/timer on incubators from outside.
- Asset 203785492 fails: wrong asset type.

## Playtest 2: other mechanics (2026-12-21)
- Fixed: jetpack only slowed falls (gravity beat the easing) -> now climbs; camera floor clamp lifts the eye instead of sliding into the character; SP/Speed HUD moved under the wave countdown; cash counter shows $0 before load (was "Label"); creature sell prices abbreviated, "Not sold" greyed, close (X) button; owned free items read "Owned"; capsule bag raised clear of charge/fuel bars.
- Works: shop buy/equip trail + jetpack, trail renders, Sky Bow draw/fire, selling (with confirm), treadmill SP, launch pads launch, capsule carry/deliver/equip/incubate, egg + countdown billboard.
- Not a bug: "ghost pops" were bubbles fading after HoverTime.
- ProfileStore kick "data opened on another server" (twice): see Stabilisation pass below. Treadmill doesn't hold the player (design). Launch flight with no steering ends in the void. Not tested: hatch completion (Studio closed mid-wait), steal (needs 2 players), speed tier purchase (needs 50 SP).

## Environment pass (Studio + Config.Scenery)
- Applied: IBL scales, ShadowSoftness 0.65, exposure/contrast grade, Atmosphere height fog (Density .33, Offset .12, Haze .6), Bloom 0.7/thr 1.25, SunRays 0.2, soft mist/spray emitters, PointLight on 48 LanternGlass.
- Not possible in Roblox: displacement/triplanar, GTAO, PCSS, flow-map water, volumetric rays, instanced wind foliage (no engine support). Set Lighting.Technology=Future by hand (not scriptable).

## Stabilisation pass (2026-12-21)
- DataMockInStudio: already false since 826a22e. Only DataService reads it (Studio only). Playtests now use the real DataStore.
- BubblePath.spec: the TEST was wrong. It pinned Config.Bubbles.Path to 120 and 6, but the tuning is deliberately 40 and 30 (B2 tuning). Spec updated to 40 and 30. Better long term: don't pin tuning numbers in specs.
- Pricing.spec: the TEST was wrong. Pricing.roundSig rounds to 3 figures (Config.Pricing.SigFigs), so 100 x 5000 x 3^5 = 121.5M prices at 122M. Spec updated.
- Studio still shows both failures because Rojo is not connected (the place holds old copies). Run `rojo serve`, click Connect in the Rojo plugin, then rerun RunTests: expect 141 pass.
- ProfileStore kick. Two causes, one fixed:
  - Real, fixed: DataService's OnSessionEnd handler kicked on our OWN release too. Players are still in Players during PlayerRemoving and BindToClose, so every leave and shutdown ran Kick("opened on another server"). It now kicks only when the profile is still tracked (lock taken by another server) and logs a warning.
  - Not a code bug: a genuine lock steal. ProfileStore asks the old server to end its session when the same UserId starts a session elsewhere (second Studio window or playtest, the live published game, a lingering earlier playtest). The old server then kicks. This CAN happen live: one account on two servers (rejoin before the save lands, two devices). The kick is correct there; it stops duplicated creatures.
  - Cannot be proved from the logs which one hit the Studio playtests. If it recurs mid-play, look for the new "[DataService] session for <id> was taken by another server" warning and check for a second Studio or live session on the same account.
- Studio tests still UNVERIFIED: B1 generator-per-arena binding; hatch completion; steal (needs 2 players); speed tier purchase (needs 50 SP); Feed (ThrowFood, XP); real Robux purchase (product ids all 0); leaderboard other boards; UI kit art (PNGs not uploaded); the DataService kick fix (needs a leave and rejoin playtest); Scenery lighting tweak look.
