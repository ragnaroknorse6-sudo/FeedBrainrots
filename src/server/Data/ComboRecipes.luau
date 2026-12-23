--!strict
-- The secret food combos (step 2.12a). Server-only on purpose: clients can
-- read everything in Config, and players are meant to find these themselves.
-- foods: Config.Foods ids in order (up to Config.Combos.History), fed to one
-- creature within Config.Combos.WindowSeconds. creatureId: what it becomes.
-- rarity: what the fed creature must be; on any other the foods are just eaten.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Combo = require(ReplicatedStorage.Shared.Math.Combo)

local ComboRecipes: { Combo.Recipe } = {
	-- The Mythic keeps this late: a Golden Burger alone can be bought for Robux.
	{
		foods = { "BreadCrumb", "IceCream", "HotSauce", "GoldenBurger" },
		creatureId = "CroissantinoReale",
		rarity = "Mythic",
	},
}

return ComboRecipes
