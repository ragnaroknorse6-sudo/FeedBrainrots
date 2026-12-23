--!strict
-- Gives a Types.Reward (login calendar 6.1, spin wheel 6.3, gifts 6.4, quests 6.5). Callers ask
-- blocked() before they use up the claim or the spin, so a full base or food
-- bag never loses a reward.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Availability = require(ReplicatedStorage.Shared.Math.Availability)
local Config = require(ReplicatedStorage.Shared.Config)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)
local FeedService = require(ServerScriptService.Server.Services.FeedService)
local IncomeService = require(ServerScriptService.Server.Services.IncomeService)
local PlotService = require(ServerScriptService.Server.Services.PlotService)
local StateService = require(ServerScriptService.Server.Services.StateService)

local SECONDS_PER_MINUTE = 60

local RewardService = {}

local random = Random.new()

-- A random creature of the rarity that is out now. If none is (all limited), the
-- next rarity down: the claim is already used up, so it must give something.
local function pickCreature(rarity: string?): string
	local wanted = if rarity then Config.Rarities[rarity :: any] else nil
	local top = if wanted then wanted.order else 1
	local now = os.time()
	local ids: { string } = {}
	local best = 0
	for id, def in Config.Creatures do
		local order = Config.Rarities[def.rarity].order
		if order > top or order < best or not Availability.isOpen(def, now) then
			continue
		end
		if order > best then
			best = order
			table.clear(ids)
		end
		table.insert(ids, id)
	end
	return ids[random:NextInteger(1, #ids)]
end

-- What the player must do before the reward fits, or nil if it does.
function RewardService.blocked(player: Player, reward: Types.Reward): string?
	if reward.kind == "Creature" and not PlotService.hasRoom(player) then
		return "Your base and stash are full. Make room first!"
	end
	if reward.kind == "Food" and reward.foodId and reward.count then
		if FeedService.getHeld(player, reward.foodId) + reward.count > Config.Feed.MaxHeld then
			return `You hold too many: use some {Config.Foods[reward.foodId].displayName} first!`
		end
	end
	return nil
end

-- Gives the reward and returns what it was, in words. `creatureId` replaces the
-- random creature of a Creature reward.
function RewardService.grant(player: Player, reward: Types.Reward, creatureId: string?): string
	local data = DataService.getData(player)
	if data == nil then
		return reward.text
	end
	if reward.kind == "Income" then
		local seconds = (reward.minutes or 0) * SECONDS_PER_MINUTE
		local cash = math.max(IncomeService.baseRate(data) * seconds, reward.minCash or 0)
		DataService.addCash(player, cash, "Reward")
	elseif reward.kind == "Gems" then
		DataService.addGems(player, reward.count or 0, "Reward")
	elseif reward.kind == "Spins" then
		DataService.addSpins(player, reward.count or 0)
		StateService.markDirty(player, "spins")
	elseif reward.kind == "Food" and reward.foodId then
		FeedService.giveFood(player, reward.foodId, reward.count or 0)
	elseif reward.kind == "Boost" and reward.boost then
		DataService.addBoost(player, reward.boost, (reward.minutes or 0) * SECONDS_PER_MINUTE)
	elseif reward.kind == "Creature" then
		local id = creatureId or pickCreature(reward.rarity)
		PlotService.receiveCreature(player, id)
		return Config.Creatures[id].displayName
	end
	return reward.text
end

return RewardService
