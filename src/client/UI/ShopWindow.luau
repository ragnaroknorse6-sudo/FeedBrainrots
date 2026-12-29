--!strict
-- The window of every shop: a full-screen stall with tabs, item cards on the
-- right and the chosen item with its buy buttons on the left. It draws what it is
-- given and never decides anything.
--
--   local window = ShopWindow.new({ name = "Shop", title = "SHOP", ... })
--   window:Toggle()
--   window:Refresh()   -- after what is owned changed
--
-- Prices follow the balances by themselves, without rebuilding: income comes in
-- all the time, and a rebuild would drop the press of a finger on a button.

local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local Art = require(script.Parent.Art)
local BuffRow = require(script.Parent.BuffRow)
local Accent = require(script.Parent.Accent)
local ButtonFx = require(script.Parent.ButtonFx)
local Config = require(ReplicatedStorage.Shared.Config)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local Hotbar = require(script.Parent.Hotbar)
local Icon = require(script.Parent.Icon)
local Kit = require(script.Parent.Kit)
local Menu = require(script.Parent.Menu)
local Motion = require(script.Parent.Motion)
local Panel = require(script.Parent.Components.Panel)
local Skin = require(script.Parent.Skin)
local WeatherBadge = require(script.Parent.WeatherBadge)
local UiSound = require(script.Parent.UiSound)

local SHOP = Config.Shop
local HUD = Config.Hud
local COLORS = HUD.Colors
local SOUNDS = Config.UiTheme.Sounds
local SKIN = Config.UiTheme.Skin
local WHITE = Color3.new(1, 1, 1)
local MIDDLE = Vector2.new(0.5, 0.5)
local CENTRE = UDim2.fromScale(0.5, 0.5)

-- One way to pay. attribute and price are nil when it costs Robux.
export type Offer = {
	text: string,
	icon: string?,
	color: Color3,
	enabled: boolean,
	attribute: string?,
	price: number?,
	buy: () -> (),
}

export type Entry = {
	id: string,
	name: string,
	tag: string, -- under the name in the detail card
	icon: string,
	tint: Color3?,
	weatherFood: string?, -- a food id: its weather badge on the picture
	text: string,
	effects: { string },
	chip: string?, -- a few words on its card
	status: string?, -- shown instead of the buy buttons
	have: (() -> number)?,
	packs: { number }?, -- amounts to choose from
	offers: (pack: number) -> { Offer },
	tool: (() -> Tool?)?, -- can be held once owned
}

export type Tab = { name: string, icon: string }

export type Props = {
	name: string,
	title: string,
	subtitle: string,
	tabs: { Tab },
	load: (tab: string) -> { Entry },
}

export type ShopWindow = {
	Toggle: (self: ShopWindow) -> (),
	Open: (self: ShopWindow) -> (),
	Close: (self: ShopWindow) -> (),
	Refresh: (self: ShopWindow) -> (),
	RefreshDetail: (self: ShopWindow) -> (),
}

type Priced = { button: TextButton, offer: Offer }
type Card = { entry: Entry, button: TextButton }

local ShopWindow = {}

local player = Players.LocalPlayer

local function balance(attribute: string): number
	local value = player:GetAttribute(attribute)
	return if typeof(value) == "number" then value else 0
end

local function affords(offer: Offer): boolean
	return offer.enabled
		and (offer.attribute == nil or balance(offer.attribute) >= (offer.price or 0))
end

local function centred(
	parent: Instance,
	position: UDim2,
	size: UDim2,
	textSize: number,
	color: Color3?,
	font: Enum.Font?
): TextLabel
	local made = Kit.label(parent, position, size, textSize, color, font)
	made.TextXAlignment = Enum.TextXAlignment.Center
	return made
end

-- Green for what you have, grey for what you cannot buy yet.
local function statusColor(status: string?): Color3
	return if status == SHOP.OwnedText or status == SHOP.ReachedText
		then SHOP.OwnedColor
		else SHOP.DisabledColor
end

-- Light text needs a dark edge on the bright pieces.
local function outline(label: TextLabel, thickness: number)
	local made = Instance.new("UIStroke")
	made.Color = COLORS.Dark
	made.Thickness = thickness
	made.Parent = label
end

