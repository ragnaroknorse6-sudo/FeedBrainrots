--!strict
-- Builds every battle effect in Studio's edit mode, from Config.Powers and
-- Config.Creatures (docs/POWER_SHEET.md). Run it again after changing either:
-- it replaces its own folders only.
--
--   ReplicatedStorage.Arena.Powers.[PowerID]      Configuration, a readable copy
--       of the power's numbers. Config.Powers stays the one the game uses.
--   ReplicatedStorage.VFX.Powers.[PowerID]        Model, its effect
--   ReplicatedStorage.VFX.IdleAuras.[Rarity]_[Element]
--       ChestAttachment and GroundAttachment, whose emitters are always on:
--       clone them into the pet's attachments of the same names.
--
-- An effect faces -Z. Its parts: Cast (on the user), and for powers on the enemy
-- Impact (on the target). Move those two into place, then for everything with
-- the attribute At (seconds after the TriggerVFX marker):
--   ParticleEmitter   :Emit(EmitCount)
--   Beam, BasePart    show for Shown seconds; a part with GrowTo grows to it,
--                     one with Travels moves from Cast to Impact
-- Destroy the clone after the model's Duration.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

type Look = { family: string, primary: Color3, secondary: Color3 }
type Burst = {
	name: string,
	texture: string,
	at: number,
	count: number,
	size: { number }, -- start, middle, end
	life: { number }, -- min, max
	speed: { number }?,
	spread: number?, -- degrees either way; 180 = all round
	pull: Vector3?,
	drag: number?,
	spin: number?,
	flat: boolean?, -- lies on the ground
	glow: number?, -- LightEmission
	squash: number?, -- negative = long and thin
}

local PARTICLES = "rbxasset://textures/particles/"
local SPARK = PARTICLES .. "sparkles_main.dds"
local SMOKE = PARTICLES .. "smoke_main.dds"
local FIRE = PARTICLES .. "fire_main.dds"
local CORE = PARTICLES .. "explosion01_core_main.dds"
local RING = PARTICLES .. "explosion01_shockwave_main.dds"

local REACH = 16 -- studs from Cast to Impact in the template
local WHITE = Color3.new(1, 1, 1)

local function colours(primary: string, secondary: string): { Color3 }
	return { Color3.fromHex(primary), Color3.fromHex(secondary) }
end

