

## Sky Bow model + archer pose (2026-12-22)
- Done: FantasyBow replaces the placeholder Sky Bow. Left hand carries it at the side; right arm is free until the draw, then solved onto the string (Weapons/BowRig, ArmSolver). Numbers in Config.SkyBow. Playtested solo.
- The arrow was lengthened in the Studio template too: save the place. studio_setup.luau not re-run since that edit.
- TODO: two-client test; cables do not bend with the limbs; about 48k triangles.
## Bow quiver + arrow grab (2026-12-22)
- Done: ServerStorage.ArcherQuiver (asset 96653887700913, built by assets/weapons/quiver/quiver_setup.luau) is worn while the Sky Bow is held. Each draw starts with the right hand taking an arrow from it (Config.SkyBow.Fetch, in Weapons/BowRig), for every player. Playtested solo. No animation asset: the old DrawAnim is gone.
- Save the place: the quiver template lives only in Studio. Colours are guessed from material names (source textures missing).
- TODO: two-client test; quiver overlaps the parachute pack if the bow is held during the drop.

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

## Sun brightness pass (2026-12-22)
- Config.Scenery + place: exposure -0.25, bloom 0.2/18/2.2, sun rays 0.035, sun size 11, blue Atmosphere with Haze 0, DepthOfField far 0.15, deeper grade.
- White screenshots: Windows HDR is on (SDR white 260 nits); captures clip at about 1.7x, UI included.
- 24 stray post effects sit directly in Workspace; they have no visible effect. Not removed.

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
- Hand clench (Sky Bow): `Weapons/Clench` swaps an R15 hand for a fist from ReplicatedStorage.Fists (built by `assets/characters/fist_setup.luau`, sizes in `Config/Clench`). Bow hand closed while held, string hand closed while drawing. Playtested solo; not tested with 2 clients. Place must be saved to keep the fists.
- Weapon equip move (Sky Bow, GILL-O-WATT): owned weapons and the quiver are worn on the body (`WeaponService.wear`, `Worn_<id>` models); `Weapons/EquipMove` plays reach, grab, pull, settle; numbers in `Config/Equip`. Shooting cuts it short. Playtested solo; not tested with 2 clients, skins changed mid-game, or buying the bow mid-game. Put-away: `Weapons/StowMove` + `StowController` (cut short by a draw, re-equip or another right-hand tool).
- Quiver pack at 0.62 size and leaning 22 degrees on its own; new straps lie on the chest and shoulders and are stretched to each body (`fitQuiver`). Blaster scale 0.5 with its original texture; its back is a closed hide plus six hinged scales with Godzilla-style plates that ripple, jolt on a shot and bristle (`Config/GillOWatt`). Meshes come from `assets/weapons/build_meshes.luau`.
- Sky Bow aims at the pointer whatever the body does (jetpack, run, fall); in first person the straight left arm reaches across to it, on the right (`Hands.FirstAim`, `FirstArm`); the right arm is hidden. The string is two straight rods (`Config.SkyBow.String`). BowRig keeps only one grip weld on (Roblox makes a second on the right hand). A held weapon that gets destroyed is given back. Not tested: 2 clients, touch, other body shapes.
- Do not add then delete folders under `src` while `rojo serve` runs: Rojo 7.7.1 crashes.
- Fixed: the weapon held at spawn could vanish (no grip weld, so it fell out of the world). `WeaponService.secureGrip` checks every equip for the weld and retries.
- Main world preview (`world_preview/`, local copy `MainWorldPreview.rbxl`): draft grass, light, pond and waterfall water, particles and textured rock on a separate copy; the real place is unchanged. Bricks fused, all plants and full grass kept; 41 to 51 fps while moving in Studio (was 39). Not checked: swimming in the ponds, 2 players, phones.
- Real game: grass on all islands, pond water physics and new falls (server/World/WorldDress, Config.PondWater). Undo in Edit mode: `require(game.ServerScriptService.Server.World.WorldDress:Clone()).undo()`. Playtested solo (swim, falls, floating islands, 57 fps); not on phones or with two players. Next: full map texture pass with the Blender skills.
- All 24 bases cleared of grass, trees, bushes, stones and path plants (server/World/BaseClear, Config.PondWater.Build). Undo in Edit mode, before WorldDress.undo: `require(game.ServerScriptService.Server.World.BaseClear:Clone()).undo()`.
- Blender pass, all 48 floating islands (types A and B): textured rock, leaf-card trees, turf edge, soil, ivy, notches for the falls, pools dug clear of the ground (assets/world/islands/refine_island.py, kits in ServerStorage.IslandKits, swap by server/World/IslandDress, Config.PondWater.Build.IslandPools). Undo in Edit mode: `require(game.ServerScriptService.Server.World.IslandDress:Clone()).undoAll()`, then WorldDress undo and apply so its grass follows. Playtested solo.
- Blender pass, the 3 arena islands: same treatment as the floating ones (refine_island.py `Main`, assets/world/islands/bases.json keeps each arena's plants out of its 8 bases), turf edge fitted to the terrain's rim, notches at the 4 falls. Undo in Edit mode: `undo("Arena1")`, `undo("Arena2")`, `undo("Arena3")` in server/World/IslandDress; undo these before BaseClear.undo(). Playtested solo.
- Blender pass, the hub island: the arenas' island at the hub's size (refine_island.py `Hub`), all plants kept, turf tucked over the terrain's edge, notches at its 4 falls. `apply("Hub")` / `undo("Hub")` in server/World/IslandDress. Run `WorldDress.addLedges()` after either (the old slabs lay across the hub's ponds; rebuilt 2026-12-22). Playtested solo; frame rate to be rechecked with other programs closed (44-57 fps with the hub shown or hidden alike).

## Mutations, combos, rebirth, food shop (2026-12-22)
- Done: 2.11a-c, 2.12a, 2.13a-b, plus a Food shop tab and saved food (see PLAN.md). 161 tests pass. Playtested solo on a throwaway save (`DataMockInStudio`, set back to false).
- Fixed: grown creatures were hard to feed (hit area did not scale); `Feed.spec` aimed past the throw's reach.
- Debug panel: Give Ice Creams / Hot Sauces, Force next mutation.
- TODO: two-client test (looks, announcements, rebirth during a steal); food kept after a rejoin on a real save; phone layout of the Rebirth panel and shop tabs; exclusive creature for rebirth 3; balance of the Secret (20M/s at level 1); announcement banner overlaps the wave countdown; walk out of the gate and check your own sign shows its text (it looked blank in one screenshot, and rebirth titles go there).
- Next mechanics: 6.4 gifts, 6.5 quests, 4.4 index.

## Login calendar and offline cash (2026-12-22)
- Code done: 6.1a-c, 6.2a-b, the 2x cash boost (day 5), login Gems, one-use Robux purchases (`Config.Monetization.Consumables`). 171 unit tests pass (run in Edit mode).
- Debug panel: Next login day, Miss a login day, Away for 3 h.
- Playtested solo on a throwaway save: all 7 days, repeat claims, missed day, full base, offline pay and caps, simulated receipts (grant, refund, replay), both panels on an iPhone 13 size.
- TODO: rejoin on a real save (offline cash, streak); tap the X on a real phone (it sits in the top-bar area); real Robux purchase; Robux products for 10 and 25 R$; day-7 creature (6.1d).
- Save version is 9: a live server on an older build refuses a version 9 save, so publish before playing live.

## Spin wheel (2026-12-22)
- Code done: 6.3b-c. 175 unit tests pass (run in Edit mode). Debug panel: Earn a free spin.
- Playtested solo on a throwaway save: all 8 prizes, landing, spam, no spins, full base, full food, simulated receipt and replay, Extra Spin hidden and refused when restricted (set by hand), calendar claim through `RewardService`, panel at iPhone 13 size.
- TODO: phone HUD pass (Rebirth button cut off at the bottom, left buttons sit where the thumbstick goes, toasts cover the cash counter); real hour of play and rejoin; 15 R$ product; wheel art (6.3a); test a restricted region in Test > Player Emulator and declare paid random items in the maturity questionnaire; odds and prizes are placeholders to balance.

