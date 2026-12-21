--!strict
-- Feeding (step 2.6d). Server: FeedService. Placeholders to tune.

return {
	FavouriteMult = 2, -- XP multiplier for a creature's favourite food
	Rate = 4, -- ThrowFood intents per second per player
	Burst = 6,
	MaxHeld = 99, -- most of one food a player can hold
	ThrowSpeed = 70, -- studs/s the food leaves the hand
	Gravity = 120, -- studs/s^2, the food's arc
	MaxFlightSeconds = 3, -- then it is gone
	HitRadius = 4, -- studs from a creature's centre that counts as a hit
	StepSeconds = 1 / 30, -- server flight step
	MaxInFlight = 12, -- per player; extra throws are dropped
	HandOffset = Vector3.new(0, 1.5, 0), -- from the root part, flight start
	EatEffect = "Eat", -- Fx kind; the client plays the creature's Eat clip
	EatAttribute = "EatingAt", -- on the creature model, server time of the last bite
}