local ELEMENTS: { [string]: { Color3 } } = {
	Fire = colours("#FF6A1A", "#FFD23F"),
	Water = colours("#2E9BFF", "#A8ECFF"),
	Nature = colours("#4CC94A", "#D6F76B"),
	Earth = colours("#A9713F", "#E8C48A"),
	Electric = colours("#FFD91A", "#FFFFFF"),
	Ice = colours("#7FE3FF", "#FFFFFF"),
	Wind = colours("#9FE8D2", "#FFFFFF"),
	Metal = colours("#9AA7B8", "#F4F7FA"),
	Magma = colours("#D92B0F", "#FF9A1F"),
	Poison = colours("#8FD61F", "#8A3FD1"),
	Light = colours("#FFF3A0", "#FFFFFF"),
	Shadow = colours("#4A2380", "#B06BFF"),
	Sound = colours("#FF4FA3", "#FFC2E2"),
	Mind = colours("#C05CFF", "#FFB8F5"),
	Cosmic = colours("#3B2FBF", "#FF8AF0"),
}
-- Powers without an element.
local OWN: { [string]: { Color3 } } = {
	Basic = colours("#FFFFFF", "#FFE27A"),
	Hustle = colours("#FFB347", "#FFE9A8"),
	BrainFreeze = colours("#8FE9FF", "#FFC2E2"),
	SpicyBreath = colours("#FF3B1F", "#FFB01F"),
	LuckyShell = colours("#5BD66B", "#FFD84A"),
	Feast = colours("#FFC61A", "#FFF3B0"),
}
local FAMILIES: { [string]: { string } } = {
	Orb_Comet = { "FlameBurst", "SplashShot", "RockToss", "IcicleToss", "LavaLob", "ToxicSock" },
	Pillar_Nova = { "Shock", "DeepFreeze", "Melt", "BigBlast", "GravityUp" },
	Torrent_Beam = { "Scorch", "Zap", "BrightBeam", "LoudNote", "BrainWave", "SpicyBreath" },
	Blitz_Slash = { "Basic", "LeafWhip", "IronBash", "NightSwipe" },
	Aegis_Halo = {
		"TidalRest",
		"Regrow",
		"StoneSkin",
		"SteelPlate",
		"GlowGuard",
		"DarkVeil",
		"CalmSip",
		"Hustle",
		"LuckyShell",
		"Feast",
	},
	Vortex_Rain = { "Gust", "Tailwind", "StinkCloud", "StarDrop", "BrainFreeze" },
}
local DURATION: { [string]: number } = {
	Orb_Comet = 1.4,
	Pillar_Nova = 1.4,
	Torrent_Beam = 1.2,
	Blitz_Slash = 0.8,
	Aegis_Halo = 1.6,
	Vortex_Rain = 1.6,
}
-- Aura strength by rarity: emitted per second, and size.
local AURAS: { [string]: { rate: number, size: number } } = {
	Common = { rate = 3, size = 0.5 },
	Uncommon = { rate = 4, size = 0.55 },
	Rare = { rate = 5, size = 0.6 },
	Epic = { rate = 7, size = 0.7 },
	Legendary = { rate = 9, size = 0.8 },
	Mythic = { rate = 11, size = 0.9 },
	Secret = { rate = 13, size = 1 },
}
-- Rarity and element of the planned creatures that are not in Config yet
-- (docs/CREATURE_SPEC.md, 016 to 034).
local PLANNED = {
	"Common_Electric",
	"Common_Earth",
	"Common_Nature",
	"Common_Water",
	"Rare_Earth",
	"Rare_Electric",
	"Rare_Fire",
	"Rare_Water",
	"Epic_Earth",
	"Epic_Nature",
	"Epic_Water",
	"Legendary_Earth",
	"Legendary_Electric",
	"Mythic_Fire",
}

local function range(values: { number }): NumberRange
	return NumberRange.new(values[1], values[2])
end

local function sizes(values: { number }): NumberSequence
	return NumberSequence.new({
		NumberSequenceKeypoint.new(0, values[1]),
		NumberSequenceKeypoint.new(0.35, values[2]),
		NumberSequenceKeypoint.new(1, values[3]),
	})
end

local FADE = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0.1),
	NumberSequenceKeypoint.new(0.6, 0.35),
	NumberSequenceKeypoint.new(1, 1),
})

local function emitter(parent: Instance, look: Look, burst: Burst): ParticleEmitter
	local new = Instance.new("ParticleEmitter")
	local spread = burst.spread or 0
	new.Name = burst.name
	new.Enabled = false
	new.Texture = burst.texture
	new.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, look.secondary),
		ColorSequenceKeypoint.new(0.4, look.primary),
		ColorSequenceKeypoint.new(1, look.primary),
	})
	new.Size = sizes(burst.size)
	new.Transparency = FADE
	new.Lifetime = range(burst.life)
	new.Speed = range(burst.speed or { 0, 0 })
	new.SpreadAngle = Vector2.new(spread, spread)
	new.Acceleration = burst.pull or Vector3.zero
	new.Drag = burst.drag or 0
	new.Rotation = NumberRange.new(0, 360)
	new.RotSpeed = NumberRange.new(-(burst.spin or 0), burst.spin or 0)
	new.LightEmission = burst.glow or 0.6
	new.Squash = NumberSequence.new(burst.squash or 0)
	if burst.flat then
		-- A still particle has no direction to lie along, so it creeps upwards.
		new.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
		new.Speed = NumberRange.new(0.05)
	elseif burst.squash then
		new.Orientation = Enum.ParticleOrientation.VelocityParallel
		new.Rotation = NumberRange.new(0)
	end
	new:SetAttribute("At", burst.at)
	new:SetAttribute("EmitCount", burst.count)
	new.Parent = parent
	return new
end

local function part(parent: Instance, name: string, size: Vector3, at: CFrame): Part
	local new = Instance.new("Part")
	new.Name = name
	new.Size = size
	new.CFrame = at
	new.Anchored = true
	new.CanCollide = false
	new.CanQuery = false
	new.CanTouch = false
	new.CastShadow = false
	new.Transparency = 1
	new.Parent = parent
	return new
