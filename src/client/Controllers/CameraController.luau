--!strict
-- Keeps the camera above whatever floor is under the player. Roblox's camera
-- passes through invisible and see-through parts, and many floors are such
-- (the grass on top is only a picture), so without this a player looking up
-- drags the camera underground.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)

local WORLD = Config.World
local BINDING = "CameraFloor"

local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Exclude
params.RespectCanCollide = true -- anything solid can be a floor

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
	-- Only a surface facing up is a floor; walls are Roblox's camera's job.
	if hit == nil or hit.Normal.Y < WORLD.CameraFloorNormal then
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

local characters: { Instance } = {}

-- Bodies are not floors.
local function refreshCharacters()
	table.clear(characters)
	for _, player in Players:GetPlayers() do
		if player.Character then
			table.insert(characters, player.Character)
		end
	end
	params.FilterDescendantsInstances = characters
end

local function watch(player: Player)
	player.CharacterAdded:Connect(refreshCharacters)
	refreshCharacters()
end

function CameraController.start()
	Players.PlayerAdded:Connect(watch)
	Players.PlayerRemoving:Connect(function()
		task.defer(refreshCharacters)
	end)
	for _, player in Players:GetPlayers() do
		watch(player)
	end
	RunService:BindToRenderStep(BINDING, Enum.RenderPriority.Camera.Value + 1, keepAboveFloor)
end

return CameraController
