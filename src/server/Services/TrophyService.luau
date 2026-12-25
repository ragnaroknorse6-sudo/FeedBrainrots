--!strict
-- Trophies (Config.Trophies): pays them for things other services have already
-- checked. Spending them is RebirthService's.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)
local QuestEvents = require(ServerScriptService.Server.Services.QuestEvents)

local TROPHIES = Config.Trophies

local TrophyService = {}

-- `source` is a key of Config.Trophies.Pay, `count` how many of it.
function TrophyService.award(player: Player, source: string, count: number?)
	local pay = TROPHIES.Pay[source]
	if pay == nil then
		warn(`[TrophyService] no pay for "{source}"`)
		return
	end
	local amount = pay * (count or 1)
	if DataService.addTrophies(player, amount) and pay >= TROPHIES.ToastFrom then
		Net.fire(player, "Toast", { text = string.format(TROPHIES.ToastText, amount) })
	end
end

function TrophyService.init()
	QuestEvents.Happened:Connect(function(player: Player, kind: Types.QuestType, amount: number)
		if kind == "Deliver" or kind == "Hatch" then
			TrophyService.award(player, kind, amount)
		end
	end)
end

return TrophyService
