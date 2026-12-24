# Feed a Brainrot: game design and build prompts

> **v2 (Sky Islands), merged Dec 20, 2026.** `GAME_DESIGN_V2.md` is the v2 source document; where the two differ, this file records the decision. Build order: `PLAN.md`. Step ids marked *removed* or *replaced* are never built.

Dec 15, 2026 TuffBoi

## Using this doc with Claude Code

Give Claude Code this whole doc once, in plan mode, so it plans the full architecture. Then feed it one step at a time with the template below. Steps tagged [CC] go to Claude Code; [FG], [RS], [Hub] and [EXT] steps are done by you in those tools.

### Setup (once)

1. Export this doc as Markdown (doc menu, Export, Markdown).

2. Run step 1.1 below in an empty folder, then save the export as docs/GAME_DESIGN.md in the project.

3. Create CLAUDE.md in the project root with the rules block below. Claude Code reads it every session.

4. Optional: connect the Roblox Studio MCP server to Claude Code (see Resources) so it can inspect your place and run playtests.

5. Run git init and commit after every finished step, so you can roll back.

### CLAUDE.md (paste into the project root)

```markdown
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
```

### Plan mode prompt (paste once, after pressing Shift+Tab to enter plan mode)

```text
Read CLAUDE.md and docs/GAME_DESIGN.md fully. Do not write code yet.
Make an implementation plan with:
1. Every module (server services, client controllers, shared modules) with a one-line job.
2. The typed PlayerData schema with defaults.
3. Every remote: name, direction, payload, and what the server validates.
4. Milestones for the [CC] steps. Milestone 1 = the minimum playable version from the doc.
5. Dependencies between steps, and any step order you would change and why.
6. Risks (exploits, data loss, performance) and how each is handled.
When I approve, save it as docs/PLAN.md.
```

### Step prompt template (one per message)

```text
Do step <id> from docs/GAME_DESIGN.md: <paste the step prompt>.
Follow CLAUDE.md and docs/PLAN.md. Only this step.
```

Example: Do step 2.6d from docs/GAME_DESIGN.md: Server FeedService: detect the food hitting a creature, check the creature is owned by the thrower, add XP (2x for favourite food), play eat animation, destroy the food. Follow CLAUDE.md and docs/PLAN.md. Only this step.

### Handing assets back to Claude Code

After an [FG] or [RS] step gives you an asset id, tell Claude Code: Add asset id <number> for <name> to Config.<table>. Every 5 to 10 steps, ask it to run /roblox-dev:review on the files changed since the last review.

### Step order at a glance

|Milestone|Steps|Done when|
|---|---|---|
|W World|W3 to W6, then W1, W2, W7, W8|Each player gets a sky plot and can jetpack between ridges|
|B and C Catching|B2, B3, C3, C1, C4, then B1, C2|You can pop a bubble and own what was inside|
|Economy basics|2.8, 4.2a, 2.6, 2.7|You can earn, collect, feed and grow|
|E Catalog|E1 to E3|Every item sells for soft currency or Robux|
|S Speed|S1, S2|Treadmills and speed tiers work|
|X Stealing|X1, X2 with 2.9, 2.10, 7.1d|Players can raid and defend|
|Depth, hooks, launch|2.11 to 2.13, 3.4, 3.5, 4.x, 5.x, 6.x, 7.x, 8.x|Checklist at the end is all ticked|

## How to use this doc

Feed a Brainrot is a catch, feed, grow and steal game. Build it block by block in the order below. Each step is one small prompt you paste into one tool. Finish and playtest a step before starting the next.

**Game in one line:** pop bubbles on floating sky islands to catch brainrot creatures, feed them so they grow and earn more cash, protect them in your base, and steal other players' creatures.

### Decisions (Dec 20, 2026; these override anything below that differs)

- **Generators:** one fixed generator per arena (ridge), at a GeneratorSpawnPoint with attribute `RidgeId`, one centre point per arena. No relocation.
- **Bubbles:** never pop on their own. At max height (120 studs above launch) a bubble hovers 12 s, then fades and despawns with no pop effect, sound, reward or roll. Only a player's hit pops it. 24 live bubbles are shared by the whole server; a generator skips a wave at the cap.
- **Contents:** at spawn the server decides only whether a bubble is Legendary or Mythic (aura). Those two tiers can't roll from other bubbles, and if 2 aura bubbles are alive the new one is normal. Creature, rarity and mutation are rolled at the pop. All four mutations roll at the 2.11 table's rates (Rainbow 1 in 500).
- **Movement:** launch pads go up, the parachute glides down. The jetpack is a separate paid catalog item (step J1). Server Authority stays off; S2's speed check allows for launch and parachute flight.
- **Weapons:** the GILL-O-WATT (gun) is free and the Sky Bow costs Cash.
- **Pop result:** next free slot, else a 10-creature stash. Stashed creatures move into free slots automatically, and creatures can be sold (in C4).
- **Stealing:** a carried creature returns on the owner's touch, a Foam Hammer hit, a fall or the thief leaving. No carry timer. The Foam Hammer is free; Tear Tokens buy traps and decoys.
- **Server:** 24 players, the hub is a safe zone, Gems are the cosmetic currency, mobile gets light aim assist.

### Which tool does what

|Tool|Use it for|Tag in prompts|
|---|---|---|
|Claude Code (with the roblox-dev plugin)|All Luau scripts, systems, data saving, security, UI code|[CC]|
|ForgeGUI|Creature 3D models, rigs and animations, UI icons and buttons, images, music, sound effects|[FG]|
|Roblox Studio|Placing models, building the map, wiring UI, playtesting, publishing|[RS]|
|Rojo + VS Code|Syncing Claude Code's files into Studio|[RS]|
|Roblox Creator Hub|Game passes, developer products, badges, analytics, thumbnails|[Hub]|
|External services (Discord, TikTok/YouTube, a Trello or Notion board)|Community, codes, update notes, marketing clips|[EXT]|

### Build order

1. Project setup (this section)

2. Core mechanics: creatures, bubbles, catching, feeding, growth, income, stealing, base lock, mutations, rebirth

3. World and gameplay: sky islands, plots, jetpack, events, boss

4. UI: HUD, shop, index, popups

5. Data saving and security (start saving early, harden before launch)

6. Monetization: passes and dev products

7. Hooks: login calendar, offline earnings, spin wheel, quests, group rewards

8. Audio, polish, testing and launch

Minimum playable version = the world (W), catching (B and C), income and collecting (2.8), the cash HUD (4.2a) and saving. Get that into a private test before adding anything else.

### Setup prompts

