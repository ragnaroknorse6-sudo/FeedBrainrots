--!strict
-- How loud each 2D sound of Config.Sounds plays (0 to 1); Default for the rest.
-- PLACEHOLDER levels, not yet balanced by ear.

local Volumes: { [string]: number } = {
	Default = 0.5,
	Music = 0.15,
	UiClick = 0.35,
	UiOpen = 0.3,
	UiClose = 0.3,
	BubblePop = 0.5,
	RarePop = 0.45,
	Collect = 0.4,
	CashDing = 0.35,
	LevelUp = 0.45,
	Mutation = 0.5,
	BossRoar = 0.6,
	StealSiren = 0.35,
}

return Volumes
