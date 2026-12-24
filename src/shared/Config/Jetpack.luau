--!strict
-- Jetpack mechanics (step J1). Six paid jetpacks, one per rarity tier; a
-- player flies the one they equipped, or the best they own. Hold Space (or the JET button) in the
-- air to climb; fuel drains while thrusting and refills on the ground.
-- The model comes later; until then the jetpack has no visual.
--
-- Prices come from the Robux tiers in Config.Cosmetics.TierRobux and the
-- E1 price formula. All numbers are placeholders to tune in play.

local Types = require(script.Parent.Parent.Types)

type JetpackDef = {
	id: string, -- Config.Catalog id
	name: string,
	rarity: Types.RarityId,
	fuelSeconds: number, -- seconds of thrust from a full tank
	climbSpeed: number, -- studs per second upwards while thrusting
}

-- Worst to best. The order is the tier: a higher entry replaces a lower one.
local Items: { JetpackDef } = {
	{
		id = "JetpackCommon",
		name = "Spark Pack",
		rarity = "Common",
		fuelSeconds = 3,
		climbSpeed = 24,
	},
	{
		id = "JetpackUncommon",
		name = "Minty Booster",
		rarity = "Uncommon",
		fuelSeconds = 4,
		climbSpeed = 28,
	},
	{
		id = "JetpackRare",
		name = "Sky Rocket",
		rarity = "Rare",
		fuelSeconds = 5.5,
		climbSpeed = 32,
	},
	{
		id = "JetpackEpic",
		name = "Violet Surge",
		rarity = "Epic",
		fuelSeconds = 7,
		climbSpeed = 37,
	},
	{
		id = "JetpackLegendary",
		name = "Gold Comet",
		rarity = "Legendary",
		fuelSeconds = 9,
		climbSpeed = 42,
	},
	{
		id = "JetpackMythic",
		name = "Cosmic Drive",
		rarity = "Mythic",
		fuelSeconds = 12,
		climbSpeed = 50,
	},
}

return {
	EquipSlot = "Jetpack", -- EquipCosmetic slot
	Items = Items,
	Category = "Jetpack",

	-- Fuel is a fraction, 0 to 1, of the tank.
	RefuelSeconds = 4, -- grounded, from empty to full
	MinFuelToStart = 0.1, -- fraction needed to begin a burn
	TickSeconds = 0.1, -- server fuel step
	ConfirmGrace = 0.6, -- seconds the client thrusts before the server must confirm
	ClimbResponse = 6, -- how fast the climb speed settles (per second)

	-- Invisible walls standing on every base's fence, so a jetpack carries
	-- only the base's owner over it (client Controllers/FenceController). The parts of the base
	-- they stand on; the laser wall fills the space over the gate.
	Fence = {
		Parts = { "WallLeft", "WallRight", "WallBack", "WallFrontA", "WallFrontB", "LaserWall" },
		Height = 1000, -- studs; the best jetpack climbs about 600 on one tank
		Thickness = 2, -- at least this, so nobody slips through at speed
	},

	-- Names the server and client share.
	TierAttribute = "JetpackTier", -- on the player: 0 none, else the index in Items
	FuelAttribute = "JetpackFuel", -- on the player: 0 to 1
	ActiveAttribute = "JetpackOn", -- on the character while thrusting

	-- Thrust messages per player (a press and a release each).
	Rate = 4,
	Burst = 8,

	Hud = {
		-- The fuel bar (UI/FuelMeter). Boxes are px inside Size, before scaling.
		Size = Vector2.new(300, 96),
		Scale = 0.86,
		PhoneScale = 0.62,
		Right = 16,
		Bottom = 14,
		PhoneRight = 12, -- px from the right
		PhoneAbove = 180, -- px from the bottom: over the jetpack button
		Badge = 88,
		Bar = Rect.new(46, 24, 296, 88), -- the frame
		Border = 7, -- frame around the glass
		Corner = 20,
		Surface = 5, -- width of the fuel's bright end
		Notches = 17,
		LongNotch = 4, -- every this many
		TextSize = 24,
		Tag = Rect.new(108, 0, 252, 28),
		TagSize = 16,
		Star = 36,
		TagColor = Color3.fromRGB(255, 205, 84),
		TagText = Color3.fromRGB(70, 38, 12),
		Edge = Color3.fromRGB(31, 23, 72),
		Glass = Color3.fromRGB(36, 30, 84),
		NotchColor = Color3.fromRGB(214, 226, 255),
		GlowBlur = 16,
		GlowSpread = 6,
		GlowRest = 0.55, -- transparencies
		GlowBright = 0.1,
		-- The first whose upTo is not under the fuel, 0 to 1. "%d" is the level.
		States = {
			{
				upTo = 0.2,
				top = Color3.fromRGB(255, 104, 120),
				bottom = Color3.fromRGB(206, 28, 62),
				surface = Color3.fromRGB(255, 166, 174),
				frame = Color3.fromRGB(255, 92, 108),
				tag = "FUEL LOW!",
				warns = true,
				glows = true,
				full = false,
			},
			{
				upTo = 0.6,
				top = Color3.fromRGB(92, 226, 142),
				bottom = Color3.fromRGB(18, 140, 104),
				surface = Color3.fromRGB(176, 255, 204),
				frame = Color3.fromRGB(240, 178, 78),
				tag = "JETPACK LV. %d",
				warns = false,
				glows = false,
				full = false,
			},
			{
				upTo = 0.99,
				top = Color3.fromRGB(72, 226, 236),
				bottom = Color3.fromRGB(20, 112, 206),
				surface = Color3.fromRGB(180, 252, 255),
				frame = Color3.fromRGB(240, 178, 78),
				tag = "JETPACK LV. %d",
				warns = false,
				glows = false,
				full = false,
			},
			{
				upTo = 1,
				top = Color3.fromRGB(255, 232, 112),
				bottom = Color3.fromRGB(92, 222, 196),
				surface = Color3.fromRGB(255, 250, 196),
				frame = Color3.fromRGB(240, 178, 78),
				tag = "MAX LV. %d",
				warns = false,
				glows = true,
				full = true,
			},
		},
		-- x and y are shares of the glass.
		Sparkles = {
			{ x = 0.18, y = 0.35, size = 18, seconds = 0.7 },
			{ x = 0.36, y = 0.7, size = 14, seconds = 0.95 },
			{ x = 0.74, y = 0.3, size = 20, seconds = 0.8 },
			{ x = 0.9, y = 0.65, size = 14, seconds = 0.6 },
		},
		FillSeconds = 0.12,
		AlarmSeconds = 0.35,
		BurnScale = 1.08, -- the badge beats while flying
		BurnSeconds = 0.12,
		EnterFrom = 0.7,
		EnterSeconds = 0.35,
		DisplayOrder = 3,
		ButtonPosition = UDim2.new(1, -110, 1, -290),
		ButtonScale = 0.16,
	},
}
