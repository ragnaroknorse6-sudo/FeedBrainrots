# Food, powers and mutations

Source: the friend's plan ("Feed a Brainrot Food, Powers and Mutations Plan.pdf", December 2026).
Numbers: `Config.Foods`, `Config.Powers`, `server/Data/ComboRecipes`.

## Decided by the user (2026-12-27)
- Food prices as in the plan (Golden Burger $5M, legendary up to $25M). Merchant burger is half: $2.5M.
- A mutation from food earns at most 3x. Luck drops keep their full value.
- Element powers stay and can go in the 3 slots next to food and combo powers.
- Timed meal boosts stay on the foods that had them.

## Weather pairing (first serving in this weather = empowered)
| Weather | Common | Rare | Legendary |
|---|---|---|---|
| Taco Rain | Taco | Pizza | Black Hole Donut |
| Golden Hour | Bread Crumb | Dragon Fruit | Golden Burger |
| Snowstorm | Ice Cream | Sushi | Moon Cheese |
| Heatwave | Banana | Hot Sauce | Star Candy |
| Rainbow Night | Noodles | Energy Soda | Nebula Smoothie |

## Built
First serving (power, mutation, empowered), legendary limit, 10 combos, slots at levels 3/7/10, battle
effects, save v19, Food button in the item bar.

## Not built yet
- Built: power screen (equip, shown mutation, recipe book) from the creature card, and the first-serving warning.

- Icons for the 10 new foods (models are in ReplicatedStorage.FoodModels, saved with the place).
- Practice duels to tune damage. Element powers (80-120) are stronger than the common food powers.

## Changed by this
- The old secret food combo (Croissantino Reale) is gone; that creature now comes only from luck.
- A fed creature has a mutation, so it no longer counts for fusing or orders that need an unmutated one.
