--!strict
-- The shops (step E1, design doc 4.3), drawn by UI/ShopWindow: the Shop with
-- every catalog item, boosts, passes and Gem packs, and the Snack Shop with the
-- food. A buy button sends an intent and the server decides.
--
-- Reads Config only; the server owns every price and every purchase.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Icon = require(script.Parent.Parent.UI.Icon)
local Menu = require(script.Parent.Parent.UI.Menu)
local ShopWindow = require(script.Parent.Parent.UI.ShopWindow)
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
type Entry = ShopWindow.Entry
type Offer = ShopWindow.Offer

local SHOP = Config.Shop
local FEED = Config.Feed

local ShopController = {}

local player = Players.LocalPlayer
local owned: { [string]: boolean } = {}
local foods: { [string]: number } = {}
local passes: { [string]: boolean } = {}
local shop: ShopWindow.ShopWindow
local snacks: ShopWindow.ShopWindow
local tabCategories: { [string]: { string } } = {}

local function quoteOf(item: CatalogItem): PriceQuote
	local rarity = Config.Rarities[item.rarity]
	return Pricing.quote(item, if rarity then rarity.order else 1, Config.Pricing)
end

local function isOwned(item: CatalogItem): boolean
	return Pricing.isFree(item) or owned[item.id] == true
end

-- A category's items, cheapest first.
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

-- The Tool in the player's bag or hands whose `attribute` is `id`.
local function toolOf(attribute: string, id: string): Tool?
	for _, place in { player:FindFirstChildOfClass("Backpack"), player.Character } :: { any } do
		for _, child in place:GetChildren() do
			if child:IsA("Tool") and child:GetAttribute(attribute) == id then
				return child
			end
		end
	end
	return nil
end

local function robuxOffer(robux: number, available: boolean, buy: () -> ()): Offer
	return {
		text = if available then `R$ {robux}` else SHOP.RobuxSoonText,
		color = SHOP.RobuxColor,
		enabled = available,
		buy = buy,
	}
end

local function hasProduct(robux: number): boolean
	return Receipts.productFor(Config.Monetization.ItemTiers, robux) ~= nil
end

local function itemOffers(item: CatalogItem): { Offer }
	local quote = quoteOf(item)
	local offers: { Offer } = {}
	local function buyWith(currency: string): () -> ()
		return function()
			Net.send("BuyShopItem", { id = item.id, currency = currency })
		end
	end
	if quote.cash then
		table.insert(offers, {
			text = `${Format.abbreviate(quote.cash)}`,
			icon = "cash",
			color = SHOP.CashColor,
			enabled = true,
			attribute = "Cash",
			price = quote.cash,
			buy = buyWith("Cash"),
		})
	end
	if quote.gems then
		table.insert(offers, {
			text = Format.abbreviate(quote.gems),
			icon = "gem",
			color = SHOP.GemsColor,
			enabled = true,
			attribute = "Gems",
			price = quote.gems,
			buy = buyWith("Gems"),
		})
	end
	if quote.robux then
		table.insert(offers, robuxOffer(quote.robux, hasProduct(quote.robux), buyWith("Robux")))
	end
	return offers
end

-- What the card says instead of a price, if it is not for sale to this player.
local function statusOf(item: CatalogItem): string?
	if isOwned(item) then
		return SHOP.OwnedText
	end
	local tier = player:GetAttribute(Config.Speed.TierAttribute)
	local prefix = Config.Speed.Ladder.ItemPrefix
	if typeof(tier) == "number" and SpeedTiers.reached(item.id, prefix, tier) then
		return SHOP.ReachedText
	end
	local before = if item.requires then Config.Catalog[item.requires] else nil
	if before and not isOwned(before) then
		return string.format(SHOP.RequiresText, before.name)
	end
	return nil
end

