--!strict
-- Weapon skins and movement trails (step E3). Every item is paid: nothing is
-- free from the start. One trail and one skin per weapon for each rarity
-- tier, all static (no animation yet; VFX come later).
--
-- Cash and Gems prices come from the Robux price (Config.Pricing), so a tier's
-- price is set once in TierRobux.

local Types = require(script.Parent.Parent.Types)

-- Robux price of each rarity tier. Placeholders to tune.
local TierRobux: { [Types.RarityId]: number } = {
	Common = 25,
	Uncommon = 49,
	Rare = 99,
	Epic = 199,
	Legendary = 399,
	Mythic = 799,
}

-- Movement trail looks, one per tier. `from` is the colour at the character,
-- `to` the colour at the tail.
local Trails: { [string]: Types.TrailDef } = {
	TrailPopDust = {
		name = "Pop Dust",
		rarity = "Common",
		from = Color3.fromRGB(235, 235, 235),
		to = Color3.fromRGB(170, 170, 170),
		width = 0.8,
		lifetime = 0.5,
		transparency = 0.3,
	},
	TrailMintFizz = {
		name = "Mint Fizz",
		rarity = "Uncommon",
		from = Color3.fromRGB(120, 240, 130),
		to = Color3.fromRGB(60, 170, 90),
		width = 0.9,
		lifetime = 0.6,
		transparency = 0.25,
	},
	TrailSkyRibbon = {
		name = "Sky Ribbon",
		rarity = "Rare",
		from = Color3.fromRGB(110, 190, 255),
		to = Color3.fromRGB(50, 110, 230),
		width = 1,
		lifetime = 0.7,
		transparency = 0.2,
	},
	TrailVioletComet = {
		name = "Violet Comet",
		rarity = "Epic",
		from = Color3.fromRGB(200, 120, 255),
		to = Color3.fromRGB(110, 50, 200),
		width = 1.2,
		lifetime = 0.8,
		transparency = 0.15,
	},
	TrailGoldRush = {
		name = "Gold Rush",
		rarity = "Legendary",
		from = Color3.fromRGB(255, 225, 90),
		to = Color3.fromRGB(255, 140, 30),
		width = 1.4,
		lifetime = 0.9,
		transparency = 0.1,
	},
	TrailCosmicSwirl = {
		name = "Cosmic Swirl",
		rarity = "Mythic",
		from = Color3.fromRGB(255, 90, 200),
		to = Color3.fromRGB(80, 200, 255),
		width = 1.6,
		lifetime = 1,
		transparency = 0,
	},
}

-- Skin looks by tier. The same look is used for every weapon; a skin tints
-- the weapon's parts toward `color` (see SkinStrength) and sets `material`.
-- Parts of a weapon Tool with the attribute NoSkin = true are left alone.
local SkinLooks: { { rarity: Types.RarityId, label: string, color: Color3, material: Enum.Material } } =
	{
		{
			rarity = "Common",
			label = "Chalk",
			color = Color3.fromRGB(235, 235, 235),
			material = Enum.Material.SmoothPlastic,
		},
		{
			rarity = "Uncommon",
			label = "Mint",
			color = Color3.fromRGB(110, 225, 130),
			material = Enum.Material.SmoothPlastic,
		},
		{
			rarity = "Rare",
			label = "Ocean",
			color = Color3.fromRGB(70, 140, 255),
			material = Enum.Material.Metal,
		},
		{
			rarity = "Epic",
			label = "Amethyst",
			color = Color3.fromRGB(170, 90, 255),
			material = Enum.Material.Glass,
		},
		{
			rarity = "Legendary",
			label = "Gilded",
			color = Color3.fromRGB(255, 200, 40),
			material = Enum.Material.Foil,
		},
		{
			rarity = "Mythic",
			label = "Nebula",
			color = Color3.fromRGB(255, 80, 190),
			material = Enum.Material.Neon,
		},
	}

return {
	TierRobux = TierRobux,
	Trails = Trails,
	-- Weapons that get a skin per tier (ids in Config.Catalog).
	SkinWeapons = { "BubbleBlaster", "SkyBow" },
	SkinLooks = SkinLooks,
	-- How far a skin pulls a part's own colour toward the skin colour, 0 to 1.
	-- Below 1 keeps the weapon's shading and details.
	SkinStrength = 0.7,
	-- Catalog categories, equip slot name for trails, and the "none" value.
	TrailCategory = "Trail",
	SkinCategory = "Skin",
	TrailSlot = "Trail",
	None = "",
	-- EquipCosmetic intents per player.
	EquipRate = 2,
	EquipBurst = 4,
}
