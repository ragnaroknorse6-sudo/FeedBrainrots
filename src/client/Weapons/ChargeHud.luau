--!strict
-- The GILL-O-WATT's crosshair, shown while aiming: its two thick bars are the
-- tank of shots. Each shot drains a tenth from both ends, and the next one
-- fills back over its refill time.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local Config = require(ReplicatedStorage.Shared.Config)
local Crosshair = require(script.Parent.Crosshair)
local HudScale = require(script.Parent.Parent.UI.HudScale)

local HUD = Config.Weapons.ChargeHud
local SHOTS = Config.Weapons.Blaster.MaxCharge
local REFILL = Config.Weapons.Blaster.RefillTime

export type ChargeHud = {
	setVisible: (self: ChargeHud, visible: boolean) -> (),
	set: (self: ChargeHud, charge: number, nextIn: number) -> (),
}

local ChargeHud = {}

function ChargeHud.new(): ChargeHud
	local gui = Instance.new("ScreenGui")
	gui.Name = "ChargeHud"
	gui.ResetOnSpawn = false
	gui.ScreenInsets = Enum.ScreenInsets.None -- the true middle, like the crosshair
	gui.Enabled = false

	local holder = Instance.new("Frame")
	holder.Name = "Charge"
	holder.BackgroundTransparency = 1
	holder.AnchorPoint = Vector2.new(0.5, 0.5)
	holder.Position = UDim2.fromScale(0.5, 0.5)
	holder.Size = UDim2.fromOffset(0, 0)
	HudScale.attach(holder, HUD.PhoneScale)
	holder.Visible = false
	holder.Parent = gui
	Crosshair.Shown:Connect(function(visible: boolean)
		holder.Visible = visible
	end)

	local picture = Instance.new("ImageLabel")
	picture.Name = "Frame"
	picture.BackgroundTransparency = 1
	picture.AnchorPoint = Vector2.new(0.5, 0.5)
	picture.Size = UDim2.fromOffset(HUD.FrameSize.X, HUD.FrameSize.Y)
	picture.Image = HUD.Frame
	picture.Parent = holder

	local tanks: { Frame } = {}
	for index, y in { -HUD.TankY, HUD.TankY } do
		local tank = Instance.new("Frame")
		tank.Name = "Tank"
		tank.AnchorPoint = Vector2.new(0.5, 0.5)
		tank.Position = UDim2.fromOffset(0, y)
		tank.BorderSizePixel = 0
		tank.ZIndex = 2
		tank.Parent = holder
		tanks[index] = tank
	end

	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")

	local shown = Instance.new("NumberValue") -- shots; the fraction is the next one
	local color = HUD.Fill
	local tween: Tween? = nil

	local function draw()
		local width = HUD.TankSize.X * math.clamp(shown.Value / SHOTS, 0, 1)
		for _, tank in tanks do
			tank.Visible = width >= 1
			tank.Size = UDim2.fromOffset(width, HUD.TankSize.Y)
			tank.BackgroundColor3 = color
		end
	end
	shown.Changed:Connect(draw)
	draw()

	return {
		setVisible = function(_self: ChargeHud, visible: boolean)
			gui.Enabled = visible
		end,
		-- `nextIn` is the seconds until the next shot is back; 0 when full.
		set = function(_self: ChargeHud, charge: number, nextIn: number)
			if tween then
				tween:Cancel()
				tween = nil
			end
			color = if charge <= HUD.LowFraction * SHOTS then HUD.Low else HUD.Fill
			if nextIn <= 0 then
				shown.Value = charge
				draw()
				return
			end
			shown.Value = charge + math.clamp(1 - nextIn / REFILL, 0, 1)
			draw()
			local info = TweenInfo.new(nextIn, Enum.EasingStyle.Linear)
			local running = TweenService:Create(shown, info, { Value = charge + 1 })
			tween = running
			running:Play()
		end,
	}
end

return ChargeHud
