-- Builds the floating islands, their waterfalls and the lighting from
-- Config.Scenery. Run in Studio in Edit mode (command bar), after
-- studio_setup.luau, with the three islands of assets/world/islands imported
-- (3D Importer or upload, then left in Workspace or ServerStorage). Safe to run
-- again: it rebuilds Workspace.Scenery and the islands under Workspace.World.
-- It removes the world kit's ground, clouds and rings (run studio_setup.luau to
-- get them back). The sky (and the water in it) is left alone, and no terrain is
-- filled.

local CollectionService = game:GetService("CollectionService")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")

-- A copy, so Config edits made since the last require are read.
local configCopy = ReplicatedStorage.Shared.Config:Clone()
configCopy.Name = "ConfigForSceneryBuild"
configCopy.Parent = ReplicatedStorage.Shared
local Config = require(configCopy)
local World, Scenery = Config.World, Config.Scenery
local Mist = Scenery.Mist

local function folder(name: string, parent: Instance): Folder
	local found = parent:FindFirstChild(name)
	if found == nil then
		found = Instance.new("Folder")
		found.Name = name
		found.Parent = parent
	end
	return found :: Folder
end

-- Templates ---------------------------------------------------------------------

local templates = folder(Scenery.TemplateFolder, ServerStorage)

local function has(part: Instance, text: string): boolean
	return string.find(part.Name, text, 1, true) ~= nil
end

local function any(part: Instance, texts: { string }): boolean
	for _, text in texts do
		if has(part, text) then
			return true
		end
	end
	return false
end

local function yawOf(vector: Vector3): number
	return math.atan2(-vector.Z, vector.X)
end

-- The imported model, sized and with its pivot on the island's origin, however
-- the importer turned or scaled it.
local function template(name: string): Model
	local model = templates:FindFirstChild(name)
		or workspace:FindFirstChild(name)
		or ServerStorage:FindFirstChild(name)
	assert(model and model:IsA("Model"), `import assets/world/islands/{name}.fbx first`)
	model.Parent = templates
	local layout = Scenery.Layout[name]

	local grass: MeshPart?, rock: MeshPart? = nil, nil
	-- Inserted models are packages; the islands are local copies.
	for _, link in model:GetDescendants() do
		if link:IsA("PackageLink") then
			link:Destroy()
		end
	end
	for _, part in model:GetDescendants() do
		if part:IsA("MeshPart") then
			if has(part, "_Collision") then
				part:Destroy()
				continue
			end
			if has(part, "_Grass") then
				grass = part
			-- Anchored to the end: _FloatRock10 must not match.
			elseif string.find(part.Name, "_FloatRock1$") then
				rock = part
			end
			part.Anchored = true
			part.CanCollide = any(part, Scenery.Surfaces.Solid)
			part.CanTouch = false
			part.CanQuery = part.CanCollide
			part.CastShadow = not any(part, Scenery.Surfaces.NoShadow)
			part.DoubleSided = true
			if any(part, Scenery.Grass.Parts) then
				part.TextureID = ""
				part.Material = Enum.Material.Grass
				part.Color = Scenery.Grass.Color
			end
		end
	end
	assert(grass and rock, `{name} is missing its _Grass or _FloatRock1 mesh`)

	model:ScaleTo(model:GetScale() * layout.GrassWidth / grass.Size.X)
	local turn = yawOf(rock.Position - grass.Position)
		- yawOf(layout.RockCentre - layout.GrassCentre)
	model.PrimaryPart = nil
	model.WorldPivot = CFrame.new(grass.Position)
		* CFrame.Angles(0, turn, 0)
		* CFrame.new(-layout.GrassCentre)
	return model
end

local base = template(Scenery.BaseIsland)
local floaterTemplates = {}
for key, name in Scenery.FloaterIslands do
	floaterTemplates[key] = template(name)
end

-- Scenery -------------------------------------------------------------------------

local old = workspace:FindFirstChild("Scenery")
if old then
	old:Destroy()
end

