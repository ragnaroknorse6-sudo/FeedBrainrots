--!strict
-- The 7-day login calendar (step 6.1): rewards, the monthly creature and the
-- panel look. The Streak Saver's price is in Config.Monetization.Consumables.

local Types = require(script.Parent.Parent.Types)

local Days: { Types.Reward } = {
	{ kind = "Income", text = "10 min of income", minutes = 10, minCash = 500 },
	{ kind = "Food", text = "10 Tacos", foodId = "Taco", count = 10 },
	{ kind = "Income", text = "30 min of income", minutes = 30, minCash = 2_500 },
	-- The design says 3 Lucky Foods; that food doesn't exist until 5.2.
	{ kind = "Food", text = "3 Hot Sauces", foodId = "HotSauce", count = 3 },
	{ kind = "Boost", text = "1 hour of 2x cash", minutes = 60, boost = "DoubleCash" },
	{ kind = "Creature", text = "Epic creature", rarity = "Epic" },
	-- `rarity` is used until this month's creature is set below.
	{ kind = "Creature", text = "Legendary creature", rarity = "Legendary", monthly = true },
}

-- Month number -> Config.Creatures id of that month's day-7 creature (6.1d).
-- A month with no entry gives a random creature of day 7's rarity.
local MonthlyCreature: { [number]: string } = {}

return {
	Days = Days,
	MonthlyCreature = MonthlyCreature,
	CheckSeconds = 30, -- how often the server looks for a new UTC day
	MinSaveStreak = 2, -- a Streak Saver is offered for streaks this long or more
	Rate = 1, -- ClaimLogin messages per second per player
	Burst = 3,

	Panel = {
		ButtonPosition = UDim2.new(0, 140, 0.4, 64), -- right of the Shop button
		ButtonSize = UDim2.fromOffset(120, 52),
		ButtonText = "Daily",
		ButtonReadyText = "Daily!",
		ButtonColor = "Blue", -- Config.UiTheme.Colors keys
		ReadyColor = "Green",
		HudOrder = 3,
		Title = "DAILY REWARDS",
		Size = UDim2.fromScale(0.64, 0.88), -- tall, so the cards stay readable on phones
		AutoOpenDelay = 2, -- seconds after your save arrives
		StreakHeight = 28,
		FooterHeight = 66,
		Columns = 4, -- the last day fills what is left of the last row
		Gap = 0.02, -- between cards, as a share of the card area
		CardColor = Color3.fromRGB(255, 225, 170),
		TodayColor = Color3.fromRGB(255, 240, 140),
		ClaimedColor = Color3.fromRGB(170, 225, 150),
		GlowColor = Color3.fromRGB(255, 170, 0),
		GlowThickness = 7,
		GlowSeconds = 0.7,
		TickText = "✔ CLAIMED",
		TickColor = Color3.fromRGB(40, 140, 50),
		TextSize = 24,
		ClaimText = "CLAIM",
		ClaimedText = "COME BACK TOMORROW",
	},
}
