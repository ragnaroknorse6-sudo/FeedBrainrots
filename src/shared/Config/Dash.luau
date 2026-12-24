--!strict
-- Dash (step 3.6b): a short burst forward on Q, a gamepad button or a touch
-- button, with a cooldown, so chases feel fun. The client moves its own body
-- at once; the server checks the cooldown and only then lets the speed check
-- ignore the burst. Server: DashService. Client: DashController. Placeholder
-- numbers to tune.

return {
	Enabled = false, -- switched off for now; Config.Sprint has its button spot

	Speed = 70, -- studs per second during the burst (flat)
	Seconds = 0.25, -- burst length
	Cooldown = 6,
	CooldownSlack = 0.3, -- the server accepts a dash this much early (lag)
	ExemptSeconds = 1, -- the speed check allows BurstSpeed this long after an accepted dash
	AllowWhileCarrying = false, -- thieves and capsule carriers can't dash

	ReadyAttribute = "DashReadyAt", -- on the player: server time the next dash is allowed

	Rate = 2, -- Dash intents per second
	Burst = 3,

	Input = {
		KeyCode = Enum.KeyCode.Q,
		GamepadKeyCode = Enum.KeyCode.ButtonY,
	},

	Hud = {
		ButtonPosition = UDim2.new(1, -250, 1, -110),
		ButtonScale = 0.11, -- of the screen height
		DisplayOrder = 3,
		RefreshSeconds = 0.25, -- cooldown number refresh
	},
}
