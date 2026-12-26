# Three growth stages (ST1 and ST2 built 2026-12-25; ST3 and ST4 partly)

Asked for by the user: every egg goes through 3 stages of mutation after being
given food. The user gives the mutation rules to the "Pokémon-like creature battler
spec" session, which passes them on; section 3 is their place.

## 1. How it plays

1. A capsule becomes an egg and hatches on its timer, as today (`Config.Hatch`).
2. The creature starts as a Baby. Food gives XP and XP gives levels, as today.
3. Reaching level 5 or level 9 changes its stage: new model, a reveal, and the
   stronger look for its mutation, if it has one.

| Stage | Levels | Total food XP to reach it |
|---|---|---|
| 1 Baby | 1 to 4 | 0 |
| 2 Grown | 5 to 8 | 93 |
| 3 Apex | 9 and 10 | 700 (level 10 is 1,129) |

XP totals come from `Config.Growth` (10 XP for the first level, x1.6 after).
Levels are the ones in CLAUDE.md. The stages belong to the creature
from the egg, and the egg itself is not fed.

## 2. Data

- The stage is worked out from the saved level. No new save field for it.
- `Config.Stages`: a list in order, each `{ id, name, fromLevel, modelScale, powerMult, mutationStrength }`.
- `Math/Stage`: `Stage.of(level)` gives 1, 2 or 3; `Stage.crossed(old, new)`
  lists the stages passed, because one feed can jump several levels.
- `powerMult` stays 1 for every stage until the user decides it. Level already
  raises duel power, so a stage bonus comes on top of that.
- Creatures players already own get the stage of their level, with no migration.

## 3. Mutations

The user's spec is in docs/MUTATION_PLAN.md, Part 1. It says how the 10 mutations
look and that each gets stronger from Egg to Baby to Grown to Apex. How a
creature gets one was decided separately, below.

**What the spec settles**

- The egg already shows its mutation, so that mutation is known when the egg is
  made. This fits today's roll: a pop can already give one, and it is saved with
  the capsule and the egg.
- A creature has one mutation at a time, and its look grows with the stage.
  Strength is worked out from the stage, so it needs no new save field.
- The look is a kit on the creature's own model (Art session), chosen by
  mutation and strength: 1 egg, 2 Baby, 3 Grown, 4 Apex. `Config.Stages` gets
  `mutationStrength` (2, 3, 4); the egg is always 1.

**Decided by the user, 2026-12-25 ("Use your suggestions")**

1. Mutations are luck, not guaranteed. The right food improves the chance.
2. The 10 replace Golden, Frozen, Blazing and Rainbow.
3. The hatched creature is fed, not the egg.
4. Claude sets starting numbers; the user adjusts them.

**When it rolls.** As today: once at the pop, then once per level gained. A better
one replaces a worse one. No extra roll at a stage; the stage only makes the look
stronger.

**Starting numbers (chance per roll)**

| Mutation | Chance | About | Income |
|---|---|---|---|
| Overgrown | 0.45% | 1 in 222 | 1.5x |
| Gilded | 0.40% | 1 in 250 | 2x |
| Toxic | 0.30% | 1 in 333 | 2.5x |
| Frozen | 0.25% | 1 in 400 | 3x |
| Ancient | 0.20% | 1 in 500 | 3.5x |
| Mecha | 0.15% | 1 in 667 | 4x |
| Voidtouched | 0.10% | 1 in 1,000 | 5x |
| Cosmic | 0.07% | 1 in 1,429 | 6x |
| Prismatic | 0.05% | 1 in 2,000 | 8x |
| Celestial | 0.03% | 1 in 3,333 | 10x |

The total is 2%, the same as today's four. The average bonus per roll is 3.9%
against 4.3% today, so the economy barely moves.

**Creatures players already own**

| Now | Becomes | Income |
|---|---|---|
| Golden | Gilded | 2x, unchanged |
| Frozen | Frozen | 3x, unchanged |
| Blazing | Mecha | 4x, unchanged |
| Rainbow | Prismatic | 8x, unchanged |

Blazing to Mecha is Claude's pick, because it is the only one that also earns 4x.

**What else changes**

- Save version 17: rename the mutation on every saved creature, capsule, egg,
  expedition creature and Index entry. The Duel plan's DU10 also expected 17, so
  whichever is built second takes 18.
- Foods: Ice Cream favours Frozen (+2%), Hot Sauce Mecha (+2%), Golden Burger
  Gilded (+5%). Lucky Taco still triples every chance. The other six have no food
  yet; new foods can fill them later.
- Events keep today's odds, so their multipliers change: Golden Hour Gilded x25,
  Snowstorm Frozen x20, Heatwave Mecha x20, Rainbow Night Prismatic x20.
- Fusion gives Gilded instead of Golden.
- Announced to the whole server: Mecha and rarer (today: Blazing and Rainbow).
- New names and colours in the Index, photo card, creature card and debug panel.
- Until the art kits arrive, each mutation shows as a colour and particles.

## 4. Models and the reveal

- Models `Stage1`, `Stage2`, `Stage3` per creature line (docs/CREATURE_SPEC.md).
  A missing stage uses the model the game has now.
- `modelScale` is how big that stage's model was made. The game divides the
  level's size by it, so a creature does not suddenly double in size.
- Reveal: about 2 seconds of glow, model swap, then a toast. Everyone nearby sees it.

## 5. Build steps

Built: ST1, ST2; for ST3 the base creatures (also when carried off or put back)
and the egg's mutation look; for ST4 the glow, label, toast, Index dots and the
stage on the creature card. A stage's model goes in `ServerStorage.Creatures`
as `<modelName>_Stage1`, `_Stage2` or `_Stage3` (tested with a stand-in);
without one the creature keeps its current model.
Every picture, reveal, photo card and decoy follows the stage too, and Index has
Baby, Grown and Apex buttons for creatures that have stage models. A stage can
also have a drawn picture: `Config.Pictures.Creatures["<modelName>_Stage2"]`.
Left: duels show the one model (arena on hold); the art kits; ST5.

| # | Step | Done when |
|---|---|---|
| ST1 | `Config.Stages`, `Math/Stage` with specs | Every level gives the right stage |
| ST2 | GrowthService reports a stage change; the 10 mutations with save version 17 (section 3) | Feeding past level 5 and 9 fires once each, also in one jump |
| ST3 | Model swap and mutation kit for egg, base, stash, decoy, carried and duel creatures | Two players see the same stage |
| ST4 | Reveal, Index and creature card | Checked on phone and PC sizes |
| ST5 | Duel power by stage (Duel session) | Specs pass |
