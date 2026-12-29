--!strict
-- Mutation looks (step 2.11b). Every creature the server tagged as mutated is
-- recoloured here from its Mutation attribute, on this client only: a tint and
-- material per part (the face keeps its colours), a Highlight for models with
-- baked textures, and particles. The look is stronger at each growth stage and
-- weakest on an egg, which has no level. Rainbows cycle on one shared loop.

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Stage = require(ReplicatedStorage.Shared.Math.Stage)
local Trove = require(ReplicatedStorage.Shared.Util.Trove)

local FX = Config.MutationFx
local LEVEL = Config.LevelUp.Attribute

type Original = {
	part: BasePart,
	color: Color3,
	material: Enum.Material,
	reflectance: number,
}

type Dressed = {
	model: Model,
	trove: Trove.Trove,
	originals: { Original },
	highlight: Highlight?,
	emitter: ParticleEmitter?,
	rainbow: boolean,
	blend: number,
}

local MutationController = {}

local dressed: { [Model]: Dressed } = {}
local rainbows = 0
local loop: RBXScriptConnection? = nil
local accumulator = 0

local function isFace(name: string): boolean
	for _, prefix in FX.KeepPrefixes do
		if name:sub(1, #prefix) == prefix then
			return true
		end
	end
	return false
end

local function tint(entry: Dressed, color: Color3)
	for _, original in entry.originals do
		original.part.Color = original.color:Lerp(color, entry.blend)
	end
	if entry.highlight then
		entry.highlight.FillColor = color
	end
end

local function stepRainbows(dt: number)
	accumulator += dt
	if accumulator < FX.RainbowStep then
		return
	end
	accumulator = 0
	local camera = Workspace.CurrentCamera
	if camera == nil then
		return
	end
	local eye = camera.CFrame.Position
	local color = Color3.fromHSV(os.clock() / FX.RainbowSeconds % 1, 0.8, 1)
	for model, entry in dressed do
		if entry.rainbow and (model:GetPivot().Position - eye).Magnitude <= FX.Range then
			tint(entry, color)
		end
	end
end

local function undress(model: Model)
	local entry = dressed[model]
	if entry == nil then
		return
	end
	dressed[model] = nil
	for _, original in entry.originals do
		original.part.Color = original.color
		original.part.Material = original.material
		original.part.Reflectance = original.reflectance
	end
	entry.trove:Destroy()
	if entry.rainbow then
		rainbows -= 1
		if rainbows == 0 and loop then
			loop:Disconnect()
			loop = nil
		end
	end
end

-- Only creatures have a level.
local function isEgg(model: Model): boolean
	return model:GetAttribute(LEVEL) == nil
end

-- The model's row of FX.Strengths.
local function strengthOf(model: Model): number
	local level = model:GetAttribute(LEVEL)
	return if typeof(level) == "number" then Stage.def(level).mutationStrength else 1
end

local function addParticles(
	trove: Trove.Trove,
	model: Model,
	look: any,
	color: Color3,
	strength: any
): ParticleEmitter?
	local root = model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart", true)
	local def = look.particle
	if root == nil or def == nil then
		return nil
	end
	local emitter = Instance.new("ParticleEmitter")
	emitter.Texture = def.texture
	emitter.Color = ColorSequence.new(color)
	emitter.LightEmission = 0.8
	emitter.Rate = def.rate * strength.rate
	emitter.Speed = NumberRange.new(def.speed)
	emitter.SpreadAngle = Vector2.new(180, 180)
	emitter.Lifetime = FX.Lifetime
	emitter.Acceleration = Vector3.yAxis * def.rise
	emitter.Size = NumberSequence.new(def.size * strength.size, 0)
	if isEgg(model) then
		-- The shell is solid, so sparkles made inside it would not show.
		emitter.ZOffset = root.Size.Magnitude / 2
		emitter.Rate *= FX.Egg.ParticleRate
		emitter.Size = NumberSequence.new(def.size * strength.size * FX.Egg.ParticleSize, 0)
	end
	emitter.Parent = root
	trove:Add(emitter)
	return emitter
end

local function dress(model: Model): Dressed?
	undress(model)
	local id = model:GetAttribute(FX.Attribute)
	local look = if typeof(id) == "string" then FX.Looks[id] else nil
	if look == nil then
		return nil
	end
	local strength = FX.Strengths[strengthOf(model)]
	local entry: Dressed = {
		model = model,
		trove = Trove.new(),
		originals = {},
		highlight = nil,
		emitter = nil,
		rainbow = look.rainbow == true,
		blend = look.blend * strength.blend,
	}
	local textured = false
	for _, part in model:GetDescendants() do
		if not part:IsA("BasePart") or isFace(part.Name) then
			continue
		end
		table.insert(entry.originals, {
			part = part,
			color = part.Color,
			material = part.Material,
			reflectance = part.Reflectance,
		})
		if look.material then
			part.Material = look.material
		end
		part.Reflectance = look.reflectance
		if
			(part:IsA("MeshPart") and part.TextureID ~= "")
			or part:FindFirstChildWhichIsA("SurfaceAppearance")
		then
			textured = true
		end
	end
	local egg = isEgg(model)
	local glow = model:GetAttribute(FX.GlowAttribute) == true
	if textured or egg or glow then
		local highlight = Instance.new("Highlight")
		highlight.FillTransparency = if textured then FX.HighlightTransparency else 1
		highlight.OutlineTransparency = if egg then FX.Egg.OutlineTransparency else 1
		if glow then
			highlight.FillTransparency = FX.Glow.FillTransparency
			highlight.FillColor = (Config.Collection.MutationColors :: any)[id]
			highlight.OutlineTransparency = FX.Glow.OutlineTransparency
		end
		highlight.OutlineColor = (Config.Collection.MutationColors :: any)[id]
		highlight.DepthMode = Enum.HighlightDepthMode.Occluded
		highlight.Parent = model
		entry.trove:Add(highlight)
		entry.highlight = highlight
	end
	entry.emitter = addParticles(
		entry.trove,
		model,
		look,
		(Config.Collection.MutationColors :: any)[id],
		strength
	)
	tint(entry, look.color)
	dressed[model] = entry
	if entry.rainbow then
		rainbows += 1
		if loop == nil then
			loop = RunService.Heartbeat:Connect(stepRainbows)
		end
	end
	return entry
end

local watches: { [Model]: Trove.Trove } = {}

local function add(instance: Instance)
	if not instance:IsA("Model") or watches[instance] then
		return
	end
	-- A better mutation replaces the look, with a burst of particles.
	-- So does a new growth stage.
	local watch = Trove.new()
	watches[instance] = watch
	local strength = strengthOf(instance)
	local function redress()
		strength = strengthOf(instance)
		local entry = dress(instance)
		if entry and entry.emitter then
			entry.emitter:Emit(FX.ChangeBurst)
		end
	end
	watch:Connect(instance:GetAttributeChangedSignal(FX.Attribute), redress)
	watch:Connect(instance:GetAttributeChangedSignal(FX.GlowAttribute), redress)
	watch:Connect(instance:GetAttributeChangedSignal(LEVEL), function()
		if strengthOf(instance) ~= strength then
			redress()
		end
	end)
	-- The model's parts can replicate just after its tag.
	task.defer(function()
		if watches[instance] then
			dress(instance)
		end
	end)
end

local function remove(instance: Instance)
	local model = instance :: Model
	local watch = watches[model]
	if watch then
		watch:Destroy()
		watches[model] = nil
	end
	undress(model)
end

function MutationController.start()
	CollectionService:GetInstanceAddedSignal(FX.Tag):Connect(add)
	CollectionService:GetInstanceRemovedSignal(FX.Tag):Connect(remove)
	for _, instance in CollectionService:GetTagged(FX.Tag) do
		add(instance)
	end
end

return MutationController
