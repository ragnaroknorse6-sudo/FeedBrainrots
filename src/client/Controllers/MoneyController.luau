--!strict
-- Beside the minimap: gems, and tears when switched on in the
-- menu, under the cash (CashController).

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local ButtonFx = require(script.Parent.Parent.UI.ButtonFx)
local Config = require(ReplicatedStorage.Shared.Config)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local HudScale = require(script.Parent.Parent.UI.HudScale)
local HudSwitch = require(script.Parent.Parent.UI.HudSwitch)
local Icon = require(script.Parent.Parent.UI.Icon)
local Kit = require(script.Parent.Parent.UI.Kit)
local Menu = require(script.Parent.Parent.UI.Menu)
local Skin = require(script.Parent.Parent.UI.Skin)
local UiSound = require(script.Parent.Parent.UI.UiSound)

local MONEY = Config.HudPanels.Money

local MoneyController = {}

local player = Players.LocalPlayer

local function pill(
	layer: Frame,
	row: number,
	icon: string,
	look: typeof(MONEY.Gems),
	attribute: string,
	opens: string
): Frame
	local holder = Kit.frame(layer, UDim2.fromOffset(MONEY.Width, MONEY.Height))
	HudScale.place(
		holder,
		Vector2.new(1, 0),
		Vector2.new(MONEY.Right, MONEY.Top + MONEY.Step * row),
		MONEY.PhoneScale,
		Vector2.new(MONEY.PhoneRight, MONEY.PhoneTop + MONEY.Step * MONEY.PhoneScale * row)
	)
	local made = Kit.button(holder, UDim2.fromScale(1, 1), look.fill)
	made.Name = attribute
	made.AnchorPoint = Vector2.new(0.5, 0.5)
	made.Position = UDim2.fromScale(0.5, 0.5)
	Skin.border(made, look.border)
	Skin.shade(made)
	ButtonFx.raise(made, Config.Hud.PillDepth)
	local image = Icon.new(icon, UDim2.fromOffset(MONEY.Icon, MONEY.Icon), made)
	image.AnchorPoint = Vector2.new(0, 0.5)
	image.Position = UDim2.new(0, -10, 0.5, 0)
	local label = Kit.label(
		made,
		UDim2.new(0, MONEY.Icon - 8, 0.5, 0),
		UDim2.new(1, -MONEY.Icon - MONEY.Plus, 0, MONEY.TextSize + 4),
		MONEY.TextSize,
		look.ink,
		Config.Hud.TitleFont
	)
	label.AnchorPoint = Vector2.new(0, 0.5)
	label.TextXAlignment = Enum.TextXAlignment.Center
	local plus =
		Kit.frame(made, UDim2.fromOffset(MONEY.Plus, MONEY.Plus), look.border, UDim.new(0, 8))
	plus.AnchorPoint = Vector2.new(1, 0.5)
	plus.Position = UDim2.new(1, -7, 0.5, 0)
	local cross = Icon.new("plus", UDim2.fromScale(0.8, 0.8), plus)
	cross.AnchorPoint = Vector2.new(0.5, 0.5)
	cross.Position = UDim2.fromScale(0.5, 0.5)

	made.Activated:Connect(function()
		UiSound.play(Config.UiTheme.Sounds.Click)
		Menu.open(opens)
	end)
	local last: number? = nil
	local function refresh()
		local value = player:GetAttribute(attribute)
		local now = if typeof(value) == "number" then value else 0
		label.Text = Format.abbreviate(now)
		if last and now > last then
			ButtonFx.pop(made)
		end
		last = now
	end
	player:GetAttributeChangedSignal(attribute):Connect(refresh)
	refresh()
	return holder
end

function MoneyController.start()
	local gui = Kit.gui("MoneyHud", Config.HudPanels.Order)
	local layer = HudSwitch.besideMap(gui)
	pill(layer, 1, "gem", MONEY.Gems, "Gems", "Shop")
	local tears = pill(layer, 2, "tear", MONEY.Tears, Config.Defence.TokensAttribute, "Defend")
	HudSwitch.observe("hudTears", function(on: boolean)
		tears.Visible = on
	end)
	gui.Parent = player:WaitForChild("PlayerGui")
end

return MoneyController
