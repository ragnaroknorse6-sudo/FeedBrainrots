--!strict
-- Keeps the local player out of locked bases (Util/LockBarrier):
-- walking, dashing, a jetpack and, through hold(), the parachute flight in
-- DropController. Server: LockBarrierService.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local LockBarrier = require(ReplicatedStorage.Shared.Util.LockBarrier)

local FLYING = Config.Drop.FlyingAttribute
local JETTING = Config.Jetpack.ActiveAttribute
local REVENGE = Config.Defence.Revenge
local BARRIER = Config.LockShield.Barrier

local LockBarrierController = {}

local player = Players.LocalPlayer
local barriers: { [Model]: LockBarrier.LockBarrier } = {}

-- The owner, on foot or flying; and a robbed player with a free steal-back
-- (Revenge Mark), only with their feet on the ground.
local function mayPass(plot: Model, height: number): boolean
	local owner = plot:GetAttribute("OwnerUserId")
	if owner == player.UserId then
		return true
	end
	local character = player.Character
	local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
	if
		character == nil
		or humanoid == nil
		or humanoid.FloorMaterial == Enum.Material.Air -- jumping, falling or gliding in
		or height > BARRIER.WalkInHeight
		or character:GetAttribute(FLYING) ~= nil
		or character:GetAttribute(JETTING) == true
	then
		return false
	end
	local untilTime = player:GetAttribute(`{REVENGE.RightPrefix}{owner}`)
	return typeof(untilTime) == "number" and Workspace:GetServerTimeNow() < untilTime
end

-- Where a player at `position` may really be, and which way the shield they
-- met faces (nil if they met none). Nobody can rest on top: it carries them off.
function LockBarrierController.hold(position: Vector3, dt: number): (Vector3, Vector3?)
	for _, barrier in barriers do
		local out = barrier:check(position, mayPass)
		if out then
			local normal = barrier:normal(out)
			local flat = Vector3.new(normal.X, 0, normal.Z)
			local downhill = if flat.Magnitude > 1e-3 then flat.Unit else Vector3.xAxis
			return out + downhill * (BARRIER.SlideSpeed * normal.Y * dt), normal
		end
	end
	return position, nil
end

local function step(dt: number)
	local character = player.Character
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	if
		character == nil
		or root == nil
		or not root:IsA("BasePart")
		or character:GetAttribute(FLYING) ~= nil -- the flight calls hold() itself
	then
		return
	end
	local out, normal = LockBarrierController.hold(root.Position, dt)
	if normal then
		root.CFrame = root.CFrame.Rotation + out
		local velocity = root.AssemblyLinearVelocity
		root.AssemblyLinearVelocity = velocity - normal * math.min(velocity:Dot(normal), 0)
	end
end

function LockBarrierController.start()
	local plots = Workspace:WaitForChild("Plots")
	local function add(child: Instance)
		if child:IsA("Model") and barriers[child] == nil then
			barriers[child] = LockBarrier.new(child, 0)
		end
	end
	plots.ChildAdded:Connect(add)
	plots.ChildRemoved:Connect(function(child: Instance)
		barriers[child :: Model] = nil
	end)
	for _, child in plots:GetChildren() do
		add(child)
	end
	RunService.PostSimulation:Connect(step)
end

return LockBarrierController
