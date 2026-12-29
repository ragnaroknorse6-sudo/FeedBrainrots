--!strict
-- The stamina bar over the item bar, shown while sprinting or refilling. Built
-- in the Classic colours; UI/UiStyle gives each UI style its own look.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local Config = require(ReplicatedStorage.Shared.Config)
local HudScale = require(script.Parent.HudScale)

local SPRINT = Config.Sprint
local LOOK = SPRINT.Bar
local EASE = TweenInfo.new(LOOK.FillSeconds, Enum.EasingStyle.Linear)

export type StaminaBar = {
	set: (self: StaminaBar, stamina: number, sprinting: boolean) -> (),
}

local StaminaBar = {}

local function round(object: GuiObject)
	local corner = Instance.new("UICorner")
	corner.CornerRadius = LOOK.Corner
	corner.Parent = object
end

function StaminaBar.new(parent: Instance): StaminaBar
	local back = Instance.new("Frame")
	back.Name = "Stamina"
	back.Size = LOOK.Size
	back.BackgroundColor3 = LOOK.Back
	back.BorderSizePixel = 0
	back.Visible = false
	round(back)
	local edge = Instance.new("UIStroke")
	edge.Color = LOOK.Edge
	edge.Thickness = 2
	edge.Parent = back
	HudScale.dock(back, LOOK.Above)

	local fill = Instance.new("Frame")
	fill.Name = "Fill"
	fill.Size = UDim2.fromScale(1, 1)
	fill.BackgroundColor3 = LOOK.Fill
	fill.BorderSizePixel = 0
	round(fill)
	fill.Parent = back
	back.Parent = parent

	local low = false
	return {
		set = function(_self: StaminaBar, stamina: number, sprinting: boolean)
			back.Visible = sprinting or stamina < 1
			local nowLow = stamina <= SPRINT.Stamina.MinToStart
			if nowLow ~= low then
				low = nowLow
				fill.BackgroundColor3 = if low then LOOK.Low else LOOK.Fill
			end
			fill.Visible = stamina > 0
			TweenService:Create(fill, EASE, { Size = UDim2.fromScale(stamina, 1) }):Play()
		end,
	}
end

return StaminaBar
