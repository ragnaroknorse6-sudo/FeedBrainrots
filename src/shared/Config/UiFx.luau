--!strict
-- Tuning for button and panel animations (client/UI/ButtonFx.luau).
-- Scales are multipliers of the button's own size; times are seconds.

return {
	-- A quick touch on the world (shoot, open a creature's card).
	WorldTap = {
		Seconds = 0.35, -- longer is a hold
		SlidePixels = 14, -- further is a drag
	},
	PromptRedrawSeconds = 0.5, -- longest a prompt may stay hidden while it is redrawn
	Hover = { Scale = 1.06, Time = 0.12 },
	-- The lip under a raised button; pressed, the button sinks onto it.
	Raise = {
		Depth = 6, -- px
		Pressed = 1, -- px of lip left while pressed
		Shade = 0.5, -- how much darker than the button the lip is
		DownTime = 0.05,
		UpTime = 0.16,
		Hold = 0.09, -- shortest press shown, so a quick tap is seen too
	},
	Press = { Scale = 0.96, Time = 0.06, Drop = 0.04 },
	Release = { Scale = 1.0, Time = 0.28, Overshoot = 1.15 },
	Idle = {
		-- Gentle breathing for buttons that should draw the eye (BUY, SPIN, FEED).
		Scale = 0.035,
		Period = 1.4,
	},
	Pop = { From = 0.6, Overshoot = 1.12, Time = 0.35 },
	Shake = { Scale = 0.06, Time = 0.3, Cycles = 2 }, -- a "no": quick squeezes
	-- Icons that pop in one after the other as a window opens.
	Cascade = { From = 0.3, Time = 0.3, Step = 0.025, Hover = 1.14 },
	-- A light that runs over the buttons to press.
	Shine = { Time = 0.7, Wait = 1.6, Transparency = 0.45, Width = 0.18, Tilt = 20 },
	-- Sparkles from a press or a gain (UI/Burst). Pixels.
	Burst = {
		Count = 6,
		Pool = 36,
		Size = 22,
		Reach = 34,
		MaxReach = 90,
		Beyond = 14,
		Seconds = 0.45,
		Turn = 90,
		Order = 60,
	},
	Panel = { OpenFrom = 0.82, OpenTime = 0.32, CloseTime = 0.16 },
	Cooldown = { Debounce = 0.15 },
}
