--!strict
-- Tuning for button and panel animations (client/UI/ButtonFx.luau).
-- Scales are multipliers of the button's own size; times are seconds.

return {
	-- A quick touch on the world (shoot, open a creature's card).
	WorldTap = {
		Seconds = 0.35, -- longer is a hold
		SlidePixels = 14, -- further is a drag
	},
	Hover = { Scale = 1.06, Time = 0.12, Tilt = 2 },
	Press = { Scale = 0.9, Time = 0.06, Drop = 0.04 },
	Release = { Scale = 1.0, Time = 0.28, Overshoot = 1.15 },
	Idle = {
		-- Gentle breathing for buttons that should draw the eye (BUY, SPIN, FEED).
		Scale = 0.035,
		Period = 1.4,
	},
	Pop = { From = 0.6, Overshoot = 1.12, Time = 0.35 },
	Shake = { Angle = 8, Time = 0.35, Cycles = 3 },
	Panel = { OpenFrom = 0.82, OpenTime = 0.32, CloseTime = 0.16 },
	Cooldown = { Debounce = 0.15 },
}
