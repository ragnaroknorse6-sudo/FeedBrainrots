--!strict
local Types = require(script.Parent.Parent.Types)

-- Treadmills and Speed Points (step S1). Running on a hub treadmill pays Speed
-- Points every second; faster treadmills pay more but need a minimum speed
-- tier (tiers are bought in S2). Standing still pays a reduced share, so
-- mobile players aren't punished. All numbers are placeholders to tune.

-- Speed tier ladder (step S2). Tier n adds PerTier to the base walk speed.
-- Tier n costs Speed Points (earned on treadmills) AND Cash; any tier can also
-- be bought with Robux as a catalog item (Config.Catalog "SpeedTier<n>"),
-- which jumps the player straight to that tier.
local Ladder = {
	Count = 16,
	BaseSpeed = 16, -- walk speed at tier 0
	PerTier = 2,
	Cap = 48, -- no walk speed, boosts included, goes above this
	PointsBase = 50, -- Speed Points for tier 1
	PointsGrowth = 1.6, -- each tier costs this much more
	CashBase = 2_000, -- Cash for tier 1
	CashGrowth = 2.5,
	-- Robux price and catalog rarity of each tier (Robux must be a Config.Monetization.ItemTiers price).
	RobuxByTier = { 25, 25, 25, 25, 49, 49, 49, 49, 99, 99, 99, 199, 199, 399, 399, 799 } :: { number },
	RarityByTier = {
		"Common",
		"Common",
		"Common",
		"Common",
		"Uncommon",
		"Uncommon",
		"Uncommon",
		"Uncommon",
		"Rare",
		"Rare",
		"Rare",
		"Epic",
		"Epic",
		"Legendary",
		"Legendary",
		"Mythic",
	} :: { Types.RarityId },
	ItemPrefix = "SpeedTier", -- catalog ids: SpeedTier1 .. SpeedTier16
	ItemCategory = "Speed",
	RebirthKeep = 0.5, -- share of the tier a rebirth keeps (used from step 2.13)
}

return {
	Ladder = Ladder,

	-- Temporary boosts (kept in the profile's boosts table, key -> expiry).
	-- Each adds bonus (0.2 = +20%) to the walk speed while active. A key that
	-- matches a Config.Foods id starts when that food is thrown (the Taco). A
	-- boost with a gems price is sold in the Speed panel (BuyBoost), refused
	-- while that boost is still running.
	Boosts = {
		Taco = { bonus = 0.2, seconds = 10 },
		SpeedPotion = { bonus = 0.5, seconds = 300, gems = 25, label = "Speed Potion" },
	} :: { [string]: { bonus: number, seconds: number, gems: number?, label: string? } },
	BoostAttribute = "SpeedBoostEndsAt", -- on the player: latest boost expiry (unix seconds)
	BoostBuyRate = 1,
	BoostBuyBurst = 2,
	BuyRate = 2, -- BuySpeedTier intents per second
	BuyBurst = 3,
	SpeedAttribute = "WalkSpeedNow", -- the speed the server set, on the player

	-- Server speed check: someone covering more ground than their speed allows
	-- is moved back to where they last were allowed.
	Check = {
		TickSeconds = 0.5,
		Slack = 1.6, -- allowed distance is walk speed x this (lag, slopes, seats)
		MinAllowed = 20, -- studs per second, whatever the speed
		Grace = 3, -- seconds after a spawn with no check, until the plot teleport
		SettleSeconds = 1, -- no check after a server teleport; keep under a steal's hold
		BurstSpeed = 110, -- studs per second during a dash or knockback
		FlightSpeed = 220, -- in a launch pad flight; its fastest dive covers about 170
		FlightGrace = 3, -- seconds after landing that FlightSpeed still counts
		-- How far ahead of the limit someone may get (lag) before the pull back:
		-- this many seconds' worth of it, or MinExcess studs if that is more.
		ExcessSeconds = 2,
		MinExcess = 80,
	},

	-- The hub props are named after these (Config.World.HubProps).
	Treadmills = {
		{ name = "Treadmill_Slow", label = "Slow", pointsPerSecond = 1, minTier = 0 },
		{ name = "Treadmill_Fast", label = "Fast", pointsPerSecond = 4, minTier = 3 },
		{ name = "Treadmill_Turbo", label = "Turbo", pointsPerSecond = 15, minTier = 8 },
	},

	TickSeconds = 1,
	IdleFraction = 0.25, -- share paid when standing still on a treadmill
	MinRunSpeed = 8, -- studs per second of ground travel that counts as running
	FloorProbe = 8, -- studs below the root searched for a treadmill surface
	RefuseCooldown = 5, -- seconds between "needs speed tier" messages

	-- Names the server and client share (player attributes).
	PointsAttribute = "SpeedPoints",
	TierAttribute = "SpeedTier",

	Hud = {
		MeterPosition = UDim2.new(0.5, 0, 0, 178),
		MeterSize = UDim2.fromOffset(180, 24),
		MeterLabel = "Speed",
		PanelPosition = UDim2.new(0, 12, 0.4, 126),
		PanelSize = UDim2.fromOffset(210, 150),
		PanelButtonSize = UDim2.fromOffset(120, 52),
		PanelButtonText = "Speed",
		BoardRows = 5,
		BoardWidth = 210,
		BoardRowHeight = 24,
		BuyColor = Color3.fromRGB(110, 235, 130),
		DisabledColor = Color3.fromRGB(110, 100, 125),
		MaxedText = "Max speed",
		PotionKey = "SpeedPotion", -- the Speed panel's Gems boost button
		PotionRowHeight = 30,
		PotionColor = Color3.fromRGB(200, 90, 255),
		BoostText = "  +%ds",
		Position = UDim2.new(0.5, 0, 0, 144), -- under the wave countdown (Bubbles.Hud, ends ~138)
		Size = UDim2.fromOffset(180, 30),
		Color = Color3.fromRGB(60, 40, 90),
		TextColor = Color3.fromRGB(120, 220, 255),
		GainColor = Color3.fromRGB(110, 235, 130),
		Corner = UDim.new(0, 10),
		DisplayOrder = 2,
		Label = "SP",
		PopupSeconds = 1,
		PopupRise = 4, -- studs
		PopupHeight = 4, -- studs above the head
		PopupSize = UDim2.fromOffset(120, 36),
	},
}
