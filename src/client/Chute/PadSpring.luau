--!strict
-- The launch pad's spring jump: the platform dips, kicks up on its hinge and
-- wobbles to rest. Cosmetic, so every client plays it for the pads it sees.
--
-- In the pad model (assets/world/launchpad), parts named Deck* swing about the
-- Hinge part and parts named Spring* stretch from their feet to follow.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local Config = require(ReplicatedStorage.Shared.Config)

local SPRING = Config.Drop.Spring

type Rest = { part: BasePart, size: Vector3, cframe: CFrame }

local PadSpring = {}

local playing: { [Model]: number } = {} -- seconds since the pad was fired

-- The spring's stretch, where 1 is rest, `t` seconds in.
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

-- The hinge, the platform's resting tilt and how far along it a rider stands.
local function geometry(pad: Model): (CFrame?, number, number)
	local hinge = pad:FindFirstChild("Hinge")
	local deck = pad:FindFirstChild("DeckCollider")
	if not (hinge and hinge:IsA("BasePart") and deck and deck:IsA("BasePart")) then
		return nil, 0, 0
	end
	local tilt = math.asin(deck.CFrame.LookVector.Y)
	return hinge.CFrame, tilt, (deck.Position - hinge.Position).Magnitude
end

local function swing(t: number): number
	return (stretch(t) - 1) * math.rad(SPRING.SwingDegrees)
end

-- How far a rider on `pad` is from rest, in studs, `t` seconds after firing.
function PadSpring.lift(pad: Model, t: number): number
	local hinge, tilt, ride = geometry(pad)
	if hinge == nil then
		return 0
	end
	return (math.sin(tilt + swing(t)) - math.sin(tilt)) * ride
end

function PadSpring.play(pad: Model)
	if playing[pad] then
		return
	end
	local hinge, tilt = geometry(pad)
	if hinge == nil then
		return
	end
	playing[pad] = 0

	local decks: { Rest } = {}
	local springs: { Rest } = {}
	for _, part in pad:GetDescendants() do
		if part:IsA("BasePart") then
			local group = if part.Name:match("^Deck")
				then decks
				elseif part.Name:match("^Spring") then springs
				else nil
			if group then
				table.insert(group, { part = part, size = part.Size, cframe = part.CFrame })
			end
		end
	end

	local connection: RBXScriptConnection
	connection = RunService.PreSimulation:Connect(function(dt: number)
		local t = (playing[pad] :: number) + dt
		playing[pad] = t
		local over = t >= SPRING.SettleSeconds or pad.Parent == nil
		local angle = if over then 0 else swing(t)
		local turn = hinge * CFrame.Angles(angle, 0, 0)
		for _, item in decks do
			item.part.CFrame = turn * hinge:ToObjectSpace(item.cframe)
		end
		for _, item in springs do
			local along = -hinge:PointToObjectSpace(item.cframe.Position).Z
			local rise = along * (math.tan(tilt + angle) - math.tan(tilt))
			-- The springs are upright, so Y is the height.
			local size = item.size
			local height = math.max(size.Y + rise, 0.1)
			item.part.Size = Vector3.new(size.X, height, size.Z)
			item.part.CFrame = item.cframe + Vector3.yAxis * (height - size.Y) / 2
		end
		if over then
			connection:Disconnect()
			playing[pad] = nil
		end
	end)
end

return PadSpring
