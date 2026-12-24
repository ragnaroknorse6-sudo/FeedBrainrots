--!strict
-- Luck built by popping bubbles (Config.Luck): each player's streak, their
-- every-tenth lucky pop and the server's Fever meter. BubbleService asks for the
-- luck of a roll and reports every pop. Nothing is saved: a streak lasts seconds
-- and the lucky pop is counted from the saved total of pops.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Luck = require(ReplicatedStorage.Shared.Math.Luck)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)

local LUCK = Config.Luck
local STREAK = LUCK.Streak
local FEVER = LUCK.Fever

type Streak = { count: number, endsAt: number }

local LuckService = {}

local streaks: { [Player]: Streak } = {}
local meter = 0
local feverUntil = 0

local function meterGoal(): number
	return Luck.meterGoal(#Players:GetPlayers(), FEVER.PopsPerPlayer, FEVER.MinPops, FEVER.MaxPops)
end

local function showMeter()
	ReplicatedStorage:SetAttribute(FEVER.CountAttribute, meter)
	ReplicatedStorage:SetAttribute(FEVER.GoalAttribute, meterGoal())
end

local function streakOf(player: Player): number
	local streak = streaks[player]
	return if streak and Workspace:GetServerTimeNow() < streak.endsAt then streak.count else 0
end

-- Everyone's luck right now.
function LuckService.serverMult(): number
	return if Workspace:GetServerTimeNow() < feverUntil then FEVER.Mult else 1
end

-- The luck of `player`'s next pop.
function LuckService.playerMult(player: Player): number
	return LuckService.serverMult() * Luck.streakMult(streakOf(player), STREAK.Tiers)
end

-- Is `player`'s next pop their guaranteed one?
function LuckService.isLucky(player: Player): boolean
	local data = DataService.getData(player)
	return data ~= nil and Luck.untilLucky(data.stats.pops, LUCK.LuckyEvery) == 1
end

local function fillMeter()
	local now = Workspace:GetServerTimeNow()
	if now < feverUntil then
		return -- a Fever can't pay for the next one
	end
	meter += 1
	if meter >= meterGoal() then
		meter = 0
		feverUntil = now + FEVER.Seconds
		ReplicatedStorage:SetAttribute(FEVER.UntilAttribute, feverUntil)
		Net.fireAll("Toast", { text = string.format(FEVER.StartText, FEVER.Seconds) })
	end
	showMeter()
end

-- After the pop was counted (DataService.recordPop). `lucky`: it was the
-- guaranteed one.
function LuckService.popped(player: Player, position: Vector3, lucky: boolean)
	local data = DataService.getData(player)
	if data == nil then
		return
	end
	local count = streakOf(player) + 1
	local endsAt = Workspace:GetServerTimeNow() + STREAK.WindowSeconds
	streaks[player] = { count = count, endsAt = endsAt }
	fillMeter()
	local payload: Types.LuckStatePayload = {
		streak = count,
		mult = Luck.streakMult(count, STREAK.Tiers),
		endsAt = endsAt,
		untilLucky = Luck.untilLucky(data.stats.pops, LUCK.LuckyEvery),
		lucky = lucky,
		position = position,
	}
	Net.fire(player, "LuckState", payload)
end

function LuckService.init()
	showMeter()
	Players.PlayerAdded:Connect(showMeter)
	Players.PlayerRemoving:Connect(function(player: Player)
		streaks[player] = nil
		task.defer(showMeter)
	end)
end

return LuckService
