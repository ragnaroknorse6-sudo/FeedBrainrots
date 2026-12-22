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
	LabelHeightStuds = -2, -- from the creature's top; higher hides behind the HUD
	LabelRiseStuds = 2,
	LabelSeconds = 1.6,
	LabelColor = Color3.fromRGB(255, 232, 110),
	LabelStroke = Color3.fromRGB(90, 50, 10),
	LabelMaxDistance = 200,

	-- Confetti and camera shake (4.6b).
	Confetti = {
		Texture = "rbxasset://textures/particles/SquareParticle.png",
		Colors = {
			Color3.fromRGB(255, 90, 110),
			Color3.fromRGB(255, 210, 60),
			Color3.fromRGB(90, 215, 110),
			Color3.fromRGB(80, 170, 255),
			Color3.fromRGB(200, 110, 255),
		},
		CountPerColor = 10,
		Size = 0.35,
		Speed = NumberRange.new(14, 24),
		Spread = Vector2.new(60, 60),
		Gravity = 30,
		Drag = 1.5,
		RotSpeed = NumberRange.new(-360, 360),
		Lifetime = NumberRange.new(1, 1.5), -- under LabelSeconds
	},
	ShakeSeconds = 0.2,
	ShakeStuds = 0.25,
	ShakeRange = 80, -- studs from the player
}
