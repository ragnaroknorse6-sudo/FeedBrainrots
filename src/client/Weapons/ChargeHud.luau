--!strict
-- The GILL-O-WATT's shot bar, above the hotbar while it is held.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local Config = require(ReplicatedStorage.Shared.Config)

local HUD = Config.Weapons.ChargeHud

export type ChargeHud = {
	setVisible: (self: ChargeHud, visible: boolean) -> (),
	set: (self: ChargeHud, fraction: number) -> (),
	refill: (self: ChargeHud, fraction: number, seconds: number) -> (),
}

local ChargeHud = {}

local function round(object: GuiObject)
	local corner = Instance.new("UICorner")
	corner.CornerRadius = HUD.Corner
	corner.Parent = object
end

function ChargeHud.new(): ChargeHud
	local gui = Instance.new("ScreenGui")
	gui.Name = "ChargeHud"
	gui.ResetOnSpawn = false
	gui.Enabled = false

	local back = Instance.new("Frame")
	back.Name = "Charge"
	back.AnchorPoint = Vector2.new(0.5, 1)
	back.Position = HUD.Position
	back.Size = HUD.Size
	back.BackgroundColor3 = HUD.Back
	back.BackgroundTransparency = 0.25
	round(back)
	back.Parent = gui

	local fill = Instance.new("Frame")
	fill.Name = "Fill"
	fill.Size = UDim2.fromScale(1, 1)
	fill.BackgroundColor3 = HUD.Fill
	round(fill)
	fill.Parent = back

	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")

	local tween: Tween? = nil

	local function show(fraction: number, color: Color3)
		if tween then
			tween:Cancel()
			tween = nil
		end
		fill.BackgroundColor3 = color
		fill.Size = UDim2.fromScale(math.clamp(fraction, 0, 1), 1)
	end

	return {
		setVisible = function(_self: ChargeHud, visible: boolean)
			gui.Enabled = visible
		end,
		set = function(_self: ChargeHud, fraction: number)
			show(fraction, HUD.Fill)
		end,
		-- Runs the bar from `fraction` to full over `seconds`.
		refill = function(_self: ChargeHud, fraction: number, seconds: number)
			show(fraction, HUD.Refill)
			local info = TweenInfo.new(seconds, Enum.EasingStyle.Linear)
			local running = TweenService:Create(fill, info, { Size = UDim2.fromScale(1, 1) })
			tween = running
			running:Play()
		end,
	}
end

return ChargeHud
