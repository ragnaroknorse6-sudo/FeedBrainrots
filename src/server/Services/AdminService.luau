--!strict
-- The admin panel's commands (steps 7.2d, 3.4e, 8.5e): kick, ban, give cash
-- and creatures, events and live codes. Every command is checked here; the panel is only a
-- convenience. Each one is printed to the server log with who used it.

local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local CodeService = require(ServerScriptService.Server.Services.CodeService)
local DataService = require(ServerScriptService.Server.Services.DataService)
local EventService = require(ServerScriptService.Server.Services.EventService)
local PlotService = require(ServerScriptService.Server.Services.PlotService)

local ADMIN = Config.Admin
local EVENTS = Config.Events
local SECONDS_PER_HOUR = 3600
local MAX_REASON = 100

type Ban = { untilTime: number, reason: string } -- untilTime 0 = forever

local AdminService = {}

local banStore: DataStore? = nil

function AdminService.isAdmin(player: Player): boolean
	if game.CreatorType == Enum.CreatorType.User and player.UserId == game.CreatorId then
		return true
	end
	return table.find(EVENTS.AdminUserIds, player.UserId) ~= nil
end

local function isNumber(value: unknown, min: number, max: number): boolean
	return typeof(value) == "number" and value >= min and value <= max
end

local function isUserId(value: unknown): boolean
	return typeof(value) == "number" and value % 1 == 0 and math.abs(value) < 2 ^ 53
end

local function isText(value: unknown, max: number): boolean
	return typeof(value) == "string" and #value <= max
end

local CHECKS: { [string]: (p: { [string]: unknown }) -> boolean } = {
	EndEvent = function()
		return true
	end,
	ForceEvent = function(p)
		return typeof(p.id) == "string" and EVENTS.Events[p.id :: string] ~= nil
	end,
	Kick = function(p)
		return isUserId(p.userId) and isText(p.reason, MAX_REASON)
	end,
	Ban = function(p)
		return isUserId(p.userId)
			and isText(p.reason, MAX_REASON)
			and isNumber(p.hours, 0, ADMIN.MaxBanHours)
	end,
	Unban = function(p)
		return isUserId(p.userId)
	end,
	GiveCash = function(p)
		return isUserId(p.userId) and isNumber(p.amount, 1, ADMIN.MaxGiveCash)
	end,
	GiveCreature = function(p)
		return isUserId(p.userId)
			and typeof(p.creatureId) == "string"
			and Config.Creatures[p.creatureId :: string] ~= nil
	end,
	AddCode = function(p)
		return isText(p.code, Config.Codes.MaxLength)
			and #(p.code :: string) > 0
			and table.find(ADMIN.CodeRewards, p.reward :: any) ~= nil
			and isNumber(p.amount, 1, ADMIN.MaxCodeAmount)
			and isNumber(p.days, 0, ADMIN.MaxCodeDays)
	end,
	RemoveCode = function(p)
		return isText(p.code, Config.Codes.MaxLength) and #(p.code :: string) > 0
	end,
}

local function isIntent(payload: unknown): boolean
	if typeof(payload) ~= "table" then
		return false
	end
	local p = payload :: { [string]: unknown }
	local check = if typeof(p.cmd) == "string" then CHECKS[p.cmd :: string] else nil
	return check ~= nil and check(p)
end

-- Bans ------------------------------------------------------------------------------

local function withRetry<T>(call: (store: DataStore) -> T): (boolean, T?)
	local store = banStore
	if store == nil then
		return false, nil
	end
	for try = 1, ADMIN.StoreAttempts do
		local ok, result = pcall(call, store)
		if ok then
			return true, result
		end
		if try == ADMIN.StoreAttempts then
			warn(`[AdminService] ban store: {result}`)
		else
			task.wait(ADMIN.StoreRetryDelay)
		end
	end
	return false, nil
end

local function kickBanned(player: Player, ban: Ban)
	local ends = if ban.untilTime == 0
		then ADMIN.ForeverText
		else `until {os.date("!%Y-%m-%d %H:%M", ban.untilTime)} UTC`
	player:Kick(string.format(ADMIN.BanText, ends, ban.reason))
