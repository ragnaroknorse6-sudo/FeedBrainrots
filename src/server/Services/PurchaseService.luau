--!strict
-- Catalog purchases with Cash or Gems (step E1). The client sends an intent
-- ({ id, currency }); the server prices it from Config, takes the payment,
-- grants the item and tells the player.
--
-- Payment is taken before the grant and given back if the grant fails, so a
-- player is never charged for nothing.
--
-- Robux (step E2): Gem packs are developer products. BuyGemPack only opens
-- the Roblox prompt; the Gems come from ProcessReceipt, which records the
-- receipt id and the Gems together (a replayed receipt grants nothing), saves,
-- and only then tells Roblox the purchase was granted.

local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Pricing = require(ReplicatedStorage.Shared.Math.Pricing)
local Receipts = require(ReplicatedStorage.Shared.Math.Receipts)
local SpeedTiers = require(ReplicatedStorage.Shared.Math.SpeedTiers)
local Signal = require(ReplicatedStorage.Shared.Util.Signal)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)

type PriceQuote = Types.PriceQuote

local PRICING = Config.Pricing
local MONEY = Config.Monetization

export type Currency = "Cash" | "Gems"

-- What a one-use purchase does. Neither function may yield.
export type ConsumableHandler = {
	canUse: (player: Player) -> boolean, -- checked before the prompt opens
	apply: (player: Player) -> boolean, -- on the receipt; false pays Gems instead
}

local PurchaseService = {}

-- Fires (player, id, Robux price) once a Robux purchase is granted. Must not yield.
PurchaseService.Bought = Signal.new() :: Signal.Signal<Player, string, number>

local consumables: { [string]: ConsumableHandler } = {}

-- Called from init() by the service that owns a Config.Monetization.Consumables id.
function PurchaseService.registerConsumable(id: string, handler: ConsumableHandler)
	assert(MONEY.Consumables[id], `[PurchaseService] unknown consumable "{id}"`)
	consumables[id] = handler
end

function PurchaseService.canUse(player: Player, id: string): boolean
	local handler = consumables[id]
	return handler ~= nil and DataService.isLoaded(player) and handler.canUse(player)
end

-- The price of a catalog item, or nil for an unknown id.
function PurchaseService.quote(id: string): PriceQuote?
	local item = Config.Catalog[id]
	if item == nil then
		return nil
	end
	local rarity = Config.Rarities[item.rarity]
	return Pricing.quote(item, if rarity then rarity.order else 1, PRICING)
end

local function isIntent(payload: unknown): boolean
	if typeof(payload) ~= "table" then
		return false
	end
	local intent = payload :: { [string]: unknown }
	return typeof(intent.id) == "string"
		and #(intent.id :: string) <= 64
		and (intent.currency == "Cash" or intent.currency == "Gems" or intent.currency == "Robux")
end

-- The name of the item `id` needs owned first, or nil if it needs none or the
-- player has it.
function PurchaseService.missingRequirement(player: Player, id: string): string?
	local item = Config.Catalog[id]
	local needs = if item then item.requires else nil
	if needs == nil or DataService.owns(player, needs) then
		return nil
	end
	local required = Config.Catalog[needs]
	return if required then required.name else needs
end

-- Whether `id` is a speed tier the player has already reached, so buying it
-- would change nothing.
local function isReachedTier(player: Player, id: string): boolean
	local data = DataService.getData(player)
	return data ~= nil and SpeedTiers.reached(id, Config.Speed.Ladder.ItemPrefix, data.speedTier)
end

-- Buys `id` for `currency`. Returns true if the player now owns it because
-- of this call. Says why not through a Toast.
function PurchaseService.tryBuy(player: Player, id: string, currency: Currency): boolean
	local function refuse(text: string): boolean
		Net.fire(player, "Toast", { text = text })
		return false
	end

	local quote = PurchaseService.quote(id)
	if quote == nil or not DataService.isLoaded(player) then
		return false
	end
	if DataService.owns(player, id) then
		return refuse("You already own that.")
	end
	if isReachedTier(player, id) then
		return refuse("You already reached that speed tier.")
	end
	local needs = PurchaseService.missingRequirement(player, id)
	if needs then
		return refuse(`Buy {needs} first.`)
	end
	local price = if currency == "Cash" then quote.cash else quote.gems
	if price == nil then
		return refuse(`That can't be bought with {currency}.`)
	end
	local paid = if currency == "Cash"
		then DataService.trySpend(player, price, "Shop")
		else DataService.trySpendGems(player, price, "Shop")
	if not paid then
		return refuse(`Not enough {currency}.`)
	end
	if not DataService.grantItem(player, id) then
		if currency == "Cash" then
			DataService.addCash(player, price)
		else
			DataService.addGems(player, price)
		end
		return false
	end
	local item = Config.Catalog[id]
	Net.fire(player, "Toast", { text = `Bought {item.name}!` })
	return true