|#|Tool|Prompt|
|---|---|---|
|1.1|[CC]|Use the roblox-dev setup skill to scaffold a new Roblox project called FeedABrainrot with Rojo, Wally, Selene, StyLua and strict Luau.|
|1.2|[CC]|Using roblox-architecture, create the folder layout: server services, client controllers, shared modules, shared config. Add a bootstrap script on server and client that loads every module in order.|
|1.3|[CC]|Create a shared Config module with empty tables for Creatures, Foods, Rarities, Mutations, Upgrades, Prices. All tuning numbers will live here.|
|1.4|[CC]|Create a Remotes module that makes and returns all RemoteEvents and RemoteFunctions from one list, so every remote is registered in one place.|
|1.5|[RS]|Create a new Baseplate place, enable Studio API access and HTTP requests in Game Settings, then connect Rojo with rojo serve and the Rojo plugin.|
|1.6|[FG]|Create a style called Brainrot Toon: bright saturated colours, chunky rounded shapes, thick outlines, goofy faces, low-poly friendly for Roblox. Use it for every asset.|
|1.7|[EXT]|Create a Trello or Notion board with one column per block in this doc, and one card per step, so you can tick steps off.|

## Core mechanics

Every mechanic feeds one number: cash per second. Players pop bubbles to get creatures, feed them to grow, and every size level multiplies income. Stealing and mutations add risk and surprise on top.

**Income formula (server only):**

```text
cash per sec = base income × size mult × mutation mult × rebirth mult × pass mult
```

### 2.1 Creature roster and rarities

Start with 15 creatures (3 per rarity up to Legendary, 2 Mythic, 1 Secret). Add 1 to 2 per weekly update. All names and designs must be your own.

|Rarity|Bubble chance|Value range|Base income per sec|Example creature idea|
|---|---|---|---|---|
|Common|55.5%|50 to 500|1 to 5|Sneakero Toastini (toast with sneakers)|
|Uncommon|25.8%|1K to 10K|15 to 60|Bananito Ballerino (dancing banana)|
|Rare|12.5%|25K to 150K|200 to 800|Fridgerino Grumpo (fridge with legs)|
|Epic|6%|500K to 3M|3K to 12K|Capybara Turbina (jet-engine capybara)|
|Legendary|0.18%|10M to 80M|50K to 200K|Sharko Pizzeria (shark wearing a pizza)|
|Mythic|0.018%|300M to 2B|1M to 5M|Cosmo Spaghettini (space noodle)|
|Secret|0.002% or combo only|Not sold|20M+|Bubble (no aura) or a food combo (2.12)|

|#|Tool|Prompt|
|---|---|---|
|2.1a|[CC]|Fill Config.Rarities with Common to Secret: spawn weight, colour, glow, price range, income range.|
|2.1b|[CC]|Fill Config.Creatures with 15 entries: id, displayName, rarity, price, baseIncome, modelName, favouriteFood. Use the names from my design doc.|

### 2.2 Creature models (one creature at a time)

Do this loop for each creature. Finish one fully in Studio before making the next.

|#|Tool|Prompt|
|---|---|---|
|2.2a|[FG]|Using the Brainrot Toon style, generate a front-view concept image of Sneakero Toastini: a slice of toast with cartoon eyes and big red sneakers, plain white background.|
|2.2b|[FG]|Turn the approved Sneakero Toastini image into a 3D model, game-ready.|
|2.2c|[FG]|Remesh Sneakero Toastini to under 4,000 triangles for Roblox.|
|2.2d|[FG]|Rig Sneakero Toastini as a simple biped.|
|2.2e|[FG]|Create 4 animations for Sneakero Toastini: idle bounce, walk, eat (chomp), and wiggle while being carried.|
|2.2f|[RS]|Import the FBX with the 3D Importer, check scale (about 3 studs tall at size 1), set PrimaryPart, anchor it, and save it in ServerStorage/Creatures named by its id. Upload the animations and note their ids.|
|2.2g|[CC]|Add animation ids for Sneakero Toastini to Config.Creatures and make a CreatureAnimator module that plays idle, walk, eat and carried by state.|

### 2.3 and 2.4: Conveyor and buying (removed in v2)

Steps 2.3a, 2.3b, 2.3c, 2.3d, 2.4a, 2.4b and 2.4c are **removed**. Creatures now come from bubbles (B and C below).

### B. Bubble generators and bubbles

Each arena has one bubble generator that fires timed waves. A bubble rises to a maximum height and pops only when a player hits it. Nothing about a bubble reveals what it holds, except the aura on Legendary and Mythic ones.

- **Generator:** fixed at its arena's GeneratorSpawnPoint. A wave comes 20 to 35 s after the last one: 2 s windup, then 3 to 6 bubbles 0.4 s apart. The HUD shows a countdown and an arrow to the nearest generator.
- **Model contract:** PrimaryPart `Base`, Attachment `Nozzle`, optional `Dome`, `Lid`, `Gauge`.
- **Flight:** out horizontally, then up to 120 studs above launch with a sideways wobble, hover 12 s, then fade out. Position is a pure function of origin, spawn time, seed and now. At most 24 live on the server.
- **Contents:** rarity, creature and mutation are rolled on the server **at the pop**, with a pity timer (30 pops for Rare or better). The client never gets them earlier. Skins are random from one shared pool; size, speed, height and lifetime share one range.
- **Aura:** at spawn the server decides whether a bubble holds a Legendary or Mythic and sends only an aura style (gold pulse, or swirling multicolour with sparkles). At most 2 aura bubbles.
- **Events:** Bubble Storm changes only Config values.

|#|Tool|Prompt|
|---|---|---|
|B1|[CC]|One fixed generator per arena at its GeneratorSpawnPoint (RidgeId); 24 live bubbles shared by the server.|
|B2|[CC]|Horizontal exit, rise to max height, hover, fade out with no pop.|
|B3|[CC]|Roll contents at pop with the pity timer, shared random skins, server-decided aura (max 2).|

### C. Weapons and catching

Two weapons that only pop bubbles and never damage players. A player holds one at a time and switches from the hotbar. The hub is a safe zone.

| | GILL-O-WATT (gun) | Sky Bow |
|---|---|---|
|Style|Rapid single shots, tracer|Hold to draw, arrow arcs|
|Starter|4 shots/s, 150 studs, 12-shot charge, recharges 3 shots/s|1 s draw, 250 studs, pierce 1, arrow gravity|
|Upgrades|Range, fire rate, charge size, recharge speed|Range, draw speed, pierce (1 to 4), arrow speed|

**Hit validation:** the client sends only weapon id, aim direction and timestamp. The server checks fire rate and charge or draw state, builds the shot from the character's server position, tests it against each live bubble's computed position (0.15 s lag forgiveness), and the first valid hit wins. Mobile gets light aim assist on the client only.

**Pop result:** the bubble drops a mystery capsule under a small parachute. Its contents are rolled at the pop but never sent; only Legendary and Mythic show an aura.

- The popper has first claim for 5 s, then anyone can pick it up by touching it. One carried item at a time.
- Carrying slows movement to 85% and makes the parachute fall faster.
- Unclaimed for 45 s, it despawns. A carrier who falls into the cloud sea (or dies) drops it at their last safe ground spot with a fresh 5 s claim. A carrier who leaves loses it.
- Walking onto your own collect pad registers it: next free slot, else the 10-creature stash, then the reveal. With both full you keep carrying it, and your own shots do not pop bubbles.
- X1 stealing uses the same carry system (CarryService).

