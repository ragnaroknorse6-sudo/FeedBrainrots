# Duel plan (the arena system)

Written 2026-12-24 from Tanishk's `arena_system_spec.md`, the arena picture and the current code. Built so far: DU1 and DU2 (rules, tests and saving), live since v409; the arena island (DUa, done early), live since v414; DU3 (markers, launch pads, map entry) and DU4 (1v1 battle against a dummy, from the debug panel), not published.

The code calls this **Duel**, because `Arena1` to `Arena3` are already the base islands. Every number is a starting value and lives in `Config.Duel` or `Config.Powers`.

**ON HOLD since 2026-12-26 (user, passed on by the mechanics session):** nothing new here, including DU5 and later, stage power and mutation buffs, until the user says their friend has provided the food tiers and abilities. Practice duels stay as they are.

## 1. Decisions

| Topic | Decision | Tanishk's spec |
|---|---|---|
| Control | Trainers stand on podiums and give commands | Default was direct control, not confirmed |
| Ranked limits | By rarity; level cap stays 10 | **Changes a default**: it used levels 10 to 40 |
| Ranked entry | 10 owned creatures, 3 at level 5+ | **Changes a required rule**: it said level 10+ |
| Spectators | Allowed in the stands; floor, pool and podiums lock | **Changes a required rule**: it locks the whole island |
| Elements | 15, each beating two and losing to two | It had 5 placeholder names in one circle |
| Server | 48 bases (6 islands of 8) on the new map; the player cap must match before publishing | It said 48 |

**Tanishk should OK the two changed required rules** before DU5 (lock) and DU10 (ranked entry). Both are Config values or zone sizes, so going back is cheap.

## 2. Rules

### Modes

| | 1v1 | 3v3 |
|---|---|---|
| Creatures | 3 each, one active | 1 each, all 6 active |
| Swap | yes, 5 s cooldown | no |
| Time limit | 4 min | 3 min |

- A side wins when all three enemy creatures faint. At the time limit the higher total HP percentage wins. Equal, or both out at once, is a draw.
- When the active creature faints, the next one enters by itself.
- Nobody loses creatures, food or cash by losing.

### Controls
- Buttons: basic attack, up to 3 powers, and (1v1) two swap buttons. In 3v3, tap an enemy to target it.
- The creature lunges or shoots by itself. There is no walking, so the spec's range check is dropped.
- The basic attack has no timer, only a 0.8 s animation lock. Power cooldowns keep running while a creature is swapped out.

### Stats
Worked out from rarity order (Common 1 to Secret 7) and level (1 to 10), never saved.

- `scale = (1 + 0.08 x (order - 1)) x (1 + 0.05 x (level - 1))`
- HP = 600 x scale, attack = 100 x scale, defence = 100 x scale
- `damage = power x attack / (attack + enemy defence) x element x weather`
- Mutations give no battle bonus in the code today. That is due to change: see "Combat variants" in section 6.

### Elements
15 elements, one per current creature. Each beats two and loses to two, so none is best overall. Beating is 1.25x, being beaten is 0.8x, anything else (including the same element) is 1x.

| Element | Beats | Loses to | Creature |
|---|---|---|---|
| Fire | Nature, Ice | Water, Earth | Sneakero Toastini |
| Water | Fire, Magma | Nature, Electric | Sharko Pizzeria |
| Nature | Water, Earth | Fire, Ice | Bananito Ballerino |
| Earth | Fire, Electric | Nature, Magma | Cactoni Huggini |
| Electric | Water, Metal | Earth, Cosmic | Capybara Turbina |
| Ice | Nature, Wind | Fire, Metal | Fridgerino Grumpo |
| Wind | Magma, Poison | Ice, Sound | Washerino Spinnolo |
| Metal | Ice, Poison | Electric, Magma | Croissantino Reale |
| Magma | Metal, Earth | Water, Wind | Volcanito Bubbolo |
| Poison | Mind, Light | Wind, Metal | Sockito Stinko |
| Light | Shadow, Cosmic | Poison, Mind | Lampadino Flickero |
| Shadow | Sound, Cosmic | Light, Mind | Galacto Mozzarello |
| Sound | Mind, Wind | Shadow, Cosmic | Pinguino Trombonino |
| Mind | Shadow, Light | Poison, Sound | Mugglo Sippito |
| Cosmic | Electric, Sound | Light, Shadow | Cosmo Spaghettini |

New creatures share these elements. A new element must keep the balance: beat two, lose to two, never both ways. A spec in DU1 checks this. The battle buttons and target show a green or red arrow, so players need not memorise the table.

### Powers
Each creature has the basic attack (power 30), its element's first power, and the second from level 5. An active meal adds one more.

