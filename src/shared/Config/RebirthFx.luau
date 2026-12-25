--!strict
-- Rebirth base skins, remote limits and panel look (steps 2.13a, 2.13b). The
-- rebirth rows themselves are in Config.Rebirths.

return {
	Rate = 1, -- Rebirth intents per second per player
	Burst = 2,
	NotEnough = {
		Cash = "Not enough Cash to rebirth.",
		Trophies = "Not enough trophies to rebirth.",
	},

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
		AllDoneText = "All jobs done! Rebirth with Cash or trophies.",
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
		ButtonColor = "Yellow", -- Config.UiTheme.Colors keys
		Title = "Rebirth",
		LoseTitle = "You lose",
		GainTitle = "You gain",
		ChapterTitle = "Chapter %d of %d: %s (%s)", -- its reward last
		JobsDoneTitle = "All jobs done!",
		MaxJobs = 5, -- job rows; no chapter may have more
		JobColor = Color3.fromRGB(87, 50, 151),
		JobDoneColor = Color3.fromRGB(40, 122, 88),
		JobFillColor = Color3.fromRGB(146, 108, 40),
		KeepText = "You keep: Gems, food, weapons, bow pierce, trails, skins, jetpacks, incubators, carts, unopened capsules, eggs and rebirth skills.",
		HeaderText = "Rebirth %d: $%s / $%s  or  %d / %d trophies",
		EarnText = "Earn trophies from capsules, eggs, quests and orders.",
		PayText = { Cash = "Pay $%s", Trophies = "Pay %s trophies" },
		TrophyColor = "Orange", -- the trophy button
		NeedJobsText = "Finish your jobs",
		NeedText = { Cash = "Need more cash", Trophies = "Need trophies" },
		SureText = "Sure? Tap again",
		SureSeconds = 4, -- the second tap must come within this
		MaxText = "You reached the last rebirth!",
		LoseColor = Color3.fromRGB(255, 141, 120),
		GainColor = Color3.fromRGB(112, 222, 150),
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
			PayWidth = 0.37, -- each of the two pay buttons
			PayGap = 0.02,
			SkillsWidth = 0.2,
		},
		LineTextSize = 22,
	},
}
