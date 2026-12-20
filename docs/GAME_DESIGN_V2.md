# Feed a Brainrot v2: Sky Islands mechanics and build prompts

Dec 20, 2026 · TuffBoi

> Markdown transcription of the v2 PDF. It is kept as the source document; the merged, current design is `GAME_DESIGN.md`, and the build order is `PLAN.md`.

## What changes from v1

v2 moves the game into one floating sky-island world where players pop bubbles with a gun or bow, replacing the conveyor belt. Everything after the catch (feeding, growth, income, stealing, rebirth) carries over from v1, and the world is the first thing to build.

| Area | v1 | v2 |
|---|---|---|
| Getting brainrots | Conveyor belt, buy with cash | Bubble generators on islands; pop bubbles with a gun or bow |
| World | Flat plaza, bases in a row | Sky islands with ridges of up to 8 plots each; jetpack travel between them |
| Bases | Fixed slots per player | A plot spawns when a player joins and is removed when they leave |
| Items | Passes and dev products | Every item has a soft-currency price and a Robux option |
| Movement | Fixed walk speed | Treadmill speed training, jetpack, player trails |

Stays from v1: feeding, 10 growth levels, mutations, income formula, rebirth, the core steal loop, login calendar, spin, quests, offline earnings, tutorial, ProfileStore saving, and the server-authoritative, Config-driven rules in CLAUDE.md.

**About "one server":** Roblox starts a separate server for each group of players, so v2 means one shared world per server instance, capped at a set player count (default 24, a variable in the variables table). One global server for all players is not possible on Roblox. Each server builds its own copy of the islands, and plots exist only for the players in that server.

## World: Sky Islands

The world is a fixed map of floating islands above a cloud sea, in the Brainrot Toon style, built from modular Blender pieces. Players reach other islands with a jetpack. Plots are the only part of the map that is created and removed while the game runs.

| Term | Meaning |
|---|---|
| Hub island | Spawn point with treadmills, shop, spin wheel and daily rewards. No popping and no stealing here. |
| Island cluster | A group of ridges plus one generator zone. Default 4 clusters. |
| Ridge | A floating strip with up to 8 plot sockets. Several ridges per cluster. |
| Plot socket | An empty marker on a ridge where one player's plot can appear. |
| Plot | The player's base: creature slots, collect pad, name sign, spawn point. |
| Generator zone | Candidate points on an island where the bubble generator can appear. |

### Plot lifecycle

1. **Join:** PlotService picks a free socket at random from the ridge with the fewest players, so ridges fill evenly. It clones the plot template there, assigns the owner, builds the name sign and loads their creatures from the saved profile.
2. **Leave:** the profile is saved first, then the plot dissolves with a short effect and its socket becomes free. A plot that is gone cannot be stolen from, but the player's creatures are safe in their profile.
3. **Rejoin:** the player gets a new random free socket, so neighbours change every session.
4. **Capacity:** the server player cap equals the number of sockets (default 24 players, 3 full ridges), with at least 1 spare ridge built for headroom.

### Jetpack travel

- Every player starts with a basic jetpack. Hold the jump button to thrust. A fuel meter drains in the air and refills on the ground.
- Island gaps are sized in Config so the basic jetpack reaches the nearest ridge but not the farthest. Upgrades to fuel, thrust and refill speed unlock the far islands, which gives a travel progression.
- Launch pads between nearby ridges give an easy first hop for new and mobile players.
- Falling into the cloud sea respawns the player at their plot after 3 seconds. A creature being carried in a steal returns to its owner's slot.
- StreamingEnabled is on. Each island is its own model with a part budget in Config so the sky map streams in smoothly on mobile.

## Bubble generators and bubbles

Each island cluster has one bubble generator that appears at a random point in its generator zone and fires timed waves of bubbles. A bubble rises to a maximum height and pops only when a player hits it. Nothing about a bubble reveals what it holds, except the aura on Legendary and Mythic ones.

### Generator

- **Placement:** each cluster has several GeneratorSpawnPoint markers (default 6). At server start the generator goes to a random one, and every 10 minutes it relocates to another, with a 15 second warning, so players keep moving around the map.
- **Timed waves:** nothing spawns between waves. A wave starts after a random 20 to 35 seconds, then the generator runs a 2 second windup animation and fires 3 to 6 bubbles 0.4 seconds apart out of its horizontal nozzle. The HUD shows a countdown and an arrow to the generator that fires next.
- **Model contract:** a Model with PrimaryPart `Base`, an Attachment `Nozzle`, and optional parts `Dome`, `Lid` and `Gauge` for animation. The Blender model drops in with no code change.
- **Events:** a Bubble Storm only changes Config values (shorter wave interval, bigger bursts).

