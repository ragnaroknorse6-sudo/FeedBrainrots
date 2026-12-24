--!strict
-- Carts: carry several mystery capsules at once. How many each tier holds and
-- its price: Config.Upgrades.Cart. Server: CapsuleService. Client:
-- CartController.
--
-- Models: put them in ReplicatedStorage[ModelsFolder], named "Cart" plus the
-- capsules they hold (Cart3, Cart6, ... Cart24), front facing -Z. A part or
-- attachment named BedName marks the middle of the floor the capsules stand on;
-- without one, BedHeight is used. A tier with no model gets a placeholder.

return {
	CarryKind = "Cart", -- Config.Carry.Attribute value while pushing one
	LoadAttribute = "CartLoad", -- on the character: see Math/Cart.encode

	PickupRadius = 7, -- studs from a capsule to the pusher's root
	-- A dropped load lands in rings around the drop spot.
	SpillFirst = 2, -- studs, the inner ring
	SpillStep = 2.5, -- between rings
	SpillPerRing = 8,
	SpillProbeUp = 4, -- looking for ground from this far above
	SpillProbeDown = 10,

	LoadedText = "Capsule in the cart! Fill it up or take it to your collect pad.",
	FullText = "Cart full! Take it to your collect pad.",
	DeliveredText = "%d capsules added to your base!",

	-- Look (client).
	ModelsFolder = "Carts",
	ModelPrefix = "Cart",
	BedName = "Bed",
	Gap = 1.6, -- studs from the pusher's root to the back of the cart
	BedHeight = 1.1, -- above the ground
	Columns = 3, -- capsules side by side
	Rows = { 1, 1, 2, 3, 4, 3, 4 }, -- front to back, by tier ([1] is unused: no cart); the rest stack
	Spacing = 1.1, -- studs between capsules
	LayerHeight = 1.15,
	CapsuleSize = 1.15,

	-- Placeholder cart.
	WallHeight = 0.7,
	WallThickness = 0.15,
	WheelSize = 0.8,
	WheelWidth = 0.25,
	WheelColor = Color3.fromRGB(52, 48, 70),
	HandleHeight = 1.5, -- above the bed
	HandleColor = Color3.fromRGB(240, 240, 250),

	LabelSize = UDim2.fromOffset(90, 30),
	LabelHeight = 1.6, -- studs above the top capsule
	LabelDistance = 80,
	LabelFullColor = Color3.fromRGB(255, 210, 80),
}
