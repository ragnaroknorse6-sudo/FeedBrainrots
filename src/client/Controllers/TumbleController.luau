--!strict
-- Keeps the local character on its feet (Config.Tumble). Roblox lets a hard
-- bump ragdoll a character, and pushes overlapping parts apart violently, which
-- throws players into the sky. This turns the ragdoll states off and cuts any
-- speed the game itself never gives.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local Config = require(ReplicatedStorage.Shared.Config)

local TUMBLE = Config.Tumble
local FLYING = Config.Drop.FlyingAttribute
local FLAT = Vector3.new(1, 0, 1)

local TumbleController = {}

local character: Model? = nil
local root: BasePart? = nil

local function onCharacter(made: Model)
	local humanoid = made:WaitForChild("Humanoid") :: Humanoid
	local rootPart = made:WaitForChild("HumanoidRootPart") :: BasePart
	humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
	humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
	character, root = made, rootPart
end

local function step()
	local body, owner = root, character
	if
		body == nil
		or owner == nil
		or body.Parent == nil
		or body.Anchored
		or owner:GetAttribute(FLYING) ~= nil
	then
		return
	end
	local velocity = body.AssemblyLinearVelocity
	local flat = velocity * FLAT
	if velocity.Y > TUMBLE.MaxUpSpeed or flat.Magnitude > TUMBLE.MaxFlatSpeed then
		if flat.Magnitude > TUMBLE.MaxFlatSpeed then
			flat = flat.Unit * TUMBLE.MaxFlatSpeed
		end
		-- A throw upwards is stopped, not only slowed.
		local up = if velocity.Y > TUMBLE.MaxUpSpeed then 0 else velocity.Y
		body.AssemblyLinearVelocity = flat + Vector3.yAxis * up
	end
	if body.AssemblyAngularVelocity.Magnitude > TUMBLE.MaxSpin then
		body.AssemblyAngularVelocity = Vector3.zero
	end
end

function TumbleController.start()
	local player = Players.LocalPlayer
	player.CharacterAdded:Connect(onCharacter)
	if player.Character then
		task.spawn(onCharacter, player.Character)
	end
	RunService.PostSimulation:Connect(step)
end

return TumbleController
