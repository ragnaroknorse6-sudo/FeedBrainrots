--!strict
-- The rebirth skill tree. Each rebirth gives tokens; a token buys one level of a
-- skill, and skills are never lost. None raises income directly. Rules:
-- shared/Math/Mastery. Server: MasteryService. Client: MasteryController.
-- PLACEHOLDER numbers.

export type Skill = { id: string, name: string, text: string, perLevel: number, icon: string }

return {
	TokensPerRebirth = 2, -- 10 rebirths pay for 20 of the 25 levels: players choose
	MaxLevel = 5,
	Rate = 3, -- BuyMastery messages per second per player
	Burst = 5,

	-- text gets the bonus of the level shown.
	Skills = {
		{
			id = "Hatch",
			name = "Quick Hatch",
			text = "Eggs hatch %d%% faster",
			perLevel = 0.06,
			icon = "clock",
		},
		{
			id = "Luck",
			name = "Lucky Pops",
			text = "%d%% more pop luck",
			perLevel = 0.05,
			icon = "star",
		},
		{
			id = "Feed",
			name = "Good Cook",
			text = "%d%% more XP from food",
			perLevel = 0.08,
			icon = "taco",
		},
		{
			id = "Offline",
			name = "Night Shift",
			text = "%d%% more cash while away",
			perLevel = 0.2,
			icon = "cash",
		},
		{
			id = "Streak",
			name = "Streak Keeper",
			text = "Pop streaks last %d%% longer",
			perLevel = 0.1,
			icon = "fire",
		},
	} :: { Skill },

	Panel = {
		Title = "Rebirth Skills",
		OpenText = "Skills",
		OpenColor = "Blue",
		TokensText = "Skill tokens: %d",
		HintText = "Each rebirth gives %d tokens. Skills are kept for good.",
		NameText = "%s  %d/%d",
		NextText = "Next: %s",
		BuyText = "1 token",
		MaxText = "Max",
		HeaderHeight = 30, -- px
		HintHeight = 22,
		Size = UDim2.fromScale(0.56, 0.76),
	},
	RebirthText = "You got %d skill tokens! Spend them in Rebirth.",
}
