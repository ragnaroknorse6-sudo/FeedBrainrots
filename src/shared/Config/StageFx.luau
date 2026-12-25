--!strict
-- The moment a creature reaches a new stage. Server: GrowthService. Client:
-- StageController (the glow, for everyone near) and LevelUpController (the
-- owner's label). Placeholders to tune.

return {
	ModelFormat = "%s_%s", -- a stage's model in ServerStorage.Creatures: name, stage id
	ScaleAttribute = "StageModelScale", -- on a creature that has its stage's own model
	TimeAttribute = "StageUpAt", -- on the creature model, server time of its last new stage
	ToastText = "%s grew into its %s stage!",
	LabelText = "%s STAGE!", -- in place of LEVEL UP
	GlowSeconds = 2,
	GlowColor = Color3.fromRGB(255, 250, 220),
	GlowTransparency = 0, -- fill at the start; it fades out
	Range = 250, -- studs from the camera
}
