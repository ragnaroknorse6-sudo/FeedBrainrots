--!strict
-- Turns Recipes, Looks and Sprites into CreatureVfx.rbxm, without Studio:
--
--   lune run BuildCreatureVfx            (Lune 0.10.4)
--
-- Put the folder it holds in ReplicatedStorage.VFX. PlayCreatureVfx, inside it,
-- plays the effects. It also writes preview/effects.json for preview.py.
--
-- VFX.Creatures
--   Shared, Elements.[Element], [Line], Mutations.[Mutation]
--       one Model per effect. PrimaryPart Body is the creature's chest; Foe is
--       the target. Attributes: Duration, or Loops when it runs until stopped.
--   Looks      colours and shapes of every line and mutation
--   Textures   picture ids, one attribute each. Empty = a Roblox picture
--
-- On every emitter: At, EmitCount or EmitSeconds, Sprite, Role (its colour).

local fs = require("@lune/fs")
local roblox = require("@lune/roblox")
local serde = require("@lune/serde")

local Instance, Enum = roblox.Instance :: any, roblox.Enum :: any
local Vector2, Vector3, CFrame = roblox.Vector2, roblox.Vector3, roblox.CFrame
local Color3, ColorSequence = roblox.Color3, roblox.ColorSequence
local NumberRange = roblox.NumberRange
local NumberSequence, NumberSequenceKeypoint = roblox.NumberSequence, roblox.NumberSequenceKeypoint

-- The data files are written for Studio too, so they use the Color3 global.
local luau = require("@lune/luau")
local function data(name: string): any
	return luau.load(fs.readFile(`{name}.luau`), {
		debugName = name,
		environment = { Color3 = Color3 },
	})()
end
local Looks, Recipes, Sprites = data("Looks"), data("Recipes"), data("Sprites")
for line, rows in data("LineRecipes") do
	Recipes.Lines[line] = rows
end

local PARTICLES = "rbxasset://textures/particles/"
local FALLBACK: { [string]: string } = {
	Glow = "explosion01_core_main.dds",
	Smoke = "smoke_main.dds",
	Flame = "fire_main.dds",
	Ring = "explosion01_shockwave_main.dds",
	RingThin = "explosion01_shockwave_main.dds",
	Corona = "explosion01_shockwave_main.dds",
	Vortex = "explosion01_shockwave_main.dds",
}
local ROLES = { P = "primary", S = "secondary", A = "accent" }
local ANCHORS: { [string]: { any } } = { -- owner, place in studs
	Chest = { "Body", Vector3.new(0, 0, 0) },
	Ground = { "Body", Vector3.new(0, -2.4, 0) },
	Mouth = { "Body", Vector3.new(0, 0.8, -1.8) },
	LeftHand = { "Body", Vector3.new(-1.8, -0.2, -1.2) },
	RightHand = { "Body", Vector3.new(1.8, -0.2, -1.2) },
	Sky = { "Body", Vector3.new(0, 4, 0) },
	Hit = { "Foe", Vector3.new(0, 0, 0) },
	HitGround = { "Foe", Vector3.new(0, -2.4, 0) },
}
local REACH = 14 -- studs between the two in the template
local FLIGHT = 0.25 -- seconds an Orb flies
local DROP = 9 -- studs above its target a Fall starts
local GENTLE = {
	Cloud = true,
	Clover = true,
	Mushroom = true,
	Note = true,
	Moth = true,
	Silk = true,
	Cell = true,
	Bubble = true, -- these fall slowly
	Petal = true,
	Snowflake = true,
	Feather = true,
	Leaf = true,
	Star4 = true,
	Star5 = true,
	Ember = true,
	Crescent = true,
	Prism = true,
	Smoke = true,
	Bit = true,
	Motif = true,
}
local LONG =
	{ Blade = true, Thorn = true, Comet = true, Spark = true, IceSpike = true, Beamlet = true } -- point the way they fly
