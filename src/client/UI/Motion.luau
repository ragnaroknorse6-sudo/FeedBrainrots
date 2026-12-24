--!strict
-- Whether decorative motion is welcome: off with "Low graphics" and with the
-- device's reduced motion setting.

local GuiService = game:GetService("GuiService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)

local Motion = {}

local low = false

Net.listen("StateDelta", function(delta: Types.StateDelta)
	if delta.settings then
		low = delta.settings.lowGraphics == true
	end
end)

function Motion.on(): boolean
	return not low and not GuiService.ReducedMotionEnabled
end

return Motion
