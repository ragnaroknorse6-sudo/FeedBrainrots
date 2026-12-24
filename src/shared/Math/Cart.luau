--!strict
-- Cart loads: the attribute text that tells clients what a cart shows, and
-- where things go in and around it. Pure.

export type Load = {
	tier: number,
	auras: { string }, -- one per capsule, "" = no aura
}

local Cart = {}

-- "tier:aura,aura,...". Nothing else about the capsules is sent.
function Cart.encode(tier: number, auras: { string }): string
	return `{tier}:{table.concat(auras, ",")}`
end

function Cart.decode(text: string): Load?
	local tier, list = string.match(text, "^(%d+):(.*)$")
	if tier == nil or list == nil then
		return nil
	end
	return { tier = tonumber(tier) :: number, auras = string.split(list, ",") }
end

-- Capsule `index` from the middle of the bed: across, then back, then up.
function Cart.slot(
	index: number,
	columns: number,
	rows: number,
	spacing: number,
	layerHeight: number
): Vector3
	local place = index - 1
	local column = place % columns
	local row = (place // columns) % rows
	local layer = place // (columns * rows)
	return Vector3.new(
		(column - (columns - 1) / 2) * spacing,
		layer * layerHeight,
		(row - (rows - 1) / 2) * spacing
	)
end

-- Where capsule `index` of a dropped load lands, from the drop spot: the first
-- on it, the others in rings around it.
function Cart.spill(index: number, perRing: number, first: number, step: number): Vector3
	if index <= 1 then
		return Vector3.zero
	end
	local place = index - 2
	local reach = first + step * (place // perRing)
	local angle = 2 * math.pi * (place % perRing) / perRing
	return Vector3.new(math.cos(angle) * reach, 0, math.sin(angle) * reach)
end

-- Capsules that fall out of a load of `count` when its pusher is knocked.
function Cart.knocked(count: number, share: number): number
	return math.min(count, math.max(1, math.ceil(count * share)))
end

return Cart