local UPRIGHT = {
	Tree = true,
	Mushroom = true,
	Cloud = true,
	Splash = true,
	Shell = true,
	Lotus = true,
	Taco = true,
} -- stand on the ground
local ON_GROUND = { RingThin = true, Vortex = true, Sigil = true }
local BOLD: { [string]: number } =
	{ -- small loose pieces are drawn bigger than written, big ones as written
		Burst = 1.8,
		Spray = 1.8,
		Rise = 1.7,
		Fount = 1.7,
		Fall = 1.6,
		Suck = 1.7,
		Halo = 1.6,
		Aura = 1.9,
		Trail = 1.6,
		Floor = 1.4,
	}
local BOLD_UNTIL = 3 -- studs; from here on nothing is added
local DARK = 0.2 -- colours below this brightness cover instead of shine

type Layer = {
	kind: string,
	sprite: string?,
	s: number,
	n: number?,
	t: number,
	d: number?,
	v: number?,
	c: string?,
	at: string?,
}

local pictures: { [string]: boolean } = {}
for _, entry in fs.readDir("sprites") do
	pictures[(entry:gsub("%.png$", ""))] = true
end
local FOODS = {}
for _, group in Recipes.Order do
	for _, id in group.ids do
		local food = id:match("^Food(.+)")
		if food then
			FOODS[food] = true
		end
	end
end

local function parse(recipe: string, where: string): { Layer }
	local layers = {}
	for _, text in recipe:split("|") do
		local layer: any = { s = 2, t = 0 }
		for i, token in text:gsub("^%s+", ""):gsub("%s+$", ""):split(" ") do
			if i == 1 then
				local parts = token:split(":")
				layer.kind, layer.sprite = parts[1], parts[2]
				continue
			end
			local key, value = token:sub(1, 1), token:sub(2)
			if key == "@" then
				assert(ANCHORS[value], `{where}: no place "{token}"`)
				layer.at = value
			elseif key == "c" then
				layer.c = value
			else
				assert(key:match("[sntdv]"), `{where}: "{token}"?`)
				layer[key] = assert(tonumber(value), `{where}: "{token}"?`)
			end
		end
		local role = ({ Motif = 1, Bit = 1, Print = 1, Sigil = 1 } :: any)[layer.sprite]
		assert(
			layer.sprite == nil or role or pictures[layer.sprite],
			`{where}: no picture "{layer.sprite}"`
		)
		table.insert(layers, layer)
	end
	return layers
end

local function sequence(points: { { number } }): any
	local keys = {}
	for _, point in points do
		table.insert(keys, NumberSequenceKeypoint.new(point[1], point[2]))
	end
	return NumberSequence.new(keys)
end
local FADE_OUT = sequence({ { 0, 0 }, { 0.55, 0.1 }, { 1, 1 } })
local FADE_BOTH = sequence({ { 0, 1 }, { 0.25, 0.1 }, { 0.7, 0.15 }, { 1, 1 } })

local function tint(new: any, c: string?, sprite: string?)
	if c == nil and sprite and FOODS[sprite] then
		c = "W"
	end
	local role = ROLES[c or "P"]
	local color = if c and c:sub(1, 1) == "#" then Color3.fromHex(c) else Color3.new(1, 1, 1)
	new:SetAttribute("Role", role) -- nil keeps the colour it has now
	new.Color = if new.ClassName == "PointLight" then color else ColorSequence.new(color)
	return if role then 1 else math.max(color.R, color.G, color.B)
end

type Shape = {
	size: any,
	life: number,
	count: number?,
	seconds: number?,
	rate: number?,
	speed: number?,
	spread: number?,
	pull: number?,
	drag: number?,
	spin: number?,
	turn: boolean?,
	flat: boolean?,
	fade: any?,
	locked: boolean?,
	z: number?,
	glow: number?,
	steady: boolean?,
}

