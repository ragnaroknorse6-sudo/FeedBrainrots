--!strict
-- Every item that can be owned (design doc E, step E1). C1 adds the two
-- weapons; the shop and the rest of the items come with E1.
--
-- price 0 = everyone owns it, nothing is saved for it.

local Types = require(script.Parent.Parent.Types)

local Catalog: { [string]: Types.CatalogItem } = {
	BubbleBlaster = {
		id = "BubbleBlaster",
		category = "Weapon",
		name = "Bubble Blaster",
		rarity = "Common", -- display only
		currency = "Cash",
		price = 0,
		limited = false,
	},
	SkyBow = {
		id = "SkyBow",
		category = "Weapon",
		name = "Sky Bow",
		rarity = "Uncommon",
		currency = "Cash",
		price = 25_000, -- placeholder until the E1 price pass
		limited = false,
	},
}

return Catalog
