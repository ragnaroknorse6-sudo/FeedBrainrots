--!strict
-- The hype bar and God Mode. Doing things fills the bar; a full bar starts God
-- Mode: for a few seconds creatures earn more and collecting pays a bonus.
-- Lasts for the visit only, nothing is saved. Math: shared/Math/Hype. Server:
-- HypeService. Client: HypeController. PLACEHOLDER numbers.

return {
	Max = 100,
	-- Hype by quest event (Types.QuestType). `every`: seconds before the same
	-- thing counts again, so nothing can be repeated on the spot to fill the bar.
	Gains = {
		Pop = { points = 8, every = 0 },
		Deliver = { points = 12, every = 10 },
		Hatch = { points = 15, every = 3 },
		Feed = { points = 6, every = 2 },
		-- Longer than HoldSeconds: Auto-Collect alone never fills the bar.
		Collect = { points = 6, every = 60 },
		Steal = { points = 25, every = 10 },
		Defend = { points = 20, every = 10 },
		BossHit = { points = 2, every = 1 },
	} :: { [string]: { points: number, every: number } },
	HoldSeconds = 45, -- without a gain, before the bar drains
	DrainPerSecond = 1.5,

	God = {
		Seconds = 12,
		IncomeMult = 2, -- on what creatures earn while it runs
		-- Collecting pays up to this times as much, but one God Mode never adds more
		-- than BonusSeconds of income: saving up a big pile first gains nothing.
		CollectMult = 2,
		BonusSeconds = 30,
		MinBonus = 50, -- for players who earn little
	},

	-- On the player.
	HypeAttribute = "Hype", -- 0 to Max
	UntilAttribute = "GodModeUntil", -- server time
	TickSeconds = 0.5,
	BonusText = "GOD MODE bonus! +$%s",

	Hud = {
		Order = 3,
		Size = UDim2.fromOffset(236, 20),
		Above = 8, -- px over the item bar
		TextSize = 14,
		TextInset = 10,
		Border = Color3.fromRGB(255, 110, 210),
		GodBorder = Color3.fromRGB(255, 226, 120),
		Fill = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(139, 43, 255)),
			ColorSequenceKeypoint.new(0.55, Color3.fromRGB(255, 47, 176)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 176, 40)),
		}),
		-- God Mode: the bar and the cash number.
		Rainbow = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 214, 64)),
			ColorSequenceKeypoint.new(0.3, Color3.fromRGB(255, 120, 200)),
			ColorSequenceKeypoint.new(0.6, Color3.fromRGB(120, 220, 255)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(150, 255, 120)),
		}),
		Text = "HYPE",
		PercentText = "%d%%",
		GodText = "GOD MODE",
		LeftText = "x%d cash  %ds",
		FillSeconds = 0.3,
		RefreshSeconds = 0.2,
	},

	-- The gold edge of the screen. It fades in once and out once: it never
	-- pulses or flashes (photosensitive players).
	Glow = {
		Order = 1,
		Color = Color3.fromRGB(255, 196, 40),
		Depth = 0.14, -- share of the screen height
		Transparency = 0.3, -- at the very edge
		FadeSeconds = 1.2,
	},
	Splash = {
		Order = 17, -- under the windows (Config.UiTheme.Panel)
		Size = UDim2.fromOffset(620, 170),
		Y = 0.32, -- share of the screen height
		Title = "GOD MODE!",
		TitleSize = 92,
		Sub = "x%d cash for %d seconds",
		SubSize = 34,
		TitleColor = Color3.fromRGB(255, 214, 64),
		EdgeColor = Color3.fromRGB(59, 20, 0),
		EdgeThickness = 5,
		From = 1.7, -- starts this much too big and lands
		SlamSeconds = 0.3,
		HoldSeconds = 1.4,
		FadeSeconds = 0.4,
	},
	-- Config.Sounds names.
	Sounds = { Start = "LevelUp" },
}
