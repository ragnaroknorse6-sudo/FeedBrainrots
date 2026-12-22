--!strict
-- The secret food combos (step 2.12a). Server-only on purpose: clients can
-- read everything in Config, and players are meant to find these themselves.
-- foods: Config.Foods ids in order (up to Config.Combos.History), fed to one
-- creature within Config.Combos.WindowSeconds. creatureId: what it becomes.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Combo = require(ReplicatedStorage.Shared.Math.Combo)

local ComboRecipes: { Combo.Recipe } = {
	-- Needs a Golden Burger (boss or event food), so it can't be bought early.
	{
		foods = { "BreadCrumb", "IceCream", "HotSauce", "GoldenBurger" },
		creatureId = "CroissantinoReale",
	},
}

return ComboRecipes
