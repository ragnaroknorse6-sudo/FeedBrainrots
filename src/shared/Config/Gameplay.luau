--!strict
-- Loose tuning numbers: spawn interval, steal hold, carry timer, walk speed, autosave interval, rate limits, boss hunger and so on. Filled as steps need them.
return {
	-- New player profile (design doc 3.1). The free Common creature is
	-- granted on first join once creatures exist (step 2.1b onwards).
	StartingCash = 100,
	StartingFoods = {
		BreadCrumb = 20,
	},
}
