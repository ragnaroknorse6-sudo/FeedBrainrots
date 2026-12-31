--!strict
-- Shared look for every UI component (client/UI/Components): colours, fonts,
-- corner radius, outlines and default sizes. Violet panels with a dark indigo
-- outline and a light inner edge, bright buttons, white outlined text (Config.Hud for the HUD).

return {
	Colors = {
		Green = Color3.fromRGB(74, 196, 84),
		Orange = Color3.fromRGB(246, 134, 46),
		Yellow = Color3.fromRGB(250, 184, 40),
		Red = Color3.fromRGB(232, 54, 78),
		Blue = Color3.fromRGB(58, 160, 240),
		Grey = Color3.fromRGB(162, 143, 195),
		Panel = Color3.fromRGB(50, 46, 112),
		PanelHeader = Color3.fromRGB(92, 92, 226),
		Backdrop = Color3.fromRGB(0, 0, 0),
		Text = Color3.fromRGB(245, 250, 255),
		ButtonText = Color3.fromRGB(255, 255, 255), -- on the bright buttons
		TextDark = Color3.fromRGB(245, 250, 255),
		Outline = Color3.fromRGB(42, 21, 77),
		Field = Color3.fromRGB(42, 22, 78), -- behind typed text
		TabActive = Color3.fromRGB(247, 196, 76),
		TabInactive = Color3.fromRGB(157, 126, 209),
	},
	-- One bright colour per section, so everything is easy to tell apart.
	Accents = {
		Red = Color3.fromRGB(228, 60, 84),
		Orange = Color3.fromRGB(238, 120, 40),
		Gold = Color3.fromRGB(222, 152, 20),
		Green = Color3.fromRGB(46, 164, 80),
		Teal = Color3.fromRGB(18, 156, 160),
		Blue = Color3.fromRGB(40, 126, 226),
		Indigo = Color3.fromRGB(92, 92, 226),
		Purple = Color3.fromRGB(150, 72, 226),
		Pink = Color3.fromRGB(224, 74, 156),
	} :: { [string]: Color3 },
	AccentOrder = { "Blue", "Orange", "Green", "Pink", "Teal", "Purple", "Red", "Gold" },
	DefaultAccent = "Indigo",
	AccentCardFade = 0.22, -- of a big card's colour into the window
	-- The title bar of each window, as in the menu.
	Windows = {
		Inventory = "Gold",
		Creatures = "Pink",
		Eggs = "Purple",
		CreatureCard = "Pink",
		Quests = "Green",
		Index = "Blue",
		Rebirth = "Teal",
		Gifts = "Purple",
		Login = "Red",
		Spin = "Gold",
		Speed = "Blue",
		Defend = "Indigo",
		Ranks = "Orange",
		Arena = "Red",
		Social = "Green",
		FriendGift = "Purple",
		Settings = "Teal",
		WelcomeBack = "Teal",
	} :: { [string]: string },
	-- Borders, shading and texture (UI/Skin).
	Skin = {
		Texture = 125706245667912, -- white dots, tinted
		TextureTile = 64, -- px
		TextureTransparency = 0.95,
		Border = Color3.fromRGB(42, 21, 77),
		-- Every border is a bevel: lit from above, dark below.
		Lift = 0.16, -- a border's colour goes this far to white, for its lit top
		BevelDark = Color3.fromRGB(120, 112, 140), -- multiplies its bottom
		InnerThickness = 1.5, -- the line inside: a glint on top, a shadow below
		InnerGlint = 0.4, -- transparencies
		InnerMiddle = 1,
		InnerShadow = 0.6,
		Thickness = 2,
		WindowThickness = 3,
		ButtonThickness = 2,
		Depth = 4, -- px of the solid side under a piece
		WindowDepth = 8,
		DepthShade = 0.35, -- how much darker than its border that side is
		Shade = Color3.fromRGB(204, 214, 222), -- multiplies the bottom of a piece
		EdgeColor = Color3.fromRGB(32, 17, 60),
		EdgeShare = 0.72, -- how far a button's border goes towards it
	},
	Fonts = {
		Title = Enum.Font.FredokaOne,
		Body = Enum.Font.FredokaOne,
		Button = Enum.Font.FredokaOne,
	},
	TextSizes = { Title = 32, Button = 23, Body = 20 }, -- the most a text grows to
	Corner = UDim.new(0, 26),
	SmallCorner = UDim.new(0, 18),
	Outline = { Thickness = 2, TextThickness = 2 },
	Padding = UDim.new(0, 10),
	Sizes = {
		Button = UDim2.fromOffset(180, 56),
		Dot = UDim2.fromOffset(16, 16),
		Tab = UDim2.fromOffset(130, 44),
		Panel = UDim2.fromScale(0.55, 0.65),
		PanelMin = Vector2.new(360, 280),
		PanelMax = Vector2.new(900, 640),
		Popup = UDim2.fromOffset(380, 220),
		Header = 60, -- px
		-- Windows on phones (Config.CompactHud): wider and nearly full height, so
		-- what is inside stays big enough to tap. Shares of the screen.
		PhoneHeight = 0.94,
		PhoneWidthFactor = 1.2, -- of the window's own width
		PhoneMinWidth = 0.54,
		PhoneHeader = 48, -- px
		RowButtonMax = 60, -- height of a row's button on a big screen
		CloseButton = 44, -- px
		PhoneCloseButton = 38,
	},
	Backdrop = { Transparency = 0.45, FadeTime = 0.2 },
	Popup = { DisplayOrder = 50 },
	Panel = { DisplayOrder = 20 },
	-- Sound names in Config.Sounds.
	Sounds = { Click = "UiClick", Open = "UiOpen", Close = "UiClose" },
}
