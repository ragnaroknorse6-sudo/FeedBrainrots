--!strict
-- 001 Lunar Drakino effects (docs/creatures/001_LUNAR_DRAKINO.md, sections 3 to 5).
-- Run in Studio's edit mode, AFTER assets/vfx/powers/BuildPowerVfx.luau, because it
-- replaces that builder's StarDrop and GravityUp with Drakino's versions.
--
--   ReplicatedStorage.VFX.Powers.StarDrop / GravityUp
--   ReplicatedStorage.VFX.Creatures.LunarDrakino.[Effect]
--
-- Same contract as the power effects: an effect faces -Z, has a Cast part (on the
-- creature) and, if it reaches out, an Impact part (on the target). At the
-- TriggerVFX marker, for each thing with the attribute At (seconds):
--   ParticleEmitter   :Emit(EmitCount); one with Enabled already on just runs
--   BasePart, Beam    show for Shown seconds; GrowTo grows it, MoveBy moves it
--                     by that offset over Shown seconds
-- Destroy the clone after the model's Duration.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local BLUE = Color3.fromHex("#8FD8FF")
local VIOLET = Color3.fromHex("#A89BFF")
local DEEP = Color3.fromHex("#3B2FBF")
local PINK = Color3.fromHex("#D27BF0")
local GOLD = Color3.fromHex("#FFD878")
local WHITE = Color3.new(1, 1, 1)

local PARTICLES = "rbxasset://textures/particles/"
local SPARK = PARTICLES .. "sparkles_main.dds"
local SMOKE = PARTICLES .. "smoke_main.dds"
local CORE = PARTICLES .. "explosion01_core_main.dds"
local RING = PARTICLES .. "explosion01_shockwave_main.dds"
local REACH = 16 -- studs from Cast to Impact in the template

type Burst = {
	texture: string,
	at: number,
	count: number,
	color: Color3,
	size: { number }, -- start, middle, end
	life: { number },
	speed: { number }?,
	spread: number?,
	pull: Vector3?,
	drag: number?,
	flat: boolean?,
	rate: number?, -- a looping emitter instead of a burst
}

local function emitter(parent: Instance, name: string, burst: Burst): ParticleEmitter
	local new = Instance.new("ParticleEmitter")
	new.Name = name
	new.Texture = burst.texture
	new.Color = ColorSequence.new(WHITE, burst.color)
	new.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0, burst.size[1]),
		NumberSequenceKeypoint.new(0.35, burst.size[2]),
		NumberSequenceKeypoint.new(1, burst.size[3]),
	})
	new.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.05),
		NumberSequenceKeypoint.new(0.7, 0.3),
		NumberSequenceKeypoint.new(1, 1),
	})
	new.Lifetime = NumberRange.new(burst.life[1], burst.life[2])
	local speed = burst.speed or { 0, 0 }
	new.Speed = NumberRange.new(speed[1], speed[2])
	local spread = burst.spread or 0
	new.SpreadAngle = Vector2.new(spread, spread)
	new.Acceleration = burst.pull or Vector3.zero
	new.Drag = burst.drag or 0
	new.LightEmission = 0.85
	if burst.flat then
		new.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
		new.Speed = NumberRange.new(0.05)
	end
	new.Enabled = burst.rate ~= nil
	new.Rate = burst.rate or 0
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

local function solid(
	parent: Instance,
	name: string,
	size: Vector3,
	at: CFrame,
	color: Color3,
	when: number,
	shown: number,
	alpha: number
): Part
	local new = part(parent, name, size, at)
	new.Color = color
	new.Material = Enum.Material.Neon
	new:SetAttribute("At", when)
	new:SetAttribute("Shown", shown)
	new:SetAttribute("ShownTransparency", alpha)
	return new
end

local function disc(
	parent: Instance,
	name: string,
	width: number,
	at: CFrame,
	color: Color3,
	when: number,
	shown: number,
	alpha: number
): Part
	local flat = at * CFrame.Angles(0, 0, math.pi / 2)
	local new = solid(
		parent,
		name,
		Vector3.new(0.1, width * 0.2, width * 0.2),
		flat,
		color,
		when,
		shown,
		alpha
	)
	new.Shape = Enum.PartType.Cylinder
	new:SetAttribute("GrowTo", Vector3.new(0.1, width, width))
	return new
end

