--!strict
-- The daily login calendar (steps 6.1a, 6.1c). Moves the streak on when a
-- profile loads and when the UTC day changes during play, and grants the day's
-- reward (Config.LoginRewards). The client only says "claim"; the server knows
-- which day it is on. The rules are in Math/Login.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local Login = require(ReplicatedStorage.Shared.Math.Login)
local Net = require(ReplicatedStorage.Shared.Net)
local DataService = require(ServerScriptService.Server.Services.DataService)
local GemService = require(ServerScriptService.Server.Services.GemService)
local PurchaseService = require(ServerScriptService.Server.Services.PurchaseService)
local RewardService = require(ServerScriptService.Server.Services.RewardService)
local StateService = require(ServerScriptService.Server.Services.StateService)

local LOGIN = Config.LoginRewards

local LoginService = {}

local function toast(player: Player, text: string)
	Net.fire(player, "Toast", { text = text })
end

local function refresh(player: Player)
	if DataService.advanceLogin(player, Login.dayOf(os.time())) then
		StateService.markDirty(player, "login")
	end
end

function LoginService.claim(player: Player): boolean
	refresh(player) -- a claim just after midnight counts for the new day
	local data = DataService.getData(player)
	if data == nil or not Login.canClaim(data.login) then
		return false
	end
	local day = Login.rewardDay(data.login.streak, #LOGIN.Days)
	local reward = LOGIN.Days[day]
	-- Checked before the day is marked claimed.
	local reason = RewardService.blocked(player, reward)
	if reason then
		toast(player, reason)
		return false
	end
	if not DataService.claimLogin(player) then
		return false
	end
	local exclusive = if reward.monthly then LOGIN.MonthlyCreature[os.date("!*t").month] else nil
	toast(player, `Daily reward: {RewardService.grant(player, reward, exclusive)}!`)
	GemService.grant(player, Config.Gems.LoginBase + day, "your daily login")
	StateService.markDirty(player, "login")
	return true
end

-- Studio only (DebugService): as if the player last logged in `days` earlier.
function LoginService.debugSkip(player: Player, days: number)
	DataService.debugAgeLogin(player, days)
	refresh(player)
end

function LoginService.init()
	for month, id in LOGIN.MonthlyCreature do
		assert(Config.Creatures[id], `[LoginService] month {month}: unknown creature "{id}"`)
	end
	DataService.ProfileLoaded:Connect(refresh)
	PurchaseService.registerConsumable("StreakSaver", {
		canUse = function(player)
			local data = DataService.getData(player)
			return data ~= nil and data.login.lostStreak > 0
		end,
		apply = function(player)
			local ok = DataService.restoreStreak(player)
			if ok then
				StateService.markDirty(player, "login")
			end
			return ok
		end,
	})
	Net.on("ClaimLogin", {
		rate = LOGIN.Rate,
		burst = LOGIN.Burst,
		validate = function(payload: unknown): boolean
			return typeof(payload) == "table"
		end,
	}, function(player: Player)
		LoginService.claim(player)
	end)
end

function LoginService.start()
	while true do
		task.wait(LOGIN.CheckSeconds)
		for _, player in Players:GetPlayers() do
			refresh(player)
		end
	end
end

return LoginService
