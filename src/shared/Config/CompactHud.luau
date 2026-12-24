--!strict
-- Phone layout for the on-screen buttons and labels. Used when the screen is
-- at most MaxHeight pixels high; bigger screens keep each system's own layout.
-- The HUD itself (Config.Hud) scales by UI/HudScale; these are the touch
-- buttons, in an arc around the jump button.
-- `child` is the name of the object directly inside that ScreenGui.

export type Entry = {
	gui: string,
	child: string,
	position: UDim2,
	size: UDim2?,
	scale: number?,
}

local SMALL = UDim2.fromOffset(46, 46) -- the smallest that is easy to tap

local entries: { Entry } = {
	{ gui = "Sprint", child = "TextButton", position = UDim2.new(1, -138, 1, -46), size = SMALL },
	{ gui = "FoodHud", child = "Throw", position = UDim2.new(1, -150, 1, -122) },
	{ gui = "Eat", child = "TextButton", position = UDim2.new(1, -214, 1, -88), size = SMALL },
	{ gui = "Jetpack", child = "TextButton", position = UDim2.new(1, -62, 1, -138) },
}

return {
	MaxHeight = 500, -- px; phones held sideways are 360 to 440
	Entries = entries,
}
