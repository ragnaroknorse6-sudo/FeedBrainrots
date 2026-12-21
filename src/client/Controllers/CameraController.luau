--!strict
-- Keeps the camera above the island floors. Roblox's camera passes through
-- invisible parts, and the floors are invisible (the grass on top is only a
-- picture), so without this a player looking up drags the camera underground.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)

local WORLD = Config.World
local BINDING = "CameraFloor"

local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Include

local lift = Vector3.yAxis * WORLD.CameraFloorMargin

-- Runs right after Roblox's camera script has placed the camera.
local function keepAboveFloor()
	local camera = Workspace.CurrentCamera
	if camera == nil or camera.CameraType ~= Enum.CameraType.Custom then
		return
	end
	local focus = camera.Focus.Position
	local eye = camera.CFrame.Position
	local hit = Workspace:Raycast(focus, eye - lift - focus, params)
	if hit == nil then
		return
	end
	local floorY = hit.Position.Y + WORLD.CameraFloorMargin
	if eye.Y >= floorY or focus.Y <= floorY then
		return
	end
	-- Lift the eye onto the floor line and keep it aimed at the focus. Sliding
	-- in along the line of sight instead put the camera inside the character
	-- when looking steeply up.
	local lifted = Vector3.new(eye.X, floorY, eye.Z)
	local flat = Vector3.new(focus.X - lifted.X, 0, focus.Z - lifted.Z)
	if flat.Magnitude < WORLD.CameraMinFlatDistance then
		return
	end
	camera.CFrame = CFrame.lookAt(lifted, focus)
end

local CameraController = {}

local floors: { Instance } = {}

local function addFloor(instance: Instance)
	if instance.Name == WORLD.FloorModelName and instance:IsA("Model") then
		table.insert(floors, instance)
		params.FilterDescendantsInstances = floors
	end
end

function CameraController.start()
	-- The floors can arrive after this runs, so watch for them.
	local world = Workspace:WaitForChild("World")
	world.DescendantAdded:Connect(addFloor)
	for _, instance in world:GetDescendants() do
		addFloor(instance)
	end
	RunService:BindToRenderStep(BINDING, Enum.RenderPriority.Camera.Value + 1, keepAboveFloor)
end

return CameraController
