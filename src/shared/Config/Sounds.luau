--!strict
-- Sound name to asset id map. Filled in step 8.1e.
-- "rbxassetid://0" is a placeholder: nothing plays until it is replaced.
local Sounds: { [string]: string } = {
	SunMoonKingIdle = "rbxassetid://0",
	SunMoonKingWalk = "rbxassetid://0",
	SunMoonKingRun = "rbxassetid://0",
	SunMoonKingEat = "rbxassetid://0",
	SunMoonKingHappy = "rbxassetid://0",
	SunMoonKingJump = "rbxassetid://0",
	GillChomp = "rbxassetid://0",
	GillGurgle = "rbxassetid://0",
	GillChirp = "rbxassetid://0",
	GillCheer = "rbxassetid://0",
	BubblePop = "rbxassetid://0",
	RarePop = "rbxassetid://0",
	Collect = "rbxassetid://0",
	-- 8.1e: played by SoundController and FoodController.
	Music = "rbxassetid://0", -- loops
	Throw = "rbxassetid://0",
	Splat = "rbxassetid://0",
	Chomp = "rbxassetid://0",
	LevelUp = "rbxassetid://0",
	CashDing = "rbxassetid://0",
	Lock = "rbxassetid://0",
	Mutation = "rbxassetid://0",
	BossRoar = "rbxassetid://0",
	UiClick = "rbxassetid://0",
	UiOpen = "rbxassetid://0",
	UiClose = "rbxassetid://0",
	StealSiren = "rbxassetid://0", -- loops while a creature is being stolen (4.6c)
	Choke = "rbxassetid://9119522706", -- Pro Sound Effects air hiss, stand-in
}

return Sounds