-- One emitter. Speeds and lives vary a little unless `steady`.
local function emitter(parent: any, sprite: string, layer: Layer, shape: Shape): any
	local new = Instance.new("ParticleEmitter")
	new.Name = sprite
	new.Enabled = false
	new:SetAttribute("Sprite", sprite)
	new.Texture = PARTICLES
		.. (
			FALLBACK[sprite] or if sprite:find("Sigil$") then FALLBACK.Ring else "sparkles_main.dds"
		)
	new:SetAttribute("At", layer.t)
	new:SetAttribute("EmitCount", shape.count)
	new:SetAttribute("EmitSeconds", shape.seconds)
	new.Rate = shape.rate or 0
	new.Size = shape.size
	new.Transparency = shape.fade or FADE_OUT
	local low = if shape.steady then 1 else 0.7
	new.Lifetime = NumberRange.new(shape.life * low, shape.life)
	local speed = shape.speed or 0
	new.Speed = NumberRange.new(speed * low, speed)
	local spread = shape.spread or 0
	new.SpreadAngle = Vector2.new(spread, spread)
	new.Acceleration = Vector3.new(0, shape.pull or 0, 0)
	new.Drag = shape.drag or 0
	local spin = shape.spin or 0
	if LONG[sprite] and speed > 0 and not shape.flat then
		new.Orientation = Enum.ParticleOrientation.VelocityParallel
	else
		new.Rotation = if shape.turn then NumberRange.new(0, 360) else NumberRange.new(0)
		new.RotSpeed = if shape.steady then NumberRange.new(spin) else NumberRange.new(-spin, spin)
	end
	if shape.flat then
		new.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
		new.Speed = NumberRange.new(math.max(speed, 0.05))
	end
	new.LockedToPart = shape.locked == true
	new.ZOffset = shape.z or 0
	local bright = tint(new, layer.c, sprite)
	new.LightEmission = if bright < DARK or FOODS[sprite]
		then 0
		else shape.glow or (if sprite == "Smoke" then 0.25 else 0.7)
	new.LightInfluence = 0
	new.Parent = parent
	return new
end

local function size(...: number): any -- start, 15%, end
	local a, b, c = ...
	return sequence({ { 0, a }, { 0.15, b }, { 1, c } })
end

local function invisible(model: any, name: string, extent: any, at: any): any
	local new = Instance.new("Part")
	new.Name = name
	new.Size = extent
	new.CFrame = at
	new.Anchored = true
	new.CanCollide = false
	new.CanQuery = false
	new.CanTouch = false
	new.CastShadow = false
	new.Transparency = 1
	new.Parent = model
	return new
end

