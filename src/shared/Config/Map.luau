--!strict
-- The minimap, the big map and the guide. Positions are studs, X and Z, read
-- from the six-arena world of 2026-12-24. The picture is made from
-- Config.IslandLayout and the plot sockets by assets/ui/calm/gen.js: redo it if
-- an island or a plot moves.

export type Place = {
	id: string,
	name: string,
	text: string?,
	icon: string, -- Config.Hud.Icons
	position: Vector2,
	ridge: number?, -- its bubble machine shows a countdown
	zoom: number?, -- hidden while the map is zoomed out further than this
}

return {
	-- Four tiles: top left, top right, bottom left, bottom right.
	Images = { 125390593281438, 97252671570404, 101712703534650, 137453702552916 },
	Centre = Vector2.new(0, 326), -- the picture's middle
	Span = 5600, -- studs across the picture
	SkyColor = Color3.fromRGB(191, 230, 241),

	Places = {
		{
			id = "Hub",
			name = "Hub",
			text = "Launch pads and treadmills",
			icon = "hub",
			position = Vector2.new(0, 0),
		},
		{
			id = "Spin",
			name = "Spin stage",
			text = "The big wheel",
			icon = "spin",
			position = Vector2.new(0, 129),
			zoom = 0.3,
		},
		{
			id = "Bubbles1",
			name = "Bubble machine 1",
			icon = "bub",
			position = Vector2.new(0, -1524),
			ridge = 1,
		},
		{
			id = "Bubbles2",
			name = "Bubble machine 2",
			icon = "bub",
			position = Vector2.new(-1603, 1252),
			ridge = 2,
		},
		{
			id = "Bubbles3",
			name = "Bubble machine 3",
			icon = "bub",
			position = Vector2.new(1603, 1252),
			ridge = 3,
		},
		{
			id = "Bubbles4",
			name = "Bubble machine 4",
			icon = "bub",
			position = Vector2.new(-1604, -600),
			ridge = 4,
		},
		{
			id = "Bubbles5",
			name = "Bubble machine 5",
			icon = "bub",
			position = Vector2.new(1, 2176),
			ridge = 5,
		},
		{
			id = "Bubbles6",
			name = "Bubble machine 6",
			icon = "bub",
			position = Vector2.new(1603, -600),
			ridge = 6,
		},
		{
			id = "Waterpark",
			name = "Waterpark",
			text = "Slides, falls and a lake",
			icon = "slide",
			position = Vector2.new(0, 652),
		},
		{
			id = "DuelArena",
			name = "Duel arena",
			text = "A big floor, stands and fountains",
			icon = "trophy",
			position = Vector2.new(-692, 728),
		},
		{
			id = "Secret1",
			name = "Secret island",
			text = "Something rare may hide here",
			icon = "what",
			position = Vector2.new(-531, -300),
		},
		{
			id = "Secret2",
			name = "Secret island",
			text = "Something rare may hide here",
			icon = "what",
			position = Vector2.new(540, 1000),
		},
		{
			id = "Secret3",
			name = "Secret island",
			text = "Something rare may hide here",
			icon = "what",
			position = Vector2.new(531, -300),
		},
	} :: { Place },
	HomeName = "My base",
	HomeText = "Your creatures live here",
	PinName = "Pin",
	PinText = "Dropped by you",

	-- Which island a point is on: within the radius of its middle. Height is
	-- where its ground is.
	Islands = {
		{ position = Vector2.new(0, 0), radius = 250, height = 0 },
		{ position = Vector2.new(0, -1524), radius = 770, height = 35 },
		{ position = Vector2.new(-1603, 1252), radius = 770, height = -35 },
		{ position = Vector2.new(1603, 1252), radius = 770, height = 15 },
		{ position = Vector2.new(-1604, -600), radius = 770, height = -21 },
		{ position = Vector2.new(1, 2176), radius = 770, height = 25 },
		{ position = Vector2.new(1603, -600), radius = 770, height = 43 },
		{ position = Vector2.new(-531, -300), radius = 260, height = 127 },
		{ position = Vector2.new(540, 1000), radius = 280, height = 93 },
		{ position = Vector2.new(531, -300), radius = 260, height = 177 },
		{ position = Vector2.new(0, 652), radius = 330, height = 44 },
		{ position = Vector2.new(-692, 728), radius = 240, height = 45 },
	},

	-- The big map's compass; the minimap has only the N. North is always up.
	Compass = {
		Size = 17,
		NorthScale = 1.35,
		Big = 84,
		BigPosition = UDim2.new(0, 34, 1, -34),
		Letters = {
			{ text = "N", at = UDim2.fromScale(0.5, 0) },
			{ text = "E", at = UDim2.fromScale(1, 0.5) },
			{ text = "S", at = UDim2.fromScale(0.5, 1) },
			{ text = "W", at = UDim2.fromScale(0, 0.5) },
		},
	},
	Mini = {
		-- Zoom buttons on the ring (not on phones: too small to tap).
		ZoomSize = 26,
		ZoomCorner = UDim.new(0, 8),
		ZoomIn = UDim2.fromScale(0.95, 0.8),
		ZoomOut = UDim2.fromScale(0.8, 0.95),
		ZoomStep = 1.35,
		ZoomMin = 0.55,
		ZoomMax = 2.5,
		Caption = "%s\nGPS: %d, %d", -- nearest place, studs east and south
		CaptionSeconds = 0.5,
		CaptionSize = 14,
		CaptionGap = 12,
		SignGap = 10, -- to the guide's sign below
		Size = 176,
		PhoneSize = 92,
		-- From the screen's edge, scaled: room for N and the zoom buttons.
		Offset = Vector2.new(20, 22),
		PhoneOffset = Vector2.new(14, 14),
		Span = 1550, -- studs across it
		Border = 3,
		Marker = 20,
		Arrow = 20,
		EdgePadding = 13,
		RefreshSeconds = 1 / 20,
		Order = 3,
	},
	Big = {
		Key = Enum.KeyCode.M,
		GamepadKey = Enum.KeyCode.DPadRight,
		Size = UDim2.new(1, -120, 1, -96),
		PhoneSize = UDim2.new(1, -40, 1, -20),
		Corner = UDim.new(0, 30),
		Order = 19,
		Title = "Sky Islands",
		StartScale = 0.24, -- pixels per stud
		MinScale = 0.12,
		MaxScale = 0.9,
		WheelStep = 1.18,
		ButtonStep = 1.4,
		ButtonGap = 20, -- px from the edges to the corner buttons
		Marker = 42,
		TapPixels = 8, -- a press that moves further is a drag
		TapRadius = 34,
		NowText = "Bubbles now!",
		NextText = "Next bubbles in %s",
		GuideText = "Guide me",
	},
	-- Which way to go (UI/Pointer). The first with a target is shown. Pictures by
	-- assets/ui/pointer/render.js.
	Pointer = {
		Priority = { "Guide", "Tutorial" },
		HideStuds = 9, -- this near the target the arrow would only spin
		HideHeight = 25, -- unless the target is this far above or below
		Images = {
			Arrow = 94035411484059,
			Streaks = 135978371889335,
			Pin = 112131617591962, -- also Config.Pictures.Items.pin
			Ring = 86144293256261,
		},
		-- Above your head, in third person. Sizes in studs.
		Arrow = {
			Size = 2.6, -- of the streak picture
			Pixels = 512,
			Scale = Vector3.new(0.8, 0.5, 1), -- of the model: 1.8 wide, 0.8 thick, 2.1 long
			BodyMesh = 88357615428975,
			BodyTexture = 116475552949802,
			BodyTint = Vector3.new(1, 1, 1), -- above 1 brightens the paint
			InkMesh = 117357165702343, -- the dark outline
			InkColor = Color3.fromRGB(28, 20, 66),
			Height = 5.2, -- from the middle of your body
			Lean = 32, -- degrees its whole space tips to the camera, so its face shows
			SlopeGain = 3, -- how much steeper than the real slope it points
			MaxSlope = 80, -- degrees
			FaceCamera = 0.35, -- how far its face rolls to the camera
			LungeStuds = 0.45,
			LungesPerSecond = 1.4,
			StreakBack = 0.78, -- behind the arrow, as a share of its size
			StreaksPerSecond = 1.4,
			StreakTravel = 0.3,
		},
		-- Over the target. Shares are of the billboard.
		Pin = {
			Size = UDim2.fromOffset(76, 76),
			Share = 0.7,
			Ground = 0.84,
			HopShare = 0.13,
			HopsPerSecond = 1.2,
			RingFrom = 0.25,
			RingTo = 0.95,
		},
		-- On the right side of the minimap, in first person. Offsets are from
		-- the top right of the screen.
		Cue = {
			Size = 52,
			PhoneScale = 0.75,
			Offset = Vector2.new(6, 64),
			PhoneOffset = Vector2.new(4, 38),
			Color = Color3.fromRGB(40, 34, 96),
			RimColor = Color3.fromRGB(53, 195, 255),
			Needle = 0.8, -- share of the badge
			HeightFrom = 15, -- studs above or below you before the badge says so
			HeightStep = 5,
			HeightText = 13,
			HeightColor = Color3.fromRGB(255, 226, 92),
			UpText = "▲ %d",
			DownText = "▼ %d",
		},
	},
	Guide = {
		ArriveStuds = 60,
		ArriveHeight = 60, -- fly over it and you still have to come down
		GroundSearch = 120, -- studs above and below an island's height
		GroundLayers = 8, -- roofs and trees it looks through
		SeaHeight = 0, -- off the islands
		PadRange = 900, -- studs to a launch pad that counts as near
		PadHeight = 60, -- studs above or below you; the floating pads don't count
		RefreshSeconds = 0.2,
		PadText = "Use a launch pad",
		StudsText = "%d studs",
		DoneText = "You made it!",
		DoneSeconds = 2.5,
	},
}
