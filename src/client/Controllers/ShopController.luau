--!strict
-- The shop panel (step E1, design doc 4.3): a HUD button opens a panel with
-- one tab per catalog category and a card per item. A card shows the item's
-- Cash, Gems and Robux prices; tapping one sends a BuyShopItem intent and the
-- server decides. The Robux button waits for E2.
--
-- Reads Config only; the server owns every price and every purchase.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local Panel = require(script.Parent.Parent.UI.Components.Panel)
local Hotbar = require(script.Parent.Parent.UI.Hotbar)
local Config = require(ReplicatedStorage.Shared.Config)
local FeedMath = require(ReplicatedStorage.Shared.Math.Feed)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local Net = require(ReplicatedStorage.Shared.Net)
local Pricing = require(ReplicatedStorage.Shared.Math.Pricing)
local Receipts = require(ReplicatedStorage.Shared.Math.Receipts)
local SpeedTiers = require(ReplicatedStorage.Shared.Math.SpeedTiers)
local Types = require(ReplicatedStorage.Shared.Types)

type CatalogItem = Types.CatalogItem
type PriceQuote = Types.PriceQuote

local SHOP = Config.Shop
local FEED = Config.Feed

local ShopController = {}

-- The shop as other panels see it, so they can close it (Panel.claim).
local window = {} :: { Close: (any) -> () }

local owned: { [string]: boolean } = {}
local foods: { [string]: number } = {}
local passes: { [string]: boolean } = {}
local activeTab: string = ""
local tabs: { string } = {}

local panel: Frame
local panelScale: UIScale
local tabList: ScrollingFrame
local grid: ScrollingFrame
local emptyLabel: TextLabel
local balanceLabel: TextLabel
local tabButtons: { [string]: TextButton } = {}

local function corner(parent: Instance)
	local made = Instance.new("UICorner")
	made.CornerRadius = SHOP.Corner
	made.Parent = parent
end

local function style(button: TextButton | TextLabel, color: Color3)
	button.BackgroundColor3 = color
	button.TextColor3 = SHOP.TextColor
	button.Font = Enum.Font.FredokaOne
	button.TextScaled = true
	corner(button)
end

local function quoteOf(item: CatalogItem): PriceQuote
	local rarity = Config.Rarities[item.rarity]
	return Pricing.quote(item, if rarity then rarity.order else 1, Config.Pricing)
end

local function isOwned(item: CatalogItem): boolean
	return Pricing.isFree(item) or owned[item.id] == true
end

-- Catalog categories in tab order.
local function categories(): { string }
	local seen: { [string]: boolean } = {}
	local list: { string } = {}
	for _, item in Config.Catalog do
		if not seen[item.category] then
			seen[item.category] = true
			table.insert(list, item.category)
		end
	end
	local rank: { [string]: number } = {}
	for index, name in SHOP.TabOrder do
		rank[name] = index
	end
	table.sort(list, function(a: string, b: string)
		local ra, rb = rank[a] or math.huge, rank[b] or math.huge
		if ra ~= rb then
			return ra < rb
		end
		return a < b
	end)
	return list
end

-- A tab's items, cheapest first, by their Robux price then Cash price.
local function itemsOf(category: string): { CatalogItem }
	local list: { CatalogItem } = {}
	for _, item in Config.Catalog do
		if item.category == category then
			table.insert(list, item)
		end
	end
	table.sort(list, function(a: CatalogItem, b: CatalogItem)
		local qa, qb = quoteOf(a), quoteOf(b)
		local pa, pb = qa.cash or 0, qb.cash or 0
		if pa ~= pb then
			return pa < pb
		end
		return a.name < b.name
	end)
	return list
end

local function balance(attribute: string): number
	local value = Players.LocalPlayer:GetAttribute(attribute)
	return if typeof(value) == "number" then value else 0
end

local function buyButton(
	parent: Instance,
	order: number,
	text: string,
	color: Color3,
	enabled: boolean,
	onClick: (() -> ())?
)
	local button = Instance.new("TextButton")
	button.LayoutOrder = order
	button.Size = UDim2.new(1, 0, 0, 30)
	button.Text = text
	style(button, if enabled then color else SHOP.DisabledColor)
	button.AutoButtonColor = enabled
	button.Active = enabled
	button.Parent = parent
	if enabled and onClick then
		button.Activated:Connect(onClick)
	end
end

-- The colour shown on a trail or skin card's tile.
local function previewColor(item: CatalogItem, fallback: Color3): Color3
	local trail = Config.Cosmetics.Trails[item.id]
	if trail then
		return trail.from
	end
	return if item.look then item.look.color else fallback
