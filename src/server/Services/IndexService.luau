--!strict
-- The creature Index (steps 4.4a, 4.4c). DataService records every creature and
-- mutation a player comes to own; this sends the list on and pays a finished
-- rarity row, once, when the player claims it.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)
local GemService = require(ServerScriptService.Server.Services.GemService)
local RewardService = require(ServerScriptService.Server.Services.RewardService)
local StateService = require(ServerScriptService.Server.Services.StateService)

local INDEX = Config.Index

local IndexService = {}

function IndexService.claim(player: Player, rarity: Types.RarityId): boolean
	if not DataService.canClaimIndexRow(player, rarity) then
		return false
	end
	local reward = INDEX.RowRewards[rarity]
	-- Checked before the row is marked claimed.
	local reason = RewardService.blocked(player, reward)
	if reason then
		Net.fire(player, "Toast", { text = reason })
		return false
	end
	if not DataService.claimIndexRow(player, rarity) then
		return false
	end
	StateService.markDirty(player, "index")
	local def = Config.Rarities[rarity]
	local text = RewardService.grant(player, reward)
	Net.fire(player, "Toast", { text = `{def.displayName} row complete: {text}!` })
	GemService.grant(player, Config.Gems.IndexRowPerTier * def.order, "your Index")
	return true
end

function IndexService.init()
	DataService.Discovered:Connect(function(player: Player)
		StateService.markDirty(player, "index")
	end)
	-- Creatures owned from before the Index existed.
	DataService.ProfileLoaded:Connect(DataService.discoverOwned)
	Net.on("ClaimIndexReward", {
		rate = INDEX.Rate,
		burst = INDEX.Burst,
		validate = function(payload: unknown): boolean
			if typeof(payload) ~= "table" then
				return false
			end
			local rarity = (payload :: any).rarity
			return typeof(rarity) == "string" and INDEX.RowRewards[rarity :: any] ~= nil
		end,
	}, function(player: Player, payload: { rarity: Types.RarityId })
		IndexService.claim(player, payload.rarity)
	end)
end

return IndexService