end

-- A solid shape, hidden until its time.
local function shape(
	parent: Instance,
	name: string,
	kind: Enum.PartType,
	size: Vector3,
	at: CFrame,
	color: Color3,
	shown: { number } -- at, seconds, transparency while shown
): Part
	local new = part(parent, name, size, at)
	new.Shape = kind
	new.Color = color
	new.Material = Enum.Material.Neon
	new:SetAttribute("At", shown[1])
	new:SetAttribute("Shown", shown[2])
	new:SetAttribute("ShownTransparency", shown[3])
	return new
end

local function attachment(parent: BasePart, name: string, at: CFrame): Attachment
	local new = Instance.new("Attachment")
	new.Name = name
	new.CFrame = at
	new.Parent = parent
	return new
end

local function beam(
	model: Instance,
	name: string,
	from: Attachment,
	to: Attachment,
	color: ColorSequence,
	width: number,
	shown: { number }
)
	local new = Instance.new("Beam")
	new.Name = name
	new.Attachment0 = from
	new.Attachment1 = to
	new.Color = color
	new.Width0 = width * 0.6
	new.Width1 = width
	new.FaceCamera = true
	new.LightEmission = 0.8
	new.Segments = 10
	new.Transparency = NumberSequence.new(0.1)
	new.Enabled = false
	new:SetAttribute("At", shown[1])
	new:SetAttribute("Shown", shown[2])
	new.Parent = model
end

-- What every hit on the enemy ends with.
local function impact(at: BasePart, look: Look, when: number, scale: number)
	emitter(at, look, {
		name = "Flash",
		texture = CORE,
		at = when,
		count = 2,
		size = { 2 * scale, 5 * scale, 6 * scale },
		life = { 0.15, 0.25 },
		glow = 1,
	})
	emitter(at, look, {
		name = "Sparks",
		texture = SPARK,
		at = when,
		count = 18,
		size = { 0.8 * scale, 0.6 * scale, 0 },
		life = { 0.3, 0.6 },
		speed = { 14 * scale, 26 * scale },
		spread = 180,
		drag = 4,
		pull = Vector3.new(0, -20, 0),
		glow = 1,
	})
	emitter(at, look, {
		name = "Shockwave",
		texture = RING,
		at = when,
		count = 1,
		size = { 1, 6 * scale, 9 * scale },
		life = { 0.35, 0.35 },
	})
end

type Builder = (model: Model, cast: Part, hit: Part, look: Look, self: boolean) -> ()

local BUILD: { [string]: Builder } = {}

-- A glowing ball with a tail flies over and bursts.
function BUILD.Orb_Comet(model, cast, hit, look)
	local flight = 0.25
	emitter(cast, look, {
		name = "Muzzle",
		texture = CORE,
		at = 0,
		count = 3,
		size = { 1, 3, 3.5 },
		life = { 0.12, 0.2 },
		glow = 1,
	})
	local orb = shape(
		model,
		"Orb",
		Enum.PartType.Ball,
		Vector3.one * 2.4,
		cast.CFrame,
		look.primary,
		{ 0, flight, 0 }
	)
	orb:SetAttribute("Travels", true)
	local trail = Instance.new("Trail")
	trail.Name = "Tail"
	trail.Attachment0 = attachment(orb, "TailTop", CFrame.new(0, 1.1, 0))
	trail.Attachment1 = attachment(orb, "TailBottom", CFrame.new(0, -1.1, 0))
	trail.Color = ColorSequence.new(look.secondary, look.primary)
	trail.Transparency = NumberSequence.new(0.1, 1)
	trail.WidthScale = NumberSequence.new(1, 0)
	trail.Lifetime = 0.25
	trail.LightEmission = 0.8
	trail.FaceCamera = true
	trail.Parent = orb
	impact(hit, look, flight, 1.2)
	emitter(hit, look, {
		name = "Smoke",
		texture = SMOKE,
		at = flight,
		count = 8,
		size = { 1.5, 3, 4 },
		life = { 0.5, 0.9 },
		speed = { 4, 8 },
		spread = 180,
		drag = 3,
		spin = 60,
		glow = 0.1,
	})
