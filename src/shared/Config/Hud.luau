--!strict
-- The clear HUD (ui/UI_Reference_Board.html): what is always on screen, the main
-- menu and the item bar. Sizes are pixels at the reference height; UI/HudScale
-- scales them to the screen. Phone means Config.CompactHud.MaxHeight or less.

export type MenuItem = {
	color: string, -- Config.UiTheme.Accents
	id: string, -- what the controller registered with UI/Menu
	name: string,
	icon: string, -- Icons.Names below
}

-- A thing on the screen that the menu switches on and off. key is a saved
-- setting (Config.Settings.Hud).
export type MenuSwitch = { key: string, name: string, icon: string }

return {
	-- One 8 x 8 sheet, drawn by assets/ui/calm. Names are in cell order.
	Icons = {
		Image = 120077297945582,
		Cell = 128,
		Columns = 8,
		Names = {
			"cash",
			"gem",
			"tear",
			"shop",
			"bag",
			"paw",
			"book",
			"day",
			"gift",
			"spin",
			"quest",
			"speed",
			"rebirth",
			"shield",
			"friends",
			"gear",
			"news",
			"blaster",
			"bread",
			"taco",
			"ice",
			"sauce",
			"jet",
			"dash",
			"home",
			"bub",
			"slide",
			"what",
			"pin",
			"hub",
			"trap",
			"decoy",
			"you",
			"menu",
			"burger",
			"luckytaco",
			"bow",
			"hammer",
			"trail",
			"skin",
			"lock",
			"star",
			"clock",
			"bell",
			"eat",
			"fire",
			"close",
			"plus",
			"minus",
			"back",
			"down",
			"check",
			"boost",
			"bubble",
			"dot",
			"heart",
			"trophy",
			"chat",
			"emote",
			"hand",
			"warn",
			"sparkle",
		},
	},
	-- Items and shop categories by id; Default for anything new.
	ItemIcons = {
		BubbleBlaster = "blaster",
		SkyBow = "bow",
		FoamHammer = "hammer",
		BreadCrumb = "bread",
		Taco = "taco",
		LuckyTaco = "luckytaco",
		IceCream = "ice",
		HotSauce = "sauce",
		GoldenBurger = "burger",
		Weapon = "blaster",
		Food = "taco",
		Trail = "trail",
		Skin = "skin",
		Jetpack = "jet",
		["Base Lock"] = "lock",
		["Bow Pierce"] = "bow",
		["Carry Speed"] = "speed",
		Incubators = "incubator",
		Carts = "hand",
		Speed = "speed",
		Boost = "boost",
		Pass = "star",
		Upgrade = "speed",
		Default = "star",
	} :: { [string]: string },

	-- By the kind of a reward; food shows its own icon.
	RewardIcons = {
		Income = "cash",
		Cash = "cash",
		Gems = "gem",
		Boost = "boost",
		Creature = "paw",
	} :: { [string]: string },

	Colors = {
		Card = Color3.fromRGB(54, 50, 122),
		Soft = Color3.fromRGB(70, 64, 152),
		Dark = Color3.fromRGB(42, 21, 77), -- edges round light text
		Ink = Color3.fromRGB(245, 250, 255),
		Muted = Color3.fromRGB(216, 206, 246),
		Mint = Color3.fromRGB(44, 140, 96),
		MintSoft = Color3.fromRGB(40, 98, 86),
		MintDeep = Color3.fromRGB(112, 222, 150),
		Butter = Color3.fromRGB(255, 205, 66),
		Coral = Color3.fromRGB(232, 54, 78),
		Header = Color3.fromRGB(74, 68, 166),
		Key = Color3.fromRGB(74, 68, 166),
		CashFill = Color3.fromRGB(46, 158, 72),
		CashBorder = Color3.fromRGB(142, 214, 160),
		CashInk = Color3.fromRGB(255, 255, 255),
		Tray = Color3.fromRGB(42, 38, 96),
		SlotBorder = Color3.fromRGB(165, 140, 209),
		SlotHeld = Color3.fromRGB(115, 95, 149),
		SlotHeldBorder = Color3.fromRGB(255, 216, 102),
		MapRim = Color3.fromRGB(38, 186, 196),
		Track = Color3.fromRGB(30, 26, 70),
	},
	-- The aiming scope, drawn by assets/ui/calm/meters.js (UI/Meters).
	Meters = {
		Image = 89407617329752,
		Cells = {
			Scope = Rect.new(0, 0, 512, 512),
		} :: { [string]: Rect },
		TextColor = Color3.new(1, 1, 1),
		TextEdge = Color3.fromRGB(44, 23, 82),
		TextEdgeThickness = 2,
	},
	-- Shop decorations and the jetpack badge, drawn by assets/ui/calm/shop_sheet.js.
	Art = {
		Image = 92208630506615,
		Cells = {
			Rocket = Rect.new(0, 0, 248, 248),
			Stall = Rect.new(264, 8, 504, 248),
			Awning = Rect.new(512, 0, 1024, 182),
			Flags = Rect.new(0, 262, 500, 412),
			Rays = Rect.new(512, 512, 1024, 1024),
		} :: { [string]: Rect },
	},
	GoalColor = Color3.fromRGB(34, 104, 204),
	MenuColor = Color3.fromRGB(238, 120, 40),
	PillDepth = 4, -- px of lip under the small buttons (Config.UiFx.Raise)
	TextEdge = 1.6, -- px of dark edge round light text
	TextEdgeFrom = 1.5, -- red + green + blue from which text counts as light
	Font = Enum.Font.FredokaOne,
	TitleFont = Enum.Font.FredokaOne,

	Scale = {
		Reference = 760, -- screen height at which a piece is its own size
		PhoneReference = 390,
		Min = 0.8,
		Max = 1.8,
	},
	Tween = { Fast = 0.18, Slide = 0.32 },
	Margin = 16,

	Cash = {
		Size = UDim2.fromOffset(146, 30), -- placed by Config.HudPanels.Money
		Icon = 38, -- bigger than the pill, and over its left end
		IconX = -6,
		TextX = 35,
		TextSize = 17,
		RateSize = 12,
		RateWidth = 46,
		Order = 3,
	},
	Goal = {
		Top = 12,
		PhoneTop = 6,
		Height = 46,
		Corner = UDim.new(0, 14),
		MinWidth = 220,
		MaxWidth = 430,
		PhoneMaxWidth = 245,
		SidePadding = 64, -- icon and margins, beside the text
		TextSize = 16,
		BarHeight = 5,
		RefreshSeconds = 0.25,
		Order = 3,
		-- The first of these that has something to say is shown.
		Priority = {
			"Park",
			"StealHint",
			"Tutorial",
			"QuestReady",
			"GiftReady",
			"Wave",
			"Event",
			"Quest",
			"GiftNext",
		},
		-- Lines with a switch in the menu; the rest always show.
		Switches = {
			QuestReady = "hudQuests",
			Quest = "hudQuests",
			GiftReady = "hudQuests",
			GiftNext = "hudQuests",
			Wave = "hudWave",
			Event = "hudEvent",
		} :: { [string]: string },
		WaveSeconds = 12, -- before a wave, the countdown shows
		WaveRange = 900, -- studs from its generator
		WaveText = "Bubbles in %d",
		WaveNowText = "Bubbles are out!",
		QuestReadyText = "Done! Collect %s",
		QuestText = "%s, %s of %s",
		GiftReadyText = "A free gift is ready",
		GiftNextText = "Next gift in %s",
	},
	-- Where tapping a quest in the goal pill leads (Config.Map places).
	QuestPlaces = {
		Pop = "Bubbles",
		Hatch = "Home",
		Feed = "Home",
		LevelUp = "Home",
		Level = "Home",
		Collect = "Home",
		Deliver = "Home",
		Defend = "Home",
		Spin = "Spin",
		SpeedPoints = "Hub",
	} :: { [string]: string },

	Hotbar = {
		Corner = UDim.new(0, 11),
		TrayCorner = UDim.new(0, 18),
		TrayPadding = 7,
		Slot = 46,
		PhoneSlot = 42,
		Gap = 8,
		Bottom = 14,
		PhoneBottom = 8,
		-- What a slot holds, by its colour.
		WeaponColor = Color3.fromRGB(36, 104, 196),
		ToolColor = Color3.fromRGB(196, 60, 138),
		FoodColor = Color3.fromRGB(204, 104, 34),
		LowColor = Color3.fromRGB(255, 120, 120),
		MaxSlots = 9,
		PhoneMaxSlots = 6,
		SelectedScale = 1.08,
		Order = 3,
		-- The Food button and its list (client UI/FoodDock).
		Food = {
			Text = "FOOD",
			Columns = 5,
			Cell = Vector2.new(78, 92), -- px
			Gap = 6,
			Lift = 54, -- px above the button, clear of the Hype bar
			CloseSeconds = 0.3, -- after the pointer leaves
			PictureSize = UDim2.fromScale(0.82, 0.6),
			NameSize = 12,
			CountSize = 15,
			EmptyColor = Color3.fromRGB(78, 72, 100), -- none held
			EmptyFade = 0.45,
			FieldOfView = 30,
			Look = Vector3.new(0.3, 0.45, 1), -- camera direction
			Turn = 25, -- degrees
			Ambient = Color3.fromRGB(190, 190, 190),
		},
	},

	Menu = {
		ButtonSize = 66,
		ButtonGap = 16, -- px, under the bars
		ButtonCorner = UDim.new(0, 14),
		ButtonText = "MENU",
		PhoneButtonGap = 14,
		PhoneButtonScale = 0.8,
		Key = Enum.KeyCode.B,
		GamepadKey = Enum.KeyCode.DPadLeft,
		Order = 18, -- under the windows (Config.UiTheme.Panel)
		Size = Vector2.new(980, 520), -- px at Reference height, shrunk to fit
		Reference = 780,
		PhoneReference = 560,
		SideMargin = 90, -- px left free beside it on narrow screens
		Corner = UDim.new(0, 20),
		HeaderHeight = 60,
		CloseSize = 42,
		CloseGap = 9, -- the same from the top and the side
		Padding = 16,
		Gap = 16,
		Columns = 7,
		Rows = 3,
		SwitchWidth = 262,
		StyleHeight = 46, -- the UI style button above the switches
		SwitchRow = 37,
		PhoneSwitchRow = 58, -- big enough to tap; the list scrolls
		SwitchGap = 8,
		SwitchSize = UDim2.fromOffset(48, 24),
		SwitchKnob = 18,
		TileCorner = UDim.new(0, 14),
		Dim = 0.5, -- transparency of the shade over the game
		Title = "MENU",
		SwitchTitle = "SHOW ON SCREEN",
		SwitchOn = Color3.fromRGB(63, 174, 98),
		SwitchOff = Color3.fromRGB(129, 109, 164),
		Items = {
			{ id = "Shop", name = "Shop", icon = "shop", color = "Red" },
			{ id = "Snacks", name = "Snacks", icon = "burger", color = "Orange" },
			{ id = "Inventory", name = "Bag", icon = "bag", color = "Gold" },
			{ id = "Creatures", name = "Creatures", icon = "paw", color = "Pink" },
			{ id = "Expeditions", name = "Trips", icon = "pin", color = "Indigo" },
			{ id = "Quests", name = "Quests", icon = "quest", color = "Green" },
			{ id = "Index", name = "Index", icon = "book", color = "Blue" },
			{ id = "Rebirth", name = "Rebirth", icon = "rebirth", color = "Teal" },
			{ id = "Gifts", name = "Gifts", icon = "gift", color = "Purple" },
			{ id = "Daily", name = "Daily", icon = "day", color = "Red" },
			{ id = "Spin", name = "Spin", icon = "spin", color = "Gold" },
			{ id = "Speed", name = "Speed", icon = "speed", color = "Blue" },
			{ id = "Defend", name = "Defend", icon = "shield", color = "Indigo" },
			{ id = "Arena", name = "Arena", icon = "bow", color = "Red" },
			{ id = "Ranks", name = "Ranks", icon = "trophy", color = "Orange" },
			{ id = "Friends", name = "Friends", icon = "friends", color = "Green" },
			{ id = "Emotes", name = "Emotes", icon = "emote", color = "Pink" },
			{ id = "Settings", name = "Settings", icon = "gear", color = "Teal" },
			{ id = "Offer", name = "Offer", icon = "star", color = "Purple" },
		} :: { MenuItem },
		Switches = {
			{ key = "hudQuests", name = "Quest list", icon = "quest" },
			{ key = "hudPlot", name = "My plot", icon = "paw" },
			{ key = "hudBoosts", name = "Active boosts", icon = "boost" },
			{ key = "hudWave", name = "Next bubbles", icon = "bub" },
			{ key = "hudEvent", name = "Event timer", icon = "clock" },
			{ key = "hudSpeed", name = "Speed", icon = "speed" },
			{ key = "hudTears", name = "Tear Tokens", icon = "tear" },
			{ key = "hudLuck", name = "Pop luck", icon = "star" },
			{ key = "hudMap", name = "Map", icon = "pin" },
		} :: { MenuSwitch },
	},

	-- Rows of the Creatures, Speed and Defend windows.
	Window = {
		RowHeight = 58,
		RowGap = 8,
		TextSize = 20,
		SmallTextSize = 16,
		ButtonWidth = 116,
	},
	-- Touch buttons.
	Touch = {
		Transparency = 0.05,
		IconSize = 0.68,
		Corner = UDim.new(0.5, 0),
		-- By icon; the rest are navy.
		Colors = {
			taco = {
				fill = Color3.fromRGB(214, 138, 44),
				border = Color3.fromRGB(255, 214, 120),
			},
		} :: { [string]: { fill: Color3, border: Color3 } },
	},
}
