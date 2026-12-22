--!strict
-- The glow around base creatures (step 8.2c): the light. Which rarities glow, and
-- in what colour, is in Config.Rarities.

return {
	RainbowSeconds = 4, -- one trip round the colours
	Brightness = 2.5,
	Range = 12,
	MaxDistance = 140, -- studs from the camera
	RefreshSeconds = 0.2,
}
