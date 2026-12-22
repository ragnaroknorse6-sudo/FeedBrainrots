--!strict
-- Redeems codes (step 4.7b): one use per player, saved with the profile.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Codes = require(ReplicatedStorage.Shared.Math.Codes)
local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local CodeList = require(ServerScriptService.Server.Data.CodeList)
local DataService = require(ServerScriptService.Server.Services.DataService)
local RewardService = require(ServerScriptService.Server.Services.RewardService)

local CODES = Config.Codes

local CodeService = {}

-- Returns whether it worked and what to tell the player.
function CodeService.redeem(player: Player, typed: string): (boolean, string)
	local data = DataService.getData(player)
	if data == nil then
		return false, CODES.Text.Unknown
	end
	local id = Codes.normalize(typed)
	local status = Codes.check(CodeList, data.redeemedCodes, id, os.time())
	if status ~= "Ok" then
		return false, (CODES.Text :: { [string]: string })[status]
	end
	local reward = CodeList[id].reward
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
		local ok, text = CodeService.redeem(player, payload.code)
		Net.fire(player, "CodeResult", { ok = ok, text = text })
	end)
end

return CodeService
