--!strict
-- Every food (design doc 2.6, step 2.6b). Costs are cash at the shop; the
-- Golden Burger is a Robux or event item, so its cost here is 0.
-- Side effects other than XP (mutation rolls, Taco speed) are applied by the
-- steps that own them (2.11a, 2.6c).

local Types = require(script.Parent.Parent.Types)

local Foods: { [Types.FoodId]: Types.FoodDef } = {
	BreadCrumb = { displayName = "Bread Crumb", cost = 0, xp = 1, mutationChance = 0 },
	Taco = { displayName = "Taco", cost = 100, xp = 10, mutationChance = 0, speedBoost = 1.15 },
	IceCream = {
		displayName = "Ice Cream",
		cost = 1_000,
		xp = 60,
		mutationChance = 0.02,
		mutation = "Frozen",
	},
	HotSauce = {
		displayName = "Hot Sauce",
		cost = 25_000,
		xp = 400,
		mutationChance = 0.02,
		mutation = "Blazing",
	},
	GoldenBurger = {
		displayName = "Golden Burger",
		cost = 0,
		xp = 2_500,
		mutationChance = 0.05,
		mutation = "Golden",
	},
}

return Foods
