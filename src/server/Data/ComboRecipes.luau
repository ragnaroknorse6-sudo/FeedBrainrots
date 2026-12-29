--!strict
-- The food combos (build spec 5.2). Server-only on purpose: clients
-- can read everything in Config, and players are meant to find these. A combo
-- with a legendary food is limited by the food itself.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Combo = require(ReplicatedStorage.Shared.Math.Combo)

local ComboRecipes: { Combo.Recipe } = {
	{ id = "StreetFeast", foods = { "Taco", "Noodles" } },
	{ id = "SweetSlip", foods = { "Banana", "IceCream" } },
	{ id = "SnackBox", foods = { "BreadCrumb", "Taco", "Banana" } },
	{ id = "SpicyTaco", foods = { "Taco", "HotSauce" } },
	{ id = "FireRoll", foods = { "HotSauce", "Sushi" } },
	{ id = "PartyNight", foods = { "Pizza", "EnergySoda" } },
	{ id = "TropicalInferno", foods = { "Banana", "DragonFruit" } },
	{ id = "CosmicDiner", foods = { "GoldenBurger", "MoonCheese" } },
	{ id = "Starfall", foods = { "StarCandy", "BlackHoleDonut" } },
	{
		id = "BigBang",
		foods = { "GoldenBurger", "StarCandy", "MoonCheese", "NebulaSmoothie", "BlackHoleDonut" },
	},
}

return ComboRecipes