end

-- A column of light and a ring along the ground.
function BUILD.Pillar_Nova(model, _cast, hit, look)
	local ground = hit.CFrame * CFrame.new(0, -2.5, 0)
	for i, width in { 5, 2.6 } do
		local pillar = shape(
			model,
			if i == 1 then "Pillar" else "PillarCore",
			Enum.PartType.Cylinder,
			Vector3.new(16, 0.4, 0.4),
			ground * CFrame.new(0, 8, 0) * CFrame.Angles(0, 0, math.pi / 2),
			if i == 1 then look.primary else look.secondary,
			{ 0, 0.55, if i == 1 then 0.5 else 0.1 }
		)
		pillar:SetAttribute("GrowTo", Vector3.new(16, width, width))
	end
	local floor = part(model, "Ground", Vector3.new(4, 0.2, 4), ground)
	for i = 0, 1 do
		emitter(floor, look, {
			name = `Ring{i + 1}`,
			texture = RING,
			at = i * 0.12,
			count = 1,
			size = { 2, 11, 16 },
			life = { 0.5, 0.5 },
			flat = true,
		})
	end
	emitter(floor, look, {
		name = "Rise",
		texture = SPARK,
		at = 0,
		count = 24,
		size = { 0.9, 0.7, 0 },
		life = { 0.4, 0.8 },
		speed = { 14, 28 },
		spread = 12,
		squash = -1.5,
		glow = 1,
	})
	impact(hit, look, 0, 1)
end

-- A steady beam with a bright middle.
function BUILD.Torrent_Beam(model, cast, hit, look)
	local shown = { 0, 0.5 }
	local from = attachment(cast, "BeamStart", CFrame.new())
	local to = attachment(hit, "BeamEnd", CFrame.new())
	beam(model, "Outer", from, to, ColorSequence.new(look.primary), 3.2, shown)
	beam(model, "Core", from, to, ColorSequence.new(look.secondary, WHITE), 1.3, shown)
	emitter(cast, look, {
		name = "Muzzle",
		texture = CORE,
		at = 0,
		count = 4,
		size = { 2, 3.5, 3 },
		life = { 0.3, 0.5 },
		glow = 1,
	})
	for i = 0, 2 do
		emitter(hit, look, {
			name = `Splash{i + 1}`,
			texture = SPARK,
			at = 0.05 + i * 0.15,
			count = 8,
			size = { 1, 0.7, 0 },
			life = { 0.25, 0.5 },
			speed = { 12, 24 },
			spread = 70,
			drag = 3,
			glow = 1,
		})
	end
	impact(hit, look, 0.05, 1)
end

-- Two crossing cuts right on the target.
function BUILD.Blitz_Slash(model, _cast, hit, look)
	for i, angle in { 35, -35 } do
		local turn = hit.CFrame * CFrame.new(0, 0, 0.5) * CFrame.Angles(0, 0, math.rad(angle))
		local blade = shape(
			model,
			`Slash{i}`,
			Enum.PartType.Block,
			Vector3.new(0.5, 0.35, 0.1),
			turn,
			if i == 1 then look.primary else look.secondary,
			{ (i - 1) * 0.08, 0.16, 0.1 }
		)
		blade:SetAttribute("GrowTo", Vector3.new(8, 0.35, 0.1))
	end
	emitter(hit, look, {
		name = "Streaks",
		texture = SPARK,
		at = 0,
		count = 14,
		size = { 1.2, 0.8, 0 },
		life = { 0.15, 0.3 },
		speed = { 24, 40 },
		spread = 180,
		drag = 5,
		squash = -2,
		glow = 1,
	})
	impact(hit, look, 0.04, 0.8)
end

