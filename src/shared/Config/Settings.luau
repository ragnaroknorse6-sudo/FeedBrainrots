--!strict
-- The Settings panel (step 4.7). `key` is a PlayerData.settings field; the
-- defaults for new players are in PlayerSchema.

return {
	Rows = {
		{ key = "music", text = "Music" },
		{ key = "sfx", text = "Sound effects" },
		{ key = "lowGraphics", text = "Low graphics" },
		{ key = "hideAnnouncements", text = "Hide others' announcements" },
	},
	-- What the main menu shows and hides (Config.Hud.Menu.Switches).
	Hud = {
		"hudQuests",
		"hudPlot",
		"hudBoosts",
		"hudWave",
		"hudEvent",
		"hudSpeed",
		"hudTears",
		"hudLuck",
		"hudMap",
	},
	Rate = 4, -- SetSetting messages per second per player
	Burst = 8,
	-- CollectionService tag: tagged sounds follow Music, all others Sound effects.
	MusicTag = "Music",

	Panel = {
		Title = "Settings",
		Size = UDim2.fromScale(0.42, 0.7),
		TextSize = 26,
		RowHeight = 0.145, -- shares of the content height
		RowGap = 0.01,
		OnText = "On",
		OffText = "Off",
		OnColor = "Green",
		OffColor = "Grey",
		CodeTitle = "Got a code?",
		CodeHint = "Type it here",
		CodeButton = "Redeem",
		CodeButtonColor = "Yellow",
		CodeBoxColor = Color3.fromRGB(42, 22, 78),
		GoodColor = Color3.fromRGB(112, 222, 150),
		BadColor = Color3.fromRGB(255, 141, 120),
	},
}
