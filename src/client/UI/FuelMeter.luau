--!strict
-- The jetpack's fuel: a level bar with a rocket badge and a level tag. Red
-- when low, green, blue, then gold when full. On the right, bottom on a PC and
-- over the jetpack button on phones, while a jetpack is worn.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local Config = require(ReplicatedStorage.Shared.Config)
local Art = require(script.Parent.Art)
local HudScale = require(script.Parent.HudScale)
local Icon = require(script.Parent.Icon)
local Kit = require(script.Parent.Kit)
local Meters = require(script.Parent.Meters)
local Motion = require(script.Parent.Motion)
local Skin = require(script.Parent.Skin)

local LOOK = Config.Jetpack.Hud
local STATES = LOOK.States
local MIDDLE = Vector2.new(0.5, 0.5)
local WHITE = Color3.new(1, 1, 1)

export type FuelMeter = {
	show: (self: FuelMeter, visible: boolean, fuel: number, tier: number) -> (),
	burn: (self: FuelMeter, on: boolean) -> (),
}

type State = typeof(STATES[1])

local FuelMeter = {}

local function scaler(parent: Instance): UIScale
	local made = Instance.new("UIScale")
	made.Parent = parent
	return made
end

-- A tween that goes there and back until it is cancelled.
local function pulse(piece: Instance, seconds: number, goal: { [string]: any }): Tween
	return TweenService:Create(
		piece,
		TweenInfo.new(seconds, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
		goal
	)
end

local function stateFor(fuel: number): State
	for _, state in STATES do
		if fuel <= state.upTo then
			return state
		end
	end
	return STATES[#STATES]
end

function FuelMeter.new(parent: Instance): FuelMeter
	local holder = Kit.frame(parent, UDim2.fromOffset(LOOK.Size.X, LOOK.Size.Y))
	holder.Name = "Fuel"
	holder.Visible = false
	local size = scaler(holder)

	-- The bar, from back to front: glow, frame, glass, fuel, badge.
	local frame = Kit.frame(
		holder,
		UDim2.fromOffset(LOOK.Bar.Width, LOOK.Bar.Height),
		WHITE,
		UDim.new(0, LOOK.Corner)
	)
	frame.Name = "Bar"
	frame.Position = UDim2.fromOffset(LOOK.Bar.Min.X, LOOK.Bar.Min.Y)
	Skin.border(frame, LOOK.Edge)
	Skin.shade(frame)
	local halo = Instance.new("UIShadow")
	halo.BlurRadius = UDim.new(0, LOOK.GlowBlur)
	halo.Spread = UDim2.fromOffset(LOOK.GlowSpread, LOOK.GlowSpread)
	halo.Offset = UDim2.new()
	halo.Transparency = LOOK.GlowRest
	halo.Parent = frame
	local inset = LOOK.Border
	local inner = UDim.new(0, LOOK.Corner - inset)
	local glass = Kit.frame(frame, UDim2.new(1, -inset * 2, 1, -inset * 2), LOOK.Glass, inner)
	glass.Position = UDim2.fromOffset(inset, inset)
	local glassEdge = Instance.new("UIStroke")
	glassEdge.Color = LOOK.Edge
	glassEdge.Thickness = 2
	glassEdge.Parent = glass

	-- The part of the glass right of the badge, which the fuel fills.
	local hidden = LOOK.Badge - LOOK.Bar.Min.X - inset - 6
	local room = Kit.frame(glass, UDim2.new(1, -hidden, 1, 0))
	room.Name = "Room"
	room.Position = UDim2.fromOffset(hidden, 0)
	local level = Kit.frame(room, UDim2.fromScale(0, 1), WHITE, inner)
	level.Name = "Level"
	local colors = Instance.new("UIGradient")
	colors.Rotation = 90
	colors.Parent = level
	-- The end behind the badge is square, so a low level has no gap there.
	local start = Kit.frame(level, UDim2.fromScale(0.5, 1), WHITE, UDim.new())
	local startColors = colors:Clone()
	startColors.Parent = start
	local shine = Kit.frame(level, UDim2.new(1, -14, 0, 6), WHITE)
	shine.BackgroundTransparency = 0.6
	shine.Position = UDim2.fromOffset(6, 5)
	shine.ZIndex = 2
	local surface = Kit.frame(level, UDim2.new(0, LOOK.Surface, 0.6, 0), WHITE)
	surface.AnchorPoint = Vector2.new(1, 0.5)
	surface.Position = UDim2.new(1, -3, 0.5, 0)
	surface.ZIndex = 2
	for index = 1, LOOK.Notches do
		local long = index % LOOK.LongNotch == 0
		local notch = Kit.frame(room, UDim2.new(0, 2, if long then 0.45 else 0.25, 0))
		notch.BackgroundColor3 = LOOK.NotchColor
		notch.BackgroundTransparency = 0.5
		notch.AnchorPoint = Vector2.new(0.5, 1)
		notch.Position = UDim2.new(index / (LOOK.Notches + 1), 0, 1, -2)
		notch.ZIndex = 3
	end
	local sparkles = Kit.frame(room, UDim2.fromScale(1, 1))
	sparkles.ZIndex = 4
	sparkles.Visible = false
	local twinkles: { Tween } = {}
	for index, spark in LOOK.Sparkles do
		local made = Icon.new("sparkle", UDim2.fromOffset(spark.size, spark.size), sparkles)
		made.AnchorPoint = MIDDLE
		made.Position = UDim2.fromScale(spark.x, spark.y)
		local small = scaler(made)
		small.Scale = 0.2
		twinkles[index] = pulse(small, spark.seconds, { Scale = 1 })
	end
	local percent = Meters.label(room, UDim2.fromScale(1, 1), LOOK.TextSize)
	percent.ZIndex = 5

	local badge = Art.new("Rocket", UDim2.fromOffset(LOOK.Badge, LOOK.Badge), holder)
	badge.AnchorPoint = MIDDLE
	badge.Position = UDim2.fromOffset(LOOK.Badge / 2, LOOK.Size.Y - LOOK.Badge / 2)
	badge.ZIndex = 6
	local beat = pulse(scaler(badge), LOOK.BurnSeconds, { Scale = LOOK.BurnScale })

	local tag = Kit.frame(holder, UDim2.fromOffset(LOOK.Tag.Width, LOOK.Tag.Height), LOOK.TagColor)
	tag.Name = "Tag"
	tag.Position = UDim2.fromOffset(LOOK.Tag.Min.X, LOOK.Tag.Min.Y)
	tag.ZIndex = 7
	Skin.border(tag, LOOK.Edge)
	Skin.shade(tag)
	local star = Icon.new("star", UDim2.fromOffset(LOOK.Star, LOOK.Star), tag)
	local warning = Icon.new("warn", UDim2.fromOffset(LOOK.Star, LOOK.Star), tag)
	for _, icon in { star, warning } do
		icon.AnchorPoint = MIDDLE
		icon.Position = UDim2.new(0, 10, 0.5, -1)
	end
	local tagText = Kit.label(
		tag,
		UDim2.fromOffset(28, 5),
		UDim2.new(1, -38, 1, -10),
		LOOK.TagSize,
		LOOK.TagText,
		Config.Hud.TitleFont
	)
	tagText.TextXAlignment = Enum.TextXAlignment.Center
	local haloPulse = pulse(halo, LOOK.AlarmSeconds, { Transparency = LOOK.GlowBright })

	local shownPercent, shownTier = -1, -1
	local state: State? = nil
	local shown = false

	local function run(tween: Tween, on: boolean)
		if on and Motion.on() then
			tween:Play()
		else
			tween:Cancel()
		end
	end
	local function paint(now: State)
		frame.BackgroundColor3 = now.frame
		colors.Color = ColorSequence.new(now.top, now.bottom)
		startColors.Color = colors.Color
		surface.BackgroundColor3 = now.surface
		halo.Color = now.surface
		halo.Enabled = now.glows
		star.Visible = not now.warns
		warning.Visible = now.warns
		sparkles.Visible = now.full
	end
	local function animate()
		local now = state
		for _, tween in twinkles do
			run(tween, shown and now ~= nil and now.full)
		end
		run(haloPulse, shown and now ~= nil and now.glows)
	end

	HudScale.observe(function(compact: boolean, scale: number)
		size.Scale = scale * (if compact then LOOK.PhoneScale else LOOK.Scale)
		holder.AnchorPoint = Vector2.new(1, 1)
		holder.Position = if compact
			then UDim2.new(1, -LOOK.PhoneRight, 1, -LOOK.PhoneAbove)
			else UDim2.new(1, -LOOK.Right * scale, 1, -LOOK.Bottom * scale)
	end)

	return {
		show = function(_self: FuelMeter, visible: boolean, fuel: number, tier: number)
			local part = math.clamp(fuel, 0, 1)
			local now = stateFor(part)
			local changed = visible ~= shown or now ~= state
			if visible and not shown and Motion.on() then
				-- Pops into place.
				local home = size.Scale
				size.Scale = home * LOOK.EnterFrom
				TweenService:Create(
					size,
					TweenInfo.new(
						LOOK.EnterSeconds,
						Enum.EasingStyle.Back,
						Enum.EasingDirection.Out
					),
					{ Scale = home }
				):Play()
			end
			shown = visible
			holder.Visible = visible
			if now ~= state or tier ~= shownTier then
				state, shownTier = now, tier
				paint(now)
				tagText.Text = (string.gsub(now.tag, "%%d", tostring(tier)))
			end
			if changed then
				animate()
			end
			local whole = math.ceil(part * 100)
			if whole ~= shownPercent then
				shownPercent = whole
				percent.Text = `{whole}%`
				local info = TweenInfo.new(LOOK.FillSeconds, Enum.EasingStyle.Linear)
				TweenService:Create(level, info, { Size = UDim2.fromScale(part, 1) }):Play()
				level.Visible = part > 0
			end
		end,
		burn = function(_self: FuelMeter, on: boolean)
			run(beat, on)
		end,
	}
end

return FuelMeter
