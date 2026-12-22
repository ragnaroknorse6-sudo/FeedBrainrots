--!strict
-- The level-up moment (step 2.7b). Server: GrowthService. Client:
-- RoamController (size tween) and LevelUpController (the floating label). Placeholders to tune.

return {
	TweenSeconds = 0.8, -- the size change
	TweenStepSeconds = 1 / 20, -- ScaleTo rate while growing
	-- The tween overshoots then settles. Names are Enum.EasingStyle items.
	EasingStyle = "Back",
	EasingDirection = "Out",

	FxKind = "LevelUp", -- Fx kind sent to the owner
	Attribute = "Level", -- on the creature model

	-- The floating label over the creature (client).
	LabelText = "LEVEL UP!  Lv %d",
	MaxLabelText = "MAX LEVEL!",
	LabelSize = UDim2.fromOffset(240, 50),
	LabelHeightStuds = 3, -- above the creature's top
	LabelRiseStuds = 5,
	LabelSeconds = 1.6,
	LabelColor = Color3.fromRGB(255, 232, 110),
	LabelStroke = Color3.fromRGB(90, 50, 10),
	LabelMaxDistance = 200,
}