local function build(id: string, recipe: string, where: string): any
	local model = Instance.new("Model")
	model.Name = id
	local owners: { [string]: any } = { Body = invisible(model, "Body", Vector3.one, CFrame.new()) }
	model.PrimaryPart = owners.Body
	local anchors: { [string]: any } = {}
	local loops, finish, orb = false, 0, nil :: any

	local function anchor(name: string): any
		if anchors[name] == nil then
			local place = ANCHORS[name]
			if owners[place[1]] == nil then
				owners.Foe = invisible(model, "Foe", Vector3.one, CFrame.new(0, 0, -REACH))
				owners.Foe:SetAttribute("OnFoe", true)
			end
			local new = Instance.new("Attachment")
			new.Name = name
			new.CFrame = CFrame.new(place[2])
			new.Parent = owners[place[1]]
			anchors[name] = new
		end
		return anchors[name]
	end
	local function placed(name: string, up: number): any
		local owner = anchor(name).Parent
		return owner.CFrame * CFrame.new(ANCHORS[name][2] + Vector3.new(0, up, 0))
	end
	local function region(kindName: string, extent: any, name: string, up: number): any
		local new = invisible(model, kindName, extent, placed(name, up))
		new:SetAttribute("OnFoe", if ANCHORS[name][1] == "Foe" then true else nil)
		return new
	end
	local function raised(name: string, up: number): any -- an attachment a bit higher
		local new = Instance.new("Attachment")
		new.Name = "Raised"
		new.CFrame = CFrame.new(ANCHORS[name][2] + Vector3.new(0, up, 0))
		new.Parent = anchor(name).Parent
		return new
	end

	for i, layer in parse(recipe, where) :: { any } do
		local kind, n, v = layer.kind, layer.n, layer.v
		local bold = 1 + ((BOLD[kind] or 1) - 1) * math.clamp((BOLD_UNTIL - layer.s) / 1.6, 0, 1)
		local s = layer.s * bold
		local sprite = layer.sprite or "Glow"
		local at = layer.at
		local life = 0.6
		local ends = 0
		if kind == "Burst" then
			life = 0.9
			emitter(anchor(at or "Chest"), sprite, layer, {
				size = size(s * 0.4, s, 0),
				life = life,
				count = n or 12,
				speed = v or 12 + 7 * s,
				spread = 180,
				drag = 3.5,
				pull = -6,
				spin = 200,
				turn = true,
			})
		elseif kind == "Spray" then
			life = 0.5
			emitter(anchor(at or "Chest"), sprite, layer, {
				size = size(s * 0.5, s, s * 0.6),
				life = life,
				count = n or 14,
				speed = v or 30,
				spread = 13,
				drag = 0.8,
				spin = 160,
				turn = true,
			}).EmissionDirection =
				Enum.NormalId.Front
		elseif kind == "Rise" then
			life = 1.1
			local base = region("Rise", Vector3.new(4.5, 0.2, 4.5), at or "Ground", 0)
			emitter(base, sprite, layer, {
				size = size(0, s, s * 0.3),
				life = life,
				count = n or 10,
				speed = v or 8,
				spread = 6,
				drag = 0.6,
				spin = 60,
				fade = FADE_BOTH,
			})
		elseif kind == "Fount" then
			life = 1
			emitter(anchor(at or "Ground"), sprite, layer, {
				size = size(s * 0.4, s, s * 0.4),
				life = life,
				count = n or 14,
				speed = v or 17 + 2.5 * s,
				spread = 24,
				pull = -38,
				spin = 220,
				turn = true,
			})
		elseif kind == "Fall" then
			local slow = GENTLE[sprite] == true
			local speed = v or (if slow then 8 else 28)
			life = if slow then 1.25 else DROP / speed
			local wide = if (n or 12) == 1 then 0.2 else 8
			local sky = region("Fall", Vector3.new(wide, 0.2, wide), at or "Chest", DROP)
			emitter(sky, sprite, layer, {
				size = size(s * 0.6, s, s * 0.8),
				life = life,
				count = if layer.d then nil else n or 12,
				seconds = layer.d,
				rate = if layer.d then (n or 12) / layer.d else nil,
				speed = speed,
				spread = if slow then 14 else 0,
				spin = if slow then 120 else 0,
				turn = slow,
				steady = not slow,
				fade = FADE_BOTH,
			}).EmissionDirection =
				Enum.NormalId.Bottom
			ends = layer.d or 0
		elseif kind == "Suck" then
			life = layer.d or 0.45
			local ball = region("Suck", Vector3.one * 11, at or "Chest", 0)
			local new = emitter(ball, sprite, layer, {
				size = size(0, s, s * 0.3),
				life = life,
				count = n or 16,
				speed = 5.2 / life,
				spin = 90,
				turn = true,
				steady = true,
				fade = FADE_BOTH,
			})
			new.Shape = Enum.ParticleEmitterShape.Sphere
			new.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface
			new.ShapeInOut = Enum.ParticleEmitterShapeInOut.Inward
		elseif kind == "Halo" then
			local radius = if at == "Sky" then 1.9 else 3.6
			local holder = region("Halo", Vector3.one * 0.2, at or "Chest", 0)
			holder:SetAttribute("Spin", v or 200)
			life = layer.d or 2
			for k = 1, n or 3 do
				local angle = 2 * math.pi * k / (n or 3)
				local spot = Instance.new("Attachment")
				spot.Name = `Spot{k}`
				spot.CFrame =
					CFrame.new(Vector3.new(radius * math.cos(angle), 0, radius * math.sin(angle)))
				spot.Parent = holder
				emitter(spot, sprite, layer, {
					size = size(s * 0.5, s, s),
					life = life,
					count = if layer.d then 1 else nil,
					rate = if layer.d then nil else 1,
					locked = true,
					steady = true,
					fade = FADE_BOTH,
				})
			end
			loops = loops or layer.d == nil
		elseif kind == "Aura" then
			life = 1.4
			local around = region("Aura", Vector3.one * 4.5, at or "Chest", 0)
			local new = emitter(around, sprite, layer, {
				size = size(0, s, s * 0.4),
				life = life,
				rate = n or 4,
				seconds = layer.d,
				speed = v or 1.2,
				pull = 1,
				spin = 50,
				turn = sprite ~= "Flame",
				fade = FADE_BOTH,
			})
			new.Shape = Enum.ParticleEmitterShape.Sphere
			if sprite == "Flame" then
				new.EmissionDirection = Enum.NormalId.Top
			end
			loops = loops or layer.d == nil
			ends = layer.d or 0
		elseif kind == "Trail" then
			local rate = n or 10
			local flat = (ON_GROUND[sprite] or sprite:find("Sigil$")) ~= nil and at == "Ground"
			life = if rate <= 4 and (flat or rate < 1) then math.min(2 / rate, 6) else 0.6
			local whole = flat or rate < 1
			emitter(if orb and at == nil then orb else anchor(at or "Chest"), sprite, layer, {
				size = if whole then size(s * 0.9, s, s) else size(s * 0.6, s, 0),
				life = life,
				rate = rate,
				seconds = layer.d or (if orb then FLIGHT else nil),
				speed = if flat and rate > 1 then 4 elseif whole then 0 else 1.5,
				spread = if whole then 0 else 180,
				flat = flat,
				spin = if whole then v or 25 else 90,
				turn = not whole,
				steady = whole,
				fade = FADE_BOTH,
			})
			loops = loops or (layer.d == nil and orb == nil)
			ends = layer.d or 0
		elseif kind == "Pop" then
			life = layer.d or 0.6
			local up = if (at == "Ground" or at == "HitGround") and UPRIGHT[sprite]
				then s * 0.36
				else 0
			emitter(
				if up > 0 then raised(at :: string, up) else anchor(at or "Chest"),
				sprite,
				layer,
				{
					size = sequence({
						{ 0, s * 0.3 },
						{ 0.12, s * 1.15 },
						{ 0.22, s },
						{ 1, s * 1.05 },
					}),
					life = life,
					count = 1,
					spin = v or 0,
					steady = true,
					z = 1,
					fade = sequence({ { 0, 0 }, { 0.65, 0.05 }, { 1, 1 } }),
				}
			)
		elseif kind == "Floor" then
			life = layer.d or 1
			emitter(anchor(at or "Ground"), sprite, layer, {
				size = sequence({ { 0, s * 0.4 }, { 0.15, s * 1.06 }, { 0.25, s }, { 1, s } }),
				life = life,
				count = 1,
				flat = true,
				spin = v or (if sprite == "Print" or sprite == "Crack" then 0 else 40),
				steady = true,
				fade = sequence({ { 0, 0.3 }, { 0.2, 0 }, { 0.7, 0.15 }, { 1, 1 } }),
			})
		elseif kind == "Wave" then
			life = 0.55
			for _, ring in { "Ring", "RingThin" } do
				emitter(anchor(at or "Ground"), ring, layer, {
					size = sequence({
						{ 0, s * 0.1 },
						{ 0.35, s * 0.72 },
						{ 1, if ring == "Ring" then s * 0.92 else s },
					}),
					life = life,
					count = 1,
					flat = true,
					steady = true,
				})
			end
		elseif kind == "Ring" then
			life = 0.4
			emitter(anchor(at or "Chest"), "RingThin", layer, {
				size = sequence({ { 0, s * 0.1 }, { 0.35, s * 0.75 }, { 1, s } }),
				life = life,
				count = 1,
				steady = true,
				glow = 1,
			})
		elseif kind == "Flash" then
			life = 0.28
			local spot = anchor(at or "Chest")
			emitter(spot, "Glow", layer, {
				size = sequence({ { 0, s * 0.5 }, { 0.2, s * 1.2 }, { 1, s * 0.7 } }),
				life = life,
				count = 1,
				steady = true,
				glow = 1,
				z = 1.5,
			})
			local star = emitter(spot, "Star4", layer, {
				size = sequence({ { 0, s * 0.4 }, { 0.25, s * 1.7 }, { 1, 0 } }),
				life = life,
				count = 1,
				steady = true,
				glow = 1,
				z = 2,
			})
			star:SetAttribute("Role", "secondary")
			local light = Instance.new("PointLight")
			light.Name = "Light"
			light.Enabled = false
			light.Range = math.min(s * 1.6, 40)
			light.Brightness = 3
			light.Shadows = false
			light:SetAttribute("At", layer.t)
			light:SetAttribute("Shown", life)
			tint(light, layer.c)
			light.Parent = spot
		elseif kind == "Glow" then
			life = layer.d or 0.6
			emitter(anchor(at or "Chest"), "Glow", layer, {
				size = sequence({ { 0, s * 0.4 }, { 0.3, s }, { 1, s * 0.9 } }),
				life = life,
				count = 1,
				steady = true,
				fade = FADE_BOTH,
				glow = 1,
			})
		elseif kind == "Smoke" then
			life = 1
			emitter(anchor(at or "Chest"), "Smoke", layer, {
				size = sequence({ { 0, s * 0.5 }, { 0.3, s * 1.1 }, { 1, s * 1.7 } }),
				life = life,
				count = n or 8,
				speed = v or 5 + s,
				spread = 180,
				drag = 3,
				pull = 2,
				spin = 60,
				turn = true,
				fade = sequence({ { 0, 0.25 }, { 0.4, 0.45 }, { 1, 1 } }),
			})
		elseif kind == "Slash" then
			life = 0.24
			local flat = at == "Ground" or at == "HitGround"
			for k = 1, n or 1 do
				local new = emitter(anchor(at or "Chest"), "Slash", layer, {
					size = sequence({ { 0, s * 0.6 }, { 0.3, s * 1.1 }, { 1, s * 1.2 } }),
					life = life,
					count = 1,
					flat = flat,
					steady = true,
					glow = 1,
					z = 1.5,
				})
				new:SetAttribute("At", layer.t + (k - 1) * 0.07)
				new.Rotation = NumberRange.new(((i * 77 + k * 110) % 150) - 75)
			end
			ends = ((n or 1) - 1) * 0.07
		elseif kind == "Orb" then
			life = FLIGHT
			anchor("Hit")
			orb = invisible(model, "Orb", Vector3.one * 0.4, owners.Body.CFrame)
			orb:SetAttribute("Travels", FLIGHT)
			orb:SetAttribute("At", layer.t)
			local still = {
				size = size(s * 0.7, s, s),
				life = FLIGHT,
				count = 1,
				locked = true,
				steady = true,
				fade = sequence({ { 0, 0 }, { 1, 0 } }),
			}
			emitter(orb, "Glow", { kind = "Glow", s = s, t = layer.t, c = layer.c or "S" }, {
				size = size(s, s * 1.7, s * 1.5),
				life = FLIGHT,
				count = 1,
				locked = true,
				steady = true,
				glow = 1,
			})
			local face = emitter(orb, sprite, layer, still :: any)
			face.ZOffset = 1
			if LONG[sprite] then -- lie along the flight
				face.Orientation = Enum.ParticleOrientation.VelocityParallel
				face.EmissionDirection = Enum.NormalId.Front
				face.Speed = NumberRange.new(0.05)
			else
				face.RotSpeed = NumberRange.new(700)
			end
			local top, bottom = Instance.new("Attachment"), Instance.new("Attachment")
			top.Name, bottom.Name = "TailTop", "TailBottom"
			top.CFrame, bottom.CFrame = CFrame.new(0, s * 0.35, 0), CFrame.new(0, -s * 0.35, 0)
			top.Parent, bottom.Parent = orb, orb
			local tail = Instance.new("Trail")
			tail.Name = "Tail"
			tail.Attachment0, tail.Attachment1 = top, bottom
			tail.Lifetime = 0.22
			tail.WidthScale = sequence({ { 0, 1 }, { 1, 0 } })
			tail.Transparency = sequence({ { 0, 0.1 }, { 1, 1 } })
			tail.LightEmission = 0.8
			tail.FaceCamera = true
			tail.Enabled = false
			tint(tail, layer.c, sprite)
			tail.Parent = orb
		elseif kind == "Beam" or kind == "Pillar" then
			life = layer.d or 0.6
			local from, to
			if kind == "Beam" then
				from, to = anchor(at or "Chest"), anchor("Hit")
			else
				from, to = anchor(at or "Ground"), raised(at or "Ground", 15)
			end
			for k, wide in if kind == "Beam" then { 1, 0.45 } else { 1.25, 0.3 } do
				local new = Instance.new("Beam")
				new.Name = if k == 1 then kind else kind .. "Core"
				new.Attachment0, new.Attachment1 = from, to
				new.Width0, new.Width1 = s * wide * (if kind == "Beam" then 0.7 else 1), s * wide
				new.FaceCamera = true
				new.Segments = 8
				new.LightEmission = 1
				new.LightInfluence = 0
				new.Transparency = if kind == "Beam"
					then sequence({
						{ 0, 0.3 },
						{ 0.1, if k == 1 then 0.45 else 0.05 },
						{ 1, if k == 1 then 0.45 else 0.05 },
					})
					else sequence({
						{ 0, if k == 1 then 0.4 else 0.35 },
						{ 0.5, 0.6 },
						{ 1, 1 },
					})
				new.Enabled = false
				new:SetAttribute("At", layer.t)
				new:SetAttribute("Shown", life)
				tint(new, if k == 1 then layer.c else "W")
				new.Parent = model
			end
			if kind == "Beam" then -- round light on both ends, so the beam has no cut edge
				for _, spot in { from, to } do
					emitter(spot, "Glow", layer, {
						size = size(s * 1.6, s * 2.1, s * 1.8),
						life = life,
						count = 1,
						steady = true,
						glow = 1,
						z = 1,
					})
				end
			end
		elseif kind == "Dome" then
			life = layer.d or 0
			local dome = region("Dome", Vector3.one * s, at or "Chest", 0)
			dome.Shape = Enum.PartType.Ball
			dome.Material = Enum.Material.ForceField
			dome:SetAttribute("At", layer.t)
			dome:SetAttribute("Shown", layer.d)
			dome:SetAttribute("Role", ROLES[layer.c or "P"])
			dome.Color = if layer.c and layer.c:sub(1, 1) == "#"
				then Color3.fromHex(layer.c)
				else Color3.new(1, 1, 1)
			loops = loops or layer.d == nil
		else
			error(`{where}: no kind "{kind}"`)
		end
		finish = math.max(finish, layer.t + ends + life)
	end
	if loops then
		model:SetAttribute("Loops", true)
	else
		model:SetAttribute("Duration", math.ceil(finish * 100) / 100)
	end
	return model