local function model(name: string, parent: Instance): Model
	local result = Instance.new("Model")
	result.Name = name
	-- Seen from far off, past the streaming radius.
	result.ModelStreamingMode = Enum.ModelStreamingMode.Persistent
	result.Parent = parent
	return result
end

local root = folder("Scenery", workspace)
local floaters, falls, air = model("Islands", root), model("Waterfalls", root), model("Air", root)
local pools = model("Pools", root)

local function scenic(part: BasePart, parent: Instance)
	part.Anchored = true
	part.CanCollide = false
	part.CanTouch = false
	part.CanQuery = false
	part.CastShadow = false
	part.Parent = parent
end

local function direction(bearing: number): Vector3
	return CFrame.Angles(0, math.rad(bearing), 0).LookVector
end

-- An invisible box that particles come out of.
local function source(name: string, size: Vector3, position: Vector3, parent: Instance): Part
	local part = Instance.new("Part")
	part.Name = name
	part.Size = size
	part.Position = position
	part.Transparency = 1
	scenic(part, parent)
	return part
end

local function mist(parent: Instance, size: number, rate: number, transparency: number)
	local emitter = Instance.new("ParticleEmitter")
	emitter.Name = "Mist"
	emitter.Texture = Mist.Texture
	emitter.Color = ColorSequence.new(Mist.Color)
	emitter.Size = NumberSequence.new(size * 0.6, size)
	emitter.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.3, transparency),
		NumberSequenceKeypoint.new(0.7, transparency),
		NumberSequenceKeypoint.new(1, 1),
	})
	emitter.Lifetime = NumberRange.new(Mist.Lifetime * 0.8, Mist.Lifetime)
	emitter.Rate = rate
	emitter.Speed = NumberRange.new(1, 4)
	emitter.SpreadAngle = Vector2.new(180, 180)
	emitter.Rotation = NumberRange.new(0, 360)
	emitter.RotSpeed = NumberRange.new(-3, 3)
	emitter.Shape = Enum.ParticleEmitterShape.Box
	emitter.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
	emitter.LightInfluence = 0.6
	emitter.Parent = parent
end

-- Spray running down a fall until it fades out far below the islands.
local function spray(top: Vector3, bottom: Vector3, scale: number, width: number)
	local Fall = Scenery.Fall
	local bulk = math.clamp(scale, Fall.MinBulk, Fall.MaxBulk)
	local outward = ((bottom - top) * Vector3.new(1, 0, 1)).Unit
	local mouth = top + (outward * Fall.Out - Vector3.yAxis * Fall.Sink) * bulk
	local length = math.max(mouth.Y - Fall.Bottom, 100)
	-- A box lying across the stream, so the spray leaves the whole lip.
	local box = Vector3.new(width, Fall.Mouth.X * scale, Fall.Mouth.Y * scale)
	local anchor = source("Fall", box, mouth, falls)
	anchor.CFrame = CFrame.lookAt(mouth, Vector3.new(bottom.X, mouth.Y, bottom.Z))

	-- Drops fall from the top under their own gravity.
	local drops = Instance.new("ParticleEmitter")
	drops.Name = "Spray"
	drops.Texture = Mist.Texture
	drops.Color = ColorSequence.new(Fall.Color)
	drops.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0, Fall.TopSize * bulk),
		NumberSequenceKeypoint.new(Fall.SizeAt, Fall.Size * bulk),
		NumberSequenceKeypoint.new(1, Fall.SpreadSize * bulk),
	})
	drops.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, Fall.TopTransparency),
		NumberSequenceKeypoint.new(Fall.SizeAt, Fall.Transparency),
		NumberSequenceKeypoint.new(Fall.FadeAt, Fall.Transparency),
		NumberSequenceKeypoint.new(1, 1),
	})
	drops.Squash = NumberSequence.new(Fall.Squash)
	drops.Orientation = Enum.ParticleOrientation.FacingCameraWorldUp
	drops.Lifetime = NumberRange.new(math.sqrt(2 * length / Fall.Gravity))
	drops.Rate = Fall.Rate
	drops.Speed = NumberRange.new(Fall.Speed.X, Fall.Speed.Y)
	drops.SpreadAngle = Vector2.new(Fall.Spread, Fall.Spread)
	drops.EmissionDirection = Enum.NormalId.Bottom
	drops.Acceleration = Vector3.new(0, -Fall.Gravity, 0)
	drops.LightEmission = Fall.Glow
	drops.LightInfluence = 1
	drops.Parent = anchor
