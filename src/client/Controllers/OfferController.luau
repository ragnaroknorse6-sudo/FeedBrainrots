--!strict
-- The smart offer card (steps 5.4a, 5.3g): slides up at the bottom, one button
-- to buy and one to dismiss. While the Starter Pack is on sale a small button
-- with the hours left brings its card back. Buying uses the shop's remotes.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local Config = require(ReplicatedStorage.Shared.Config)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local Net = require(ReplicatedStorage.Shared.Net)
local Pricing = require(ReplicatedStorage.Shared.Math.Pricing)
local Components = script.Parent.Parent.UI.Components
local Button = require(Components.Button)
local HudScale = require(script.Parent.Parent.UI.HudScale)
local Menu = require(script.Parent.Parent.UI.Menu)
local Style = require(Components.Style)

local OFFERS = Config.Offers
local CARD = OFFERS.Card
local STARTER = OFFERS.Starter
local THEME = Config.UiTheme
local REFRESH_SECONDS = 10

local OfferController = {}

local card: Frame
local titleLabel: TextLabel
local bodyLabel: TextLabel
local buyButton: Button.Button
local starterEntry: Menu.Entry
local current: string? = nil
local token = 0

local slide = TweenInfo.new(CARD.SlideSeconds, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local shownAt = CARD.Position

local function hiddenAt(): UDim2
	return shownAt + UDim2.fromOffset(0, CARD.HiddenOffset)
end

local function hide()
	token += 1
	current = nil
	TweenService:Create(card, slide, { Position = hiddenAt() }):Play()
end

local function priceText(moment: string): string
	local offer = OFFERS.Moments[moment]
	if offer.kind == "Pass" then
		return string.format(CARD.BuyText, Config.Passes.Passes[offer.id].robux)
	elseif offer.kind == "Consumable" then
		return string.format(CARD.BuyText, Config.Monetization.Consumables[offer.id].robux)
	end
	local item = Config.Catalog[offer.id]
	local rarity = Config.Rarities[item.rarity]
	local quote = Pricing.quote(item, if rarity then rarity.order else 1, Config.Pricing)
	return string.format(CARD.CashText, Format.abbreviate(quote.cash or 0))
end

local function show(moment: string)
	local offer = OFFERS.Moments[moment]
	if offer == nil then
		return
	end
	token += 1
	local mine = token
	current = moment
	titleLabel.Text = offer.title
	bodyLabel.Text = offer.text
	buyButton:SetText(priceText(moment))
	TweenService:Create(card, slide, { Position = shownAt }):Play()
	task.delay(CARD.ShowSeconds, function()
		if token == mine then
			hide()
		end
	end)
end

local function buy()
	local offer = if current then OFFERS.Moments[current] else nil
	if offer == nil then
		return
	end
	if offer.kind == "Pass" then
		Net.send("BuyPass", { id = offer.id })
	else
		local currency = if offer.kind == "Item" then "Cash" else "Robux"
		Net.send("BuyShopItem", { id = offer.id, currency = currency })
	end
	hide()
end

local function label(parent: Instance, name: string, position: UDim2, size: UDim2): TextLabel
	local made = Instance.new("TextLabel")
	made.Name = name
	made.BackgroundTransparency = 1
	made.Position = position
	made.Size = size
	made.TextWrapped = true
	made.Parent = parent
	return made
end

local function build()
	local gui = Instance.new("ScreenGui")
	gui.Name = "Offers"
	gui.ResetOnSpawn = false
	gui.DisplayOrder = CARD.DisplayOrder

	card = Instance.new("Frame")
	card.Active = true -- a finger on it must not walk the player
	card.Name = "OfferCard"
	card.AnchorPoint = Vector2.new(0.5, 1)
	HudScale.observe(function(compact: boolean)
		shownAt = if compact then CARD.PhonePosition else CARD.Position
		card.Size = if compact then CARD.PhoneSize else CARD.Size
		card.Position = if current then shownAt else hiddenAt()
	end)
	card.BackgroundColor3 = CARD.Color
	Style.corner(card)
	Style.outline(card)
	Style.padding(card)
	card.Parent = gui

	titleLabel = label(card, "Title", UDim2.new(), UDim2.fromScale(1, 0.28))
	Style.text(titleLabel, THEME.Fonts.Title, THEME.Colors.Text)
	bodyLabel = label(card, "Body", UDim2.fromScale(0, 0.3), UDim2.fromScale(1, 0.3))
	bodyLabel.Font = THEME.Fonts.Body
	bodyLabel.TextColor3 = THEME.Colors.TextDark
	bodyLabel.TextScaled = true

	buyButton = Button.new({
		Text = "",
		Color = "Green",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0, 1),
		Size = UDim2.fromScale(0.48, 0.4),
		OnClick = buy,
		Parent = card,
	})
	Button.new({
		Text = CARD.NoText,
		Color = "Red",
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.fromScale(1, 1),
		Size = UDim2.fromScale(0.48, 0.4),
		OnClick = hide,
		Parent = card,
	})
	starterEntry = Menu.button("Offer", function()
		show("Starter")
	end)
	starterEntry:SetVisible(false)
	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

local function refreshStarter()
	local untilTime = Players.LocalPlayer:GetAttribute(STARTER.UntilAttribute)
	local left = if typeof(untilTime) == "number" then untilTime - os.time() else 0
	starterEntry:SetVisible(left > 0)
end

function OfferController.start()
	build()
	Net.listen("Offer", function(payload: any)
		show(payload.moment)
	end)
	Players.LocalPlayer:GetAttributeChangedSignal(STARTER.UntilAttribute):Connect(refreshStarter)
	while true do
		refreshStarter()
		task.wait(REFRESH_SECONDS)
	end
end

return OfferController
