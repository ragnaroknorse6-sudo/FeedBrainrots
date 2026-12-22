--!strict
-- Closed hands. A Roblox hand is one mesh with no finger joints, so a clench
-- swaps it for a fist (client/Weapons/Clench). The fists are built once by
-- assets/characters/fist_setup.luau into ReplicatedStorage[Folder].
--
-- Distances are studs, in the hand's grip attachment frame: the held column
-- runs along Y, fingers go round its front (-Z), the wrist is behind (+Z).
-- Shapes are for a left hand; the right is the mirror image.

return {
	Folder = "Fists",
	Left = "Left", -- template names: Left_Grip, Right_String...
	Right = "Right",

	FingerRadius = 0.072,
	FingerHeights = { 0.2, 0.068, -0.064, -0.19 }, -- index to little finger
	TipBack = 0.05, -- how far each fingertip comes back past the column's middle
	PalmDepth = 0.17,
	PalmHeight = 0.5,
	WristRadius = 0.2,
	WristBack = 0.26, -- where the forearm meets the hand
	ThumbRadius = 0.078,
	ThumbHeight = 0.15,
	SmoothingAngle = 60,

	-- What the fist closes on: the column's width (X) and depth (Z).
	Shapes = {
		Grip = Vector3.new(0.267, 0, 0.281), -- the Sky Bow's grip
		String = Vector3.new(0.05, 0, 0.05), -- a bowstring
	} :: { [string]: Vector3 },
	-- Degrees each fist turns about the forearm to line up with what it holds
	-- (0 if not listed). String: upright at the Sky Bow's full draw.
	Rolls = { String = -115 } :: { [string]: number },
}
