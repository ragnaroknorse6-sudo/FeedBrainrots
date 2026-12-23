--!strict
-- Taps on the world: a finger down and up again quickly without sliding (a
-- slide walks or turns the camera). Touches on buttons don't count.
--
--   TouchTap.connect(function(position: Vector3) ... end) -- same space as InputObject.Position

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local TAP = require(ReplicatedStorage.Shared.Config).UiFx.WorldTap

type Touch = { at: Vector3, time: number }

local TouchTap = {}

local handlers: { (Vector3) -> () } = {}
local touches: { [InputObject]: Touch } = {}
local listening = false

local function listen()
	UserInputService.TouchStarted:Connect(function(input: InputObject, processed: boolean)
		if not processed then
			touches[input] = { at = input.Position, time = os.clock() }
		end
	end)
	UserInputService.TouchEnded:Connect(function(input: InputObject)
		local touch = touches[input]
		touches[input] = nil
		if
			touch == nil
			or os.clock() - touch.time > TAP.Seconds
			or (input.Position - touch.at).Magnitude > TAP.SlidePixels
		then
			return
		end
		for _, handler in handlers do
			task.spawn(handler, touch.at)
		end
	end)
end

-- For the whole session: there is no disconnect.
function TouchTap.connect(handler: (Vector3) -> ())
	table.insert(handlers, handler)
	if not listening then
		listening = true
		listen()
	end
end

return TouchTap
