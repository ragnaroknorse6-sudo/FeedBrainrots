--!strict
-- One Arcane Shield, the dome over a locked base (Config.LockShield). It rises
-- when made, drifts, and falls when told to. All parts are local, see-through
-- to clicks and rays, and never solid.
--
--   ArcaneShield.prepare() -- once, yields
--   local shield = ArcaneShield.new(cframe, parent)
--   shield:step(dt) -- every frame; false once it has finished falling
--   shield:fall()
--   shield:destroy()

local AssetService = game:GetService("AssetService")
local ContentProvider = game:GetService("ContentProvider")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local SHIELD = require(ReplicatedStorage.Shared.Config).LockShield
local HEX = SHIELD.Hex
local GROUND = SHIELD.Ground
local SPARKS = SHIELD.Sparks

type Layer = {
	part: BasePart,
	dome: boolean, -- or lying flat
	mesh: SpecialMesh?, -- the dome's pictures; its edge is a MeshPart
	decal: Decal?,
	scale: number,
	height: number,
	transparency: number,
	spin: number, -- radians per second
}

type Data = {
	model: Model,
	origin: CFrame,
	layers: { Layer },
	hex: Decal,
	sparks: ParticleEmitter,
	clock: number,
	grown: number, -- 0 flat, 1 full
	flash: number, -- 1 as the honeycomb lights up, then to 0
	falling: boolean,
}

local ArcaneShield = {}
ArcaneShield.__index = ArcaneShield

-- ForceField only glows on a MeshPart, which takes a moment to load.
local edgeTemplate: MeshPart? = nil

export type ArcaneShield = typeof(setmetatable({} :: Data, ArcaneShield))

local function ghost(part: BasePart, name: string)
	part.Name = name
	part.Anchored = true
	part.CanCollide, part.CanTouch, part.CanQuery = false, false, false
	part.CastShadow = false
end

local function newPart(name: string, size: Vector3): Part
	local part = Instance.new("Part")
	ghost(part, name)
	part.Size = size
	part.Transparency = 1
	return part
end

local function newDecal(part: Part, image: string, tint: Vector3, face: Enum.NormalId): Decal
	local decal = Instance.new("Decal")
	decal.Texture = image
	decal.Color3 = Color3.new(tint.X, tint.Y, tint.Z) -- over 1 glows
	decal.Face = face
	decal.Transparency = 1
	decal.Parent = part
	return decal
end

local function dome(name: string, scale: number): (Part, SpecialMesh)
	local radius = SHIELD.Radius * scale
	local part = newPart(name, Vector3.new(radius * 2, SHIELD.Height * scale, radius * 2))
	local mesh = Instance.new("SpecialMesh")
	mesh.MeshType = Enum.MeshType.FileMesh
	mesh.MeshId = SHIELD.Mesh
	mesh.Parent = part
	return part, mesh
end

local function newSparks(part: Part): ParticleEmitter
	local sparks = Instance.new("ParticleEmitter")
	sparks.Texture = SPARKS.Image
	sparks.Rate = SPARKS.Rate
	sparks.Lifetime = SPARKS.Lifetime
	sparks.Speed = SPARKS.Speed
	sparks.EmissionDirection = Enum.NormalId.Top
	sparks.Shape = Enum.ParticleEmitterShape.Cylinder
	sparks.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface
	sparks.Orientation = Enum.ParticleOrientation.FacingCameraWorldUp
	sparks.LightEmission = 1
	sparks.LightInfluence = 0
	sparks.Brightness = SPARKS.Brightness
	sparks.Color = ColorSequence.new(SPARKS.Color)
	sparks.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0),
		NumberSequenceKeypoint.new(0.2, SPARKS.Size, SPARKS.Size / 2),
		NumberSequenceKeypoint.new(1, 0),
	})
	sparks.Parent = part
	return sparks
end

-- Loads the glowing edge, then the pictures, so the first shield is not blank.
-- Shields made before the edge is ready go without it.
function ArcaneShield.prepare()
	local ok, result = pcall(function()
		return AssetService:CreateMeshPartAsync(Content.fromUri(SHIELD.Mesh))
	end)
	if not ok then
		warn(`[ArcaneShield] no edge glow: {result}`)
	else
		local edge = result :: MeshPart
		ghost(edge, "Edge")
		edge.Material = Enum.Material.ForceField
		edge.Color = SHIELD.Edge.Color
		edgeTemplate = edge
	end
	local sample = ArcaneShield.new(CFrame.identity, nil)
	ContentProvider:PreloadAsync({ sample.model })
	sample:destroy()
end

