--!strict
-- Walks the creatures around their plots (client only). The path is a pure
-- function of each creature's seed and the server time (shared/CreatureRoam),
-- so nothing is sent while they move. Rigged creatures play their walk clip;
-- the rest hop.

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local CreatureRoam = require(ReplicatedStorage.Shared.CreatureRoam)
local RoamPath = require(ReplicatedStorage.Shared.Math.RoamPath)

local ROAM = Config.Plot.Roam
local ANIMATIONS = Config.CreatureAnimations

type Walker = {
	model: Model,
	seed: number,
	origin: CFrame,
	offset: CFrame,
	rigged: boolean,
	yaw: number?,
	offsetWatch: RBXScriptConnection,
}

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
			move(walker, now, deltaTime)
		end
	end
end

local function remove(instance: Instance)
	local walker = walkers[instance :: Model]
	if walker then
		walker.offsetWatch:Disconnect()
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
	if typeof(seed) ~= "number" or typeof(origin) ~= "CFrame" or typeof(offset) ~= "CFrame" then
		warn(`[RoamController] {instance:GetFullName()} is missing its roam attributes`)
		return
	end
	local walker: Walker = {
		model = instance,
		seed = seed,
		origin = origin,
		offset = offset,
		rigged = instance:GetAttribute(ANIMATIONS.SetAttribute) ~= nil,
		yaw = nil,
		offsetWatch = instance:GetAttributeChangedSignal(ROAM.OffsetAttribute):Connect(function()
			-- The server rescales it while a creature grows (step 2.7b).
			local changed = instance:GetAttribute(ROAM.OffsetAttribute)
			if typeof(changed) == "CFrame" then
				walkers[instance].offset = changed
			end
		end),
	}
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
