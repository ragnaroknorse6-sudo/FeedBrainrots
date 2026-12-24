--!strict
-- Luck you can see and build up by popping bubbles. Server: LuckService.
-- Client: LuckController. Rules: shared/Math/Luck. PLACEHOLDER numbers.
--
-- Luck multiplies the odds of rarities from Config.Events.RareMinOrder up. Aura
-- bubbles are decided at launch, so only the party makes those likelier.

local Types = require(script.Parent.Parent.Types)

-- For everyone who helped to fill the meter.
local Helper: Types.Reward =
	{ kind = "Income", text = "3 min of income", minutes = 3, minCash = 150 }

return {
	-- Pops in a row, each within WindowSeconds of the last, make the popper
	-- luckier. A wave comes every 20 to 35 seconds, so a streak can live on.
	Streak = {
		WindowSeconds = 45,
		Tiers = {
			{ pops = 3, mult = 1.25 },
			{ pops = 10, mult = 1.5 },
			{ pops = 20, mult = 2 },
			{ pops = 35, mult = 2.5 },
			{ pops = 50, mult = 3 },
		},
	},

	-- Every LuckyEvery-th pop of a player, ever, is Config.Pop.PityRarity or better.
	LuckyEvery = 10,

	-- Everyone's pops fill one meter. A full one starts the Bubble Party: more
	-- bubbles (Config.Events.BubbleParty) and luck for the whole server. It waits
	-- for a running event to end.
	Fever = {
		PopsPerPlayer = 50,
		MinPops = 75,
		MaxPops = 600,
		Seconds = 90,
		Mult = 2,
		EventId = "BubbleParty",
		HelperMinPops = 10, -- fewer pops than this is not helping
		HelperReward = Helper,
		HelperText = "Thanks for helping! You got %s",
		-- On ReplicatedStorage.
		CountAttribute = "LuckMeter",
		GoalAttribute = "LuckMeterGoal",
		UntilAttribute = "LuckFeverUntil", -- server time
		-- Gems for those who popped most of the meter, best first (GemService scales them).
		TopGems = { 5, 3, 2 },
		TopMinPops = 10, -- fewer pops than this win nothing
		TopReason = "filling the party bar",
		TopText = "Top poppers: %s",
		TopEntryText = "%s (%d)",
		StartText = "BUBBLE PARTY! 2x luck and more bubbles for %d seconds!",
	},

	Hud = {
		Order = 3,
		Size = UDim2.fromOffset(212, 58),
		Offset = Vector2.new(92, 160), -- from the top left, right of the menu button
		PhoneOffset = Vector2.new(74, 108), -- right of the menu button
		PhoneScale = 0.78,
		Corner = UDim.new(0, 14),
		TitleSize = 17,
		SubSize = 15,
		BarHeight = 5,
		RefreshSeconds = 0.5,
		HideSeconds = 60, -- after the last pop, unless a Fever is on
		StreakText = "%d in a row: %sx luck",
		IdleText = "Pop for luck!",
		SubText = "Lucky pop in %d  -  Party %d/%d",
		NextLuckyText = "Next pop is LUCKY!  -  Party %d/%d",
		WaitText = "Bubble Party is next!",
		FeverText = "BUBBLE PARTY! 2x luck: %ds",
		FeverColor = Color3.fromRGB(150, 108, 30),
	},

	-- The words that jump out of a popped bubble, for the popper.
	Popup = {
		Size = UDim2.fromOffset(300, 56),
		Seconds = 1.1,
		Rise = 7, -- studs
		MaxDistance = 1000,
		StreakText = "x%d",
		TierText = "%sx LUCK!",
		LuckyText = "LUCKY POP!",
		StreakColor = Color3.fromRGB(255, 255, 255),
		TierColor = Color3.fromRGB(140, 235, 110),
		LuckyColor = Color3.fromRGB(255, 209, 84),
	},
	-- Config.Sounds names. The streak sound rises with every pop.
	Sounds = {
		Streak = "CashDing",
		Lucky = "RarePop",
		Fever = "LevelUp",
		PitchPerPop = 0.05,
		MaxPitch = 1.8,
	},
}
