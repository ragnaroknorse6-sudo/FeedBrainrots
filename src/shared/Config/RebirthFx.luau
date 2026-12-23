--!strict
-- Rebirth base skins, remote limits and panel look (steps 2.13a, 2.13b). The
-- rebirth rows themselves are in Config.Rebirths.

return {
	Rate = 1, -- Rebirth intents per second per player
	Burst = 2,

	-- Base skins: parts whose name starts with a prefix take the material.
	BaseSkins = {
		Neon = { prefixes = { "Fence_", "Deco_" }, material = Enum.Material.Neon },
	} :: { [string]: { prefixes: { string }, material: Enum.Material } },

	-- Jobs before a rebirth (Config.RebirthJobs).
	Jobs = {
		CheckSeconds = 1, -- how often the server looks at where players stand
		DoneText = "Job done: %s!",
		RewardText = "Chapter reward: %s!",
		ChapterText = "Chapter %d: %s! Open Rebirth for your new jobs.",
		AllDoneText = "All jobs done! Save up the Cash and rebirth.",
		LockedText = "Finish your rebirth jobs first!",
	},

	-- The sign over a place to go to.
	Marker = {
		Text = "▼ %s\n%d studs",
		Color = Color3.fromRGB(255, 220, 60),
		Size = UDim2.fromOffset(190, 44),
		Height = 60, -- studs above the place's floor
		RoundTo = 10, -- studs
		RefreshSeconds = 0.5,
	},

	Panel = {
		ButtonPosition = UDim2.new(0, 12, 0.4, 188), -- under the Speed button
		ButtonSize = UDim2.fromOffset(120, 52),
		ButtonText = "Rebirth",
		ButtonJobsText = "Rebirth %d/%d", -- jobs done, jobs in all
		ButtonColor = "Yellow", -- Config.UiTheme.Colors keys
		HudOrder = 3,
		Title = "REBIRTH",
		LoseTitle = "YOU LOSE",
		GainTitle = "YOU GAIN",
		ChapterTitle = "CHAPTER %d OF %d: %s (%s)", -- its reward last
		JobsDoneTitle = "ALL JOBS DONE!",
		MaxJobs = 5, -- job rows; no chapter may have more
		JobColor = Color3.fromRGB(255, 225, 170),
		JobDoneColor = Color3.fromRGB(170, 225, 150),
		JobFillColor = Color3.fromRGB(255, 196, 92),
		KeepText = "You keep: Gems, food, weapons, bow pierce, trails, skins, jetpacks, incubators, unopened capsules and eggs.",
		ConfirmText = "REBIRTH",
		NeedJobsText = "FINISH YOUR JOBS",
		NeedCashText = "NEED MORE CASH",
		SureText = "SURE? TAP AGAIN",
		SureSeconds = 4, -- the second tap must come within this
		MaxText = "You reached the last rebirth!",
		LoseColor = Color3.fromRGB(200, 50, 50),
		GainColor = Color3.fromRGB(40, 140, 50),
		Size = UDim2.fromScale(0.64, 0.88),
		ConfirmSize = Vector2.new(260, 54), -- pixels, at most
		-- Shares of the window below its title, so it also fits phones.
		Rows = {
			HeaderHeight = 0.11,
			HeadingHeight = 0.08,
			-- Left: the open chapter's jobs.
			JobsWidth = 0.54,
			JobsTitleY = 0.12,
			JobsY = 0.21,
			JobHeight = 0.095,
			JobStep = 0.11, -- from one row to the next
			-- Right: what the player gains and loses.
			SideWidth = 0.43,
			GainY = 0.12,
			GainListY = 0.2,
			GainListHeight = 0.2,
			LoseY = 0.42,
			LoseListY = 0.5,
			LoseListHeight = 0.26,
			KeepY = 0.77,
			KeepHeight = 0.1,
			ConfirmHeight = 0.12,
		},
		LineTextSize = 22,
	},
}
