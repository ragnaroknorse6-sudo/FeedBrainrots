# Feed a Brainrot: implementation plan (v2, Sky Islands)

## Context

The game: pop bubbles on floating sky islands to catch creatures, feed and grow them, earn cash, and raid other players' plots. `docs/GAME_DESIGN.md` is the merged design; `docs/GAME_DESIGN_V2.md` is the v2 source document. `CLAUDE.md` sets the rules: strict Luau, Rojo, server-authoritative, all tuning in Config, every remote listed in Remotes, player data only through DataService.

Every build step waits until you name it.

**Standing decisions**
- **Saving:** DataService wraps ProfileStore.
- **Placeholders:** until art exists, code uses plain parts; asset ids are `0` in Config and each step reports what is missing. New art is made later in Blender.
- **Movement:** launch pads and parachute. Server Authority stays off. The jetpack is a paid item (J1).
- **Base lock:** the free door button with upgrades stays, plus a paid 60 s Base Lock item.
- **Game passes:** stay Robux-only. Everything else is in the catalog.
- **Game rules:** the decisions list at the top of GAME_DESIGN.md.
- **Way of working:** one step at a time: implement, run the unit tests, give the 2-client Studio test, then wait for an OK before committing and starting the next.

---

## 1. Done so far (audited Dec 21, 2026, against git and the working tree)

"Committed" = in `git log`. "Uncommitted" = written and playtested in Studio, in the working tree only, waiting for a commit OK. "Unverified" = no Studio test yet.