|#|Tool|Prompt|
|---|---|---|
|C1|[CC]|Weapon base: hotbar Tools, saved owned and equipped weapons, shot intents, mobile aim assist.|
|C2|[CC]|GILL-O-WATT: fire rate, self-recharge, tracer, server hit test.|
|C3|[CC]|Sky Bow: draw, arrow arc, pierce, server hit test.|
|C4|[CC]|Mystery capsule, carry and register at the collect pad; reveal; free slot or stash; selling; Legendary and Mythic toast.|

### 2.5 Plot slots

Each plot has 10 creature slots at start; upgrades add up to 30, and a plot is 90x90 studs. Creatures have no fixed places: they roam the plot, and the launch pad sits against one side. Plots are created and removed with the player (W4).

|#|Tool|Prompt|
|---|---|---|
|2.5a|[RS]|Done. BaseTemplate with slot pads tagged by SlotIndex, a collect pad and a door.|
|2.5b|[CC]|Done, then replaced by W4 (PlotService).|
|2.5c|[CC]|Done. Slot upgrade: +2 slots per upgrade, price from Config.Upgrades, max 30. Sold through the catalog (E1).|

### 2.6 Feeding

Food is the main action. Players grab food from a free food stand in their base, then throw it at their creatures. Each hit gives growth XP. Favourite food gives 2x XP.

|Food|Cost|XP|Side effect|
|---|---|---|---|
|Bread Crumb|Free, refills|1|None|
|Taco|100|10|Speed while carried|
|Ice Cream|1K|60|Chance of Frozen mutation|
|Hot Sauce|25K|400|Chance of Blazing mutation|
|Golden Burger|15 R$ or event|2,500|Higher Golden chance|

|#|Tool|Prompt|
|---|---|---|
|2.6a|[FG]|Generate 5 Brainrot Toon food 3D models: bread crumb, taco, ice cream cone, hot sauce bottle, golden burger. Under 1,500 triangles each.|
|2.6b|[CC]|Fill Config.Foods with id, cost, xp, mutationChance, effect.|
|2.6c|[CC]|Make a Food tool the player holds. Click or tap throws it in an arc toward the mouse or screen tap, using physics.|
|2.6d|[CC]|Server FeedService: detect the food hitting a creature, check the creature is owned by the thrower, add XP (2x for favourite food), play eat animation, destroy the food.|
|2.6e|[CC]|Add a free food stand in each base that refills 20 bread crumbs every 30 seconds.|

### 2.7 Growth

Creatures grow through 10 size levels. Each level scales the model and raises the income multiplier. XP needed rises 1.6x per level.

|Level|Scale|Income mult|
|---|---|---|
|1|1.0x|1x|
|3|1.3x|2x|
|5|1.7x|4x|
|7|2.2x|8x|
|10 (Mega)|3.0x|20x|

|#|Tool|Prompt|
|---|---|---|
|2.7a|[CC]|Add Config.Growth with 10 levels: xpNeeded (base 10, x1.6 each), scale and incomeMult from my table.|
|2.7b|[CC]|GrowthService: when XP passes the threshold, level up, tween the model scale with Model:ScaleTo, and fire a level-up effect to the owner.|
|2.7c|[CC]|Show an XP bar and level number above each owned creature.|

### 2.8 Income and collecting

Cash builds up per creature. Players step on the collect pad to grab it all, or have it auto-collected with a pass.

|#|Tool|Prompt|
|---|---|---|
|2.8a|[CC]|IncomeService: once per second, add each creature's cash per sec (formula above) to the base's pending cash. Do not send a remote every second.|
|2.8b|[CC]|When the owner touches the collect pad, move pending cash into their cash and fire a collect effect.|
|2.8c|[CC]|Show pending cash on a sign over the collect pad, updated every second from a replicated attribute.|

### 2.9 Stealing

Thieves launch and glide in, hold E for 1.5 s on a creature's shield bubble to pop it, and carry the creature home at 60% speed while others chase them. The parachute falls faster while carrying, and a beacon marks the carried creature across the map. It returns to its owner if the owner touches the thief, a Foam Hammer hits, or the thief falls or leaves.

**Safeguards:** 10 minute new player protection, 1 creature per raid, a per-victim cooldown, Base Lock, and Secret creatures cannot be stolen for their first 5 minutes. Offline players have no plot, so they cannot be robbed. The hub allows no stealing.

|#|Tool|Prompt|
|---|---|---|
|2.9a|[CC]|Add a Steal ProximityPrompt (1.5 s hold) on a shield bubble around creatures in other players' plots, hidden while locked or protected.|
|2.9b|[CC]|StealService: on steal, weld the creature above the thief's head, set walk speed to 60%, add a red highlight, and start a 25 s timer.|
|2.9c|[CC]|If the thief enters their own plot with a free slot, transfer ownership and keep growth level. If the owner touches the thief, or time runs out, return it home.|
|2.9d|[CC]|Alert the owner instantly with the thief's name, a red screen flash, a sound and an arrow.|
|2.9e|[CC]|Use roblox-security to make sure ownership changes only on the server and stealing cannot be spammed.|
|X1|[CC]|Sky raids with 2.9a-e: shield bubble, faster fall while carrying, beacon, fall returns the creature, the safeguards above.|
|X2|[CC]|Foam Hammer (knockback, no damage), Goo Trap (3 s stick), Decoy Creature, Tear Tokens, and the Revenge Mark: 10 minutes of a visible mark, +15% speed against the thief and a free steal-back.|

### 2.10 Base lock

Two ways to lock: the free button at the plot door (60 s locked, then 30 s cooldown, with duration upgrades), and a paid Base Lock catalog item (60 s).

|#|Tool|Prompt|
|---|---|---|
|2.10a|[RS]|Add a lock button part and a laser-wall part at the plot door.|
|2.10b|[CC]|LockService: pressing the button locks for 60 s (laser wall solid, steal prompts off), then 30 s cooldown. Show a countdown on the door.|
|2.10c|[CC]|Add lock duration upgrades: 60, 75, 90, 120 s, sold through the catalog.|

### 2.11 Mutations

A mutation is a coloured version of a creature with a big income boost. It can be rolled when a bubble pops or on any level-up, with higher odds during weather events and with certain foods.

|Mutation|Income mult|Normal chance per level-up|How to raise it|
|---|---|---|---|
|Golden|2x|1%|Golden Hour event, Golden Burger|
|Frozen|3x|0.5%|Snow event, Ice Cream|
|Blazing|4x|0.3%|Heatwave event, Hot Sauce|
|Rainbow|8x|0.2% (1 in 500)|Rainbow Night event|

