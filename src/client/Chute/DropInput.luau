--!strict
-- Input while flying (Input Action System): WASD or arrows and the left stick
-- steer, Space or A opens and closes the parachute, and touch gets buttons in
-- place of the thumbstick and jump button, plus a slide down to glide.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Config = require(ReplicatedStorage.Shared.Config)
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

	-- Made first, so the buttons sit on top. Active keeps the slide from also
	-- turning the camera.
	local pad = Instance.new("Frame")
	pad.Name = "SlidePad"
	pad.BackgroundTransparency = 1
	pad.Active = true
	pad.Position = INPUT.SlidePosition
	pad.Size = INPUT.SlideSize
	pad.ZIndex = 0
	pad.Parent = gui

	local slide: InputObject? = nil -- the finger sliding, and where it began
	local slideFrom = 0
	pad.InputBegan:Connect(function(touch: InputObject)
		if
			slide == nil
			and touch.UserInputType == Enum.UserInputType.Touch
			and touch.UserInputState == Enum.UserInputState.Begin
		then
			slide, slideFrom = touch, touch.Position.Y
		end
	end)
	-- Not the pad's own InputEnded: the finger may lift outside it.
	UserInputService.InputEnded:Connect(function(touch: InputObject)
		if touch == slide then
			slide = nil
		end
	end)

	-- 0 to 1, how far down the finger has slid.
	local function slidDown(): number
		local finger = slide
		if finger == nil then
			return 0
		end
		local travel = math.max(gui.AbsoluteSize.Y * INPUT.SlideTravel, 1)
		local amount = (finger.Position.Y - slideFrom) / travel
		return if amount > INPUT.SlideDeadzone then math.min(amount, 1) else 0
	end

	local function button(name: string, text: string, position: UDim2): InputAction
		local made = Instance.new("TextButton")
		made.Name = name
		made.Text = text
		made.AnchorPoint = Vector2.new(0.5, 0.5)
		made.Position = position
		made.Size = UDim2.fromScale(INPUT.ButtonScale, INPUT.ButtonScale)
		made.SizeConstraint = Enum.SizeConstraint.RelativeYY
		made.BackgroundTransparency = Config.Hud.Touch.Transparency
		made.BackgroundColor3 = INPUT.ButtonColor
		made.TextColor3 = Config.Hud.Colors.Ink
		made.Font = Enum.Font.FredokaOne
		made.TextScaled = true
		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0.5, 0)
		corner.Parent = made
		local inset = Instance.new("UIPadding")
		inset.PaddingLeft = UDim.new(INPUT.ButtonPad, 0)
		inset.PaddingRight = UDim.new(INPUT.ButtonPad, 0)
		inset.Parent = made
		made.Parent = gui

		local action = Instance.new("InputAction")
		action.Name = name
		action.Type = Enum.InputActionType.Bool
		action.Parent = context
		binding(action).UIButton = made
		return action
	end

	local left = button("Left", "◀", INPUT.LeftPosition)
	local right = button("Right", "▶", INPUT.RightPosition)
	local glide = button("Glide", "GLIDE", INPUT.GlidePosition)

	local chute = button("Chute", "CHUTE", INPUT.ChutePosition)
	binding(chute).KeyCode = Enum.KeyCode.Space
	binding(chute).KeyCode = Enum.KeyCode.ButtonA

	-- Shows the buttons while flying on touch, following input switches.
	local function refresh()
		local touch = context.Enabled
			and UserInputService.PreferredInput == Enum.PreferredInput.Touch
		gui.Enabled = touch and not TouchControls.isHiddenBy("Window")
		TouchControls.hide("Flight", touch)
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
			local turn = stick.X + held(right) - held(left)
			local throttle = stick.Y - held(glide) - slidDown()
			return math.clamp(turn, -1, 1), math.clamp(throttle, -1, 1)
		end,
		setEnabled = function(_self: DropInput, enabled: boolean)
			context.Enabled = enabled
			slide = nil
			refresh()
		end,
	}
end

return DropInput
