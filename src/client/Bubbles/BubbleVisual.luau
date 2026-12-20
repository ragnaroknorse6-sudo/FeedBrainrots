--!strict
-- Builds and poses one bubble on the client. Works for any creature model
-- with no per-creature code:
--
-- * The creature model (or a placeholder block if it has none) is cloned,
--   scripts are removed, it is scaled so its largest side is
--   Look.CreatureFill x the shell diameter, centred, anchored and made
--   non-colliding, non-touching and non-queryable. It bobs and turns slowly.
-- * The shell is a transparent sphere in the creature's bubble skin (tint,
--   pattern, glow colour, sparkle, wobble), with a white specular highlight
--   and a sparkle ParticleEmitter. Its size, glow strength and timing come
--   from BubbleSpec.flight, which is the same for every rarity.
--
-- Everything is anchored and posed with one BulkMoveTo per frame by the
-- caller: write() appends this bubble's parts and CFrames to shared arrays.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local BubbleSpec = require(ReplicatedStorage.Shared.Math.BubbleSpec)
local Config = require(ReplicatedStorage.Shared.Config)
local CreatureVisuals = require(ReplicatedStorage.Shared.CreatureVisuals)
local Types = require(ReplicatedStorage.Shared.Types)

type BubbleSkin = Types.BubbleSkin

-- What each part follows when posed.
local GROUP_SHELL = 1 -- shell and pattern: wobble with the skin
local GROUP_STILL = 2 -- highlight: follows the centre only
local GROUP_CREATURE = 3 -- creature: bobs and turns

export type Visual = {
	model: Model,
	parts: { BasePart },
	offsets: { CFrame },
	groups: { number },
	-- What fade() turns down, with each one's starting value.
	lights: { PointLight },
	brightness: { number },
	emitters: { ParticleEmitter },
	decals: { Decal },
	decalBase: { number },
	diameter: number,
	wobble: {
		tiltDegrees: number,
		tiltAxis: string,
		period: number,
		spinDegreesPerSecond: number,
		bounce: number,
	},
	wobblePhase: number,
	bobPhase: number,
	yaw: number,
}

local LOOK = Config.Bubbles.Look
local TAU = 2 * math.pi
local GOLDEN_ANGLE = math.pi * (3 - math.sqrt(5))
local LATITUDE_LIMIT = 0.8 -- patterns stay off the very top and bottom

local BubbleVisual = {}

local function quiet(part: BasePart)
	part.Anchored = true
	part.CanCollide = false
	part.CanTouch = false
	part.CanQuery = false
	part.CastShadow = false
	part.Massless = true
end

local function add(v: Visual, part: BasePart, offset: CFrame, group: number)
	quiet(part)
	table.insert(v.parts, part)
	table.insert(v.offsets, offset)
	table.insert(v.groups, group)
end

-- Points on a unit sphere --------------------------------------------------------

local function spherePoint(latitude: number, longitude: number): Vector3
	local c = math.cos(latitude)
	return Vector3.new(c * math.cos(longitude), math.sin(latitude), c * math.sin(longitude))
end

-- Evenly spread points (Fibonacci sphere), kept off the poles.
local function spreadPoints(count: number): { Vector3 }
	local points = {}
	for i = 0, count - 1 do
		local y = (1 - 2 * (i + 0.5) / count) * math.sin(LATITUDE_LIMIT * math.pi / 2)
		local latitude = math.asin(y)
		table.insert(points, spherePoint(latitude, i * GOLDEN_ANGLE))
	end
	return points
end

-- Pattern ------------------------------------------------------------------------

local function patternPart(
	v: Visual,
	shape: Enum.PartType,
	size: Vector3,
	offset: CFrame,
	color: Color3
)
	local p = Instance.new("Part")
	p.Name = "Pattern"
	p.Shape = shape
	p.Size = size
	p.Color = color
	p.Material = Enum.Material.Neon
	p.Transparency = LOOK.PatternTransparency
	p.Parent = v.model
	add(v, p, offset, GROUP_SHELL)
end

