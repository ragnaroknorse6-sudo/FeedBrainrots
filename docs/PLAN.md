# Feed a Brainrot: implementation plan

## Context

`docs/GAME_DESIGN.md` describes a catch, feed, grow and steal game, built one step at a time. `CLAUDE.md` sets the rules: strict Luau, Rojo, server-authoritative, all tuning in Config, every remote listed in Remotes, and player data only through DataService. This plan fixes the architecture before any code is written, so each `[CC]` step lands in a known place. Once you approve it, this file is saved as `docs/PLAN.md`. Writing it is the only action approval triggers. Every build step still waits until you name it.

**Starting point:** commit `6b6fd35` has the scaffold from step 1.1:
- `src/server/init.server.luau` and `src/client/init.client.luau`, with the two-phase `init()`/`start()` bootstrap.
- `src/shared/Config.luau` and `src/shared/Types.luau`.
- `rokit.toml`, `selene.toml`, `stylua.toml` and CI.

**Decisions already made:**
- **Saving:** DataService wraps **ProfileStore**, which gives session locking, retries and BindToClose handling. You chose this. It is installed from Wally (`[server-dependencies]`). If it isn't published on Wally, it is vendored into `src/server/Packages/ProfileStore` with its licence header kept.
- **Layout:** step 1.2 renames `src/server/Systems` to `src/server/Services`, as CLAUDE.md requires. `Config.luau` becomes a folder (`src/shared/Config/init.luau` plus one file per table), and `Remotes` becomes `src/shared/Remotes.luau`.
- **Placeholders:** until `[FG]`/`[RS]` assets exist, coded steps use placeholder parts and models: coloured blocks named by creature id, and a generated base template. Asset ids are `0` placeholders in Config, and each step reports which ones are missing.

---

## 1. Modules

### Shared (`src/shared`, which maps to ReplicatedStorage/Shared)

| Module | Job |
|---|---|
| `Config/init` | Re-exports every config table, frozen. This is the only home for tuning numbers. |
| `Config/Rarities`, `Creatures`, `Foods`, `Growth`, `Mutations`, `Upgrades`, `Prices`, `Rebirths`, `Events`, `Combos`, `Monetization`, `LoginRewards`, `Spin`, `Quests`, `Codes`, `Sounds`, `Gameplay` | One file per table. `Gameplay` holds the loose numbers: spawn interval, steal hold, carry timer, walk speed, autosave interval, rate limits, and so on. `Combos` and `Codes` hold no secrets, because the client can read them. The secret recipe list and codes live in `ServerStorage` (see Risks). |
| `Types` | Exported types: `PlayerData`, `CreatureRecord`, `FoodId`, `RarityId`, `MutationId`, every remote payload, and `ClientState`. |
| `Remotes` | The single list of remote names and kinds. The server creates them in one folder at `init()`, and the client waits for that folder once. |
| `Net` | A typed wrapper around the remotes: `Net.on(name, handler, {rate, validate})` and `Net.fire`, `Net.fireAll`. Every server handler passes through validation and rate-limit middleware. |
| `Util/Signal` | A small typed signal for cross-service events, such as `CreatureLeveled` and `CashChanged`. |
| `Util/Trove` | Connection and instance cleanup, so nothing leaks. |
| `Util/RateLimiter` | Token bucket per player per key. |
| `Util/WeightedRandom` | Weighted pick for rarity, event, spin and mutation rolls. |
| `Util/NumberFormat` | Formats 1.2K, 3.4M, 5.6B and so on (4.2a). |
| `Math/Income` | Pure function: cash per sec = base × size × mutation × rebirth × pass, plus the friend, Premium and VIP bonuses (2.8a, 7.4b). |
| `Math/Growth` | Pure functions: xpNeeded(level), level from XP, scale and incomeMult (2.7a, 7.4b). |
| `Math/Mutation` | Pure function: rolls a mutation from the base chance plus food and event bonuses, and ranks mutations by "better" (2.11a, 7.4b). |
| `CreatureAnimator` | Plays the idle, walk, eat and carried animations by state, from animation ids in Config (2.2g). |
| `UIAssets`, `UITheme` | Icon name → asset id map. Colours, fonts and corner radius (4.1e). |

### Server (`src/server/Services`, which maps to ServerScriptService/Server)

