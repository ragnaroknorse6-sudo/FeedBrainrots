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
		Position = UDim2.new(0.5, 0, 1, -130),
		Size = UDim2.fromOffset(200, 14),
		BackColor = Color3.fromRGB(60, 40, 90),
		FuelColor = Color3.fromRGB(255, 170, 60),
		LowColor = Color3.fromRGB(255, 80, 80),
		LowFraction = 0.25,
		Corner = UDim.new(0, 7),
		DisplayOrder = 3,
		ButtonText = "JET",
		ButtonPosition = UDim2.fromScale(0.86, 0.55),
		ButtonScale = 0.16,
		ButtonColor = Color3.fromRGB(255, 120, 40),
	},
}
