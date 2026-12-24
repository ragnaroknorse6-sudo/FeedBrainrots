--!strict
-- The travelling merchant's timetable and offers (Config.Merchant). Pure: the
-- server and every client work out the same from the server clock.

local Config = require(script.Parent.Parent.Config)
local MerchantConfig = require(script.Parent.Parent.Config.Merchant)

local MERCHANT = Config.Merchant

local Merchant = {}

-- The visit at server time `now` and when it ends; nil while he is away.
function Merchant.visit(now: number): (number?, number)
	local index = now // MERCHANT.Interval
	local leavesAt = index * MERCHANT.Interval + MERCHANT.Stay
	return if now < leavesAt then index else nil, leavesAt
end

function Merchant.spot(visit: number): MerchantConfig.Spot
	return MERCHANT.Spots[visit % #MERCHANT.Spots + 1]
end

-- The offers of a visit, all different.
function Merchant.offers(visit: number): { MerchantConfig.Offer }
	local rng = Random.new(visit)
	local pool = table.clone(MERCHANT.Offers)
	local picked: { MerchantConfig.Offer } = {}
	for _ = 1, math.min(MERCHANT.OfferCount, #pool) do
		table.insert(picked, table.remove(pool, rng:NextInteger(1, #pool)) :: MerchantConfig.Offer)
	end
	return picked
end

return Merchant
