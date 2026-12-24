--!strict
-- Sky raids (steps X1, 2.9a-e, 7.1d): a thief holds E on another player's
-- creature, carries it slowly (60% speed, or more with Carry Speed), and delivers it to their own collect pad
-- before the timer runs out. Falling, dying, leaving, the owner touching the
-- thief, or the timer, send it home. Server: StealService. Client:
-- StealController. All numbers are placeholders to tune.

return {
	HoldSeconds = 1.5, -- the hold on the shield bubble
	HoldSlack = 0.3, -- the server accepts a hold this much shorter (lag)
	Range = 12, -- studs from the creature to start a hold
	ServerMargin = 8, -- extra studs the server allows for latency
	-- How long the thief has before the creature goes home: longer the further
	-- their own collect pad is. Bases are 350 to 540 studs apart and a slowed new
	-- player walks 9.6 studs a second, on a path about 1.22 times the straight line.
	CarryTime = {
		SecondsPerStud = 0.15, -- of straight distance
		Min = 25,
		Max = 120, -- bases further away need speed tiers or a jetpack
		Text = "Get it to your collect pad in %d seconds!",
	},
	TouchReturnRange = 6, -- the owner this close to the thief takes it back

	-- Safeguards.
	NewPlayerProtectSeconds = 600, -- played time with no raids on your plot
	-- A player's only creature can't be taken if it is one of these, so nobody
	-- is left with no income. A rarer one still can.
	LastSafeRarities = { Common = true, Uncommon = true } :: { [string]: boolean },
	SecretProtectSeconds = 300, -- a new Secret creature can't be taken
	VictimCooldown = 120, -- seconds before the same plot can be raided again
	ThiefCooldown = 20, -- seconds between a thief's raids

	-- Names the server and client share.
	CarryKind = "Creature", -- Config.Carry.Attribute value while carrying one
	ProtectedAttribute = "ProtectedUntil", -- on the plot, server time
	LockedAttribute = "RaidLocked", -- on the plot, true while locked (2.10)
	CreatureAttribute = "CarryCreature", -- on the thief's character: creature id
	SlowAttribute = "CarrySlow", -- on the thief's character: the creature's meal slows them
	Highlight = Color3.fromRGB(255, 50, 50),

	-- The carried creature rides above the thief's head.
	HeadGap = 0.5, -- studs between the top of the head and its lowest point
	MaxCarryScale = 1.3, -- a bigger one shrinks to this while carried, or it hides the view
	Beacon = {
		Height = 300,
		Width = 1.2,
		Color = Color3.fromRGB(255, 60, 60),
		Transparency = 0.5,
	},

	-- StealIntent messages per player (begin and complete).
	Rate = 4,
	Burst = 6,

	-- The owner's alert.
	-- The victim's alarm (4.6c), until the steal ends.
	Alert = {
		Sound = "StealSiren", -- Config.Sounds
		FlashColor = Color3.fromRGB(255, 0, 0),
		EdgeTransparency = 0.25, -- at the peak of a pulse
		EdgeDepth = 0.16, -- of the screen
		PulseSeconds = 0.8,
		MessagePosition = UDim2.fromScale(0.5, 0.36), -- under the timers at the top
		MessageSize = UDim2.fromOffset(420, 40),
		MessageStroke = Color3.fromRGB(170, 0, 0),
		ArrowOffset = Vector3.new(0, 0.4, -9), -- studs from the camera
		ArrowSize = Vector3.new(1.4, 0.25, 2.2), -- width, thickness, length
		ArrowMinDistance = 4, -- hidden when the thief is on top of it
		GraceSeconds = 1.5, -- for the thief's carry attribute to arrive
		MaxSeconds = 125, -- backstop, past CarryTime.Max
		DisplayOrder = 25, -- over open panels
	},

	Prompt = {
		ActionText = "Steal",
		KeyboardKeyCode = Enum.KeyCode.E,
		GamepadKeyCode = Enum.KeyCode.ButtonX,
		RootName = "StealPrompt",
	},
}
