--!strict
-- The duel arena's falls and fountains move your own character
-- (client only). assets/duel_arena/studio/BuildArenaWater marks where; the
-- pool itself is terrain water, handled by PondWaterController.

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local TUNING = require(ReplicatedStorage.Shared.Config).Duel.Water

type Zone = { frame: CFrame, half: Vector3, push: Vector3, hold: boolean }

local ArenaWaterController = {}

local player = Players.LocalPlayer
local zones: { [Instance]: Zone } = {}

local function add(item: Instance)
	local push = item:GetAttribute("Push")
	if item:IsA("BasePart") and typeof(push) == "Vector3" then
		zones[item] = {
			frame = item.CFrame,
			half = item.Size / 2,
			push = push,
			hold = item:GetAttribute("Hold") == true,
		}
	end
end

local function step(dt: number)
	local character = player.Character
	local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
	local root = if humanoid then humanoid.RootPart else nil
	if humanoid == nil or root == nil or root.Anchored then
		return
	end
	local at = root.Position
	local zone: Zone? = nil
	local nearest = math.huge
	for _, other in zones do
		local off = other.frame:PointToObjectSpace(at)
		local half = other.half
		if
			math.abs(off.X) <= half.X
			and math.abs(off.Y) <= half.Y
			and math.abs(off.Z) <= half.Z
			and off.Magnitude < nearest
		then
			zone, nearest = other, off.Magnitude
		end
	end
	if zone == nil then
		return
	end
	local target = zone.push
	if zone.hold then
		-- slower towards the top, so the jet holds you up there
		local left = zone.half.Y - zone.frame:PointToObjectSpace(at).Y
		target *= math.min(left / TUNING.HoldReach, 1)
	end
	local gap = target - root.AssemblyLinearVelocity
	if zone.hold then
		-- a jet leaves walking alone, so you can step off it, and carries your weight
		gap *= Vector3.yAxis
		root:ApplyImpulse(Vector3.yAxis * Workspace.Gravity * root.AssemblyMass * dt)
	end
	root:ApplyImpulse(gap * root.AssemblyMass * math.min(TUNING.Grip * dt, 1))
end

function ArenaWaterController.start()
	CollectionService:GetInstanceAddedSignal(TUNING.Tag):Connect(add)
	CollectionService:GetInstanceRemovedSignal(TUNING.Tag):Connect(function(item: Instance)
		zones[item] = nil
	end)
	for _, item in CollectionService:GetTagged(TUNING.Tag) do
		add(item)
	end
	RunService.PreSimulation:Connect(step)
end

return ArenaWaterController