end

-- What preview.py needs, read back from the built instances.
local function seq(value: any): { { number } }
	local out = {}
	for _, key in value.Keypoints do
		table.insert(out, { key.Time, key.Value })
	end
	return out
end
local function rgb(c: any): { number }
	return { c.R, c.G, c.B }
end
local function describe(model: any): any
	local layers = {}
	for _, new in model:GetDescendants() do
		local owner = new.Parent
		local spot = if owner.ClassName == "Attachment" then owner.CFrame.Position else Vector3.zero
		local part = if owner.ClassName == "Attachment" then owner.Parent else owner
		local base = {
			class = new.ClassName,
			role = new:GetAttribute("Role"),
			at = new:GetAttribute("At"),
			shown = new:GetAttribute("Shown"),
		} :: any
		if new.ClassName == "ParticleEmitter" then
			local p = part.CFrame.Position
			base.pos = { p.X + spot.X, p.Y + spot.Y, p.Z + spot.Z }
			base.area = if owner == part
				then { part.Size.X, part.Size.Y, part.Size.Z }
				else { 0, 0, 0 }
			base.spin = part:GetAttribute("Spin")
			base.offset = { spot.X, spot.Y, spot.Z }
			base.travels = part:GetAttribute("Travels")
			base.sprite = new:GetAttribute("Sprite")
			base.count = new:GetAttribute("EmitCount")
			base.seconds = new:GetAttribute("EmitSeconds")
			base.rate = new.Rate
			base.size, base.fade = seq(new.Size), seq(new.Transparency)
			base.life = { new.Lifetime.Min, new.Lifetime.Max }
			base.speed = { new.Speed.Min, new.Speed.Max }
			base.spread, base.pull, base.drag = new.SpreadAngle.X, new.Acceleration.Y, new.Drag
			base.rotation = { new.Rotation.Min, new.Rotation.Max }
			base.rotspeed = { new.RotSpeed.Min, new.RotSpeed.Max }
			base.orientation = new.Orientation.Name
			base.direction = new.EmissionDirection.Name
			base.inward = new.ShapeInOut.Name == "Inward"
			base.sphere = new.Shape.Name == "Sphere"
			base.glow = new.LightEmission
			base.color = rgb(new.Color.Keypoints[1].Value)
		elseif new.ClassName == "Beam" then
			local a, b = new.Attachment0, new.Attachment1
			local pa, pb =
				a.Parent.CFrame.Position + a.CFrame.Position,
				b.Parent.CFrame.Position + b.CFrame.Position
			base.from, base.to = { pa.X, pa.Y, pa.Z }, { pb.X, pb.Y, pb.Z }
			base.width = new.Width1
			base.fade = seq(new.Transparency)
			base.color = rgb(new.Color.Keypoints[1].Value)
		elseif new.Name == "Dome" then
			local p = new.CFrame.Position
			base.pos, base.width, base.color = { p.X, p.Y, p.Z }, new.Size.X, rgb(new.Color)
		else
			continue
		end
		table.insert(layers, base)
	end
	return { duration = model:GetAttribute("Duration"), layers = layers }
