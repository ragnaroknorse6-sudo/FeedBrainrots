--!strict
-- The XP bar and level number over each of your creatures (step 2.7c).
-- Client: XpBarController. Placeholders to tune.

return {
	Size = UDim2.fromOffset(150, 30),
	MaxDistance = 90, -- studs; further away it is hidden
	PhoneScale = 0.6, -- of the size, on phones (Config.CompactHud)
	PhoneMaxDistance = 60, -- studs
	MarginStuds = 1.2, -- above the creature's top
	LevelWidth = 52, -- px, the "Lv 3" badge
	BarHeight = 16, -- px
	MealHeight = 22, -- px, the running meal's line above the bar
	MealGap = 2, -- px
	MealRefreshSeconds = 1,
	FillSeconds = 0.25, -- the bar's ease to a new value
	RefreshAfterGrowSeconds = 0.1, -- extra wait after the size tween before re-placing
	LevelText = "Lv %d",
	MaxText = "MAX",
	XpText = "%d / %d",
	BadgeColor = Color3.fromRGB(70, 40, 120),
	BackColor = Color3.fromRGB(35, 25, 50),
	FillColor = Color3.fromRGB(110, 230, 140),
	MaxFillColor = Color3.fromRGB(255, 205, 60),
	TextColor = Color3.fromRGB(255, 255, 255),
	StrokeColor = Color3.fromRGB(30, 20, 40),
	Corner = UDim.new(0, 6),
	XpAttribute = "Xp", -- on the creature model: its saved XP total
}
