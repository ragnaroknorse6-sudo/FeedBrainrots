--!strict
-- Dash (step 3.6b, client). Q, a gamepad button or the touch button sends a
-- Dash intent and pushes your own body forward at once (your client owns it).
-- The server decides whether the dash counts; its next-ready time comes back
-- as a player attribute and drives the button's cooldown look.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Kit = require(script.Parent.Parent.UI.Kit)

local DASH = Config.Dash
local HUD = DASH.Hud

local DashController = {}

local player = Players.LocalPlayer
local localReadyAt = 0 -- os.clock(); the client's own guess, so a spam does nothing
local button: TextButton
local icon: ImageLabel

local function serverReadyIn(): number
	local readyAt = player:GetAttribute(DASH.ReadyAttribute)
	return if typeof(readyAt) == "number" then readyAt - Workspace:GetServerTimeNow() else 0
end

local function dash()
	local now = os.clock()
	if now < localReadyAt or serverReadyIn() > DASH.CooldownSlack then
		return
	end
	local character = player.Character
	local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	if character == nil or humanoid == nil or humanoid.Health <= 0 or root == nil then
		return
	end
	if not root:IsA("BasePart") or root.Anchored then
		return
	end
	if not DASH.AllowWhileCarrying and character:GetAttribute(Config.Carry.Attribute) ~= nil then
		return
	end
	localReadyAt = now + DASH.Cooldown
	Net.send("Dash", {})

	-- Move direction if walking, else facing.
	local move = humanoid.MoveDirection
	local flat = if move.Magnitude > 0.1 then move else root.CFrame.LookVector
	flat = Vector3.new(flat.X, 0, flat.Z)
	if flat.Magnitude < 1e-3 then
		return
	end
	local attachment = Instance.new("Attachment")
	attachment.Parent = root
	local push = Instance.new("LinearVelocity")
	push.Attachment0 = attachment
	push.ForceLimitMode = Enum.ForceLimitMode.PerAxis
	push.MaxAxesForce = Vector3.new(math.huge, 0, math.huge) -- gravity and jumps untouched
	push.VectorVelocity = flat.Unit * DASH.Speed
	push.RelativeTo = Enum.ActuatorRelativeTo.World
	push.Parent = root
	task.delay(DASH.Seconds, function()
		push:Destroy()
		attachment:Destroy()
	end)
end

local function updateButton()
	button.Visible = UserInputService.PreferredInput == Enum.PreferredInput.Touch
	local left = math.max(serverReadyIn(), localReadyAt - os.clock())
	button.Text = if left > 0 then tostring(math.ceil(left)) else ""
	button.TextTransparency = 0
	icon.ImageTransparency = if left > 0 then 0.75 else 0
end

function DashController.start()
	if not DASH.Enabled then
		return
	end
	local context = Instance.new("InputContext")
	context.Name = "Dash"
	context.Priority = 1
	context.Sink = false
	local action = Instance.new("InputAction")
	action.Name = "Dash"
	action.Type = Enum.InputActionType.Bool
	action.Parent = context
	for _, key in { DASH.Input.KeyCode, DASH.Input.GamepadKeyCode } do
		local binding = Instance.new("InputBinding")
		binding.KeyCode = key
		binding.Parent = action
	end

	local gui = Instance.new("ScreenGui")
	gui.Name = "Dash"
	gui.ResetOnSpawn = false
	gui.DisplayOrder = HUD.DisplayOrder
	button = Instance.new("TextButton")
	button.AnchorPoint = Vector2.new(0.5, 0.5)
	button.Position = HUD.ButtonPosition
	button.Size = UDim2.fromScale(HUD.ButtonScale, HUD.ButtonScale)
	button.SizeConstraint = Enum.SizeConstraint.RelativeYY
	button.BackgroundTransparency = 0.3
	button.TextColor3 = Color3.new(1, 1, 1)
	button.Font = Enum.Font.FredokaOne
	button.TextScaled = true
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0.5, 0)
	corner.Parent = button
	icon = Kit.touch(button, "dash")
	button.Parent = gui
	local touch = Instance.new("InputBinding")
	touch.UIButton = button
	touch.Parent = action

	-- Not PlayerGui: a respawn clears it, which would leave the keys dead.
	context.Parent = ReplicatedStorage
	gui.Parent = player:WaitForChild("PlayerGui")

	action.Pressed:Connect(dash)
	UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(updateButton)
	updateButton()
	-- The cooldown number ticks down on the button.
	task.spawn(function()
		while true do
			task.wait(HUD.RefreshSeconds)
			updateButton()
		end
	end)
end

return DashController
