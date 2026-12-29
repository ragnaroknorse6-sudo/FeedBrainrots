--!strict
-- Sprint (client). Holding Shift or the left stick button, or switching the
-- touch button on, sends a Sprint intent; the server changes the speed.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Kit = require(script.Parent.Parent.UI.Kit)
local StaminaBar = require(script.Parent.Parent.UI.StaminaBar)

local SPRINT = Config.Sprint
local HUD = SPRINT.Hud

local SprintController = {}

local player = Players.LocalPlayer
local wanted = false
local sent = false
local waiting = false -- a send went out less than SendGap ago
local button: TextButton
local icon: ImageLabel
local bar: StaminaBar.StaminaBar

local function stamina(): number
	local value = player:GetAttribute(SPRINT.Stamina.Attribute)
	return if typeof(value) == "number" then value else 1
end

-- Sends the newest state, spaced out so the rate limit never drops the last one.
local function sync()
	if waiting or wanted == sent then
		return
	end
	sent = wanted
	waiting = true
	Net.send("Sprint", { on = wanted })
	task.delay(SPRINT.SendGap, function()
		waiting = false
		sync()
	end)
end

local function set(on: boolean)
	on = on and stamina() >= SPRINT.Stamina.MinToStart
	wanted = on
	icon.ImageTransparency = if on then 0 else HUD.OffTransparency
	sync()
end

local function onInputChanged()
	button.Visible = UserInputService.PreferredInput == Enum.PreferredInput.Touch
	set(false) -- a switched-on touch sprint must not stick on another device
end

function SprintController.start()
	local context = Instance.new("InputContext")
	context.Name = "Sprint"
	context.Priority = 1
	context.Sink = false
	local action = Instance.new("InputAction")
	action.Name = "Sprint"
	action.Type = Enum.InputActionType.Bool
	action.Parent = context
	for _, key in { SPRINT.Input.KeyCode, SPRINT.Input.GamepadKeyCode } do
		local binding = Instance.new("InputBinding")
		binding.KeyCode = key
		binding.Parent = action
	end

	local gui = Instance.new("ScreenGui")
	gui.Name = "Sprint"
	gui.ResetOnSpawn = false
	gui.DisplayOrder = HUD.DisplayOrder
	button = Instance.new("TextButton")
	button.AnchorPoint = Vector2.new(0.5, 0.5)
	button.Position = HUD.ButtonPosition
	button.Size = UDim2.fromScale(HUD.ButtonScale, HUD.ButtonScale)
	button.SizeConstraint = Enum.SizeConstraint.RelativeYY
	button.Text = ""
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0.5, 0)
	corner.Parent = button
	icon = Kit.touch(button, HUD.Icon)
	button.Parent = gui

	-- Not PlayerGui: a respawn clears it, which would leave the keys dead.
	context.Parent = ReplicatedStorage
	gui.Parent = player:WaitForChild("PlayerGui")

	action.Pressed:Connect(function()
		set(true)
	end)
	action.Released:Connect(function()
		set(false)
	end)
	button.Activated:Connect(function()
		set(not wanted)
	end)
	bar = StaminaBar.new(gui)
	local function refreshBar()
		local left = stamina()
		if left <= 0 and wanted then
			-- Run out: it takes a new press once there is stamina again.
			wanted, sent = false, false
			icon.ImageTransparency = HUD.OffTransparency
		end
		bar:set(left, player:GetAttribute(SPRINT.Attribute) == true)
	end
	player:GetAttributeChangedSignal(SPRINT.Stamina.Attribute):Connect(refreshBar)
	player:GetAttributeChangedSignal(SPRINT.Attribute):Connect(refreshBar)
	refreshBar()
	UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(onInputChanged)
	onInputChanged()
end

return SprintController
