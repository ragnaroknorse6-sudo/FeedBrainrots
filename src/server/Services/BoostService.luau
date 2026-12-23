--!strict
-- What the one-use Robux purchases do (step 5.2): Starter Pack, Base Lock,
-- Lucky Tacos, Golden Burger, cash bundles and Server Luck. PurchaseService
-- sells them; a handler that can't give its item returns false and the player
-- gets Gems instead. None of these are random.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)
local FeedService = require(ServerScriptService.Server.Services.FeedService)
local IncomeService = require(ServerScriptService.Server.Services.IncomeService)
local LockService = require(ServerScriptService.Server.Services.LockService)
local PlotService = require(ServerScriptService.Server.Services.PlotService)
local PurchaseService = require(ServerScriptService.Server.Services.PurchaseService)

local BOOSTS = Config.Boosts
local STARTER = Config.Offers.Starter

local BoostService = {}

-- Items that change odds count as paid random items: refused where the
-- player's policy restricts those (SpinService reads it on join).
local function randomAllowed(player: Player): boolean
	return player:GetAttribute(Config.Spin.PaidAttribute) == true
end

local function food(id: string, foodId: Types.FoodId, count: number)
	PurchaseService.registerConsumable(id, {
		canUse = function(player)
			return randomAllowed(player)
				and FeedService.getHeld(player, foodId) + count <= Config.Feed.MaxHeld
		end,
		apply = function(player)
			return FeedService.giveFood(player, foodId, count, true) > 0
		end,
	})
end

local function cash(id: string, bundle: { minutes: number, minCash: number })
	PurchaseService.registerConsumable(id, {
		canUse = function(player)
			return DataService.isLoaded(player)
		end,
		apply = function(player)
			local data = DataService.getData(player)
			if data == nil then
				return false
			end
			local amount =
				math.max(IncomeService.baseRate(data) * bundle.minutes * 60, bundle.minCash)
			return DataService.addCash(player, amount, "CashBundle")
		end,
	})
end

local function canUseStarter(player: Player): boolean
	local data = DataService.getData(player)
	return data ~= nil
		and not data.perks.starterBought
		and data.flags.starterPackShownAt > 0
		and os.time() < data.flags.starterPackShownAt + STARTER.WindowSeconds
		and PlotService.hasRoom(player)
end

function BoostService.init()
	assert(
		Config.Creatures[BOOSTS.Starter.CreatureId],
		"[BoostService] Config.Boosts.Starter.CreatureId is not a creature"
	)
	food("LuckyFood", "LuckyTaco", BOOSTS.LuckyTacos)
	food("GoldenBurger", "GoldenBurger", 1)
	for id, bundle in BOOSTS.CashBundles do
		cash(id, bundle)
	end
	PurchaseService.registerConsumable("BaseLock", {
		canUse = function(player)
			return PlotService.getPlot(player) ~= nil
		end,
		apply = function(player)
			return LockService.lockNow(player, BOOSTS.BaseLockSeconds)
		end,
	})
	PurchaseService.registerConsumable("StarterPack", {
		canUse = canUseStarter,
		apply = function(player)
			-- Paid for in time, so only a second copy or a full base is refused.
			local data = DataService.getData(player)
			if data == nil or data.perks.starterBought or not PlotService.hasRoom(player) then
				return false
			end
			if PlotService.receiveCreature(player, BOOSTS.Starter.CreatureId) == nil then
				return false
			end
			DataService.setPerk(player, "starterBought", true)
			DataService.addBoost(player, Config.Income.BoostKey, BOOSTS.Starter.BoostSeconds)
			FeedService.giveFood(player, "Taco", BOOSTS.Starter.Tacos, true)
			player:SetAttribute(STARTER.UntilAttribute, nil)
			return true
		end,
	})
	PurchaseService.registerConsumable("ServerLuck", {
		canUse = randomAllowed,
		apply = function(player)
			local now = Workspace:GetServerTimeNow()
			local before = ReplicatedStorage:GetAttribute(BOOSTS.LuckAttribute)
			local from = if typeof(before) == "number" then math.max(before, now) else now
			ReplicatedStorage:SetAttribute(BOOSTS.LuckAttribute, from + BOOSTS.LuckSeconds)
			Net.fireAll("Toast", { text = string.format(BOOSTS.LuckText, player.DisplayName) })
			return true
		end,
	})
end

return BoostService
