--!strict
-- Walks the creatures around their plots (client only). The path is a pure
-- function of each creature's seed and the server time (shared/CreatureRoam),
-- so nothing is sent while they move. Rigged creatures play their walk clip;
-- the rest hop.
--
-- It also grows them: each client scales its own copy to the size of the Level
-- attribute, because the server cannot rescale a model that clients move
-- without pulling it apart (see GrowthService).

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local CreatureRoam = require(ReplicatedStorage.Shared.CreatureRoam)
local CreatureVisuals = require(ReplicatedStorage.Shared.CreatureVisuals)
local RoamPath = require(ReplicatedStorage.Shared.Math.RoamPath)

local ROAM = Config.Plot.Roam
local ANIMATIONS = Config.CreatureAnimations
local GROW = Config.LevelUp
local EASING_STYLE: Enum.EasingStyle = (Enum.EasingStyle :: any)[GROW.EasingStyle]
local EASING_DIRECTION: Enum.EasingDirection = (Enum.EasingDirection :: any)[GROW.EasingDirection]

type Walker = {
	model: Model,
	seed: number,
	origin: CFrame,
	offset: CFrame, -- at the current scale
	builtOffset: CFrame, -- at builtScale
	builtScale: number,
	scale: number,
	fromScale: number,
	toScale: number,
	growAge: number, -- seconds into the size change
	sinceScale: number, -- seconds since the last ScaleTo
	rigged: boolean,
	yaw: number?,
	levelWatch: RBXScriptConnection,
	eatWatch: RBXScriptConnection,
	pulseAge: number, -- seconds since the last bite
}

local PULSE = Config.Feed.Pulse

local RoamController = {}

local walkers: { [Model]: Walker } = {}
local connection: RBXScriptConnection? = nil

-- Swaps between the default and walk states, leaving any other state the
-- server has set (fed, stolen and so on) alone.
local function setWalking(model: Model, walking: boolean)
	local state = model:GetAttribute(ANIMATIONS.StateAttribute)
	local wanted = if walking then ROAM.WalkState else ANIMATIONS.DefaultState
	if
		state ~= wanted
		and (state == nil or state == ROAM.WalkState or state == ANIMATIONS.DefaultState)
	then
		model:SetAttribute(ANIMATIONS.StateAttribute, wanted)
	end
end

local function setScale(walker: Walker, scale: number)
	walker.scale = scale
	walker.sinceScale = 0
	walker.model:ScaleTo(scale)
	-- The ground offset grows with it, so the feet stay on the floor.
	local offset = walker.builtOffset
	walker.offset = offset.Rotation + offset.Position * (scale / walker.builtScale)
end

local function levelScale(model: Model, fallback: number): number
	local level = model:GetAttribute(GROW.Attribute)
	return if typeof(level) == "number"
		then CreatureVisuals.scaleFor(model, level) or fallback
		else fallback
end

local function grow(walker: Walker, deltaTime: number)
	walker.growAge += deltaTime
	walker.sinceScale += deltaTime
	if walker.growAge >= GROW.TweenSeconds then
		setScale(walker, walker.toScale)
	elseif walker.sinceScale >= GROW.TweenStepSeconds then
		local time = walker.growAge / GROW.TweenSeconds
		local alpha = TweenService:GetValue(time, EASING_STYLE, EASING_DIRECTION)
		setScale(walker, walker.fromScale + (walker.toScale - walker.fromScale) * alpha)
	end
end

-- A bite: stretches up, squashes down and settles (8.2a). ScaleTo is uniform,
-- so it is a size wobble rather than a true squash.
local function pulse(walker: Walker, deltaTime: number)
	walker.pulseAge += deltaTime
	walker.sinceScale += deltaTime
	if walker.pulseAge >= PULSE.Seconds then
		setScale(walker, walker.toScale)
	elseif walker.sinceScale >= GROW.TweenStepSeconds then
		local time = walker.pulseAge / PULSE.Seconds
		local wave = math.sin(time * math.pi * 2 * PULSE.Waves) * (1 - time)
		setScale(walker, walker.toScale * (1 + PULSE.Size * wave))
	end