|#|Tool|Prompt|
|---|---|---|
|2.11a|[CC]|Add Config.Mutations from my table. On level-up, roll for a mutation using base chance plus food and event bonuses. One mutation per creature; a better one replaces a worse one.|
|2.11b|[CC]|Apply mutation visuals: Golden metallic colour, Frozen ice-blue with snow particles, Blazing orange with fire particles, Rainbow cycling colours.|
|2.11c|[CC]|Announce Rainbow and Blazing mutations server-wide.|

### 2.12 Food combos and Secret creatures

Feeding one Mythic creature a set order of foods within 30 seconds turns it into a Secret creature. On any other rarity the foods are just eaten. Recipes are hidden in-game, so players share them on TikTok and Discord.

|#|Tool|Prompt|
|---|---|---|
|2.12a|[CC]|Track the last 4 foods fed to each creature with timestamps. If they match a recipe in Config.Combos within 30 s, transform it into the recipe's Secret creature with a big effect.|
|2.12b|[FG]|Generate the Secret creature in Brainrot Toon style, then run 2.2b to 2.2f for it.|

### 2.13 Rebirth

At a cash goal, players can rebirth. They lose cash, creatures and upgrades but get a permanent income multiplier, more slots and a new base skin.

|Rebirth|Cash needed|Permanent income mult|Reward|
|---|---|---|---|
|1|5M + jobs (Config.RebirthJobs)|1.5x|+2 starting slots|
|2|10M|2x|Neon base skin|
|3|100M|3x|Exclusive creature|
|Each after|10x previous|+1x|New title|

|#|Tool|Prompt|
|---|---|---|
|2.13a|[CC]|Add Config.Rebirths from my table. RebirthService: check cash, reset cash, creatures and upgrades, raise rebirth count and apply rewards.|
|2.13b|[CC]|Add a rebirth confirmation popup that lists what you lose and what you gain.|

## World and gameplay

A fixed map of floating islands above a cloud sea in the Brainrot Toon style, built from modular Blender pieces. One world per server, up to 48 players. Plots are the only part created and removed at run time.

**Arena layout (approved with W1, Dec 20, 2026; replaces floating ridge strips):** six arenas of 8 plots (three until Dec 24, 2026) in a ring round the hub and the waterpark, 1850 studs from the middle (joiners fill one arena before the next), each a floating island with its generator in the middle and its plots (90x90) on a 500-stud-radius circle facing it, with a cloud sea below. One arena is one ridge (`RidgeId`). Every number is in Config.World and Config.Scenery.

**Server size:** 48 plots, so up to 48 players. The player cap is set in the Creator Hub and must not be higher than the plots.

|Term|Meaning|
|---|---|
|Hub island|Spawn point with treadmills, shop, spin wheel, daily rewards. No popping, no stealing|
|Island cluster|A group of ridges plus one generator zone (default 4)|
|Ridge|A floating strip with up to 8 plot sockets|
|Plot socket|Part tagged PlotSocket with a RidgeId attribute|
|Plot|The player's base: slots, collect pad, name sign, spawn point|
|Generator spawn point|Part tagged GeneratorSpawnPoint with a RidgeId attribute|

**Plot lifecycle:** on join, a random free socket on the fullest ridge with room (one arena fills before the next); every socket has an empty base from server start, which the player claims and their creatures load onto; on leave, save, empty the base, free the socket; on rejoin, a new random socket. The player cap equals the sockets in use (24), with at least one spare ridge.

**Travel:** jumping on a launch pad throws a player into the sky; Space opens and closes the parachute. Falling into the cloud sea respawns the player at their plot and returns any carried creature. The jetpack is a paid catalog item (J1). StreamingEnabled is on.

**World kit (W1):** arena base, plot pad, void swirl and cloud sea; island chunks in 3 sizes; straight, curved and end-cap ridge segments (not used by the arena); hub base with 3 treadmill lanes and spin stage; launch pad, 4 cloud puffs, rocks, crystals, flags. Shop, tree and grass models come from the owner. Positions and colours are in assets/world/WorldKit_layout.json. Stud scale, one colour per mesh, under 3,000 triangles per piece and 25,000 per island, upright FBX (-Z forward, Y up) in assets/world/.

### 3.1 Session flow (first 10 minutes)

1. Spawn on your own plot with 100 cash, 20 bread crumbs and a free Common creature.

2. A 4-step arrow tutorial: pop a bubble, throw food, collect cash, lock your door.

3. First level-up within 60 seconds and first upgrade within 3 minutes, so early progress feels fast.

4. First event countdown appears at minute 5.

5. At minute 8 a nearby rich plot is highlighted with a "Steal this?" hint, to teach stealing.

### 3.2 Map layout (replaced in v2)

Steps 3.2a to 3.2e (flat plaza) are **replaced** by W1, W2 and W7.

### W. World build steps

Built on a plain-part block-out first (W3 to W6), then dressed with art (W1, W2, W7).

|#|Tool|Prompt|
|---|---|---|
|W3|[CC]|Block-out of the hub and 2 clusters with 4 ridges of 8 tagged sockets and generator points; MapService validates tags and attributes, counts and shuffles sockets; pure Math/PlotAllocator with tests.|
|W4|[CC]|PlotService replaces the BaseService plots: allocate, spawn at SpawnPoint, name sign, load creatures, save then dissolve on leave, full server, same-frame joins.|
|W5|[CC]|Make the plot template fit a 60x60 socket with all 30 slots.|
|W6|[CC]|Server Authority, jetpack, fuel HUD, launch pads, void respawn.|
|W1|[CC] Blender|Build the world kit, show screenshots, export after approval.|
|W2|[CC] Studio|Assemble the hub and clusters from the kit with the same tags; StreamingEnabled.|
|W7|[CC] Studio|Sky lighting, cloud sea, skybox.|
|W8|[RS]|8-player test: fill a ridge, no Output errors.|

### 3.3 Shop stall

The hub shop stall opens the catalog shop (E1). Steps 3.3b and 3.3c are **replaced** by E1; 3.3a (shopkeeper art) is optional.

### 3.4 Server events (every 15 minutes)

One random event runs for 3 minutes. A countdown is always on screen. Events are the reason to stay online.

|Event|Effect|
|---|---|
|Taco Rain|Free tacos fall from the sky for 3 min|
|Golden Hour|Golden mutation chance x10|
|Snowstorm|Frozen mutation chance x10, slower walking|
|Heatwave|Blazing mutation chance x10|
|Rainbow Night (rare, 5%)|Rainbow mutation chance raised (multiplier in Config)|
|Lucky Bubbles|Rare bubble odds x3|
|Bubble Storm|Shorter wave interval, bigger bursts|
|Boss Brainrot|Giant boss appears (3.5)|

