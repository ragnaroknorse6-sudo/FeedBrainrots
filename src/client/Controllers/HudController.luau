--!strict
-- Makes room for the calm HUD: hides Roblox's player list (the minimap is
-- there; the Ranks window lists the players) and moves the chat to the bottom
-- right, clear of the bars, the menu button and the fuel meter.

local StarterGui = game:GetService("StarterGui")
local TextChatService = game:GetService("TextChatService")

local HudScale = require(script.Parent.Parent.UI.HudScale)

local HudController = {}

function HudController.start()
	StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
	local chat = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")
	if chat then
		HudScale.observe(function(compact: boolean)
			-- On phones the walking thumb is at the bottom left.
			chat.HorizontalAlignment = if compact
				then Enum.HorizontalAlignment.Left
				else Enum.HorizontalAlignment.Right
			chat.VerticalAlignment = if compact
				then Enum.VerticalAlignment.Top
				else Enum.VerticalAlignment.Bottom
		end)
	end
end

return HudController
