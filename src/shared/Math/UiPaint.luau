--!strict
-- What a colour of the Classic UI becomes in another style (Config.UiStyles).
-- Pure, so any new piece built with the usual colours is styled too.

local UiStyles = require(script.Parent.Parent.Config.UiStyles)

local ROLES = UiStyles.Roles

export type Look = UiStyles.Look

local HUES: { { name: string, hue: number } } = {
	{ name = "Red", hue = 350 },
	{ name = "Orange", hue = 24 },
	{ name = "Gold", hue = 41 },
	{ name = "Green", hue = 137 },
	{ name = "Teal", hue = 181 },
	{ name = "Blue", hue = 212 },
	{ name = "Indigo", hue = 240 },
	{ name = "Purple", hue = 268 },
	{ name = "Pink", hue = 327 },
}

local UiPaint = {}

-- "deep", "panel", "soft", "muted", "keep" or the name of an accent.
function UiPaint.role(color: Color3): string
	local h, s, v = color:ToHSV()
	local hue = h * 360
	local violet = hue >= ROLES.SurfaceHue.X and hue <= ROLES.SurfaceHue.Y
	if s < ROLES.GreySaturation then
		return "keep"
	elseif violet and s < ROLES.MutedSaturation and v < ROLES.MutedValue then
		return "muted"
	elseif s < ROLES.PastelSaturation and v > ROLES.PastelValue then
		return "keep"
	elseif violet and v < ROLES.DeepValue then
		return "deep"
	elseif
		violet
		and s >= ROLES.SurfaceSaturation.X
		and s < ROLES.SurfaceSaturation.Y
		and v < ROLES.SurfaceValue
	then
		return if v < ROLES.SoftValue then "panel" else "soft"
	end
	local best, distance = "Red", math.huge
	for _, entry in HUES do
		local away = math.abs(hue - entry.hue)
		away = math.min(away, 360 - away)
		if away < distance then
			best, distance = entry.name, away
		end
	end
	return best
end

function UiPaint.back(color: Color3, look: Look): Color3
	local role = UiPaint.role(color)
	if role == "keep" then
		return color
	end
	local surface = (look :: any)[role]
	if surface then
		return surface
	end
	local accent: Color3 = (look.accents :: any)[role]
	local _, _, was = color:ToHSV()
	local h, s, v = accent:ToHSV()
	local shade = math.clamp(was / ROLES.FullValue, ROLES.Shade.X, ROLES.Shade.Y)
	return Color3.fromHSV(h, s, math.min(v * shade, 1))
end

function UiPaint.luminance(color: Color3): number
	return color.R * 0.299 + color.G * 0.587 + color.B * 0.114
end

function UiPaint.isLight(color: Color3, look: Look): boolean
	return UiPaint.luminance(color) >= (look.lightFrom or ROLES.LightFrom)
end

-- `back` is the styled colour behind the text; nil over the world.
function UiPaint.text(color: Color3, look: Look, back: Color3?): Color3
	local h, s, v = color:ToHSV()
	local onLight = back ~= nil and UiPaint.isLight(back, look)
	if s < ROLES.PaleText or v < ROLES.TextOnLight then
		return if onLight then look.ink else look.light
	elseif onLight then
		return Color3.fromHSV(h, math.max(s, 0.8), math.min(v, ROLES.TextOnLight))
	end
	return color
end

return UiPaint