end

-- A plain sheet of water between two points: it starts along `flow` there and
-- ends along `flowEnd`, both at right angles to `across`.
local function sheet(
	holder: BasePart,
	from: Vector3,
	flow: Vector3,
	to: Vector3,
	flowEnd: Vector3,
	across: Vector3
): Beam
	local function attach(at: Vector3, along: Vector3): Attachment
		local attachment = Instance.new("Attachment")
		attachment.Parent = holder
		attachment.WorldCFrame = CFrame.fromMatrix(at, along, across)
		return attachment
	end

	local beam = Instance.new("Beam")
	beam.Attachment0 = attach(from, flow)
	beam.Attachment1 = attach(to, flowEnd)
	beam.FaceCamera = false
	beam.LightEmission = 0
	beam.LightInfluence = 1
	beam.Parent = holder
	return beam
end

local poolRock: MeshPart? = nil
for _, part in base:GetDescendants() do
	if part:IsA("MeshPart") and string.find(part.Name, `{Scenery.Pool.Rock}$`) then
		poolRock = part
	end
end
assert(poolRock, `{Scenery.BaseIsland} is missing its {Scenery.Pool.Rock} mesh`)

-- A rock-ringed pool behind the lip at `top`, cut off where it pours over.
local function pool(top: Vector3, outward: Vector3, radius: number, scale: number)
	local Pool = Scenery.Pool
	local bulk = math.clamp(scale, Scenery.Fall.MinBulk, Scenery.Fall.MaxBulk)
	local parent = model("Pool", pools)
	local holder = source("Water", Vector3.one, top, parent)
	local across = outward:Cross(Vector3.yAxis)
	local spill = Pool.Spill * radius
	-- How far behind the edge the circle's centre is for the cut to be `spill`.
	local back = math.sqrt(radius ^ 2 - (spill / 2) ^ 2)
	local edge = top + outward * Pool.Overhang * bulk
	local centre = edge - outward * back
	local cut = math.acos(back / radius)

	-- The bed, then the surface over it, in strips from the far side to the lip.
	local layers = {
		{ height = Pool.BedHeight, color = Pool.BedColor, transparency = 0 },
		{ height = Pool.Height, color = Pool.Color, transparency = Pool.Transparency },
	}
	for _, layer in layers do
		local lift = Vector3.yAxis * layer.height
		for slice = 1, Pool.Slices do
			local first = math.pi + (cut - math.pi) * (slice - 1) / Pool.Slices
			local last = math.pi + (cut - math.pi) * slice / Pool.Slices
			local strip = sheet(
				holder,
				centre + outward * radius * math.cos(first) + lift,
				outward,
				centre + outward * radius * math.cos(last) + lift,
				outward,
				across
			)
			strip.Width0 = 2 * radius * math.sin(first)
			strip.Width1 = 2 * radius * math.sin(last)
			strip.Segments = 1
			strip.Color = ColorSequence.new(layer.color)
			strip.Transparency = NumberSequence.new(layer.transparency)
		end
	end

	-- The water bending over the edge, breaking up where the spray takes over.
	local lip = edge + Vector3.yAxis * Pool.Height
	local reach, sink = Pool.Tongue.X * bulk, Pool.Tongue.Y * bulk
	local tongue = sheet(
		holder,
		lip,
		outward,
		edge + outward * reach - Vector3.yAxis * sink,
		-Vector3.yAxis,
		across
	)
	tongue.Width0 = spill
	tongue.Width1 = spill
	tongue.CurveSize0 = reach
	tongue.CurveSize1 = sink / 2
	tongue.Segments = 12
	tongue.Color = ColorSequence.new(Pool.Color, Scenery.Fall.Color)
	tongue.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, Pool.Transparency),
		NumberSequenceKeypoint.new(0.5, Pool.Transparency),
		NumberSequenceKeypoint.new(1, 1),
	})

	local foam = source("Foam", Vector3.new(spill, 0.2, 2), lip, parent)
	foam.CFrame = CFrame.lookAt(lip, lip + outward)
	local froth = Instance.new("ParticleEmitter")
	froth.Name = "Froth"
	froth.Texture = Mist.Texture
	froth.Color = ColorSequence.new(Scenery.Fall.Color)
	froth.Size = NumberSequence.new(Pool.FoamSize * bulk)
	froth.Transparency = NumberSequence.new(0.4, 1)
	froth.Lifetime = NumberRange.new(Pool.FoamLifetime.X, Pool.FoamLifetime.Y)
	froth.Rate = Pool.FoamRate
	froth.Speed = NumberRange.new(Pool.FoamSpeed.X, Pool.FoamSpeed.Y)
	froth.SpreadAngle = Vector2.new(30, 30)
	froth.LightInfluence = 1
	froth.Parent = foam

	-- Slow rings on the surface, so the pool is not a flat disc.
	local middle = centre + Vector3.yAxis * (Pool.Height + 0.1)
	local calm = source("Ripples", Vector3.new(radius, 0.1, radius), middle, parent)
	local ripple = Instance.new("ParticleEmitter")
	ripple.Name = "Ripple"
	ripple.Texture = Mist.Texture
	ripple.Color = ColorSequence.new(Scenery.Fall.Color)
	ripple.Size = NumberSequence.new(radius * 0.2, radius * 0.6)
	ripple.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.3, Pool.RippleTransparency),
		NumberSequenceKeypoint.new(1, 1),
	})
	ripple.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
	ripple.Lifetime = NumberRange.new(3)
	ripple.Rate = Pool.RippleRate
	ripple.Speed = NumberRange.new(0.05)
	ripple.Rotation = NumberRange.new(0, 360)
	ripple.LightInfluence = 1
	ripple.Parent = calm

	-- Rocks round the bank, leaving the spill open.
	local random = Random.new(math.floor(math.abs(top.X) + math.abs(top.Z)))
	for index = 0, Pool.Rocks - 1 do
		local angle = cut + (2 * math.pi - 2 * cut) * index / (Pool.Rocks - 1)
		local size = Pool.RockSize * scale * random:NextNumber(0.7, 1.4)
		local rock = (poolRock :: MeshPart):Clone()
		rock.Size = rock.Size * (size / rock.Size.X)
		local out = outward * math.cos(angle) + across * math.sin(angle)
		-- The mesh is mostly a spike underneath, so only its crown shows.
		local height = size * 0.45 - rock.Size.Y / 2
		local turn = CFrame.Angles(0, random:NextNumber(0, 2 * math.pi), 0)
		rock.CFrame = CFrame.new(centre + out * (radius + size * 0.2) + Vector3.yAxis * height)
			* turn
		scenic(rock, parent)
	end
