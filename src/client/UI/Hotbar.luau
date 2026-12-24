--!strict
-- Says when a window lies over the item bar on a phone, where the bar would
-- take the taps meant for the window's buttons. HotbarController hides it then.
--
--   Hotbar.coveredBy(windowFrame) -- once per window, when it is built
--   Hotbar.beside(button, 10)     -- keeps something at the left of the item bar

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local COMPACT = require(ReplicatedStorage.Shared.Config).CompactHud
local Signal = require(ReplicatedStorage.Shared.Util.Signal)

local Hotbar = {}

-- The item bar itself, set by HotbarController.
local bar: GuiObject? = nil
local follower: { object: GuiObject, gap: number }? = nil

Hotbar.Changed = Signal.new() :: Signal.Signal<boolean>

local open: { [GuiObject]: boolean } = {}
local hidden = false

local function refresh()
	local camera = Workspace.CurrentCamera
	local short = camera ~= nil and camera.ViewportSize.Y <= COMPACT.MaxHeight
	local hide = short and next(open) ~= nil
	if hide ~= hidden then
		hidden = hide
		Hotbar.Changed:Fire(hide)
	end
end

local function follow()
	if bar == nil or follower == nil then
		return
	end
	local layer = follower.object:FindFirstAncestorOfClass("ScreenGui")
	if layer == nil then
		return
	end
	local at = bar.AbsolutePosition - layer.AbsolutePosition
	follower.object.AnchorPoint = Vector2.new(1, 0.5)
	follower.object.Position = UDim2.fromOffset(at.X - follower.gap, at.Y + bar.AbsoluteSize.Y / 2)
end

function Hotbar.setBar(made: GuiObject)
	bar = made
	made:GetPropertyChangedSignal("AbsolutePosition"):Connect(follow)
	made:GetPropertyChangedSignal("AbsoluteSize"):Connect(follow)
	follow()
end

-- One thing at a time; its ScreenGui must be parented already.
function Hotbar.beside(object: GuiObject, gap: number)
	follower = { object = object, gap = gap }
	follow()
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
