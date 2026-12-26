--!strict
-- Input while flying (Input Action System): WASD or arrows and the left stick
-- steer, Space or A opens and closes the parachute. On touch the player keeps
-- Roblox's own thumbstick (up is W, down is S) and gets two buttons.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Config = require(ReplicatedStorage.Shared.Config)
local Kit = require(script.Parent.Parent.UI.Kit)
local TouchControls = require(script.Parent.Parent.UI.TouchControls)

local INPUT = Config.Drop.Input

export type DropInput = {
	-- turn -1 (left) to 1 (right), throttle -1 (glide) to 1 (dive)
	read: (self: DropInput) -> (number, number),
	toggled: RBXScriptSignal, -- the parachute button was pressed
	setEnabled: (self: DropInput, enabled: boolean) -> (),
}

local DropInput = {}

local function binding(action: InputAction): InputBinding
	local made = Instance.new("InputBinding")
	made.Parent = action
	return made
end

local function keys(
	action: InputAction,
	up: Enum.KeyCode,
	down: Enum.KeyCode,
	left: Enum.KeyCode,
	right: Enum.KeyCode
)
	local made = binding(action)
	made.Up, made.Down, made.Left, made.Right = up, down, left, right
end

-- The thumbstick, X right and Y up. Roblox's controls turn it into a walk
-- direction seen from the camera; this turns it back.
local function thumbstick(): Vector2
	local character = Players.LocalPlayer.Character
	local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
	local camera = Workspace.CurrentCamera
	if humanoid == nil or camera == nil then
		return Vector2.zero
	end
	local move = humanoid.MoveDirection
	local right = camera.CFrame.RightVector
	local ahead = Vector3.new(0, 1, 0):Cross(right)
	local stick = Vector2.new(move:Dot(right), move:Dot(ahead))
	return if stick.Magnitude > INPUT.StickDeadzone then stick else Vector2.zero
end

function DropInput.new(): DropInput
	local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")

	local context = Instance.new("InputContext")
	context.Name = "Parachute"
	context.Priority = INPUT.Priority
	context.Enabled = false

	local steer = Instance.new("InputAction")
	steer.Name = "Steer"
	steer.Type = Enum.InputActionType.Direction2D
	steer.Parent = context
	keys(steer, Enum.KeyCode.W, Enum.KeyCode.S, Enum.KeyCode.A, Enum.KeyCode.D)
	keys(steer, Enum.KeyCode.Up, Enum.KeyCode.Down, Enum.KeyCode.Left, Enum.KeyCode.Right)
	binding(steer).KeyCode = Enum.KeyCode.Thumbstick1

	local gui = Instance.new("ScreenGui")
	gui.Name = "ParachuteControls"
	gui.ResetOnSpawn = false
	gui.Enabled = false

	local function button(name: string, icon: string, position: UDim2, scale: number): InputAction
		local made = Instance.new("TextButton")
		made.Name = name
		made.Text = ""
		made.AnchorPoint = Vector2.new(0.5, 0.5)
		made.Position = position
		made.Size = UDim2.fromScale(scale, scale)
		made.SizeConstraint = Enum.SizeConstraint.RelativeYY
		local limit = Instance.new("UISizeConstraint")
		limit.MaxSize = Vector2.one * INPUT.ButtonMax
		limit.Parent = made
		made.Parent = gui
		Kit.touch(made, icon)

		local action = Instance.new("InputAction")
		action.Name = name
		action.Type = Enum.InputActionType.Bool
		action.Parent = context
		binding(action).UIButton = made
		return action
	end

	local glide = button("Glide", "glide", INPUT.GlidePosition, INPUT.GlideScale)
	local chute = button("Chute", "chute", INPUT.ChutePosition, INPUT.ChuteScale)
	binding(chute).KeyCode = Enum.KeyCode.Space
	binding(chute).KeyCode = Enum.KeyCode.ButtonA

	local touching = false -- flying on a touch screen

	-- Shows the buttons while flying on touch, following input switches.
	local function refresh()
		touching = context.Enabled and UserInputService.PreferredInput == Enum.PreferredInput.Touch
		gui.Enabled = touching and not TouchControls.isHiddenBy("Window")
		for _, name in INPUT.HiddenHud do
			local other = playerGui:FindFirstChild(name)
			if other and other:IsA("ScreenGui") then
				other.Enabled = not context.Enabled
			end
		end
	end
	-- Lives as long as the client: DropInput is made once.
	UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(refresh)

	TouchControls.watch("Window", refresh)

	-- Not PlayerGui: a respawn clears it, which would leave the keys dead.
	context.Parent = ReplicatedStorage
	gui.Parent = playerGui

	local function held(action: InputAction): number
		return if action:GetState() == true then 1 else 0
	end

	return {
		toggled = chute.Pressed,
		read = function(_self: DropInput): (number, number)
			local stick = steer:GetState() :: Vector2
			if touching then
				stick += thumbstick()
			end
			return math.clamp(stick.X, -1, 1), math.clamp(stick.Y - held(glide), -1, 1)
		end,
		setEnabled = function(_self: DropInput, enabled: boolean)
			context.Enabled = enabled
			refresh()
		end,
	}
end

return DropInput
