--!strict
-- Sprint: run faster while Shift (or the left stick button) is held; the touch
-- button switches it on and off. The client only says "on" or "off"; the
-- server sets the speed. Server: SpeedService. Client: SprintController.
-- Placeholder numbers to tune.

return {
	Factor = 1.4, -- walk speed x this, on top of tier and boosts (may pass Speed.Ladder.Cap)
	AllowWhileCarrying = false, -- thieves and capsule carriers can't sprint

	Attribute = "Sprinting", -- on the player: true while the server has sprint on

	-- Stamina is a share of a full bar, 0 to 1. The server drains and refills it.
	Stamina = {
		Attribute = "Stamina", -- on the player
		DrainSeconds = 8, -- of running from full to empty
		RegenSeconds = 6, -- from empty to full
		RegenDelay = 1, -- after sprinting, before it refills
		MinToStart = 0.2, -- needed to start a sprint
		MovingSpeed = 2, -- studs per second; standing still drains nothing
		TickSeconds = 0.1,
	},

	Bar = {
		Size = UDim2.fromOffset(180, 12),
		Above = 36, -- px over the item bar and the hype bar
		Back = Color3.fromRGB(47, 82, 108),
		Fill = Color3.fromRGB(110, 230, 140),
		Low = Color3.fromRGB(255, 176, 0),
		Edge = Color3.fromRGB(31, 23, 72),
		Corner = UDim.new(0, 6),
		FillSeconds = 0.1,
	},

	Rate = 8, -- Sprint intents per second
	Burst = 8,
	SendGap = 0.2, -- the client sends at most one change per this many seconds

	-- Roblox's shift lock uses Shift too, so default.project.json turns it off
	-- (StarterPlayer.EnableMouseLockOption); scripts may not set it.
	Input = {
		KeyCode = Enum.KeyCode.LeftShift,
		GamepadKeyCode = Enum.KeyCode.ButtonL3,
	},

	Hud = {
		ButtonPosition = UDim2.new(1, -250, 1, -110),
		ButtonScale = 0.11, -- of the screen height
		DisplayOrder = 3,
		Icon = "dash",
		OffTransparency = 0.5, -- of the icon while not sprinting
	},
}
