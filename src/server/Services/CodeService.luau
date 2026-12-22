--!strict
-- Redeems codes (step 4.7b): one use per player, saved with the profile. Codes
-- come from CodeList and from a DataStore that admins add to (8.5e), read again
-- every minute so new ones need no update.

local DataStoreService = game:GetService("DataStoreService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Codes = require(ReplicatedStorage.Shared.Math.Codes)
local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local CodeList = require(ServerScriptService.Server.Data.CodeList)
local DataService = require(ServerScriptService.Server.Services.DataService)
local RewardService = require(ServerScriptService.Server.Services.RewardService)

local CODES = Config.Codes

local ADMIN = Config.Admin
local SECONDS_PER_DAY = 86400

local CodeService = {}

local store: DataStore? = nil
local live: { [string]: Codes.Code } = {}

-- A live code's reward, built from what the admin picked.
local function rewardOf(kind: string, amount: number): Types.Reward
	if kind == "Gems" then
		return { kind = "Gems", text = `{amount} Gems`, count = amount }
	elseif kind == "Income" then
		return { kind = "Income", text = `{amount} min of income`, minutes = amount, minCash = 0 }
	end
	local foodId = kind :: Types.FoodId
	-- More than a bag holds could never be redeemed.
	local count = math.min(amount, Config.Feed.MaxHeld)
	return {
		kind = "Food",
		text = `{count} {Config.Foods[foodId].displayName}`,
		foodId = foodId,
		count = count,
	}
end

local function readLive(saved: unknown)
	local fresh: { [string]: Codes.Code } = {}
	for id, row in if typeof(saved) == "table" then saved :: any else {} do
		if table.find(ADMIN.CodeRewards, row.reward) and typeof(row.amount) == "number" then
			fresh[id] = { reward = rewardOf(row.reward, row.amount), expiresAt = row.expiresAt }
		end
	end
	live = fresh
end

-- Yields. Changes the shared list; false if the store is down.
local function change(edit: (codes: { [string]: any }) -> ()): boolean
	local target = store
	if target == nil then
		return false
	end
	local ok, result = pcall(function()
		return target:UpdateAsync(ADMIN.CodeKey, function(old: any)
			local codes = if typeof(old) == "table" then old else {}
			edit(codes)
			return codes
		end)
	end)
	if ok then
		readLive(result)
	else
		warn(`[CodeService] live codes: {result}`)
	end
	return ok
end

-- For AdminService. days 0 = no end. Return what to tell the admin.
function CodeService.addLive(typed: string, reward: string, amount: number, days: number): string
	local id = Codes.normalize(typed)
	if id == "" or CodeList[id] then
		return "That code can't be used."
	end
	local ok = change(function(codes)
		codes[id] = {
			reward = reward,
			amount = amount,
			expiresAt = if days > 0 then os.time() + math.floor(days * SECONDS_PER_DAY) else nil,
		}
	end)
	return if ok then `Code {id} is live.` else "NOT saved: the store is down."
end

function CodeService.removeLive(typed: string): string
	local id = Codes.normalize(typed)
	local ok = change(function(codes)
		codes[id] = nil
	end)
	return if ok then `Code {id} removed.` else "NOT removed: the store is down."
end

-- Returns whether it worked and what to tell the player.
function CodeService.redeem(player: Player, typed: string): (boolean, string)
	local data = DataService.getData(player)
	if data == nil then
		return false, CODES.Text.Unknown
	end
	local id = Codes.normalize(typed)
	local list = if CodeList[id] then CodeList else live
	local status = Codes.check(list, data.redeemedCodes, id, os.time())
	if status ~= "Ok" then
		return false, (CODES.Text :: { [string]: string })[status]
	end
	local reward = list[id].reward
	-- A full bag or base must not use up the code.
	local reason = RewardService.blocked(player, reward)
	if reason then
		return false, reason
	end
	-- Marked before the grant, so nothing can redeem it twice.
	if not DataService.markCodeRedeemed(player, id) then
		return false, CODES.Text.Used
	end
	return true, string.format(CODES.Text.Redeemed, RewardService.grant(player, reward))
end

function CodeService.init()
	local ok, result = pcall(function()
		return DataStoreService:GetDataStore(ADMIN.CodeStore)
	end)
	if ok then
		store = result
	else
		warn(`[CodeService] no live codes: {result}`)
	end
	Net.on("RedeemCode", {
		rate = CODES.Rate,
		burst = CODES.Burst,
		validate = function(payload: unknown): boolean
			if typeof(payload) ~= "table" then
				return false
			end
			local code = (payload :: any).code
			return typeof(code) == "string" and #code > 0 and #code <= CODES.MaxLength
		end,
	}, function(player: Player, payload: { code: string })
		local redeemed, text = CodeService.redeem(player, payload.code)
		Net.fire(player, "CodeResult", { ok = redeemed, text = text })
	end)
end

function CodeService.start()
	local target = store
	if target == nil then
		return
	end
	local warned = false
	while true do
		local ok, result = pcall(function()
			return target:GetAsync(ADMIN.CodeKey)
		end)
		if ok then
			readLive(result)
		elseif not warned then
			warned = true
			warn(`[CodeService] live codes: {result}`)
		end
		task.wait(ADMIN.CodeRefreshSeconds)
	end
end

return CodeService