-- A bubble and rising rings round the user.
function BUILD.Aegis_Halo(model, cast, _hit, look)
	local ground = cast.CFrame * CFrame.new(0, -2.5, 0)
	local bubble = shape(
		model,
		"Bubble",
		Enum.PartType.Ball,
		Vector3.one,
		cast.CFrame,
		look.primary,
		{ 0, 0.9, 0 }
	)
	bubble.Material = Enum.Material.ForceField
	bubble:SetAttribute("GrowTo", Vector3.one * 8)
	local floor = part(model, "Ground", Vector3.new(6, 0.2, 6), ground)
	for i = 0, 2 do
		local ring = emitter(floor, look, {
			name = `Halo{i + 1}`,
			texture = RING,
			at = i * 0.18,
			count = 1,
			size = { 9, 8, 6 },
			life = { 0.8, 0.8 },
			flat = true,
		})
		ring.Speed = NumberRange.new(7)
	end
	emitter(floor, look, {
		name = "Motes",
		texture = SPARK,
		at = 0.05,
		count = 22,
		size = { 0.4, 0.9, 0 },
		life = { 0.7, 1.1 },
		speed = { 5, 9 },
		spread = 8,
		glow = 1,
	})
end

-- A spinning funnel, with drops falling through it.
function BUILD.Vortex_Rain(model, cast, hit, look, self)
	local middle = if self then cast else hit
	local ground = middle.CFrame * CFrame.new(0, -2.5, 0)
	local floor = part(model, "Ground", Vector3.new(5, 0.2, 5), ground)
	for i = 0, 3 do
		local ring = emitter(floor, look, {
			name = `Swirl{i + 1}`,
			texture = RING,
			at = i * 0.1,
			count = 1,
			size = { 3, 6, 10 },
			life = { 0.7, 0.7 },
			spin = 540,
			flat = true,
		})
		ring.Speed = NumberRange.new(13)
	end
	emitter(middle, look, {
		name = "Cloud",
		texture = SMOKE,
		at = 0,
		count = 12,
		size = { 2, 3.5, 4.5 },
		life = { 0.7, 1.1 },
		speed = { 3, 6 },
		spread = 180,
		drag = 2,
		spin = 200,
		glow = 0.2,
	})
	local sky = part(model, "Sky", Vector3.new(8, 0.2, 8), middle.CFrame * CFrame.new(0, 10, 0))
	for i = 0, 1 do
		local rain = emitter(sky, look, {
			name = `Rain{i + 1}`,
			texture = SPARK,
			at = i * 0.2,
			count = 16,
			size = { 0.9, 0.9, 0.5 },
			life = { 0.35, 0.45 },
			speed = { 26, 34 },
			spread = 4,
			squash = -2,
			glow = 1,
		})
		rain.EmissionDirection = Enum.NormalId.Bottom
	end
	if not self then
		impact(hit, look, 0.3, 1)
	end
end

local function folder(parent: Instance, name: string): Folder
	local new = parent:FindFirstChild(name)
	if new == nil then
		new = Instance.new("Folder")
		new.Name = name
		new.Parent = parent
	end
	return new :: Folder
end

local function replace(parent: Instance, new: Instance)
	local old = parent:FindFirstChild(new.Name)
	if old then
		old:Destroy()
	end
	new.Parent = parent
end

local function aura(name: string, rarity: string, element: string): Folder
	local strength = AURAS[rarity]
	local look: Look = {
		family = "",
		primary = ELEMENTS[element][1],
		secondary = ELEMENTS[element][2],
	}
	local root = Instance.new("Folder")
	root.Name = name
	root:SetAttribute("Rarity", rarity)
	root:SetAttribute("Element", element)
	root:SetAttribute("PrimaryColor", look.primary)
	root:SetAttribute("SecondaryColor", look.secondary)

	local chest = Instance.new("Attachment")
	chest.Name = "ChestAttachment"
	chest.Parent = root
	local ground = Instance.new("Attachment")
	ground.Name = "GroundAttachment"
	ground.Parent = root
	local size = strength.size

	local function always(new: ParticleEmitter, rate: number)
		new:SetAttribute("At", nil)
		new:SetAttribute("EmitCount", nil)
		new.Rate = rate
		new.LockedToPart = true
		new.Enabled = true
	end
	local motes = emitter(chest, look, {
		name = "Motes",
		texture = SPARK,
		at = 0,
		count = 0,
		size = { 0, size, 0 },
		life = { 1.2, 2 },
		speed = { 1, 2.5 },
		spread = 180,
		glow = 1,
	})
	always(motes, strength.rate)
	local hot = element == "Fire" or element == "Magma"
	always(
		emitter(chest, look, {
			name = "Mist",
			texture = if hot then FIRE else SMOKE,
			at = 0,
			count = 0,
			size = { size, size * 2.5, size * 3 },
			life = { 1, 1.6 },
			speed = { 0.5, 1.5 },
			spread = 180,
			spin = 40,
			glow = 0.4,
		}),
		strength.rate / 2
	)
	always(
		emitter(ground, look, {
			name = "Ring",
			texture = RING,
			at = 0,
			count = 0,
			size = { size * 2, size * 7, size * 9 },
			life = { 1.6, 1.6 },
			flat = true,
		}),
		0.8
	)
	return root