local function buildPattern(v: Visual, skin: BubbleSkin)
	local radius = v.diameter / 2
	local s = v.diameter * LOOK.PatternPartSize
	local color = skin.accent
	local pattern = skin.pattern

	if pattern == "Dots" then
		for _, n in spreadPoints(LOOK.DotCount) do
			patternPart(v, Enum.PartType.Ball, Vector3.one * s, CFrame.new(n * radius), color)
		end
	elseif pattern == "Stripes" then
		for band = 1, LOOK.StripeBands do
			local latitude = (band / (LOOK.StripeBands + 1) - 0.5) * math.pi * LATITUDE_LIMIT
			for i = 0, LOOK.StripeSegments - 1 do
				local longitude = i / LOOK.StripeSegments * TAU
				local n = spherePoint(latitude, longitude)
				local tangent = Vector3.new(-math.sin(longitude), 0, math.cos(longitude))
				local at = n * radius
				local length = TAU * radius * math.cos(latitude) / LOOK.StripeSegments
				patternPart(
					v,
					Enum.PartType.Block,
					Vector3.new(s * 0.6, s * 0.6, length),
					CFrame.lookAt(at, at + tangent),
					color
				)
			end
		end
	elseif pattern == "Swirl" then
		local count = LOOK.SwirlCount
		for i = 0, count - 1 do
			local f = i / math.max(1, count - 1)
			local latitude = (f - 0.5) * math.pi * LATITUDE_LIMIT
			local n = spherePoint(latitude, f * 2 * TAU)
			patternPart(
				v,
				Enum.PartType.Ball,
				Vector3.one * s * (0.7 + 0.6 * f),
				CFrame.new(n * radius),
				color
			)
		end
	elseif pattern == "Stars" then
		for _, n in spreadPoints(LOOK.StarCount) do
			local at = n * radius
			local facing = CFrame.lookAt(at, at + n)
			for _, angle in { math.pi / 4, -math.pi / 4 } do
				patternPart(
					v,
					Enum.PartType.Block,
					Vector3.new(s * 0.45, s * 2.4, s * 0.45),
					facing * CFrame.Angles(0, 0, angle),
					color
				)
			end
		end
	end
	-- "Plain": no pattern parts.
end

-- Shell ----------------------------------------------------------------------------

local function buildShell(v: Visual, skin: BubbleSkin, glowBrightness: number, glowRange: number)
	local shell = Instance.new("Part")
	shell.Name = "Shell"
	shell.Shape = Enum.PartType.Ball
	shell.Size = Vector3.one * v.diameter
	shell.Color = skin.tint
	shell.Material = LOOK.ShellMaterial
	shell.Transparency = LOOK.ShellTransparency
	shell.Reflectance = LOOK.ShellReflectance
	shell.Parent = v.model
	add(v, shell, CFrame.identity, GROUP_SHELL)

	local light = Instance.new("PointLight")
	light.Color = skin.glow
	light.Brightness = glowBrightness
	light.Range = glowRange
	light.Shadows = false
	light.Parent = shell

	local style = Config.Bubbles.Sparkles[skin.sparkle]
	local sparkles = Instance.new("ParticleEmitter")
	sparkles.Name = "Sparkles"
	sparkles.Shape = Enum.ParticleEmitterShape.Sphere
	sparkles.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface
	sparkles.Rate = style.rate
	sparkles.Lifetime = NumberRange.new(style.lifetime * 0.7, style.lifetime)
	sparkles.Speed = NumberRange.new(style.speed * 0.5, style.speed)
	sparkles.SpreadAngle = Vector2.new(180, 180)
	sparkles.Acceleration = Vector3.new(0, style.rise, 0)
	sparkles.LightEmission = style.lightEmission
	sparkles.Color = ColorSequence.new(skin.accent)
	sparkles.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0),
		NumberSequenceKeypoint.new(0.3, style.size),
		NumberSequenceKeypoint.new(1, 0),
	})
	if LOOK.SparkleTexture ~= "" then
		sparkles.Texture = LOOK.SparkleTexture
	end
	sparkles.Parent = shell

	local highlight = Instance.new("Part")
	highlight.Name = "Highlight"
	highlight.Shape = Enum.PartType.Ball
	highlight.Size = Vector3.one * v.diameter * LOOK.HighlightSize
	highlight.Color = Color3.new(1, 1, 1)
	highlight.Material = Enum.Material.Neon
	highlight.Transparency = LOOK.HighlightTransparency
	highlight.Parent = v.model
	add(v, highlight, CFrame.new(LOOK.HighlightOffset * v.diameter), GROUP_STILL)
end

-- Creature ------------------------------------------------------------------------

local function placeholderCreature(): Model
	local model = Instance.new("Model")
	local block = Instance.new("Part")
	block.Name = "Placeholder"
	block.Size = LOOK.PlaceholderCreatureSize
	block.Color = LOOK.PlaceholderCreatureColor
	block.Material = Enum.Material.SmoothPlastic
	block.Parent = model
	model.PrimaryPart = block
	return model
end

