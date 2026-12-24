--!strict
-- The GILL-O-WATT's laser meter: an arc under the crosshair with one small
-- dot for each shot left, shown while aiming. While an empty tank
-- recharges, the dots come back one by one.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local Config = require(ReplicatedStorage.Shared.Config)
local Crosshair = require(script.Parent.Crosshair)
local HudScale = require(script.Parent.Parent.UI.HudScale)

local HUD = Config.Weapons.ChargeHud
local SHOTS = Config.Weapons.Blaster.MaxCharge

export type ChargeHud = {
	setVisible: (self: ChargeHud, visible: boolean) -> (),
	set: (self: ChargeHud, fraction: number) -> (),
	refill: (self: ChargeHud, fraction: number, seconds: number) -> (),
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
	holder.Size = UDim2.fromOffset(HUD.Radius * 2, HUD.Radius * 2)
	HudScale.attach(holder, HUD.PhoneScale)
	holder.Visible = false
	holder.Parent = gui
	Crosshair.Shown:Connect(function(visible: boolean)
		holder.Visible = visible
	end)

	local dots: { Frame } = {}
	for index = 1, SHOTS do
		local along = if SHOTS > 1 then (index - 1) / (SHOTS - 1) else 0.5
		local angle = math.rad(90 + HUD.HalfAngle * (1 - 2 * along)) -- left to right
		local dot = Instance.new("Frame")
		dot.Name = "Dot"
		dot.AnchorPoint = Vector2.new(0.5, 0.5)
		dot.Position =
			UDim2.new(0.5, math.cos(angle) * HUD.Radius, 0.5, math.sin(angle) * HUD.Radius)
		dot.Size = UDim2.fromOffset(HUD.DotSize, HUD.DotSize)
		dot.BorderSizePixel = 0
		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0.5, 0)
		corner.Parent = dot
		local edge = Instance.new("UIStroke")
		edge.Color = HUD.EdgeColor
		edge.Thickness = HUD.DotEdge
		edge.Parent = dot
		dot.Parent = holder
		dots[index] = dot
	end

	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")

	local shown = Instance.new("NumberValue") -- shots, counting up in a refill
	local lit = -1
	local color = HUD.Fill
	local tween: Tween? = nil

	local function draw()
		local count = math.floor(shown.Value + 1e-3)
		if count == lit then
			return
		end
		lit = count
		for index, dot in dots do
			local on = index <= count
			dot.BackgroundColor3 = if on then color else HUD.EmptyColor
			dot.BackgroundTransparency = if on then 0 else HUD.EmptyTransparency
		end
	end
	shown.Changed:Connect(draw)

	local function show(fraction: number, isRefill: boolean)
		if tween then
			tween:Cancel()
			tween = nil
		end
		color = if isRefill
			then HUD.Refill
			elseif fraction <= HUD.LowFraction then HUD.Low
			else HUD.Fill
		lit = -1
		shown.Value = math.clamp(fraction, 0, 1) * SHOTS
		draw()
	end

	return {
		setVisible = function(_self: ChargeHud, visible: boolean)
			gui.Enabled = visible
		end,
		set = function(_self: ChargeHud, fraction: number)
			show(fraction, false)
		end,
		-- Lights the dots from `fraction` to full over `seconds`.
		refill = function(_self: ChargeHud, fraction: number, seconds: number)
			show(fraction, true)
			local info = TweenInfo.new(math.max(seconds, 0), Enum.EasingStyle.Linear)
			local running = TweenService:Create(shown, info, { Value = SHOTS })
			tween = running
			running.Completed:Once(function(state: Enum.PlaybackState)
				if state == Enum.PlaybackState.Completed then
					show(1, false)
				end
			end)
			running:Play()
		end,
	}
end

return ChargeHud