end

local function buildCard(item: CatalogItem)
	local quote = quoteOf(item)
	local rarity = Config.Rarities[item.rarity]
	local rarityColor = if rarity then rarity.color else SHOP.MutedColor

	local card = Instance.new("Frame")
	card.Name = item.id
	card.BackgroundColor3 = SHOP.CardColor
	card.Size = SHOP.CardSize
	corner(card)

	local stroke = Instance.new("UIStroke")
	stroke.Color = rarityColor
	stroke.Thickness = 2
	stroke.Parent = card

	-- Placeholder icon: a rarity-coloured tile with the item's initial.
	local icon = Instance.new("TextLabel")
	icon.Size = UDim2.new(1, -16, 0, 70)
	icon.Position = UDim2.fromOffset(8, 8)
	icon.Text = item.name:sub(1, 1):upper()
	style(icon, previewColor(item, rarityColor))
	icon.Parent = card

	local name = Instance.new("TextLabel")
	name.BackgroundTransparency = 1
	name.Position = UDim2.fromOffset(8, 82)
	name.Size = UDim2.new(1, -16, 0, 22)
	name.Text = item.name
	name.Font = Enum.Font.FredokaOne
	name.TextColor3 = SHOP.TextColor
	name.TextScaled = true
	name.Parent = card

	local buttons = Instance.new("Frame")
	buttons.BackgroundTransparency = 1
	buttons.Position = UDim2.fromOffset(8, 108)
	buttons.Size = UDim2.new(1, -16, 1, -116)
	buttons.Parent = card
	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0, 4)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Parent = buttons

	if isOwned(item) then
		-- Equipped in the Inventory. Free items are owned from the start.
		buyButton(buttons, 1, SHOP.OwnedText, SHOP.OwnedColor, false, nil)
		card.Parent = grid
		return
	end

	local tier = Players.LocalPlayer:GetAttribute(Config.Speed.TierAttribute)
	if
		typeof(tier) == "number"
		and SpeedTiers.reached(item.id, Config.Speed.Ladder.ItemPrefix, tier)
	then
		buyButton(buttons, 1, SHOP.ReachedText, SHOP.OwnedColor, false, nil)
		card.Parent = grid
		return
	end

	if quote.cash then
		local price = quote.cash
		buyButton(
			buttons,
			1,
			`${Format.abbreviate(price)}`,
			SHOP.CashColor,
			balance("Cash") >= price,
			function()
				Net.send("BuyShopItem", { id = item.id, currency = "Cash" })
			end
		)
	end
	if quote.gems then
		local price = quote.gems
		buyButton(
			buttons,
			2,
			`{Format.abbreviate(price)} Gems`,
			SHOP.GemsColor,
			balance("Gems") >= price,
			function()
				Net.send("BuyShopItem", { id = item.id, currency = "Gems" })
			end
		)
	end
	if quote.robux then
		local available = Receipts.productFor(Config.Monetization.ItemTiers, quote.robux) ~= nil
		buyButton(
			buttons,
			3,
			if available then `R$ {quote.robux}` else `R$ {quote.robux} - {SHOP.RobuxSoonText}`,
			SHOP.RobuxColor,
			available,
			function()
				Net.send("BuyShopItem", { id = item.id, currency = "Robux" })
			end
		)
	end
	card.Parent = grid
end

local function refreshBalance()
	balanceLabel.Text =
		`${Format.abbreviate(balance("Cash"))}   {Format.abbreviate(balance("Gems"))} Gems`
end

-- Rebuilds the cards of the active tab. Runs on open, tab change and after
-- a balance or ownership change, never per frame.
-- A Robux Gem pack card. The Robux prompt is opened by the server.
local function buildPackCard(pack: Types.GemPack)
	local card = Instance.new("Frame")
	card.Name = pack.id
	card.BackgroundColor3 = SHOP.CardColor
	card.Size = SHOP.CardSize
	corner(card)

	local icon = Instance.new("TextLabel")
	icon.Size = UDim2.new(1, -16, 0, 70)
	icon.Position = UDim2.fromOffset(8, 8)
	icon.Text = "G"
	style(icon, SHOP.GemsColor)
	icon.Parent = card

	local name = Instance.new("TextLabel")
	name.BackgroundTransparency = 1
	name.Position = UDim2.fromOffset(8, 82)
	name.Size = UDim2.new(1, -16, 0, 22)
	name.Text = `{Format.abbreviate(pack.gems)} Gems`
	name.Font = Enum.Font.FredokaOne
	name.TextColor3 = SHOP.TextColor
	name.TextScaled = true
	name.Parent = card

	local buttons = Instance.new("Frame")
	buttons.BackgroundTransparency = 1
	buttons.Position = UDim2.fromOffset(8, 108)
	buttons.Size = UDim2.new(1, -16, 1, -116)
	buttons.Parent = card
	local available = pack.productId > 0
	buyButton(
		buttons,
		1,
		if available then `R$ {pack.robux}` else `R$ {pack.robux} - {SHOP.RobuxSoonText}`,
		SHOP.RobuxColor,
		available,
		function()
			Net.send("BuyGemPack", { packId = pack.id })
		end
	)
	card.Parent = grid
