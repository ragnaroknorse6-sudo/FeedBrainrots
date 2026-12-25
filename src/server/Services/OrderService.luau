--!strict
-- Orders (Config.Orders). The client names an order and the period it saw; the
-- server picks the creatures from the saved stash, takes them and pays.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Orders = require(ReplicatedStorage.Shared.Math.Orders)
local DataService = require(ServerScriptService.Server.Services.DataService)
local FeedService = require(ServerScriptService.Server.Services.FeedService)
local GemService = require(ServerScriptService.Server.Services.GemService)
local StateService = require(ServerScriptService.Server.Services.StateService)
local TrophyService = require(ServerScriptService.Server.Services.TrophyService)

local ORDERS = Config.Orders

local OrderService = {}

local known: { [string]: boolean } = {}
for _, order in ORDERS.Orders do
	known[order.id] = true
end

local function fill(player: Player, id: string, seen: number)
	local period = Orders.period(Workspace:GetServerTimeNow())
	if seen ~= period then
		return -- the set changed while the window was open
	end
	for _, order in Orders.set(period) do
		if order.id ~= id then
			continue
		end
		if not DataService.fillOrder(player, order, period) then
			return
		end
		StateService.markDirty(player, "stash")
		StateService.markDirty(player, "orders")
		if order.foodId then
			FeedService.giveFood(player, order.foodId, order.foodCount or 1, true)
		end
		GemService.grant(player, order.gems, ORDERS.GemReason)
		TrophyService.award(player, "Order")
		local what = `{order.count} {order.rarity or order.team}`
		Net.fire(player, "Toast", { text = string.format(ORDERS.DoneText, what) })
		return
	end
end

function OrderService.init()
	Net.on("FillOrder", {
		rate = ORDERS.Rate,
		burst = ORDERS.Burst,
		validate = function(payload: unknown): boolean
			if typeof(payload) ~= "table" then
				return false
			end
			local p = payload :: { [any]: any }
			return typeof(p.id) == "string" and known[p.id] == true and typeof(p.period) == "number"
		end,
	}, function(player: Player, payload: { id: string, period: number })
		fill(player, payload.id, payload.period)
	end)
end

return OrderService