end

local function findPack(id: string): Types.GemPack?
	for _, pack in MONEY.GemPacks do
		if pack.id == id then
			return pack
		end
	end
	return nil
end

local function findPackByProduct(productId: number): Types.GemPack?
	if productId <= 0 then
		return nil
	end
	for _, pack in MONEY.GemPacks do
		if pack.productId == productId then
			return pack
		end
	end
	return nil
end

local function isPackIntent(payload: unknown): boolean
	if typeof(payload) ~= "table" then
		return false
	end
	local packId = (payload :: { [string]: unknown }).packId
	return typeof(packId) == "string" and #(packId :: string) <= 64
end

-- Opens the Roblox purchase prompt for a Gem pack. Pays nothing itself.
function PurchaseService.promptGemPack(player: Player, packId: string)
	local pack = findPack(packId)
	if pack == nil or not DataService.isLoaded(player) then
		return
	end
	if pack.productId <= 0 then
		Net.fire(player, "Toast", { text = "That pack isn't available yet." })
		return
	end
	MarketplaceService:PromptProductPurchase(player, pack.productId)
end

-- Opens the Robux prompt for a one-use purchase (same saved choice as items).
local function promptConsumable(player: Player, id: string)
	local handler = consumables[id]
	if handler == nil or not DataService.isLoaded(player) then
		return
	end
	if not handler.canUse(player) then
		Net.fire(player, "Toast", { text = "You can't use that right now." })
		return
	end
	local productId = Receipts.productFor(MONEY.ItemTiers, MONEY.Consumables[id].robux)
	if productId == nil then
		Net.fire(player, "Toast", { text = "That can't be bought with Robux yet." })
		return
	end
	DataService.setRobuxIntent(player, id, productId)
	DataService.saveNow(player)
	MarketplaceService:PromptProductPurchase(player, productId)
end

-- Opens the Robux prompt for catalog item `id`. The choice is saved first, so
-- the receipt can grant it even after a crash or on another server.
function PurchaseService.promptItem(player: Player, id: string)
	local function refuse(text: string)
		Net.fire(player, "Toast", { text = text })
	end
	local quote = PurchaseService.quote(id)
	if quote == nil or not DataService.isLoaded(player) then
		return
	end
	if DataService.owns(player, id) then
		return refuse("You already own that.")
	end
	if isReachedTier(player, id) then
		return refuse("You already reached that speed tier.")
	end
	local needs = PurchaseService.missingRequirement(player, id)
	if needs then
		return refuse(`Buy {needs} first.`)
	end
	local productId = if quote.robux then Receipts.productFor(MONEY.ItemTiers, quote.robux) else nil
	if productId == nil then
		return refuse("That can't be bought with Robux yet.")
	end
	DataService.setRobuxIntent(player, id, productId)
	DataService.saveNow(player)
	MarketplaceService:PromptProductPurchase(player, productId)
end

-- A closed prompt without a purchase forgets the saved choice.
local function onPromptFinished(userId: number, productId: number, purchased: boolean)
	if purchased then
		return
	end
	local player = Players:GetPlayerByUserId(userId)
	local intent = if player then DataService.getRobuxIntent(player) else nil
	if player and intent and intent.productId == productId then
		DataService.setRobuxIntent(player, "", 0)
	end
end

local function fallbackGems(info: { [string]: any }): number
	return Receipts.fallbackGems(
		info.CurrencySpent or 0,
		PRICING.GemsPerRobux,
		MONEY.FallbackGemsFactor
	)
end