### Bubble flight

- A bubble leaves the nozzle horizontally, then buoyancy lifts it to a **maximum height** (default 120 studs above launch) with a gentle sideways wobble. It hovers there for a few seconds, then pops harmlessly in a puff ("escaped").
- Position is a pure function of origin, spawn time, seed and the current time, so the server sends one spawn message per bubble and clients animate it themselves. At most 20 bubbles are alive at once.

### Popping and contents

- A bubble pops only when a player's gun shot or arrow hits it. The server validates the hit, and the first valid hit wins.
- **The creature is chosen at the moment of the pop, not when the bubble spawns.** Rarity, creature and mutation are rolled on the server then, with the pity timer. The client never receives a creature or a rarity before the pop.
- Every bubble gets a cosmetic skin picked at random from one shared pool, independent of its contents. Size, speed, height and lifetime come from the same ranges for every bubble.
- **Aura:** the only exception. At spawn the server decides whether a bubble will hold a Legendary or Mythic creature, and sends the client only an `aura` style (gold pulse for Legendary, swirling multicolour with orbiting sparkles for Mythic). No more than 2 aura bubbles are alive at once.
- **Result of a pop:** the creature goes straight to the popper's next free plot slot, with the reveal screen. If all slots are full it goes to a 10-slot overflow stash and the HUD warns the player.
- Each bubble has 1 hit point by default, so a weapon's fire rate and aim are what matters.

## Weapons: gun and bow

There are two weapon families, a gun for fast aimed shots and a bow for charged shots that can pierce. Both only pop bubbles and never damage players. Skins change how a weapon looks and sounds and never change its stats.

| | Bubble Blaster (gun) | Sky Bow (arrows) |
|---|---|---|
| Style | Rapid single shots, tracer line | Hold to draw, arrow flies in an arc |
| Starter stats | 4 shots per second, 150 stud range, 12-shot magazine, 1.2 s reload | 1 s full draw, 250 stud range, arrow gravity applies |
| Upgrade tiers | Range, fire rate, magazine size, reload speed | Range, draw speed, pierce (1 to 4 bubbles per arrow), arrow speed |
| Best for | Close and mid-range bubbles | Far bubbles near max height, lining up several bubbles |

All starter stats and upgrade steps live in Config. A player holds one weapon at a time and switches from the hotbar.

### Hit validation

1. The client sends a shot request (weapon id, aim direction, timestamp). It does not send hit results.
2. The server checks fire rate, magazine or draw state and that the player is not in the hub, then builds the shot from the character's server position.
3. For each live bubble the server computes its position at the shot time from the pure bubble path function and tests the ray (gun) or the stepped arrow path (bow) against the bubble sphere, with a small lag forgiveness (default 0.15 s).
4. The first valid hit wins. The server pops the bubble, rolls the contents, and replies to the shooter and nearby players. A miss gets a quick reply so shots feel responsive.
5. Shot remotes go through Net with rate limits and argument checks, like every other remote.

### Skins

- Each weapon has its own skin set. A skin changes the weapon model, tracer or arrow trail, pop effect and sound.
- Skins have rarity tiers for display only (Common to Mythic) and never affect stats or hit boxes.
- Every skin is a catalog item with a soft-currency price and a Robux price.

## Economy: one catalog, two ways to pay

Every item in the game lives in one `Config.Catalog` table, and every item can be bought with in-game currency or with Robux. One PurchaseService handles both, so adding an item never needs new purchase code.

### Currencies

- **Cash:** earned by creatures. Pays for upgrades, plot slots, speed tiers and starter weapons. Prices scale with rebirth.
- **Gems:** a slower currency from quests, the hourly spin, login rewards and events. Pays for cosmetics (skins, trails) so they stay a goal late in the game, when Cash has grown very large.
- **Tear Tokens:** earned when a creature is stolen from you. Pays for Decoys and Goo Traps.

### Catalog entry

Each entry has: id, category, name, rarity (display only), soft currency and soft price, Robux tier, effect or cosmetic data, unlock requirement, and a limited-time flag.

