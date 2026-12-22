--!strict
-- The version and its Update Log (step 6.7a). Raise Version with each update
-- and add its notes on top: every returning player sees the panel once.

return {
	Version = "0.9.0",
	Title = "WHAT'S NEW",
	Entries = {
		{
			version = "0.9.0",
			date = "December 2026",
			lines = {
				"Game passes, boosts and the Starter Pack",
				"Five leaderboards and the Master Thief title",
				"Friend boost: play together for more cash",
				"Creature Index, quests, gifts and codes",
			},
		},
	},
	Panel = {
		Size = UDim2.fromScale(0.42, 0.66),
		TextSize = 22,
		OpenDelaySeconds = 6, -- after joining, so it doesn't fight the login panel
	},
}