|#|Tool|Prompt|
|---|---|---|
|3.4a|[CC]|EventService: every 15 min pick a weighted random event from Config.Events, run it for 3 min, and replicate the current event and time left to all clients.|
|3.4b|[CC]|Implement each event effect by changing multipliers in one EventModifiers table that Feed, Growth and Bubble services read.|
|3.4c|[CC]|Add event visuals: Taco Rain falling props, Golden Hour yellow light tint, Snowstorm snow particles, Heatwave heat haze, Rainbow Night rainbow sky.|
|3.4d|[FG]|Generate a short looping music track for each event: upbeat Latin for Taco Rain, shiny chimes for Golden Hour, icy synth for Snowstorm.|
|3.4e|[CC]|Add an admin command to force an event, for testing and live-ops (owner only).|

### 3.5 Boss Brainrot event

A giant creature lands on the hub island. All players throw food at it together. When its hunger bar is full, everyone who hit it gets rewards based on damage share.

|#|Tool|Prompt|
|---|---|---|
|3.5a|[FG]|Generate a huge boss creature in Brainrot Toon style: a giant angry hamburger with legs. Model, remesh under 8,000 triangles, rig, and animate idle, roar, eat and defeated.|
|3.5b|[CC]|BossService: spawn the boss on the hub with a hunger bar of 1M x number of players. Every food hit fills the bar by its XP. Track contribution per player.|
|3.5c|[CC]|On defeat, give rewards by contribution: cash, food packs, and a 2% chance of an exclusive Boss creature for top 3.|
|3.5d|[CC]|Show a boss hunger bar at the top of every screen and a top-contributors list.|

### 3.6 Movement and speed

Base walk speed 16, cap 48. Speed is a permanent stat: tiers bought with Speed Points and Cash (or Robux), plus temporary potions and the Taco (+20% for 10 s). Rebirth keeps 50% of the speed tier. A HUD speed meter and a Fastest Players leaderboard. The server alone sets WalkSpeed; speed cheats are blocked by Server Authority.

|#|Tool|Prompt|
|---|---|---|
|3.6a|[CC]|Replaced by S1 and S2. The carry speed upgrade (60% up to 80%) stays and is sold through the catalog.|
|3.6b|[CC]|Add a short dash (Q or a mobile button) with a 6 s cooldown, so chases feel fun.|
|S1|[CC]|Hub treadmills (Slow, Fast, Turbo) paying Speed Points each second; higher tiers need a minimum speed tier; standing still pays less.|
|S2|[CC]|Speed tiers, boosts, HUD meter, rebirth keeps part of the tier.|

## UI

Design for mobile first: most players are on phones. Big buttons along the bottom and left, nothing important in the top-right corner (Roblox menu sits there), and every number animates when it changes.

**UI rules for every screen:** Scale sizing with UIAspectRatioConstraint, one UIScale for the whole ScreenGui, buttons at least 60 px on phone, chunky cartoon font (Fredoka One or Luckiest Guy), thick UIStroke outlines, a bounce tween on every press.

### 4.1 UI art kit (make first)

|#|Tool|Prompt|
|---|---|---|
|4.1a|[FG]|Generate a Roblox game UI kit in Brainrot Toon style: rounded buttons in green, yellow, red and blue, a panel frame, a close X button, a tab button, with thick dark outlines. Transparent background.|
|4.1b|[FG]|Generate 12 UI icons, transparent background, same style: cash stack, robux-style gem, food bowl, shop cart, book (index), gift box, spin wheel, lock, rebirth arrows, settings gear, trophy, bell.|
|4.1c|[FG]|Remove background from any icon that has one, then export each as a separate PNG.|
|4.1d|[RS]|Upload all icons with the Asset Manager and copy their asset ids.|
|4.1e|[CC]|Create a shared UIAssets module that maps icon names to asset ids, and a UITheme module with colours, fonts and corner radius.|
|4.1f|[CC]|Use roblox-ui to make reusable components: Button (with bounce tween and click sound), Panel (with open and close tween), Tab bar, Popup.|

### 4.2 HUD (always on screen)

|Element|Position|Behaviour|
|---|---|---|
|Cash counter + cash per sec|Top centre|Counts up smoothly, pops and turns green on gain|
|Event countdown|Top centre, under cash|Shows next or current event with icon|
|Side menu buttons|Left side|Shop, Index, Gifts, Spin, Rebirth, Settings, with red dots for new items|
|Food hotbar|Bottom centre|Food slots with counts, tap to equip|
|Throw and Dash buttons|Bottom right (mobile)|Large circular buttons|
|Lock button status|Bottom left|Shows lock time left or cooldown|
|Announcement banner|Top, slides in|Server rares, mutations, boss|

|#|Tool|Prompt|
|---|---|---|
|4.2a|[CC]|Build the cash counter: number tweens from old to new value, abbreviates (1.2K, 3.4M, 5.6B), and shows cash per sec under it.|
|4.2b|[CC]|Build the left side menu with 6 icon buttons from UIAssets, each opening its panel, with a red notification dot API.|
|4.2c|[CC]|Build the food hotbar: up to 5 food slots with icon and count, tap or 1 to 5 keys to equip.|
|4.2d|[CC]|Build mobile Throw and Dash buttons with ContextActionService, shown only on touch devices.|
|4.2e|[CC]|Build the event countdown and the announcement banner that slides in, holds 4 s, and slides out.|

### 4.3 Shop panel (built in E1)

Tabs by catalog category. Each card shows icon, name, effect, a soft-currency price and a Robux price. Steps 4.3a to 4.3c are **replaced** by E1 and E2.

### 4.4 Creature Index (collection book)

A grid of every creature. Undiscovered ones are black silhouettes with ???. Each found creature shows which mutations you have found for it. Completing a rarity row gives a reward.

|#|Tool|Prompt|
|---|---|---|
|4.4a|[CC]|Save a discovered list per player: creature id plus mutations found.|
|4.4b|[CC]|Build the Index panel: grid grouped by rarity, silhouettes for unknown, ViewportFrame 3D spin preview on click.|
|4.4c|[CC]|Show progress per rarity (7 of 15 found) and give a reward (cash boost or food pack) when a rarity row is complete.|

### 4.5 Creature info card

Tap a creature in your base to see its stats and actions.

|#|Tool|Prompt|
|---|---|---|
|4.5a|[CC]|On click or tap of an owned creature, open a card: name, rarity, level, XP bar, mutation, cash per sec, favourite food.|
|4.5b|[CC]|Add card buttons: Sell (for 50% of price, with confirm), Move slot, Feed best food.|

### 4.6 Popups and feedback

|#|Tool|Prompt|
|---|---|---|
|4.6a|[CC]|Floating +cash numbers above the collect pad and each creature on income.|
|4.6b|[CC]|Level-up burst: confetti particles, a LEVEL UP text pop, camera shake of 0.2 s.|
|4.6c|[CC]|Steal alarm: red screen edge flash, siren sound, and a 3D arrow pointing at the thief until the steal ends.|
|4.6d|[CC]|Mutation reveal: screen dims, creature spins in a ViewportFrame, mutation name appears with its colour.|
|4.6e|[CC]|Generic toast notifications for small messages (Not enough cash, Base full).|

### 4.7 Settings