| Category | Examples | Soft currency |
|---|---|---|
| Weapons and upgrades | Blaster, Sky Bow, range and fire-rate tiers | Cash |
| Weapon skins | One set per weapon | Gems |
| Trails | Player trails | Gems |
| Jetpacks and skins | Fuel, thrust and refill tiers, look skins | Cash, Gems |
| Speed | Speed tiers, treadmill boosts | Cash |
| Plots | Extra creature slots, plot look themes | Cash, Gems |
| Defence | Foam Hammer, Goo Trap, Decoy | Tear Tokens |

### Paying with Robux

- Roblox developer products have fixed prices, so each Robux price tier (for example 25, 50, 99, 199, 399, 799) is one developer product and each catalog entry points at a tier.
- The client asks the server to start a purchase. The server checks that the item is not already owned, stores a short-lived purchase intent, and only then prompts the Robux purchase.
- The receipt handler reads the intent, grants the item, and saves the receipt id in the player's profile so a receipt can never grant twice. If no intent exists, it grants Gems of equal value so no purchase is lost.
- Roblox has rules for selling random rewards for Robux and requires odds to be shown. Check the current policy before selling anything random, such as a Lucky Bubble potion.

## Trails

- One trail equipped at a time, stored as an equipped id in the profile. The server replicates only the id, and each client draws the trail on that character.
- Trails are cosmetic, limited to a small number of segments and a short lifetime, and are hidden beyond a set distance so mobile frame rate holds.
- Sources: bought with Gems or Robux, earned by milestones (first Mythic catch, rebirth counts), or limited-time event trails.

## Speed: treadmills and upgrades

Speed is a permanent stat that makes players faster on the ground, which helps them reach bubbles, escape thieves and chase them. It is trained on treadmills and raised with upgrades. I assumed "a speed method like Steal an Egg" means permanent, purchasable speed upgrades; tell me if that game works differently.

- **Speed stat:** each speed tier adds a fixed amount to walk speed on top of the base value, up to a cap in Config. The server sets and checks WalkSpeed. The client never does.
- **Treadmills:** several treadmills on the hub island in tiers (Slow, Fast, Turbo). Running on one earns Speed Points every second. Higher tiers pay more but need a minimum speed tier. Standing still on a treadmill earns a reduced amount so mobile players are not punished.
- **Speed tiers:** spend Speed Points and Cash to raise the permanent speed tier. Each tier is a catalog entry, so it can also be bought with Robux.
- **Temporary boosts:** speed potions (catalog items) and the Taco food from v1 (+20% for 10 seconds).
- **Rebirth:** a rebirth keeps part of the speed tier, so speed stays a long-term goal.
- **HUD and ranking:** a speed meter on the HUD and a Fastest Players leaderboard.
- **Anti-exploit:** the server compares distance travelled per second against the player's allowed speed plus a small margin, and resets players who exceed it.

## Stealing, engagement and hooks in the sky world

The v1 steal loop stays, and the islands make it more fun: thieves fly in, then have to fly out with the creature while other players chase them.

### Stealing

- **Raid:** the thief jetpacks to the victim's ridge, holds E for 1.5 seconds on a creature's shield bubble to pop it, then carries the creature home at 60% speed. Carrying drains jetpack fuel twice as fast. The victim gets an alert with the thief's name.
- **Sky chase:** a carried creature shows a beacon visible across the map, so other players can intercept the thief. A Foam Hammer hit makes the thief drop the creature, which returns to its owner.
- **Falls:** if a thief falls into the cloud sea while carrying, the creature returns to its owner's slot.
- **Defence tools:** Foam Hammer (knockback, no damage), Goo Trap (3 second stick), Decoy Creature (confetti and slow-down when stolen). Victims earn Tear Tokens to buy them.
- **Revenge Mark:** after a theft the victim gets 10 minutes of a visible mark on the thief, +15% speed against them, and a free steal-back.
- **Safeguards:** 10 minute new player protection, 1 creature per raid, a per-victim cooldown, a 60 second paid Base Lock, and Secret creatures cannot be stolen for their first 5 minutes. A plot whose owner has left no longer exists, so offline players cannot be robbed.

### Engagement hooks

