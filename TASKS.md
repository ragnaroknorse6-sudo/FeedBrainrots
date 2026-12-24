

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
- Waterpark studs removed, 2026-12-23: stepping stones, water wheel, mini islands. 37 meshes re-imported in place, wheel turning and all 15 stones checked, place saved.
- Waterpark next: not in the live game yet. Roblox's route-finder needs a jump to cross the bridges (matters for creatures, not players). Not tested: animation rigs, phones. Gameplay scripts not started.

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
- Steal time now depends on the way home (Config.Steal.CarryTime: 0.15 s a stud, 25 to 120 s): bases are 350 to 540 studs from the nearest one, so the old 25 s could not be made on foot. Two-player test passed: steal, deliver (+3 Tear Tokens, mark), free revenge steal through a lock, hammer sends it home, goo trap. The pad was moved close for the delivery; nobody has walked a whole raid yet. Not tested: decoy.
- Decoy: now a walking copy of the owner's rarest creature (was a plain ball), made by PlotService.addDecoy; only the server knows it is fake. Two-player test passed: 2 placed, third refused, the thief is stuck 3 s and gets nothing, both are told. The owner cannot tell it from the real one either.
- Luck hooks, 2026-12-24 (Config.Luck, LuckService, LuckController; PLACEHOLDER numbers): pop streak up to 3x luck (45 s between pops), every 10th pop is Rare or better, a shared meter gives everyone 2x luck for 90 s (Luck Fever), and hatching shows "1 in N" at the normal odds. Playtested solo with debug pops: streak, lucky pop, Fever, pill, words; 245/245. Afterwards slowed down for 24-bubble waves (tiers at 3, 10, 20, 35, 50 pops; meter 75 to 600), not played since. Simulated: a pop is worth about 1.6x to 2.6x the income it was, not counting Legendary and up. NOT tested: real shots, phone layout, two players, sounds by ear, a streak running out.
- Rebirth prices, 2026-12-24: first three raised to $25M, $125M, $750M (were $5M, $25M, $150M; row 4 is now $2B, then 10x each). Simulated first rebirth, cash only: 43 to 64 min median (was 29 to 44) for one capsule home every 60 to 150 s. Guessed: trip times, +30% income from feeding. Left out: jobs, other spending, steals. Not yet checked in Machinations or a real playtest.
- Rebirth 3 gives a random Mythic and the boss's 2% roll a random Legendary until their own creatures exist (creatureRarity, ExclusiveRarity). The boss roll itself was not seen in play. Foam Hammer no longer missing after a slow join.
- Sounds: 25 of the 26 silent ids filled in Config.Sounds with free Creator Store audio (Pro Sound Effects; music "Happy Ukulele Kids", DistrokidOfficial), the bubble machine's shot too; loudness in Config.SoundVolumes (PLACEHOLDER, not balanced by ear). SunMoonKingIdle is left silent on purpose. All load in play; heard in play: music, pop, level-up, mutation, footsteps.
- Still needing the user's reference pictures: SharkoPizzeria, VolcanitoBubbolo, CosmoSpaghettini, GalactoMozzarello, CroissantinoReale, the boss burger, Foam Hammer, Goo Trap, Decoy (placeholders in game).
- Added: Place button on stash rows in the Creatures list (CreatureAction "Place"): takes a free slot, or swaps with the lowest earner that is not being stolen. Replaces "Move slot" (4.5b), which roaming creatures made pointless. 230 of 230 tests pass; tested in play: full-base swap, bad requests refused, sale refills. Fixed after publish 327: windows block clicks to what is behind them, and the Creatures list closes and is closed by the other windows (Panel.claim).
- Not tested: a real phone, tablets.
