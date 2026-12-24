--!strict
-- Aiming, shared by every weapon. A weapon only fires while its holder aims,
-- and always at what the crosshair in the middle of the screen is on.
--
-- Aiming is: right mouse button or L2 held, or a view that is already centred
-- (first person, shift lock). While aiming in third person the mouse is locked
-- to the middle, the camera moves over the shoulder and the body turns with it.
-- On touch the crosshair is always up while a weapon is held and shooting
-- turns the body.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local Aim = require(ReplicatedStorage.Shared.Math.Aim)
local Config = require(ReplicatedStorage.Shared.Config)
local Signal = require(ReplicatedStorage.Shared.Util.Signal)
local Crosshair = require(script.Parent.Parent.Weapons.Crosshair)
local BubbleController = require(script.Parent.BubbleController)

local WEAPONS = Config.Weapons
local AIM = WEAPONS.Aim
local BINDING = "WeaponAim"
local GameSettings = UserSettings():GetService("UserGameSettings")

local AimController = {}

-- Fires when the player stops aiming.
AimController.Lowered = Signal.new() :: Signal.Signal<>

local crosshair: Crosshair.Crosshair
local context: InputContext

local armed = false -- a weapon is in hand
local range = 0 -- studs its shots fly
local aimHeld = false -- the aim button is down
local touchHeld = false -- a finger is drawing the bow
local touchUntil = -math.huge -- os.clock(); the body stays turned until then
local steering = false -- this script is turning the body
local mouseLocked = false -- this script has locked the mouse
local shoulder = 0 -- 0 the normal camera, 1 over the shoulder

-- What the crosshair is on this frame; nil while not aiming.
local target: Vector3? = nil
local targetIsBubble = false

local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude

-- Reused every frame.
local centers: { Vector3 } = {}
local radii: { number } = {}

local function isTouch(): boolean
	return UserInputService.PreferredInput == Enum.PreferredInput.Touch
end

local function localRoot(): BasePart?
	local character = Players.LocalPlayer.Character
	local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	if humanoid and humanoid.Health > 0 and root and root:IsA("BasePart") then
		return root
	end
	return nil
end

-- Can this stop the aim? Invisible colliders can't: bubbles are seen through
-- them. The islands' floors are invisible too, but have grass drawn on top.
local function blocks(instance: Instance): boolean
	if not instance:IsA("BasePart") or instance.Transparency < AIM.InvisibleFrom then
		return true
	end
	local parent = instance.Parent
	return parent ~= nil and parent.Name == Config.World.FloorModelName
end

-- How far the line of sight goes, up to AimRange.
local function sight(origin: Vector3, direction: Vector3): number
	local travelled = 0
	for _ = 1, AIM.MaxInvisible do
		local hit = Workspace:Raycast(
			origin + direction * travelled,
			direction * (WEAPONS.AimRange - travelled),
			rayParams
		)
		if hit == nil then
			break
		end
		travelled += hit.Distance
		if blocks(hit.Instance) then
			return travelled
		end
		travelled += AIM.SkipStuds
	end
	return WEAPONS.AimRange
end

local function findTarget(camera: Camera, root: BasePart, assistDegrees: number)
	local middle = camera.ViewportSize / 2
	local ray = camera:ViewportPointToRay(middle.X, middle.Y)
	local direction = ray.Direction.Unit
	local origin = Aim.start(ray.Origin, direction, root.Position)
	local reach = sight(origin, direction)
	table.clear(centers)
	table.clear(radii)
	BubbleController.collect(centers, radii)
	local bubble = Aim.pick(origin, direction, centers, radii, reach, math.rad(assistDegrees))
	target = bubble or origin + direction * reach
	targetIsBubble = bubble ~= nil and (bubble - root.Position).Magnitude <= range
end

local function release()
	if steering then
		steering = false
		GameSettings.RotationType = Enum.RotationType.MovementRelative
	end
	if mouseLocked then
		mouseLocked = false
		UserInputService.MouseBehavior = Enum.MouseBehavior.Default
	end
end

local function lower()
	release()
	UserInputService.MouseIconEnabled = true
	crosshair:show(false, false)
	if target then
		target = nil
		targetIsBubble = false
		AimController.Lowered:Fire()
	end
end

