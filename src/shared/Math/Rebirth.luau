--!strict
-- Rebirth rules (step 2.13a). Pure: the rows (Config.Rebirths) are passed in.

local Types = require(script.Parent.Parent.Types)

type Rows = { [number]: Types.RebirthDef }

local Rebirth = {}

-- Whether a player with this much can pay for `row` that way.
function Rebirth.canPay(
	row: Types.RebirthDef,
	pay: Types.RebirthPay,
	cash: number,
	trophies: number
): boolean
	if pay == "Trophies" then
		return trophies >= row.trophies
	end
	return cash >= row.cash
end

-- Extra slots from every rebirth done so far.
function Rebirth.slotBonus(rebirths: number, rows: Rows): number
	local bonus = 0
	for index = 1, math.min(rebirths, #rows) do
		bonus += rows[index].slots
	end
	return bonus
end

-- The newest title earned, or nil.
function Rebirth.title(rebirths: number, rows: Rows): string?
	for index = math.min(rebirths, #rows), 1, -1 do
		if rows[index].title then
			return rows[index].title
		end
	end
	return nil
end

-- The newest base skin earned, or nil.
function Rebirth.baseSkin(rebirths: number, rows: Rows): string?
	for index = math.min(rebirths, #rows), 1, -1 do
		if rows[index].baseSkin then
			return rows[index].baseSkin
		end
	end
	return nil
end

-- The speed tier left after a rebirth: a share of it, rounded down, but never
-- below the best tier paid for with Robux.
function Rebirth.keptTier(tier: number, keep: number, paidTier: number): number
	return math.min(tier, math.max(math.floor(tier * keep), paidTier))
end

return Rebirth