end

-- A copy of a template with a pool spilling over at each of its falls.
-- Far copies drop detail nobody can see from that distance.
local function island(
	source_: Model,
	name: string,
	at: CFrame,
	scale: number,
	parent: Instance,
	keep: boolean? -- full detail however far
): Model
	local copy = source_:Clone()
	copy.Name = name
	copy:ScaleTo(copy:GetScale() * scale)
	copy:PivotTo(at)
	local far = not keep and parent == floaters and at.Position.Magnitude > Scenery.FarDistance
	for _, part in copy:GetDescendants() do
		if parent == floaters and part:IsA("MeshPart") then
			local landable = any(part, Scenery.Surfaces.Landable)
			part.CanCollide = landable
			part.CanQuery = landable
			-- Collision that follows the hills, not one hull over the whole top.
			-- Set on the copy: a clone does not keep the template's setting.
			if landable then
				part.CollisionFidelity = Enum.CollisionFidelity.PreciseConvexDecomposition
			end
			part.CastShadow = false
			-- Roblox's automatic detail turns these low-poly at the distances they
			-- are seen from. The far ones are left alone: they are in haze, and full
			-- detail on all of them is too much for phones.
			if not far then
				part.RenderFidelity = Enum.RenderFidelity.Precise
			end
			if far and any(part, Scenery.FarDropParts) then
				part:Destroy()
			end
		end
	end
	copy.ModelStreamingMode = Enum.ModelStreamingMode.Persistent
	-- The pools and their spray take the place of the model's striped ribbons.
	for _, part in copy:GetDescendants() do
		if part:IsA("MeshPart") and has(part, Scenery.Surfaces.Water) then
			part:Destroy()
		end
	end
	copy.Parent = parent
	local layout = Scenery.Layout[source_.Name]
	local radius = Scenery.Pool.Radius[source_.Name] * scale
	if far then
		return copy
	end
	for index, top in layout.FallTops do
		local head = at:PointToWorldSpace(top * scale)
		local bottom = at:PointToWorldSpace(layout.FallBottoms[index] * scale)
		local outward = ((bottom - head) * Vector3.new(1, 0, 1)).Unit
		pool(head, outward, radius, scale)
		spray(head, bottom, scale, Scenery.Pool.Spill * radius)
	end
	return copy
