--!strict
-- The loading screen (step 8.2d) and the like reward's code (6.6c). The code is
-- meant to be seen: it is also for the game description.

return {
	LikeCode = "LIKEFORTACOS",
	LikeText = "Like the game! Code: %s",
	Title = "FEED A BRAINROT", -- until the logo (8.3c) has an id
	LogoId = 0,
	Tips = {
		"Every creature has a favourite food. It gives double XP!",
		"Lock your base before you go bubble hunting.",
		"Friends in your server give you extra cash.",
		"Some foods in the right order make secret creatures...",
		"Rare creatures glow. Thieves like them too.",
	},
	MinSeconds = 2,
	MaxSeconds = 15, -- the game opens even if assets are still loading
	FadeSeconds = 0.5,
}
