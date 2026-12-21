--!strict
-- The shop price formula (step E1). Pure: the rates and rarity orders are
-- passed in, so it is unit-tested without Config.
--
-- An item's Robux price is the anchor. Cash and Gems derive from it, scaled
-- up for higher rarities, so a player can always skip the grind with Robux.

local Types = require(script.Parent.Parent.Types)

type CatalogItem = Types.CatalogItem
type PriceQuote = Types.PriceQuote

export type Rates = {
	CashPerRobux: number,
	TierMultiplier: number,
	GemsPerRobux: number,
	GemsFactor: number,
	SigFigs: number,
}

local Pricing = {}

-- Rounds to `sig` significant figures: 123456 at 3 is 123000.
function Pricing.roundSig(value: number, sig: number): number
	if value <= 0 or value >= math.huge then
		return 0
	end
	local scale = 10 ^ (sig - 1 - math.floor(math.log10(value)))
	return math.floor(value * scale + 0.5) / scale
end

-- The Cash price of `robux` Robux at a rarity `order` (1 = Common).
function Pricing.cashFor(robux: number, order: number, rates: Rates): number
	local raw = robux * rates.CashPerRobux * rates.TierMultiplier ^ (order - 1)
	return math.max(1, Pricing.roundSig(raw, rates.SigFigs))
end

-- The Gems price of `robux` Robux.
function Pricing.gemsFor(robux: number, rates: Rates): number
	local raw = robux * rates.GemsPerRobux * rates.GemsFactor
	return math.max(1, math.ceil(Pricing.roundSig(raw, rates.SigFigs)))
end

-- True if everyone owns `item`: access "Free", or no price of any kind.
function Pricing.isFree(item: CatalogItem): boolean
	return item.access == "Free" or (item.price == 0 and item.robux == nil and item.access == nil)
end

-- What `item` costs in each currency. `order` is its rarity's Config order.
--   Free (access "Free", or price 0 with no Robux price): costs nothing.
--   RobuxOnly: Robux only.
--   Standard with a Robux price: Robux, Gems, and Cash (an explicit Cash
--   `price` on the item wins over the formula).
--   Standard with no Robux price: only its explicit price in its currency.
function Pricing.quote(item: CatalogItem, order: number, rates: Rates): PriceQuote
	if Pricing.isFree(item) then
		return { free = true }
	end
	local access = item.access or "Standard"
	local robux = item.robux
	if access == "RobuxOnly" then
		return { free = false, robux = robux }
	end
	local quote: PriceQuote = { free = false, robux = robux }
	if item.price > 0 then
		if item.currency == "Cash" then
			quote.cash = item.price
		elseif item.currency == "Gems" then
			quote.gems = item.price
		end
	end
	if robux ~= nil then
		quote.cash = quote.cash or Pricing.cashFor(robux, order, rates)
		quote.gems = quote.gems or Pricing.gemsFor(robux, rates)
	end
	return quote
end

return Pricing
