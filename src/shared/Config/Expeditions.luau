--!strict
-- Expeditions: creatures from the stash, which earn nothing there, go away for a
-- while and bring back cash and loot. Server: ExpeditionService. Client:
-- ExpeditionController. PLACEHOLDER numbers.

local Types = require(script.Parent.Parent.Types)

export type Trip = {
	id: string,
	name: string,
	seconds: number,
	foodId: Types.FoodId,
	foodCount: number,
	gems: number, -- before Config.Gems' play time curve
}

return {
	MaxOut = 3, -- creatures away at once
	IncomeShare = 0.5, -- of what the creature would have earned on the base
	Rate = 3, -- Expedition messages per second per player
	Burst = 5,

	Trips = {
		{ id = "Short", name = "30 min", seconds = 1800, foodId = "Taco", foodCount = 1, gems = 0 },
		{
			id = "Medium",
			name = "2 hours",
			seconds = 7200,
			foodId = "Taco",
			foodCount = 5,
			gems = 1,
		},
		{
			id = "Long",
			name = "8 hours",
			seconds = 28800,
			foodId = "IceCream",
			foodCount = 5,
			gems = 3,
		},
	} :: { Trip },

	GemReason = "an expedition",
	SentText = "%s set off! Back in %s.",
	BackText = "%s is back with $%s and %d %s!",
	FullText = "Three creatures are already away.",
	StashFullText = "Your stash is full. Make room first!",

	Panel = {
		Title = "Trips",
		TitleCount = "Trips (%d/%d away)",
		Size = UDim2.fromScale(0.62, 0.8),
		EmptyText = "Creatures in your stash can go on trips. Yours is empty.",
		AwayText = "Back in %s",
		BackText = "Back with loot!",
		ClaimText = "Collect",
		StashText = "Earns nothing in the stash",
		RefreshSeconds = 1,
	},
}
