--!strict
-- The hub leaderboard (step 6.6e, first board: cash per second). The board
-- model is built by assets/world/leaderboard/studio_setup.luau.

return {
	BoardTag = "Leaderboard", -- on the board model
	EntryTag = "LeaderboardEntry", -- on each row; its Rank attribute is the row's place
	RowSurface = "Surface", -- the row's part holding the SurfaceGui named "Gui"
	Rows = 5,

	StoreName = "CashPerSecV1", -- OrderedDataStore; bump the suffix to reset the board
	StatAttribute = "CashPerSec", -- player attribute set by StateService
	MaxScore = 1e15, -- ordered stores hold whole numbers; clamp far below the limit

	PublishSeconds = 60, -- each online player's score is written this often
	RefreshSeconds = 20, -- the board is redrawn this often
	RetryAttempts = 3,
	RetryDelay = 2,

	ScorePrefix = "$",
	ScoreSuffix = "/s",
	FallbackName = "Player",
	Thumbnail = Enum.ThumbnailType.HeadShot,
	ThumbnailSize = Enum.ThumbnailSize.Size100x100,
}