end

-- The flat invisible floor of a base island.
local function ground(parent: Instance, at: CFrame, scale: number)
	local Ground, layout = Scenery.Ground, Scenery.Layout[Scenery.BaseIsland]
	local floor = model("Ground", parent)
	local thickness = Ground.Thickness

	local function solid(name: string, size: Vector3, cframe: CFrame): Part
		local part = Instance.new("Part")
		part.Name = name
		part.Size = size
		part.CFrame = cframe
		part.Transparency = 1
		part.Anchored = true
		part.CanTouch = false
		part.CastShadow = false
		part.Parent = floor
		return part
	end

	local disc = solid(
		"Disc",
		Vector3.new(thickness, 2 * Ground.DiscRadius * scale, 2 * Ground.DiscRadius * scale),
		at * CFrame.new(0, -thickness / 2, 0) * CFrame.Angles(0, 0, math.rad(90))
	)
	disc.Shape = Enum.PartType.Cylinder

	local step = 2 * math.pi / #layout.Radii
	local inner = (Ground.DiscRadius - 20) * scale
	for index, radius in layout.Radii do
		local outer = (radius - Ground.RimInset) * scale
		local angle = (index - 1) * step
		solid(
			"Rim",
			Vector3.new(outer - inner, thickness, 2 * outer * math.tan(step / 2) + 1),
			at
				* CFrame.Angles(0, angle, 0)
				* CFrame.new((outer + inner) / 2, -thickness / 2 - 0.02, 0)
		)
	end
end

local function baseIsland(
	parent: Instance,
	name: string,
	centre: Vector3,
	yaw: number,
	scale: number
)
	for _, child in parent:GetChildren() do
		if child.Name == "Island" or child.Name == "Ground" then
			child:Destroy()
		end
	end
	local at = CFrame.new(centre) * CFrame.Angles(0, math.rad(yaw), 0)
	island(base, "Island", at, scale, parent)
	ground(parent, at, scale)

	local area = Mist.ArenaArea * scale
	mist(
		source(`{name}Mist`, area, Vector3.new(centre.X, Mist.Height, centre.Z), air),
		Mist.Size,
		Mist.Rate,
		Mist.Transparency
	)

	local motes = Instance.new("ParticleEmitter")
	motes.Name = "Motes"
	motes.Color = ColorSequence.new(Scenery.Motes.Color)
	motes.Size = NumberSequence.new(Scenery.Motes.Size)
	motes.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.2, 0.2),
		NumberSequenceKeypoint.new(1, 1),
	})
	motes.LightEmission = 1
	motes.Lifetime = NumberRange.new(Scenery.Motes.Lifetime)
	motes.Rate = Scenery.Motes.Rate
	motes.Speed = NumberRange.new(0.5, 2)
	motes.SpreadAngle = Vector2.new(180, 180)
	motes.Shape = Enum.ParticleEmitterShape.Box
	motes.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
	motes.Parent = source(
		`{name}Motes`,
		Vector3.new(area.X / 2, Scenery.Motes.Height, area.Z / 2),
		centre + Vector3.yAxis * Scenery.Motes.Height,
		air
	)