## Bug fixes: ledges, growing pets, parachute, fences (2026-12-22)
- Island ledges: the grass lip hung past the solid ground (up to 60 studs beside the arena ponds). `WorldDress.addLedges()` puts slabs under it (`Config.PondWater.Build.Ledge`, `workspace.WorldDress.Ledges`). Run in Edit mode on the arenas and hub; SAVE THE PLACE to keep it. `apply()` now does it too. Left: up to 5 studs at drooping tips; big floating islands still have up to about 10 at their rims.
- Pets no longer break when they grow: clients scale their own copy (RoamController, from the `Level` attribute); GrowthService must never call ScaleTo on a roaming creature. The server scales it only when a thief takes it.
- Parachute: a wedged flight ends after 0.25 s, one inside an island is lifted onto it, and the server backstop is 600 s (was 150, shorter than a long glide).
- Jetpack: client-only invisible walls on every base's fence, open only to that base's owner (`FenceController`, `Config.Jetpack.Fence`), off during launch pad flights.
- Playtested solo on a throwaway save. Not tested: 2 clients (seeing others' pets grow, stealing a pet that grew this session), phones, a real jetpack burn at the fence (crossings were simulated).
- Arena ponds moved 12 studs in (`Config.PondWater.Build.PondInset`, `tuck` and `shore` in WorldDress), so the falls run down the cliff and mark the edge. Map change: SAVE THE PLACE. Moved values are restored by `undo()`. Left: one tree per arena stands at the water's edge, and the grass mesh pokes through the ponds like reeds.
- Base launch pads work only for the base's owner (`LaunchPads.canUse`, checked on client and server); hub pads and empty bases' pads work for everyone. Not tested with 2 clients.

## Playtime gifts (2026-12-22)
- Code done: 6.4a. `GiftService`, `GiftController`, `Config/Gifts`, `Math/Gifts` + spec. Debug panel: Skip to next gift.
- Playtested solo on a throwaway save: all 6 gifts, early, double and malformed claims refused, bar, panel by mouse.
- Play time is per session (not saved), as designed: a rejoin restarts the gifts, so the early ones are small. Rewards are placeholders to balance.
- TODO: phone layout, two clients, full base or food bag at claim time.
- Next mechanics: see the newest section below.

## Quests (2026-12-22)
- Code done: 6.5a-c. `QuestEvents` (event bus), `QuestService`, `QuestController`, `Config/Quests` (20 daily, 10 weekly), `Math/Quests` + spec. No save version change (the fields existed). Debug panel: Finish all quests, New daily / weekly quests.
- Playtested solo on a throwaway save: rolls, pops, feeding, level-ups, cash collecting, Speed Points, play time, spins, boss hits, single claims, panel by mouse.
- Not tested: Steal and Defend quests (2 clients), Hatch and Deliver by hand, a real midnight, a rejoin on a real save, phone layout.
- A finished quest left unclaimed at the reset is lost. Rewards and targets are placeholders to balance.
- Fixed: the boss stood about 200 studs above the hub and lay on its side (`BossService.hubTop` and `buildModel` assumed upright parts). It now stands on the hub's ground; throws from the ground hit it.
- Next mechanics: see the newest section below.

## Creature Index (2026-12-22)
- Code done: 4.4a-c. `IndexService`, `IndexController`, `Config/Index`, `Math/Index` + spec; DataService records every creature and mutation when it is owned (bought, hatched, stolen, stashed, mutated, combo). No save version change (the fields existed). Existing saves are filled in from the creatures owned at join. Debug panel: Find all creatures.
- Playtested solo on a throwaway save: finds, a Golden from feeding, early, double and malformed claims refused, panel by mouse.
- Not tested: a real save, a stolen creature (2 clients), claiming with a full food bag, phone layout.
- Row rewards are placeholders to balance.
- Before a playtest, check Rojo is connected: right after a branch switch Studio ran old code on the REAL save once.

## Creature info card (2026-12-22)
- Code done: 4.5a, 4.5b (Sell, Feed best food). `CreatureCardController`, `CreatureActionService` (took the CreatureAction remote over from PlotService), `FeedService.feedBest`, `Math/Feed.best` + spec, `Config/CreatureCard`.
- Left out: the Move slot button. Creatures roam, so a slot number changes nothing a player can see.
- Playtested solo on a throwaway save: tap with a weapon in hand, food in hand throws instead, feed and level-up, sell with confirm, bad and too-far requests refused.
- Not tested: phone taps and layout, a fully grown creature, a food combo or a thief while the card is open.

## Popups and feedback (2026-12-22)
- Code done: 4.6a (`IncomePopController`: +$ over creatures and the pad every 3 s), 4.6b (confetti and shake), 4.6c (`Effects/StealAlarm`: edge pulse, siren, 3D arrow until the steal ends; replaces the 8 s 2D arrow), 4.6d (`MutationRevealController`). 4.6e toasts already existed.
- `Creatures/CreatureInfo` reads a creature from its model (shared with the info card); `Effects/CameraShake` came out of ComboController.
- NEEDED: a siren sound for `Config.Sounds.StealSiren` (silent placeholder).
- Playtested solo on a throwaway save; the alarm was only simulated. Not tested: a real steal (2 clients), a food combo's shake after the move, phones.
- Studio's screenshot tool does not draw AlwaysOnTop BillboardGuis (LEVEL UP, collect popup): check those by eye.

## Settings and codes (2026-12-23)
- Code done: 4.7a (music, sound effects, low graphics, hide others' announcements; saved) and 4.7b (code box, one use per player, optional end time). No save version change (the fields existed).
- Add codes in `src/server/Data/CodeList.luau`, never in Config: clients can read Config. WELCOME (25 Gems) and TACOTIME (10 Tacos) are samples to replace.
- Music: nothing plays yet. When it is added, give the sound the CollectionService tag "Music" and the switch works.
- Playtested solo on a throwaway save: switches by mouse, a typed code, used, unknown, malformed and flooded requests, particles and sounds off and back on.
- Not tested: settings surviving a rejoin on a real save, a full food bag, phone keyboard and layout.

## All remaining mechanics (2026-12-23)
- Money: `PassService` (6 passes), `BoostService`, `OfferService` (smart offers), Premium bonus, Shop tabs Boosts and Passes, `TelemetryService`. Schema v10.
- Social: `TutorialService` (free first creature, 4 steps), `SocialRewardService` (group gift, friend boost, update log), 5 rotating leaderboards with weekly rewards.
- Running the game: `AdminService` (kick, ban, cash, events), live codes, `WebhookService` (bug reports). Admins: `Config.Events.AdminUserIds`; the owner always is.
- Polish: loading screen (`src/first`), glow, food trail and splat, eat wobble, banner slide, no shadows on low graphics, sound hooks, HUD buttons close other windows.
- RESTART ROJO once: `default.project.json` changed, the loading screen is not in Studio until then.
- Real data: live codes and bans always use the live DataStores, even with `DataMockInStudio`. Leaderboards no longer do.
- Tested solo on a throwaway save, 202/202 unit tests. NOT tested: a real purchase, 2 players (steal, robbed offer, friend boost), kick/ban/unban, phones and the touch Throw button, a sent webhook, weekly reset, tutorial's last step in order.
- Left out: Move slot button, VIP lounge (map work). A ban reaches a player on another server at their next join.
- NEEDED models: Taco (also Lucky Taco, rain), other foods, boss burger, defence items, CroissantinoReale, monthly creature.
- NEEDED ids: 6 passes, all developer products, group, logo, every `Config.Sounds` entry and music, icons and UI kit PNGs, webhook proxy (`src/server/Data/WebhookUrl.luau`).
- NEEDED values: prices, boosts, rewards, odds, limited dates, codes.

## Taco model, 2.6a (2026-12-23)
- Done: assets/food/Taco (build_taco.py, .blend, .fbx, .glb, preview), 1,478 triangles, one 512 texture; copies in Downloads/Brainrot Models/Taco.
- Code done, NOT playtested: Shared/FoodModels.luau makes food for the hand, throws and Taco Rain; a food without a model stays a coloured ball. Lucky Taco uses the same model.
- ON HOLD: made without a reference and not imported. WAITING for the user's taco reference, then rebuild from it. Every model: ask for a reference first.
- After that: import Taco.fbx with the 3D Importer (needs play stopped), put the MeshPart in ReplicatedStorage.FoodModels as Taco, 1.59 studs wide, fold along X; check grip and spin; SAVE THE PLACE.

## Eating + studded taco (2026-12-23)
- Reference: assets/food/FOOD_ITEM_TACO_V02/reference. Replaces the no-reference taco in assets/food/Taco.
- Code done: EatService, EatController, Config/Eat, remote EatFood. F / gamepad B / EAT button. Energy (jetpack fuel) is 0 = off until the user sets it; the speed boost is the existing Config.Speed.Boosts.Taco.
- Approved model: Hunyuan remake (assets/food/FOOD_ITEM_TACO_V02/hy3d/Taco.fbx), imported, in ReplicatedStorage.FoodModels.Taco (place instance, save/publish the place).
- Playtested solo on a throwaway save: hand, F eat (speed boost), throw, Taco Rain spawn. Not tested: phone, gamepad, 2 players, walking onto a rain taco.
- TODO: energy value in Config/Eat (0 = off); licence check for Hunyuan3D before release.

## Floating Waterpark Island (2026-12-23)
- Plan approved: `docs/waterpark/PRODUCTION_PLAN.md` (78 assets, all in Blender; Studio import and Luau on hold).
- Stage 1 done: grey block-out (`Master_Island_BLOCKOUT.blend`) and the finished A-frame water wheel with sheets and spin preview, in `Downloads\Brainrot Models\Floating_Waterpark_Project`.
- Build scripts: `assets/waterpark/` (run with Blender 5.3 in background; the MCP add-on is not needed).
- Enlarged to 400 studs with 8 empty places for hidden content later; old version kept as `Master_Island_BLOCKOUT_240studs.blend`. Fishing dock moved to the calm lower pool.
- Stage 2 done: `Master_Island.blend` (127k triangles of terrain and water), 9 reusable terrain/water pieces plus the island base, sheets, water flow preview. Scripts: `wp_terrain.py`, `build_terrain.py`, `build_modules.py`.
- Not done: FBX export, Roblox import, walking test in Roblox.
- Stage 3 done: 8 bridge assets and `WATERPARK_WATER_WHEEL_V01`; main and log bridges placed in `Master_Island.blend`. Four-way bridge and second wheel are spare variants, not placed. Scripts: `build_bridges.py`, `place_assets.py`.
- Stage 4 done: 8 slide, diving and tube assets. Dual slide tower, diving platform and 4 tubes placed in `Master_Island.blend`; the enclosed-tube tower is a spare variant. Bank beside the waterfall widened so the diving tower can be reached on foot. Scripts: `build_slides.py`, `wp_timber.py`.
- Stage 5 done: 8 obstacle assets (two trampolines, jump mats, logs, stones, lily pads, cargo net) placed on the lake. Script: `build_obby.py`. The mat dip is a two-bone rig, played only when a player lands; `_CLIMB_COL` shapes mark where climb trusses go in Roblox.
- Stage 6 done: 16 social assets (dock, ladder, gear, crate, snacks shop with sign, awning, aircon and counter, picnic table, bench, campfire, seat log) placed on the island. Script: `build_social.py`. Lids, doors and the reel have one-shot actions, stored in their own files and played by script.
- Stage 7 done: 10 assets (bubble cannon pedestal, barrel, target, projectile; jetpack launch pad, console, charging arm, fuel cell; two assembled sets) placed on the island. Script: `build_tech.py`. Cannon tilt limit for the game: -10 to +25 degrees. Aim, tilt and arm-serve moves are one-shot actions kept in their own files.
- Stage 8 done: 16 assets (trees, bush, flowers, vine, crystals, crystal rock, signboard, fence, lantern post, water lily, mini island, cloud, four assembled sets) placed; vines added to the path tile. Script: `build_nature.py`. No grey stand-ins left except the 5-stud scale figures.
- Stage 8 fixes: cave path headroom, dock bucket moved off the walkway, clifftop tree clear of the waterfall rocks, vines hang in front of the cliffs.
- Stage 9 done: 39 looping clips in `05_Animations/Moving_Parts`, one labelled reel, one island film. Waterfall mist and splash added; lower dock crates stay shut; moving parts listed in ANIMATION_RIGS. Scripts: `render_motion.py`, `render_reel.py`.
- Stage 10 done: island is 454k triangles (was 493k), 202 collision shapes. Lake and river floor, cliff rocks, stairs, water wheel, tower roof and awning now have collision. Build order: `build_*.py`, then `optimise_assets.py`, then `build_terrain.py`. Not tested in Roblox yet.
- Stage 11 done: 78 asset FBX files, 8 island FBX files, 40 animation rigs, palette textures, asset list, import guides, Studio setup script. All reopened and checked in Blender.
- Waterpark import tested in a blank place (`06_Roblox_Studio/Models/Waterpark_Import_Test.rbxl`), 2026-12-23: all 926 pieces match, walking and slides work. Fixed in the setup script: cut-off long names, hard edge on the fading waterfalls. Uploaded 902 meshes and 23 images.
- Waterpark visual upgrade done in the test place, 2026-12-23: real grass, new lighting, moving water, waterfalls, wind, splashes, sound. Tables, numbers and scripts: `docs/waterpark/VISUAL_UPGRADE.md`.
- Waterpark made bigger in the test place, 2026-12-23: 600 × 558 studs, nine empty plots, main-world grass, coloured tile roads, clear terrain water, under-water lights, new falls. Details: `docs/waterpark/VISUAL_UPGRADE.md`. Open: phone memory, studs on obstacle stones and wheel.
- Waterpark studs removed everywhere, 2026-12-23: 71 meshes re-imported in place, metal bolts kept (not on the wheel). Wheel, stones, dock, bridge, diving board and tubes checked in play, place saved.
- Waterpark graphics and water physics, 2026-12-23: stronger sun and colour, deeper blue water with bigger waves, currents, real tubes, sinking pads, climbing out at banks, bigger splashes, lookout hill closed underneath. Tested in the test place at 60 fps, saved. Phones and several players together not tested.
- Waterpark added to the main world, 2026-12-23: `Workspace.Waterpark`, middle at (0, 40, 1900), south of the hub, with a launch pad. Code: `Config/Waterpark`, `Util/WaterparkFlow`, `WaterparkService`, `WaterparkController`. Its wind and water look switch on only near it. Slides, currents, tubes, pad and speed check tested; saved, not published. Main world before it: version 301. Paste big things in small pieces (one big paste dropped the shared session).
- Waterpark next: Roblox's route-finder needs a jump to cross the bridges (matters for creatures, not players). Not tested: animation rigs, phones. Gameplay scripts not started.

## Arched gazebo bridge and bigger ponds (2026-12-23)
- All 12 arena ponds: radius 51 to 60, turned to follow the island's edge, gap filled with rock and ground, plank bridge replaced by the arched gazebo bridge.
- Model and scripts: `assets/waterpark/bridge/` (README has rebuild and import steps); copies in `Downloads\Brainrot Models\ArchedBridge`. Template in Studio: `ServerStorage.ArchedBridge`.
- Code: `World/PondUpgrade`, `World/ArchedBridge` (+Data), `Config/ArchedBridge`, `Config/PondWater.Upgrade`, `BridgeController` (lanterns 18:00 to 6:30, bunting sway).
- `WorldDress.apply()` would undo the ponds: run PondUpgrade after it.
- Playtested solo on a throwaway save: walked across two bridges, railings hold, lanterns light at night, bunting sways. No holes in any pond.
- Not tested: phones, 2 clients, walking the other ten bridges.

## Food models (2026-12-23)
- Golden Burger, Ice Cream, Hot Sauce, Bread Crumb built (assets/food/*_V01, FBX in assets/food/bulk_import). Config.Feed.Models set. Imported, in ReplicatedStorage.FoodModels, seen textured in play (save the place). Hot Sauce label hides the S from an angle. REMIND the user: sort foods into tiers.

## Meals and food packs (2026-12-23)
- Timed food passives on creatures (Math/Meal, Config.Foods[..].meal, Config.Feed.Meal; save v11), new cash prices, shop packs of 1/5/25/50, food picker on the creature card. Not playtested yet.
- Shop Food tab hidden (Config.Feed.Shop.ShowTab = false): food is to be sold on the island being built. BuyFood remote and packs 1/5/25/50 stay for its stalls.

## Inventory (2026-12-23)
- Inventory panel (InventoryController, Config.Inventory, Math/Inventory): owned items by category, equip/hold there; the Shop only sells. Jetpacks can be chosen or taken off (cosmetics.jetpack, save v12). Not playtested yet.
- Speed tiers already reached can no longer be bought (server refuses, card says "Reached"). Still open: BuyFood needs a distance check once the island stalls exist.
- Inventory playtested solo (hold, equip, unequip, jetpack switch, unowned equip refused, panels close each other). Not tested: phone, skins, owned passes.
- Two-player steal test passed (StudioTestService:ExecuteMultiplayerTestAsync, mock saves): protection, alert, Chill slow (9.6 -> 6.72), delivery, owner touch, revenge steal, base cooldown, 25 s timer, thief quitting. The teleport hole it found is fixed: SpeedService.verify budgets all travel (walk, burst, flight), only SpeedService.teleported skips it, and a carrier who jumps drops the item. Any new server teleport must call SpeedService.teleported.
- Economy check (simulated; no rebirths, steals, quests or passes in the model). Early game fine. Problems: (1) the secret recipe costs $100M (or one R$25 burger) for $20M/s; (2) glowing Legendary/Mythic bubbles are too common, about 46 per hour per arena; (3) food XP is priced flat, so growing rare creatures costs almost nothing. Changed: recipe works only on a Mythic; Legendary 1.8 -> 0.18, Mythic 0.19 -> 0.018, Secret 0.01 -> 0.002 (rest to Common, Uncommon, Rare; Epic same); feedXpMult lower from Uncommon up.
- Phone check (Studio's iPhone 7 and Galaxy A06 views, landscape): screens up to 500 px high use Config.CompactHud (CompactHudController). Creature card and weapon taps use UI/TouchTap. Open: Shop is cramped on phones (redesign later). Not tested: a real phone, tablets, bow, hotbar overlap.

## Mechanics pass (2026-12-23)
- Solo playtest passed: dying or falling into the void with a capsule, delivery, incubator, a full 5 min hatch, rebirth, launch flight, bow shot and flight buttons on a phone.
- Fixed: the server ends a flight that stops sinking (Config.Drop.ServerCheck), so a faked launch no longer gives the flight speed limit for 10 minutes. On phones the item hotbar hides while a window is open (UI/Hotbar; it took the taps on REBIRTH), Rebirth text is readable, messages sit above the cash.
- Next: two-client checks (stealing a grown pet, launch pads of other bases, looks), food combo or thief while the creature card is open, claiming with a full food bag.
- Decided by the user: an unsteered launch flight may end in the clouds and respawn at home. Keep it.
- Paid or won food (Starter Pack, Lucky Food, boss pack) now goes over the 100 limit instead of being lost (`overCap`). A boss creature goes to the stash if the base is full. Gifts and other claims wait until there is room.
- A carried stolen creature shrinks to Config.Steal.MaxCarryScale and rides fully above the head (a grown one hid the thief's view); full size again at home. Two-client test passed: the owner's card closes on a steal, others see grown pets at size, a raider can't use the owner's launch pad.
- Passed: a food combo with the creature card open (the card follows the new Secret creature), quests Steal (on delivery) and Defend (hammer and touch), hammer knockback, a drawn bow seen by another player.
- Fixed: an owner who left mid-raid left the carried creature in the world. It is removed now and the thief is told (StealService.returnHome); it stays in the owner's save.
- Code check of rewards and purchases (functions tested on their own, not with a real purchase): an error while applying a Robux item now pays Gems instead of losing the purchase; a creature reward whose rarity has nothing out gives the next rarity down.
- Passed: the bow taken out, drawn, shot and put away, seen by another player (two clients, recorded; arrow seen to about 220 studs).
- Passed: the blaster taken out, held and put away, seen by another player. Fixed: a missed blaster shot drew its line about 1,475 studs away from the gun (longer than a part can be); Tracers now starts it at the gun (function tested on its own, not yet seen in play).
- Added: Carry Speed (raid walk speed 60% to 80%, 4 paid tiers, reset by a rebirth) and Bow Pierce (1 to 4 bubbles per arrow, needs the Sky Bow, kept through a rebirth). Cash only, PLACEHOLDER prices in Config.Upgrades. 226 of 226 tests pass; bought and rebirthed in a playtest; both also passed with two players: a real raid at 80% speed, arrows popping 2, 3 and 4 live bubbles, and Place during a raid leaving the stolen creature alone.
- Rebirth jobs: each rebirth also needs chapters of jobs around the map (Config.RebirthJobs, Config.Places; 19 jobs for the first, 24+ later), counted by RebirthService, saved in `rebirthJobs` (profile v13). Prices: 5M, 25M, 150M, then 1B x10. Aim: first rebirth in about 1 hour (simulated, not timed with a player). Each chapter pays 3 min of income (at least $250), the last one a free spin. No steal, boss or bought-food jobs. TODO: add food jobs when the island sells food.
- Extra incubators: 3 more (6 in all) for $25K, $500K, $10M (PLACEHOLDER; Config.Upgrades.Incubators), bought at the see-through one on the base or in the shop; kept through a rebirth. All stand in one line along the left wall, new ones at the gate end (Config.Hatch.IncubatorRows). Debug command GiveCapsule. Not tested: a phone, a second player at your incubators.
- Steal time now depends on the way home (Config.Steal.CarryTime: 0.15 s a stud, 25 to 120 s): bases are 350 to 540 studs from the nearest one, so the old 25 s could not be made on foot. Two-player test passed: steal, deliver (+3 Tear Tokens, mark), free revenge steal through a lock, hammer sends it home, goo trap. The pad was moved close for the delivery; nobody has walked a whole raid yet.
- Decoy: now a walking copy of the owner's rarest creature (was a plain ball), made by PlotService.addDecoy; only the server knows it is fake. Two-player test passed: 2 placed, third refused, the thief is stuck 3 s and gets nothing, both are told. The owner cannot tell it from the real one either.
- Luck hooks, 2026-12-24 (Config.Luck, LuckService, LuckController; PLACEHOLDER numbers): pop streak up to 3x luck (45 s between pops), every 10th pop is Rare or better, a shared meter gives everyone 2x luck for 90 s (Luck Fever), and hatching shows "1 in N" at the normal odds. Playtested solo with debug pops: streak, lucky pop, Fever, pill, words; 245/245. Afterwards slowed down for 24-bubble waves (tiers at 3, 10, 20, 35, 50 pops; meter 75 to 600), not played since. Simulated: a pop is worth about 1.6x to 2.6x the income it was, not counting Legendary and up. NOT tested: real shots, phone layout, two players, sounds by ear, a streak running out.
- Rebirth prices, 2026-12-24: first three raised to $25M, $125M, $750M (were $5M, $25M, $150M; row 4 is now $2B, then 10x each). Simulated first rebirth, cash only: 43 to 64 min median (was 29 to 44) for one capsule home every 60 to 150 s. Guessed: trip times, +30% income from feeding. Left out: jobs, other spending, steals. Not yet checked in Machinations or a real playtest.
- Two-player test, 2026-12-24: a full raid on foot took about 106 of its 120 s and the thief kept the creature. Luck with server-checked shots (scripted aim): 95 of 95 popped, every tier, every 10th lucky, the streak ran out after 45 s, Luck Fever reached both players. No server errors.
- Raids: a player's only creature is safe while it is Common or Uncommon (Config.Steal.LastSafeRarities). Rule unit-tested; not played with two players.
- Retention fixes, 2026-12-24 (PLACEHOLDER numbers): fuse 3 unmutated creatures of one kind into a Golden one (Creatures list, CreatureAction "Fuse", Config.Collection.FuseCount; the most fed one stays); each pop takes 10 s off all the popper's eggs (Config.Hatch.PopHurrySeconds); when Luck Fever starts, the top 3 poppers get Gems and are named (Config.Luck.Fever.TopGems). Played solo with debug pops, 249/249. Button and stash refill checked on PC; luck pill moved down off the XP bar. NOT tested: using up stashed copies in play, two players, a phone. Not in the economy simulation yet.
- Retention mechanics R4 to R6, 2026-12-24 (PLACEHOLDER numbers, save version 14): rebirth skills (2 tokens per rebirth, 5 skills of 5 levels, Config.Mastery, button in the Rebirth window), auto-sell of hatched Commons/Uncommons on a full base (off by default, switches in Creatures), trips for stashed creatures (Config.Expeditions, menu tile Trips). 252/252; server side played solo on mock saves, Trips window clicked. Real save converted 13 to 14 and reloaded intact; Skills window seen (fixed: it opened behind Rebirth). NOT tested: two players, a phone. Models, animations, SFX and VFX still needed: docs/ASSETS_NEEDED.md.
- Element teams and travelling merchant (R7, R8), 2026-12-24 (PLACEHOLDER numbers, not published): 5 elements of 3 creatures; 2 different ones on the base give +4% income, 3 give +10% (Config.Teams, strip in the Creatures window). The merchant comes every 20 min for 5 min to one of 4 spots with 3 of 6 offers, each once per player per visit (Config.Merchant; Studio: DebugCommand Merchant {visit}). 262/262; solo playtest on mock saves. NOT tested: two players, a phone, a paid Gem offer, the other three merchant spots by eye. Screenshots from the Studio tool leave out AlwaysOnTop billboards and prompts.
- Creature of the Hour and Orders (R13, R14), 2026-12-24 (PLACEHOLDER numbers, published in v398, save version 15): one creature earns 2x each hour, the same on every server (Config.Star). Orders: 3 every 3 hours, hand in stashed creatures for Gems and food, button in the Trips window (Config.Orders); mutated creatures are never taken, and element orders take Rare at most. Boss rebuild is on hold (user, 2026-12-24): the bar is too big for normal players to fill.
- Two-player test, 2026-12-24: merchant and Orders are separate per player, a player's only Common creature can't be stolen, the thief dying sends the creature home, 270/270 unit tests. NOT tested: phone, the hour or the order set changing while playing.
- Rebirth 3 gives a random Mythic and the boss's 2% roll a random Legendary until their own creatures exist (creatureRarity, ExclusiveRarity). The boss roll itself was not seen in play. Foam Hammer no longer missing after a slow join.
- Sounds: 25 of the 26 silent ids filled in Config.Sounds with free Creator Store audio (Pro Sound Effects; music "Happy Ukulele Kids", DistrokidOfficial), the bubble machine's shot too; loudness in Config.SoundVolumes (PLACEHOLDER, not balanced by ear). SunMoonKingIdle is left silent on purpose. All load in play; heard in play: music, pop, level-up, mutation, footsteps.
- Still needing the user's reference pictures: SharkoPizzeria, VolcanitoBubbolo, CosmoSpaghettini, GalactoMozzarello, CroissantinoReale, the boss burger, Foam Hammer, Goo Trap, Decoy (placeholders in game).
- Added: Place button on stash rows in the Creatures list (CreatureAction "Place"): takes a free slot, or swaps with the lowest earner that is not being stolen. Replaces "Move slot" (4.5b), which roaming creatures made pointless. 230 of 230 tests pass; tested in play: full-base swap, bad requests refused, sale refills. Fixed after publish 327: windows block clicks to what is behind them, and the Creatures list closes and is closed by the other windows (Panel.claim).
- Not tested: a real phone, tablets.

## Crosshair aiming (2026-12-23)
- Every weapon fires through AimController: hold right click or L2 to aim (first person and shift lock count as aiming), crosshair in the middle, camera over the shoulder, body and gun turn to it. No aim, no shot. Numbers in Config.Weapons (Aim, Crosshair).
- Fixed: aim rays stopped on invisible colliders (generator hulls), so shots at a bubble went elsewhere. Arrows are raised to drop onto the bubble under the crosshair; the crosshair is green only on a bubble in range.
- Playtested solo on a mock save, mouse: blaster 5/5 (3 aimed, 2 first person), bow 3/3, unaimed clicks refused, lowering the aim cancels a draw. Shift lock only with a simulated mouse lock.
- Phone: no FIRE button. A tap anywhere on the right half shoots the Blaster at the crosshair; the bow draws while a finger is held there (slide to aim) and shoots when lifted. Left half walks. Numbers: Config.Weapons Aim.TouchShootFrom, Bow.TouchHoldSeconds and TouchSlidePixels. Tested in the iPhone 13 view in an empty local copy with stand-in weapons: taps, holds and swipes; left taps and Jump never shoot. On the real map: Blaster 2 hits from 2 taps with a green crosshair at ~230 studs; from the base bubbles are out of its 300 range, so the crosshair stays white. Bow not retried there.
- NOT tested: gamepad, tablets, aiming seen by a second player (the raised gun arm is local only).
- Food is still thrown where you click.

## Arcane Shield over locked bases (2026-12-23)
- Replaces the red lock wall: a blue energy dome over the whole locked base (LockShieldController, Effects/ArcaneShield, Config.LockShield), matched to the user's reference video. The gate wall stays as the barrier, now blue. 7 pictures and 1 mesh uploaded; sources in assets/vfx/arcane_shield.
- Playtested solo: lock by the prompt, look from outside and inside, drops by itself when the lock ends. NOT tested: a phone, several locked bases at once, a second player's view.
- The shield is now a wall (Util/LockBarrier, LockBarrierController, LockBarrierService, Math/Dome): outsiders are stopped at the dome on foot, dashing, with a jetpack or by parachute (they slide off, still flying); whoever is inside may leave. The owner passes on foot or flying; a victim with a free steal-back only on foot. Tested: walking, leaving, dropping on top, a full parachute flight, and two clients (honest visitor, cheating visitor bounced, owner passes). Jetpack also tested with two clients. NOT tested: dash, a real steal-back through the shield.

## Clicks belong to the held item (2026-12-23)
- With any item in hand, clicking a creature no longer opens its card (CreatureCardController), and prompts take only their key, not a mouse click (PromptClickController). Food in hand is still thrown at the creature; empty hands open the card.
- On touch, prompts can still be tapped with an item in hand: it is the only way to use them there.

## Waterpark water and visibility (2026-12-23)
- The land group had vanished from the main world (cause unknown): rebuilt from `assets/waterpark/studio/land_parts.json`. All island groups are Persistent now, so it shows from the bases (421+ parts seen by a player 2,700 studs away).
- Grey objects: the combined texture packs kept failing in Studio, later on the land too. All 618 parts use a plain TextureID; the old normal and roughness ids are kept as attributes (NormalMap, RoughnessMap).
- The falls hill has a real pool with a current to the lip; the fall carries a body clear of the bank into the lake; edge falls push outward; the slides seat and carry a rider (jump gets off). Numbers in Config.Waterpark. Streaks: `BuildFlowRibbons.luau`; pool cut: `cut_hill_pool.py`.
- Playtested solo with a mouse-free scripted player: both slides, main fall, one edge fall, jumping off a slide. NOT tested: a phone, two players on a slide, a published server.
- Published as version 327 on 2026-12-23, 19:55, with the work of all sessions. Not yet checked in a live server.
- Blaster range 5000 -> 300 (bow stays 250), so nobody can pop bubbles from a base: a bubble comes no nearer than ~360 studs to one. ArrowPath.spec checks it.

## Calm UI mockup (2026-12-23)
- `ui/Calm_UI.html`: playable browser mockup of a simple HUD (cash, one goal, minimap, hotbar, one menu button), a collapsible main menu and a working map drawn from Config. Not in the game yet; waiting for the user's approval.

## Sprint replaces dash (2026-12-23)
- Dash is off (`Config.Dash.Enabled = false`), code kept. Sprint: hold Shift / left stick button, touch button toggles; x1.4 set by SpeedService, not while carrying (Config.Sprint). Shift lock is turned off (same key) in default.project.json: scripts may not set it.
- Picking something up ends the sprint at once (SpeedService listens to the carry attribute): 22.4 -> 9.6 while stealing, 16 after a drop. 240/240 unit tests.
- Playtested solo: Shift hold and release, tapping fast, carry block, touch button in the phone emulator. NOT tested: a real phone, a gamepad.

## Calm UI in the game (2026-12-23)
- Built: cash pill, goal pill, minimap and big map (M), hotbar, one menu button (B) with folding groups, all windows restyled. Config.Hud, Config.Map; art sources in `assets/ui/calm`; pictures in `ui/preview`. 239 of 239 tests pass.
- Playtested solo, PC and iPhone view: HUD, menu, back arrow, map; on PC also Creatures, Quests, Daily, Spin, Speed, Defend, Rebirth, Shop; on phone Shop, Bag, Collection, Daily.
- NOT tested: Gifts, Friends, Settings windows, map drag and zoom, guiding between islands, gamepad, boss bar, a real phone. Phone tap sizes: session "Phone version bugs".
- Waiting for the user's changes.
- New look asked for by the user (from their two HUD pictures): shaded outlined icons, dotted texture, coloured sub-menu borders, same layout. In the preview `ui/Calm_UI.html` only (sources `art3.js`, `skin.css`, `build2.js` in `assets/ui/calm`); NOT in the game until the user approves.

## Phone bugs (2026-12-23)
- Fixed: windows opened blank or wrong because late listeners missed StateDelta (Net.luau keeps and replays it); shop purchases lost while income ticked (cards no longer rebuilt on every balance change); turning the camera threw food, and tapped food landed off target (FoodController uses TouchTap); a window reopened quickly hid itself (ButtonFx).
- Phone sizes: larger windows and buttons, smaller creature tags and income pops, offer card above the hotbar, flight button labels inside their circles, no stray "Label" in the Bag. Button.new takes MaxHeight so PC rows stay slim (UiTheme.Sizes.RowButtonMax).
- Playtested in the emulator on iPhone 7, 13 and 16 Pro Max, plus a PC check. NOT tested: a real phone, tablets, a multiplayer server, jetpack button, stealing, weapons (being changed in another session).

## Sky and touch bugs (2026-12-24)
- Fixed: on a slow device the launch flight ran in slow motion and the server ended it at the top (no parachute, tumbling, death). The flight now keeps real time (DropController, Drop.Flight.StepSeconds) and the server waits longer (Drop.ServerCheck). Tested at about 3 frames per second and with 500 ms lag each way.
- Fixed: a hard bump could ragdoll a player or throw them into the sky. TumbleController turns those states off and cuts speeds the game never gives (Config.Tumble); pond fish are not solid any more.
- Fixed: touches beside an open window or on the offer card walked the player. UI/TouchControls hides the stick while a window is open. Flight buttons hide behind windows; Sprint and Jetpack buttons hide in flight.
- Streaming: default.project.json sets Workspace.StreamingIntegrityMode to Disabled, so Roblox no longer freezes a player whose map is still loading. Rojo did not apply this property on connect, so it was set by hand in the live place (2026-12-24, in Edit, not published). The freeze itself was not reproduced. NOT tested: a real phone, a live server.

## New UI look in the game (2026-12-24)

- Round 2: profile (level = rebirths + 1, bar = rebirth jobs), health, speed, gems and tears by a bigger minimap, boost pills, target card, coloured touch buttons. Ranks and Emotes are in the one Menu. User does not want on PC: a key hint line, action buttons, quick tiles or side panels. Sizes: Config/HudPanels.
- Luck pill checked on PC and phone: under Menu on PC, right of it on phones; shrinks away when it hides. Phone fuel tube moved right of the crosshair.
- UI board (ui/UI_Reference_Board.html) redone after the user's notes: only HP, XP, cash, gems, map, Menu and hotbar on screen; Menu has 15 tiles and 8 show/hide switches; one shop layout for every shop; straight jetpack fuel meter (ref_fuel.webp) replaces the curved tube, user will send another icon. Mockup only, game not changed. Old board kept as UI_Reference_Board_full.html.
- User approved. Copy their light HUD picture's pieces, uncluttered. New icon sheet, dotted texture, coloured borders (`UI/Skin`, `Config.UiTheme.Skin`), pale blue hotbar tray, square Menu tile, cash icon over its pill, reward icons in Daily and Gifts, rebirth job count on its tile.
- Minimap: N plate, + and - (PC and gamepad only), caption. Big map: compass.
- Aiming: small scope ring; shot dots hug it, only while aiming (`Weapons/ChargeHud`). User: dots small, sharp colours, no block behind them.
- Jetpack: curved fuel tube with flame while worn (`UI/FuelMeter`).
- Art: `assets/ui/calm/gen2.js` (icons, texture) and `meters.js` (scope, tube, flame).
- NOT tested: burning fuel with a really owned jetpack, Friends, Settings, boss bar, gamepad, a real phone.
- Approved UI built in game: Menu with switches, one shop window for all shops (`UI/ShopWindow`), straight fuel meter, 3D press buttons (`ButtonFx.raise`), no button tilt. Then restyled after the user's XP/health sheet: violet + indigo palette, Fredoka everywhere with dark text edge, glossy icon sheet (`gen2.js`), heart/star bars with health colours. Checked PC + phone size, tests 245/245. NOT tested: switches after rejoin, gamepad, a real phone.
- UI colours and motion: upright fuel tube (low/mid/high/MAX), smaller crosshair with a big shot number (also on the item bar), a colour per menu item, window and tab, wider spacing, sparkles/shine/pop-in. 245/245 tests; not tried on a real phone.
- Borders are thinner 3D bevels with a solid side (Skin.border, Skin.depth); corner buttons share the window's curve (Skin.inside); minimap offset scales with the screen. Big map not opened on a phone.
- Published as version 376 on 2026-12-24, 13:29, with the new UI (colours, fuel tube, bevel borders) and the mechanics session's fuse, egg speed-up, popper gems and only-creature rule. Not yet checked in a live server.
- Fuel meter is a horizontal bar again, bottom right (phones: under the minimap), in the tube's red/green/blue/gold; shot number removed from the crosshair and item bar, dots only. Not published (live is v376).
- Crosshair shot dots spaced wider (HalfAngle 105, DotSize 4) so the bottom two no longer touch. Not published.

## Carts (2026-12-24)
- Carry several capsules at once: carts for 3, 6, 9, 12, 18 and 24 (`Config.Upgrades.Cart`, placeholder prices $15K to $250M), sold in Shop > Upgrades, kept through a rebirth. Bag raised from 20 to 30, shown in two rows.
- Models are PLACEHOLDERS. The user sends the real ones: put them in `ReplicatedStorage.Carts` as Cart3, Cart6, Cart9, Cart12, Cart18, Cart24 (front -Z, optional "Bed" part or attachment). See `Config.Cart`.
- Playtested solo on PC: fill, full, spill, deliver 24, deliver into a nearly full bag. NOT tested: a phone, two players, flying with a cart.
- Eggs: the row of up to 30 capsules is now one button beside the item bar (count badge) that opens an Eggs window, stacked as Mystery / Golden / Rainbow with Hold (UI/EggPicture, Config.Hatch.Bag). Number keys no longer pick capsules. Not published.
- Waterpark trees and water on the main world, 2026-12-24: 1,431 trees on 52 islands (`assets/waterpark/studio/PlantIslandTrees.luau`; old tree meshes hidden, not deleted), streaked falls, pool currents and mist on all 52 pools (`BuildIslandWater.luau`, `Scenery.IslandWater`). Undo steps are at the top of each script. The 16 real ponds float swimmers, pull them to the lip and over the fall (`Config.PondWater`). Checked in play on one arena pond. The 36 pools on floating islands are painted, not swimmable. Open: arena ground looks grey in Edit (rock through the thin grass terrain); it was so before this work. Published in version 385, 2026-12-24 14:05 (reported by the UI session).
- Published as version 385 on 2026-12-24, 14:05: egg inventory, horizontal fuel bar, dots only, rebirth skills, trips, auto-sell, carts (placeholder models), island trees and water, save version 14. Old servers (v376) cannot load v14 saves and still need a restart. Not checked in a live server.
- Everything still missing or untested is collected in docs/REMAINING.md (2026-12-24). Tick items off there.
- Waterpark look TRIAL on Arena3 and IslandB2 only, 2026-12-24 (saved as place version 391, not published): rock, turf edge and green ground (`assets/waterpark/studio/RestyleIslands.luau`), terrain lowered under the roads (`SinkUnderRoads.luau`), real water in the island's 2 pools (`DigIslandPools.luau`, cut mesh rbxassetid://116236265599285). The 4 small hub ponds now float you (`PondWater.SwimSmallest`). For the other islands: set `ONLY = nil` in the three scripts and run them in that order, then `BuildIslandWater`. Undo steps are at the top of each script. Playtested solo on PC; not on a phone or with two players.
- Waterpark look ROLLED OUT to all 52 islands, 2026-12-24 (saved, not published): `RestyleIslands`, `SinkUnderRoads`, `DigIslandPools` (6 pools), `BuildIslandWater`, in that order. `RefillPondEdges` repairs pond water after anything writes that terrain with WriteVoxels; use the WriteVoxelChannels calls instead. Playtested solo on PC: 13 of 22 ponds float you, carry you and send you over the edge; 32 to 39 fps, same with the new look hidden. Not tested: phone, two players.
- Published as version 395 on 2026-12-24, 14:56: waterpark look on all 52 islands, 6 swimmable island pools, small ponds float you, plus everything saved by the other sessions until then. Running servers keep the old version until they restart. Not checked in a live server.

## First minutes, real pictures, smaller HUD (2026-12-24, published in v398)
- Tutorial: 7 steps now (was 4): pop, carry to the collect pad, incubate, hatch, feed, collect, lock (Config.Tutorial). The egg of the Incubate step takes 12 s at most. The Daily window waits until the tutorial is done. The onboarding funnel's step numbers changed with it. Steps 1 to 4 played solo on a phone-size screen; 5 to 7 are the old ones.
- Pictures: Config.Pictures. Items, foods, incubator, jetpack and 12 weapon skins are Blender renders of the real models (assets/ui/pictures/render.js); 10 creatures are cel-shaded (anime.js); other shop icons redrawn at 256 px (assets/ui/calm/big_sheet.js). The 5 creatures with no model still show their 3D placeholder. The jetpack picture is the waterpark station's model: a worn jetpack has no model in the game yet. Pierce upgrades show the bow, the Lucky Taco its old drawing.
- Index: picture, cash per second and how many you own on each card. Creatures window: picture, real cash per second and level on each row.
- HUD: health, XP, cash and gem bars narrower and lower; hotbar slots 54 to 46 px (phones 46 to 42).
- Published as version 398 on 2026-12-24, 15:14: Creature of the Hour, Orders, save version 15, 7-step tutorial, real pictures, smaller HUD. Teams and the merchant went live earlier, in v395. Servers on v395 or older cannot load v15 saves and need a restart. Not checked in a live server.

## Bubble Party, photo cards, waterpark games (2026-12-24, live in v409)
- Bubble Party: the server's Luck Fever meter now starts it (Config.Luck.Fever, Config.Events.BubbleParty): 90 s of 2x luck, faster and bigger waves, confetti; everyone with 10 pops gets 3 min of income, the top 3 keep their gems. A full meter waits for a running event to end. It does not move the event timetable. The pill says "Party 40/75".
- Photo card: a hatched Rare or better opens a big card (Config.PhotoCard, UI/PhotoCard) with Show everyone: ShowcaseService checks the creature is yours and shows the card over your head to players within 140 studs, once per 8 s.
- Waterpark games (Config.ParkGames, ParkGameService, ParkGameController): Splash Run, Slide Sprint, High Dive, on the park's own models. The server times and measures. Medals pay 3, 2 or 1 min of income, one prize per game per 10 min; prizes and records reset with the server. Discs and signs are plain placeholders.
- Tests 275/275. Played solo at phone size. NOT tested: two players, a real phone, a person playing the two races (the test glided the route).
- No save fields added.

## Six arenas, waterpark in the centre (2026-12-24, published in v409, 17:10)
- 3 more arenas (4 Northwest, 5 South, 6 Northeast): copies of 1 to 3 with their lots, ponds, paths and bubble machine. 48 lots. Ring of 1850 studs round the hub and the waterpark; the waterpark is ~110 studs from the hub. Lairs moved inside the ring, 45 small islands moved out of the way. Done by `assets/world/spread_arenas.luau` (run once; undo = place version 405).
- 3 more hub launch pads (LaunchPad4 to 6). Cloud group was turned 29 degrees and ~400 studs too high; put back under the islands and spread wider.
- Config: World, Map (new picture), Places, Merchant (6 generators), Waterpark (Origin, Near 480). Generators 2 and 3 are now called Southwest and Southeast.
- Do NOT rerun scenery_setup, paths_setup or arrange_plots, or undo from ServerStorage.IslandOriginals: they hold the old positions.
- Playtested solo on PC with mock saves: 48 bases, 6 machines, 292/292 tests, 42 to 45 fps, 4 ponds, the lake, a launch to arena 4. NOT tested: a phone, more than one player.
- Before publishing: DataMockInStudio back to false. The player cap is set in the Creator Hub (was 24; the map now holds 48).
- Retest of Bubble Party, photo cards and park games on the 6-arena map (2026-12-24, mock saves, solo on PC, not published): 292/292 tests before the fix below, no errors. Splash Run and Slide Sprint paid gold (glided route), party waited for a storm then paid, card shown at base. The real-physics dive was scored but missed the ring by 11.5 studs, so no dive medal on this map yet. Fixed in ParkGameService: a running race no longer blocks starting a different game (seen working: Slide Sprint to High Dive).
- PUBLISHED v409, 2026-12-24 17:10 IST, with the user's approval: 6-arena map, Bubble Party, photo cards, park games, Duel groundwork (DU1, DU2), save version 16. Servers still on v398 cannot load v16 saves: restart them from the Creator Hub. DataMockInStudio is false: set it to true before a playtest in the main place.
- Wanted (R15), 2026-12-24 (PLACEHOLDER numbers, Config.Wanted, live in v414, no save field): each creature a thief delivers adds a star (5 at most, one lost per 5 quiet minutes) and pays 20 s of income per star; whoever makes them drop a creature gets 60 s of their own income per star and clears the stars. Two-player test passed (star, sign, loot, hammer bounty), 295/295. Second two-player test passed: 3 stars, the announcement, the owner-touch bounty, a star wearing off after 5 min, 296/296. NOT tested: 4 and 5 stars, the 10 min repeat limit, phones, a live server.

## Duel arena island in the main world (2026-12-24, saved as v414, NOT published)
- `Workspace.DuelArena`: floor centre (-692, 45, 728), turned 20 degrees towards the hub, west of the waterpark. Built from the 197-piece kit in `ServerStorage.DuelKitImport` by `assets/duel_arena/studio/PlaceArena.luau` (data from `make_place_data.py`). Look and collision only, no game code.
- Groups: Parts (each DUEL_* object is a model pivoted for moving), Collision (invisible), Markers (LookVector = facing), Rocks, Structures, Water, Dressing, Plants. All but Plants always loaded, so no separate far copy is used.
- Blender (x, y, z) arrives as (-x, z, y). CollisionFidelity only sticks on parts already in the world.
- Tested in play on mock saves with a stand-in character: podiums, lawns, towers, tubes work on both sides; 60 fps on this PC; seen from the hub and arena 2.
- Fixed and saved as v420, 2026-12-24 (live in v422, 19:10 IST, published by the UI session with the user's approval): ground colliders 12 thick and out to the grass edge, a floor under the pool water (1.5 below the surface, can be jumped out of), solid mountain and island underside, props moved off stairs and paths, tufts only on free ground, open slides with a wider bend. Tested on mock saves with stand-ins: 28 of 28 rides at 3 speeds, ground under 1,344 of 1,344 grass points and 288 of 288 pool points, fast drops held. NOT tested: a real player landing by jetpack, a phone, several players.
- DU3 done, 2026-12-24 (saved, NOT published): `Util/DuelIsland` reads the 47 markers of any model tagged `DuelIsland`, `DuelService` keeps the complete arenas and warns with the names of missing markers. New launch pad on each side lawn (`DuelArena.LaunchPads`), arena on the map and guide (`Config.Map`). 299/299 tests; stand-ins walked from the entrance to both podiums and pads. NOT tested: a real launch off the new pads, the map pin's look, a phone.
- Arena trimmed and widened, 2026-12-24 (live in v440), asked for by the user and their friend: floor radius 60 to 80, creature spots at 38 from the middle and 24 apart. Slides, towers, floor pads, cannons, floor fountains, stalls, umbrellas, picnic tables, floats, cones, life rings, side banners and flag strings are gone (339 pieces). Kept: stands, podiums, screen, mountain, 5 falls, 2 pool fountains, lamps, launch pads. Order: `PlaceArena`, `TrimArena`, `BuildArenaWater`. `DuelIsland` no longer reads slides, pads or cannons (25 markers). 314/314 tests; six of the biggest creatures at full size fit; 4 of 4 climbs out of the water ring. The entry below describes the water before this.
- Real water in the arena, 2026-12-24 (live in v436): `assets/duel_arena/studio/BuildArenaWater.luau` (run after PlaceArena) puts terrain water 9 deep in the pool, steps round both edges, moving falls, slides, 5 fountains and 4 cannon streams, and removes the 27 modelled water pieces and the foam. `ArenaWaterController` + `Config.Duel.Water`: slides seat and carry you, falls and cannons push, fountains hold you up. Swimming and splashes: `PondData.DuelArena`, read by the ponds' code. Tested on mock saves with a real character: swim, jump out with the keyboard, 17 of 17 slide rides (one tube ride took 22 s instead of 4), jets, falls, cannons; 32 fps with the water, 34 without. NOT tested: a phone, several players.
- DU4 done, 2026-12-24 (live in v436, Studio only): `server/Duel/Battle` (rules of one running 1v1), `Dummy` (opponent), `Stage` (the active creatures on the floor), `DuelService` (matches, one `finish`), remotes `DuelCommand` and `DuelState`, plain test window `UI/DuelTest`, four debug buttons. 308/308 tests. Played over the real remotes on mock saves: win, loss, draw, timeout, swap, stop, leaving mid-match; 10 s of spam gave 12 basic hits (limit 13) and 2 timed powers. Creatures without a model fight as a block. `DuelFx` waits for DU7. NOT tested: a phone, two players at once, the window's buttons by hand.
- PUBLISHED v414, 2026-12-24 18:18 IST, by the user: adds the duel arena island (open slides not yet swapped, no battles, not on the minimap) and whatever src held then.

## Direction arrow and map pin (2026-12-24, live in v422)
- The tutorial's yellow line and the map guide's dotted line are gone. New `UI/Pointer`: an anime arrow above the head in third person (speed streaks, lunge), the same arrow in a badge on the right side of the minimap in first person, and a hopping red and blue map pin on the target in both. One target at a time: map guide first, then tutorial.
- Pictures: `assets/ui/pointer/render.js`; ids and numbers in `Config.Map.Pointer`. The pin also replaces the old pin icon everywhere (minimap, big map, Trips, Map setting).
- The guide's sign now sits below the minimap's caption on PC (it covered it).
- Tested in PhoneTest.rbxl at PC size, solo: both views, tutorial and "Guide me", 296/296 tests, no errors. NOT seen: phone size, real phone.
- Studio's screen_capture tool does not show AlwaysOnTop billboards; use a window screenshot.
- PUBLISHED v422, 2026-12-24 19:10 IST, with the user's approval: direction arrow and map pin, rebuilt duel arena island (v420, no battles, not on the map picture), Wanted. Save version still 16. Checked in the main place on mock saves: 296/296 tests, no errors, a character stands on the arena floor. DataMockInStudio is false: set it to true before a playtest in the main place.
- Delivery Rush (R16), 2026-12-24 (PLACEHOLDER numbers, Config.Rush, no save field, live in v436): each capsule trip home within 150 s of the last adds a step (5 at most) and pays 3 s of income per step; the first trip pays nothing, a cart load is one trip. Tested in play: x2 to MAX x5 paid, close deliveries count once. NOT seen: the rush running out, a full cart, phones.
- 3D arrow, 2026-12-24 (live in v436): the arrow is now a real mesh (`assets/ui/pointer/model`: texture.js, then build_arrow.py; ids in `Config.Map.Pointer.Arrow`) and points up and down too, drawn 3 times steeper than the real slope so it reads from behind. The first-person badge says how far up or down ("▼ 200"). Streaks, lunge and pin art unchanged.
- Pin fix: the map guide put the pin at the player's own height (it hung in the sky and the arrow followed it). It now stands on the real ground at the marked spot: raycast through trees and roofs, or the island's `height` in `Config.Map.Islands` when that spot has not streamed in. If an island is moved, update its height. A guide no longer ends while you are high above the target.
- Tested in the main place, mock saves, solo, PC: 313/313 tests, no errors; marks on arena 1, a hilly secret island and the open sea. NOT seen: phone, real jetpack flight. Arrow meshes import facing +Z, turned in code (MESH_TURN).
- Knocking rivals (R17), 2026-12-24 (Config.Defence.Knock, PLACEHOLDER numbers, live in v436): the Foam Hammer knocks capsule carriers anywhere outside their own plot, and empty hands within 300 studs of a bubble machine. A capsule drops for anyone (its loser waits 2 s), a cart loses about a third. 4 s immunity; players in their first 10 minutes can't knock or be knocked. Two-player test passed: drop, pickup by the hitter, empty hands, cart 4 to 2, new-player protection. NOT tested: a hit in the target's own plot, the 4 s immunity, knocks over an island's edge, phones.
- Merchant on the map, 2026-12-24 (live in v436): yellow cart badge on the big map and minimap while he is here, card with the time left, Guide me. Uses ServerStorage.MerchantModel once it exists (brief in docs/ASSETS_NEEDED.md; model path untested). Also fixed the blank icon on every map card. 314/314.
- PUBLISHED v436, 2026-12-24 20:30 IST, with the user's approval: 3D arrow, map pin on the ground, Delivery Rush, hammer knocks that drop capsules, merchant map marker, arena water, duel battle code (debug only). Save version still 16. 314/314 tests, no errors. DataMockInStudio is false: set it to true before a playtest in the main place.
- Parachute on phones, 2026-12-24 (live in v440): the default Roblox thumbstick steers (up = W dive, down = S glide); the left/right buttons and the slide area are gone. Chute and Glide are round `Kit.touch` buttons with new icons (`assets/ui/flight/render.js`, ids in `Config.Pictures.Items`), about 15% and 35% smaller, sizes in `Config.Drop.Input`. The jump button hides in flight (Jumping state off) and comes back on landing. Tested on mock saves, iPhone 13 size in the simulator and PC keys: 314/314. NOT tested: a real phone, tablets, a gamepad.
- Simulator note: `user_mouse_input` taps land at 0.93 of x in the phone view; divide x by 0.9275.
- PUBLISHED v440, 2026-12-24 20:50 IST, from Studio, not by this session (the user had approved it): parachute phone controls, trimmed and wider duel arena. Save version still 16. All 466 scripts matched Studio, 314/314 tests, DataMockInStudio false.
- Three growth stages (2026-12-25): live in v464. Stages by level (`Config.Stages`, `Math/Stage`), 10 mutations replace the old four, save version 17 converts old saves. 318/318 tests; stage changes, glow, model swap and all looks seen in Studio. Rules and what is left: docs/STAGES_DESIGN.md. Never publish an older build after this: version 16 servers refuse version 17 saves.
- Arena slides moved to the waterpark, 2026-12-25 (live in v464), asked for by the user: the arena's blue looping slide (top deck) and blue tube (own landing and stairs) at 0.8 size replace the park's straight and spiral slides, which are kept in `ServerStorage.WaterparkOldSlides`. Placed by `assets/waterpark/studio/SwapSlides.luau`; paths in `Config.Waterpark.Slides`. Riders are steered to a point ahead and lifted off seams, as in the arena (`WaterparkFlow.slide`, `WaterparkController`). Final shape: 9 of 9 rides, loop about 8 s, tube about 4 s; Slide Sprint finishes. 314/314 tests. MeshPart `CollisionFidelity` only sticks once the part is in the place.
- Arena spread out and fountains back, 2026-12-25 (live in v464), asked for by the user: everything around the floor is 1.2 times bigger and further out (`assets/duel_arena/studio/SpreadArena.luau`), floor radius (80) and creature spots unchanged, about 17 studs of water between the floor and the podiums. 8 fountains in the water ring. Build order: PlaceArena, TrimArena, SpreadArena, BuildArenaWater. Map radius 200 to 240. Tested on mock saves, solo, PC: 314/314 tests, no errors, floor solid, swim out to the floor and the front lawn, fountain lift, podium bridge, both launch pads. NOT tested: phone, several players, frame rate.
- Power sheet, 2026-12-25: `docs/POWER_SHEET.md` lists all 36 powers with suggested VFX family, clip and colours, food and combo counts, and balance findings from simulated fights. No code or numbers changed; the suggested effect numbers wait for the user.
- Duel balance and hit timing, 2026-12-25 (live in v464), approved by the user: Boost 2.5x, Shield 8%, Heal 12%, Stun 2 s, Burn 1.5%; every power has a `clip`, and `Battle` lands it on that clip's strike frame (`Config.Duel.Clips`). 321/321 tests; two practice matches on mock saves finished without errors, Basic lands about 0.3 s after the press, Flame Burst 0.4 s.
- Battle VFX, first version, 2026-12-25 (same save): `assets/vfx/powers/BuildPowerVfx.luau` builds `ReplicatedStorage.VFX.Powers` (36), `VFX.IdleAuras` (29) and `ReplicatedStorage.Arena.Powers` (a readable copy; `Config.Powers` stays the source). Nothing plays them yet (DU7). Not looked at: the user asked for no screenshots.
- Combat variants, 2026-12-25: spec relayed by the creature session (mutations give arena buffs, no cash multiplier). Written in `docs/DUEL_PLAN.md` section 6 as waiting; no code changed.
- Trophies, 2026-12-25 (live in v464): the user keeps passive cash ("keep the passive cash option plus add the new way to pay for rebirths too"). A rebirth takes its cash or its trophies, plus its jobs. `Config.Trophies` (pay and prices, placeholders), `TrophyService.award`, save version 18. 323/323 tests; both payments, the refusals and quest pay tried in Studio.
- Duel plan, 2026-12-25: added trophies for real wins (DU6), where mutation buffs fit in `Math/Duel` and `Battle`, and schema 18 (DU10 takes 19). No code changed.
- Decided by the user, 2026-12-25: at most 3 trophy-paying duel wins a day against the same player (DUEL_PLAN section 6, built with DU6).
- UI redesign preview, 2026-12-25, asked for by the user (separate from the game, nothing in `src/` or Studio changed): `assets/ui/bento/bento.html`, built by `node build.js` from `bento.css`, `windows.js`, `app.js`. Same HUD pieces and windows in a new "lunch tray" look, PC and phone. Checked in a browser only, not in Roblox. Waits for the user to say whether to build it.
- UI redesign draft 1 saved, 2026-12-25: the user loved the "lunch tray" look. Frozen copy in `assets/ui/bento/drafts/v1/` (do not edit; `bento.html` there opens by itself). Keep changing `assets/ui/bento/`. Not built in Roblox yet; the user has not asked for that.
- UI draft 2 "market stall", 2026-12-25, asked for by the user ("inspired from the other games that actually work"): `assets/ui/stall/stall.html` (`node build.js`). From screenshots of Steal An Egg, Steal a Brainrot, Pet Simulator 99 and Grow a Garden: no HUD panels, outlined text on the world, big green cash, 3 side buttons, labels over creatures, buy buttons on every card, and a "First minute" flow. Phone cash and gem shortcuts are under 44 px. Preview only, not in Roblox. Draft 1 is unchanged in `assets/ui/bento/`.
- UI drafts, 2026-12-25. The user first said "Build draft 2", then stopped it before anything in `src/` changed and asked for a third design. Draft 2 frozen in `assets/ui/stall/drafts/v2/`. Draft 3 "brainrot phone": `assets/ui/brainphone/brainphone.html` (`node build.js`): every window is an app on a toy phone at the side, notices are its notifications, the world stays visible. Previews only. Waits for the user to choose.
- UI draft 3 saved by the user, 2026-12-25: frozen in `assets/ui/brainphone/drafts/v3/` (do not edit). None of the three drafts is chosen for Roblox yet.
- UI draft 4 "obliterated", 2026-12-25, asked for by the user (huge gold glowing icons and numbers, big animations, not epileptic): `assets/ui/obliterated/obliterated.html`. Preview only; the user said not to build it in Roblox and to show it first.
- UI draft 4 "obliterated" saved, 2026-12-25: frozen copy in `assets/ui/obliterated/drafts/v4/`.
- UI draft 5 "god mode", 2026-12-25 ("push it further"): `assets/ui/godmode/godmode.html`. Preview only, waiting for the user's opinion. New ideas in it that the game does not have: hype meter, God Mode x5 cash, tap-to-smash egg, brain feed runner.
- Noticed: some creature names do not match their models in `Config/Creatures.luau` (Capybara Turbina uses StarButterfly, Fridgerino Grumpo uses BuffaloLocomotive, Bananito Ballerino uses RhinoConductor, and others). Needs the user's call.
- UI draft 5 "god mode" saved, 2026-12-25: frozen copy in `assets/ui/godmode/drafts/v5/`. No draft is chosen for Roblox yet.
- God Mode in the game, 2026-12-26 (live in v464): `Config.Hype`, `Math/Hype`, `HypeService`, `HypeController`. Playing fills a hype bar; full gives 12 s of x2 cash. Checked in Studio: income 1/s, 2/s, 1/s again. Numbers are placeholders. The collect bonus was not tried by hand.
- UI style picker, 2026-12-26 (live in v464): Menu > UI STYLE. Six looks: God Mode (default), Obliterated, Brainrot Phone, Market Stall, Lunch Tray, Classic. `Config.UiStyles`, `Math/UiPaint` (+spec), `UI/UiStyle` (restyles every piece live), `UI/StyleDecor`, `UiStyleController`; saved as `settings.uiStyle` (Reconcile adds it, save version still 18). A style changes colours, fonts, corners, borders, icon and HUD size and window extras; the positions stay the same in all of them. 332/332 tests; looked at on PC and a phone preset. Not tested: rejoining with a real save, a real phone, labels over creatures (they keep the Classic look).
- PUBLISHED v464, 2026-12-26 17:49 IST, with the user's approval: UI style picker, God Mode, growth stages, trophies, waterpark slides, spread arena, duel balance. Save version 18: never publish or roll back to a build older than this. 332/332 tests; DataMockInStudio is false: set it to true before a playtest in the main place. Servers that were already running keep the old version until they close.
- UI STYLE picker redone, 2026-12-26 (NOT published, not committed): 6 pages, one per style, each a real screenshot of the main menu. Laptop players see the laptop screenshot, phone players the phone one (`Style.shots` in `Config.UiStyles`, sources in `assets/ui/styles/`). Left/right buttons wrap round, swipe on touch, page dots, USE THIS / IN USE. Market Stall awning and Brainrot Phone home bar no longer cover the menu tiles. 332/332 tests; tried on laptop, iPhone 7 and iPhone 14 sizes. Retake the screenshots when the menu or a style changes.
- ON HOLD, 2026-12-26, by the user: the arena (duels DU5 on, duel power by stage, mutation battle boosts) until the user's friend provides the food tiers and the abilities. Practice duels stay as they are.
- UI STYLE picker tweaks, 2026-12-26 (not published): smaller arrows (40 px laptop, 36 phone); two-finger trackpad swipe via UserInputService.PointerAction, one page per swipe. Touch swipe was already there. Neither swipe can be simulated in Studio: try on a real laptop and phone.
- PUBLISHED v470, 2026-12-26 18:49, with the user's approval: 6-page UI STYLE picker with screenshots, smaller arrows, trackpad swipe. 332/332 tests (before the arrow and trackpad change). Saves stay at version 18. Not committed.
- Stages finished, 2026-12-26 (NOT published, not committed): pictures, reveals, photo cards and Index follow the growth stage (`CreatureVisuals.clonePicture`, `CreaturePicture:Set(id, level)`), Index has stage buttons, mutated eggs have a coloured outline and sparkles in front of the shell (`MutationFx.Egg`), `GiveCapsule` takes a mutation. 332/332 tests; tried with stand-in models: Celestial egg hatched, iPhone 7 size, two players. Not tried: a shown card seen by another player.
- Friend gifts, 2026-12-31 (in the open Studio place, not saved or published, not committed): `FriendGiftService`, `FriendGiftController`, `Config.FriendGifts`, `Math/FriendGift` (+spec), remote `SendGift`, `DataService.moveItem` and `ItemRemoved`. 362/362 tests; creatures cannot return to a past owner who rebirthed since, by gift or steal; two-player Studio test on mock saves passed for every kind. Left: docs/REMAINING.md.
- PUBLISHED v517, 2026-12-31 19:50 IST, from Studio, not by this session (the user had asked for it): friend gifts, rebirth loophole fix, the three admin-only creatures and their effects. Save version 21: never publish or roll back to an older build. 362/362 tests, all scripts matched main (4ddf155). DataMockInStudio left true at the user's request (Studio only).
- Gift fixes, 2027-01-01 (PUBLISHED v520, 2027-01-01 11:33 IST, with the user's approval; not committed): food gifts send as much as the friend can hold (100 per food) instead of refusing; rows of the gift window stay put between taps; Cash gifts (10/25/50/100%), `DataService.moveCash`, `PlayerData.cashGiven`. Cash can't come back from a friend in the life after it was given (gone after one more rebirth). 364/364 tests, two-player test on mock saves passed.
