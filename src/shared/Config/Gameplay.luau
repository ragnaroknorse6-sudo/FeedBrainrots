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
	-- Warn if a profile is still loading after this long (another session
	-- holds the lock; ProfileStore steals it after about 40 s).
	DataLoadWarnSeconds = 10,
	-- Studio only: take over a lock left by the last playtest after about 10 s
	-- (5 s, then Repeat). Live servers keep ProfileStore's longer wait, which
	-- gives the old server time to save.
	StudioLockRepeatSeconds = 5,
	StudioLockStealSeconds = 5,

	-- Studio debug commands (minimal 7.4a).
	DebugRate = 5, -- DebugCommand messages per second per player
	DebugBurst = 10,
	DebugMaxGiveCash = 1e15, -- largest single GiveCash
	DebugCashButtons = { 1_000, 1_000_000, 1_000_000_000 },

	-- Currency totals are sent to Roblox analytics this often (8.4b).
	AnalyticsFlushSeconds = 60,

	-- Creature visuals: material for a Config.Creatures colour with none set.
	DefaultCreatureMaterial = Enum.Material.SmoothPlastic,
}
