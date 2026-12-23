--!strict
-- Sound name to asset id map. Filled in step 8.1e.
-- "rbxassetid://0" is a placeholder: nothing plays until it is replaced.
-- All are free Creator Store audio: Pro Sound Effects, and the music "Happy
-- Ukulele Kids" from DistrokidOfficial. Loudness: Config.SoundVolumes.
local Sounds: { [string]: string } = {
	SunMoonKingIdle = "rbxassetid://0",
	SunMoonKingWalk = "rbxassetid://9119322563",
	SunMoonKingRun = "rbxassetid://9119322563",
	SunMoonKingEat = "rbxassetid://9113138343",
	SunMoonKingHappy = "rbxassetid://9114898446",
	SunMoonKingJump = "rbxassetid://9113854528",
	GillChomp = "rbxassetid://9119056795",
	GillGurgle = "rbxassetid://9119641236",
	GillChirp = "rbxassetid://9125994778",
	GillCheer = "rbxassetid://9114015479",
	BubblePop = "rbxassetid://9113263649",
	RarePop = "rbxassetid://9119447936",
	Collect = "rbxassetid://9113849492",
	-- 8.1e: played by SoundController and FoodController.
	Music = "rbxassetid://76820811749076", -- loops
	Throw = "rbxassetid://9120704978",
	Splat = "rbxassetid://9113663566",
	Chomp = "rbxassetid://9125467298",
	LevelUp = "rbxassetid://9126073318",
	CashDing = "rbxassetid://9113728625",
	Lock = "rbxassetid://9116324156",
	Mutation = "rbxassetid://9116395085",
	BossRoar = "rbxassetid://9113985604",
	UiClick = "rbxassetid://9119717529",
	UiOpen = "rbxassetid://9119669618",
	UiClose = "rbxassetid://9119669065",
	StealSiren = "rbxassetid://9118781307", -- loops while a creature is being stolen (4.6c)
	Choke = "rbxassetid://9119522706", -- Pro Sound Effects air hiss, stand-in
}

return Sounds
