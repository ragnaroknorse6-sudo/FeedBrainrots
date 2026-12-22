--!strict
-- The first minutes (steps 3.1, 8.4a): a free creature, four arrow steps and
-- the "Steal this?" hint. A step ends on its server event.

return {
	StarterCreature = "SneakeroToastini",
	PlotWaitSeconds = 30, -- for the base before the free creature is placed

	-- PlayerData.flags.tutorialStep counts finished steps, then the steal hint.
	Steps = {
		{ event = "Pop", text = "Pop a bubble! Aim your weapon and shoot", target = "Generator" },
		{ event = "Feed", text = "Hold food and throw it at your creature", target = "Creature" },
		{ event = "Collect", text = "Step on the pad to collect your cash", target = "Pad" },
		{ event = "Lock", text = "Hold the button to lock your base", target = "Lock" },
	},
	StepText = "%d/%d  %s",
	DoneText = "You're ready! Feed, grow and steal!",
	SkipPlaySeconds = 900, -- players past this never see the tutorial

	StealHint = {
		AfterPlaySeconds = 480,
		CheckSeconds = 15,
		ShowSeconds = 25,
		Text = "Steal this? Hold on a creature in this base!",
	},

	Hud = {
		Position = UDim2.new(0.5, 0, 0, 250),
		Size = UDim2.fromOffset(440, 40),
		Color = Color3.fromRGB(255, 255, 255),
		DisplayOrder = 1, -- under the Shop and open panels
		RefreshSeconds = 0.2,
	},
	Arrow = {
		Color = Color3.fromRGB(255, 220, 60),
		Width = 0.6,
		Texture = "", -- an arrow strip; a plain beam until one is made
		TextureSpeed = 2,
		MarkerText = "▼",
		MarkerSize = UDim2.fromOffset(60, 60),
		MarkerHeight = 6,
	},
}