end

-- World kit pieces the islands replace.
local function retire(parent: Instance)
	for _, name in Scenery.RetiredModels do
		local found = parent:FindFirstChild(name)
		if found then
			found:Destroy()
		end
	end
end

-- Moves an arena's sockets, generator points and generator to its height (the
-- island and its floor are rebuilt there). The attribute makes reruns safe.
local function raise(parent: Instance, height: number)
	local by = Vector3.yAxis * (height - (parent:GetAttribute("Height") or 0))
	for _, child in parent:GetChildren() do
		if child.Name == "Island" or child.Name == "Ground" then
			continue
		end
		if child:IsA("Model") then
			child:PivotTo(child:GetPivot() + by)
		else
			for _, part in child:GetDescendants() do
				if part:IsA("BasePart") then
					part.Position += by
				end
			end
		end
	end
	parent:SetAttribute("Height", height)
end

retire(workspace.World)
retire(workspace.World.Hub)
baseIsland(workspace.World.Hub, "Hub", Vector3.zero, 0, Scenery.HubIslandScale)
for arena, bearing in World.ArenaBearingsDegrees do
	local parent = workspace.World[`Arena{arena}`]
	retire(parent)
	local height = World.ArenaHeights[arena]
	raise(parent, height)
	local centre = direction(bearing) * World.ArenaDistance + Vector3.yAxis * height
	baseIsland(parent, `Arena{arena}`, centre, bearing, World.ArenaScale)
end

local Sea = Mist.Sea
local deck = source("CloudSea", Vector3.one, Vector3.yAxis * Sea.Height.X, air)
local random = Random.new(1)
local steps = math.floor(Sea.Radius / Sea.Spacing)
for x = -steps, steps do
	for z = -steps, steps do
		local position = Vector3.new(
			x * Sea.Spacing + random:NextNumber(-Sea.Jitter, Sea.Jitter),
			random:NextNumber(Sea.Height.X, Sea.Height.Y),
			z * Sea.Spacing + random:NextNumber(-Sea.Jitter, Sea.Jitter)
		)
		if Vector3.new(position.X, 0, position.Z).Magnitude > Sea.Radius then
			continue
		end
		local size = random:NextNumber(Sea.Size.X, Sea.Size.Y)
		local along = CFrame.Angles(0, random:NextNumber(0, 2 * math.pi), 0).RightVector
		local half = along * size / 2
		local across = along:Cross(Vector3.yAxis)
		local puff = sheet(deck, position - half, along, position + half, along, across)
		puff.Width0 = size
		puff.Width1 = size
		puff.Segments = 1
		puff.Texture = Mist.Texture
		puff.TextureMode = Enum.TextureMode.Stretch
		puff.TextureLength = 1
		puff.TextureSpeed = 0
		puff.LightInfluence = 0.6
		puff.Color = ColorSequence.new(Mist.Color)
		puff.Transparency = NumberSequence.new(Sea.Transparency)
	end
end

