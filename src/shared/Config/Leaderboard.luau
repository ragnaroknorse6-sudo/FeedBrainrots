--!strict
-- The hub leaderboards (steps 6.6e-f). The board model is built by
-- assets/world/leaderboard/studio_setup.luau. A model with a "Board" attribute
-- (one of the ids below) always shows that board; one without shows each in turn.

export type Board = {
	id: string,
	title: string,
	store: string, -- OrderedDataStore; bump the suffix to reset the board
	prefix: string,
	suffix: string,
	weekly: boolean?, -- a new store each week, from Monday 00:00 UTC
}

local Boards: { Board } = {
	{ id = "Cash", title = "Richest", store = "CashPerSecV1", prefix = "$", suffix = "/s" },
	{
		id = "WeeklySteals",
		title = "Steals this week",
		store = "WeeklyStealsV1",
		prefix = "",
		suffix = " steals",
		weekly = true,
	},
	{ id = "Rebirths", title = "Rebirths", store = "RebirthsV1", prefix = "", suffix = "" },
	{ id = "Pops", title = "Bubbles popped", store = "PopsV1", prefix = "", suffix = " pops" },
	{ id = "Speed", title = "Fastest", store = "SpeedTierV1", prefix = "Tier ", suffix = "" },
}

return {
	Boards = Boards,
	BoardTag = "Leaderboard", -- on the board model
	BoardAttribute = "Board",
	EntryTag = "LeaderboardEntry", -- on each row; its Rank attribute is the row's place
	RowSurface = "Surface", -- the row's part holding the SurfaceGui named "Gui"
	TitleLabel = "Player", -- the header label that names the board
	Rows = 5,

	CashAttribute = "CashPerSec", -- player attribute set by StateService
	MaxScore = 1e15, -- ordered stores hold whole numbers; clamp far below the limit

	PublishSeconds = 120, -- each online player's changed scores are written this often
	RefreshSeconds = 20, -- the next board is read and drawn this often
	RetryAttempts = 3,
	RetryDelay = 2,

	-- Weekly steals: paid when a player joins in the next week, by final place.
	WeeklyBoard = "WeeklySteals",
	WeeklyTop = 100,
	WeeklyRewards = { -- the first row whose `place` is not below theirs
		{ place = 1, gems = 500 },
		{ place = 10, gems = 200 },
		{ place = 100, gems = 50 },
	},
	WeeklyText = "You were #%d in steals last week: +%d Gems!",

	FallbackName = "Player",
	Thumbnail = Enum.ThumbnailType.HeadShot,
	ThumbnailSize = Enum.ThumbnailSize.Size100x100,
}