| Element | First power | Second power (level 5+) |
|---|---|---|
| Fire | Flame Burst: 100, 8 s | Scorch: 80 + Burn, 13 s |
| Water | Splash Shot: 100, 8 s | Tidal Rest: Heal, 15 s |
| Nature | Leaf Whip: 100, 8 s | Regrow: Heal, 15 s |
| Earth | Rock Toss: 110, 9 s | Stone Skin: Boost defence, 13 s |
| Electric | Zap: 90, 7 s | Shock: 80 + Stun, 15 s |
| Ice | Icicle Toss: 100, 8 s | Deep Freeze: 80 + Stun, 15 s |
| Wind | Gust: 90, 7 s | Tailwind: Boost attack, 13 s |
| Metal | Iron Bash: 110, 9 s | Steel Plate: Shield, 14 s |
| Magma | Lava Lob: 120, 10 s | Melt: 80 + Burn, 13 s |
| Poison | Stink Cloud: 90, 7 s | Toxic Sock: 80 + Burn, 13 s |
| Light | Bright Beam: 100, 8 s | Glow Guard: Shield, 14 s |
| Shadow | Night Swipe: 110, 9 s | Dark Veil: Shield, 14 s |
| Sound | Loud Note: 90, 7 s | Big Blast: 80 + Stun, 15 s |
| Mind | Brain Wave: 100, 8 s | Calm Sip: Heal, 15 s |
| Cosmic | Star Drop: 120, 10 s | Gravity Up: Boost attack, 13 s |

| Meal at match start | Extra power (15 s) |
|---|---|
| Taco | Hustle: Boost attack |
| Ice Cream | Brain Freeze: Stun |
| Hot Sauce | Spicy Breath: Burn |
| Lucky Taco | Lucky Shell: Shield |
| Golden Burger | Feast: Heal |

| Effect | Rule |
|---|---|
| Burn | 1.5% max HP a second for 4 s, no stacking |
| Stun | 2 s, then 6 s immune |
| Shield | absorbs 8% max HP, 5 s |
| Boost | 2.5x one stat, 6 s (about +43% damage dealt or -43% taken between equals) |
| Heal | 12% max HP, at most twice per creature per battle, all sources together |

A power lands when its animation strikes, not when the button is pressed: frame 7 (Free), 8 (Melee), 10 (Ranged) or 11 (AoE) at 30 FPS, in `Config.Duel.Clips`. It is lost if its creature faints first, and hits whoever is in by then.

The meal is fixed at the start of the match, so it cannot run out halfway.

### Weather
The server event running at match start counts for the whole match. No event, or one not listed, is neutral.

| Event | 1.15x | 0.9x |
|---|---|---|
| Heatwave | Fire, Magma, Light | Water, Ice, Nature |
| Snowstorm | Ice, Water, Wind | Fire, Magma, Electric |
| Taco Rain | Nature, Earth, Poison | Light, Metal, Cosmic |
| Golden Hour | Metal, Electric, Sound | Shadow, Poison, Mind |
| Rainbow Night | Cosmic, Shadow, Mind | Wind, Sound, Earth |

Every element is helped by one event and hurt by one.

### XP and rest time
- Win 60 XP, loss or draw 30, AFK or forfeit 0. It is multiplied by the rarity's `feedXpMult`, minimum 1. Without that, a few wins would max a Mythic and its 20x income.
- Only the first 10 matches a day give XP, against farming with a friend.
- Creatures that entered the fight rest for `(2 + 0.2 x level + 0.3 x order + 0.5 x timed powers) x weather` minutes, kept between 2 and 12. Weather is 0.8 if it helped the element, 1.2 if it hurt it. Example: level 10 Epic, 2 timed powers, neutral = 6.2 min.
- Resting only blocks duels. The creature still earns, eats and can be stolen. Rest skips are never sold.

### Ranked

| Rank | Rating | Highest rarity at full strength |
|---|---|---|
| Bronze | below 1100 | Uncommon |
| Silver | 1100 | Rare |
| Gold | 1250 | Epic |
| Diamond | 1400 | Legendary |
| Champion | 1600 | all |

- A rarer creature may still be picked, but fights with the stats of the rank's highest rarity. Nobody is locked out for owning only rare creatures.
- Elo from 1000, K 40 for 10 matches, then 24. Separate 1v1 and 3v3 ratings; 3v3 uses team averages.
- Seasons of 6 weeks: `new = 1000 + (old - 1000) x 0.5`. Rewards are cosmetics or food, after 10 matches.
- Offences follow the spec's section 9. Reports alone never punish anyone.

## 3. How it fits the current code