-- Moves the camera to the side, stopping short of walls. They are looked for at
-- head height: looking up, the camera lies on the floor and would catch on it.
local function moveShoulder(camera: Camera, dt: number, wanted: boolean)
	local goal = if wanted then 1 else 0
	shoulder += (goal - shoulder) * (1 - math.exp(-dt / AIM.ShoulderSmooth))
	if math.abs(goal - shoulder) < AIM.ShoulderSnap then
		shoulder = goal
	end
	if shoulder == 0 then
		return
	end
	local at = camera.CFrame
	local offset = at:VectorToWorldSpace(AIM.Shoulder * shoulder)
	local room = offset.Unit * (offset.Magnitude + AIM.WallMargin)
	local wall = Workspace:Raycast(camera.Focus.Position, room, rayParams)
	if wall then
		offset = offset.Unit * math.max(wall.Distance - AIM.WallMargin, 0)
	end
	camera.CFrame = at + offset
end

-- Runs after Roblox's camera script, which sets the mouse and the view.
local function step(dt: number)
	local camera = Workspace.CurrentCamera
	local root = localRoot()
	if not armed or camera == nil or root == nil or camera.CameraType ~= Enum.CameraType.Custom then
		shoulder = 0
		if target or steering or mouseLocked then
			lower()
		end
		crosshair:show(false, false)
		return
	end

	local touch = isTouch()
	local firstPerson = (camera.CFrame.Position - camera.Focus.Position).Magnitude
		< AIM.FirstPersonDistance
	local centred = firstPerson
		or (
			not mouseLocked
			and not touch
			and UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter
		)
	local turning = if touch then touchHeld or os.clock() < touchUntil else aimHeld
	moveShoulder(camera, dt, not centred and (turning or touch))
	if not (turning or centred or touch) then
		if target then
			lower()
		end
		return
	end

	if turning and not centred then
		steering = true
		GameSettings.RotationType = Enum.RotationType.CameraRelative
		if UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse then
			mouseLocked = true
			UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
		end
	else
		release()
	end
	UserInputService.MouseIconEnabled = false
	findTarget(camera, root, if touch then WEAPONS.TouchAssistDegrees else 0)
	crosshair:show(true, targetIsBubble)
end

-- Where the crosshair points, and whether that is a bubble in range. Nil: not aiming,
-- so nothing may fire.
function AimController.target(): (Vector3?, boolean)
	return target, targetIsBubble
end

-- As target(), as a direction from where shots leave; nil when not turned.
function AimController.direction(): Vector3?
	local root = localRoot()
	local at = target
	if root == nil or at == nil or (isTouch() and not steering) then
		return nil
	end
	local aim = at - (root.Position + Vector3.yAxis * WEAPONS.OriginHeight)
	return if aim.Magnitude > 1e-3 then aim.Unit else nil
end

-- Touch: turns the body, while `held` and for a moment after.
function AimController.touch(held: boolean)
	touchHeld = held
	touchUntil = os.clock() + AIM.TouchTurnSeconds
end

-- Tells a player who tried to fire without aiming how to aim.
function AimController.hint()
	crosshair:hint(
		if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad
			then AIM.GamepadHint
			else AIM.MouseHint
	)
end

-- `reach` is how far the weapon in hand shoots; nil when there is none.
function AimController.setArmed(reach: number?)
	local on = reach ~= nil
	armed = on
	range = reach or 0
	context.Enabled = on
	aimHeld = false
	touchHeld = false
	touchUntil = -math.huge
	if not on then
		lower()
	end
end

function AimController.init()
	crosshair = Crosshair.new()

	context = Instance.new("InputContext")
	context.Name = "WeaponAim"
	context.Enabled = false
	local action = Instance.new("InputAction")
	action.Name = "Aim"
	action.Type = Enum.InputActionType.Bool
	action.Parent = context
	for _, key in { Enum.KeyCode.MouseRightButton, Enum.KeyCode.ButtonL2 } do
		local binding = Instance.new("InputBinding")
		binding.KeyCode = key
		binding.Parent = action
	end
	action.Pressed:Connect(function()
		aimHeld = true
	end)
	action.Released:Connect(function()
		aimHeld = false
	end)
	-- Not PlayerGui: a respawn clears it.
	context.Parent = ReplicatedStorage
end

function AimController.start()
	local player = Players.LocalPlayer
	local function onCharacter(character: Model)
		rayParams.FilterDescendantsInstances = { character }
	end
	player.CharacterAdded:Connect(onCharacter)
	if player.Character then
		onCharacter(player.Character)
	end
	-- After CameraController, which runs one step after Roblox's camera.
	RunService:BindToRenderStep(BINDING, Enum.RenderPriority.Camera.Value + 2, step)
end

return AimController