end

local function move(walker: Walker, now: number, deltaTime: number)
	local x, z, dx, dz, walking = RoamPath.sample(CreatureRoam.params, walker.seed, now)

	local target = CreatureRoam.yaw(dx, dz)
	local yaw = walker.yaw or target
	local turn = (target - yaw + math.pi) % (2 * math.pi) - math.pi
	local limit = ROAM.TurnSpeed * deltaTime
	yaw += math.clamp(turn, -limit, limit)
	walker.yaw = yaw

	local height = 0
	if walker.rigged then
		setWalking(walker.model, walking)
	elseif walking then
		height = math.abs(math.sin(now * math.pi * ROAM.HopsPerSecond)) * ROAM.HopHeight
	end

	walker.model:PivotTo(
		walker.origin * CFrame.new(x, height, z) * CFrame.Angles(0, yaw, 0) * walker.offset
	)
end

local function step(deltaTime: number)
	local camera = Workspace.CurrentCamera
	if camera == nil then
		return
	end
	local eye = camera.CFrame.Position
	local now = Workspace:GetServerTimeNow()
	for _, walker in walkers do
		if (walker.origin.Position - eye).Magnitude <= ROAM.UpdateRange then
			if walker.growAge < GROW.TweenSeconds then
				grow(walker, deltaTime)
			elseif walker.pulseAge < PULSE.Seconds then
				pulse(walker, deltaTime)
			end
			move(walker, now, deltaTime)
		end
	end
end

local function remove(instance: Instance)
	local walker = walkers[instance :: Model]
	if walker then
		walker.levelWatch:Disconnect()
		walker.eatWatch:Disconnect()
	end
	walkers[instance :: Model] = nil
	if next(walkers) == nil and connection then
		connection:Disconnect()
		connection = nil
	end
end

local function add(instance: Instance)
	if not instance:IsA("Model") or not instance:IsDescendantOf(Workspace) then
		return
	end
	local seed = instance:GetAttribute(ROAM.SeedAttribute)
	local origin = instance:GetAttribute(ROAM.OriginAttribute)
	local offset = instance:GetAttribute(ROAM.OffsetAttribute)
	local builtScale = instance:GetAttribute(ROAM.ScaleAttribute)
	if
		typeof(seed) ~= "number"
		or typeof(origin) ~= "CFrame"
		or typeof(offset) ~= "CFrame"
		or typeof(builtScale) ~= "number"
	then
		warn(`[RoamController] {instance:GetFullName()} is missing its roam attributes`)
		return
	end
	local walker: Walker = {
		model = instance,
		seed = seed,
		origin = origin,
		offset = offset,
		builtOffset = offset,
		builtScale = builtScale,
		scale = builtScale,
		fromScale = builtScale,
		toScale = builtScale,
		growAge = GROW.TweenSeconds,
		sinceScale = 0,
		rigged = instance:GetAttribute(ANIMATIONS.SetAttribute) ~= nil,
		yaw = nil,
		levelWatch = instance:GetAttributeChangedSignal(GROW.Attribute):Connect(function()
			local grown = walkers[instance]
			grown.fromScale = grown.scale
			grown.toScale = levelScale(instance, grown.scale)
			grown.growAge = 0
		end),
		pulseAge = PULSE.Seconds,
		eatWatch = instance:GetAttributeChangedSignal(Config.Feed.EatAttribute):Connect(function()
			walkers[instance].pulseAge = 0
		end),
	}
	-- It may have grown since the server built it.
	local scale = levelScale(instance, builtScale)
	walker.toScale = scale
	setScale(walker, scale)
	walkers[instance] = walker
	if connection == nil then
		connection = RunService.PreRender:Connect(step)
	end
end

function RoamController.start()
	CollectionService:GetInstanceAddedSignal(ROAM.Tag):Connect(add)
	CollectionService:GetInstanceRemovedSignal(ROAM.Tag):Connect(remove)
	for _, instance in CollectionService:GetTagged(ROAM.Tag) do
		add(instance)
	end
end

return RoamController