local function model(name: string, duration: number, reaches: boolean): (Model, Part, Part)
	local new = Instance.new("Model")
	new.Name = name
	new:SetAttribute("Element", "Cosmic")
	new:SetAttribute("PrimaryColor", VIOLET)
	new:SetAttribute("SecondaryColor", BLUE)
	new:SetAttribute("Duration", duration)
	new:SetAttribute("OnSelf", not reaches)
	local cast = part(new, "Cast", Vector3.one, CFrame.new())
	new.PrimaryPart = cast
	local hit = cast
	if reaches then
		hit = part(new, "Impact", Vector3.one, CFrame.new(0, 0, -REACH))
	end
	return new, cast, hit
end

local function starPop(at: Instance, when: number, scale: number, count: number)
	emitter(at, "StarPop", {
		texture = SPARK,
		at = when,
		count = count,
		color = GOLD,
		size = { 0.6 * scale, 1.1 * scale, 0 },
		life = { 0.3, 0.6 },
		speed = { 8 * scale, 16 * scale },
		spread = 180,
		drag = 4,
	})
	emitter(at, "Flash", {
		texture = CORE,
		at = when,
		count = 2,
		color = BLUE,
		size = { scale, 3 * scale, 4 * scale },
		life = { 0.12, 0.22 },
	})
end

-- Stones of light standing in a circle: constellations and halos.
local function circle(
	parent: Instance,
	name: string,
	centre: CFrame,
	radius: number,
	count: number,
	size: Vector3,
	color: Color3,
	when: number,
	shown: number
)
	for i = 1, count do
		local angle = i / count * math.pi * 2
		local offset = Vector3.new(math.cos(angle) * radius, 0, math.sin(angle) * radius)
		solid(
			parent,
			name .. i,
			size,
			centre * CFrame.new(offset) * CFrame.Angles(0, -angle, 0),
			color,
			when + i * 0.03,
			shown,
			0.1
		)
	end
end

local GROUND = CFrame.new(0, -2.5, 0)

local function starDrop(): Model
	local new, _, hit = model("StarDrop", 2, true)
	local floor = hit.CFrame * GROUND
	local star = solid(
		new,
		"FallingStar",
		Vector3.one * 2.2,
		hit.CFrame * CFrame.new(0, 22, 0),
		WHITE,
		0,
		0.35,
		0
	)
	star.Shape = Enum.PartType.Ball
	star:SetAttribute("MoveBy", Vector3.new(0, -23, 0))
	local top, bottom = Instance.new("Attachment"), Instance.new("Attachment")
	top.Position, bottom.Position = Vector3.new(1, 0, 0), Vector3.new(-1, 0, 0)
	top.Parent, bottom.Parent = star, star
	local trail = Instance.new("Trail")
	trail.Attachment0, trail.Attachment1 = top, bottom
	trail.Color = ColorSequence.new(BLUE, DEEP)
	trail.Transparency = NumberSequence.new(0, 1)
	trail.Lifetime = 0.3
	trail.LightEmission = 1
	trail.FaceCamera = true
	trail.Parent = star
	disc(new, "Crater", 9, floor, VIOLET, 0.35, 1.6, 0.35)
	disc(new, "CraterCore", 4, floor * CFrame.new(0, 0.1, 0), WHITE, 0.35, 0.6, 0.15)
	local ground = part(new, "Ground", Vector3.new(6, 0.2, 6), floor)
	starPop(ground, 0.35, 1.8, 30)
	emitter(ground, "Shockwave", {
		texture = RING,
		at = 0.35,
		count = 1,
		color = BLUE,
		size = { 2, 12, 16 },
		life = { 0.45, 0.45 },
		flat = true,
	})
	emitter(ground, "Embers", {
		texture = SPARK,
		at = 0.45,
		count = 26,
		color = PINK,
		size = { 0.4, 0.5, 0 },
		life = { 0.8, 1.4 },
		speed = { 2, 5 },
		spread = 40,
	})
	return new
end

local function gravityUp(): Model
	local new, cast = model("GravityUp", 1.8, false)
	local floor = cast.CFrame * GROUND
	for i = 1, 8 do
		local angle = i / 8 * math.pi * 2
		local at = floor
			* CFrame.new(math.cos(angle) * 4, 0, math.sin(angle) * 4)
			* CFrame.Angles(angle, angle * 2, 0)
		local stone = solid(
			new,
			"Stone" .. i,
			Vector3.one * (0.5 + (i % 3) * 0.2),
			at,
			DEEP,
			i * 0.04,
			1.2,
			0
		)
		stone.Material = Enum.Material.Slate
		stone:SetAttribute("MoveBy", Vector3.new(0, 3 + (i % 3), 0))
	end
	for i = 0, 3 do
		emitter(cast, "Sink" .. i, {
			texture = RING,
			at = i * 0.16,
			count = 1,
			color = VIOLET,
			size = { 11, 5, 0 },
			life = { 0.55, 0.55 },
		})
	end
	starPop(cast, 0.75, 1.1, 16)
	return new