|#|Tool|Prompt|
|---|---|---|
|4.7a|[CC]|Settings panel with toggles: music, sound effects, low graphics (turns off particles), hide other players' announcements. Save to player data.|
|4.7b|[CC]|Add a code redeem box in Settings that calls a server CodeService (codes from Config, one use per player).|

## Economy and monetization

Money comes from many small, optional purchases. Every catalog item can be earned by playing or bought with Robux, so free players stay.

### E. One catalog, two ways to pay

Every item lives in `Config.Catalog` with: id, category, name, rarity (display only), soft currency and price, Robux tier, effect or cosmetic data, unlock requirement, limited-time flag. One PurchaseService handles both ways to pay.

|Currency|Earned from|Pays for|
|---|---|---|
|Cash|Creatures|Weapons and upgrades, plot slots, speed tiers, jetpack tiers|
|Gems|Quests, spin, login, events|Skins, trails, looks|
|Tear Tokens|Having a creature stolen|Goo Traps, Decoys, Foam Hammer|

**Robux:** one developer product per price tier (25, 50, 99, 199, 399, 799). The server checks ownership, saves a short-lived purchase intent, then prompts. The receipt handler grants from the intent and records the receipt id; with no intent it grants Gems of equal value. Anything random bought with Robux (or Robux-bought currency) needs a PolicyService check and shown odds.

**Skins and trails:** cosmetic only. One trail equipped; the server replicates its id and clients draw it, hidden beyond 150 studs.

|#|Tool|Prompt|
|---|---|---|
|E1|[CC]|Config.Catalog, PurchaseService, Gems and Tear Tokens, shop UI, upgrades.|
|E2|[CC]|Robux tiers, purchase intents, idempotent receipts, Gems fallback, policy checks.|
|E3|[CC]|Weapon skins and trails.|

### 5.1 Game passes (one-time, Robux only)

|Pass|Price|Effect|
|---|---|---|
|Starter Pack|49 R$ (shown once, first 3 days)|Rare creature, 2x cash for 1 hour, 50 tacos|
|2x Cash|199 R$|Permanent 2x income|
|Auto Collect|149 R$|Pending cash goes to wallet automatically|
|Auto Feeder|249 R$|Feeds creatures bread crumbs every 10 s, even offline growth|
|Extra Slots|179 R$|+5 plot slots (within the 30 maximum layout)|
|VIP|299 R$|Chat tag, gold name, 10% more cash, VIP lounge, daily VIP gift|
|Fast Steal|99 R$|Steal hold time 1.5 s to 0.8 s|

### 5.2 Consumables (catalog items)

|Item|Price|Effect|
|---|---|---|
|Base Lock|25 R$ tier|60 s no stealing (replaces Base Shield)|
|Lucky Food Pack|25 R$ tier|5 foods with 3x mutation chance|
|Golden Burger|25 R$ tier|Big XP food with Golden boost|
|Cash Bundles|25 / 99 / 199 R$ tiers|Scale with the player's cash per sec|
|Streak Saver|25 R$ tier|Keeps login streak after a missed day|
|Server Luck x2|50 R$ tier|15 min of double rare odds for everyone (buyer announced)|

Skip Conveyor and Revenge are **removed**: revenge is now a free steal-back.

**Rules:** cash bundles must scale with progress. Server-wide boosts announce the buyer. Any random paid item must show its odds.

### 5.3 Build steps

|#|Tool|Prompt|
|---|---|---|
|5.3a|[Hub]|Create each game pass and one developer product per Robux tier in Creator Hub. Copy their ids.|
|5.3b|[FG]|Generate a 512x512 icon for each pass and catalog item category.|
|5.3c to 5.3f|[CC]|Replaced by E1 and E2 for products. Pass checks on join (UserOwnsGamePassAsync) and their effects (2x Cash, Auto Collect, Auto Feeder, Extra Slots) remain.|
|5.3g|[CC]|Starter Pack popup: show once after the first 2 minutes of play for new players, with a 72-hour timer.|

### 5.4 Smart offers (when players are most likely to buy)

|Moment|Offer|
|---|---|
|Right after being robbed|Base Lock and Foam Hammer|
|Plot full|Extra Slots|
|An aura bubble escaped|Weapon upgrade|
|Event starting|Lucky Food Pack|
|Missed a login day|Streak Saver|

|#|Tool|Prompt|
|---|---|---|
|5.4a|[CC]|Write an OfferService that listens for game moments (robbed, plot full, aura bubble escaped, event start) and shows a small offer popup, at most one every 5 minutes per player.|
|5.4b|[CC]|Log every offer shown and bought with AnalyticsService custom events so I can see which offers convert.|

### 5.5 Extra earners

|#|Tool|Prompt|
|---|---|---|
|5.5a|[Hub]|Turn on Premium Payouts and add a Premium-only perk: 10% more cash and a free daily food pack.|
|5.5b|[CC]|Detect Premium players with MembershipType and apply the perk.|
|5.5c|[Hub]|Enable Private Servers at 100 R$.|
|5.5d|[FG]|Generate Brainrot Toon UGC-style accessory concepts (creature hats, pizza backpack) to sell later as avatar items.|

## Hooks and retention

Hooks give players a reason to come back on three timescales: within the session (events, spin), every day (login calendar, quests, offline cash), and every week (new creatures, weekly quests, leaderboards).

|Timescale|Hook|Why it works|
|---|---|---|
|Every 15 min|Server event|Stay online for the next one|
|Every hour|Free spin|Short reason to keep playing|
|Every session|Playtime gifts at 5, 10, 20, 30, 45, 60 min|Each gift is just out of reach|
|Every day|Login calendar, daily quests, offline cash|Habit and streak fear|
|Every week|New creature, weekly quests, leaderboard reset|News to tell friends|

### 6.1 Daily login calendar

A 7-day calendar. Rewards rise each day, day 7 gives an exclusive creature you can only get from the calendar. Missing a day resets to day 1 unless the player buys a Streak Saver. After day 7 the cycle restarts with a new day-7 creature each month.

|Day|Reward|
|---|---|
|1|10 min of income|
|2|10 tacos|
|3|30 min of income|
|4|3 Lucky Foods|
|5|1 hour of 2x cash|
|6|Epic creature roll|
|7|Exclusive calendar creature|

|#|Tool|Prompt|
|---|---|---|
|6.1a|[CC]|Save lastLoginDay (UTC day number) and streak per player. On join, if it is the next day raise the streak, if a day was skipped reset to 1, if same day do nothing.|
|6.1b|[CC]|Build the calendar panel: 7 cards, claimed ones ticked, today glowing, a Claim button. Open it automatically on the first join of the day.|
|6.1c|[CC]|Grant rewards from Config.LoginRewards on the server only. Offer the Streak Saver product when the streak would reset.|
|6.1d|[FG]|Generate the exclusive day-7 creature for this month in Brainrot Toon style, then run steps 2.2b to 2.2f.|

### 6.2 Offline earnings

Creatures earn 25% of normal income while the player is away, capped at 8 hours (12 hours with VIP). The welcome-back popup is the most important retention screen.

