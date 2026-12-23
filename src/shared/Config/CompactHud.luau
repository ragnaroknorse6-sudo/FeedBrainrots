--!strict
-- Phone layout for the on-screen buttons and labels. Used when the screen is
-- at most MaxHeight pixels high; bigger screens keep each system's own layout.
-- Menu buttons: a 3-column block, top left, clear of the walking thumb.
-- `child` is the name of the object directly inside that ScreenGui.

export type Entry = {
	gui: string,
	child: string,
	position: UDim2,
	size: UDim2?,
	scale: number?,
}

local LEFT, TOP, GAP = 6, 4, 4
local BUTTON = Vector2.new(60, 40)

-- Menu buttons are anchored at their left edge's middle.
local function menu(gui: string, child: string, column: number, row: number): Entry
	return {
		gui = gui,
		child = child,
		position = UDim2.fromOffset(
			LEFT + column * (BUTTON.X + GAP),
			TOP + row * (BUTTON.Y + GAP) + BUTTON.Y / 2
		),
		size = UDim2.fromOffset(BUTTON.X, BUTTON.Y),
	}
end

local entries: { Entry } = {
	menu("InventoryHud", "Button", 0, 0),
	menu("Creatures", "TextButton", 0, 1),
	menu("Shop", "TextButton", 0, 2),
	menu("SpeedPoints", "OpenButton", 0, 3),
	menu("GiftHud", "Button", 1, 0),
	menu("LoginHud", "Button", 1, 1),
	menu("SpinHud", "Button", 1, 2),
	menu("QuestHud", "Button", 1, 3),
	menu("IndexHud", "Button", 2, 0),
	menu("SettingsHud", "Button", 2, 1),
	menu("SocialHud", "Button", 2, 2),
	menu("RebirthHud", "Button", 2, 3),

	{ gui = "SpeedPoints", child = "Panel", position = UDim2.fromOffset(204, 4) },
	-- Top right, above the jetpack and jump buttons.
	{ gui = "Defences", child = "Frame", position = UDim2.new(1, -128, 0, 30), scale = 0.8 },
	-- The middle column, packed under the cash counter.
	{ gui = "WaveHud", child = "Wave", position = UDim2.new(0.5, 0, 0, 62), scale = 0.8 },
	{ gui = "SpeedPoints", child = "Counter", position = UDim2.new(0.5, 0, 0, 118), scale = 0.8 },
	{ gui = "SpeedPoints", child = "Meter", position = UDim2.new(0.5, 0, 0, 143), scale = 0.8 },
	{
		gui = "EventCountdown",
		child = "TextLabel",
		position = UDim2.new(0.5, 0, 0, 164),
		scale = 0.8,
	},
	{
		gui = "Tutorial",
		child = "TextLabel",
		position = UDim2.new(0.5, 0, 0, 188),
		size = UDim2.fromOffset(250, 30),
	},
	-- Fuel under the JET button; the weapon charge bar under the tutorial.
	{ gui = "Jetpack", child = "Frame", position = UDim2.new(0.86, 0, 0.55, 34), scale = 0.4 },
	{ gui = "ChargeHud", child = "Charge", position = UDim2.new(0.5, 0, 0, 232), scale = 0.7 },
	-- Messages, in the free strip above the cash counter.
	{ gui = "PopMessages", child = "Banner", position = UDim2.fromScale(0.5, 0.02) },
	{ gui = "PopMessages", child = "Toast", position = UDim2.fromScale(0.5, 0.09) },
	-- The held food, under the menu buttons.
	{ gui = "FoodHud", child = "TextLabel", position = UDim2.fromOffset(100, 206), scale = 0.7 },
}

return {
	MaxHeight = 500, -- px; phones held sideways are 360 to 440
	Entries = entries,
}