- **Carried over from v1:** 7-day login calendar, hourly spin, quests, playtime gifts, offline earnings, pity timer, pop streak bonus, 10 minute Fresh Start boost, mutations, and weekly events.
- **New with bubbles:** the generator countdown and arrow, a server-wide toast when an aura bubble is about to fire, quests such as "pop 20 bubbles" and "pop a Legendary", and a Most Pops leaderboard.
- **Neighbour bonus (optional):** a ridge with all 8 plots filled gives its players a small income bonus, which rewards players for inviting friends to the same server.
- **Age range:** simple point-and-shoot popping and cosmetics for younger players, raids and traps for the middle group, and upgrade planning, rebirths and leaderboards for older players.

## Variables and open questions

Every number below becomes a field in Config with the default shown, so changing the design later is a one-line edit. Defaults are starting guesses to play-test, not final balance.

| Variable | Default | Controls |
|---|---|---|
| Players per server | 24 | Number of plot sockets needed |
| Plots per ridge | 8 | Ridge size (maximum) |
| Ridges built | 4 | Spare room beyond 3 full ridges |
| Island clusters | 4 | How spread out the map is |
| Generator spawn points per cluster | 6 | Where the generator can appear |
| Generator relocation | every 10 min, 15 s warning | How often players must move |
| Wave interval | 20 to 35 s | Time between bubble waves |
| Burst size and spacing | 3 to 6 bubbles, 0.4 s apart | How many bubbles per wave |
| Max live bubbles | 20 | Performance and competition |
| Bubble maximum height | 120 studs above launch | How high players must aim |
| Hover time at max height | 6 s | Last chance before a bubble escapes |
| Aura tiers and cap | Legendary and Mythic, 2 alive at once | Hype versus camping |
| Bubble hit points | 1 | How hard popping is |
| Pop result | Straight to the popper's next free slot | Pace of play |
| Overflow stash | 10 creatures | What happens when slots are full |
| Pity timer | 30 pops for a Rare or better | Fairness of drops |
| Rainbow mutation chance | 1 in 500 | Jackpot feel |
| Gun | 4 shots per second, 150 studs, 12 magazine, 1.2 s reload | Starter feel |
| Bow | 1 s draw, 250 studs, pierce 1 | Starter feel |
| Hit forgiveness | 0.15 s | Lag tolerance |
| Fall respawn delay | 3 s | Cost of falling |
| Base walk speed and speed cap | 16 and 48 | How fast players can get |
| Robux price tiers | 25, 50, 99, 199, 399, 799 | Developer products to create |
| Equipped trails | 1, hidden beyond 150 studs | Mobile performance |
| Steal hold, carry speed | 1.5 s, 60% | Raid difficulty |
| Revenge, new player protection, Base Lock | 10 min, 10 min, 60 s | Rage versus fairness |
| Speed kept on rebirth | 50% | Long-term speed goal |

### Questions for you

- **Pop result:** should a popped bubble put the creature straight into the popper's plot (default), or drop it from the sky so players race to grab it?
- **Gems:** do you want a second soft currency for cosmetics (default yes), or Cash only?
- **Server size:** is 24 players per server right, or do you want smaller servers such as 12?
- **Hub rules:** is the hub island a safe zone with no popping or stealing (default yes)?
- **Mobile aiming:** should mobile get light aim assist on bubbles (default yes), since tapping a small moving bubble is hard?
- **Speed:** does my reading of the Steal an Egg speed method match what you have in mind?

## Build order and prompts

The world comes first, because plots, the generator, jetpacks and stealing all depend on it. Already done and kept: project scaffold, Config, Net and Util (1.2 to 1.4), saving and the debug panel (7.1), the bubble generator that fires bubbles, and the Sneakero Toastini model. The placeholder base from BaseService is replaced by PlotService. All new art is made in Blender.

| Milestone | Steps |
|---|---|
| W: World | W1 Blender world kit, W2 assemble hub and first cluster, W3 MapService, W4 PlotService, W5 plot template, W6 jetpack and falling, W7 sky lighting, W8 8-player test |
| B: Bubbles | B1 generator relocation, B2 vertical rise path to max height, B3 hidden contents and aura |
| C: Catching | C1 gun, C2 bow, C3 hit validation, C4 pop reveal |
| E: Economy | E1 catalog and PurchaseService, E2 Robux receipts, E3 skins and trails |
| S: Speed | S1 treadmills, S2 speed tiers and boosts |
| X: Stealing | X1 raids in the sky, X2 defence tools and revenge |

### Blender world kit (W1): pieces to make

