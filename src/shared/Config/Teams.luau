--!strict
-- Element teams: different creatures of one element on your base together raise
-- the income of the whole base. Copies of one creature count once. Math:
-- shared/Math/Teams. Server: IncomeService. PLACEHOLDER numbers.

export type Team = { id: string, color: Color3, members: { string } }

return {
	-- Income added per team, by how many different members are on the base.
	Bonus = { [2] = 0.04, [3] = 0.1 } :: { [number]: number },

	Teams = {
		{
			id = "Fire",
			color = Color3.fromRGB(255, 120, 60),
			members = { "SneakeroToastini", "LampadinoFlickero", "VolcanitoBubbolo" },
		},
		{
			id = "Water",
			color = Color3.fromRGB(80, 170, 255),
			members = { "MuggloSippito", "WasherinoSpinnolo", "SharkoPizzeria" },
		},
		{
			id = "Nature",
			color = Color3.fromRGB(110, 215, 90),
			members = { "SockitoStinko", "CactoniHuggini", "CapybaraTurbina" },
		},
		{
			id = "Ice",
			color = Color3.fromRGB(160, 235, 255),
			members = { "BananitoBallerino", "FridgerinoGrumpo", "PinguinoTrombonino" },
		},
		{
			id = "Space",
			color = Color3.fromRGB(205, 140, 255),
			members = { "CosmoSpaghettini", "GalactoMozzarello", "CroissantinoReale" },
		},
	} :: { Team },

	UpText = "%s team %d/%d! +%d%% income",
	ChipText = "%s %d/%d",
	ChipBonusText = "%s %d/%d  +%d%%",
	RowText = "%s - %s", -- where the creature is, its element
	StripHeight = 34, -- px, in the Creatures window
}
