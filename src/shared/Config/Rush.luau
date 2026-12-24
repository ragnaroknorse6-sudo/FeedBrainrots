--!strict
-- Delivery Rush: capsules brought home back to back. Every trip inside the
-- window is one step longer, up to the most, and pays more. The first trip only
-- starts the rush. A cart full of capsules is one trip. Lasts for the visit
-- only, nothing is saved. Math: shared/Math/Rush. Server: RushService.
-- PLACEHOLDER numbers.

return {
	WindowSeconds = 150, -- to bring the next capsule home
	SameTripSeconds = 15, -- deliveries this close together are one trip
	MaxSteps = 5,
	PaySeconds = 3, -- of the player's own income, per step
	MinCash = 25, -- per step, for players who earn little

	StepsAttribute = "RushSteps", -- on the player
	CheckSeconds = 1,

	StepText = "Delivery Rush x%d! +$%s",
	MaxText = "MAX Delivery Rush x%d! +$%s",
	OverText = "Delivery Rush over at x%d. Bring a capsule home to start again!",
}
