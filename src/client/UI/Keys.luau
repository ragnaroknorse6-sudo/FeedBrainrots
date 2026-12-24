--!strict
-- Keyboard and gamepad shortcuts for the HUD, on the Input Action System.
--
--   local context = Keys.context("Map")
--   Keys.bind(context, "Toggle", { Enum.KeyCode.M }, toggle)

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local Keys = {}

function Keys.context(name: string): InputContext
	local context = Instance.new("InputContext")
	context.Name = name
	context.Sink = false
	-- Not PlayerGui: a respawn clears it, which would leave the keys dead.
	context.Parent = ReplicatedStorage
	return context
end

-- Does nothing while the player is typing.
function Keys.bind(context: InputContext, name: string, codes: { Enum.KeyCode }, run: () -> ())
	local action = Instance.new("InputAction")
	action.Name = name
	action.Type = Enum.InputActionType.Bool
	for _, code in codes do
		local binding = Instance.new("InputBinding")
		binding.KeyCode = code
		binding.Parent = action
	end
	action.Pressed:Connect(function()
		if UserInputService:GetFocusedTextBox() == nil then
			run()
		end
	end)
	action.Parent = context
end

return Keys
