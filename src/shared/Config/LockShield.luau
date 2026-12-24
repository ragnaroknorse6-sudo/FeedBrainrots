--!strict
-- The Arcane Shield: the energy dome over a locked base (client
-- LockShieldController), and the wall it makes around the base
-- (Util/LockBarrier). The lock itself is Config.Lock. The mesh and pictures are
-- made by assets/vfx/arcane_shield.

return {
	Mesh = "rbxassetid://113788521667943", -- a half ball, 2 wide and 1 tall

	-- Studs. The radius clears the base's corners.
	Radius = 80,
	Height = 66,
	Sink = 0.5, -- of the dome under the grass

	-- The shield as a wall: one-way, so whoever is inside can leave.
	Barrier = {
		WalkInHeight = 14, -- studs over the floor: higher is the air, open to the owner only
		Margin = 2, -- studs outside the dome where a player is stopped
		Depth = 10, -- studs under the floor it still blocks
		SideShare = 0.7, -- of the height: below this the shield pushes level, not up
		SlideSpeed = 70, -- studs per second off the very top, less down the slope
		ServerSlack = 6, -- studs inside before the server steps in (lag)
		ServerSeconds = 0.25, -- between the server's checks
	},

	-- The dome's layers, drawn from the outside in. `scale` keeps them apart,
	-- a `tint` (red, green, blue) over 1 glows, `spin` is degrees per second.
	Layers = {
		{
			name = "Body",
			image = "rbxassetid://81181778502303",
			scale = 1,
			tint = Vector3.new(1.2, 1.2, 1.2),
			transparency = 0.1,
			spin = 0,
		},
		{
			name = "WispsA",
			image = "rbxassetid://131065050986031",
			scale = 0.992,
			tint = Vector3.new(1.4, 2.2, 1.75),
			transparency = 0,
			spin = 9,
		},
		{
			name = "WispsB",
			image = "rbxassetid://112319974155296",
			scale = 0.984,
			tint = Vector3.new(1.4, 2.2, 1.75),
			transparency = 0,
			spin = -6,
		},
	},

	-- The bright edge around the dome's outline.
	Edge = {
		Scale = 1.004,
		Color = Color3.fromRGB(70, 190, 255),
	},

	-- Honeycomb that flashes when the shield comes up and when it drops.
	Hex = {
		Image = "rbxassetid://92702329991564",
		Scale = 1.008,
		Tint = Vector3.new(2.5, 2.5, 2.5),
		Seconds = 1.4, -- to fade out
	},

	-- Pictures lying flat: the ring on the grass, the sigil on the base's floor.
	Ground = {
		RimFraction = 0.8, -- where the dome's edge is in the picture, of its half width
		Layers = {
			{
				name = "Ring",
				image = "rbxassetid://110023750683847",
				height = 0.7, -- studs over the plot's pivot
				tint = Vector3.new(1.8, 1.8, 1.8),
				spin = 3,
			},
			{
				name = "Sigil",
				image = "rbxassetid://114089700266563",
				height = 2.1,
				tint = Vector3.new(1.6, 1.6, 1.6),
				spin = -3,
			},
		},
	},

	-- Slivers of light rising off the rim.
	Sparks = {
		Image = "rbxassetid://113175226984456",
		Rate = 26,
		Lifetime = NumberRange.new(1.6, 3),
		Speed = NumberRange.new(3, 9),
		Size = 2.4,
		Brightness = 4,
		Color = Color3.fromRGB(190, 255, 250),
		BandHeight = 14, -- studs up the dome's side they start in
		Burst = 60, -- when the shield comes up
	},

	RiseSeconds = 0.7,
	FallSeconds = 0.5,
	StartHeight = 0.05, -- of the full height, as it starts to rise

	-- Shields further than this from the camera are not made.
	ShowDistance = 900,
	HideDistance = 1000,
	CheckSeconds = 0.25,
}
