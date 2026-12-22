# Feeding passives (built 2026-12-23)

Feeding a creature (pet or brainrot) gives XP as now, plus one passive. Eating it yourself gives nothing.

## Rules
- Each creature holds **one meal** at a time. A new food replaces it; the same food adds time (cap 3x the base time).
- A meal is timed. Time runs only while you are online, so it cannot be lost overnight.
- Fully grown creatures can still eat for the passive (today they refuse food).
- The server stores `meal = { foodId, secondsLeft }` on the creature record. A stolen creature loses its meal.
- The favourite food makes the passive 1.5x stronger.
- Secrets combos stay as they are.

## One job per food, so there is a reason to choose
| Food | Passive | Effect | Time |
|---|---|---|---|
| Bread Crumb (free) | none, XP only | - | - |
| Taco ($500) | Hustle: more cash | +25% income | 5 min |
| Ice Cream ($5K) | Chill: hard to steal | thief carries it 30% slower | 10 min |
| Hot Sauce ($50K) | Fired up: faster growth | +50% XP from later feeds | 10 min |
| Lucky Taco (not sold for cash) | Lucky: mutation odds | 3x mutation chance on level-up | 10 min |
| Golden Burger ($100M) | Feast: all of the above | income +50%, steal slow, XP, luck | 30 min |

## Tiers (to sort later, when all foods are in)
Tier sets strength and time: 1 basic, 2 good, 3 rare, 4 powerful. New foods pick one job and a tier; no new code per food.

## Why this shape
- One slot keeps it readable (one icon over the creature) and stops stacking everything.
- Income vs defence vs growth is a real choice, especially while raids are on.
- Timed meals keep food being bought, which is the cash sink.
- Auto Feeder gives XP only, so the pass does not hand out free passives.
