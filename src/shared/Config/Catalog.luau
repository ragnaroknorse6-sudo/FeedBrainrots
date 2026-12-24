--!strict
-- Every item that can be owned (design doc E, step E1). C1 adds the two
-- weapons; the shop and the rest of the items come with E1.
--
-- price 0 = everyone owns it, nothing is saved for it.

local Types = require(script.Parent.Parent.Types)
local Cosmetics = require(script.Parent.Cosmetics)
local Jetpack = require(script.Parent.Jetpack)
local Speed = require(script.Parent.Speed)
local Upgrades = require(script.Parent.Upgrades)

local Catalog: { [string]: Types.CatalogItem } = {
	BubbleBlaster = {
		id = "BubbleBlaster",
		category = "Weapon",
		name = "GILL-O-WATT",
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

-- Trails and skins (step E3), built from Config.Cosmetics. All are paid; their
-- Cash and Gems prices follow from the Robux price.
for id, trail in Cosmetics.Trails do
	Catalog[id] = {
		id = id,
		category = Cosmetics.TrailCategory,
		name = trail.name,
		rarity = trail.rarity,
		currency = "Cash",
		price = 0,
		limited = false,
		robux = Cosmetics.TierRobux[trail.rarity],
	}
end
for _, weaponId in Cosmetics.SkinWeapons do
	local weapon = Catalog[weaponId]
	for _, look in Cosmetics.SkinLooks do
		local id = `Skin{weaponId}{look.label}`
		Catalog[id] = {
			id = id,
			category = Cosmetics.SkinCategory,
			name = `{look.label} {weapon.name}`,
			rarity = look.rarity,
			currency = "Cash",
			price = 0,
			limited = false,
			robux = Cosmetics.TierRobux[look.rarity],
			weapon = weaponId,
			look = { color = look.color, material = look.material },
		}
	end
end

-- Jetpacks (step J1): paid, one per rarity tier.
for _, def in Jetpack.Items do
	Catalog[def.id] = {
		id = def.id,
		category = Jetpack.Category,
		name = def.name,
		rarity = def.rarity,
		currency = "Cash",
		price = 0,
		limited = false,
		robux = Cosmetics.TierRobux[def.rarity],
	}
end

-- Speed tiers (step S2): sold for Robux only here. Buying one jumps the player
-- to that tier. With Speed Points and Cash they are bought in the Speed panel.
for tier = 1, Speed.Ladder.Count do
	local id = `{Speed.Ladder.ItemPrefix}{tier}`
	Catalog[id] = {
		id = id,
		category = Speed.Ladder.ItemCategory,
		name = `Speed Tier {tier}`,
		rarity = Speed.Ladder.RarityByTier[tier],
		currency = "Cash",
		price = 0,
		limited = false,
		access = "RobuxOnly",
		robux = Speed.Ladder.RobuxByTier[tier],
	}
end

-- Base lock length (step 2.10c): cash only, each tier needs the one before.
local LOCK_TIME = Upgrades.LockTime
for tier = 2, #LOCK_TIME.seconds do
	local id = `{LOCK_TIME.itemPrefix}{tier}`
	Catalog[id] = {
		id = id,
		category = LOCK_TIME.category,
		name = `{LOCK_TIME.seconds[tier]}s Base Lock`,
		rarity = LOCK_TIME.rarities[tier] :: any,
		currency = "Cash",
		price = LOCK_TIME.prices[tier],
		limited = false,
		requires = if tier > 2 then `{LOCK_TIME.itemPrefix}{tier - 1}` else nil,
	}
end

-- Carry speed (step 3.6a) and arrow pierce (C3): sold the same way.
local CARRY_SPEED = Upgrades.CarrySpeed
for tier = 2, #CARRY_SPEED.factors do
	local id = `{CARRY_SPEED.itemPrefix}{tier}`
	Catalog[id] = {
		id = id,
		category = CARRY_SPEED.category,
		name = `{math.round(CARRY_SPEED.factors[tier] * 100)}% Carry Speed`,
		rarity = CARRY_SPEED.rarities[tier] :: any,
		currency = "Cash",
		price = CARRY_SPEED.prices[tier],
		limited = false,
		requires = if tier > 2 then `{CARRY_SPEED.itemPrefix}{tier - 1}` else nil,
	}
end
local BOW_PIERCE = Upgrades.BowPierce
for tier = 2, #BOW_PIERCE.pierces do
	local id = `{BOW_PIERCE.itemPrefix}{tier}`
	Catalog[id] = {
		id = id,
		category = BOW_PIERCE.category,
		name = `Pierce {BOW_PIERCE.pierces[tier]} Bubbles`,
		rarity = BOW_PIERCE.rarities[tier] :: any,
		currency = "Cash",
		price = BOW_PIERCE.prices[tier],
		limited = false,
		requires = if tier > 2 then `{BOW_PIERCE.itemPrefix}{tier - 1}` else BOW_PIERCE.weapon,
	}
end
local INCUBATORS = Upgrades.Incubators
for tier = 2, #INCUBATORS.counts do
	local id = `{INCUBATORS.itemPrefix}{tier}`
	Catalog[id] = {
		id = id,
		category = INCUBATORS.category,
		name = `Incubator {INCUBATORS.counts[tier]}`,
		rarity = INCUBATORS.rarities[tier] :: any,
		currency = "Cash",
		price = INCUBATORS.prices[tier],
		limited = false,
		requires = if tier > 2 then `{INCUBATORS.itemPrefix}{tier - 1}` else nil,
	}
end
local CART = Upgrades.Cart
for tier = 2, #CART.counts do
	local id = `{CART.itemPrefix}{tier}`
	Catalog[id] = {
		id = id,
		category = CART.category,
		name = `Cart for {CART.counts[tier]}`,
		rarity = CART.rarities[tier] :: any,
		currency = "Cash",
		price = CART.prices[tier],
		limited = false,
		requires = if tier > 2 then `{CART.itemPrefix}{tier - 1}` else nil,
	}
end

return Catalog
