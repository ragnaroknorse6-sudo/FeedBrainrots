# Feed a Brainrot: implementation plan (v2, Sky Islands)

## Context

The game: pop bubbles on floating sky islands to catch creatures, feed and grow them, earn cash, and raid other players' plots. `docs/GAME_DESIGN.md` is the merged design; `docs/GAME_DESIGN_V2.md` is the v2 source document. `CLAUDE.md` sets the rules: strict Luau, Rojo, server-authoritative, all tuning in Config, every remote listed in Remotes, player data only through DataService.

Every build step waits until you name it.

**Standing decisions**
- **Saving:** DataService wraps ProfileStore.
- **Placeholders:** until art exists, code uses plain parts; asset ids are `0` in Config and each step reports what is missing.
- **World:** code first on a plain-part block-out, art swapped in after, with no code change.
- **Movement:** Roblox Server Authority, switched on at W6.
- **Base lock:** the free door button with upgrades stays, plus a paid 60 s Base Lock item.
- **Game passes:** stay Robux-only. Everything else is in the catalog.
- **V2 defaults:** popped creature goes straight to the plot, Gems exist, 24 players, hub is a safe zone, mobile aim assist.

---

## 1. Done so far (at commit `942e0b8`)

| Step | What | State |
|---|---|---|
| 1.1-1.4 | Scaffold, layout, Config, Remotes, Net, utils | Committed |
| 7.1a-c | DataService, schema, StateService | Committed |
| 2.1a-b | Rarities and creatures | Committed, with uncommitted edits |
| 7.4a (minimal) | Debug commands and panel | Committed, with uncommitted edits |
| 2.5a-c | Base template, BaseService, slot upgrade | Committed (no shop UI for the upgrade) |
| Bubble part 1, server | BubbleService, BubblePath and tests | First version committed; rework uncommitted |
| Bubble part 1, client | Waves, visuals, skins, generator animation, wave HUD | Uncommitted |
| 2.2g | CreatureAnimator, animation sets, effects | Uncommitted |
| 2.2a-f, generator art | Creature and generator models | Sneakero committed; the rest uncommitted |

Not started: catching, feeding, growth, income, stealing, lock, mutations, rebirth, shops, events, boss, UI beyond placeholder HUDs, monetization, hooks, launch work.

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

**0. Commit the current uncommitted work**, so v2 starts from a clean tree.

### M1: World
| # | Step | Done when |
|---|---|---|
| W3 | Block-out (hub, 2 clusters, 4 ridges of 8), MapService, PlotAllocator with tests | Sockets validated and counted |
| W4 | PlotService | 2 and 8 clients, no errors |
| W5 | Plot template fits 60x60 with all 30 slots | No overlap between neighbours |
| W6 | Server Authority, jetpack, fuel HUD, launch pads, fall respawn | Nearest ridge reachable, farthest not |
| W1 | Blender world kit, your OK before export | Kit approved |
| W2 | Assemble hub and clusters, same tags, StreamingEnabled | No code change needed |
| W7 | Sky lighting and cloud sea | Looks right on mobile preview |
| W8 | [RS] 8-player test | Ridge full, no errors |

### M2: Catching (thinnest loop first)
B2 → B3 → C3 → C1 → C4. **Exit:** spawn on a plot, fly, shoot a bubble, own the creature, and it survives a rejoin. Then B1 and C2.

### M3: Economy basics
2.8a-c → 4.2a → 2.6b-e → 2.7a-c, with 2.2g already done. **Exit:** earn, collect, feed and level up.

### M4: Catalog
E1 → E2 → E3.

### M5: Speed
S1 → S2.

### M6: Stealing
2.9a-e and 7.1d with X1, 2.10a-c, 3.6b, then X2, 4.6c.

### M7: Depth
2.11-2.13, 3.4a-c/e, 3.5b-d, remaining 4.x UI, 3.1a tutorial.

### M8: Hooks and money extras
5.3g, 5.4, 5.5b, passes, 6.x.

### M9: Launch
7.2a/d/e, 7.3a/c/d, 7.4a (full), 7.4b, 8.x, 6.7.

**Dependencies:** W3 → W4 → W6. C3 needs B2 (server path) and B3 (roll at pop). C4 needs plot slots (W4). E1 needs income (2.8). E3 needs E1. S2 needs E1. X1 needs W6 and 2.9.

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

- **Speed (before S1):** the v2 doc reads "like Steal an Egg" as permanent purchasable tiers. Confirm.
- **Ridge counts:** the doc's "4 clusters, 4 ridges, several ridges per cluster" don't fit together. The block-out uses 2 clusters of 2 ridges; counts are Config and tags.
- **Stash full:** shots don't pop (assumed).
- **Secret:** poppable at its Config weight, no aura (assumed).
- **30 slots:** the current pad layout grows past a 60x60 plot; W5 rearranges it.

## Verification (every step)

- `stylua --check src` and `selene src` pass; `rojo build -o test.rbxl` succeeds.
- In a Studio playtest: `require(game.ServerScriptService.Server.Tests.RunTests)()`.
- Playtest with Test → Clients and Servers, 2 or more clients.
- List the files changed and the Studio test steps, then stop.
- Every 5 to 10 steps: `/roblox-dev:review` on the changed files.
