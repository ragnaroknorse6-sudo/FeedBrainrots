--!strict
-- The launch pad's spring jump: the coil squashes, shoots the disc up and
-- wobbles to rest. Cosmetic, so every client plays it for the pads it sees.
--
-- The kit's meshes are one per colour (assets/world/WorldKit_build.py), so the
-- disc is moved and the meshes holding the coil are stretched from its foot.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local Config = require(ReplicatedStorage.Shared.Config)

local SPRING = Config.Drop.Spring

type Rest = { part: BasePart, size: Vector3, cframe: CFrame, rides: boolean }

local PadSpring = {}

local playing: { [Model]: number } = {} -- seconds since the pad was fired

-- The coil's length, as a multiple of its rest length, `t` seconds in.
local function stretch(t: number): number
	if t < SPRING.SquashSeconds then
		return 1 + (SPRING.Squash - 1) * math.sin(t / SPRING.SquashSeconds * math.pi / 2)
	end
	local since = t - SPRING.SquashSeconds
	if since < SPRING.ReleaseSeconds then
		return SPRING.Squash + (SPRING.Stretch - SPRING.Squash) * since / SPRING.ReleaseSeconds
	end
	since -= SPRING.ReleaseSeconds
	local wobble = math.exp(-since * SPRING.Damping) * math.cos(since * SPRING.Frequency)
	return 1 + (SPRING.Stretch - 1) * wobble
end

-- How far the disc of `pad` is from rest, in studs, `t` seconds after firing.
function PadSpring.lift(pad: Model, t: number): number
	return (stretch(t) - 1) * (SPRING.DiscHeight - SPRING.FootHeight) * pad:GetScale()
end

function PadSpring.play(pad: Model)
	if playing[pad] then
		return
	end
	playing[pad] = 0

	local foot = pad:GetPivot().Position.Y + SPRING.FootHeight * pad:GetScale()
	local rest: { Rest } = {}
	for _, part in pad:GetDescendants() do
		if part:IsA("BasePart") then
			table.insert(rest, {
				part = part,
				size = part.Size,
				cframe = part.CFrame,
				rides = table.find(SPRING.DiscParts, part.Name) ~= nil,
			})
		end
	end

	local connection: RBXScriptConnection
	connection = RunService.PreSimulation:Connect(function(dt: number)
		local t = (playing[pad] :: number) + dt
		playing[pad] = t
		local over = t >= SPRING.SettleSeconds or pad.Parent == nil
		local length = if over then 1 else stretch(t)
		local lift = if over then 0 else PadSpring.lift(pad, t)
		for _, item in rest do
			local position = item.cframe.Position
			if item.rides then
				item.part.CFrame = item.cframe + Vector3.yAxis * lift
			else
				-- The pieces are upright, so Y is the height.
				local size = item.size
				item.part.Size = Vector3.new(size.X, size.Y * length, size.Z)
				local y = foot + (position.Y - foot) * length
				item.part.CFrame = item.cframe + Vector3.yAxis * (y - position.Y)
			end
		end
		if over then
			connection:Disconnect()
			playing[pad] = nil
		end
	end)
end

return PadSpring
