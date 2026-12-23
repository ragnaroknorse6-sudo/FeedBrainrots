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
		KeepText = "You keep: Gems, food, weapons, bow pierce, trails, skins, jetpacks, unopened capsules and eggs.",
		ConfirmText = "REBIRTH",
		SureText = "SURE? TAP AGAIN",
		SureSeconds = 4, -- the second tap must come within this
		MaxText = "You reached the last rebirth!",
		LoseColor = Color3.fromRGB(200, 50, 50),
		GainColor = Color3.fromRGB(40, 140, 50),
		Size = UDim2.fromScale(0.64, 0.88),
		ConfirmSize = Vector2.new(260, 54), -- pixels, at most
		-- Shares of the window below its title, so it also fits phones.
		Rows = {
			HeaderHeight = 0.13,
			HeadingY = 0.14,
			HeadingHeight = 0.11,
			ListY = 0.26,
			ListHeight = 0.32,
			KeepY = 0.6,
			KeepHeight = 0.17,
			ConfirmHeight = 0.2,
			ColumnWidth = 0.48,
		},
		LineTextSize = 25,
	},
}
