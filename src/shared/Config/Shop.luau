--!strict
-- The shop's look, tabs and texts (step E1). Prices are in Config.Pricing and
-- Config.Catalog. Sizes are px at the reference height; UI/ShopWindow scales the
-- whole window to the screen.

export type ShopTab = { name: string, icon: string, categories: { string } }

return {
	Title = "SHOP",
	Subtitle = "Gear, looks and boosts",
	Snacks = {
		Title = "SNACK SHOP",
		Subtitle = "Snacks for your creatures",
		TabName = "Snacks",
		Icon = "taco",
	},

	-- Catalog categories in each tab. A category in no tab gets a tab of its own.
	Tabs = {
		{ name = "Weapons", icon = "blaster", categories = { "Weapon", "Bow Pierce" } },
		{ name = "Jetpacks", icon = "jet", categories = { "Jetpack" } },
		{ name = "Speed", icon = "speed", categories = { "Speed" } },
		{
			name = "Upgrades",
			icon = "lock",
			categories = { "Carts", "Base Lock", "Carry Speed", "Incubators" },
		},
		{ name = "Trails", icon = "trail", categories = { "Trail" } },
		{ name = "Skins", icon = "skin", categories = { "Skin" } },
	} :: { ShopTab },
	BoostIcons = {
		BaseLock = "lock",
		LuckyFood = "luckytaco",
		GoldenBurger = "burger",
		CashSmall = "cash",
		CashMedium = "cash",
		CashLarge = "cash",
	} :: { [string]: string },
	BoostsIcon = "boost",
	PassesIcon = "star",
	GemsTabName = "Gems", -- the Robux Gem packs, after the other tabs

	-- What an item does, by id or category.
	Texts = {
		BubbleBlaster = "Shoots quick balls that pop bubbles.",
		SkyBow = "Hold to draw. A full draw flies far and hits hard.",
		["Bow Pierce"] = "One arrow goes through more bubbles.",
		Jetpack = "Fly between the islands. Better packs fly longer.",
		Speed = "Jump straight to this walking speed tier.",
		["Base Lock"] = "Your base stays locked for longer.",
		["Carry Speed"] = "Walk faster while you carry a creature.",
		Incubators = "Hatch one more egg at the same time.",
		Carts = "Carry more mystery capsules in one trip.",
		Trail = "Leaves a trail behind you. Put it on in your bag.",
		Skin = "A new look for your weapon. Put it on in your bag.",
		Gems = "Gems buy items in every tab.",
	} :: { [string]: string },

	-- Layout
	Reference = 900, -- screen height the PC sizes are for
	PhoneReference = 560,
	Order = 20, -- over the windows' backdrop, like Config.UiTheme.Panel
	Shade = 0.14, -- transparency of the shade over the game
	PC = {
		Awning = 62,
		AwningTile = 176, -- width of four stripes
		Side = 28,
		TitleLeft = 28,
		TitleTop = 72,
		Title = Vector2.new(400, 82),
		TitleSize = 34,
		SubSize = 18,
		TabHeight = 52,
		TabSize = 21,
		Gap = 18,
		DetailWidth = 400,
		CardHeight = 212,
		CardWidth = 224, -- at least; the cards fill the row
		BottomHeight = 60,
		BuyHeight = 58,
		Icon = 150,
		Texts = true,
	},
	Phone = {
		Awning = 34,
		AwningTile = 96,
		Side = 22,
		TitleLeft = 170, -- clear of Roblox's own buttons
		TitleTop = 26,
		Title = Vector2.new(290, 56),
		TitleSize = 25,
		SubSize = 14,
		TabHeight = 48,
		TabSize = 18,
		Gap = 10,
		DetailWidth = 330,
		CardHeight = 134,
		CardWidth = 200,
		BottomHeight = 50,
		BuyHeight = 52,
		Icon = 92,
		Texts = false, -- no long text: there is no room
	},
	Corner = UDim.new(0, 16),
	Pill = Vector2.new(150, 42),
	CloseSize = 52,

	-- Colours
	TitleColor = Color3.fromRGB(34, 104, 204),
	TabActiveColor = Color3.fromRGB(247, 196, 76),
	DetailColor = Color3.fromRGB(240, 186, 84),
	DetailEdge = Color3.fromRGB(122, 74, 22),
	DetailText = Color3.fromRGB(66, 38, 12),
	RaysTransparency = 0.82,
	EffectColor = Color3.fromRGB(255, 233, 184),
	PanelColor = Color3.fromRGB(42, 38, 96),
	CardColor = Color3.fromRGB(68, 62, 150),
	CardActiveColor = Color3.fromRGB(196, 140, 48),
	TileFade = 0.5, -- how far a card's colour fades into the card
	CashColor = Color3.fromRGB(46, 140, 76),
	GemsColor = Color3.fromRGB(112, 74, 172),
	RobuxColor = Color3.fromRGB(38, 116, 158),
	TearsColor = Color3.fromRGB(37, 111, 141),
	DisabledColor = Color3.fromRGB(129, 114, 155),
	OwnedColor = Color3.fromRGB(46, 140, 76),
	BagColor = Color3.fromRGB(42, 150, 142),
	UseColor = Color3.fromRGB(247, 196, 76),

	EnterSeconds = 0.34, -- the window slides up
	EnterFrom = 0.08, -- share of the screen it starts lower
	NameTextSize = 19,
	BodyTextSize = 18,
	EffectTextSize = 23,
	EffectsTitle = "WHAT IT DOES",
	BoostsTitle = "ACTIVE:",
	NoBoostsText = "No boosts running",
	BagText = "OPEN BAG",
	UseText = "HOLD IT",
	HaveText = "You have %d",
	PackText = "x%d",
	RequiresText = "Get %s first",
	RobuxSoonText = "Soon", -- shown on a Robux button without a product id
	OwnedText = "Owned",
	ReachedText = "Reached", -- a speed tier the player is already at or past
	EmptyText = "Nothing for sale here yet.",
}
