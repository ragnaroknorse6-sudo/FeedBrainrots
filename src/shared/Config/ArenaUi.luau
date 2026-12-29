--!strict
-- How the arena looks: the lobby, the pick screen, the fight HUD, the timing
-- bars, the camera and the placeholder effects. The rules are Config.Arena.
-- Pixels are at the HUD's reference height (UI/HudScale), distances in studs.

local rgb = Color3.fromRGB

return {
	Order = 42, -- over open windows
	Colors = {
		Back = rgb(28, 24, 62),
		Card = rgb(50, 46, 112),
		CardOff = rgb(66, 62, 92),
		Ink = rgb(245, 250, 255),
		Dim = rgb(178, 176, 214),
		Dark = rgb(20, 16, 44),
		Blue = rgb(58, 160, 240),
		Red = rgb(232, 54, 78),
		Gold = rgb(247, 196, 76),
		Hp = rgb(74, 196, 84),
		HpLow = rgb(232, 54, 78),
		Energy = rgb(72, 190, 255),
		Gauge = rgb(255, 196, 64),
		Strong = rgb(120, 230, 120),
		Weak = rgb(250, 150, 120),
		Bar = rgb(44, 42, 58),
		Tick = rgb(255, 255, 255),
		Zones = { Green = rgb(74, 204, 96), Orange = rgb(246, 134, 46), Yellow = rgb(250, 208, 70) },
		Clash = { rgb(58, 130, 240), rgb(250, 170, 40), rgb(255, 244, 200) },
	},
	LowHp = 0.3, -- share of health where the bar turns red

	Text = {
		Title = "ARENA",
		Casual = "CASUAL 1v1",
		CasualNote = "Any creatures. Nothing to lose.",
		Ranked = "RANKED 1v1",
		RankedNote = "Win rating, climb the ranks.",
		Trios = "3v3",
		Pass = "SEASON PASS",
		Soon = "Coming soon",
		Searching = "Looking for a %s match  %s",
		Busy = "Waiting for the arena  %s",
		Pick = "PICK 3 CREATURES",
		PickNote = "The first one fights first. Move around while you choose.",
		Waiting = "Waiting for %s",
		Ready = "READY",
		Go = "FIGHT!",
		Win = "VICTORY",
		Loss = "DEFEAT",
		Draw = "DRAW",
		Off = "MATCH CANCELLED",
		Defend = "TAP IN THE GREEN!",
		Attack = "TAP IN THE GREEN TO HURRY THEM!",
		Clash = "CLASH!  TAP AS HIGH AS YOU CAN",
		Perfect = "PERFECT",
		Miss = "MISS",
		Resting = "Resting",
	},

	Lobby = { Size = UDim2.fromScale(0.5, 0.62), Row = 0.3 },
	Queue = { Size = Vector2.new(420, 52), Top = 118 },

	Pick = {
		Size = Vector2.new(1080, 600),
		PhoneScale = 0.56,
		Header = 64,
		Tile = Vector2.new(140, 162),
		Gap = 10,
		SideWidth = 420,
		Row = 58,
		Footer = 96,
	},

	-- The hand of abilities: trading cards fanned along the bottom.
	Hand = {
		Card = Vector2.new(142, 196),
		Spread = 150, -- px between card middles
		Tilt = 5, -- degrees per card away from the middle
		Drop = 7, -- px lower per card away, squared
		Bottom = 34,
		Scale = 0.74,
		Lift = 18, -- a card you can use sits higher than one you can't
		Corner = UDim.new(0, 14),
		PhoneScale = 0.95,
	},
	Hud = {
		Bar = Vector2.new(350, 26),
		Top = 16,
		Side = 24,
		Meter = Vector2.new(440, 15),
		MeterBottom = 206,
		Bench = Vector2.new(68, 68),
		Touch = 60,
		Ultimate = 104,
		CountSize = 180,
		-- On a phone the hand moves left, beside the thumb buttons, with the
		-- bench and the meters above it. Offsets are from the bottom edge.
		Phone = {
			Bar = 0.78,
			Hand = Vector2.new(-85, 14),
			Meters = Vector2.new(-85, 176),
			MeterScale = 0.7,
			Bench = Vector2.new(20, 178),
			BenchScale = 0.72,
			Touch = Vector2.new(14, 10),
			TouchScale = 0.86,
			Count = 0.6,
		},
	},
	Bars = {
		Size = Vector2.new(720, 54),
		Clash = Vector2.new(720, 72),
		Tick = 8,
		Results = 34,
	},
	-- The ring that closes on your creature as an attack comes in.
	Cue = { Size = 9, From = 3.2, Thickness = 5 },

	Keys = {
		Cards = { Enum.KeyCode.One, Enum.KeyCode.Two, Enum.KeyCode.Three, Enum.KeyCode.Four },
		Forward = Enum.KeyCode.W,
		Back = Enum.KeyCode.S,
		Left = Enum.KeyCode.A,
		Right = Enum.KeyCode.D,
		Counter = Enum.KeyCode.F,
		Charge = Enum.KeyCode.Space,
		Ultimate = Enum.KeyCode.R,
		SwapOne = Enum.KeyCode.Q,
		SwapTwo = Enum.KeyCode.E,
		Priority = 5000, -- over every other shortcut while fighting
	},

	Camera = {
		Back = 25,
		Up = 14,
		Side = 11,
		LookUp = -5,
		LookShare = 0.6, -- of the way to the foe
		Fov = 62,
		UltimateFov = 48,
		Smooth = 7, -- higher follows faster
		HitShake = 0.5,
		ShakeSeconds = 0.25,
	},

	Scene = {
		Range = 600, -- farther away nothing is drawn
		Near = 20, -- each creature steps in this far, unless they stand apart
		MoveSmooth = 6,
		LungeGap = 11, -- studs left between them
		LungeShare = 0.35, -- of the windup, for the leap itself
		LungeHop = 5,
		LungeBack = 0.3,
		PullBack = 3,
		StepStuds = 9,
		StepSeconds = 0.45,
		Bob = 0.35,
		BobSpeed = 2.2,
		HitPush = 2.5,
		HitSeconds = 0.3,
		DropHeight = 70,
		DropSeconds = 0.55,
		FallSeconds = 0.9,
		LaunchSeconds = 1.8,
		LaunchSpeed = Vector3.new(0, 90, 130), -- x unused, up, away from the foe
		LaunchSpin = 14,
		BallSize = 4,
		BurstSize = 11,
		BurstSeconds = 0.35,
		WaveSize = 30,
		PillarSize = Vector3.new(140, 14, 14), -- a cylinder: height first
		PillarSeconds = 1,
		UltimateTint = rgb(190, 180, 245),
		UltimateDim = -0.05,
		NumberSeconds = 1,
		NumberRise = 6,
		NumberSize = 34,
		BigNumberSize = 54,
		TextUp = 9,
	},
}
