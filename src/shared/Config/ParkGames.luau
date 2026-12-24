--!strict
-- Small games on the waterpark island. Races: walk out of the start disc, touch
-- every spot in order, against the clock. Dives: jump from a height into a spot
-- on the water. Places are measured from Config.Waterpark.Origin, like the
-- island. Server: ParkGameService. Client: ParkGameController. The rules are in
-- shared/Math/ParkGames. PLACEHOLDER times and prizes.

local Types = require(script.Parent.Parent.Types)

local GOLD = Color3.fromRGB(255, 201, 60)
local SILVER = Color3.fromRGB(196, 212, 230)
local BRONZE = Color3.fromRGB(222, 146, 92)

local function income(minutes: number, least: number): Types.Reward
	return {
		kind = "Income",
		text = `{minutes} min of income`,
		minutes = minutes,
		minCash = least,
	}
end

local Medals: { Types.ParkMedal } = {
	{ name = "GOLD", color = GOLD, reward = income(3, 200) },
	{ name = "SILVER", color = SILVER, reward = income(2, 120) },
	{ name = "BRONZE", color = BRONZE, reward = income(1, 60) },
}

-- A race's `limits` are seconds and a dive's are studs from the middle: the most
-- for gold, silver and bronze. A finished race always gets bronze.
local Games: { Types.ParkGame } = {
	{
		id = "SplashRun",
		name = "Splash Run",
		kind = "Race",
		start = { spots = { Vector3.new(138, 4, 11) }, radius = 5 },
		spots = {
			{ spots = { Vector3.new(122, 1.5, 17) }, radius = 6, dry = true },
			{ spots = { Vector3.new(109, 1.5, 7) }, radius = 6, dry = true },
			{ spots = { Vector3.new(94, 2.5, -3) }, radius = 9, dry = true },
			{ spots = { Vector3.new(66, 2.5, 5) }, radius = 9, dry = true },
			{ spots = { Vector3.new(51, 1.5, 17) }, radius = 6, dry = true },
			{ spots = { Vector3.new(45, 1, 28) }, radius = 7, dry = true },
			{ spots = { Vector3.new(62, 16, 57) }, radius = 9, dry = true },
		},
		limits = { 18, 28, 60 },
		help = "Logs, trampolines, then the top of the net!",
	},
	{
		id = "SlideSprint",
		name = "Slide Sprint",
		kind = "Race",
		start = { spots = { Vector3.new(134, 4, 33) }, radius = 5 },
		spots = {
			{ spots = { Vector3.new(137, 36, 70) }, radius = 10, dry = true },
			-- the end of either slide
			{ spots = { Vector3.new(102, 0, 50), Vector3.new(87, 0, 78) }, radius = 8 },
		},
		limits = { 20, 30, 60 },
		help = "Up the tower, then down a slide!",
	},
	{
		id = "HighDive",
		name = "High Dive",
		kind = "Dive",
		start = { spots = { Vector3.new(-5, 36, 115) }, radius = 13 },
		spots = {
			{ spots = { Vector3.new(-4, 0, 88) }, radius = 9 },
		},
		wander = Vector2.new(7, 6), -- the spot moves this far, new for every dive
		limits = { 2.5, 5, 9 },
		help = "Jump from the top board into the ring!",
	},
}

return {
	Games = Games,
	Medals = Medals,
	CheckSeconds = 0.05,
	Near = 420, -- studs from the island's middle: further away nothing runs
	Below = 3, -- the root may be this far under a spot
	Above = 13, -- and this far over it
	DryHeight = 2, -- studs over the water: the root of someone standing, not swimming
	RunSeconds = 90, -- a race is given up after this
	DiveSeconds = 12, -- from leaving the board to the water
	PrizeSeconds = 10 * 60, -- between two prizes of one game; playing on is free
	BestAttribute = "ParkBest_", -- .. id, on ReplicatedStorage: "name|value"

	Texts = {
		Won = "%s! %s. You got %s",
		WonNoPrize = "%s! %s. Next prize in %d min",
		Missed = "Splash! %s from the ring. Try again!",
		Fly = "No jetpacks in the games!",
		GaveUp = "Time is up. Try %s again!",
		Seconds = "%.2f s",
		Studs = "%.1f studs",
	},

	-- Client
	Hud = {
		RaceText = "%s  %.1f s  -  %d of %d",
		DiveText = "Dive into the ring!",
		Icon = "clock",
	},
	World = {
		DiscHeight = 0.35,
		StartColor = Color3.fromRGB(70, 214, 130),
		NextColor = Color3.fromRGB(255, 201, 60),
		EndColor = Color3.fromRGB(255, 96, 140),
		DiscTransparency = 0.35,
		ColumnHeight = 16,
		ColumnTransparency = 0.78,
		SignSize = Vector2.new(210, 74), -- pixels
		SignRise = 9, -- studs over the start
		SignDistance = 170,
		SignScale = 0.78,
		NoBestText = "No record yet",
		BestText = "Best here: %s  %s",
	},
}