function ArcaneShield.new(origin: CFrame, parent: Instance?): ArcaneShield
	local model = Instance.new("Model")
	model.Name = "ArcaneShield"
	local layers: { Layer } = {}

	for _, def in SHIELD.Layers do
		local part, mesh = dome(def.name, def.scale)
		table.insert(layers, {
			part = part,
			dome = true,
			mesh = mesh,
			decal = newDecal(part, def.image, def.tint, Enum.NormalId.Front),
			scale = def.scale,
			height = 0,
			transparency = def.transparency,
			spin = math.rad(def.spin),
		})
		part.Parent = model
	end

	if edgeTemplate then
		local edge = edgeTemplate:Clone()
		edge.Parent = model
		table.insert(layers, {
			part = edge,
			dome = true,
			scale = SHIELD.Edge.Scale,
			height = 0,
			transparency = 0,
			spin = 0,
		})
	end

	local hexPart, hexMesh = dome("Hex", HEX.Scale)
	local hex = newDecal(hexPart, HEX.Image, HEX.Tint, Enum.NormalId.Front)
	hexPart.Parent = model
	table.insert(layers, {
		part = hexPart,
		dome = true,
		mesh = hexMesh,
		scale = HEX.Scale,
		height = 0,
		transparency = 1,
		spin = 0,
	})

	local width = SHIELD.Radius * 2 / GROUND.RimFraction
	for _, def in GROUND.Layers do
		local part = newPart(def.name, Vector3.new(width, 0.05, width))
		table.insert(layers, {
			part = part,
			dome = false,
			decal = newDecal(part, def.image, def.tint, Enum.NormalId.Top),
			scale = 1,
			height = def.height,
			transparency = 0,
			spin = math.rad(def.spin),
		})
		part.Parent = model
	end

	-- An upright band around the rim: a cylinder emitter's axis is the part's Y.
	local band =
		newPart("Sparks", Vector3.new(SHIELD.Radius * 2, SPARKS.BandHeight, SHIELD.Radius * 2))
	band.CFrame = origin * CFrame.new(0, SPARKS.BandHeight / 2, 0)
	band.Parent = model
	local sparks = newSparks(band)

	local self = setmetatable({
		model = model,
		origin = origin,
		layers = layers,
		hex = hex,
		sparks = sparks,
		clock = 0,
		grown = 0,
		flash = 1,
		falling = false,
	}, ArcaneShield)
	self:step(0)
	model.Parent = parent
	sparks:Emit(SPARKS.Burst)
	return self
end

function ArcaneShield.step(self: ArcaneShield, dt: number): boolean
	self.clock += dt
	local wasGrown = self.grown
	if self.falling then
		self.grown = math.max(self.grown - dt / SHIELD.FallSeconds, 0)
	else
		self.grown = math.min(self.grown + dt / SHIELD.RiseSeconds, 1)
	end
	local changing = self.grown ~= wasGrown or self.clock == 0

	-- Rising, the dome swells out of the ground; falling, it fades where it is.
	local eased =
		TweenService:GetValue(self.grown, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
	local tall = if self.falling then 1 else SHIELD.StartHeight + (1 - SHIELD.StartHeight) * eased

	for _, layer in self.layers do
		local mesh = layer.mesh
		if changing then
			local decal = layer.decal
			local transparency = 1 - (1 - layer.transparency) * eased
			if decal then
				decal.Transparency = transparency
			elseif layer.transparency < 1 then
				layer.part.Transparency = transparency
			end
			if layer.dome then
				local radius = SHIELD.Radius * layer.scale
				local height = SHIELD.Height * layer.scale * tall
				if mesh then
					mesh.Scale = Vector3.new(radius, height, radius)
				else
					layer.part.Size = Vector3.new(radius * 2, height, radius * 2)
				end
			end
		end
		if changing or layer.spin ~= 0 then
			-- The dome's mesh is drawn upwards from its part's middle.
			local height = if layer.dome then -SHIELD.Sink else layer.height
			layer.part.CFrame = self.origin
				* CFrame.new(0, height, 0)
				* CFrame.Angles(0, layer.spin * self.clock, 0)
		end
	end

	if self.flash > 0 then
		self.flash = math.max(self.flash - dt / HEX.Seconds, 0)
		self.hex.Transparency = 1 - self.flash * (if self.falling then eased else 1)
	end
	return not (self.falling and self.grown == 0)
end

function ArcaneShield.fall(self: ArcaneShield)
	if not self.falling then
		self.falling = true
		self.flash = 1
		self.sparks.Enabled = false
	end
end

function ArcaneShield.destroy(self: ArcaneShield)
	self.model:Destroy()
end

return ArcaneShield
