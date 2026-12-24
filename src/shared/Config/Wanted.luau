--!strict
-- Wanted: every creature a thief gets home with adds a star, and each star pays
-- the thief more and puts a bigger bounty on them. Whoever makes them drop a
-- creature (hammer, or the owner's touch) collects it and the stars are gone.
-- Lasts for the visit only, nothing is saved. Math: shared/Math/Wanted. Server:
-- WantedService. PLACEHOLDER numbers.

return {
	MaxStars = 5,
	DecaySeconds = 300, -- without stealing: one star less

	-- Both are seconds of the receiver's own income, per star.
	LootSeconds = 20, -- the thief, on delivery
	BountySeconds = 60, -- the player who stops them
	MinCash = 50, -- per star, for players who earn little
	RepeatSeconds = 600, -- one player's bounty on the same thief, once in this long

	StarsAttribute = "WantedStars", -- on the player
	AnnounceStars = 3, -- everyone is told from this many
	CheckSeconds = 5,

	LootText = "Wanted level %d! Bonus loot: +$%s",
	BountyText = "You stopped %s! Bounty: +$%s",
	CaughtText = "%s collected the bounty on you.",
	AnnounceText = "%s is WANTED! Bonk them while they carry a creature for a bounty.",

	Sign = {
		Name = "WantedSign",
		Text = "WANTED ",
		Star = "★",
		Color = Color3.fromRGB(255, 200, 60),
		Size = UDim2.fromOffset(200, 30),
		Offset = Vector3.new(0, 5.6, 0), -- above the Revenge Mark
		MaxDistance = 400,
	},
}
