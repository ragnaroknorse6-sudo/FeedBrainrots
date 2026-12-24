--!strict
-- The pond fish (client only, looks only): they circle their pond, now and
-- then leap, and splash leaving and entering the water. Fish are tagged parts
-- laid by assets/world/paths_setup.luau.

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)

local FISH = Config.World.Ponds.Fish
local SPLASH = Config.World.Ponds.Splash

type Fish = {
	centre: Vector3,
	surface: number,
	orbit: number,
	turn: number, -- radians per second; the sign is the way round
	phase: number,
	jumpEvery: number,
	jumping: boolean,
}

type Splash = { anchor: Attachment, drops: ParticleEmitter, ring: ParticleEmitter }

local PondController = {}

local fishes: { [BasePart]: Fish } = {}
local splashes: { Splash } = {}
local nextSplash = 0
local parts: { BasePart } = {}
local frames: { CFrame } = {}
local random = Random.new()
local connection: RBXScriptConnection? = nil

local function emitter(parent: Attachment): ParticleEmitter
	local particles = Instance.new("ParticleEmitter")
	particles.Texture = SPLASH.Texture
	particles.Color = ColorSequence.new(SPLASH.Color)
	particles.Transparency = NumberSequence.new(0.1, 1)
	particles.LightInfluence = 0.5
	particles.Enabled = false
	particles.Parent = parent
	return particles
end

local function makeSplash(): Splash
	local anchor = Instance.new("Attachment")
	anchor.Parent = Workspace.Terrain

	local drops = emitter(anchor)
	drops.Size = NumberSequence.new(SPLASH.DropSize, 0)
	drops.Lifetime = NumberRange.new(SPLASH.DropLifetime / 2, SPLASH.DropLifetime)
	drops.Speed = NumberRange.new(SPLASH.DropSpeed.X, SPLASH.DropSpeed.Y)
	drops.SpreadAngle = Vector2.new(40, 40)
	drops.Acceleration = Vector3.new(0, -SPLASH.Gravity, 0)

	-- A ring spreading flat on the water.
	local ring = emitter(anchor)
	ring.Size = NumberSequence.new(1, SPLASH.RingSize)
	ring.Lifetime = NumberRange.new(SPLASH.RingLifetime)
	ring.Speed = NumberRange.new(0.01)
	ring.Orientation = Enum.ParticleOrientation.VelocityPerpendicular

	return { anchor = anchor, drops = drops, ring = ring }
end

local function splash(at: Vector3)
	nextSplash = nextSplash % #splashes + 1
	local one = splashes[nextSplash]
	one.anchor.WorldPosition = at
	one.drops:Emit(SPLASH.Drops)
	one.ring:Emit(2)
end

local function step()
	local camera = Workspace.CurrentCamera
	if camera == nil then
		return
	end
	local eye = camera.CFrame.Position
	local now = os.clock()
	local count = 0
	for part, fish in fishes do
		if (fish.centre - eye).Magnitude > FISH.UpdateRange then
			continue
		end
		local angle = fish.phase + now * fish.turn
		local x, z = math.cos(angle), math.sin(angle)
		local spot = fish.centre + Vector3.new(x, 0, z) * fish.orbit

		local since = (now + fish.phase * fish.jumpEvery) % fish.jumpEvery
		local jumping = since < FISH.JumpSeconds
		local height, pitch = 0, 0
		if jumping then
			local t = since / FISH.JumpSeconds
			height = 4 * t * (1 - t) * FISH.JumpHeight
			pitch = (1 - 2 * t) * math.pi / 3
		end
		if jumping ~= fish.jumping then
			fish.jumping = jumping
			splash(Vector3.new(spot.X, fish.surface, spot.Z))
		end

		-- The nose is the mesh's +X, pointing along the way round.
		local way = math.sign(fish.turn)
		local yaw = math.atan2(-x * way, -z * way)
			+ math.sin(now * FISH.WagRate + fish.phase) * FISH.Wag
		count += 1
		parts[count] = part
		frames[count] = CFrame.new(spot.X, spot.Y + height, spot.Z)
			* CFrame.Angles(0, yaw, 0)
			* CFrame.Angles(0, 0, pitch)
	end
	for index = #parts, count + 1, -1 do
		parts[index] = nil
		frames[index] = nil
	end
	Workspace:BulkMoveTo(parts, frames, Enum.BulkMoveMode.FireCFrameChanged)
end

local function remove(instance: Instance)
	fishes[instance :: BasePart] = nil
	if next(fishes) == nil and connection then
		connection:Disconnect()
		connection = nil
	end
end

local function add(instance: Instance)
	if not instance:IsA("BasePart") or not instance:IsDescendantOf(Workspace) then
		return
	end
	local centre = instance:GetAttribute(FISH.CentreAttribute)
	local radius = instance:GetAttribute(FISH.RadiusAttribute)
	local surface = instance:GetAttribute(FISH.SurfaceAttribute)
	if typeof(centre) ~= "Vector3" or typeof(radius) ~= "number" or typeof(surface) ~= "number" then
		warn(`[PondController] {instance:GetFullName()} is missing its pond attributes`)
		return
	end
	instance.CanCollide = false -- a leaping fish must not throw a swimmer
	local orbit = random:NextNumber(FISH.Orbit.X, FISH.Orbit.Y) * radius
	local way = if random:NextNumber() < 0.5 then -1 else 1
	fishes[instance] = {
		centre = centre,
		surface = surface,
		orbit = orbit,
		turn = way * random:NextNumber(FISH.Speed.X, FISH.Speed.Y) / orbit,
		phase = random:NextNumber(0, 2 * math.pi),
		jumpEvery = random:NextNumber(FISH.JumpEvery.X, FISH.JumpEvery.Y),
		jumping = false,
	}
	if connection == nil then
		connection = RunService.PreRender:Connect(step)
	end
end

function PondController.init()
	for _ = 1, SPLASH.Pool do
		table.insert(splashes, makeSplash())
	end
end

function PondController.start()
	CollectionService:GetInstanceAddedSignal(FISH.Tag):Connect(add)
	CollectionService:GetInstanceRemovedSignal(FISH.Tag):Connect(remove)
	for _, instance in CollectionService:GetTagged(FISH.Tag) do
		add(instance)
	end
end

return PondController
