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

	-- Studio debug commands (minimal 7.4a).
	DebugRate = 5, -- DebugCommand messages per second per player
	DebugBurst = 10,
	DebugMaxGiveCash = 1e15, -- largest single GiveCash
	DebugCashButtons = { 1_000, 1_000_000, 1_000_000_000 },

	-- Bases (step 2.5b). Used when Workspace has no "Plots" folder of parts
	-- with a PlotIndex attribute. Bases face the ring centre; Y is where the
	-- base model's pivot goes (BaseTemplate's floor is 0.5 studs above its pivot).
	PlotCount = 8,
	PlotRingRadius = 130,
	PlotRingCenter = Vector3.new(0, 0.5, 0),

	-- Creature visuals: material for a Config.Creatures colour with none set.
	DefaultCreatureMaterial = Enum.Material.SmoothPlastic,
}
