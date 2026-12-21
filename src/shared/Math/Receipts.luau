--!strict
-- Receipt bookkeeping (step E2). Pure, so replays can be unit-tested.

local Receipts = {}

-- Remembers `id` in `list`, keeping the newest `cap`. Returns false, changing
-- nothing, if `id` is already there (a replayed receipt).
function Receipts.record(list: { string }, id: string, cap: number): boolean
	if table.find(list, id) then
		return false
	end
	table.insert(list, id)
	while #list > cap do
		table.remove(list, 1)
	end
	return true
end

-- The developer product that sells items at `robux`, or nil if there is no
-- tier at that price or its product isn't created yet.
function Receipts.productFor(
	tiers: { { robux: number, productId: number } },
	robux: number
): number?
	for _, tier in tiers do
		if tier.robux == robux and tier.productId > 0 then
			return tier.productId
		end
	end
	return nil
end

-- Is a saved choice still fresh enough to use?
function Receipts.intentValid(
	intentId: string,
	intentProduct: number,
	at: number,
	now: number,
	product: number,
	maxAge: number
): boolean
	return intentId ~= "" and intentProduct == product and now - at <= maxAge and now >= at
end

-- Gems for a receipt that matches no pack: `robuxSpent` at the plain rate.
function Receipts.fallbackGems(robuxSpent: number, gemsPerRobux: number, factor: number): number
	if robuxSpent <= 0 or robuxSpent >= math.huge then
		return 0
	end
	return math.floor(robuxSpent * gemsPerRobux * factor)
end

return Receipts
