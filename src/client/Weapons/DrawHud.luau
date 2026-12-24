--!strict
-- How far the Sky Bow is drawn: a bar that fills over the draw time.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local Config = require(ReplicatedStorage.Shared.Config)
local HudScale = require(script.Parent.Parent.UI.HudScale)

local HUD = Config.Weapons.DrawHud
local FULL = TweenInfo.new(Config.Weapons.Bow.DrawTime, Enum.EasingStyle.Linear)

export type DrawHud = {
	start: (self: DrawHud) -> (),
	stop: (self: DrawHud) -> (),
}

local DrawHud = {}

local function round(object: GuiObject)
	local corner = Instance.new("UICorner")
	corner.CornerRadius = HUD.Corner
	corner.Parent = object
end

function DrawHud.new(): DrawHud
	local gui = Instance.new("ScreenGui")
	gui.Name = "DrawHud"
	gui.ResetOnSpawn = false
	gui.Enabled = false

	local back = Instance.new("Frame")
	back.Name = "Back"
	back.AnchorPoint = Vector2.new(0.5, 1)
	back.Size = HUD.Size
	back.BackgroundColor3 = HUD.Back
	back.BorderSizePixel = 0
	round(back)
	HudScale.dock(back, HUD.Above)
	back.Parent = gui

	local fill = Instance.new("Frame")
	fill.Name = "Fill"
	fill.BackgroundColor3 = HUD.Fill
	fill.BorderSizePixel = 0
	round(fill)
	fill.Parent = back

	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")

	local tween = TweenService:Create(fill, FULL, { Size = UDim2.fromScale(1, 1) })

	return {
		start = function(_self: DrawHud)
			fill.Size = UDim2.fromScale(0, 1)
			gui.Enabled = true
			tween:Play()
		end,
		stop = function(_self: DrawHud)
			tween:Cancel()
			gui.Enabled = false
		end,
	}
end

return DrawHud