end

-- A card for a pass or a one-use purchase: name, text and one Robux button.
local function buildRobuxCard(
	order: number,
	name: string,
	text: string,
	price: string,
	enabled: boolean,
	onBuy: () -> ()
)
	local card = Instance.new("Frame")
	card.Name = name
	card.LayoutOrder = order
	card.BackgroundColor3 = SHOP.CardColor
	card.Size = SHOP.CardSize
	corner(card)

	local title = Instance.new("TextLabel")
	title.Position = UDim2.fromOffset(8, 8)
	title.Size = UDim2.new(1, -16, 0, 70)
	title.Text = name
	title.TextWrapped = true
	style(title, SHOP.TabActiveColor)
	title.Parent = card

	local body = Instance.new("TextLabel")
	body.BackgroundTransparency = 1
	body.Position = UDim2.fromOffset(8, 84)
	body.Size = UDim2.new(1, -16, 1, -130)
	body.Text = text
	body.TextWrapped = true
	body.Font = Enum.Font.FredokaOne
	body.TextColor3 = SHOP.TextColor
	body.TextSize = SHOP.BodyTextSize
	body.TextYAlignment = Enum.TextYAlignment.Top
	body.Parent = card

	local buttons = Instance.new("Frame")
	buttons.BackgroundTransparency = 1
	buttons.AnchorPoint = Vector2.new(0, 1)
	buttons.Position = UDim2.new(0, 8, 1, -8)
	buttons.Size = UDim2.new(1, -16, 0, 30)
	buttons.Parent = card
	buyButton(buttons, 1, price, SHOP.RobuxColor, enabled, onBuy)
	card.Parent = grid
end

local function robuxText(robux: number, available: boolean): string
	return if available then `R$ {robux}` else `R$ {robux} - {SHOP.RobuxSoonText}`
end

local function buildPassCards(): number
	local count = 0
	for id, def in Config.Passes.Passes do
		local has = passes[id] == true
		local available = def.passId > 0
		buildRobuxCard(
			def.order,
			def.name,
			def.text,
			if has then Config.Passes.Shop.OwnedText else robuxText(def.robux, available),
			available and not has,
			function()
				Net.send("BuyPass", { id = id })
			end
		)
		count += 1
	end
	return count
end

local function buildBoostCards(): number
	local count = 0
	for id, def in Config.Monetization.Consumables do
		if def.order == nil then
			continue
		end
		local available = Receipts.productFor(Config.Monetization.ItemTiers, def.robux) ~= nil
		buildRobuxCard(
			def.order,
			def.name,
			Config.Boosts.Texts[id] or "",
			robuxText(def.robux, available),
			available,
			function()
				Net.send("BuyShopItem", { id = id, currency = "Robux" })
			end
		)
		count += 1
	end
	return count
end

