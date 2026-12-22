--!strict
-- How the Sky Bow (the FantasyBow model) moves and is held (client only).
-- Angles are degrees, times seconds, distances studs. Built by
-- assets/weapons/FantasyBow/studio_setup.luau; moved by client/Weapons/BowRig.
--
-- Model space is the import's RootPart frame: the arrow points +X, up is +Y,
-- the string is on the -X side, and the limbs turn about +Z.

return {
	-- ServerStorage.Weapons template; Config.Weapons.Templates points here.
	Template = "FantasyBow",
	-- One 64x64 palette every mesh samples (assets/weapons/FantasyBow).
	PaletteTexture = "rbxassetid://96110794581870",

	-- Distant players' bows: nothing at all past Far.
	FarDistance = 220,

	-- Joint positions in model space, from the Blender rig.
	Pivots = {
		Grip = Vector3.new(-0.0155, -0.217, 0), -- centre of the grip: the Handle
		Rest = Vector3.new(0.15, 0.124, 0), -- arrow rest: the Muzzle
		Nock = Vector3.new(-1.116, 0.124, 0), -- string centre, where the arrow sits
		LimbUpper = Vector3.new(0, 0.7595, 0),
		LimbLower = Vector3.new(0, -0.7595, 0),
		PulleyUpper = Vector3.new(-0.899, 1.364, 0),
		PulleyLower = Vector3.new(-0.899, -1.364, 0),
		Stabilizer = Vector3.new(0, -0.589, 0),
	},

	-- The arrow is long enough that its head stays in front of the riser at full
	-- draw: Draw.Pull more needs a Length as much longer. The head (length,
	-- width, thickness) is rolled flat to pass under the sight.
	Arrow = {
		Shaft = "Arrow_Shaft",
		Length = 2.44,
		Head = "Arrow_Head",
		HeadSize = Vector3.new(0.4, 0.3, 0.11),
		HeadRoll = 90,
	},

	-- Which parts move together. The rest only follow the recoil.
	Groups = {
		LimbUpper = { "Bow_Limb_Upper", "Bow_Fins_Upper", "Bow_Stars_Limb_Upper" },
		LimbLower = { "Bow_Limb_Lower", "Bow_Fins_Lower", "Bow_Stars_Limb_Lower" },
		PulleyUpper = { "Bow_Pulley_Upper" },
		PulleyLower = { "Bow_Pulley_Lower" },
		Stabilizer = { "Bow_Stabilizer" },
		Arrow = { "Arrow_Fletching", "Arrow_Head", "Arrow_Shaft" },
		Fixed = {
			"RootPart",
			"Bow_Body",
			"Bow_Grip",
			"Bow_Joint_Upper",
			"Bow_Joint_Lower",
			"Bow_Stars_Body",
			"Bow_Sight",
			"Bow_CableGuard",
			"Bow_Cables",
		},
	},
	-- Where the string sits, from the rig's bone.
	Bones = { Nock = "String_Nock" },
	-- The string: two straight lengths, each from the edge of its cam to the
	-- arrow's nock, in place of the model's soft mesh (which curved when drawn).
	-- The fittings are measured from the cam, or from the nock if FromNock.
	String = {
		Mesh = "Bow_Bowstring", -- hidden
		CamRadius = 0.217, -- the groove it leaves
		Radius = 0.017,
		Color = Color3.fromRGB(255, 61, 114),
		Fittings = {
			{ At = 0.31, Length = 0.07, Radius = 0.034, Color = Color3.fromRGB(255, 92, 147) },
			{ At = 0.68, Length = 0.07, Radius = 0.034, Color = Color3.fromRGB(28, 189, 232) },
			{
				At = 0.04,
				FromNock = true,
				Length = 0.08,
				Radius = 0.043,
				Color = Color3.fromRGB(255, 194, 28),
			},
		},
	},

	-- Pulling the string back over Weapons.Bow.DrawTime.
	Draw = {
		Pull = 0.99, -- how far the string comes back
		Ease = 2.2, -- fast at first, then the let-off near full draw
		LimbBend = 12, -- limbs at full draw
		CamTurn = -165, -- the upper cam; the lower turns the other way
		CamLag = 0.06, -- seconds the cams trail the string
		Tremble = 0.004, -- held at full draw
		TrembleRate = 9, -- radians per second
	},

	-- The draw starts with the string hand taking an arrow from the quiver:
	-- reach back over the shoulder, pull it out, swing it onto the string.
	-- Only then does the string come back, still full at Weapons.Bow.DrawTime.
	-- Points are from the UpperTorso's centre, and turn with it.
	Fetch = {
		Reach = 0.2, -- seconds for each part
		Lift = 0.15,
		Nock = 0.2,
		Grab = Vector3.new(0.63, 1, 0.8), -- the end of the arrow in the quiver
		ArrowPoints = Vector3.new(-0.45, -0.89, 0), -- the way it points in there
		Out = Vector3.new(1.15, 2.1, 0.35), -- pulled clear, above the shoulder
		Arc = Vector3.new(0.9, 1.4, -1.3), -- bends the swing round the face
		Elbow = Vector3.new(0.8, 0.5, -0.6),
		-- Parts of the worn quiver hidden while that arrow is out.
		QuiverParts = { "Quiver_Arrow_04", "Quiver_Feather_04" },
	},

	-- The arrow sliding on as the draw starts, when no quiver is worn.
	Load = {
		Time = 0.25,
		From = Vector3.new(0.37, 0.5, 0), -- start, from its place on the string
		Overshoot = 1.6, -- back-ease strength as it clicks in
	},

	-- The string snapping past rest and ringing down.
	Release = {
		Rate = 3.2, -- swings per second
		Decay = 0.35, -- seconds for the swing to fall to a third
		LimbLag = 0.03, -- the limbs follow the string this much later
		Duration = 1.3, -- then the bow is still
	},

	-- The whole bow jumping toward the target and rocking back.
	Recoil = {
		Tip = -10, -- top toward the target
		Push = 0.19, -- toward the target
		Rate = 1.8,
		Decay = 0.35,
		StabilizerWobble = 6,
		StabilizerRate = 3,
	},

	-- Set on the held Tool by the server (server time), so every client sees
	-- every player's draw.
	DrawnAttribute = "DrawnAt",
	LoosedAttribute = "LoosedAt",
	-- A draw the server never saw loosed (cancelled) stops showing after this.
	StaleDraw = 3,
	-- The server moves the Tool's grip weld to this hand.
	GripWeld = "RightGrip",

	-- Hands. The bow hand holds the grip; the other hand stays on the string.
	-- Offsets are from the resting UpperTorso, so the aim stays put as it turns: -Z forward, +X right, +Y up.
	Hands = {
		BowHand = "LeftHand",
		BowGrip = "LeftGripAttachment", -- where the grip weld goes
		BowArm = {
			Upper = "LeftUpperArm",
			Lower = "LeftLowerArm",
			Hand = "LeftHand",
			Shoulder = "LeftShoulder",
			Elbow = "LeftElbow",
			Wrist = "LeftWrist",
			Grip = "LeftGripAttachment",
		},
		StringArm = {
			Upper = "RightUpperArm",
			Lower = "RightLowerArm",
			Hand = "RightHand",
			Shoulder = "RightShoulder",
			Elbow = "RightElbow",
			Wrist = "RightWrist",
			Grip = "RightGripAttachment",
		},
		-- Closed hands (Config.Clench.Shapes). The string hand closes this far
		-- along its way to the string, and opens on release.
		BowFist = "Grip",
		StringFist = "String",
		CloseAt = 0.6,
		-- Which way each elbow points.
		BowElbow = Vector3.new(-0.6, -1, 0),
		StringElbow = Vector3.new(0.96, 0.15, -0.29), -- from the turning chest: straight back, in line with the arrow
		-- Roblox's own tool-holding pose, which raises the string arm: stopped.
		ToolPose = "ToolNoneAnim",
		WaistJoint = "Waist", -- in the UpperTorso
		-- An R15 arm reaches about 1.65 from shoulder to grip: keep every
		-- target within it. Aim puts the full draw at the chin, beside the face.
		-- Carry: not shooting, the bow hand alone holds it, low at the left side
		-- and leaning out from the leg. The other arm is the Animator's.
		-- CarrySwing: how much of the arm's own walking swing it takes (0 to 1).
		CarrySwing = 0.55, -- more lays the bow flat and into the body on the back swing
		Carry = CFrame.new(-1.25, -0.75, -0.6)
			* CFrame.Angles(0, 0, math.rad(25))
			* CFrame.Angles(math.rad(-15), 0, 0),
		-- Side-on, the chest faces +X, so the arrow must run on that side (X > 0),
		-- in front of the chest and past the right cheek; X < 0 is behind the back.
		Aim = CFrame.new(0.9, 0.6, -2),
		-- First person, from the camera: that same aim as seen from the eyes. The
		-- left arm reaches across to it, near full stretch; the right hand is
		-- drawn back beside the camera, out of view.
		FirstAim = CFrame.new(0.85, -0.8, -2.65),
		-- The way the straight left arm runs to the bow, up from the lower left,
		-- and how much of its full length it uses.
		FirstArm = Vector3.new(0.9, 0.5, -0.9),
		FirstStretch = 0.995,
		-- The bow points where you aim, this far round from the body at most.
		MaxYaw = 75,
		MaxPitch = 65,
		LookSmooth = 0.05, -- seconds to follow the aim
		AirSmooth = 0.1, -- seconds to steady the carried bow after leaving the ground
		RootJoint = "Root", -- in the LowerTorso
		-- The string hand: free while carrying, on the string while drawing,
		-- flung back past the ear on release, then free again.
		FollowThrough = CFrame.new(0.95, 0.95, 0.9),
		-- Head while aiming: turned back to the target and tipped down along
		-- the arrow, as if sighting it.
		NeckJoint = "Neck", -- in the Head
		HeadTurn = 70, -- against the Twist
		HeadTilt = -12,
		-- After a shot: the hand flies back, the bow stays up, then lowers flat.
		-- FollowTime no longer than HoldUp: past it the chest turns under the hand.
		FollowTime = 0.3,
		HoldUp = 0.3,
		AimSmooth = 0.08, -- settle time raising the bow and drawing
		FollowSmooth = 0.05, -- the snap past the ear
		LowerSmooth = 0.35, -- lowering back to the carry
		LetGo = 0.01, -- share of the string arm at which the Animator has it back
		-- Side-on while aiming, bow shoulder to the target, so the full draw
		-- comes back across the chest instead of into it.
		Twist = -80,
		TwistTime = 0.15, -- seconds to turn
		TurnBackTime = 0.45, -- seconds to face front again
		WaitTime = 5, -- seconds to wait for a fresh character's parts
	},

	-- The Tool's Grip, used only before the IK takes over.
	ToolGrip = CFrame.new(),
}
