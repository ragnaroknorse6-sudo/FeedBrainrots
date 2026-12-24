--!strict
-- Sprint: run faster while Shift (or the left stick button) is held; the touch
-- button switches it on and off. The client only says "on" or "off"; the
-- server sets the speed. Server: SpeedService. Client: SprintController.
-- Placeholder numbers to tune.

return {
	Factor = 1.4, -- walk speed x this, on top of tier and boosts (may pass Speed.Ladder.Cap)
	AllowWhileCarrying = false, -- thieves and capsule carriers can't sprint

	Attribute = "Sprinting", -- on the player: true while the server has sprint on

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