|#|Tool|Prompt|
|---|---|---|
|6.2a|[CC]|Save lastOnline on leave. On join, compute offline cash at 25% of cash per sec, capped at 8 h (12 h with VIP).|
|6.2b|[CC]|Show a Welcome Back popup with a big animated number, a Collect button, and a 2x Collect button that costs 10 R$.|

### 6.3 Spin wheel

One free spin per hour of playtime, plus spins from quests. 8 slices, odds shown on the wheel.

|#|Tool|Prompt|
|---|---|---|
|6.3a|[FG]|Generate a cartoon spin wheel image with 8 empty coloured slices and a pointer, Brainrot Toon style, transparent background.|
|6.3b|[CC]|Build a spin wheel UI that rotates with easing and lands on the server-chosen slice. Show the odds for every slice.|
|6.3c|[CC]|Server SpinService: award 1 free spin per 60 min played, roll weighted rewards from Config.Spin, sell extra spins as a 15 R$ product.|

### 6.4 Playtime gifts

|#|Tool|Prompt|
|---|---|---|
|6.4a|[CC]|Track session playtime. Unlock gifts at 5, 10, 20, 30, 45 and 60 min. Show a gift bar with a timer to the next one.|

### 6.5 Quests

3 daily quests and 3 weekly quests, rolled from a pool. Examples: pop 20 bubbles, pop a Legendary, feed 50 times, steal 3 creatures, reach level 5 on any creature, defend your base 5 times, hit the boss 100 times.

|#|Tool|Prompt|
|---|---|---|
|6.5a|[CC]|Create Config.Quests with a pool of 20 daily and 10 weekly quests: id, type, target, reward.|
|6.5b|[CC]|QuestService: roll 3 daily quests at UTC midnight and 3 weekly quests on Monday, track progress from game events with a simple event bus, save progress.|
|6.5c|[CC]|Quest panel with progress bars and Claim buttons.|

### 6.6 Social hooks

|#|Tool|Prompt|
|---|---|---|
|6.6a|[Hub]|Create a Roblox group for the game.|
|6.6b|[CC]|Give a one-time free Uncommon creature to players in the group (check with IsInGroup), with a Join Group button that shows the group.|
|6.6c|[CC]|Add a like reward: a code shown on the loading screen and in the game description, redeemable once.|
|6.6d|[CC]|Friend boost: +10% cash for each friend in the same server, max +50%. Add an Invite Friends button using SocialService.|
|6.6e|[CC]|Global leaderboards with OrderedDataStore: highest cash per sec, most steals this week, most rebirths, most pops, fastest players. Show them on the leaderboard wall. Reset the weekly board every Monday with a reward for top 100.|
|6.6f|[CC]|Add a Steal Leaderboard title (Master Thief) for the weekly number one, shown above their head.|

### 6.7 Weekly update rhythm (live ops)

1. Every week: 1 to 2 new creatures, 1 new food, 1 new code.

2. Every 2 weeks: a new event or limited-time mutation.

