--!strict
-- Trophies: the second way to pay for a rebirth, earned only by playing. A
-- rebirth takes its cash or its trophies (Config.Rebirths), never both; its
-- jobs are needed either way. Creatures never make trophies, and Robux does not
-- buy them. PLACEHOLDER numbers: no real player has been timed yet.

return {
	Attribute = "Trophies", -- on the player, replicated

	-- What each thing pays (TrophyService.award).
	Pay = {
		Deliver = 1, -- per capsule brought home
		Hatch = 1,
		QuestDaily = 5,
		QuestWeekly = 15,
		Order = 5,
		DuelWin = 10, -- real matches only, not practice; waiting for matchmaking
	} :: { [string]: number },
	ToastFrom = 5, -- a pay this big or more shows a message
	ToastText = "+%d trophies!",

	-- The price of each rebirth: FirstCost, then CostGrowth times more each.
	FirstCost = 120,
	CostGrowth = 1.4,
	CostRound = 10,

	DebugMaxGive = 10_000,
}
