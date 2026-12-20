--!strict
-- What a bubble holds (step B3). Read by shared/Math/BubbleRoll. Rarity
-- chances themselves are Config.Rarities spawnWeight, creatures are
-- Config.Creatures and mutation chances are Config.Mutations.
--
-- Kept apart from Config.Bubbles, which must never mention a rarity.

return {
	-- Only these rarities show before the pop: the server decides them at
	-- spawn and sends the style name (a key of Config.Bubbles.Auras). No
	-- other bubble can give them.
	AuraStyles = {
		Legendary = "GoldPulse",
		Mythic = "RainbowSwirl",
	},
	MaxAuraBubbles = 2, -- alive at once; past this a new bubble is normal

	-- A player's PityPops-th pop in a row without PityRarity or better is
	-- guaranteed to be one.
	PityPops = 30,
	PityRarity = "Rare",
}
