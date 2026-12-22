--!strict
-- Analytics (steps 8.4a-b, 5.4b): the tutorial funnel, cash and Gems by source,
-- and custom events. Currency moves are added up per player and source and sent
-- once a minute, to stay far under Roblox's event limit. A failed event is
-- dropped: analytics must never break the game.

local AnalyticsService = game:GetService("AnalyticsService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)
local EventService = require(ServerScriptService.Server.Services.EventService)
local QuestEvents = require(ServerScriptService.Server.Services.QuestEvents)
local RebirthService = require(ServerScriptService.Server.Services.RebirthService)

local FLUSH_SECONDS = Config.Gameplay.AnalyticsFlushSeconds
-- Quest events worth a custom event of their own.
local TRACKED: { [string]: string } = { Steal = "Steal", Defend = "Defend", Spin = "Spin" }

type Flow = { currency: string, source: string, amount: number }

local TelemetryService = {}

local flows: { [Player]: { [string]: Flow } } = {}

function TelemetryService.custom(player: Player, name: string, value: number?)
	pcall(function()
		AnalyticsService:LogCustomEvent(player, name, value or 1)
	end)
end

-- One step of the tutorial funnel (8.4a).
function TelemetryService.onboarding(player: Player, step: number, name: string)
	pcall(function()
		AnalyticsService:LogOnboardingFunnelStepEvent(player, step, name)
	end)
end

local function onMoved(player: Player, currency: string, amount: number, source: string)
	local mine = flows[player]
	if mine == nil then
		mine = {}
		flows[player] = mine
	end
	local key = `{currency}_{source}_{if amount < 0 then "out" else "in"}`
	local flow = mine[key]
	if flow then
		flow.amount += amount
	else
		mine[key] = { currency = currency, source = source, amount = amount }
	end
end

local function flush(player: Player)
	local mine = flows[player]
	flows[player] = nil
	if mine == nil then
		return
	end
	for _, flow in mine do
		local balance = player:GetAttribute(flow.currency)
		pcall(function()
			AnalyticsService:LogEconomyEvent(
				player,
				if flow.amount < 0
					then Enum.AnalyticsEconomyFlowType.Sink
					else Enum.AnalyticsEconomyFlowType.Source,
				flow.currency,
				math.abs(flow.amount),
				if typeof(balance) == "number" then balance else 0,
				flow.source
			)
		end)
	end
end

function TelemetryService.init()
	DataService.CurrencyMoved:Connect(onMoved)
	QuestEvents.Happened:Connect(function(player: Player, kind: Types.QuestType)
		local name = TRACKED[kind]
		if name then
			TelemetryService.custom(player, name)
		end
	end)
	RebirthService.Rebirthed:Connect(function(player: Player, count: number)
		TelemetryService.custom(player, "Rebirth", count)
	end)
	-- Took part = still here when it ended.
	EventService.Ended:Connect(function(id: string)
		for _, player in Players:GetPlayers() do
			TelemetryService.custom(player, `Event_{id}`)
		end
	end)
	Players.PlayerRemoving:Connect(flush)
end

function TelemetryService.start()
	while true do
		task.wait(FLUSH_SECONDS)
		for _, player in Players:GetPlayers() do
			flush(player)
		end
	end
end

return TelemetryService
