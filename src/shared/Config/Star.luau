--!strict
-- Creature of the Hour: one creature earns more on every base while the game is
-- played. It follows the clock, so every server has the same one, and each
-- creature of these rarities has its turn before any comes back. Math:
-- shared/Math/Star. Server: StarService. PLACEHOLDER numbers.

return {
	Seconds = 3600,
	IncomeMult = 2,
	-- Mythic and Secret are left out: almost nobody has them to use.
	Rarities = { Common = true, Uncommon = true, Rare = true, Epic = true, Legendary = true } :: {
		[string]: boolean,
	},
	CheckSeconds = 5,
	JoinDelay = 12, -- seconds after joining, past the loading screen
	StartText = "Creature of the Hour: %s! It earns %dx cash.",
	RowText = "%s - %dx this hour!",
}