local function block(parent: Instance, name: string, color: Color3): TextButton
	local made = Kit.button(parent, UDim2.new(), color, SHOP.Corner)
	made.Name = name
	Skin.border(made, COLORS.Dark, SKIN.ButtonThickness)
	Skin.shade(made)
	ButtonFx.raise(made, nil, true)
	return made
end

local function listOf(parent: Instance, gap: number): UIListLayout
	local layout = Instance.new("UIListLayout")
	layout.FillDirection = Enum.FillDirection.Horizontal
	layout.VerticalAlignment = Enum.VerticalAlignment.Center
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = UDim.new(0, gap)
	layout.Parent = parent
	return layout
end

local function scroller(parent: Instance, name: string): ScrollingFrame
	local made = Instance.new("ScrollingFrame")
	made.Name = name
	made.BackgroundTransparency = 1
	made.BorderSizePixel = 0
	made.CanvasSize = UDim2.new()
	made.ScrollBarThickness = 5
	made.ScrollBarImageColor3 = COLORS.Muted
	made.Parent = parent
	return made
end

-- Room for the borders, which a scrolling frame would cut off.
local function room(parent: Instance, edge: number, below: number)
	local made = Instance.new("UIPadding")
	local width = UDim.new(0, edge)
	made.PaddingTop, made.PaddingBottom = width, UDim.new(0, below)
	made.PaddingLeft, made.PaddingRight = width, width
	made.Parent = parent
end

local function clear(parent: Instance)
	for _, child in parent:GetChildren() do
		if child:IsA("GuiObject") then
			child:Destroy()
		end
	end
end

local function wallet(
	parent: Instance,
	order: number,
	icon: string,
	color: Color3,
	attribute: string
)
	local pill = Kit.frame(parent, UDim2.fromOffset(SHOP.Pill.X, SHOP.Pill.Y), color)
	pill.Name = attribute
	pill.LayoutOrder = order
	Skin.border(pill, COLORS.Dark, SKIN.ButtonThickness)
	Skin.depth(pill)
	Skin.shade(pill)
	local image = Icon.new(icon, UDim2.fromOffset(SHOP.Pill.Y + 6, SHOP.Pill.Y + 6), pill)
	image.AnchorPoint = Vector2.new(0, 0.5)
	image.Position = UDim2.new(0, -4, 0.5, 0)
	local label = centred(
		pill,
		UDim2.fromOffset(SHOP.Pill.Y, 8),
		UDim2.new(1, -SHOP.Pill.Y - 12, 1, -16),
		22,
		WHITE,
		HUD.TitleFont
	)
	local function refresh()
		label.Text = Format.abbreviate(math.floor(balance(attribute)))
	end
	player:GetAttributeChangedSignal(attribute):Connect(refresh)
	refresh()
end