end

local function bonk(): Model
	local new, _, hit = model("Bonk", 0.8, true)
	starPop(hit, 0, 0.7, 10)
	return new
end

local function ultimate(): Model
	local new, cast, hit = model("Ultimate", 2.2, true)
	for i = 1, 8 do
		local angle = i / 8 * math.pi * 2
		local offset = CFrame.new(math.cos(angle) * 1.2, math.sin(angle) * 1.2 + 2, 0.8)
		local shard = solid(
			new,
			"Shard" .. i,
			Vector3.new(0.25, 0.9, 0.15),
			cast.CFrame * offset * CFrame.Angles(0, 0, angle - math.pi / 2),
			GOLD,
			0,
			1,
			0
		)
		shard:SetAttribute("MoveBy", Vector3.new(math.cos(angle) * 2.4, math.sin(angle) * 2.4, 0))
	end
	local from, to = Instance.new("Attachment"), Instance.new("Attachment")
	from.Name, to.Name = "BeamStart", "BeamEnd"
	from.Parent, to.Parent = cast, hit
	for i, width in { 3.6, 1.4 } do
		local beam = Instance.new("Beam")
		beam.Name = "ConstellationBeam" .. i
		beam.Attachment0, beam.Attachment1 = from, to
		beam.Color = ColorSequence.new(if i == 1 then VIOLET else WHITE)
		beam.Width0, beam.Width1 = width * 0.5, width
		beam.LightEmission = 1
		beam.FaceCamera = true
		beam.Enabled = false
		beam:SetAttribute("At", 0.55)
		beam:SetAttribute("Shown", 0.7)
		beam.Parent = new
	end
	for i = 1, 6 do -- the stars the beam joins up
		local node = solid(
			new,
			"Node" .. i,
			Vector3.one * 0.7,
			cast.CFrame * CFrame.new((i % 2) * 2 - 1, (i % 3) * 0.6, -i * 2.4),
			BLUE,
			0.55 + i * 0.05,
			0.6,
			0
		)
		node.Shape = Enum.PartType.Ball
	end
	starPop(hit, 0.65, 2, 34)
	return new
end

-- Everyday effects (section 3). Looping ones are Enabled; put Cast where named.
local function wingStars(): Model -- Idle: on each wing
	local new, cast = model("WingStars", 0, false)
	emitter(cast, "Drift", {
		texture = SPARK,
		at = 0,
		count = 0,
		color = BLUE,
		size = { 0, 0.3, 0 },
		life = { 1.2, 2 },
		speed = { 0.3, 0.8 },
		spread = 180,
		rate = 4,
	})
	return new
end

local function pawStar(): Model -- Walk: on the floor under each paw that lands
	local new, cast = model("PawStar", 0.9, false)
	emitter(cast, "Print", {
		texture = SPARK,
		at = 0,
		count = 1,
		color = VIOLET,
		size = { 1.6, 1.3, 0 },
		life = { 0.8, 0.8 },
		flat = true,
	})
	return new
end

local function cometTrail(): Model -- Run: on the tail
	local new, cast = model("CometTrail", 0, false)
	emitter(cast, "Comet", {
		texture = SPARK,
		at = 0,
		count = 0,
		color = BLUE,
		size = { 0.9, 0.5, 0 },
		life = { 0.3, 0.5 },
		rate = 40,
	})
	emitter(cast, "Dust", {
		texture = SMOKE,
		at = 0,
		count = 0,
		color = DEEP,
		size = { 0.5, 0.9, 1.2 },
		life = { 0.3, 0.6 },
		rate = 14,
	})
	return new
end

local function happyBurst(): Model
	local new, cast = model("HappyBurst", 1, false)
	starPop(cast, 0, 1.2, 24)
	return new
end

local function eggHatch(): Model -- the shell becomes shooting stars
	local new, cast = model("EggHatch", 1.6, false)
	starPop(cast, 0, 1.5, 20)
	emitter(cast, "ShootingStars", {
		texture = SPARK,
		at = 0.05,
		count = 30,
		color = GOLD,
		size = { 0.9, 0.7, 0 },
		life = { 0.6, 1.1 },
		speed = { 18, 30 },
		spread = 70,
		pull = Vector3.new(0, -35, 0),
	})
	return new