3. Every month: a new day-7 calendar creature and a themed update (Christmas, Valentine's, Summer).

4. Always post update notes in Discord and the game description, and change the game icon and thumbnail.

|#|Tool|Prompt|
|---|---|---|
|6.7a|[CC]|Add a version number and an Update Log panel that shows new content when a player first joins after an update.|
|6.7b|[CC]|Add a limited-time flag in Config.Creatures (available from and to dates) so seasonal creatures leave the bubble pool automatically.|

## Data, security, performance and testing

Lost progress and exploiters kill steal games faster than anything else. Build saving right after the minimum playable version, and run a security review before any public launch.

### 7.1 Player data

What gets saved per player: cash, rebirths, creatures (id, level, xp, mutation, slot), foods, upgrades, passes cache, discovered index, login streak and day, lastOnline, quests, settings, redeemed codes, processed purchase ids, data version.

|#|Tool|Prompt|
|---|---|---|
|7.1a|[CC]|Use roblox-datastores to write a DataService with session locking, retries with backoff, autosave every 3 min, save on leave and BindToClose.|
|7.1b|[CC]|Define a typed PlayerData schema with defaults from my list, a version number, and a migration function for future changes.|
|7.1c|[CC]|Replicate only what the client needs (cash, cash per sec, foods, quest progress) through attributes or one remote, never the whole profile.|
|7.1d|[CC]|Save creatures stolen mid-carry back to their original owner if the thief leaves the game.|

### 7.2 Security

|#|Tool|Prompt|
|---|---|---|
|7.2a|[CC]|Use roblox-security to audit every remote: validate types, distances and ownership, and add per-player rate limits.|
|7.2b|[CC]|Make sure food XP is only granted for hits the server detects, never for a client message saying it hit.|
|7.2c|[CC]|Covered by Server Authority (W6): no separate speed or teleport check.|
|7.2d|[CC]|Add an admin panel (owner and listed admin ids only) with kick, ban by DataStore, give cash, force event.|
|7.2e|[CC]|Run /roblox-dev:review on the whole project and fix everything it reports as high severity.|

### 7.3 Performance

|#|Tool|Prompt|
|---|---|---|
|7.3a|[CC]|Use roblox-performance to check every RunService loop and connection for leaks, and make IncomeService tick once per second, not per frame.|
|7.3b|[CC]|StreamingEnabled is turned on in W2; check that far plots stream out.|
|7.3c|[CC]|Pool bubble visuals and food projectiles instead of cloning and destroying each time.|
|7.3d|[CC]|Add a Low Graphics setting that removes particles and shadows on low-end phones.|

### 7.4 Testing

|#|Tool|Prompt|
|---|---|---|
|7.4a|[CC]|Use roblox-testing to add a gated debug panel (Studio and admin only) with: give cash, set creature level, spawn rarity, force mutation, skip time for login and offline tests.|
|7.4b|[CC]|Put the income, growth and mutation math in pure modules and write TestEZ tests for them.|
|7.4c|[RS]|Test with 4 local players in Studio (Test tab, Clients and Servers): steal, chase, lock, boss together.|
|7.4d|[RS]|Test on a real phone with the Roblox app: button sizes, readability, frame rate.|
|7.4e|[RS]|Run a private test with 10 to 20 friends for a week and record where people quit.|

## Audio, polish and launch

Sound and juice make a simple loop feel good, and the icon and thumbnail decide whether anyone clicks. Launch small, measure, then push marketing once day-1 retention looks healthy.

### 8.1 Audio

|#|Tool|Prompt|
|---|---|---|
|8.1a|[FG]|Generate a 60-second looping, upbeat, silly lobby music track with bouncy bass and kazoo, suitable for a kids' Roblox game.|
|8.1b|[FG]|Generate short sound effects: food throw whoosh, cartoon chomp, level-up chime, cash register ding, steal alarm siren, lock click, mutation sparkle, boss roar, button pop.|
|8.1c|[FG]|Generate a short funny voice-style sound for each creature (squeak, honk, gibberish chant) to play when bought or fed.|
|8.1d|[RS]|Upload all audio, then check it passes Roblox moderation.|
|8.1e|[CC]|Create a SoundService wrapper that plays sounds by name from a Config.Sounds map, with music and SFX volume from settings.|

### 8.2 Polish (game feel)

|#|Tool|Prompt|
|---|---|---|
|8.2a|[CC]|Use roblox-ui to add squash and stretch tweens when creatures eat and level up.|
|8.2b|[CC]|Add trail particles to thrown food and a splat decal when food misses.|
|8.2c|[CC]|Add rarity glows around plot creatures: Epic purple, Legendary gold, Mythic red, Secret rainbow.|
|8.2d|[CC]|Add a loading screen with the logo, a tip line and a progress bar while assets preload with ContentProvider.|

### 8.3 Store page assets

|#|Tool|Prompt|
|---|---|---|
|8.3a|[FG]|Generate a 512x512 game icon: three goofy brainrot creatures crammed together eating, giant bold title text FEED A BRAINROT, bright yellow background, Brainrot Toon style.|
|8.3b|[FG]|Generate 3 thumbnails at 1920x1080: a player throwing a taco at a giant creature, a thief running with a creature while the owner chases, a rainbow mutation reveal.|
|8.3c|[FG]|Generate a game logo with transparent background for the loading screen.|
|8.3d|[Hub]|Write the game description with update notes at the top, current codes, and a short how-to-play. Set the genre and age rating questionnaire.|

### 8.4 Analytics

|#|Tool|Prompt|
|---|---|---|
|8.4a|[CC]|Add AnalyticsService funnel events for the tutorial steps: joined, bought first creature, fed, collected, locked.|
|8.4b|[CC]|Add economy events for cash earned and spent by source, and custom events for steals, rebirths and event participation.|
|8.4c|[Hub]|Each day after launch, check Creator Hub analytics: day-1 and day-7 retention, average session time, paying users and revenue per user. Fix the step where most players drop off.|

### 8.5 Launch plan

1. Private test with friends (one week).

2. Public launch with sponsored ads at a small daily budget, and watch day-1 retention. Aim for over 25% before spending more.

3. Post 3 to 5 short clips a day on TikTok and YouTube Shorts: mutation reveals, funny steals, secret combo hints.

4. Run the first big update 7 days after launch with new creatures and a launch event.

|#|Tool|Prompt|
|---|---|---|
|8.5a|[Hub]|Run a sponsored ads campaign for the game at a small daily budget for 3 days, then compare click-through rate between thumbnails.|
|8.5b|[EXT]|Set up a Discord server with channels: announcements, codes, update-log, secret-combos, trading talk, bug-reports. Link it in the game description.|
|8.5c|[CC]|Add a server-to-Discord webhook through a proxy for bug reports and big purchases, with no player personal data.|
|8.5d|[EXT]|Record gameplay with OBS at 1080x1920, cut 15 to 30 second clips with CapCut, and post with trending sounds.|
|8.5e|[CC]|Add a Codes system admin entry so I can add new codes in Config without a full update, using a DataStore-backed code list.|

### Before launch checklist

- [ ] Data saves and loads with no loss after 20 join and leave tests
- [ ] Security review has no high-severity findings
- [ ] Every paid random item shows its odds
- [ ] All creature names and art are original
- [ ] Works on a low-end phone at 30+ fps
- [ ] Icon, 3 thumbnails, description and codes are ready

## Resources

These tools cover everything the steps need. ForgeGUI already handles most art and audio; the rest are backups, free asset sources, and the developer tooling Claude Code works with. Check each tool's licence before using its output in a paid game.

### MCP servers (connect to Claude Code or Claude)

|Server|What it lets Claude do|Setup|
|---|---|---|
|Roblox Studio MCP (official)|Read your place, edit scripts, insert models, run Luau, control playtests|In Studio: Assistant settings, MCP Servers, quick connect, turn on Claude Code|
|studio-rust-mcp-server|Roblox's older reference server, same idea|Download the release, then add it with `claude mcp add`|
|robloxstudio-mcp (community)|Explore and bulk-edit a place, script analysis|`claude mcp add robloxstudio -- npx -y robloxstudio-mcp@latest`|
|Blender MCP|Fix, scale, decimate and export models in Blender|Install the Blender add-on, then `claude mcp add blender uvx blender-mcp`|
|ForgeGUI|Models, rigs, animations, UI, icons, music, SFX|Already connected in Claude chat; run [FG] steps there|

### 3D models, rigging and animation

|Tool|Best for|
|---|---|
|ForgeGUI|First choice: same style across all assets|
|Meshy|Text or image to 3D, remesh, auto-rig; has a Roblox Studio plugin|
|Tripo AI|Fast stylised game assets with auto-rigging|
|Hyper3D Rodin|High-detail hero models (the boss)|
|Hunyuan3D|Free option|
|Blender|Clean-up, polycount reduction, FBX export|
|Mixamo|Free humanoid animations for NPC shopkeepers|
|Moon Animator 2 (Studio plugin)|Animating creatures directly in Studio|
|Roblox Creator Store|Free props and placeholder models while art is in progress|

### Icons, UI and images

|Tool|Best for|
|---|---|
|ForgeGUI|UI kit, buttons, icons in one style|
|game-icons.net|Thousands of free game icons (CC BY, credit required)|
|Kenney|Free CC0 UI packs, icons and props|
|Iconify|Search across many free icon sets|
|Photopea|Free browser editor for icons and thumbnails|
|remove.bg|Quick background removal|
|Canva|Thumbnails, Discord banners, update posters|
|ChatGPT image or Ideogram|Logos and thumbnails with readable text|

### Audio

|Tool|Best for|
|---|---|
|ForgeGUI|Music loops and sound effects|
|ElevenLabs Sound Effects|Creature voices and silly SFX|
|Suno|Full music tracks (check plan terms for commercial use)|
|Roblox Creator Store audio|Licensed music and SFX already cleared for Roblox|
|Freesound|Free SFX (check each file's licence)|

### Developer tooling

|Tool|Use|
|---|---|
|Rojo|Sync code from your folder into Studio|
|Wally|Package manager for Luau libraries|
|Luau Language Server|Type checking in VS Code|
|Selene and StyLua|Linting and formatting|
|ProfileStore|Proven session-locked player data library (optional, instead of a hand-written DataService)|
|TestEZ|Unit tests for pure logic|
|Roblox Studio Assistant|In-Studio AI for quick fixes and materials|
|Roblox Creator Hub|Passes, products, analytics, ads|
|Roblox Creator Docs|API reference|

### Community and marketing

|Tool|Use|
|---|---|
|Discord|Community, codes, bug reports|
|OBS Studio|Recording gameplay|
|CapCut|Cutting short vertical clips|
|TikTok and YouTube Shorts|Daily clips|
|Trello or Notion|Step tracker|
|Roblox DevForum|Help, feedback and dev news|