- Island chunks in 3 sizes: grass top, rock underside, each piece under 3,000 triangles.
- Ridge strip segments: straight, curved and end cap, sized so one ridge fits 8 plot sockets.
- Hub island with three treadmill lanes, a shop stall and a spin-wheel stage.
- Launch pad, cloud puffs (4 variants), floating rocks, hanging crystals, trees and flags for decoration.
- Rules: stud scale, one material colour per object, FBX exported upright (-Z forward, Y up, transforms applied) to `assets/world/`, each full island under 25,000 triangles.

### Prompt 1: plan mode

```text
First audit the repo: run git log --oneline, read docs/PLAN.md and CLAUDE.md,
and list which plan steps are implemented and committed versus not started.
Do not redo anything already done.
Then read docs/GAME_DESIGN_V2.md. It replaces the conveyor loop and the flat
plaza of v1 with a sky-islands world, bubble generators, gun and bow, a
catalog with soft currency plus Robux on every item, trails, treadmills and a
jetpack. Update docs/GAME_DESIGN.md and docs/PLAN.md to match. Plan only, no
game code.
Output: (1) table of steps already done, (2) steps that change or are removed
(BaseService placeholder, conveyor/buying code if any), (3) new steps in the
order W, B, C, E, S, X from the doc, thinnest playable slice first, with
world first. Keep everything server-authoritative and Config-driven per
CLAUDE.md. Wait for my approval.
```

### Prompt 2: Blender world kit (W1)

```text
Do step W1 using Blender (via the blender MCP). Build a modular sky-island
kit in the Brainrot Toon style (bright candy colours, chunky bevelled
shapes): island chunks in 3 sizes (grass top, rock underside), ridge strip
segments (straight, curved, end cap; one ridge must fit 8 plot sockets spaced
for a 60x60 stud plot), a hub island with 3 treadmill lanes, shop stall and
spin stage, a launch pad, 4 cloud puffs, floating rocks, crystals, trees and
flags. Stud scale, one colour per mesh, each piece under 3,000 triangles and
each full island under 25,000. Show me screenshots of the full kit and a
sample assembled ridge, wait for my OK, then export upright FBX files (-Z
forward, Y up, transforms applied) to assets/world/ with the .blend
alongside. Only this step.
```

### Prompt 3: assemble the world (W2, W3)

```text
Do steps W2 and W3. In Studio (via the Studio MCP if connected, else tell me
how to import the FBX files from assets/world/), assemble the Hub island plus
one island cluster with 2 ridges of 8 plot sockets each, using the world kit.
Mark every plot socket with the CollectionService tag PlotSocket (a plain
Part, anchored, CanCollide false, with attribute RidgeId) and every generator
point with GeneratorSpawnPoint (attribute ClusterId). Then write MapService
on the server: validate that tags and attributes exist, count sockets per
ridge, shuffle socket order at start, and expose a pure Math/PlotAllocator
that picks a random free socket from the ridge with the fewest players (with
unit tests). All numbers in Config. Test via Rojo, tell me exactly what I
should see, then commit.
```

### Prompt 4: PlotService (W4, W5)

```text
Do steps W4 and W5. Replace the placeholder base in BaseService with
PlotService: on PlayerAdded allocate a free socket via Math/PlotAllocator,
clone ServerStorage/BaseTemplate there (anchored, PrimaryPart set), assign
the owner, spawn the player at the plot's SpawnPoint, build the name sign,
and load their creatures from the profile into the slots. On PlayerRemoving
save the profile first, play a short dissolve effect, destroy the plot and
free the socket. Handle rejoining, a full server (refuse join gracefully),
and two players joining in the same frame. Unit test the allocator; playtest
with 2 clients and then fill one ridge with 8 test players (use the debug
panel or Studio's Server and Clients to the maximum). No Output errors.
Commit.
```

### Prompt 5: jetpack and falling (W6)

```text
Do step W6. Add a jetpack: hold the jump button to thrust; fuel meter in the
HUD that drains in the air and refills on the ground; thrust force and fuel
validated on the server (the client only sends input intent). Add launch pads
that give a fixed boost toward the next ridge. Add a void plane under the
map: a player who falls is respawned at their plot after 3 seconds and any
creature they are carrying returns to its owner. All numbers in Config (fuel,
thrust, regen, launch pad strength, fall delay). Check the nearest ridge is
reachable with the basic jetpack and the farthest is not. Test with 2
clients, then commit.
```

Send each step's result or a screenshot back and it will be checked against this doc before you commit and move on.
