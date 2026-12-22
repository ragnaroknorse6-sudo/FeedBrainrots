--!strict
-- Every food (design doc 2.6, step 2.6b). Costs are cash for one at the shop;
-- 0 = not sold for cash. The Golden Burger also comes from Robux and events.
--
-- meal is the timed passive a creature gets (docs/FEEDING_DESIGN.md). Prices
-- follow its strength. An income meal pays for itself when the creature earns
-- more than cost / (income x seconds) a second: a Taco from about $7 (late
-- Common), a Golden Burger from about $111K (Legendary). The burger also
-- finishes a secret combo, so it must stay expensive.
-- Side effects other than XP (mutation rolls, Taco speed) are applied by the
-- steps that own them (2.11a, 2.6c).

local Types = require(script.Parent.Parent.Types)

local Foods: { [Types.FoodId]: Types.FoodDef } = {
	BreadCrumb = { displayName = "Bread Crumb", cost = 0, xp = 1, mutationChance = 0 },
	Taco = {
		displayName = "Taco",
		cost = 500,
		xp = 10,
		mutationChance = 0,
		speedBoost = 1.15,
		meal = { name = "Hustle", text = "+25% cash", seconds = 300, income = 0.25 },
	},
	IceCream = {
		displayName = "Ice Cream",
		cost = 5_000,
		xp = 60,
		mutationChance = 0.02,
		mutation = "Frozen",
		meal = { name = "Chill", text = "thieves 30% slower", seconds = 600, steal = 0.3 },
	},
	HotSauce = {
		displayName = "Hot Sauce",
		cost = 50_000,
		xp = 400,
		mutationChance = 0.02,
		mutation = "Blazing",
		meal = { name = "Fired Up", text = "+50% XP from feeds", seconds = 600, xp = 0.5 },
	},
	-- From the Lucky Food pack (5.2).
	LuckyTaco = {
		displayName = "Lucky Taco",
		cost = 0,
		xp = 60,
		mutationChance = 0,
		mutationMult = 3,
		meal = { name = "Lucky", text = "3x mutation chance", seconds = 600, luck = 2 },
	},
	GoldenBurger = {
		displayName = "Golden Burger",
		cost = 100_000_000,
		xp = 2_500,
		mutationChance = 0.05,
		mutation = "Golden",
		meal = {
			name = "Feast",
			text = "+50% cash and XP, slow thieves, 3x luck",
			seconds = 1_800,
			income = 0.5,
			steal = 0.3,
			xp = 0.5,
			luck = 2,
		},
	},
}

return Foods