-- A food card: its passive and one buy button per pack, for Cash only.
local function buildFoodCard(foodId: string, food: Types.FoodDef)
	local card = Instance.new("Frame")
	card.Name = foodId
	card.LayoutOrder = food.cost
	card.BackgroundColor3 = SHOP.CardColor
	card.Size = SHOP.CardSize
	corner(card)

	local icon = Instance.new("TextLabel")
	icon.Size = UDim2.new(1, -16, 0, 44)
	icon.Position = UDim2.fromOffset(8, 8)
	icon.Text = `+{food.xp} XP`
	style(icon, FEED.HandleColors[foodId] or FEED.DefaultHandleColor)
	icon.TextStrokeTransparency = 0.4
	icon.Parent = card

	local name = Instance.new("TextLabel")
	name.BackgroundTransparency = 1
	name.Position = UDim2.fromOffset(8, 54)
	name.Size = UDim2.new(1, -16, 0, 22)
	name.Text = `{food.displayName} (have {foods[foodId] or 0})`
	name.Font = Enum.Font.FredokaOne
	name.TextColor3 = SHOP.TextColor
	name.TextScaled = true
	name.Parent = card

	local note = Instance.new("TextLabel")
	note.BackgroundTransparency = 1
	note.Position = UDim2.fromOffset(8, 78)
	note.Size = UDim2.new(1, -16, 0, 46)
	local meal = food.meal
	local lines = {}
	if meal then
		table.insert(lines, `{meal.name}: {meal.text}, {meal.seconds // 60} min`)
	end
	if food.mutation then
		table.insert(lines, `{food.mutation} chance up`)
	end
	note.Text = table.concat(lines, "\n")
	note.TextWrapped = true
	note.Font = Enum.Font.FredokaOne
	note.TextColor3 = SHOP.MutedColor
	note.TextScaled = true
	note.Parent = card

	local buttons = Instance.new("Frame")
	buttons.BackgroundTransparency = 1
	buttons.Position = UDim2.fromOffset(8, 130)
	buttons.Size = UDim2.new(1, -16, 1, -138)
	-- Two by two, so each stays big enough to tap on a phone.
	local gap = FEED.Shop.ButtonGap
	local layout = Instance.new("UIGridLayout")
	layout.CellPadding = UDim2.fromOffset(gap, gap)
	layout.CellSize = UDim2.new(0.5, -gap / 2, 0.5, -gap / 2)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Parent = buttons
	buttons.Parent = card
	for index, pack in FEED.Shop.Packs do
		local count = pack.count
		local price = FeedMath.packPrice(food.cost, count, FEED.Shop.Packs) or 0
		buyButton(
			buttons,
			index,
			`x{count}\n${Format.abbreviate(price)}`,
			SHOP.CashColor,
			balance("Cash") >= price,
			function()
				Net.send("BuyFood", { foodId = foodId, count = count })
			end
		)
	end
	card.Parent = grid
end

local function refreshCards()
	if not panel.Visible then
		return
	end
	for _, child in grid:GetChildren() do
		if child:IsA("Frame") then
			child:Destroy()
		end
	end
	local count = 0
	if activeTab == SHOP.GemsTabName then
		for _, pack in Config.Monetization.GemPacks do
			buildPackCard(pack)
			count += 1
		end
	elseif activeTab == Config.Passes.Shop.TabName then
		count = buildPassCards()
	elseif activeTab == Config.Boosts.Shop.TabName then
		count = buildBoostCards()
	elseif activeTab == FEED.Shop.TabName then
		for foodId, food in Config.Foods do
			if food.cost > 0 then
				buildFoodCard(foodId, food)
				count += 1
			end
		end
	else
		local items = itemsOf(activeTab)
		for _, item in items do
			buildCard(item)
		end
		count = #items
	end
	emptyLabel.Visible = count == 0
	refreshBalance()
end

local function selectTab(category: string)
	activeTab = category
	for name, button in tabButtons do
		button.BackgroundColor3 = if name == category then SHOP.TabActiveColor else SHOP.TabColor
	end
	refreshCards()
end

local function setOpen(open: boolean)
	if open == panel.Visible then
		return
	end
	if open then
		Panel.claim(window)
		panel.Visible = true
		panelScale.Scale = SHOP.OpenFromScale
		TweenService:Create(panelScale, TweenInfo.new(SHOP.OpenSeconds), { Scale = 1 }):Play()
		refreshCards()
	else
		Panel.release(window)
		panel.Visible = false
	end
end

function window.Close(_: any)
	setOpen(false)
end