| Service | Job |
|---|---|
| `DataService` | ProfileStore wrapper. Loads, session-locks, migrates, autosaves (3 min), and releases on leave and BindToClose. Kicks the player on load failure. Exposes typed getters and mutators, so nothing else touches DataStores (7.1a, 7.1b). |
| `StateService` | Replicates only what the client needs. Cash and cash per sec go out as player attributes. Foods, quests, settings, index and spins go out as `StateDelta` messages. Never sends the whole profile (7.1c). |
| `BaseService` | Assigns one of 8 plots on join, clones the base template, and spawns saved creatures onto their slots. Clears the plot on leave. Handles the slot count and the Extra Slots pass (2.5b, 2.5c, 5.3e). |
| `CreatureService` | Owns every creature instance and its uid ↔ record map. Ownership changes only here, through one atomic `transfer(uid, from, to)`. Moves creatures to slots, and handles sell and move-slot (2.4b, 2.9c, 4.5b). |
| `ConveyorService` | Every 3 s, rolls a weighted rarity (using EventModifiers and Skip Conveyor), spawns a pooled model and tweens it along the belt. Announces Legendary-or-higher spawns (2.3b, 2.3d, 7.3c). |
| `BuyService` | Handles the ProximityPrompt Buy trigger. Checks distance, cash, a free slot and that nobody else bought the creature, then charges the buyer and gives them the creature (2.4a–c). |
| `FeedService` | Takes a throw intent, spawns the food projectile on the server, and detects hits on the server. Adds XP (2x for favourite food), plays the eat animation and destroys the food. Also handles Auto Feeder and Feed Best (2.6c, 2.6d, 7.2b, 5.3e). |
| `FoodStandService` | Per-base bread crumb stand: refills 20 every 30 s (2.6e). |
| `GrowthService` | Handles XP thresholds and levelling up. Scales the model by tweening a NumberValue and calling `Model:ScaleTo` on each `Changed`, cleaned up by Trove when the tween ends. Triggers the mutation roll and the level-up effect (2.7b). |
| `MutationService` | Applies a mutation roll result and its visuals, and announces Rainbow and Blazing mutations (2.11a–c). |
| `ComboService` | Tracks each creature's last 4 foods with timestamps and transforms it into a Secret creature when a recipe matches (2.12a). |
| `IncomeService` | One loop at 1 Hz. Adds income to each base's pending cash attribute, with no per-second remote. Pays out on the collect pad, or automatically with Auto Collect (2.8a–c, 5.3e). |
| `StealService` | Handles steal prompts, carrying (weld, 60% speed, highlight, 25 s timer), delivery, owner tag-back and timeout. Returns creatures if the thief leaves. Rate-limited (2.9a–e, 7.1d). |
| `LockService` | Runs the lock button: lock period, laser wall, steal prompts off, then cooldown. Handles lock upgrades and the Base Shield product (2.10b, 2.10c). |
| `MovementService` | Applies walk speed, carry-speed upgrades and timed speed boosts (the Taco's +20% for 10 s), checks dash cooldowns, and flags speed and teleport hacks (3.6a, 3.6b, 7.2c). |
| `RebirthService` | Checks rebirth requirements, resets progress and grants rewards (2.13a). |
| `ShopService` | Validates and processes food and upgrade purchases for cash (3.3b, 3.3c). |
| `EventService` + `EventModifiers` | Runs a weighted event every 15 min for 3 min and replicates the current event and time left. `EventModifiers` is one table of multipliers that Feed, Growth, Mutation and Conveyor read (3.4a, 3.4b, 3.4e). |
| `BossService` | Runs the boss: the hunger bar is `Config.Gameplay.BossHungerPerPlayer` (50,000) × the number of players. Tracks per-player contribution and gives rewards on defeat (3.5b, 3.5c). |
| `AnnouncementService` | Sends server-wide banners for rare spawns, mutations, the boss and Server Luck buyers. |
| `MonetizationService` + `ProductHandlers` | Caches pass ownership on join. ProcessReceipt grants each purchase once, using processed ids saved through DataService. `ProductHandlers` has one function per product (5.3c–f). |
| `OfferService` | Turns game moments into offer popups, at most one per 5 min per player, and logs them (5.4a, 5.4b). |
| `PremiumService` | Applies the Premium perk (5.5b). |
| `LoginService` | Tracks the login streak and grants the calendar claim (6.1a, 6.1c). |
| `OfflineService` | Pays offline cash on join at 25%, capped at 8 h (12 h with VIP), plus the 2x collect product (6.2a, 6.2b). With the Auto Feeder pass, it also gives offline XP at 25% of normal Auto Feeder feeding (bread crumb every 10 s), with the same 8 h / 12 h cap. Level-ups are applied through GrowthService on join (5.3e, 6.2a). |
| `SpinService` | Banks one free spin per 60 min played, rolls on the server, and sells extra spins (6.3c). |
| `PlaytimeService` | Unlocks playtime gifts at 5, 10, 20, 30, 45 and 60 min (6.4a). |
| `QuestService` | Rolls daily and weekly quests and tracks progress from Signals (6.5b). |
| `SocialService` | Gives the group reward, applies the friend boost and handles Invite Friends (6.6b, 6.6d). |
| `CodeService` | Redeems codes from Config plus a DataStore-backed list, once per player (4.7b, 6.6c, 8.5e). |
| `LeaderboardService` | Runs the OrderedDataStore boards, the weekly reset and the Master Thief title (6.6e, 6.6f). |
| `AdminService` | Admin panel commands: kick, ban (DataStore), give cash, force event. Also the gated debug commands (3.4e, 7.2d, 7.4a). |
| `TelemetryService` | Wraps AnalyticsService funnel, economy and custom events (8.4a, 8.4b). |
| `WebhookService` | Sends bug reports and big purchases through the proxy, with no personal data (8.5c). |
| `TutorialService` | Advances `flags.tutorialStep` from game Signals: bought, fed, collected, locked. At minute 8, picks a nearby rich, unlocked base for the "Steal this?" hint (3.1a). |
| `VersionService` | Handles the update-log version and the limited-time creature window (6.7a, 6.7b). |

### Client (`src/client/Controllers`, which maps to StarterPlayerScripts/Client)

| Controller | Job |
|---|---|
| `StateController` | Holds the client mirror of `ClientState` from attributes and `StateDelta`, and fires change signals. |
| `UIController` + `UI/Components/{Button, Panel, TabBar, Popup, Toast}` | Root ScreenGui with one UIScale. Reusable components with bounce and open tweens (4.1f). |
| `HudController` | Cash counter, cash per sec, and lock status in the bottom left (4.2a). |
| `SideMenuController` | The 6 left-side buttons and the red-dot API (4.2b). |
| `HotbarController` + `ThrowController` | Equips foods with tap or keys 1–5, aims, and sends `ThrowFood` intents. Plays local throw effects (2.6c, 4.2c). |
| `MobileButtonsController` | Throw and Dash buttons through ContextActionService, shown on touch devices only (4.2d). |
| `MovementController` | Dash input; sends `Dash` (3.6b). |
| `AnnouncementController`, `EventController` | Banner (slide in, hold 4 s, slide out), event countdown and event visuals (2.3d, 3.4c, 4.2e). |
| `ConveyorController` | Builds billboards for belt creatures from their attributes (2.3c). |
| `CreatureHudController` | XP bar and level above each owned creature, and the creature info card on tap (2.7c, 4.5a, 4.5b). |
| `BaseController` | Collect-pad sign, door countdown and slot visuals (2.8c, 2.10b). |
| `StealController` | Red flash, siren and a 3D arrow to the thief (2.9d, 4.6c). |
| `FxController` | Floating +cash, level-up burst, mutation reveal, squash-and-stretch and rarity glows (4.6a, 4.6b, 4.6d, 8.2). |
| `BossController` | Hunger bar and top contributors (3.5d). |
| Panels: `ShopController`, `IndexController`, `RebirthController`, `SettingsController`, `CalendarController`, `WelcomeBackController`, `SpinController`, `GiftController`, `QuestController`, `OfferController`, `StarterPackController`, `UpdateLogController` | One panel each (4.3–4.7, 2.13b, 5.3g, 6.1b, 6.2b, 6.3b, 6.4a, 6.5c, 6.7a). |
| `TutorialController` | 4-step arrow tutorial (buy a creature, throw food, collect cash, lock your door) and the "Steal this?" highlight on the base the server picks (3.1a). |
| `SoundController` | Plays sounds by name from Config.Sounds, with volume from settings (8.1e). |
| `LoadingController` | Loading screen and ContentProvider preload (8.2d). |
| `DebugPanelController`, `AdminPanelController` | Shown only if the server says the player is allowed (7.2d, 7.4a). |

---

## 2. PlayerData schema (`Types.luau`, defaults in `DataService`)

```lua
export type CreatureRecord = {
	uid: string,            -- GUID; identity across steals and saves
	id: string,             -- Config.Creatures key
	level: number,          -- 1..10
	xp: number,
	mutation: string?,      -- Config.Mutations key, nil = none
	slot: number,           -- 1..slotCount
}

export type PlayerData = {
	version: number,                       -- 1
	cash: number,                          -- 100 (3.1)
	rebirths: number,                      -- 0
	creatures: { CreatureRecord },         -- { one free Common } given on first join
	foods: { [string]: number },           -- { BreadCrumb = 20 }
	upgrades: {
		slots: number,                     -- 0 (levels bought; slots = 10 + 2*level + rebirth/pass bonus, max 30)
		lockTime: number,                  -- 0 (index into 60/75/90/120)
		walkSpeed: number,                 -- 0 (18 + level, max 28)
		carrySpeed: number,                -- 0 (60% -> 80%)
	},
	passes: { [string]: boolean },         -- {} cache; re-verified on join
	boosts: { [string]: number },          -- {} effect key -> expiry unix time (2x cash 1h, shield, ...)
	discovered: { [string]: { [string]: boolean } }, -- {} creatureId -> mutations found ("None" = base)
	indexRewards: { [string]: boolean },   -- {} rarity rows claimed
	login: { lastDay: number, streak: number, claimedDay: number }, -- {0,0,0}
	lastOnline: number,                    -- 0
	playtime: { spinBankSeconds: number, spins: number }, -- {0, 0}
	quests: {
		daily: { rolledDay: number, list: { QuestProgress } },
		weekly: { rolledWeek: number, list: { QuestProgress } },
	},
	stats: { steals: number, weeklySteals: number, weekId: number, defends: number, bossHits: number },
	settings: { music: boolean, sfx: boolean, lowGraphics: boolean, hideAnnouncements: boolean },
	redeemedCodes: { [string]: boolean },  -- {}
	processedPurchases: { string },        -- {} capped at last 200 receipt ids
	flags: { starterPackShownAt: number, groupRewardClaimed: boolean, tutorialStep: number, lastSeenVersion: string },
	firstJoin: number,                     -- set on creation
}
-- QuestProgress = { id: string, progress: number, claimed: boolean }
```

- **Migrations:** a `MIGRATIONS[v]` table runs inside the ProfileStore load. Defaults are deep-copied for every new player.
- **Pending cash:** base pending cash is not saved. It moves into `cash` on leave, so nothing is lost.
- **Bans:** these go in a separate `Bans` DataStore, not in the profile.

---

## 3. Remotes (`Remotes.luau`)

ProximityPrompts (Buy, Steal, Lock button, shopkeepers) and touches (collect pad, tag-back, delivery) fire **on the server** and need no remote. All client→server traffic goes through `Net.on`, which validates types and rate-limits every call.

**Client → server (RemoteEvents)**

| Name | Payload | Server validates |
|---|---|---|
| `ThrowFood` | `{ food: string, target: Vector3 }` | Food exists and count > 0. Target is a finite Vector3 within throw range of the character. Rate limit about 4/s. Server spawns the projectile from the character's head. XP only on a server-detected hit. |
| `EquipFood` | `{ food: string }` | Food id valid and owned. |
| `Dash` | `{}` | Cooldown 6 s. Alive. Tells MovementService to allow a burst. |
| `BuyShopItem` | `{ kind: "Food"\|"Upgrade", id: string, qty: number? }` | Id in Config, qty is an integer 1–100, enough cash, upgrade not at max, rate limit. |
| `CreatureAction` | `{ uid: string, action: "Sell"\|"Move"\|"FeedBest", slot: number? }` | Caller owns the uid, creature not being carried, slot free and in range. Sell needs a server-issued confirm token. FeedBest spawns a server projectile. |
| `Rebirth` | `{}` | Cash ≥ requirement for the next rebirth. One at a time. |
| `ClaimLogin` | `{}` | Today not yet claimed. Streak state from saved data. |
| `ClaimOffline` | `{}` | A pending offline amount exists, and it is claimed once. |
| `ClaimGift` | `{ index: number }` | Session playtime ≥ threshold and not yet claimed. |
| `ClaimQuest` | `{ id: string }` | Quest is active, progress ≥ target, not yet claimed. |
| `ClaimIndexReward` | `{ rarity: string }` | Row complete, not yet claimed. |
| `Spin` | `{}` | Spins > 0. Server rolls the result and returns the slice through `SpinResult`. |
| `RedeemCode` | `{ code: string }` | String ≤ 32 chars. Code valid and active, not already redeemed. Rate limit 1/2 s. |
| `SetSetting` | `{ key: string, value: boolean }` | Key is in the allowed set. |
| `ClaimGroupReward` | `{}` | `IsInGroup` checked on the server. Not already claimed. |
| `AdminCommand` | `{ cmd: string, args: { any } }` | Caller UserId is the owner or in the admin list (server-only list). Command in a whitelist with typed args. Logged. |
| `DebugCommand` | `{ cmd: string, args: { any } }` | `RunService:IsStudio()` or admin. Otherwise ignored. |
| `ReportBug` | `{ text: string }` | Length ≤ 500, filtered, rate limit 1/min. |

**Server → client (RemoteEvents)**

| Name | Payload |
|---|---|
| `StateDelta` | Partial `ClientState`: foods, quests, settings, index, spins, boosts, login, gifts, tutorialStep. |
| `TutorialHint` | `{ step: number, targetBaseOwner: number? }` |
| `Announcement` | `{ kind, text, rarity? }` |
| `Toast` | `{ key: string, args: {any}? }` |
| `Fx` | `{ kind: "Collect"\|"LevelUp"\|"Eat"\|"MutationReveal", ... }` |
| `StealAlert` | `{ thiefUserId, uid, active: boolean }` |
| `BossState` | `{ hunger, max, top: {{userId, share}} }`, sent at most 2 Hz |
| `OpenPanel` | `{ panel: "Calendar"\|"WelcomeBack"\|"StarterPack"\|"UpdateLog"\|"Offer"\|"RebirthConfirm", data }` |
| `SpinResult` | `{ slice: number }` |
| `AdminAccess` | `{ admin: boolean, debug: boolean }` |

**Replicated attributes (no remote traffic):**
- **Player:** `Cash`, `CashPerSec`, `Rebirths`.
- **Base:** `PendingCash`, `Locked`, `LockEndsAt`, `CooldownEndsAt`, `OwnerUserId`.
- **Creature:** `Uid`, `CreatureId`, `Level`, `Xp`, `Mutation`, `OwnerUserId`, `Carried`.
- **ReplicatedStorage:** `EventId`, `EventEndsAt`, `NextEventAt`.

No RemoteFunctions are used, so the server never waits on a client.

---

## 4. Milestones ([CC] steps only, in build order)

**M1 Minimum playable.** You can buy, feed, grow and collect, and it saves.
1. **1.2** Folder layout, `Systems`→`Services`, plus the `Net`, `Signal`, `Trove` and `RateLimiter` utils.
2. **1.3** Config folder with empty tables.
3. **1.4** Remotes and Net.
4. **7.1b, 7.1a, 7.1c** Schema, DataService (ProfileStore) and StateService.
5. **2.1a, 2.1b** Rarities and creatures.
6. **7.4a (minimal)** Studio-only give-cash and spawn-rarity commands, for testing everything after this.
7. **2.5b, 2.5c** Bases and the slot upgrade. Server logic only; it is bought through ShopService later.
8. **2.3b, 2.3c, 2.3d** Conveyor.
9. **2.4a, 2.4b, 2.4c** Buying.
10. **2.6b, 2.6c, 2.6d, 2.6e** Feeding. Server projectile from the start, which covers 7.2b.
11. **2.7a, 2.7b, 2.7c** Growth.
12. **2.8a, 2.8b, 2.8c** Income.
13. **2.2g** CreatureAnimator. Placeholder ids until your 2.2f animation ids arrive.
14. **4.1e, 4.1f, 4.2a** UI assets and theme, components, and the cash HUD.

**M2 Steal game.** Two players can steal and defend.
- **2.9a–e** and **7.1d**: stealing, including returning creatures if the thief leaves.
- **2.10b, 2.10c**: base lock.
- **3.6a, 3.6b**: walk speed and dash.
- **4.6c**: steal alarm, folded into 2.9d.
- **7.2a–d**: security audit, speed checks and admin panel.

**M3 Depth.** Mutations, events, boss and the full UI work.
- **2.11a–c, 2.12a, 2.13a, 2.13b**: mutations, combos and rebirth.
- **3.1a** (new step): TutorialService and TutorialController, covering the arrow tutorial and the "Steal this?" hint.
- **3.3b, 3.3c, 3.4a–c, 3.4e, 3.5b–d**: shops, events and boss.
- **4.2b–e, 4.3a–c, 4.4a–c, 4.5a, 4.5b, 4.6a, 4.6b, 4.6d, 4.6e, 4.7a, 4.7b**: the remaining UI.

**M4 Money and hooks.** Passes, products, login and quests work.
- **5.3c–g, 5.4a, 5.4b, 5.5b**: monetization.
- **6.1a–c, 6.2a, 6.2b, 6.3b, 6.3c, 6.4a, 6.5a–c, 6.6b–f**: hooks.

**M5 Launch.** The checklist at the end of the doc is all ticked.
- **7.2e, 7.3a–d, 7.4a (full), 7.4b**: review, performance and testing.
- **8.1e, 8.2a–d, 8.4a, 8.4b, 8.5c, 8.5e, 6.7a, 6.7b**: audio, polish, analytics, webhooks, codes and live ops.

---

## 5. Dependencies and order changes

**Main chain:** 1.2 → 1.3 → 1.4 → 7.1 → 2.1 → 2.5b → 2.3b → 2.4b → 2.6d → 2.7b → 2.8a.
- Everything after 7.1 reads or writes cash and creatures through DataService.
- Buying needs a base slot, so 2.5b comes before 2.4b.
- Feeding needs owned creatures. Growth needs XP. Income needs levels.

**Order changes and why:**

1. **7.1a–c moves from the end of M1 to right after 1.4.** Buying, feeding and growth all mutate saved state. Building them on a temporary in-memory store and swapping later is a refactor. CLAUDE.md also says data goes through DataService only.
2. **2.5b moves before 2.3 and 2.4.** BuyService needs `firstFreeSlot`.
3. **A minimal 7.4a debug command moves into M1.** Without "give cash" and "force rarity" you cannot test buying a Rare without hours of grinding. The full debug panel stays in M5.
4. **2.6c is built with a server-side projectile, so 7.2b is satisfied from the start.** Otherwise 2.6c would be written client-trusting and then rewritten.
5. **`EventModifiers` is created as an empty table at 2.3b.** Conveyor, Feed and Growth read it from day one, and 3.4b only fills it in. Otherwise 3.4b means editing three finished services.
6. **The math moves into the pure `Math/*` modules at 2.7a, 2.8a and 2.11a.** Step 7.4b then only adds tests instead of extracting code.
7. **7.1c moves before 4.2a.** The HUD reads the replicated `Cash` attribute.
8. **7.1d moves from M1 to M2.** It is about stealing, which does not exist in M1.
9. **4.6c is merged into 2.9d.** They describe the same alarm. 4.6c becomes the polish pass on it.
10. **2.5c and 2.10c are split.** Their Config and server logic land in M1 and M2, but buying them goes through 3.3c ShopService (M3). Until then, test them with the debug command.

**Waiting on your [FG]/[RS] steps** (placeholders until then):
- 2.2f animation ids → 2.2g.
- 2.3a belt → 2.3b. I will spawn a placeholder belt if none is tagged.
- 2.5a BaseTemplate → 2.5b. Placeholder base generated in code.
- 2.10a lock parts → 2.10b.
- 4.1d icons → 4.1e.
- 5.3a pass and product ids → 5.3c.
- 6.6a group id → 6.6b.

**Decisions that change the design doc:**
- **New step 3.1a [CC] (M3):** TutorialController plus TutorialService, for the arrow tutorial and the "Steal this?" hint at minute 8.
- **Taco effect:** the thrower gets +20% walk speed for 10 s. It goes in `Config.Foods.Taco.effect = { kind = "SpeedBoost", mult = 1.2, duration = 10 }` and MovementService applies it (2.6b, 2.6d).
- **Boss hunger:** 50,000 × players, set as `Config.Gameplay.BossHungerPerPlayer` (3.5b).
- **Growth tween:** tween a NumberValue and call `Model:ScaleTo` on `Changed` (2.7b).
- **Auto Feeder offline XP:** 25% of normal feeding, with the same cap as offline cash, handled in OfflineService.

---

## 6. Risks and handling

| Risk | Handling |
|---|---|
| **Creature duplication** (steal and leave, rejoin races) | ProfileStore session lock. Creatures have uids, and only `CreatureService.transfer` changes ownership: one atomic in-memory move between two loaded profiles. If a thief leaves mid-carry, the creature goes back to the owner (7.1d). If the owner leaves mid-steal, the carry is cancelled and the creature stays with the owner's saved data. |
| **Cross-profile steal transfer is not crash-atomic** | Removing the creature from one profile and adding it to the other are two separate profile saves. If a server crashes between them, the creature can be lost or duplicated. **Accepted** for now: the window is tiny and both profiles autosave together. Revisit with a transfer log or escrow if trading is ever added. |
| **Data loss** (failed loads, shutdowns) | ProfileStore handles BindToClose and retries. A failed load kicks the player instead of starting a fresh profile. Migrations are versioned. Pending cash is paid out on leave. `processedPurchases` is capped so the profile stays small. |
| **Purchase double-grant or loss** | ProcessReceipt returns `PurchaseGranted` only after the grant is recorded in the profile. Granting is idempotent on PurchaseId. If the profile is not loaded, it returns `NotProcessedYet`. |
| **Fake food hits / XP farming** | The client only sends `ThrowFood` intents. The server spawns the projectile, owns its physics and detects the hit. Food counts are decremented on the server, and throws are rate-limited. |
| **Remote spam / malformed payloads** | `Net.on` middleware: strict type checks (reject NaN, inf, oversized strings and wrong types), plus per-player token buckets per remote. |
| **Steal exploits** (teleport, spam, locked base) | Prompts fire on the server. The server re-checks distance, lock state, shield, and that the thief carries nothing. Steal attempts have a cooldown. MovementService flags speed or teleport beyond max + margin and cancels the steal (7.2c). |
| **Cash exploits** (buy race, negative qty) | Integer qty bounds. One `trySpend` in DataService. The Buy prompt claims the creature atomically: first valid trigger wins, and later triggers are rejected. |
| **Secrets in client-readable Config** | Real combo recipes, code strings and admin ids live in `ServerStorage` server-only modules. Shared Config keeps only what the UI needs. |
| **Admin abuse** | The admin and debug remotes do nothing unless the server allows that UserId or the server is running in Studio. Commands are whitelisted with typed args and logged. |
| **Performance: income and timers** | One 1 Hz loop for all bases. Updates go out as attributes, never a remote per tick. No per-frame allocation. |
| **Performance: many creatures** (8 × 30 animated) | StreamingEnabled (7.3b). Animators play only for streamed-in creatures. Billboards are created on the client. |
| **Performance: conveyor and projectiles** | Pooled models (7.3c), a cap on live projectiles per player, and a lifetime cleanup through Trove. |
| **Big numbers** (rebirth 10x growth) | Luau doubles are exact to about 9e15. The number formatter supports T/Qa. Rebirth requirements are capped in Config if needed. |
| **DataStore budget** (leaderboards, codes, bans) | OrderedDataStore writes are batched about every 2 min. Code and ban lookups are cached per server, and every call goes through retry with backoff. |

---

## Verification (per step and per milestone)

**After every [CC] step:**
- `stylua --check src` and `selene src` both pass. CI runs them too.
- `rojo build -o test.rbxl` succeeds.
- I list the files changed and the Studio test steps, then stop.

**Studio playtests:**
- **Each step:** `rojo serve` with the Rojo plugin, then Play and follow that step's test notes.
- **Server and client:** use Test → Clients and Servers.
- **Shortcuts:** use the debug command (cash, rarity) to skip grinding.
- **M1 exit check:** buy, feed, level up and collect. Stop and rejoin, and the data is intact. Do 20 join/leave cycles with no loss (the launch checklist item).
- **M2 exit check:** 2 to 4 local clients steal, chase, tag back, lock and leave mid-carry.
- **From 7.4b on:** run the TestEZ tests on `Math/*`.
- **Every 5 to 10 steps:** run `/roblox-dev:review` on the changed files, as the doc says.