end

-- Yields. Lets the player in when the store can't be read.
local function checkBan(player: Player)
	local ok, found = withRetry(function(store)
		return store:GetAsync(`{ADMIN.BanKeyPrefix}{player.UserId}`)
	end)
	local ban = found :: any
	if ok and typeof(ban) == "table" and (ban.untilTime == 0 or ban.untilTime > os.time()) then
		kickBanned(player, ban)
	end
end

-- Commands ----------------------------------------------------------------------------

-- Yields. Returns what to tell the admin.
local function run(p: any): string
	local target = if p.userId then Players:GetPlayerByUserId(p.userId) else nil
	if p.cmd == "ForceEvent" then
		EventService.force(p.id)
		return `Started {p.id}.`
	elseif p.cmd == "EndEvent" then
		EventService.stop()
		return "Event ended."
	elseif p.cmd == "Kick" then
		if target == nil then
			return "That player isn't here."
		end
		local reason = if p.reason ~= "" then p.reason else ADMIN.DefaultReason
		target:Kick(string.format(ADMIN.KickText, reason))
		return "Kicked."
	elseif p.cmd == "Ban" then
		local ban: Ban = {
			untilTime = if p.hours == 0
				then 0
				else os.time() + math.floor(p.hours * SECONDS_PER_HOUR),
			reason = if p.reason ~= "" then p.reason else ADMIN.DefaultReason,
		}
		local ok = withRetry(function(store)
			store:SetAsync(`{ADMIN.BanKeyPrefix}{p.userId}`, ban)
			return true
		end)
		if target then
			kickBanned(target, ban)
		end
		return if ok then "Banned." else "Ban NOT saved: the store is down."
	elseif p.cmd == "Unban" then
		local ok = withRetry(function(store)
			store:RemoveAsync(`{ADMIN.BanKeyPrefix}{p.userId}`)
			return true
		end)
		return if ok then "Unbanned." else "NOT unbanned: the store is down."
	elseif p.cmd == "GiveCash" then
		if target and DataService.addCash(target, math.floor(p.amount), "Admin") then
			return "Cash given."
		end
		return "That player isn't here."
	elseif p.cmd == "GiveCreature" then
		if target == nil then
			return "That player isn't here."
		end
		local record, stashed = PlotService.receiveCreature(target, p.creatureId)
		if record == nil then
			return string.format(ADMIN.NoRoomText, target.DisplayName)
		end
		return string.format(
			if stashed then ADMIN.GaveStashText else ADMIN.GaveText,
			Config.Creatures[p.creatureId].displayName,
			target.DisplayName
		)
	elseif p.cmd == "AddCode" then
		return CodeService.addLive(p.code, p.reward, math.floor(p.amount), p.days)
	end
	return CodeService.removeLive(p.code)
end

function AdminService.init()
	local ok, result = pcall(function()
		return DataStoreService:GetDataStore(ADMIN.BanStore)
	end)
	if ok then
		banStore = result
	else
		warn(`[AdminService] no ban store: {result}`)
	end
	Net.on("AdminCommand", {
		rate = EVENTS.AdminRate,
		burst = EVENTS.AdminBurst,
		validate = isIntent,
	}, function(player: Player, payload: any)
		if not AdminService.isAdmin(player) then
			warn(`[AdminService] {player.UserId} sent an AdminCommand without access`)
			return
		end
		print(
			`[AdminService] {player.UserId}: {payload.cmd} {payload.userId or payload.id or ""} {payload.creatureId or ""}`
		)
		Net.fire(player, "Toast", { text = run(payload) })
	end)
end

function AdminService.start()
	local function add(player: Player)
		if AdminService.isAdmin(player) then
			player:SetAttribute(ADMIN.Attribute, true)
		else
			checkBan(player)
		end
	end
	Players.PlayerAdded:Connect(add)
	for _, player in Players:GetPlayers() do
		task.spawn(add, player)
	end
end

return AdminService