-- A launch pad and a secret lair marker on a secondary island, both set on its
-- ground.
local pads, lairs = model("Pads", root), folder("Lairs", root)
local lairCount = 0
local padCount = 0
local function furnish(copy: Model, position: Vector3, withLair: boolean)
	local Pad = Scenery.SecondaryPad
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Include
	params.FilterDescendantsInstances = { copy }
	local function surfaceAt(at: Vector3): Vector3
		local from = Vector3.new(at.X, position.Y + Pad.RayHeight, at.Z)
		local hit = workspace:Raycast(from, -Vector3.yAxis * 2 * Pad.RayHeight, params)
		assert(hit, `no ground on {copy.Name}`)
		return hit.Position
	end

	if withLair then
		lairCount += 1
		local lair = Instance.new("Part")
		lair.Name = `SecretLair{lairCount}`
		lair.Size = World.LairSize
		lair.Position = surfaceAt(position) + Vector3.yAxis * World.LairSize.Y / 2
		lair.Transparency = World.MarkerTransparency
		scenic(lair, lairs)
		lair:SetAttribute(World.LairIdAttribute, lairCount)
		CollectionService:AddTag(lair, World.SecretLairTag)
	end

	local source_ = ServerStorage:FindFirstChild(World.PadTemplateName)
	assert(source_ and source_:IsA("Model"), "run studio_setup.luau first: no launch pad")
	padCount += 1
	local pad = source_:Clone()
	pad.Name = `LaunchPad{padCount}`
	pad:ScaleTo(Pad.Scale)
	local towardsHub = -Vector3.new(position.X, 0, position.Z).Unit
	local out = copy:GetExtentsSize().X / 2 * Pad.Out
	local foot = surfaceAt(position + towardsHub * out)
	pad:PivotTo(CFrame.new(foot - Vector3.yAxis * World.LaunchPadSink * Pad.Scale))
	pad.ModelStreamingMode = Enum.ModelStreamingMode.Persistent
	CollectionService:AddTag(pad, Config.Drop.Launch.PadTag)
	pad.Parent = pads
end

for index, entry in Scenery.Floaters do
	local position = direction(entry.bearing) * entry.distance + Vector3.yAxis * entry.height
	local at = CFrame.new(position) * CFrame.Angles(0, math.rad(entry.yaw), 0)
	local copy = island(
		floaterTemplates[entry.island],
		`Island{entry.island}{index}`,
		at,
		entry.scale,
		floaters,
		entry.secondary
	)
	-- Every big island gets a pad; only the secondary ones also get a lair.
	if entry.secondary or entry.scale >= Scenery.SecondaryPad.MinScale then
		furnish(copy, position, entry.secondary == true)
	end
	mist(
		source(
			`Island{index}Mist`,
			Vector3.new(200, 60, 200) * entry.scale,
			position - Vector3.yAxis * 150 * entry.scale,
			air
		),
		120 * entry.scale,
		Mist.FloaterRate,
		Mist.Transparency
	)
end

-- Falling off respawns the player.
workspace.FallenPartsDestroyHeight = Scenery.RespawnHeight

-- Lighting ----------------------------------------------------------------------

local function apply(instance: Instance, values: { [string]: any })
	for property, value in values do
		(instance :: any)[property] = value
	end
end

local function effect(className: string, name: string): Instance
	local found = Lighting:FindFirstChild(name)
	if found == nil then
		found = Instance.new(className)
		found.Name = name
		found.Parent = Lighting
	end
	return found :: Instance
end

apply(Lighting, Scenery.Lighting)
apply(
	Lighting:FindFirstChildOfClass("Atmosphere") or effect("Atmosphere", "Atmosphere"),
	Scenery.Atmosphere
)
apply(effect("ColorCorrectionEffect", "SceneryColour"), Scenery.ColorCorrection)
apply(effect("BloomEffect", "SceneryBloom"), Scenery.Bloom)
apply(effect("SunRaysEffect", "ScenerySunRays"), Scenery.SunRays)
apply(effect("DepthOfFieldEffect", "SceneryDepth"), Scenery.DepthOfField)
for _, child in Lighting:GetChildren() do
	if child:IsA("Sky") then
		apply(child, Scenery.Sky)
	end
end

configCopy:Destroy()
game:GetService("ChangeHistoryService"):SetWaypoint("Build floating islands")
return `built {#floaters:GetChildren()} floating islands and {#falls:GetChildren()} fall effects`