end

local function folder(name: string, parent: any?): any
	local new = Instance.new("Folder")
	new.Name = name
	new.Parent = parent
	return new
end

local known: { [string]: boolean } = {}
local order = {}
for _, group in Recipes.Order do
	for _, id in group.ids do
		assert(not known[id], `{id} is listed twice`)
		known[id] = true
		table.insert(order, id)
	end
end

for _, twist in Recipes.Twists do
	known[twist] = true
end

local root = folder("Creatures")
local out = { order = Recipes.Order, looks = {}, effects = {}, text = {} } :: any
local total = 0

local function set(name: string, rows: any, parent: any, check: boolean)
	local into = folder(name, parent)
	-- Cosmic is an element and a mutation, so the preview data tells them apart.
	local key = if parent.Name == "Elements" then "Element" .. name else name
	out.effects[key], out.text[key] = {}, {}
	local ids = {}
	for id in rows do
		assert(not check or known[id], `{name}.{id} is not in Order`)
		table.insert(ids, id)
	end
	table.sort(ids)
	for _, id in ids do
		local model = build(id, rows[id][2], `{name}.{id}`)
		model.Parent = into
		out.effects[key][id] = describe(model)
		out.text[key][id] = rows[id][1]
		total += 1
	end
end

set("Shared", Recipes.Shared, root, true)
local elements = folder("Elements", root)
for element, rows in Recipes.Elements do
	set(element, rows, elements, true)
