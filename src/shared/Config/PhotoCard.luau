--!strict
-- The photo card: a big card of a rare creature you just hatched, which you can
-- show to everyone nearby. Server: ShowcaseService. Client: PhotoCardController.

return {
	Rarities = { Rare = true, Epic = true, Legendary = true, Mythic = true, Secret = true },
	Order = 6, -- of the ScreenGui
	Size = Vector2.new(230, 316),
	Corner = UDim.new(0, 20),
	Picture = 186,
	FillBlend = 0.45, -- of the rarity's colour towards navy
	StageColor = Color3.fromRGB(255, 250, 236), -- behind the picture
	StageBlend = 0.3, -- of the rarity's colour
	ButtonHeight = 46,
	ButtonGap = 14,
	Room = 0.9, -- of the screen's height, at most
	MaxScale = 1.2,
	SwingDegrees = 5, -- the card swings in
	SwingSeconds = 0.5,
	StaySeconds = 14, -- closes by itself

	IncomeText = "$%s per second",
	OwnerText = "Found by %s",
	ShowText = "Show everyone",
	CloseText = "Nice!",
	LineBlend = 0.75, -- of the rarity's colour towards white, for its line
	IncomeColor = Color3.fromRGB(150, 255, 170),
	ShowColor = Color3.fromRGB(46, 168, 96),
	CloseColor = Color3.fromRGB(104, 78, 176),

	-- Shown over the owner's head.
	FxKind = "ShowCard",
	ShowSeconds = 8,
	ShowRange = 140, -- studs: who gets to see it
	Cooldown = 8, -- seconds between two shows of one player
	WaitText = "Wait %d s to show another card",
	WorldScale = 0.5,
	WorldHeight = 1.3, -- studs above the head
}
