--!strict
-- Counts what players do for the leaderboards (step 6.6e). Pops are counted by
-- DataService.recordPop; the rest come from the quest event bus.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)
local QuestEvents = require(ServerScriptService.Server.Services.QuestEvents)

local StatService = {}

function StatService.init()
	QuestEvents.Happened:Connect(function(player: Player, kind: Types.QuestType, amount: number)
		if kind == "Steal" then
			DataService.recordSteal(player)
		elseif kind == "Defend" then
			DataService.addStat(player, "defends", amount)
		elseif kind == "BossHit" then
			DataService.addStat(player, "bossHits", amount)
		end
	end)
end

return StatService
