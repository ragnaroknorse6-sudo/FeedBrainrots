--!strict
-- The hype bar and God Mode (Config.Hype). What fills the bar comes from the
-- quest event bus, already checked by the service that reported it; no client
-- message is involved. IncomeService asks here what God Mode pays.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local Hype = require(ReplicatedStorage.Shared.Math.Hype)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)
local QuestEvents = require(ServerScriptService.Server.Services.QuestEvents)

local HYPE = Config.Hype
local GOD = HYPE.God

type Record = {
	hype: number,
	gainedAt: number,
	last: { [string]: number }, -- when each event last counted
	godUntil: number, -- os.clock
	budget: number, -- collect bonus left in this God Mode
}

local HypeService = {}

local records: { [Player]: Record } = {}

local function show(player: Player, record: Record)
	player:SetAttribute(HYPE.HypeAttribute, math.floor(record.hype))
end

local function begin(player: Player, record: Record)
	local income = player:GetAttribute(Config.Leaderboard.CashAttribute)
	record.budget = Hype.budget(if typeof(income) == "number" then income else 0)
	record.godUntil = os.clock() + GOD.Seconds
	record.hype = 0
	player:SetAttribute(HYPE.UntilAttribute, Workspace:GetServerTimeNow() + GOD.Seconds)
end

local function gained(player: Player, points: number)
	local record = records[player]
	if record == nil or points <= 0 or HypeService.active(player) then
		return
	end
	record.hype = Hype.add(record.hype, points)
	record.gainedAt = os.clock()
	if record.hype >= HYPE.Max then
		begin(player, record)
	end
	show(player, record)
end

function HypeService.active(player: Player): boolean
	local record = records[player]
	return record ~= nil and os.clock() < record.godUntil
end

-- What creatures' income is multiplied by right now.
function HypeService.incomeMult(player: Player): number
	return if HypeService.active(player) then GOD.IncomeMult else 1
end

-- The player just collected `amount`: pays the God Mode bonus. Returns it.
-- `quiet`: no message (Auto-Collect).
function HypeService.collected(player: Player, amount: number, quiet: boolean?): number
	local record = records[player]
	if record == nil or not HypeService.active(player) then
		return 0
	end
	local bonus = Hype.bonus(amount, record.budget)
	if bonus <= 0 or not DataService.addCash(player, bonus, "GodMode") then
		return 0
	end
	record.budget -= bonus
	if not quiet then
		Net.fire(
			player,
			"Toast",
			{ text = string.format(HYPE.BonusText, Format.abbreviate(bonus)) }
		)
	end
	return bonus
end

-- Studio testing only (DebugService).
function HypeService.debugFill(player: Player)
	gained(player, HYPE.Max)
end

function HypeService.init()
	local function watch(player: Player)
		records[player] = { hype = 0, gainedAt = 0, last = {}, godUntil = -math.huge, budget = 0 }
	end
	Players.PlayerAdded:Connect(watch)
	for _, player in Players:GetPlayers() do
		watch(player)
	end
	Players.PlayerRemoving:Connect(function(player: Player)
		records[player] = nil
	end)
	QuestEvents.Happened:Connect(function(player: Player, kind: Types.QuestType)
		local record = records[player]
		if record == nil or HypeService.active(player) then
			return
		end
		local now = os.clock()
		local points = Hype.gain(kind, now - (record.last[kind] or -math.huge))
		if points > 0 then
			record.last[kind] = now
			gained(player, points)
		end
	end)
end

function HypeService.start()
	while true do
		task.wait(HYPE.TickSeconds)
		local now = os.clock()
		for player, record in records do
			if record.hype > 0 then
				record.hype = Hype.drain(record.hype, now - record.gainedAt, HYPE.TickSeconds)
				show(player, record)
			end
		end
	end
end

return HypeService