local function build()
	local gui = Instance.new("ScreenGui")
	gui.Name = "Shop"
	gui.ResetOnSpawn = false
	gui.DisplayOrder = SHOP.DisplayOrder

	local openButton = Instance.new("TextButton")
	openButton.AnchorPoint = Vector2.new(0, 0.5)
	openButton.Position = SHOP.ButtonPosition
	openButton.Size = SHOP.ButtonSize
	openButton.Text = SHOP.ButtonText
	style(openButton, SHOP.PanelColor)
	openButton.Parent = gui

	panel = Instance.new("Frame")
	panel.AnchorPoint = Vector2.new(0.5, 0.5)
	panel.Position = UDim2.fromScale(0.5, 0.5)
	panel.Size = SHOP.PanelSize
	panel.BackgroundColor3 = SHOP.PanelColor
	panel.Visible = false
	corner(panel)
	local limit = Instance.new("UISizeConstraint")
	limit.MaxSize = SHOP.PanelMaxSize
	limit.Parent = panel
	panelScale = Instance.new("UIScale")
	panelScale.Parent = panel
	panel.Parent = gui
	Hotbar.coveredBy(panel)

	local close = Instance.new("TextButton")
	close.AnchorPoint = Vector2.new(1, 0)
	close.Position = UDim2.new(1, -8, 0, 8)
	close.Size = UDim2.fromOffset(36, 36)
	close.Text = SHOP.CloseText
	style(close, SHOP.TabColor)
	close.Parent = panel

	balanceLabel = Instance.new("TextLabel")
	balanceLabel.BackgroundTransparency = 1
	balanceLabel.AnchorPoint = Vector2.new(1, 0)
	balanceLabel.Position = UDim2.new(1, -52, 0, 8)
	balanceLabel.Size = UDim2.fromOffset(240, 36)
	balanceLabel.Font = Enum.Font.FredokaOne
	balanceLabel.TextColor3 = SHOP.CashColor
	balanceLabel.TextScaled = true
	balanceLabel.TextXAlignment = Enum.TextXAlignment.Right
	balanceLabel.Parent = panel

	tabList = Instance.new("ScrollingFrame")
	tabList.BorderSizePixel = 0
	tabList.ScrollBarThickness = 4
	tabList.CanvasSize = UDim2.new()
	tabList.AutomaticCanvasSize = Enum.AutomaticSize.Y
	tabList.BackgroundTransparency = 1
	tabList.Position = UDim2.fromOffset(8, 8)
	tabList.Size = UDim2.new(SHOP.TabWidth, -8, 1, -16)
	tabList.Parent = panel
	local tabLayout = Instance.new("UIListLayout")
	tabLayout.Padding = UDim.new(0, 6)
	tabLayout.SortOrder = Enum.SortOrder.LayoutOrder
	tabLayout.Parent = tabList

	grid = Instance.new("ScrollingFrame")
	grid.BackgroundTransparency = 1
	grid.BorderSizePixel = 0
	grid.Position = UDim2.new(SHOP.TabWidth, 0, 0, 52)
	grid.Size = UDim2.new(1 - SHOP.TabWidth, -8, 1, -60)
	grid.AutomaticCanvasSize = Enum.AutomaticSize.Y
	grid.CanvasSize = UDim2.new()
	grid.ScrollBarThickness = 6
	grid.Parent = panel
	local gridLayout = Instance.new("UIGridLayout")
	gridLayout.CellSize = SHOP.CardSize
	gridLayout.CellPadding = UDim2.fromOffset(SHOP.CardPadding, SHOP.CardPadding)
	gridLayout.SortOrder = Enum.SortOrder.LayoutOrder
	gridLayout.Parent = grid

	emptyLabel = Instance.new("TextLabel")
	emptyLabel.BackgroundTransparency = 1
	emptyLabel.Position = UDim2.fromScale(SHOP.TabWidth, 0.4)
	emptyLabel.Size = UDim2.new(1 - SHOP.TabWidth, 0, 0, 40)
	emptyLabel.Text = SHOP.EmptyText
	emptyLabel.Font = Enum.Font.FredokaOne
	emptyLabel.TextColor3 = SHOP.MutedColor
	emptyLabel.TextScaled = true
	emptyLabel.Visible = false
	emptyLabel.Parent = panel

	tabs = categories()
	if FEED.Shop.ShowTab then
		table.insert(tabs, FEED.Shop.TabIndex, FEED.Shop.TabName)
	end
	table.insert(tabs, Config.Boosts.Shop.TabName)
	table.insert(tabs, Config.Passes.Shop.TabName)
	table.insert(tabs, SHOP.GemsTabName)
	for index, category in tabs do
		local button = Instance.new("TextButton")
		button.LayoutOrder = index
		button.Size = UDim2.new(1, 0, 0, 40)
		button.Text = category
		style(button, SHOP.TabColor)
		button.Parent = tabList
		button.Activated:Connect(function()
			selectTab(category)
		end)
		tabButtons[category] = button
	end

	openButton.Activated:Connect(function()
		setOpen(not panel.Visible)
	end)
	close.Activated:Connect(function()
		setOpen(false)
	end)
	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

local function onState(delta: Types.StateDelta)
	if delta.owned then
		owned = delta.owned
		refreshCards()
	end
	if delta.passes then
		passes = delta.passes
		refreshCards()
	end
	if delta.foods then
		foods = delta.foods
		if activeTab == FEED.Shop.TabName then
			refreshCards()
		end
	end
end

function ShopController.start()
	build()
	if #tabs > 0 then
		selectTab(tabs[1])
	end
	Net.listen("StateDelta", onState)
	local player = Players.LocalPlayer
	player:GetAttributeChangedSignal("Cash"):Connect(refreshCards)
	player:GetAttributeChangedSignal("Gems"):Connect(refreshCards)
	player:GetAttributeChangedSignal(Config.Speed.TierAttribute):Connect(refreshCards)
end

return ShopController
