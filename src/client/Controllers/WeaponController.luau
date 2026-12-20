--!strict
-- Firing the held weapon (step C1). Sends only weapon id, aim direction and
-- time; the server decides everything else.
--
-- Mouse and gamepad use an InputContext that is on only while a weapon is
-- held (mouse aims where the cursor is, gamepad at the screen's centre).
-- Touch fires where the screen is tapped, with a little aim assist.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local Aim = require(ReplicatedStorage.Shared.Math.Aim)
local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Trove = require(ReplicatedStorage.Shared.Util.Trove)
local BubbleController = require(script.Parent.BubbleController)

local WEAPONS = Config.Weapons
local ID_ATTRIBUTE = "WeaponId"

local WeaponController = {}

local held: string? = nil -- id of the weapon in hand
local context: InputContext
local characterTrove = Trove.new()

local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude

-- Reused for every shot.
local centers: { Vector3 } = {}
local radii: { number } = {}

local function fire(ray: Ray, assistDegrees: number)
	local weapon = held
	local character = Players.LocalPlayer.Character
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	if weapon == nil or character == nil or root == nil or not root:IsA("BasePart") then
		return
	end

	rayParams.FilterDescendantsInstances = { character }
	local direction = ray.Direction.Unit
	local wall = Workspace:Raycast(ray.Origin, direction * WEAPONS.AimRange, rayParams)
	local reach = if wall then wall.Distance else WEAPONS.AimRange

	table.clear(centers)
	table.clear(radii)
	BubbleController.collect(centers, radii)
	local target = Aim.pick(ray.Origin, direction, centers, radii, reach, math.rad(assistDegrees))
		or (ray.Origin + direction * reach)

	local origin = root.Position + Vector3.yAxis * WEAPONS.OriginHeight
	local aim = target - origin
	if aim.Magnitude < 1e-3 then
		return
	end
	Net.send("FireShot", {
		weapon = weapon,
		direction = aim.Unit,
		time = Workspace:GetServerTimeNow(),
	})
end

local function onFirePressed()
	local camera = Workspace.CurrentCamera
	if camera == nil then
		return
	end
	local point = if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad
		then camera.ViewportSize / 2
		else UserInputService:GetMouseLocation()
	fire(camera:ViewportPointToRay(point.X, point.Y), 0)
end

local function onTap(position: Vector2, processed: boolean)
	local camera = Workspace.CurrentCamera
	if processed or camera == nil then
		return
	end
	fire(camera:ScreenPointToRay(position.X, position.Y), WEAPONS.TouchAssistDegrees)
end

local function setHeld(id: string?)
	held = id
	context.Enabled = id ~= nil
end

local function onCharacter(character: Model)
	characterTrove:Clean()
	setHeld(nil)
	local function watch(child: Instance)
		if child:IsA("Tool") then
			local id = child:GetAttribute(ID_ATTRIBUTE)
			if typeof(id) == "string" then
				setHeld(id)
			end
		end
	end
	characterTrove:Connect(character.ChildAdded, watch)
	characterTrove:Connect(character.ChildRemoved, function(child: Instance)
		if child:IsA("Tool") and child:GetAttribute(ID_ATTRIBUTE) == held then
			setHeld(nil)
		end
	end)
	for _, child in character:GetChildren() do
		watch(child)
	end
end

function WeaponController.init()
	context = Instance.new("InputContext")
	context.Name = "Weapon"
	context.Enabled = false

	local action = Instance.new("InputAction")
	action.Name = "Fire"
	action.Type = Enum.InputActionType.Bool
	action.Parent = context
	for _, key in { Enum.KeyCode.MouseLeftButton, Enum.KeyCode.ButtonR2 } do
		local binding = Instance.new("InputBinding")
		binding.KeyCode = key
		binding.Parent = action
	end
	action.Pressed:Connect(onFirePressed)
	-- Not PlayerGui: a respawn clears it.
	context.Parent = ReplicatedStorage
end

function WeaponController.start()
	local player = Players.LocalPlayer
	UserInputService.TouchTapInWorld:Connect(onTap)
	player.CharacterAdded:Connect(onCharacter)
	if player.Character then
		onCharacter(player.Character)
	end
end

return WeaponController
