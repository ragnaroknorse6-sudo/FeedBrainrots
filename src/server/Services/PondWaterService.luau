--!strict
-- PondWaterService: moves loose parts with the pond water. Floating and sinking are Roblox's own
-- (terrain water, by each part's density); this adds the current. The server
-- owns these parts, so the push reaches them.

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local PondWater = require(ReplicatedStorage.Shared.Util.PondWater)

local TUNING = require(ReplicatedStorage.Shared.Config).PondWater
local FLAT = Vector3.new(1, 0, 1)

local PondWaterService = {}

local homes: { [BasePart]: CFrame } = {}

local function add(item: Instance)
	if item:IsA("BasePart") and not item.Anchored then
		homes[item] = item.CFrame
		item:SetNetworkOwner(nil)
	end
end

local function step(dt: number)
	for part, home in homes do
		local at = part.Position
		if at.Y < home.Y - TUNING.RecycleDrop then
			part.CFrame = home
			part.AssemblyLinearVelocity = Vector3.zero
			part.AssemblyAngularVelocity = Vector3.zero
			continue
		end
		local flow = PondWater.flow(at)
		if flow ~= Vector3.zero then
			local gap = flow - part.AssemblyLinearVelocity
			if flow.Y == 0 then
				gap *= FLAT -- up and down is buoyancy's
			end
			part:ApplyImpulse(gap * part.AssemblyMass * math.min(TUNING.Drag * dt, 1))
		end
	end
end

function PondWaterService.start()
	if not PondWater.load() then
		return
	end
	CollectionService:GetInstanceAddedSignal(TUNING.Tag):Connect(add)
	CollectionService:GetInstanceRemovedSignal(TUNING.Tag):Connect(function(item: Instance)
		homes[item :: BasePart] = nil
	end)
	for _, item in CollectionService:GetTagged(TUNING.Tag) do
		add(item)
	end
	RunService.Heartbeat:Connect(step)
end

return PondWaterService