-- A receipt for an item tier: grant the item the player chose, if the saved
-- choice matches. Returns nil if it doesn't (the caller pays Gems instead).
local function receiptForItem(
	player: Player,
	info: { [string]: any }
): Enum.ProductPurchaseDecision?
	local intent = DataService.getRobuxIntent(player)
	if intent == nil then
		return nil
	end
	local handler = consumables[intent.id]
	local item: { name: string, robux: number? }? = if handler
		then MONEY.Consumables[intent.id]
		else Config.Catalog[intent.id]
	if
		item == nil
		or item.robux == nil
		or Receipts.productFor(MONEY.ItemTiers, item.robux) ~= info.ProductId
		or not Receipts.intentValid(
			intent.id,
			intent.productId,
			intent.at,
			os.time(),
			info.ProductId,
			MONEY.IntentSeconds
		)
	then
		return nil
	end
	local refund = fallbackGems(info)
	local purchaseId = tostring(info.PurchaseId)
	local result = if handler
		then DataService.applyConsumableReceipt(player, purchaseId, refund, function()
			return handler.apply(player)
		end)
		else DataService.applyItemReceipt(player, purchaseId, intent.id, refund)
	if result == "unloaded" then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	if result ~= "duplicate" then
		DataService.saveNow(player)
		local text = if result == "granted"
			then `Bought {item.name}!`
			elseif handler then `{item.name} had nothing to use it on: +{refund} Gems instead.`
			else `You already had {item.name}: +{refund} Gems instead.`
		Net.fire(player, "Toast", { text = text })
		if result == "granted" then
			PurchaseService.Bought:Fire(player, intent.id, item.robux or 0)
		end
	end
	return Enum.ProductPurchaseDecision.PurchaseGranted
end

-- Roblox calls this for every developer product purchase, possibly again for
-- the same receipt (a retry, or a join on another server). It must return
-- PurchaseGranted only once the purchase is safely recorded.
function PurchaseService.processReceipt(info: { [string]: any }): Enum.ProductPurchaseDecision
	local player = Players:GetPlayerByUserId(info.PlayerId)
	if player == nil or not DataService.isLoaded(player) then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	local pack = findPackByProduct(info.ProductId)
	if pack == nil then
		local decision = receiptForItem(player, info)
		if decision then
			return decision
		end
	end
	local gems = if pack then pack.gems else fallbackGems(info)
	if gems <= 0 then
		warn(
			`[PurchaseService] receipt {info.PurchaseId} for product {info.ProductId} has no Gems value`
		)
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	if not pack then
		warn(
			`[PurchaseService] product {info.ProductId} had no matching saved choice; paid {gems} Gems as a fallback`
		)
	end

	local result = DataService.applyReceipt(player, tostring(info.PurchaseId), gems)
	if result == "unloaded" then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	if result == "granted" then
		DataService.saveNow(player)
		Net.fire(player, "Toast", { text = `+{gems} Gems. Thank you!` })
		PurchaseService.Bought:Fire(
			player,
			if pack then pack.id else "Fallback",
			info.CurrencySpent or 0
		)
	end
	return Enum.ProductPurchaseDecision.PurchaseGranted
end

-- Studio only (DebugService): what a paid receipt would do.
function PurchaseService.debugApply(player: Player, id: string): boolean
	local handler = consumables[id]
	return handler ~= nil and DataService.isLoaded(player) and handler.apply(player)
end

function PurchaseService.init()
	MarketplaceService.ProcessReceipt = PurchaseService.processReceipt
	MarketplaceService.PromptProductPurchaseFinished:Connect(onPromptFinished)
	Net.on("BuyGemPack", {
		rate = MONEY.BuyRate,
		burst = MONEY.BuyBurst,
		validate = isPackIntent,
	}, function(player: Player, payload: any)
		PurchaseService.promptGemPack(player, payload.packId)
	end)
	Net.on("BuyShopItem", {
		rate = PRICING.BuyRate,
		burst = PRICING.BuyBurst,
		validate = isIntent,
	}, function(player: Player, payload: any)
		if MONEY.Consumables[payload.id] then
			if payload.currency == "Robux" then
				promptConsumable(player, payload.id)
			end
		elseif payload.currency == "Robux" then
			PurchaseService.promptItem(player, payload.id)
		else
			PurchaseService.tryBuy(player, payload.id, payload.currency)
		end
	end)
end

return PurchaseService