| Step | What | State |
|---|---|---|
| 1.1-1.4 | Scaffold, Config, Remotes, Net, utils | Committed |
| 7.1a-c | DataService, schema, StateService | Committed |
| 2.1a-b | Rarities and creatures | Committed |
| 2.2g and art | CreatureAnimator, creature and generator models | Committed |
| 2.5a-c | Base template, slot upgrade (no shop button) | Committed |
| 7.4a (minimal) | Debug commands and panel | Committed |
| Bubble part 1 | Waves, windup, `WaveIncoming`, countdown and arrow, path maths | Committed; reworked by B1-B3 |
| W1-W5 | World kit, arenas, MapService, PlotAllocator, PlotService | Committed |
| W6 (changed) | Launch pads and parachute instead of a jetpack | Committed |
| W7-W8 | Island scenery, 90x90 plots (now 108x108), roaming creatures | Committed (02b6829, 902b5dd): scenery, roaming, 108 plots, plot ring 615, HD path kit, ponds. Uncommitted: Scenery lighting tweak. Importing PathKitHD.fbx is still the user's |
| B1 | One generator per arena, server-wide cap | Committed (2aa3b50), **untested in Studio**: each tagged generator binds to its arena's `GeneratorSpawnPoint` (`RidgeId` attribute), a placeholder is built on a point with none. Cap is `MaxLive` 144 and bursts 24 (tuned), not the 20 in the plan |
| B2 | Rise, hover, fade | Committed (4e69974); tuning (`RiseHeight` 40, `Distance` 150, `HoverTime` 30) in 902b5dd; `BubblePath.spec` now expects it (826a22e) |
| B3 | Shared skins, roll at pop, pity | Committed (1321462) |
| C1-C3 | Weapon base, Blaster, Sky Bow | Committed; Blaster moved to `Weapons/Blaster.luau`, `Range` 5000 (902b5dd) |
| C4 | Reveal, stash, selling, toast | Committed (0951971); delivered capsules go to a bag (e255f28) |
| 2.8a-c, 4.2a | Income, collect pad, cash counter | Committed (ee4f1f5, 902b5dd) |
| Capsule and carry | Parachute capsule, carry, deliver to collect pad | Committed (ee4f1f5, e255f28) |
| Hatch (new, not in v2 list) | Capsule bag, incubators, egg timer, hatch | Committed (e255f28). Schema v4. Hatch completion **unverified** |
| E1 | Catalog, Cash and Gems prices, PurchaseService, free Gems | Committed (902b5dd). Schema v2-v3. `Pricing.spec` fixed (826a22e) |
| E2 | Gem packs, receipts, `robuxIntent` | Committed (902b5dd). Schema v6. All product ids still 0; no real Robux test |
| E3 | Trails, weapon skins, shop UI | Committed (902b5dd). Schema v5. Shop buy/equip and trail playtested |
| J1 | Jetpack (paid) | Committed (902b5dd). Playtested after the climb fix |
| S1 | Treadmills, Speed Points | Committed (902b5dd). Schema v7. Playtested |
| S2 | Speed tiers, speed check | Committed (902b5dd). Tier purchase **unverified** (needs 50 SP); boosts added (uncommitted, **unverified**): throwing a Taco gives +20% for 10 s; Speed Potion (+50% for 5 min, 25 Gems, placeholder price) from a button in the Speed panel via the new `BuyBoost` remote, refused while running; the HUD meter shows the boost seconds left (`SpeedBoostEndsAt` attribute). Meter and in-server "Fastest players" list already existed. The global Fastest Players board is 6.6e; the rebirth keep is 2.13 |
| X1 | Sky raids (steal) | Committed (902b5dd). **Unverified** (needs 2 players); X2 defences not started |
| 2.6d | Feeding (ThrowFood, XP) | Committed (902b5dd). **Unverified** in Studio; `Feed.spec` only ran after the Studio copy was refreshed |
| 2.6c | Food tool and throw input | Code done, **unverified** (needs your 2-client test). Server puts one Food Tool per held food in the Backpack; a throw needs it equipped. `FoodController` sends only the aim; hand models are placeholder balls (2.6a assets missing). Taco speed boost not done (not in the 2.6c prompt) |
| 2.6e | Free food stand | Playtested OK (Dec 21, 2026), stands on the template's `FoodStandSpot`. `FoodStandService` builds a placeholder crate beside the incubators; owner uses it for 20 Bread Crumbs (`giveFood`), then 30 s wait. Numbers in `Config.FoodStand`. No countdown label yet (`ReadyAt` attribute is set) |
| 2.7a | Config.Growth, `Math/Growth` | Code done, **unverified** until RunTests is rerun: 10 levels, XP 10 x1.6 per level, anchors at levels 1, 3, 5, 7, 10 from the design table, in-between levels interpolated by me (tune `Config/Growth.luau`). `Growth.spec` has 7 tests. Incomes unchanged until 2.7b sets levels |
| 2.7b | GrowthService level-up | Code done, **unverified**. `FeedService` calls `GrowthService.check` after XP; saves the level (`DataService.setCreatureLevel`), `ScaleTo` tween (`Config.LevelUp`), `LevelUp` Fx to the owner, `LeveledUp` signal. Mutation roll hook (`rollMutation`) left empty for 2.11a. `RoamController` now follows the offset attribute while a creature grows; `PlotService` builds saved levels at their scale |
| 2.7c | XP bar and level over each creature | Code done, **unverified**. `XpBarController` shows `Lv N` and an XP bar over YOUR creatures only (other players' creatures have none), read from the model's `Level` and `Xp` attributes (`PlotService` now sets `Xp` at build). Look in `Config/XpBar.luau`. Milestone 2.6c, 2.6e, 2.7a-c is now code complete; 2.6c, 2.7a-c still need your test |
| 2.10b | Base lock | Code done, **unverified**. `LockService`: owner holds the LockButton prompt, plot `RaidLocked` true for 60 s (StealService already refuses, StealController hides prompts), wall visible, then 30 s cooldown. `LockController` makes the wall solid for non-owners only (client-side; the attribute is the real guard), hides others' lock prompts, shows the door countdown. Numbers in `Config.Lock`; `lockSeconds` is the 2.10c upgrade hook |
| 2.10c | Lock time upgrades | Code done, **unverified**. `Config.Upgrades.LockTime` (60 free, 75, 90, 120 s; placeholder cash prices 5K, 50K, 500K). Catalog items `LockTime2-4` in a "Base Lock" shop tab; new `requires` field, checked by PurchaseService (Cash, Gems and Robux paths), so tiers are bought in order. LockService uses the highest owned tier. Saved `upgrades.lockTime` is unused (ownership is the record). 2.13 rebirth must decide whether these reset. `LockTime.spec` |
| X2 | Raid defences | Code done, **unverified** (needs 2 clients). `DefenceService` + `DefenceController`, numbers in `Config/Defence.luau`. Schema v8 (`tearTokens`, player attribute `TearTokens`). Remotes `DefenceAction` (C→S, rate 2/s) and `Knockback` (S→C). Foam Hammer: free Tool in every Backpack, server handles `Tool.Activated`, pushes only thieves carrying a creature or intruders in your own plot; a hit on a carrier sends the creature home. Goo Trap (2 tokens, max 3) and Decoy (4 tokens, max 2) placed at your feet in your own plot; a non-owner who steps in, or steals the decoy, is anchored 3 s. Tear Tokens: +3 to the victim when a thief delivers. Revenge Mark: the thief gets a "REVENGE TARGET" billboard for 10 min; the victim runs 15% faster within 120 studs of them and has one free steal-back (cooldowns, lock, lock wall and protection ignored). Hammer, trap and decoy models are placeholders (ModelId 0). No shop tab: tokens are spent straight from the HUD buttons |
| Data load diagnostic | Profile blocker | DataService warns after `DataLoadWarnSeconds` (10) if a profile is still waiting, and in Studio prints the session start time. Cause not yet confirmed |
| 3.6b | Dash | Code done, **unverified**. Q, gamepad Y or a touch button (touch devices only, InputAction system). `DashController` pushes your body 70 studs/s for 0.25 s at once (LinearVelocity, flat only); `DashService` accepts it on a 6 s cooldown (0.3 s slack), alive, not in goo, not carrying, then exempts the speed check 1 s. Refused dashes get pulled back by the speed check. Numbers in `Config/Dash.luau` |
| 3.4a-c, e | Server events | Code done, **unverified**. `EventService`: first event 60 s after start, then one every 15 min by weight (`Config/Events.luau`), 3 min each; ReplicatedStorage attributes `EventId`, `EventEndsAt`, `NextEventAt`; toast to everyone on start; `Started`/`Ended` signals for 3.5. `Math/EventModifiers` is the one modifier table: BubbleService uses it for wave interval and burst (Bubble Storm), rare odds x3 (Lucky Bubbles) and pop mutation chances (Golden, Frozen, Blazing x10, Rainbow x5); SpeedService for Snowstorm walk speed x0.8. Taco Rain drops placeholder taco blocks near each player every 4 s; walking within 5 studs gives a Taco. Boss Brainrot has weight 0 until 3.5. `EventController`: countdown label under the speed meter, local visuals (gold tint, snow and cold tint, warm tint and haze, midnight with cycling rainbow tint), undone after. 3.4e: `AdminCommand` ForceEvent/EndEvent for game.CreatorId and `Config.Events.AdminUserIds`; debug panel "Start next event" and "End event". 3.4d music is yours. Mutation multipliers on level-up wait for 2.11 |
| 3.5b-d | Boss Brainrot | Code done; smoke-tested by me with the debug panel (spawn, HUD bar, full bar = defeat, +500K cash at 1 player, event ends). Your test still needed with real throws and 2 clients. `BossService` on the BossBrainrot event (now weight 10): placeholder burger of parts on `World.Hub.Ground.Disc` + `SpawnOffset`; hunger = 1M x players; FeedService `addTarget` hook counts only server-detected food hits (food XP each). Defeat: cash = hunger filled x 0.5, food pack (5 Taco, 1 Golden Burger) at 1%+ share, 2% exclusive creature for top 3 **disabled** (`ExclusiveCreatureId` empty: no Boss creature yet). Event end before defeat: boss leaves, no rewards. `BossController`: top bar + top 5 list. Debug "Feed boss 25%". 1M per player is unreachable with real food XP (Taco 10): tune in the tuning pass. Data-load blocker confirmed: a just-stopped session holds the ProfileStore lock, load takes ~50 s (logged) |
| 2.11a-c | Mutations | Code done, playtested solo (Dec 22, 2026). `GrowthService.rollMutation`: one roll per level gained, base chance x event + the food's chance (`Math/Mutation`); only a better one replaces the old. `MutationController` draws the look from the `MutatedCreature` tag and `Mutation` attribute (`Config/MutationFx`). Blazing and Rainbow are announced to the server, from level-ups and hatches |
| 2.12a | Food combos | Code done, playtested solo. `ComboService`, `Math/Combo`; numbers in `Config/Combos`, the recipe is server-only in `server/Data/ComboRecipes.luau`. The creature keeps its slot and mutation and restarts at level 1. The Secret's model (2.12b) is missing: placeholder block |
| 2.13a-b | Rebirth | Code done, playtested solo to rebirth 4. `RebirthService`, `Config/Rebirths` (10 rows), panel `RebirthController`. Resets cash, uncollected cash, creatures, stash, slot and lock upgrades; keeps half the speed tier (never below a Robux tier), Gems, food, items, capsules and eggs. Refused while a thief carries your creature. Rebirth 3's exclusive creature is **not set** (`creatureId` empty); titles are placeholders |
| Food shop (new, not in the list) | Foods had prices but were never sold, and held food was not saved | Code done, playtested solo. Shop tab Food, remote `BuyFood`, `Config.Feed.Shop`. Held food now lives in `PlayerData.foods`. Also fixed: the food hit area now grows with the creature |
| 6.1a-c | Login calendar | Code done, playtested solo on a throwaway save. `LoginService`, `Config/LoginRewards`, `Math/Login`, `LoginController`. An unclaimed day waits instead of being skipped. Placeholders: 3 Hot Sauces for Lucky Foods (5.2), random Legendary until `MonthlyCreature` is set (6.1d). Streak Saver needs the 25 R$ product id |
| 6.2a-b | Offline cash | Code done, playtested solo on a throwaway save. `OfflineService`, `Config/Offline`, `Math/Offline`, `OfflineController`. Uncollected offline cash is saved. 2x Collect needs a 10 R$ product id. Save version is now 9 |
| 6.3b-c | Spin wheel | Code done, playtested solo on a throwaway save. `SpinService`, `RewardService` (rewards shared with the login calendar), `Config/Spin`, `Math/Spin`, `SpinController`. Free spin per hour played; Extra Spin needs the 15 R$ product id and is hidden where PolicyService restricts paid random items. The wheel is drawn from frames until the 6.3a art (`Spin.Panel.WheelImage`). Spins from quests come with 6.5 |
| 6.4a | Playtime gifts | Code done, playtested solo on a throwaway save. `GiftService`, `Config/Gifts`, `Math/Gifts`, `GiftController`. Gifts at 5, 10, 20, 30, 45 and 60 min of this session (not saved). The design names no rewards: they are placeholders |
| 6.5a-c | Quests | Code done, playtested solo on a throwaway save. `QuestEvents`, `QuestService`, `Config/Quests`, `Math/Quests`, `QuestController`. 3 daily (UTC midnight) and 3 weekly (Monday), never two of one type; also pays Gems and free spins. Steal and Defend quests **unverified** (2 clients). |
| 4.4a-c | Creature Index | Code done, playtested solo on a throwaway save. `IndexService`, `Config/Index`, `Math/Index`, `IndexController`. A finished rarity row pays food or a cash boost, plus Gems. Row rewards are placeholders |
| 4.5a-b | Creature info card | Code done, playtested solo on a throwaway save. `CreatureCardController`, `CreatureActionService` (now owns the CreatureAction remote), `FeedService.feedBest`, `Config/CreatureCard`. Move slot is NOT built: creatures roam, so slots are not visible |
| 4.6a-e | Popups and feedback | Code done, playtested solo on a throwaway save. `IncomePopController`, `MutationRevealController`, `Effects/StealAlarm`, `Effects/CameraShake`, confetti in `LevelUpController`; toasts (4.6e) already existed. Steal alarm **unverified** with a real thief (2 clients). `Sounds.StealSiren` is a placeholder |
| 4.7a-b | Settings and codes | Code done, playtested solo on a throwaway save. `SettingsController`, `Effects/SettingsEffects`, `SettingsService`, `CodeService`, `Config/Settings`, `Config/Codes` (wording), `Math/Codes`. Real codes are server-only in `src/server/Data/CodeList.luau` (two samples). New remote `CodeResult`. No save version change. The game has no music yet |
| 4.1e | `Config.UiAssets` (existing id map, now registered in Config) and `Config.UiTheme` (colours, fonts, corners, outline, sizes, UI sound names) | Code done, **unverified**. `Config.Sounds.UiClick/UiOpen/UiClose` are placeholders (`rbxassetid://0`) |
| 4.1f | Reusable components `client/UI/Components`: Button (ButtonFx bounce + click sound, optional kit image/icon, disabled = grey + shake), Panel (own ScreenGui, header, close X, open/close tween, Opened/Closed), TabBar, Popup (backdrop, confirm/cancel). `UiSound` plays Config.Sounds names | Code done, **unverified**. Existing Shop UI not migrated to them yet |
| 6.6e (first board) | Hub leaderboard, cash per second | Committed (902b5dd). Playtested; other boards and weekly reset not done |
| Remaining [CC] mechanics (5.x, 6.6, 7.2-7.4, 8.1e, 8.2, 8.4, 8.5) | Passes, boosts, offers, Premium, analytics, tutorial, social, 5 leaderboards, update log, admin panel, live codes, bug reports, loading screen, sound hooks, glow, splats | Code done, playtested solo on a throwaway save (Dec 23, 2026), uncommitted. Schema v10. All values, prices and ids are placeholders: see TASKS.md "All remaining mechanics" |
| UI kit | Blender-rendered PNGs, `ButtonFx` | Committed (902b5dd). PNGs not uploaded; no asset ids in Config |

**Stabilised (Dec 21, 2026):** `DataMockInStudio` is `false` (826a22e); only DataService line 58 reads it, in Studio. `BubblePath.spec` and `Pricing.spec` had stale expectations, not code bugs (see TASKS.md). StyLua, Selene (0 warnings) and `rojo build` pass. The open Studio place ran stale copies of the two fixed specs because Rojo was not connected, so it still reported 2 failures. Uncommitted: Scenery lighting tweak, DataService session-end fix.

---

## 2. What v2 changes in existing code

| Existing code | Change | Step |
|---|---|---|
| `BaseService` (8-plot ring, `Config.Gameplay.Plot*`) | Becomes PlotService on tagged sockets. Reuse `ensurePads`, `placeCreature`, `addCreature`, `firstFreeSlot`, `tryUpgradeSlots` | W4 |
| `World/PlaceholderGenerator`, round-robin in `BubbleService` | One generator per cluster at tagged spawn points, relocating | B1 |
| `Math/BubblePath` (arc, then drift at height 6) | Horizontal exit, rise 120 studs, hover 6 s, escape | B2 |
| `BubbleService` rolls at spawn and sends `creatureId` | Roll at pop; the client gets only skin, seed and aura. Under v2 the current payload leaks the contents | B3 |
| `BubbleVisual`, `BubbleSpec`, `Creatures.bubbleSkin`, `CreatureModelsFolder` | Random skin from one shared pool, no creature inside. Shared models kept for the reveal | B3 |

Removed, never built: 2.3a-d (conveyor), 2.4a-c (buying), 3.2a-e (flat map), 3.3b-c, 4.3a-c (rebuilt in E1), 5.3c-f products (rebuilt in E1-E2), Skip Conveyor, Revenge product, Base Shield, 7.2c (Server Authority).

---

## 3. Modules

### Shared (`src/shared`)

| Module | Job |
|---|---|
| `Config/init` and one file per table | The only home for tuning numbers. New: `Catalog`, `World` (ridges, gaps, part budgets), `Weapons`, `Jetpack`, `Speed`, `Trails`. Existing: `Rarities`, `Creatures`, `Bubbles`, `BubbleSkins`, `Foods`, `Growth`, `Mutations`, `Upgrades`, `Rebirths`, `Events`, `Combos`, `Monetization`, `LoginRewards`, `Spin`, `Quests`, `Codes`, `Sounds`, `Gameplay`. Secret recipes and codes live in ServerStorage. |
| `Types`, `Remotes`, `Net` | Exported types; the single remote list; typed wrapper with validation and rate limits. |
| `Util/Signal`, `Trove`, `RateLimiter`, `WeightedRandom`, `NumberFormat` | Small shared helpers. |
| `Math/PlotAllocator` | Random free socket on the ridge with the fewest players (W3). |
| `Math/BubblePath`, `BubbleSpec`, `BubbleWaves` | Bubble position, look and wave timing. |
| `Math/HitTest` | Ray and stepped-arrow tests against a bubble sphere (C3). |
| `Math/Income`, `Growth`, `Mutation` | Pure economy math (2.8a, 2.7a, 2.11a). |

### Server (`src/server/Services`)

| Service | Job |
|---|---|
| `DataService`, `StateService` | Profile load, save and migration; replication of only what the client needs. DataService gains a release signal so pending cash is banked before the save (W4, 2.8). |
| `MapService` | Validates tagged sockets and generator points, counts sockets per ridge, shuffles (W3). |
| `PlotService` | Allocate, spawn and dissolve plots; creature pads and slot upgrades (W4, W5). Replaces BaseService. |
| `JetpackService` | Fuel, thrust, launch pads, void respawn under Server Authority (W6). |
| `BubbleService` | Generators, waves, spawn and expiry, aura decision, roll at pop, pity (B1-B3). |
| `WeaponService` | Shot intents, fire rate, magazine and draw state, hit validation, pop (C1-C3). |
| `CreatureService` | Owns creature instances; the only place ownership changes; slot and stash placement, sell, move (C4, 2.9, 4.5). |
| `IncomeService` | 1 Hz pending cash; collect pad (2.8). |
| `FeedService`, `FoodStandService`, `GrowthService` | Throwing, XP, levels (2.6, 2.7). |
| `PurchaseService` | Catalog purchases for Cash, Gems, Tear Tokens and Robux; intents and receipts (E1, E2). |
| `MonetizationService` | Game pass checks and effects. |
| `SpeedService` | Treadmills, Speed Points, speed tiers, boosts, WalkSpeed (S1, S2). |
| `StealService`, `LockService`, `DefenceService` | Raids, carrying, lock, hammer, trap, decoy, revenge (2.9, 2.10, X1, X2). |
| Later | `ComboService`, `MutationService`, `RebirthService`, `EventService` + `EventModifiers`, `BossService`, `AnnouncementService`, `OfferService`, `PremiumService`, `LoginService`, `OfflineService`, `SpinService`, `PlaytimeService`, `QuestService`, `SocialService`, `CodeService`, `LeaderboardService`, `AdminService`, `DebugService` (exists), `TelemetryService`, `WebhookService`, `TutorialService`, `VersionService`. |

BuyService, ConveyorService and ShopService are not built.

### Client (`src/client/Controllers`)

| Controller | Job |
|---|---|
| `BubbleController`, `Bubbles/BubbleVisual`, `GeneratorController`, `WaveHudController` | Bubbles, generator animation, wave countdown and arrow (exist). |
| `WeaponController` | Aim, fire and draw input, tracers, local effects, mobile aim assist (C1, C2). |
| `JetpackController` | Predicted thrust and fuel meter (W6). |
| `RevealController` | Pop reveal screen (C4). |
| `ShopController` | Catalog shop (E1). |
| `TrailController` | Draws each player's trail from a replicated id (E3). |
| `StateController`, `UIController` + components, `HudController`, `SideMenuController`, `HotbarController` | State mirror, UI kit, HUD, menu, weapon and food hotbar (4.1, 4.2). |
| `CreatureAnimator` | Creature animations by state (exists). |
| Later | Creature HUD, base signs, steal alarm, effects, announcements, events, boss, index, rebirth, settings, calendar, welcome back, spin, gifts, quests, offers, starter pack, update log, tutorial, sound, loading, debug and admin panels. |

---

## 4. PlayerData

Current fields (version 1, `src/server/Data/PlayerSchema.luau`): cash, rebirths, creatures, foods, upgrades, passes, boosts, discovered, indexRewards, login, lastOnline, playtime, quests, stats, settings, redeemedCodes, processedPurchases, flags, firstJoin.

v2 adds fields step by step, each with a version bump and a migration:

| Field | Step |
|---|---|
| `stash: { CreatureRecord }` (max 10), `pity: number`, `stats.pops` | B3, C4 |
| `weapon: string` (equipped) | C1 |
| `gems`, `tearTokens`, `owned: { [string]: boolean }`, weapon upgrade tiers | E1 |
| `purchaseIntents` | E2 |
| `equipped: { trail, gunSkin, bowSkin }` | E3 |
| `speedPoints`, `speedTier` (replaces `upgrades.walkSpeed`) | S1, S2 |
| `protectedUntil`, per-victim raid cooldowns (session only) | X1 |

Creature records are unchanged. Pending cash is not saved; it is banked on leave. Bans use a separate DataStore.

---

## 5. Remotes

Prompts and touches fire on the server and need no remote. All client to server traffic goes through `Net.on` with type checks and rate limits. Under Server Authority, movement input (jetpack, dash) travels as InputActions, not remotes.

**Existing:** `DebugCommand` (C→S), `WaveIncoming`, `BubbleSpawned` (S→C), plus the state remotes in `Remotes.luau`. B3 changes `BubbleSpawned` to `{ id, generatorId, skinId, aura?, seed, spawnTime, origin }`.

**New client → server**

| Name | Payload | Server validates |
|---|---|---|
| `FireShot` | `{ weapon, direction: Vector3, time }` | Owns and holds the weapon, fire rate or draw time, ammo, unit finite direction, time within tolerance, not in hub |
| `Reload` | `{}` | Weapon has a magazine and is not full |
| `SelectWeapon` | `{ weapon }` | Owned |
| `PurchaseRequest` | `{ itemId, pay: "Soft" \| "Robux" }` | Item exists and is available, not owned, unlock met, enough currency |
| `EquipItem` | `{ itemId }` | Owned, right category |
| `ThrowFood`, `CreatureAction`, `Rebirth`, claim remotes, `Spin`, `RedeemCode`, `SetSetting`, `AdminCommand`, `ReportBug` | as named | Ownership, ranges and rate limits, added by their steps |

**New server → client:** `ShotResult` (hit or miss, popped bubble id), `PopReveal` (creature, rarity, mutation, stashed), `JetpackFx` if needed, plus `StateDelta`, `Announcement`, `Toast`, `Fx`, `StealAlert`, `BossState`, `OpenPanel`, `SpinResult`, `AdminAccess`, `TutorialHint` with their steps.

**Attributes:** player `Cash`, `CashPerSec`, `Rebirths`, `Gems`, `TearTokens`, `JetFuel`, `TrailId`; plot `OwnerUserId`, `PendingCash`, `Locked`, `LockEndsAt`, `CooldownEndsAt`; creature `Uid`, `CreatureId`, `Level`, `Xp`, `Mutation`, `OwnerUserId`, `Carried`; ReplicatedStorage `EventId`, `EventEndsAt`, `NextEventAt`.

No RemoteFunctions.

---

## 6. Build order

All steps below are [CC] except W8. Each is playtested before the next.

Order: 0, B1-B3, C1-C4, 2.8 and 4.2a, E1-E3, J1, S1-S2, X1-X2, then the rest.

| # | Step | Done when |
|---|---|---|
| 0 | Commit the world work; record decisions | Clean tree |
| B1 | One generator per arena with `RidgeId`; server-wide 20-bubble cap | Both clients see one countdown; no wave at the cap |
| B2 | Horizontal exit, rise 120, hover 6 s, silent fade | Same position on both clients |
| B3 | Shared skins, aura only, roll and pity at pop, debug pop button | Only the aura differs by rarity |
| C1 | Weapon base, hotbar, saved weapons, shot intents, aim assist | Equipped weapon survives a rejoin |
| C2 | Bubble Blaster | Two shooters, one winner |
| C3 | Sky Bow | Full draw hits far, short draw falls short |
| C4 | Reveal, slot or stash, selling, toast | Full plot gives the stash warning |
| 2.8a-c, 4.2a | Income, collect pad, cash counter | Cash rises and can be collected |
| E1 | Catalog, soft currencies, PurchaseService | Bought item survives a rejoin |
| E2 | Developer products, intents, receipts | A replayed receipt grants nothing |
| E3 | Shop UI, skins, trails | Trail seen by the other client |
| J1 | Jetpack (paid catalog item) | Only owners can fly it |
| S1 | Treadmills and Speed Points | Turbo refuses a low tier |
| S2 | Speed tiers, boosts, meter, leaderboard, speed check | Forced client speed is pulled back |
| X1 | Sky raids, with 2.9a-e and 7.1d | Hit or fall returns the creature |
| X2 | Hammer, trap, decoy, tokens, revenge, with 2.10a-c | Each defence works |
| Later | 2.6 and 2.7 feeding and growth, 2.11-2.13, 3.x, 4.x, hooks, Bubble Storm, 8.x audio and polish, launch | As in GAME_DESIGN.md |

**Dependencies:** C2 and C3 need B2 (server path) and B3 (roll at pop). E1 needs income (2.8). J1 and E3 need E1. S2 needs E1 and only stores the rebirth rule until 2.13. X2 needs X1.

### Retention mechanics (added 2026-12-24)

From the economy review. Models, animations, sounds and effects these need are
listed in docs/ASSETS_NEEDED.md; the code uses stand-ins until they exist.

| # | Step | Status |
|---|---|---|
| R1 | Fuse 3 of one creature into a Golden one | Done, solo playtest |
| R2 | Pops speed up eggs | Done, solo playtest |
| R3 | Top poppers win Gems at Luck Fever | Done, solo playtest |
| R4 | Rebirth skill tree: tokens per rebirth, kept for good | Code done, solo playtest and a real save passed; two players and phones untested |
| R5 | Auto-sell hatched Commons and Uncommons on a full base | Code done, solo playtest and a real save passed; two players and phones untested |
| R6 | Expeditions: stashed creatures go away and bring back loot | Code done, solo playtest and a real save passed; two players and phones untested |
| R7 | Element team bonuses | Code done, solo playtest; two players and phones untested |
| R8 | Travelling merchant | Code done, solo playtest; needs a model |
| R9 | Exclusive boss, rebirth 3 and monthly creatures | Planned, needs models |
| R13 | Creature of the Hour | Done, tested with two players, live in v398 |
| R14 | Orders for spare creatures | Done, tested with two players, live in v398 |
| R15 | Wanted: bounty on repeat thieves | Done, tested with two players, live in v414 |
| R16 | Delivery Rush: capsules brought home back to back pay more | Done, tested in play, live in v436 |
| R17 | Hammer knocks rivals and their capsules in the bubble race | Done, tested with two players, live in v436 |
| R10 | Creature hats and collars | Later, needs models |
| R11 | Volcano, Ocean and Space islands | Later, needs models |
| R12 | Guilds and a shared sanctuary | Later |

Left out on purpose: bank interest (pays for not spending), trading (scams and
item copying, competes with stealing), level 10 prestige (income already grows
too fast).

---

## 7. Risks and handling

| Risk | Handling |
|---|---|
| Shot spoofing and aimbots | Client sends aim only; server builds the ray from its own character position, enforces fire rate, ammo and range, bounds the timestamp. Aim assist is cosmetic to the server. |
| Contents leaking before the pop | Nothing about creature or rarity is decided in replicated data except the aura style. Test that the payload has no such field. |
| Creature duplication | ProfileStore session lock; ownership changes only in CreatureService; carry returns on leave, fall or timeout. Cross-profile transfer is not crash-atomic (accepted). |
| Receipt loss or double grant | Intent saved before the prompt; grant recorded with the receipt id before `PurchaseGranted`; Gems fallback; `NotProcessedYet` if the profile is not loaded. |
| Paid random items | PolicyService check, a compliant alternative and shown odds for spins, Server Luck and anything random. |
| Server Authority constraints | Predicted code lives in shared modules bound to the simulation, state in attributes, input through InputActions. Check W6 against the rbx-server-authority skill. |
| Join races and full server | Allocator never yields; player cap set to 24 in place settings; kick with a message as a fallback. |
| Mobile performance | StreamingEnabled, per-island part budget, at most 20 bubbles, pooled visuals, short trails hidden at range. |
| Data loss | ProfileStore retries and BindToClose; failed load kicks; versioned migrations. |
| Secrets and admin abuse | Recipes, codes and admin ids in ServerStorage; whitelisted, logged commands. |

## 8. Open points

- **Bubble rise time** (B2): a Config value, to be tuned in play.
- **Gems for a receipt with no intent** (E2): the Gems-per-Robux rate.
- **Player cap:** the place is set to 60; set 24 in the Creator Hub.

## Verification (every step)

- `stylua --check src` and `selene src` pass; `rojo build -o test.rbxl` succeeds.
- In a Studio playtest: `require(game.ServerScriptService.Server.Tests.RunTests)()`.
- Playtest with Test → Clients and Servers, 2 or more clients.
- List the files changed and the Studio test steps, then stop.
- Every 5 to 10 steps: `/roblox-dev:review` on the changed files.