local function itemEntry(item: CatalogItem): Entry
	local rarity = Config.Rarities[item.rarity]
	local trail = Config.Cosmetics.Trails[item.id]
	local text = SHOP.Texts[item.id] or SHOP.Texts[item.category] or ""
	return {
		id = item.id,
		name = item.name,
		tag = `{item.rarity} {item.category}`,
		icon = Icon.forItem(item.id, item.category),
		tint = if trail
			then trail.from
			elseif item.look then item.look.color
			elseif rarity then rarity.color
			else nil,
		text = "",
		effects = { text },
		chip = item.rarity,
		status = statusOf(item),
		offers = function()
			return itemOffers(item)
		end,
		tool = if item.category == "Weapon"
			then function()
				return toolOf(Config.Weapons.IdAttribute, item.id)
			end
			else nil,
	}
end

-- A pass, a one-use boost or a Gem pack: only for Robux.
local function robuxEntry(
	id: string,
	name: string,
	tag: string,
	icon: string,
	text: string,
	status: string?,
	offer: Offer
): Entry
	return {
		id = id,
		name = name,
		tag = tag,
		icon = icon,
		text = "",
		effects = { text },
		status = status,
		offers = function()
			return { offer }
		end,
	}
end

local function passEntries(): { Entry }
	local ids: { string } = {}
	for id in Config.Passes.Passes do
		table.insert(ids, id)
	end
	table.sort(ids, function(a: string, b: string)
		return Config.Passes.Passes[a].order < Config.Passes.Passes[b].order
	end)
	local list: { Entry } = {}
	for _, id in ids do
		local def = Config.Passes.Passes[id]
		local offer = robuxOffer(def.robux, def.passId > 0, function()
			Net.send("BuyPass", { id = id })
		end)
		local status = if passes[id] then Config.Passes.Shop.OwnedText else nil
		table.insert(
			list,
			robuxEntry(id, def.name, "Forever", SHOP.PassesIcon, def.text, status, offer)
		)
	end
	return list
end

local function boostEntries(): { Entry }
	local ids: { string } = {}
	for id, def in Config.Monetization.Consumables do
		if def.order then
			table.insert(ids, id)
		end
	end
	table.sort(ids, function(a: string, b: string)
		local all = Config.Monetization.Consumables
		return (all[a].order or 0) < (all[b].order or 0)
	end)
	local list: { Entry } = {}
	for _, id in ids do
		local def = Config.Monetization.Consumables[id]
		local offer = robuxOffer(def.robux, hasProduct(def.robux), function()
			Net.send("BuyShopItem", { id = id, currency = "Robux" })
		end)
		local icon = SHOP.BoostIcons[id] or SHOP.BoostsIcon
		local text = Config.Boosts.Texts[id] or ""
		table.insert(list, robuxEntry(id, def.name, "One use", icon, text, nil, offer))
	end
	return list
end

local function gemEntries(): { Entry }
	local list: { Entry } = {}
	for _, pack in Config.Monetization.GemPacks do
		local offer = robuxOffer(pack.robux, pack.productId > 0, function()
			Net.send("BuyGemPack", { packId = pack.id })
		end)
		local name = `{Format.abbreviate(pack.gems)} Gems`
		table.insert(
			list,
			robuxEntry(pack.id, name, "Gem pack", "gem", SHOP.Texts.Gems, nil, offer)
		)
	end
	return list
end

-- A food: what the creature gets from it, sold in packs for Cash only.
local function foodEntry(foodId: string, food: Types.FoodDef): Entry
	local effects = { `+{Format.abbreviate(food.xp)} XP` }
	local meal = food.meal
	if meal then
		table.insert(effects, `{meal.text} for {meal.seconds // 60} min`)
	end
	local power = if food.power then Config.Powers[food.power] else nil
	if power and food.mutation then
		table.insert(effects, `First serving: {power.name} and {food.mutation}`)
	end
	local packs: { number } = {}
	for index, pack in FEED.Shop.Packs do
		packs[index] = pack.count
	end
	return {
		id = foodId,
		name = food.displayName,
		tag = if meal then meal.name else "",
		icon = Icon.forItem(foodId),
		tint = FEED.HandleColors[foodId] or FEED.DefaultHandleColor,
		weatherFood = foodId,
		text = "",
		effects = effects,
		chip = if meal then meal.text else effects[1],
		have = function()
			return foods[foodId] or 0
		end,
		packs = packs,
		offers = function(count: number)
			local price = FeedMath.packPrice(food.cost, count, FEED.Shop.Packs) or 0
			return {
				{
					text = `${Format.abbreviate(price)}`,
					icon = "cash",
					color = SHOP.CashColor,
					enabled = true,
					attribute = "Cash",
					price = price,
					buy = function()
						Net.send("BuyFood", { foodId = foodId, count = count })
					end,
				},
			}
		end,
		tool = function()
			return toolOf(FEED.ToolFoodAttribute, foodId)
		end,
	}