end

return function(): string
	-- A copy, because Studio remembers what a module returned before an edit.
	local shared = ReplicatedStorage:FindFirstChild("Shared") :: any
	local copy = shared:Clone()
	local Config = require(copy.Config) :: any
	copy:Destroy()

	local familyOf: { [string]: string } = {}
	for family, ids in FAMILIES do
		for _, id in ids do
			assert(Config.Powers[id], `{id} is not in Config.Powers`)
			assert(familyOf[id] == nil, `{id} has two families`)
			familyOf[id] = family
		end
	end

	local vfx = folder(ReplicatedStorage, "VFX")
	local arena = folder(ReplicatedStorage, "Arena")
	local effects, data, auras =
		Instance.new("Folder"), Instance.new("Folder"), Instance.new("Folder")
	effects.Name, data.Name, auras.Name = "Powers", "Powers", "IdleAuras"

	local powers = 0
	for id, power in Config.Powers do
		local family = assert(familyOf[id], `{id} has no family`)
		local pair = assert(if power.element then ELEMENTS[power.element] else OWN[id], id)
		local look: Look = { family = family, primary = pair[1], secondary = pair[2] }
		local onSelf = power.power == 0 and power.effect ~= "Burn" and power.effect ~= "Stun"

		local model = Instance.new("Model")
		model.Name = id
		local cast = part(model, "Cast", Vector3.one, CFrame.new())
		local hit = part(model, "Impact", Vector3.one, CFrame.new(0, 0, -REACH))
		BUILD[family](model, cast, hit, look, onSelf)
		if onSelf then
			if family == "Pillar_Nova" then -- built round Impact: bring it home
				for _, child in model:GetChildren() do
					if child:IsA("BasePart") and child ~= cast then
						child.CFrame = CFrame.new(0, 0, REACH) * child.CFrame
					end
				end
				for _, child in hit:GetChildren() do
					child.Parent = cast
				end
			end
			hit:Destroy()
		end
		model.PrimaryPart = cast
		model:SetAttribute("VisualFamily", family)
		model:SetAttribute("Element", power.element)
		model:SetAttribute("PrimaryColor", look.primary)
		model:SetAttribute("SecondaryColor", look.secondary)
		model:SetAttribute("Duration", DURATION[family])
		model:SetAttribute("OnSelf", onSelf)
		model.Parent = effects

		local row = Instance.new("Configuration")
		row.Name = id
		row:SetAttribute("DisplayName", power.name)
		row:SetAttribute("Element", power.element)
		row:SetAttribute("Power", power.power)
		row:SetAttribute("Cooldown", power.cooldown)
		row:SetAttribute("Effect", power.effect)
		row:SetAttribute("Stat", power.stat)
		row:SetAttribute("Clip", `Ability_{power.clip}`)
		row:SetAttribute("AnimTime", Config.Duel.Solo.MoveSeconds)
		row:SetAttribute("VisualFamily", family)
		row.Parent = data
		powers += 1
	end

	local names: { [string]: boolean } = {}
	for _, name in PLANNED do
		names[name] = true
	end
	for _, creature in Config.Creatures do
		names[`{creature.rarity}_{creature.element}`] = true
	end
	local count = 0
	for name in names do
		local words = string.split(name, "_")
		aura(name, words[1], words[2]).Parent = auras
		count += 1
	end

	replace(vfx, effects)
	replace(vfx, auras)
	replace(arena, data)
	return `{powers} power effects, {count} auras`
end
