--!strict
-- The Welcome Back popup (step 6.2b): offline cash counts up, with Collect and
-- a Robux 2x Collect. Closing it with the X collects too. The cash itself is
-- worked out and paid by the server (OfflineService).

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local Button = require(script.Parent.Parent.UI.Components.Button)
local Panel = require(script.Parent.Parent.UI.Components.Panel)
local Config = require(ReplicatedStorage.Shared.Config)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local Net = require(ReplicatedStorage.Shared.Net)
local Offline = require(ReplicatedStorage.Shared.Math.Offline)
local Receipts = require(ReplicatedStorage.Shared.Math.Receipts)
local Types = require(ReplicatedStorage.Shared.Types)

local LOOK = Config.Offline.Panel
local THEME = Config.UiTheme
local MONEY = Config.Monetization
local DOUBLE_ID = "OfflineDouble"

local OfflineController = {}

local panel: Panel.Panel
local body: TextLabel
local number: TextLabel
local shown = Instance.new("NumberValue")
local waiting = 0 -- offline cash not collected yet

-- LoginController waits for this before it opens the calendar.
function OfflineController.isOpen(): boolean
	return panel ~= nil and panel:IsOpen()
end

local function label(position: UDim2, size: UDim2, color: Color3): TextLabel
	local made = Instance.new("TextLabel")
	made.BackgroundTransparency = 1
	made.Position = position
	made.Size = size
	made.Font = THEME.Fonts.Title
	made.TextColor3 = color
	made.TextScaled = true
	made.TextWrapped = true
	made.Parent = panel.Content
	return made
end

local function build()
	panel = Panel.new({
		Name = "WelcomeBack",
		Title = LOOK.Title,
		Size = LOOK.Size,
		DisplayOrder = LOOK.DisplayOrder,
	})
	body = label(UDim2.new(), UDim2.fromScale(1, 0.2), THEME.Colors.TextDark)
	number = label(UDim2.fromScale(0, 0.23), UDim2.fromScale(1, 0.42), LOOK.CashColor)

	Button.new({
		Text = LOOK.CollectText,
		Color = "Green",
		Size = UDim2.fromScale(0.48, 0.28),
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0, 1),
		OnClick = function()
			panel:Close() -- closing collects
		end,
		Parent = panel.Content,
	})
	local price = MONEY.Consumables[DOUBLE_ID].robux
	local available = Receipts.productFor(MONEY.ItemTiers, price) ~= nil
	local double = Button.new({
		Text = if available then string.format(LOOK.DoubleText, price) else LOOK.SoonText,
		Color = "Yellow",
		Size = UDim2.fromScale(0.48, 0.28),
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.fromScale(1, 1),
		OnClick = function()
			Net.send("BuyShopItem", { id = DOUBLE_ID, currency = "Robux" })
		end,
		Parent = panel.Content,
	})
	double:SetEnabled(available)
end

local function onOffline(offline: Types.OfflineCash)
	waiting = offline.cash
	if waiting <= 0 then
		panel:Close() -- collected, maybe by the 2x purchase
		return
	end
	body.Text = string.format(LOOK.BodyText, Offline.duration(offline.seconds))
	shown.Value = 0
	TweenService:Create(
		shown,
		TweenInfo.new(LOOK.CountSeconds, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
		{ Value = waiting }
	):Play()
	panel:Open()
end

function OfflineController.start()
	build()
	shown.Changed:Connect(function(value: number)
		number.Text = `${Format.abbreviate(value)}`
	end)
	panel.Closed:Connect(function()
		if waiting > 0 then
			waiting = 0
			Net.send("ClaimOffline", {})
		end
	end)
	Net.listen("StateDelta", function(delta: Types.StateDelta)
		if delta.offline then
			onOffline(delta.offline)
		end
	end)
end

return OfflineController
