--!strict
-- The larger HUD pieces round the edges of the screen: profile, health, buffs,
-- money and the target card. Sizes are pixels at the reference height (Config.Hud.Scale).

local WHITE = Color3.new(1, 1, 1)

return {
	Order = 3,

	-- Health and progress, top left.
	Profile = {
		Offset = Vector2.new(18, 58), -- from the top left, under Roblox's buttons
		PhoneOffset = Vector2.new(14, 50),
		PhoneScale = 0.7,
		Size = Vector2.new(150, 72),
		Health = { X = 16, Y = 0, Width = 134, Height = 27 },
		Xp = { X = 16, Y = 44, Width = 134, Height = 27 },
		Icon = 32,
		Badge = 35, -- the heart's disc
		Heart = 28,
		Star = 45,
		StarText = 16,
		Corner = UDim.new(0, 11),
		Thickness = 2,
		Gloss = { Transparency = 0.72, Height = 0.32, Inset = 5, Top = 4 },
		TextSize = 15,
		Speed = { X = 166, Y = 0, Width = 92, Height = 27 }, -- a switch in the menu
		XpColor = Color3.fromRGB(154, 60, 246),
		XpTrack = Color3.fromRGB(74, 40, 122),
		HealthTrack = Color3.fromRGB(110, 22, 46),
		BadgeColor = Color3.fromRGB(146, 20, 52),
		LowShare = 0.26, -- the heart beats fast under this
		BeatScale = 1.18,
		BeatSeconds = 0.32,
		HitSeconds = 0.3, -- the white flash of a hit
		-- The first whose share of health is reached.
		HealthStates = {
			{ from = 0.51, color = Color3.fromRGB(236, 52, 78) },
			{ from = 0.26, color = Color3.fromRGB(244, 128, 38) },
			{ from = 0, color = Color3.fromRGB(214, 26, 40) },
		},
		-- No player level exists: the level is rebirths + 1 and the bar is the
		-- jobs done towards the next rebirth.
		XpText = "XP %d / %d",
		XpFullText = "XP MAX",
		HealthText = "%d / %d",
		SpeedText = "%d SPD",
	},

	-- The quest list under the menu button and My plot under the map; both are
	-- switches in the menu.
	Quests = {
		Offset = Vector2.new(16, 250),
		PhoneOffset = Vector2.new(14, 186),
		PhoneScale = 0.6,
		Width = 250,
		Header = 32,
		Row = 44,
		DoneRow = 28,
		Footer = 28,
		Title = "QUESTS",
		ReadyText = "Collect: %s",
		CountText = "%s (%s/%s)",
		ResetText = "New quests in %s",
		BarColor = Color3.fromRGB(92, 205, 235),
		RefreshSeconds = 10,
	},
	Plot = {
		Offset = Vector2.new(14, 262),
		PhoneOffset = Vector2.new(10, 124),
		PhoneScale = 0.6,
		Header = 32,
		Cards = 4,
		Card = Vector2.new(68, 116),
		Picture = 58,
		Gap = 6,
		RefreshSeconds = 1,
		Title = "MY PLOT (%d/%d)",
		EmptyText = "No creatures yet. Pop a bubble!",
		LevelText = "Lv. %d",
		HungryText = "Hungry",
		FullText = "Full %s",
		HungryColor = Color3.fromRGB(255, 141, 120),
		FullColor = Color3.fromRGB(112, 222, 150),
		BackBlend = 0.55, -- of the rarity's colour towards navy
	},

	Buffs = {
		Height = 44,
		Width = 150,
		Gap = 10,
		Icon = 46,
		RefreshSeconds = 0.5,
		Fill = Color3.fromRGB(84, 52, 139),
		Border = Color3.fromRGB(42, 21, 77),
		Room = 52, -- how far the banner moves down for them
		SpeedText = "SPEED UP",
		CashText = "2x CASH",
		LuckText = "2x LUCK",
		CircleColors = {
			speed = Color3.fromRGB(58, 124, 164),
			cash = Color3.fromRGB(52, 128, 84),
			star = Color3.fromRGB(150, 112, 44),
		} :: { [string]: Color3 },
	},

	Money = {
		Right = 212, -- beside the minimap
		PhoneRight = 120,
		PhoneScale = 0.64,
		Top = 20,
		PhoneTop = 12,
		Step = 44,
		Height = 29,
		Width = 112,
		Icon = 35,
		TextSize = 17,
		Plus = 21,
		Gems = {
			fill = Color3.fromRGB(106, 69, 160),
			border = Color3.fromRGB(178, 148, 226),
			ink = WHITE,
		},
		Tears = {
			fill = Color3.fromRGB(37, 111, 141),
			border = Color3.fromRGB(128, 196, 222),
			ink = WHITE,
		},
	},

	Target = {
		Top = 104,
		Size = Vector2.new(230, 54),
		Range = 45, -- studs from you
		Angle = 14, -- degrees from the middle of the view
		RefreshSeconds = 0.2,
		Text = "%s  Lv. %d",
		HungryText = "Hungry! Throw it food",
		HungryColor = Color3.fromRGB(255, 141, 120),
		FullColor = Color3.fromRGB(112, 222, 150),
		BackBlend = 0.6, -- of the rarity's colour towards navy
		FullText = "Full for %s",
	},

	Ranks = {
		Title = "Ranks",
		Size = UDim2.fromScale(0.42, 0.72),
		RefreshSeconds = 1,
		RowText = "%d.  %s",
		InfoText = "Lv. %d    $%s",
		MeColor = Color3.fromRGB(146, 108, 40),
		RowColor = Color3.fromRGB(87, 50, 151),
	},
}