local function buildCreature(v: Visual, creatureId: string, template: Model?)
	local creature = if template then template:Clone() else placeholderCreature()
	creature.Name = "Creature"
	for _, item in creature:GetDescendants() do
		if item:IsA("LuaSourceContainer") then
			item:Destroy()
		end
	end
	if template then
		CreatureVisuals.applyColours(creature, creatureId)
	end

	local _, size = creature:GetBoundingBox()
	local largest = math.max(size.X, size.Y, size.Z)
	if largest > 0 then
		creature:ScaleTo(creature:GetScale() * v.diameter * LOOK.CreatureFill / largest)
	end
	local box = creature:GetBoundingBox()
	-- Centre on the box, keep the model's own upright orientation.
	local frame = CFrame.new(box.Position) * creature:GetPivot().Rotation
	local inverse = frame:Inverse()
	for _, item in creature:GetDescendants() do
		if item:IsA("BasePart") then
			add(v, item, inverse * item.CFrame, GROUP_CREATURE)
		end
	end
	creature.Parent = v.model
end

-- API ------------------------------------------------------------------------------

-- Builds the bubble for `creatureId` with look rolled from `seed`.
-- `template` is the creature's model (nil = placeholder block).
function BubbleVisual.new(
	creatureId: string,
	seed: number,
	template: Model?,
	parent: Instance
): Visual
	local spec = BubbleSpec.forBubble(creatureId, seed)
	local skin, flight = spec.skin, spec.flight
	local model = Instance.new("Model")
	model.Name = "Bubble"

	local v: Visual = {
		model = model,
		parts = {},
		offsets = {},
		groups = {},
		lights = {},
		brightness = {},
		emitters = {},
		decals = {},
		decalBase = {},
		diameter = flight.diameter,
		wobble = Config.Bubbles.Wobbles[skin.wobble],
		wobblePhase = flight.wobblePhase,
		bobPhase = flight.creatureBobPhase,
		yaw = flight.creatureYaw,
	}
	buildShell(v, skin, flight.glowBrightness, flight.glowRange)
	buildPattern(v, skin)
	buildCreature(v, creatureId, template)
	for _, item in model:GetDescendants() do
		if item:IsA("PointLight") then
			table.insert(v.lights, item)
			table.insert(v.brightness, item.Brightness)
		elseif item:IsA("ParticleEmitter") then
			table.insert(v.emitters, item)
		elseif item:IsA("Decal") then
			table.insert(v.decals, item)
			table.insert(v.decalBase, item.Transparency)
		end
	end
	model.Parent = parent
	return v
end

-- Appends this bubble's parts and their CFrames (centre at `center`, `age`
-- seconds after spawning) to `parts`/`cframes` from index n + 1. Returns
-- the new count.
function BubbleVisual.write(
	v: Visual,
	center: Vector3,
	age: number,
	parts: { BasePart },
	cframes: { CFrame },
	n: number
): number
	local wobble = v.wobble
	local d = v.diameter
	local wave = math.sin(TAU * age / wobble.period + v.wobblePhase)
	local tilt = math.rad(wobble.tiltDegrees) * wave
	local spin = math.rad(wobble.spinDegreesPerSecond) * age
	local lifted = center + Vector3.new(0, wobble.bounce * d * wave, 0)

	local shellFrame = CFrame.new(lifted)
		* CFrame.Angles(
			if wobble.tiltAxis == "X" then tilt else 0,
			spin,
			if wobble.tiltAxis == "Z" then tilt else 0
		)
	local stillFrame = CFrame.new(lifted)
	local bob = LOOK.CreatureBobAmplitude
		* d
		* math.sin(TAU * age / LOOK.CreatureBobPeriod + v.bobPhase)
	local creatureFrame = CFrame.new(lifted + Vector3.new(0, bob, 0))
		* CFrame.Angles(0, v.yaw + math.rad(LOOK.CreatureTurnSpeed) * age, 0)

	local offsets, groups = v.offsets, v.groups
	for i, part in v.parts do
		local group = groups[i]
		local frame = if group == GROUP_SHELL
			then shellFrame
			elseif group == GROUP_STILL then stillFrame
			else creatureFrame
		n += 1
		parts[n] = part
		cframes[n] = frame * offsets[i]
	end
	return n
end

-- Fades the whole bubble: alpha 0 is solid, 1 is invisible. No effect or
-- sound: an unpopped bubble just goes.
function BubbleVisual.fade(v: Visual, alpha: number)
	for _, part in v.parts do
		part.LocalTransparencyModifier = alpha
	end
	for i, decal in v.decals do
		decal.Transparency = v.decalBase[i] + (1 - v.decalBase[i]) * alpha
	end
	for i, light in v.lights do
		light.Brightness = v.brightness[i] * (1 - alpha)
	end
	for _, emitter in v.emitters do
		emitter.Enabled = alpha <= 0
	end
end

function BubbleVisual.destroy(v: Visual)
	v.model:Destroy()
end

return BubbleVisual
