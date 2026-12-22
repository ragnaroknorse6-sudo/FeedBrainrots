--!strict
-- Weapons worn on the body while not held, and the move that brings one to
-- hand: reach back, close on it, pull it clear, settle into the carry. The
-- server adds the worn copies (WeaponService); client/Weapons/EquipMove plays
-- the move. Times are seconds, angles degrees.
--
-- Frames place the weapon's Handle (forward -Z, up +Y) from the UpperTorso's
-- centre: -Z forward, +X right, +Y up. An arm reaches about 1.65.

export type Away = {
	Swing: number, -- back past the body
	Place: number, -- into its place
	Release: number, -- the hand opening
	Drop: number, -- the arm falling back to rest
}

export type Move = {
	Arm: string, -- Config.SkyBow.Hands: BowArm (left) or StringArm (right)
	Fist: string, -- Config.Clench shape kept while putting it away, or ""
	Worn: CFrame, -- where it sits on the body, and so where the hand goes
	Clear: CFrame, -- pulled free, on the way to the carry
	HideParts: { string }, -- not shown on the worn copy
	ReachElbow: Vector3, -- which way the elbow points behind the back
	ClearElbow: Vector3,
	Reach: number,
	Grab: number, -- the hand closing on it
	Pull: number,
	Settle: number,
	Overshoot: number, -- how far it swings past the carry before settling
	Twist: number, -- the chest turns toward the reaching hand
	Lean: number, -- and tips forward
	Look: number, -- the head glances toward it
	Away: Away,
}

-- A Handle frame from the way it points and its up.
local function facing(at: Vector3, forward: Vector3, up: Vector3): CFrame
	return CFrame.lookAt(at, at + forward, up)
end

return {
	WornPrefix = "Worn_", -- plus the weapon's catalog id
	WornWeld = "WornWeld", -- holds its Handle to the UpperTorso
	SwingEase = 1.6, -- how much a pull starts slow and a placing ends slow
	SnapFade = 0.1, -- the last of any gap between hand and grip closes in this
	HurryTime = 0.12, -- shooting mid-move goes straight to the ready pose

	Moves = {
		-- Slung across the quiver, taken by the left hand.
		SkyBow = {
			Arm = "BowArm",
			Fist = "Grip",
			Worn = facing(
				Vector3.new(-0.65, -0.2, 1.1),
				Vector3.new(-0.8, -0.6, 0),
				Vector3.new(-0.6, 0.8, 0)
			),
			Clear = facing(
				Vector3.new(-1.75, 0.15, 0.55),
				Vector3.new(-0.9, -0.35, -0.3),
				Vector3.new(-0.3, 0.9, 0)
			),
			HideParts = { "Arrow_Fletching", "Arrow_Head", "Arrow_Shaft" },
			ReachElbow = Vector3.new(-1, 0.2, 0.6),
			ClearElbow = Vector3.new(-0.6, -0.6, 0.6),
			Reach = 0.32,
			Grab = 0.09,
			Pull = 0.22,
			Settle = 0.4,
			Overshoot = 0.9,
			Twist = 22,
			Lean = 7,
			Look = 16,
			Away = { Swing = 0.24, Place = 0.26, Release = 0.08, Drop = 0.32 },
		},
		-- Holstered muzzle down at the right hip.
		BubbleBlaster = {
			Arm = "StringArm",
			Fist = "",
			Worn = facing(
				Vector3.new(1.05, -0.9, 0.6),
				Vector3.new(0, -0.97, -0.26),
				Vector3.new(0, 0.26, -0.97)
			),
			Clear = facing(
				Vector3.new(1.35, -0.45, 0.35),
				Vector3.new(0.1, -0.75, -0.65),
				Vector3.new(0, 0.65, -0.75)
			),
			HideParts = { "Drain1", "Drain2", "Drain3", "Drain4", "Lid_L", "Lid_R" },
			ReachElbow = Vector3.new(0.5, 0.2, 1),
			ClearElbow = Vector3.new(0.4, -0.2, 1),
			Reach = 0.26,
			Grab = 0.08,
			Pull = 0.18,
			Settle = 0.34,
			Overshoot = 1.3,
			Twist = -14,
			Lean = 5,
			Look = -14,
			Away = { Swing = 0.2, Place = 0.2, Release = 0.07, Drop = 0.28 },
		},
	} :: { [string]: Move },
}
