--!strict
-- The first minutes (steps 3.1, 8.4a): a free creature, the arrow steps and
-- the "Steal this?" hint. A step ends on its server event.

return {
	StarterCreature = "SneakeroToastini",
	PlotWaitSeconds = 30, -- for the base before the free creature is placed

	-- PlayerData.flags.tutorialStep counts finished steps, then the steal hint.
	Steps = {
		{ event = "Pop", text = "Pop a bubble! Aim your weapon and shoot", target = "Generator" },
		{ event = "Deliver", text = "Carry the capsule to your collect pad", target = "Home" },
		{
			event = "Incubate",
			text = "Hold the capsule from your Eggs, then use the incubator",
			target = "Incubator",
		},
		{
			event = "Hatch",
			text = "Your egg is nearly ready! Open it at the incubator",
			target = "Incubator",
		},
		{ event = "Feed", text = "Hold food and throw it at your creature", target = "Creature" },
		{ event = "Collect", text = "Step on the pad to collect your cash", target = "Pad" },
		{ event = "Lock", text = "Hold the button to lock your base", target = "Lock" },
	},
	FirstEggSeconds = 12, -- the egg of the Incubate step never takes longer than this
	-- The Deliver step, while the player has no capsule in their hands.
	NoCapsuleText = "Pick up the capsule, or pop another bubble",
	StepText = "%d/%d  %s",
	DoneText = "You're ready! Feed, grow and steal!",
	SkipPlaySeconds = 900, -- players past this never see the tutorial

	StealHint = {
		AfterPlaySeconds = 480,
		CheckSeconds = 15,
		ShowSeconds = 25,
		Text = "Steal this? Hold on a creature in this base!",
	},

	Hud = { RefreshSeconds = 0.2 }, -- the text itself is in the goal pill (Config.Hud.Goal)
}