function ShopWindow.new(props: Props): ShopWindow
	local self = {} :: ShopWindow
	local gui = Kit.gui(`{props.name}Window`, SHOP.Order)
	gui.Enabled = false
	-- The shade and the awning reach past the notch, to the screen edges.
	gui.ClipToDeviceSafeArea = false
	gui.SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
	-- Empty: it only tells where the whole screen starts.
	local edge = Kit.gui(`{props.name}Edge`, SHOP.Order, Enum.ScreenInsets.None)
	edge.Parent = player:WaitForChild("PlayerGui")

	local shade = Kit.button(gui, UDim2.fromScale(1, 1))
	shade.Name = "Shade"
	shade.BackgroundColor3 = COLORS.Dark
	shade.BackgroundTransparency = SHOP.Shade
	shade.Selectable = false
	shade.Modal = true -- frees the mouse in first person
	-- Past the notch too.
	shade.Size = UDim2.new(1, 400, 1, 400)
	shade.Position = UDim2.fromOffset(-200, -200)

	-- Everything sits on `root`, laid out in px at the reference height.
	local root = Kit.frame(gui, UDim2.fromScale(1, 1))
	root.Name = "Window"
	root.Visible = false
	root.ZIndex = 2
	local scale = Instance.new("UIScale")
	scale.Parent = root
	Hotbar.coveredBy(root)

	local awning = Art.new("Awning", UDim2.fromOffset(100, 50), root)
	awning.ScaleType = Enum.ScaleType.Stretch
	awning.Visible = false
	local stripes: { ImageLabel } = {}
	local flags = Art.new("Flags", UDim2.fromOffset(250, 75), root)

	local plate = Kit.frame(root, UDim2.new(), SHOP.TitleColor, SHOP.Corner)
	plate.Name = "Title"
	Skin.border(plate)
	Skin.depth(plate)
	Skin.shade(plate)
	local stall = Art.new("Stall", UDim2.fromScale(0.92, 0.92), plate)
	stall.SizeConstraint = Enum.SizeConstraint.RelativeYY
	stall.AnchorPoint = Vector2.new(0, 0.5)
	stall.Position = UDim2.new(0, 10, 0.5, 0)
	local titleLabel =
		Kit.label(plate, UDim2.new(), UDim2.new(), SHOP.PC.TitleSize, COLORS.Butter, HUD.TitleFont)
	titleLabel.Text = props.title
	outline(titleLabel, 2)
	local subLabel = Kit.label(plate, UDim2.new(), UDim2.new(), SHOP.PC.SubSize)
	subLabel.Text = props.subtitle

	local wallets = Kit.frame(root, UDim2.new(1, 0, 0, SHOP.CloseSize))
	wallets.Name = "Wallets"
	wallets.AnchorPoint = Vector2.new(1, 0)
	listOf(wallets, 16).HorizontalAlignment = Enum.HorizontalAlignment.Right
	wallet(wallets, 1, "cash", SHOP.CashColor, "Cash")
	wallet(wallets, 2, "gem", SHOP.GemsColor, "Gems")
	wallet(wallets, 3, "tear", SHOP.TearsColor, Config.Defence.TokensAttribute)
	local close = block(wallets, "Close", COLORS.Coral)
	close.Size = UDim2.fromOffset(SHOP.CloseSize, SHOP.CloseSize)
	close.LayoutOrder = 4
	local cross = Icon.new("close", UDim2.fromScale(0.62, 0.62), close)
	cross.AnchorPoint, cross.Position = MIDDLE, CENTRE

	local tabRow = scroller(root, "Tabs")
	tabRow.AutomaticCanvasSize = Enum.AutomaticSize.X
	tabRow.ScrollingDirection = Enum.ScrollingDirection.X
	tabRow.ScrollBarThickness = 0
	listOf(tabRow, 10)
	room(tabRow, 3, 12)

	local detail = Kit.frame(root, UDim2.new(), SHOP.DetailColor, SHOP.Corner)
	detail.Name = "Detail"
	Skin.border(detail, COLORS.Dark, SKIN.WindowThickness)
	Skin.depth(detail)
	local back = Instance.new("CanvasGroup") -- keeps the rays inside the round corners
	back.BackgroundTransparency = 1
	back.Size = UDim2.fromScale(1, 1)
	back.ZIndex = 0
	Kit.corner(back, SHOP.Corner)
	back.Parent = detail
	local rays = Art.new("Rays", UDim2.fromScale(1.6, 1.6), back)
	rays.SizeConstraint = Enum.SizeConstraint.RelativeYY
	rays.AnchorPoint = MIDDLE
	rays.Position = UDim2.fromScale(0.5, 0.34)
	rays.ImageTransparency = SHOP.RaysTransparency
	local detailBody = Kit.frame(detail, UDim2.fromScale(1, 1))
	detailBody.Name = "Body"

	local panel = Kit.frame(root, UDim2.new(), SHOP.PanelColor, SHOP.Corner)
	panel.Name = "Items"
	Skin.border(panel)
	Skin.depth(panel)
	local grid = scroller(panel, "Grid")
	grid.Position = UDim2.fromOffset(8, 8)
	grid.Size = UDim2.new(1, -16, 1, -16)
	grid.AutomaticCanvasSize = Enum.AutomaticSize.Y
	grid.ScrollingDirection = Enum.ScrollingDirection.Y
	grid.VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar
	room(grid, 4, 12)
	local cells = Instance.new("UIGridLayout")
	cells.SortOrder = Enum.SortOrder.LayoutOrder
	cells.Parent = grid
	local empty = centred(panel, UDim2.fromScale(0, 0.4), UDim2.new(1, 0, 0, 40), 24, COLORS.Muted)
	empty.Text = SHOP.EmptyText

	local bottom = Kit.frame(root, UDim2.new(), SHOP.PanelColor, SHOP.Corner)
	bottom.Name = "Bottom"
	bottom.AnchorPoint = Vector2.new(0, 1)
	Skin.border(bottom)
	Skin.depth(bottom)
	local boostsTitle = Kit.label(
		bottom,
		UDim2.new(0, 16, 0.5, -12),
		UDim2.fromOffset(80, 24),
		18,
		COLORS.Butter,
		HUD.TitleFont
	)
	boostsTitle.Text = SHOP.BoostsTitle
	local noBoosts =
		Kit.label(bottom, UDim2.new(0, 100, 0.5, -11), UDim2.fromOffset(200, 22), 17, COLORS.Muted)
	noBoosts.Text = SHOP.NoBoostsText
	local boosts = BuffRow.new(bottom, true)
	boosts.frame.AnchorPoint = Vector2.new(0, 0.5)
	boosts.frame.Position = UDim2.new(0, 104, 0.5, 0)
	boosts.changed = function()
		noBoosts.Visible = boosts.count == 0
	end
	local actions = Kit.frame(bottom, UDim2.new(0.5, -8, 1, 0))
	actions.AnchorPoint = Vector2.new(1, 0)
	actions.Position = UDim2.new(1, -8, 0, 0)
	listOf(actions, 10).HorizontalAlignment = Enum.HorizontalAlignment.Right
	local function action(order: number, icon: string, text: string, color: Color3): TextButton
		local dark = color == SHOP.UseColor
		local made = block(actions, text, color)
		made.LayoutOrder = order
		made.Size = UDim2.new(0, 172, 1, -18)
		local image = Icon.new(icon, UDim2.fromScale(0.86, 0.86), made)
		image.SizeConstraint = Enum.SizeConstraint.RelativeYY
		image.AnchorPoint = Vector2.new(0, 0.5)
		image.Position = UDim2.new(0, 8, 0.5, 0)
		local label = centred(
			made,
			UDim2.new(0, 50, 0.5, -12),
			UDim2.new(1, -58, 0, 24),
			20,
			if dark then SHOP.DetailText else WHITE,
			HUD.TitleFont
		)
		label.Text = text
		return made
	end
	local bag = action(1, "bag", SHOP.BagText, SHOP.BagColor)
	local use = action(2, "hand", SHOP.UseText, SHOP.UseColor)

	-- State ---------------------------------------------------------------------

	local look = SHOP.PC
	local isOpen = false
	local activeTab = props.tabs[1].name
	local chosen: { [string]: string } = {} -- tab -> entry id
	local pack = 1 -- index into the entry's packs
	local entry: Entry? = nil
	local cards: { Card } = {}
	local tabButtons: { [string]: TextButton } = {}
	local tabLabels: { [string]: TextLabel } = {}
	local pricedDetail: { Priced } = {}
	local pricedCards: { Priced } = {}
	local haveLabel: TextLabel? = nil

	local function paintPriced(list: { Priced })
		for _, priced in list do
			local ok = affords(priced.offer)
			priced.button.BackgroundColor3 = if ok then priced.offer.color else SHOP.DisabledColor
		end
	end

	local function paintUse()
		local tool = if entry and entry.tool then entry.tool() else nil
		use.Visible = tool ~= nil
	end

	local function buildDetail()
		clear(detailBody)
		table.clear(pricedDetail)
		haveLabel = nil
		detail.Visible = entry ~= nil
		paintUse()
		if entry == nil then
			return
		end
		local shown = entry
		local dark = SHOP.DetailText
		local big = look.Texts
		local y = if big then 16 else 10
		local name = centred(
			detailBody,
			UDim2.fromOffset(12, y),
			UDim2.new(1, -24, 0, if big then 34 else 28),
			if big then 30 else 24,
			WHITE,
			HUD.TitleFont
		)
		name.Text = shown.name
		outline(name, 2.5)
		y += if big then 38 else 28
		local tag = centred(detailBody, UDim2.fromOffset(12, y), UDim2.new(1, -24, 0, 18), 16, dark)
		tag.Text = shown.tag
		y += if big then 26 else 18

		local picture = Icon.new(shown.icon, UDim2.fromOffset(look.Icon, look.Icon), detailBody)
		picture.AnchorPoint = Vector2.new(0.5, 0)
		picture.Position = UDim2.new(0.5, 0, 0, y)
		y += look.Icon + (if big then 10 else 2)

		if big and shown.text ~= "" then
			local text = centred(
				detailBody,
				UDim2.fromOffset(24, y),
				UDim2.new(1, -48, 0, 46),
				SHOP.BodyTextSize,
				dark
			)
			text.Text = shown.text
			y += 54
		end

		-- From the bottom up: the buy buttons, then the amount.
		local buttons = Kit.frame(detailBody, UDim2.new(1, -28, 0, look.BuyHeight - 6))
		buttons.Name = "Buttons"
		buttons.AnchorPoint = Vector2.new(0, 1)
		buttons.Position = UDim2.new(0, 14, 1, if big then -20 else -14)
		listOf(buttons, 8)
		local top = look.BuyHeight + (if big then 24 else 14)

		local packs = shown.packs
		if packs or shown.have then
			local row = Kit.frame(detailBody, UDim2.new(1, -28, 0, 44))
			row.Name = "Amount"
			row.AnchorPoint = Vector2.new(0, 1)
			row.Position = UDim2.new(0, 14, 1, -top)
			top += 50
			if shown.have then
				haveLabel = Kit.label(
					row,
					UDim2.new(0, 2, 0.5, -11),
					UDim2.new(1, if packs then -178 else 0, 0, 22),
					18,
					dark
				);
				(haveLabel :: TextLabel).Text = string.format(SHOP.HaveText, shown.have())
			end
			if packs then
				pack = math.min(pack, #packs)
				local stepper = Kit.frame(row, UDim2.new(0, 170, 1, 0))
				stepper.Name = "Stepper"
				stepper.AnchorPoint = Vector2.new(1, 0)
				stepper.Position = UDim2.fromScale(1, 0)
				local amount = centred(
					stepper,
					UDim2.new(0, 46, 0.5, -14),
					UDim2.new(1, -92, 0, 28),
					26,
					dark,
					HUD.TitleFont
				)
				amount.Text = string.format(SHOP.PackText, packs[pack])
				for icon, step in { minus = -1, plus = 1 } do
					local button = block(stepper, icon, Accent.at(1))
					button.Size = UDim2.fromOffset(44, 44)
					button.AnchorPoint = Vector2.new(if step > 0 then 1 else 0, 0)
					button.Position = UDim2.fromScale(if step > 0 then 1 else 0, 0)
					local image = Icon.new(icon, UDim2.fromScale(0.7, 0.7), button)
					image.AnchorPoint, image.Position = MIDDLE, CENTRE
					button.Activated:Connect(function()
						local following = math.clamp(pack + step, 1, #packs)
						if following ~= pack then
							UiSound.play(SOUNDS.Click)
							pack = following
							buildDetail()
						end
					end)
				end
			end
		end

		-- Between the picture and the amount: what it does.
		if #shown.effects > 0 then
			local box =
				Kit.frame(detailBody, UDim2.new(1, -28, 1, -y - top), SHOP.EffectColor, SHOP.Corner)
			box.Position = UDim2.fromOffset(14, y)
			box.BackgroundTransparency = 0.25
			local offset = 6
			if big then
				local heading = centred(
					box,
					UDim2.fromOffset(8, 8),
					UDim2.new(1, -16, 0, 20),
					17,
					SHOP.DetailEdge,
					HUD.TitleFont
				)
				heading.Text = SHOP.EffectsTitle
				offset = 32
			end
			local lines = centred(
				box,
				UDim2.fromOffset(10, offset),
				UDim2.new(1, -20, 1, -offset - 6),
				if big then SHOP.EffectTextSize else SHOP.BodyTextSize,
				dark
			)
			lines.Text = table.concat(shown.effects, if big then "\n" else "  |  ")
		end

		local function buyButton(
			count: number,
			text: string,
			icon: string?,
			color: Color3
		): TextButton
			local button = block(buttons, "Buy", color)
			button.Size = UDim2.new(1 / count, -8 * (count - 1) / count, 1, 0)
			local left = 8
			if icon then
				local size = if count > 2 then 24 else 34
				local image = Icon.new(icon, UDim2.fromOffset(size, size), button)
				image.AnchorPoint = Vector2.new(0, 0.5)
				image.Position = UDim2.new(0, 7, 0.5, 0)
				left = size + 10
			end
			local label = centred(
				button,
				UDim2.new(0, left, 0.5, -14),
				UDim2.new(1, -left - 8, 0, 28),
				24,
				WHITE,
				HUD.TitleFont
			)
			label.Text = text
			return button
		end
		if shown.status then
			buyButton(1, shown.status, nil, statusColor(shown.status)).Active = false
			return
		end
		local offers = shown.offers(if packs then packs[pack] else 1)
		for _, offer in offers do
			local button = buyButton(#offers, offer.text, offer.icon, offer.color)
			button.Activated:Connect(function()
				if affords(offer) then
					UiSound.play(SOUNDS.Click)
					offer.buy()
				else
					ButtonFx.shake(button)
				end
			end)
			if affords(offer) then
				ButtonFx.shine(button)
			end
			table.insert(pricedDetail, { button = button, offer = offer })
		end
		paintPriced(pricedDetail)
	end

	local function paintCards()
		for _, card in cards do
			local active = card.entry == entry
			card.button.BackgroundColor3 = if active then SHOP.CardActiveColor else SHOP.CardColor
			local border = card.button:FindFirstChild("Border") :: UIStroke
			border.Color = if active then COLORS.Butter else COLORS.Dark
		end
	end

	local function choose(picked: Entry)
		entry = picked
		chosen[activeTab] = picked.id
		paintCards()
		buildDetail()
	end

	local function buildCard(order: number, item: Entry)
		local card = block(grid, item.id, SHOP.CardColor)
		card.LayoutOrder = order
		local name = centred(
			card,
			UDim2.fromOffset(8, 7),
			UDim2.new(1, -16, 0, 22),
			SHOP.NameTextSize,
			WHITE,
			HUD.TitleFont
		)
		name.Text = item.name
		local tile = Kit.frame(
			card,
			UDim2.new(1, -20, 1, if item.chip and look.Texts then -100 else -72),
			(item.tint or SHOP.PanelColor):Lerp(SHOP.PanelColor, SHOP.TileFade),
			UDim.new(0, 12)
		)
		tile.Position = UDim2.fromOffset(10, 32)
		local picture = Icon.new(item.icon, UDim2.fromScale(0.96, 0.96), tile)
		picture.SizeConstraint = Enum.SizeConstraint.RelativeYY
		picture.AnchorPoint, picture.Position = MIDDLE, CENTRE
		if item.weatherFood then
			WeatherBadge.make(tile, item.weatherFood)
		end

		if item.chip and look.Texts then
			local chip = centred(card, UDim2.new(0, 10, 1, -64), UDim2.new(1, -20, 0, 22), 17)
			chip.Text = item.chip
		end

		local offers = if item.status then {} else item.offers(1)
		local first: Offer? = offers[1]
		local price = Kit.button(
			card,
			UDim2.new(1, -20, 0, 28),
			if first then first.color else statusColor(item.status)
		)
		price.Name = "Price"
		price.Active = false -- the card takes the tap
		price.Selectable = false
		price.Interactable = false
		price.AnchorPoint = Vector2.new(0, 1)
		price.Position = UDim2.new(0, 10, 1, -8)
		local label = centred(
			price,
			UDim2.fromOffset(8, 4),
			UDim2.new(1, -16, 1, -8),
			18,
			WHITE,
			HUD.TitleFont
		)
		label.Text = item.status or (if first then first.text else "")
		if first then
			table.insert(pricedCards, { button = price, offer = first })
		end
		card.Activated:Connect(function()
			UiSound.play(SOUNDS.Click)
			choose(item)
		end)
		table.insert(cards, { entry = item, button = card })
	end

	local function buildCards()
		if not isOpen then
			return
		end
		local focus = GuiService.SelectedObject
		local focused = if focus and focus:IsDescendantOf(grid) then focus.Name else nil
		clear(grid)
		table.clear(cards)
		table.clear(pricedCards)
		local entries = props.load(activeTab)
		for order, item in entries do
			buildCard(order, item)
		end
		paintPriced(pricedCards)
		empty.Visible = #entries == 0
		local picked: Entry? = entries[1]
		for _, item in entries do
			if item.id == chosen[activeTab] then
				picked = item
			end
		end
		entry = picked
		paintCards()
		buildDetail()
		if focused then
			for _, card in cards do
				if card.entry.id == focused then
					GuiService.SelectedObject = card.button
				end
			end
		end
	end

	local function selectTab(name: string)
		activeTab = name
		pack = 1
		for order, tab in props.tabs do
			local button = tabButtons[tab.name]
			local active = tab.name == name
			button.BackgroundColor3 = if active then SHOP.TabActiveColor else Accent.at(order)
			tabLabels[tab.name].TextColor3 = if active then SHOP.DetailText else WHITE
		end
		grid.CanvasPosition = Vector2.zero
		buildCards()
	end

	-- Layout --------------------------------------------------------------------

	local function layout()
		local screen = gui.AbsoluteSize
		if screen.Y <= 1 then
			return -- not laid out yet
		end
		local compact = screen.Y <= Config.CompactHud.MaxHeight
		local before = look
		look = (if compact then SHOP.Phone else SHOP.PC) :: typeof(SHOP.PC)
		local factor = screen.Y / (if compact then SHOP.PhoneReference else SHOP.Reference)
		scale.Scale = factor
		root.Size = UDim2.fromScale(1 / factor, 1 / factor)
		local width = screen.X / factor

		-- What a phone keeps free above the window.
		local above = math.max(0, (gui.AbsolutePosition.Y - edge.AbsolutePosition.Y) / factor)
		local count = math.ceil((width + 400) / look.AwningTile)
		for index = #stripes + 1, count do
			local stripe = awning:Clone()
			stripe.Visible = true
			stripe.Parent = root
			stripes[index] = stripe
		end
		for index, stripe in stripes do
			stripe.Visible = index <= count
			stripe.Size = UDim2.fromOffset(look.AwningTile + 1, look.Awning + above)
			stripe.Position = UDim2.fromOffset(-200 + (index - 1) * look.AwningTile, -above)
		end

		local side, gap = look.Side, look.Gap
		plate.Position = UDim2.fromOffset(look.TitleLeft, look.TitleTop)
		plate.Size = UDim2.fromOffset(look.Title.X, look.Title.Y)
		local left = look.Title.Y + 14
		titleLabel.Position = UDim2.new(0, left, 0.12, 0)
		titleLabel.Size = UDim2.new(1, -left - 12, 0.46, 0);
		(titleLabel:FindFirstChildOfClass("UITextSizeConstraint") :: UITextSizeConstraint).MaxTextSize =
			look.TitleSize
		subLabel.Position = UDim2.new(0, left, 0.6, 0)
		subLabel.Size = UDim2.new(1, -left - 12, 0.28, 0);
		(subLabel:FindFirstChildOfClass("UITextSizeConstraint") :: UITextSizeConstraint).MaxTextSize =
			look.SubSize
		wallets.Position = UDim2.new(
			1,
			-side,
			0,
			look.TitleTop + (look.Title.Y - SHOP.CloseSize) / 2 + (if compact then 4 else 0)
		)
		local flagLeft = look.TitleLeft + look.Title.X + 20
		flags.Position = UDim2.fromOffset(flagLeft, look.Awning + 2)
		flags.Visible = width - flagLeft - side - (SHOP.Pill.X + 16) * 3 - SHOP.CloseSize > 260

		local y = look.TitleTop + look.Title.Y + gap
		tabRow.Position = UDim2.fromOffset(side - 3, y - 3)
		tabRow.Size = UDim2.new(1, -side * 2 + 6, 0, look.TabHeight + 15)
		for tab, button in tabButtons do
			local label = tabLabels[tab];
			(label:FindFirstChildOfClass("UITextSizeConstraint") :: UITextSizeConstraint).MaxTextSize =
				look.TabSize
			button.Size =
				UDim2.fromOffset(#tab * look.TabSize * 0.6 + look.TabHeight + 22, look.TabHeight)
		end
		y += look.TabHeight + gap
		local below = look.BottomHeight + gap * 2
		detail.Position = UDim2.fromOffset(side, y)
		detail.Size = UDim2.new(0, look.DetailWidth, 1, -y - below)
		panel.Position = UDim2.fromOffset(side + look.DetailWidth + gap, y)
		panel.Size = UDim2.new(1, -side * 2 - look.DetailWidth - gap, 1, -y - below)
		bottom.Position = UDim2.new(0, side, 1, -gap)
		bottom.Size = UDim2.new(1, -side * 2, 0, look.BottomHeight)

		local inner = width - side * 2 - look.DetailWidth - gap - 16 - 8 - 6
		local columns = math.max(1, (inner + 10) // (look.CardWidth + 10))
		cells.CellPadding = UDim2.fromOffset(10, 18)
		cells.CellSize =
			UDim2.new(1 / columns, -10 * (columns - 1) / columns - 1, 0, look.CardHeight)
		buildDetail()
		if look ~= before then
			buildCards()
		end
	end

	for order, tab in props.tabs do
		local button = block(tabRow, tab.name, Accent.at(1))
		button.LayoutOrder = order
		local image = Icon.new(tab.icon, UDim2.fromScale(0.8, 0.8), button)
		image.SizeConstraint = Enum.SizeConstraint.RelativeYY
		image.AnchorPoint = Vector2.new(0, 0.5)
		image.Position = UDim2.new(0, 8, 0.5, 0)
		local label = Kit.label(
			button,
			UDim2.new(0, 54, 0.5, -13),
			UDim2.new(1, -62, 0, 26),
			SHOP.PC.TabSize,
			nil,
			HUD.TitleFont
		)
		label.Text = tab.name
		tabButtons[tab.name], tabLabels[tab.name] = button, label
		button.Activated:Connect(function()
			UiSound.play(SOUNDS.Click)
			selectTab(tab.name)
		end)
	end

	-- Open and close ------------------------------------------------------------

	function self.Open(_: ShopWindow)
		if isOpen then
			return
		end
		isOpen = true
		Panel.claim(self :: any)
		UiSound.play(SOUNDS.Open)
		gui.Enabled = true
		root.Visible = true
		layout()
		selectTab(activeTab)
		if Motion.on() then
			root.Position = UDim2.fromScale(0, SHOP.EnterFrom)
			TweenService:Create(
				root,
				TweenInfo.new(SHOP.EnterSeconds, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
				{ Position = UDim2.new() }
			):Play()
		end
		if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
			GuiService.SelectedObject = tabButtons[activeTab]
		end
	end

	function self.Close(_: ShopWindow)
		if not isOpen then
			return
		end
		isOpen = false
		Panel.release(self :: any)
		UiSound.play(SOUNDS.Close)
		root.Visible = false
		gui.Enabled = false
	end

	function self.Toggle(_: ShopWindow)
		if isOpen then
			self:Close()
		else
			self:Open()
		end
	end

	function self.Refresh(_: ShopWindow)
		buildCards()
	end

	-- After the amount held changed: no rebuild, so a press is not lost.
	function self.RefreshDetail(_: ShopWindow)
		if isOpen and entry and entry.have and haveLabel then
			haveLabel.Text = string.format(SHOP.HaveText, entry.have())
			paintUse()
		end
	end

	close.Activated:Connect(function()
		self:Close()
	end)
	bag.Activated:Connect(function()
		self:Close()
		Menu.open("Inventory")
	end)
	use.Activated:Connect(function()
		local tool = if entry and entry.tool then entry.tool() else nil
		local character = player.Character
		local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
		if tool and humanoid and humanoid.Health > 0 then
			self:Close()
			humanoid:EquipTool(tool)
		end
	end)
	local function onBalance()
		if isOpen then
			paintPriced(pricedCards)
			paintPriced(pricedDetail)
		end
	end
	player:GetAttributeChangedSignal("Cash"):Connect(onBalance)
	player:GetAttributeChangedSignal("Gems"):Connect(onBalance)
	gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		if isOpen then
			layout()
		end
	end)
	gui.Parent = player:WaitForChild("PlayerGui")
	return self
end

return ShopWindow
