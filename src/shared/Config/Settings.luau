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
	Rate = 4, -- SetSetting messages per second per player
	Burst = 8,
	-- CollectionService tag: tagged sounds follow Music, all others Sound effects.
	MusicTag = "Music",

	Panel = {
		ButtonText = "Settings",
		ButtonPosition = UDim2.new(0, 268, 0.4, 64), -- under the Index button
		ButtonSize = UDim2.fromOffset(120, 52),
		ButtonColor = "Blue", -- Config.UiTheme.Colors keys
		HudOrder = 3,
		Title = "SETTINGS",
		Size = UDim2.fromScale(0.42, 0.7),
		TextSize = 26,
		RowHeight = 0.13, -- shares of the content height
		RowGap = 0.025,
		OnText = "ON",
		OffText = "OFF",
		OnColor = "Green",
		OffColor = "Grey",
		CodeTitle = "Got a code?",
		CodeHint = "Type it here",
		CodeButton = "REDEEM",
		CodeButtonColor = "Yellow",
		CodeBoxColor = Color3.fromRGB(255, 255, 255),
		GoodColor = Color3.fromRGB(40, 140, 40),
		BadColor = Color3.fromRGB(200, 40, 40),
	},
}
