--!strict
-- Luck built by popping bubbles (Config.Luck): each player's streak, their
-- every-tenth lucky pop and the server's meter, which starts the Bubble Party. BubbleService asks for the
-- luck of a roll and reports every pop. Nothing is saved: a streak lasts seconds
-- and the lucky pop is counted from the saved total of pops.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Luck = require(ReplicatedStorage.Shared.Math.Luck)
local Mastery = require(ReplicatedStorage.Shared.Math.Mastery)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)
local EventService = require(ServerScriptService.Server.Services.EventService)
local GemService = require(ServerScriptService.Server.Services.GemService)
local RewardService = require(ServerScriptService.Server.Services.RewardService)

local LUCK = Config.Luck
local STREAK = LUCK.Streak
local FEVER = LUCK.Fever

type Streak = { count: number, endsAt: number }

local LuckService = {}

local streaks: { [Player]: Streak } = {}
local meter = 0
local feverUntil = 0
local filled: { [Player]: number } = {} -- pops in the meter now, by player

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
	local data = DataService.getData(player)
	local skill = if data then Mastery.bonus(data.mastery, "Luck") else 0
	return LuckService.serverMult() * Luck.streakMult(streakOf(player), STREAK.Tiers) * (1 + skill)
end

-- Is `player`'s next pop their guaranteed one?
function LuckService.isLucky(player: Player): boolean
	local data = DataService.getData(player)
	return data ~= nil and Luck.untilLucky(data.stats.pops, LUCK.LuckyEvery) == 1
end

-- Names and pays those who filled most of the meter, then clears the count.
local function rewardTop()
	local top = Luck.top(filled, #FEVER.TopGems, FEVER.TopMinPops)
	local names: { string } = {}
	for place, player in top do
		table.insert(names, string.format(FEVER.TopEntryText, player.DisplayName, filled[player]))
		GemService.grant(player, FEVER.TopGems[place], FEVER.TopReason)
	end
	if #names > 0 then
		Net.fireAll("Toast", { text = string.format(FEVER.TopText, table.concat(names, ", ")) })
	end
end

local function rewardHelpers()
	for player, pops in filled do
		if pops >= FEVER.HelperMinPops then
			local text = RewardService.grant(player, FEVER.HelperReward)
			Net.fire(player, "Toast", { text = string.format(FEVER.HelperText, text) })
		end
	end
end

-- Starts the party once the meter is full and no other event is running.
local function tryParty()
	if meter < meterGoal() or EventService.current() ~= nil then
		return
	end
	meter = 0
	EventService.force(FEVER.EventId)
	feverUntil = Workspace:GetServerTimeNow() + FEVER.Seconds
	ReplicatedStorage:SetAttribute(FEVER.UntilAttribute, feverUntil)
	Net.fireAll("Toast", { text = string.format(FEVER.StartText, FEVER.Seconds) })
	rewardTop()
	rewardHelpers()
	table.clear(filled)
	showMeter()
end

local function fillMeter(player: Player)
	if Workspace:GetServerTimeNow() < feverUntil or meter >= meterGoal() then
		return -- a party can't pay for the next one
	end
	meter += 1
	filled[player] = (filled[player] or 0) + 1
	showMeter()
	tryParty()
end

-- After the pop was counted (DataService.recordPop). `lucky`: it was the
-- guaranteed one.
function LuckService.popped(player: Player, position: Vector3, lucky: boolean)
	local data = DataService.getData(player)
	if data == nil then
		return
	end
	local count = streakOf(player) + 1
	local window = STREAK.WindowSeconds * (1 + Mastery.bonus(data.mastery, "Streak"))
	local endsAt = Workspace:GetServerTimeNow() + window
	streaks[player] = { count = count, endsAt = endsAt }
	fillMeter(player)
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
	EventService.Ended:Connect(function()
		-- Later: force() ends the old event just before it starts the new one.
		task.defer(tryParty)
	end)
	Players.PlayerRemoving:Connect(function(player: Player)
		streaks[player] = nil
		filled[player] = nil
		task.defer(function()
			showMeter()
			tryParty() -- fewer players, a lower goal
		end)
	end)
end

return LuckService