| Existing | Use |
|---|---|
| `PlotService.lockCreature` / `isLocked` | Already blocks some actions on a creature being stolen. Use it for creatures in a duel; check that sell, fuse, rebirth, feed and steal all respect it |
| `PlotService.detachCreature` / `reattachCreature` | Take the creature off the base for the match and put it back |
| `DataService.addCreatureXp`, `GrowthService.check` | Battle XP and level-ups |
| `EventService.current` | Weather |
| `JetpackService`, launch pads, dash, weapons | Refused for fighters; nobody can fly into the locked zone |
| `LeaderboardService` | Ranked board |
| `PlayerSchema` | Version 18 since trophies (2026-12-25, not published); 17 was the creature stages, 16 was DU2. DU10 takes the next free version, now 19: check `PlayerSchema.VERSION` first |

New files:

```
shared/Config/Duel.luau, Powers.luau
shared/Math/Duel.luau, DuelRating.luau      pure rules, with specs
server/Services/DuelService.luau            queue, selection, match life
server/Services/DuelZoneService.luau        lock and eject
server/Services/DuelRankedService.luau      rating, cross-server queue
server/Services/DuelOffenceService.luau
server/Duel/Battle.luau                     one running battle
client/Controllers/DuelController.luau      menus and selection
client/Controllers/DuelBattleController.luau  buttons, HP bars, effects
```

Remotes to the server: `DuelQueue`, `DuelChallenge`, `DuelSelect`, `DuelCommand`, `DuelReport`. To clients: `DuelState`, `DuelFx`. All are validated and rate-limited.

Every match has **one** cleanup function, run on win, draw, leave, error and server shutdown. It unlocks creatures, returns players and frees the island.

## 4. Build steps

One step at a time. [CC] is Claude Code; [FG] is yours.

### Part A: casual 1v1

| Step | Who | Work | Done when |
|---|---|---|---|
| DU1 | [CC] | `Config.Duel`, `Config.Powers`, creature elements, `Math/Duel` (stats, damage, effects, rest time, winner) with specs, including the element balance check | Specs pass |
| DU2 | [CC] | Save `restUntil` on creatures and the daily XP count; schema migration | Old saves load; rest time survives a rejoin |
| DU3 (done 2026-12-24, on the real island) | [CC] | Grey-box floor, two podiums and stands on a new island, with tagged markers | You can walk to it and all markers are found |
| DU4 (done 2026-12-24) | [CC] | `Battle`: 1v1 with 3 creatures, basic attack, powers, swap, timer. Started from the debug panel, with a dummy opponent | Win, loss, draw and timeout work; spamming the remote beats no cooldown |
| DU5 | [CC] | `DuelZoneService`: lock, eject, keep fighters on podiums | Walking, pads, parachute and jetpack all fail to get in; stands stay open |
| DU6 | [CC] | Quick match, challenge, 30 s selection, locking creatures, return and cleanup | Two players finish a match; leaving at any moment leaves nothing locked; a win pays trophies once (section 6), practice never does |
| DUa | [CC] + [FG] | The real arena island from the picture, **in the main world** with the other islands, tall and bright enough to be seen from afar: split floor, pool, slides, stands, screen, cannons. You approve the look | It replaces the grey box, keeps the markers, and its outline shows from the hub and every base island, on low graphics too |
| DU7 | [CC] | Battle HUD and selection screen for phone and PC, element icons and strong/weak arrows, simple effects and sounds | Buttons fit on a small phone |
| DU8 | [CC] | Weather, meals, battle XP, rest time, results screen | Numbers match section 2 |

DUa comes right after matchmaking (DU6), as asked on 2026-12-24. Casual matches are played on it, so everyone in the server can watch. The map streams in, so the big parts of the island are always loaded, like the other islands. Slides, pads and cannons are decoration. Leave out the garbled subtitle on the picture's screen.

### Part B: 3v3

| Step | Who | Work | Done when |
|---|---|---|---|
| DU9 | [CC] | 3v3: teams, targeting, party of up to 3, three spots per podium | Six test clients finish a match |

### Part C: ranked (published game only)

| Step | Who | Work | Done when |
|---|---|---|---|
| DU10 | [CC] | Ratings, ranks, entry rule, rarity limit; schema migration | Specs pass; a result counts once |
| DU11 | [CC] | Cross-server queue (MemoryStore), reserved servers, teleport there and back | Two accounts on different servers finish a match and both saves are right |
| DU12 | [CC] | Dodge, AFK, leaving, reports, review log, no rating after 3 matches a day against one opponent | Each penalty triggers; a reported player gets no automatic ban |
| DU13 | [CC] | Seasons, rewards, leaderboard | Season reset tested with a short season |

## 5. Risks
- **Saves during teleport (DU11):** the old server must save and release the profile before the reserved server loads it. This is the riskiest step.
- **Reserved servers load the whole map.** They need a duel mode that skips bases, bubbles and events, or a separate small place.
- **One island means one match at a time.** Others wait up to 4 minutes. The island count is in Config, so copies can be added.
- **Raids during a duel:** the player's other creatures can still be stolen. The menu should say so.
- **Button mashing:** without movement, skill comes from timing, swaps and elements. If DU4 feels flat, a timed Dodge button is the first thing to try. It is not planned.
- **Player cap:** the new map has 48 bases, but `docs/PLAN.md` still says 24 and that the place is set to 60. Check it before publishing.

