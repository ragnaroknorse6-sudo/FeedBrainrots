--!strict
-- Luck you can see and build up by popping bubbles. Server: LuckService.
-- Client: LuckController. Rules: shared/Math/Luck. PLACEHOLDER numbers.
--
-- Luck multiplies the odds of rarities from Config.Events.RareMinOrder up. Aura
-- bubbles are decided at launch, so only the Fever makes those likelier.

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

	-- Everyone's pops fill one meter; a full one makes the whole server lucky.
	Fever = {
		PopsPerPlayer = 50,
		MinPops = 75,
		MaxPops = 600,
		Seconds = 90,
		Mult = 2,
		-- On ReplicatedStorage.
		CountAttribute = "LuckMeter",
		GoalAttribute = "LuckMeterGoal",
		UntilAttribute = "LuckFeverUntil", -- server time
		StartText = "LUCK FEVER! 2x luck for everyone for %d seconds!",
	},

	Hud = {
		Order = 3,
		Size = UDim2.fromOffset(212, 58),
		Offset = Vector2.new(92, 135), -- from the top left, right of the menu button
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
		SubText = "Lucky pop in %d  -  Server %d/%d",
		NextLuckyText = "Next pop is LUCKY!  -  Server %d/%d",
		FeverText = "LUCK FEVER 2x: %ds",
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
