--!strict
-- Orders (Config.Orders): the set of each period and which stashed creatures
-- fill one. Pure: the server and the client work out the same.

local Collection = require(script.Parent.Collection)
local Config = require(script.Parent.Parent.Config)
local OrdersConfig = require(script.Parent.Parent.Config.Orders)
local Teams = require(script.Parent.Teams)
local Types = require(script.Parent.Parent.Types)

local ORDERS = Config.Orders

local Orders = {}

-- The period at server time `now`, and when it ends.
function Orders.period(now: number): (number, number)
	local index = now // ORDERS.Seconds
	return index, (index + 1) * ORDERS.Seconds
end

-- The orders of a period, all different.
function Orders.set(period: number): { OrdersConfig.Order }
	local rng = Random.new(period)
	local pool = table.clone(ORDERS.Orders)
	local picked: { OrdersConfig.Order } = {}
	for _ = 1, math.min(ORDERS.Count, #pool) do
		table.insert(picked, table.remove(pool, rng:NextInteger(1, #pool)) :: OrdersConfig.Order)
	end
	return picked
end

function Orders.fits(order: OrdersConfig.Order, record: Types.CreatureRecord): boolean
	local def = Config.Creatures[record.id]
	return def ~= nil
		and record.mutation == nil
		and (order.rarity == nil or def.rarity == order.rarity)
		and (
			order.team == nil
			or (
				Teams.of(record.id) == order.team
				and Config.Rarities[def.rarity].order <= ORDERS.TeamMaxOrder
			)
		)
end

-- The stashed creatures an order would take: the cheapest that fit, then the
-- lowest level. Fewer than order.count = it can't be filled yet.
function Orders.takes(
	order: OrdersConfig.Order,
	stash: { Types.CreatureRecord }
): { Types.CreatureRecord }
	local fitting: { Types.CreatureRecord } = {}
	for _, record in stash do
		if Orders.fits(order, record) then
			table.insert(fitting, record)
		end
	end
	table.sort(fitting, function(a, b)
		local incomeA = Config.Creatures[a.id].baseIncome
		local incomeB = Config.Creatures[b.id].baseIncome
		if incomeA ~= incomeB then
			return incomeA < incomeB
		elseif a.level ~= b.level then
			return a.level < b.level
		end
		return a.uid < b.uid
	end)
	return table.move(fitting, 1, order.count, 1, {})
end

-- Takes them out of `stash`. False, changing nothing, if there are too few.
function Orders.take(order: OrdersConfig.Order, stash: { Types.CreatureRecord }): boolean
	local taken = Orders.takes(order, stash)
	if #taken < order.count then
		return false
	end
	for _, record in taken do
		local index = Collection.find(stash, record.uid)
		if index then
			table.remove(stash, index)
		end
	end
	return true
end

return Orders
