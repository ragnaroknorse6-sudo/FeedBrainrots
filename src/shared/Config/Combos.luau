--!strict
-- Food combos (step 2.12a): the numbers and the transform effect. Client-
-- readable, so the recipes are NOT here: they are in server/Data/ComboRecipes.

return {
	History = 4, -- foods remembered per creature; no recipe may be longer
	WindowSeconds = 30, -- from a recipe's first food to its last

	-- The transform effect, seen by everyone (client ComboController).
	FxKind = "Transform",
	Text = "SECRET!",
	WaveSize = 40, -- studs, the expanding ball
	WaveSeconds = 0.8,
	TextSeconds = 2.5,
	TextHeight = 8, -- studs above the creature
	TextRise = 6,
	TextSize = UDim2.fromOffset(320, 80),
	MaxDistance = 400,
	Particles = 80,
	ParticleSpeed = NumberRange.new(15, 35),
	HueSeconds = 0.6, -- one rainbow cycle of the text
	CameraRange = 60, -- studs; closer players feel the shake
	ShakeStuds = 0.4,
	ShakeSeconds = 0.5,
}