## 6. Stages in duels: WAITING, do not build yet

Asked for by the user on 2026-12-25, passed on by the creature session. Build it only once the user has uploaded everything (stage models and mutation rules). The stages themselves are in docs/STAGES_DESIGN.md; this is its step ST5.

- **Who can fight:** a creature can enter casual matchmaking as soon as its egg has finished incubating and hatched. No minimum level or stage. An egg still incubating cannot enter. Resting creatures still wait (section 2).
- **Power by stage:** `Duel.scale` is multiplied by `Config.Stages[stage].powerMult`, with the stage from `Stage.of(level)`. The server works it out when the match starts; nothing is saved.
- **No numbers yet:** `powerMult` is 1 for every stage until the user picks. Level already raises power by 5% a level, so a stage bonus comes on top.
- **Second power:** already opens at level 5, which is where stage 2 starts.
- **Model:** the arena shows the creature's own stage model (`Duel/Stage.luau`, which is the arena's show stage and not a growth stage).
- **Combat variants (replaces "mutations are looks only"):** reported by the creature session on 2026-12-25 as the user's locked spec. The 10 mutations (Overgrown, Gilded, Toxic, Frozen, Ancient, Mecha, Voidtouched, Cosmic, Prismatic, Celestial) give arena buffs to HP, Attack, Speed and CooldownReduction, an automatic idle aura, and no cash multiplier. Not built. Before building:
  - the user confirms the numbers (the creature session is proposing a `VariantsConfig` table);
  - Speed needs a meaning, since duels have no Speed stat. Suggestion: a shorter wait between moves (now 0.8 s, which is also the length of the combat clips);
  - buffs stack on level, rarity and stage power, so test fights must be run again;
  - decide whether ranked counts them;
  - removing the cash multipliers is a change to the main game's economy, not to duels.
  - Where it fits: one Config row per mutation with four multipliers, 1 when there is no mutation. `Duel.newFighter` reads `record.mutation` once at match start. HP and Attack multiply `maxHp`, `hp` and `atk` there. CooldownReduction becomes a value on the fighter, used where `Battle.act` sets `readyAt`. Speed becomes the fighter's own move time, used for `lockUntil`, with `Duel.hitSeconds` and the clip's playback scaled by the same amount, so the hit still lands on the strike. The client needs that move time in `DuelFighterView`. Practice dummies copy the record, so they get the same buffs.
- **Trophies for a win (from the mechanics session, 2026-12-25; build with DU6):** when a real match ends in a win, the match's one `finish` calls `TrophyService.award(player, "DuelWin")` once, on the server. Never for practice, a draw or a loss. The pay is `Config.Trophies.Pay.DuelWin`. Against farming with a friend: at most **3 paid wins a day against the same player** (decided by the user, 2026-12-25; goes in `Config.Duel`). A cap kept only in server memory resets when both rejoin, so it has to be saved (a schema change). Not confirmed by the user: a win by the other player leaving also pays and counts towards the 3 (the suggested default).
- **Needs first:** ST1 (`Config.Stages`, `Math/Stage`), ST3 (stage models), and DU6 (matchmaking). ST1 and the base part of ST3 are committed (2026-12-25): use `Stage.def(level).powerMult`, and `CreatureVisuals.findModel(folder, creatureId, level)` with `scaleFor(model, level)`, as `PlotService.buildCreatureModel` does.
- **Done when:** a freshly hatched creature can queue, an egg cannot, and specs show the same creature's power changing at levels 5 and 9 by exactly `powerMult`.
- **For the user to decide:** the power of each stage; whether matching should pair similar strength, since a new Baby could meet an Apex; whether ranked keeps its rule of 3 creatures at level 5+.

## 7. Still open
- Floor radius is 80 and the slides, floor pads and cannons are gone (2026-12-24, `TrimArena.luau`); older lines about them no longer apply. On 2026-12-25 everything around the floor was moved out by 1.2 (`SpreadArena.luau`) and 8 fountains went into the water ring (`BuildArenaWater.luau`).
- Where the island goes: settled. `Workspace.DuelArena`, floor centre (-692, 45, 728), placed 2026-12-24 (first in version 414; solid ground and wider slides from saved version 420). Its markers are in `DuelArena.Markers` for DU3.
- Ranked matches run in separate servers, so players in the main world will not see them.
- Tanishk's OK on the two changed required rules.
- The element list, power names and season rewards.
- Whether winning pays cash or food. For now it gives only XP.