end

-- Evolution (section 4). Times are from the start of the evolution, at 30 frames a second.
local function evolveBaby(): Model
	local new, cast = model("EvolveEggToBaby", 2.6, false)
	circle(new, "Crack", cast.CFrame * GROUND, 3, 12, Vector3.new(0.25, 0.1, 0.9), BLUE, 0.2, 1)
	starPop(cast, 1, 1.8, 40)
	return new
end

local function evolveGrown(): Model
	local new, cast = model("EvolveBabyToGrown", 3, false)
	for i = 0, 2 do
		circle(
			new,
			"Comet" .. i .. "_",
			cast.CFrame * CFrame.new(0, -1.5 + i * 0.4, 0),
			3 - i * 0.5,
			16,
			Vector3.new(0.2, 0.2, 0.9),
			BLUE,
			i * 0.25,
			1 - i * 0.2
		)
	end
	starPop(cast, 1, 2.2, 40)
	emitter(cast, "BlueDust", {
		texture = SMOKE,
		at = 1,
		count = 30,
		color = BLUE,
		size = { 2, 4, 5 },
		life = { 0.6, 1.1 },
		speed = { 10, 18 },
		spread = 180,
		drag = 4,
	})
	emitter(cast, "Armour", {
		texture = SPARK,
		at = 1.4,
		count = 20,
		color = GOLD,
		size = { 1, 0.6, 0 },
		life = { 0.3, 0.5 },
	})
	return new
end

local function evolveApex(): Model
	local new, cast = model("EvolveGrownToApex", 3.6, false)
	local floor = cast.CFrame * GROUND
	local star = solid(
		new,
		"FallingStar",
		Vector3.one * 1.4,
		cast.CFrame * CFrame.new(0, 30, 0),
		WHITE,
		0,
		1,
		0
	)
	star.Shape = Enum.PartType.Ball
	star:SetAttribute("MoveBy", Vector3.new(0, -26, 0))
	local pillar = solid(
		new,
		"Pillar",
		Vector3.new(30, 0.5, 0.5),
		floor * CFrame.new(0, 15, 0) * CFrame.Angles(0, 0, math.pi / 2),
		BLUE,
		1,
		0.9,
		0.3
	)
	pillar.Shape = Enum.PartType.Cylinder
	pillar:SetAttribute("GrowTo", Vector3.new(30, 8, 8))
	disc(new, "FloorGlow", 14, floor, DEEP, 1.2, 2, 0.6)
	circle(new, "Constellation", floor, 7, 18, Vector3.one * 0.45, WHITE, 1.4, 1.6)
	circle(
		new,
		"Halo",
		cast.CFrame * CFrame.new(0, 3.5, 0),
		2.2,
		8,
		Vector3.new(0.2, 0.2, 0.8),
		GOLD,
		1.8,
		1.4
	)
	starPop(cast, 1, 3, 50)
	return new
end

return function(): string
	local vfx = assert(ReplicatedStorage:FindFirstChild("VFX"), "Run BuildPowerVfx first")
	local powers = assert(vfx:FindFirstChild("Powers"), "Run BuildPowerVfx first")
	for _, new in { starDrop(), gravityUp() } do
		new:SetAttribute(
			"VisualFamily",
			if new.Name == "StarDrop" then "Vortex_Rain" else "Pillar_Nova"
		)
		local old = powers:FindFirstChild(new.Name)
		if old then
			old:Destroy()
		end
		new.Parent = powers
	end

	local creatures = vfx:FindFirstChild("Creatures")
	if creatures == nil then
		local folder = Instance.new("Folder")
		folder.Name = "Creatures"
		folder.Parent = vfx
		creatures = folder
	end
	assert(creatures, "no Creatures folder")
	local old = creatures:FindFirstChild("LunarDrakino")
	if old then
		old:Destroy()
	end
	local mine = Instance.new("Folder")
	mine.Name = "LunarDrakino"
	local list = {
		bonk(),
		ultimate(),
		wingStars(),
		pawStar(),
		cometTrail(),
		happyBurst(),
		eggHatch(),
		evolveBaby(),
		evolveGrown(),
		evolveApex(),
	}
	for _, new in list do
		new.Parent = mine
	end
	mine.Parent = creatures
	return `StarDrop, GravityUp and {#list} Lunar Drakino effects built`
end
