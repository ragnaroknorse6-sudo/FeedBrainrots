--!strict
-- Hides Roblox's item hotbar while a window is open on a phone. There it lies
-- over the bottom of the windows and takes the taps meant for their buttons.
--
--   Hotbar.coveredBy(windowFrame) -- once per window, when it is built

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterGui = game:GetService("StarterGui")
local Workspace = game:GetService("Workspace")

local COMPACT = require(ReplicatedStorage.Shared.Config).CompactHud

local Hotbar = {}

local open: { [GuiObject]: boolean } = {}
local hidden = false

local function refresh()
	local camera = Workspace.CurrentCamera
	local short = camera ~= nil and camera.ViewportSize.Y <= COMPACT.MaxHeight
	local hide = short and next(open) ~= nil
	if hide ~= hidden then
		hidden = hide
		StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, not hide)
	end
end

function Hotbar.coveredBy(window: GuiObject)
	local function update()
		open[window] = if window.Visible then true else nil
		refresh()
	end
	window:GetPropertyChangedSignal("Visible"):Connect(update)
	window.Destroying:Connect(function()
		open[window] = nil
		refresh()
	end)
	update()
end

return Hotbar
