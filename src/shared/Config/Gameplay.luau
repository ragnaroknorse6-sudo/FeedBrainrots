--!strict
-- Loose tuning numbers: spawn interval, steal hold, carry timer, walk speed, autosave interval, rate limits, boss hunger and so on. Filled as steps need them.
return {
	-- New player profile (design doc 3.1). The free Common creature is
	-- granted on first join once creatures exist (step 2.1b onwards).
	StartingCash = 100,
	StartingFoods = {
		BreadCrumb = 20,
	},

	-- Saving (step 7.1a). Changing DataStoreName starts every player fresh.
	DataStoreName = "PlayerData",
	DataKeyPrefix = "Player_",
	AutosaveSeconds = 180,
	-- true: Studio playtests load and save a throwaway copy, never live data.
	DataMockInStudio = false,
	-- Studio only: print each profile once it loads.
	DataDebugPrintInStudio = true,
}
