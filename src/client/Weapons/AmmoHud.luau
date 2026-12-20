--!strict
-- Rounds left and a reload button, above the hotbar while the Blaster is held.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)

local HUD = Config.Weapons.AmmoHud

export type AmmoHud = {
	button: GuiButton, -- reload
	setVisible: (self: AmmoHud, visible: boolean) -> (),
	set: (self: AmmoHud, ammo: number, size: number, reloading: boolean) -> (),
}

local AmmoHud = {}

local function round(object: GuiObject)
	local corner = Instance.new("UICorner")
	corner.CornerRadius = HUD.Corner
	corner.Parent = object
end

local function style(object: TextLabel | TextButton)
	object.BackgroundColor3 = HUD.Color
	object.BackgroundTransparency = 0.25
	object.TextColor3 = Color3.new(1, 1, 1)
	object.Font = Enum.Font.FredokaOne
	object.TextScaled = true
	round(object)
end

function AmmoHud.new(): AmmoHud
	local gui = Instance.new("ScreenGui")
	gui.Name = "AmmoHud"
	gui.ResetOnSpawn = false
	gui.Enabled = false

	local label = Instance.new("TextLabel")
	label.Name = "Ammo"
	label.AnchorPoint = Vector2.new(1, 1)
	label.Position = HUD.Position
	label.Size = HUD.LabelSize
	style(label)
	label.Parent = gui

	local button = Instance.new("TextButton")
	button.Name = "Reload"
	button.Text = "RELOAD"
	button.AnchorPoint = Vector2.new(0, 1)
	button.Position = HUD.Position + UDim2.fromOffset(HUD.Gap, 0)
	button.Size = HUD.ButtonSize
	style(button)
	button.Parent = gui

	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")

	return {
		button = button,
		setVisible = function(_self: AmmoHud, visible: boolean)
			gui.Enabled = visible
		end,
		set = function(_self: AmmoHud, ammo: number, size: number, reloading: boolean)
			label.Text = if reloading then "Reloading" else `{ammo} / {size}`
		end,
	}
end

return AmmoHud
