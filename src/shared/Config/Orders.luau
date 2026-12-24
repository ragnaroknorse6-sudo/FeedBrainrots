--!strict
-- Orders: hand in spare creatures from the stash for a reward. A new set comes
-- every Seconds, the same for everyone, and each order can be filled once.
-- Mutated creatures are never taken. Math: shared/Math/Orders. Server:
-- OrderService. Client: OrderController. PLACEHOLDER numbers.

local Types = require(script.Parent.Parent.Types)

export type Order = {
	id: string,
	text: string,
	rarity: string?, -- wants creatures of this rarity, or
	team: string?, -- of this element (Config.Teams)
	count: number,
	gems: number, -- before Config.Gems' play time curve
	foodId: Types.FoodId?,
	foodCount: number?,
	reward: string,
}

local function element(team: string): Order
	return {
		id = team,
		text = `Hand in 2 {team} creatures`,
		team = team,
		count = 2,
		gems = 2,
		foodId = "Taco",
		foodCount = 5,
		reward = "Gems and 5 Tacos",
	}
end

return {
	Seconds = 10800, -- a new set every 3 hours
	Count = 3, -- orders in a set
	TeamMaxOrder = 3, -- element orders never take a creature rarer than this (Rare)
	Rate = 3, -- FillOrder messages per second per player
	Burst = 5,

	Orders = {
		{
			id = "Common",
			text = "Hand in 3 Common creatures",
			rarity = "Common",
			count = 3,
			gems = 1,
			foodId = "Taco",
			foodCount = 10,
			reward = "Gems and 10 Tacos",
		},
		{
			id = "Uncommon",
			text = "Hand in 2 Uncommon creatures",
			rarity = "Uncommon",
			count = 2,
			gems = 3,
			foodId = "IceCream",
			foodCount = 3,
			reward = "Gems and 3 Ice Creams",
		},
		{
			id = "Rare",
			text = "Hand in 1 Rare creature",
			rarity = "Rare",
			count = 1,
			gems = 4,
			foodId = "IceCream",
			foodCount = 5,
			reward = "Gems and 5 Ice Creams",
		},
		{
			id = "Epic",
			text = "Hand in 1 Epic creature",
			rarity = "Epic",
			count = 1,
			gems = 12,
			foodId = "HotSauce",
			foodCount = 5,
			reward = "Gems and 5 Hot Sauces",
		},
		element("Fire"),
		element("Water"),
		element("Nature"),
		element("Ice"),
	} :: { Order },

	GemReason = "an order",
	DoneText = "Order done! Thanks for %s.",
	Panel = {
		Title = "Orders",
		Size = UDim2.fromScale(0.56, 0.6),
		HeaderHeight = 34,
		HeaderText = "Uses creatures from your stash. New orders in %d:%02d:%02d",
		NoteText = "%s  (%d/%d in the stash)",
		TakesText = "Takes %s",
		FillText = "Hand in",
		ConfirmText = "Sure?",
		DoneButton = "Done",
		OpenText = "Orders",
		OpenColor = "Orange",
		OpenHeight = 48, -- px, the button's strip in the Trips window
		OpenWidth = 180,
	},
}
