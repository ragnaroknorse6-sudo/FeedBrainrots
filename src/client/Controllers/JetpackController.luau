--!strict
-- Jetpack flight (step J1, client). Hold Space (or A, or the JET button on
-- touch) in the air to climb. The character is moved here, but the server owns
-- the fuel and ownership: it must confirm each burn (character attribute
-- JetpackOn) and cuts it when the tank is empty. Shows a fuel bar.
--
-- No allocations per frame: one Heartbeat connection reads attributes and
-- sets one velocity.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)

local JETPACK = Config.Jetpack
local HUD = JETPACK.Hud
local FLYING = Config.Drop.FlyingAttribute

local JetpackController = {}

local held = false -- the thrust control is down
local active = false -- we told the server a burn is on
local refused = false -- the server didn't confirm; wait for a new press
local startedAt = 0
local barFill: Frame
local barBack: Frame
local touchButton: TextButton

local function localHumanoid(): (Humanoid?, BasePart?)
	local character = Players.LocalPlayer.Character
	local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	if humanoid and humanoid.Health > 0 and root and root:IsA("BasePart") then
		return humanoid, root
	end
	return nil, nil
end

local function tierOf(): number
	local tier = Players.LocalPlayer:GetAttribute(JETPACK.TierAttribute)
	return if typeof(tier) == "number" then tier else 0
end

local function fuelOf(): number
	local fuel = Players.LocalPlayer:GetAttribute(JETPACK.FuelAttribute)
	return if typeof(fuel) == "number" then fuel else 1
end

local function setActive(on: boolean)
	if on == active then
		return
	end
	active = on
	startedAt = os.clock()
	Net.send("Jetpack", on)
end

local function updateHud()
	local tier = tierOf()
	local fuel = fuelOf()
	barBack.Visible = tier > 0
	barFill.Size = UDim2.fromScale(fuel, 1)
	barFill.BackgroundColor3 = if fuel <= HUD.LowFraction then HUD.LowColor else HUD.FuelColor
	touchButton.Visible = tier > 0 and UserInputService.PreferredInput == Enum.PreferredInput.Touch
end

local function onHeartbeat(dt: number)
	local humanoid, root = localHumanoid()
	local character = Players.LocalPlayer.Character
	if humanoid == nil or root == nil or character == nil then
		active = false
		return
	end
	local tier = tierOf()
	local def = JETPACK.Items[tier]
	local grounded = humanoid.FloorMaterial ~= Enum.Material.Air
	local flying = character:GetAttribute(FLYING) ~= nil
	local canBurn = def ~= nil
		and held
		and not refused
		and not grounded
		and not flying
		and fuelOf() > 0

	if canBurn and not active then
		setActive(true)
	elseif active and not canBurn then
		setActive(false)
	end
	if not active or def == nil then
		return
	end
	-- The server must confirm the burn; without it we stop.
	if
		character:GetAttribute(JETPACK.ActiveAttribute) ~= true
		and os.clock() - startedAt > JETPACK.ConfirmGrace
	then
		active = false
		refused = true
		return
	end
	local velocity = root.AssemblyLinearVelocity
	-- Cancel this frame's gravity first; otherwise it outweighs the easing and
	-- the pack only slows the fall instead of climbing.
	local lifted = velocity.Y + Workspace.Gravity * dt
	local settled = lifted + (def.climbSpeed - lifted) * (1 - math.exp(-JETPACK.ClimbResponse * dt))
	root.AssemblyLinearVelocity = Vector3.new(velocity.X, math.max(velocity.Y, settled), velocity.Z)
end

local function binding(action: InputAction): InputBinding
	local made = Instance.new("InputBinding")
	made.Parent = action
	return made
end

local function build()
	local context = Instance.new("InputContext")
	context.Name = "Jetpack"
	context.Priority = 1
	context.Sink = false -- jumping still works
	local thrust = Instance.new("InputAction")
	thrust.Name = "Thrust"
	thrust.Type = Enum.InputActionType.Bool
	thrust.Parent = context
	binding(thrust).KeyCode = Enum.KeyCode.Space
	binding(thrust).KeyCode = Enum.KeyCode.ButtonA

	local gui = Instance.new("ScreenGui")
	gui.Name = "Jetpack"
	gui.ResetOnSpawn = false
	gui.DisplayOrder = HUD.DisplayOrder

	barBack = Instance.new("Frame")
	barBack.AnchorPoint = Vector2.new(0.5, 0.5)
	barBack.Position = HUD.Position
	barBack.Size = HUD.Size
	barBack.BackgroundColor3 = HUD.BackColor
	barBack.BackgroundTransparency = 0.2
	barBack.Visible = false
	local backCorner = Instance.new("UICorner")
	backCorner.CornerRadius = HUD.Corner
	backCorner.Parent = barBack
	barBack.Parent = gui

	barFill = Instance.new("Frame")
	barFill.Size = UDim2.fromScale(1, 1)
	barFill.BackgroundColor3 = HUD.FuelColor
	local fillCorner = Instance.new("UICorner")
	fillCorner.CornerRadius = HUD.Corner
	fillCorner.Parent = barFill
	barFill.Parent = barBack

	touchButton = Instance.new("TextButton")
	touchButton.Text = HUD.ButtonText
	touchButton.AnchorPoint = Vector2.new(0.5, 0.5)
	touchButton.Position = HUD.ButtonPosition
	touchButton.Size = UDim2.fromScale(HUD.ButtonScale, HUD.ButtonScale)
	touchButton.SizeConstraint = Enum.SizeConstraint.RelativeYY
	touchButton.BackgroundColor3 = HUD.ButtonColor
	touchButton.BackgroundTransparency = 0.3
	touchButton.TextColor3 = Color3.new(1, 1, 1)
	touchButton.Font = Enum.Font.FredokaOne
	touchButton.TextScaled = true
	touchButton.Visible = false
	local buttonCorner = Instance.new("UICorner")
	buttonCorner.CornerRadius = UDim.new(0.5, 0)
	buttonCorner.Parent = touchButton
	touchButton.Parent = gui
	binding(thrust).UIButton = touchButton

	-- Not PlayerGui: a respawn clears it, which would leave the keys dead.
	context.Parent = ReplicatedStorage
	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")

	thrust.Pressed:Connect(function()
		held = true
		refused = false
	end)
	thrust.Released:Connect(function()
		held = false
		refused = false
	end)
end

function JetpackController.start()
	build()
	local player = Players.LocalPlayer
	player:GetAttributeChangedSignal(JETPACK.TierAttribute):Connect(updateHud)
	player:GetAttributeChangedSignal(JETPACK.FuelAttribute):Connect(updateHud)
	UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(updateHud)
	RunService.Heartbeat:Connect(onHeartbeat)
	updateHud()
end

return JetpackController
