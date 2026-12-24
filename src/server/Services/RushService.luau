--!strict
-- Delivery Rush (Config.Rush): pays for capsules brought home back to back.
-- Deliveries come from the quest event bus, already checked by CapsuleService.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local Net = require(ReplicatedStorage.Shared.Net)
local Rush = require(ReplicatedStorage.Shared.Math.Rush)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)
local QuestEvents = require(ServerScriptService.Server.Services.QuestEvents)

local RUSH = Config.Rush

type Record = { steps: number, at: number } -- at: the last trip

local RushService = {}

local records: { [Player]: Record } = {}

local function onDelivered(player: Player)
	local now = os.clock()
	local record = records[player]
	if record and Rush.sameTrip(now - record.at) then
		return
	end
	local steps = if record then Rush.step(record.steps, now - record.at) else 1
	records[player] = { steps = steps, at = now }
	player:SetAttribute(RUSH.StepsAttribute, steps)

	local income = player:GetAttribute(Config.Leaderboard.CashAttribute)
	local cash = Rush.pay(steps, if typeof(income) == "number" then income else 0)
	if cash <= 0 then
		return
	end
	DataService.addCash(player, cash, "Rush")
	local text = if steps >= RUSH.MaxSteps then RUSH.MaxText else RUSH.StepText
	Net.fire(player, "Toast", { text = string.format(text, steps, Format.abbreviate(cash)) })
end

function RushService.init()
	QuestEvents.Happened:Connect(function(player: Player, kind: Types.QuestType)
		if kind == "Deliver" then
			onDelivered(player)
		end
	end)
	Players.PlayerRemoving:Connect(function(player: Player)
		records[player] = nil
	end)
end

function RushService.start()
	while true do
		task.wait(RUSH.CheckSeconds)
		local now = os.clock()
		for player, record in records do
			if Rush.over(now - record.at) then
				records[player] = nil
				player:SetAttribute(RUSH.StepsAttribute, nil)
				if record.steps > 1 then
					Net.fire(player, "Toast", { text = string.format(RUSH.OverText, record.steps) })
				end
			end
		end
	end
end

return RushService