end

local function foodEntries(): { Entry }
	local ids: { string } = {}
	for foodId, food in Config.Foods :: { [string]: Types.FoodDef } do
		if food.cost > 0 then
			table.insert(ids, foodId)
		end
	end
	table.sort(ids, function(a: string, b: string)
		local all = Config.Foods :: { [string]: Types.FoodDef }
		return all[a].cost < all[b].cost
	end)
	local list: { Entry } = {}
	for index, foodId in ids do
		list[index] = foodEntry(foodId, (Config.Foods :: { [string]: Types.FoodDef })[foodId])
	end
	return list
end

local function load(tab: string): { Entry }
	if tab == SHOP.GemsTabName then
		return gemEntries()
	elseif tab == Config.Passes.Shop.TabName then
		return passEntries()
	elseif tab == Config.Boosts.Shop.TabName then
		return boostEntries()
	elseif tab == FEED.Shop.TabName then
		return foodEntries()
	end
	local list: { Entry } = {}
	for _, category in tabCategories[tab] or {} do
		for _, item in itemsOf(category) do
			table.insert(list, itemEntry(item))
		end
	end
	return list
end

local function buildTabs(): { ShopWindow.Tab }
	local tabs: { ShopWindow.Tab } = {}
	local placed: { [string]: boolean } = {}
	for _, tab in SHOP.Tabs do
		table.insert(tabs, { name = tab.name, icon = tab.icon })
		tabCategories[tab.name] = tab.categories
		for _, category in tab.categories do
			placed[category] = true
		end
	end
	for _, item in Config.Catalog do
		local category = item.category
		if not placed[category] then
			placed[category] = true
			tabCategories[category] = { category }
			table.insert(tabs, { name = category, icon = Icon.forItem(category) })
		end
	end
	if FEED.Shop.ShowTab then
		table.insert(
			tabs,
			FEED.Shop.TabIndex,
			{ name = FEED.Shop.TabName, icon = SHOP.Snacks.Icon }
		)
	end
	table.insert(tabs, { name = Config.Boosts.Shop.TabName, icon = SHOP.BoostsIcon })
	table.insert(tabs, { name = Config.Passes.Shop.TabName, icon = SHOP.PassesIcon })
	table.insert(tabs, { name = SHOP.GemsTabName, icon = "gem" })
	return tabs
end

local function onState(delta: Types.StateDelta)
	if delta.owned then
		owned = delta.owned
	end
	if delta.passes then
		passes = delta.passes
	end
	if delta.owned or delta.passes then
		shop:Refresh()
	end
	if delta.foods then
		foods = delta.foods
		shop:RefreshDetail()
		snacks:RefreshDetail()
	end
end

function ShopController.start()
	shop = ShopWindow.new({
		name = "Shop",
		title = SHOP.Title,
		subtitle = SHOP.Subtitle,
		tabs = buildTabs(),
		load = load,
	})
	snacks = ShopWindow.new({
		name = "Snacks",
		title = SHOP.Snacks.Title,
		subtitle = SHOP.Snacks.Subtitle,
		tabs = { { name = SHOP.Snacks.TabName, icon = SHOP.Snacks.Icon } },
		load = foodEntries,
	})
	Menu.button("Shop", function()
		shop:Toggle()
	end)
	Menu.button("Snacks", function()
		snacks:Toggle()
	end):SetVisible(FEED.Shop.InMenu)
	Net.listen("StateDelta", onState)
	player:GetAttributeChangedSignal(Config.Speed.TierAttribute):Connect(function()
		shop:Refresh()
	end)
end

return ShopController
