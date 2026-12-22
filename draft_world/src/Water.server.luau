--!strict
-- Moves loose parts with the water. Floating and sinking are Roblox's own
-- (terrain water, by each part's density); this adds the currents. The server
-- owns these parts, so the push reaches them.

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local WaterMap = require(ReplicatedStorage:WaitForChild("WaterMap"))
local TUNING = WaterMap.Tuning

local homes: { [BasePart]: CFrame } = {}

local function add(item: Instance)
	if item:IsA("BasePart") and not item.Anchored then
		homes[item] = item.CFrame
		item:SetNetworkOwner(nil)
	end
end

CollectionService:GetInstanceAddedSignal(WaterMap.Tag):Connect(add)
CollectionService:GetInstanceRemovedSignal(WaterMap.Tag):Connect(function(item: Instance)
	homes[item :: BasePart] = nil
end)
for _, item in CollectionService:GetTagged(WaterMap.Tag) do
	add(item)
end

RunService.Heartbeat:Connect(function(dt: number)
	for part, home in homes do
		local at = part.Position
		if at.Y < TUNING.RecycleY or at.Z > TUNING.RecycleZ then
			part.CFrame = home
			part.AssemblyLinearVelocity = Vector3.zero
			part.AssemblyAngularVelocity = Vector3.zero
			continue
		end
		local flow = WaterMap.flow(at)
		if flow ~= Vector3.zero then
			local gap = flow - part.AssemblyLinearVelocity
			if flow.Y == 0 then
				gap *= Vector3.new(1, 0, 1) -- up and down is buoyancy's
			end
			part:ApplyImpulse(gap * part.AssemblyMass * math.min(TUNING.Drag * dt, 1))
		end
	end
end)