end
for line, look in Looks.Lines do
	for _, id in order do
		local own, element = Recipes.Lines[line], Recipes.Elements[look.element]
		assert(own[id] or element[id] or Recipes.Shared[id], `{line} has no {id}`)
	end
	set(line, Recipes.Lines[line], root, true)
end
local mutations = folder("Mutations", root)
for name in Looks.Mutations do
	set(name, Recipes.Mutations[name], mutations, false)
end

local looks = Instance.new("Folder")
looks.Name = "Looks"
looks.Parent = root
for kind, list in { Lines = Looks.Lines, Mutations = Looks.Mutations } :: { [string]: any } do
	for name, look in list :: any do
		local row = Instance.new("Configuration")
		row.Name = name
		out.looks[name] = { kind = kind }
		for key, value in look do
			row:SetAttribute(key, value)
			out.looks[name][key] = if type(value) == "string" then value else rgb(value)
		end
		row.Parent = looks
	end
end

local textures = Instance.new("Configuration")
textures.Name = "Textures"
for name in pictures do
	textures:SetAttribute(name, assert(Sprites[name], `{name} is not in Sprites.luau`))
end
textures.Parent = root

local player = Instance.new("ModuleScript")
player.Name = "PlayCreatureVfx"
player.Source = fs.readFile("PlayCreatureVfx.luau")
player.Parent = root

local emitters = 0
for _, new in root:GetDescendants() do
	if new.ClassName == "ParticleEmitter" then
		emitters += 1
	end
end
fs.writeFile("CreatureVfx.rbxm", roblox.serializeModel({ root }))
if not fs.isDir("preview") then
	fs.writeDir("preview")
end
fs.writeFile("preview/effects.json", serde.encode("json", out))
print(`{total} effects, {emitters} emitters, {#order} interactions per creature`)
