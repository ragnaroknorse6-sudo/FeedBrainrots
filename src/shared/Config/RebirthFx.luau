--!strict
-- Rebirth base skins, remote limits and panel look (steps 2.13a, 2.13b). The
-- rebirth rows themselves are in Config.Rebirths.

return {
	Rate = 1, -- Rebirth intents per second per player
	Burst = 2,

	-- Base skins: parts whose name starts with a prefix take the material.
	BaseSkins = {
		Neon = { prefixes = { "Fence_", "Deco_" }, material = Enum.Material.Neon },
	} :: { [string]: { prefixes: { string }, material: Enum.Material } },

	Panel = {
		ButtonPosition = UDim2.new(0, 12, 0.4, 188), -- under the Speed button
		ButtonSize = UDim2.fromOffset(120, 52),
		ButtonText = "Rebirth",
		ButtonColor = "Yellow", -- Config.UiTheme.Colors keys
		HudOrder = 3,
		Title = "REBIRTH",
		LoseTitle = "YOU LOSE",
		GainTitle = "YOU GAIN",
		KeepText = "You keep: Gems, food, weapons, trails, skins, jetpacks, unopened capsules and eggs.",
		ConfirmText = "REBIRTH",
		SureText = "SURE? TAP AGAIN",
		SureSeconds = 4, -- the second tap must come within this
		MaxText = "You reached the last rebirth!",
		LoseColor = Color3.fromRGB(200, 50, 50),
		GainColor = Color3.fromRGB(40, 140, 50),
		LineHeight = 32,
		LineTextSize = 25,
	},
}
