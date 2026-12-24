--!strict
-- Offline cash (step 6.2a). When a profile loads, the time since its last save
-- pays a share of the player's cash per second, up to a cap. It is saved as
-- "waiting" until the player collects it, so leaving early loses nothing.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local Mastery = require(ReplicatedStorage.Shared.Math.Mastery)
local Net = require(ReplicatedStorage.Shared.Net)
local Offline = require(ReplicatedStorage.Shared.Math.Offline)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)
local IncomeService = require(ServerScriptService.Server.Services.IncomeService)
local PurchaseService = require(ServerScriptService.Server.Services.PurchaseService)
local StateService = require(ServerScriptService.Server.Services.StateService)

local OFFLINE = Config.Offline
local SECONDS_PER_HOUR = 3600

local OfflineService = {}

local function accrue(player: Player, data: Types.PlayerData, away: number)
	if away < OFFLINE.MinAwaySeconds then
		return
	end
	local hours = if data.passes[OFFLINE.VipPass] then OFFLINE.VipCapHours else OFFLINE.CapHours
	local share = OFFLINE.Share * (1 + Mastery.bonus(data.mastery, "Offline"))
	local cash, seconds =
		Offline.earn(IncomeService.baseRate(data), away, share, hours * SECONDS_PER_HOUR)
	if cash > 0 and DataService.addOffline(player, cash, seconds) then
		StateService.markDirty(player, "offline")
	end
end

local function collect(player: Player, mult: number): boolean
	if DataService.collectOffline(player, mult) <= 0 then
		return false
	end
	StateService.markDirty(player, "offline")
	return true
end

-- Studio only (DebugService): as if the player had been away for `hours`.
function OfflineService.debugAway(player: Player, hours: number)
	local data = DataService.getData(player)
	if data then
		accrue(player, data, hours * SECONDS_PER_HOUR)
	end
end

function OfflineService.init()
	DataService.ProfileLoaded:Connect(function(player: Player, data: Types.PlayerData)
		if data.lastOnline > 0 then -- 0 = never saved a time yet
			accrue(player, data, os.time() - data.lastOnline)
		end
	end)
	PurchaseService.registerConsumable("OfflineDouble", {
		canUse = function(player)
			local data = DataService.getData(player)
			return data ~= nil and data.offline.cash > 0
		end,
		apply = function(player)
			return collect(player, OFFLINE.DoubleMult)
		end,
	})
	Net.on("ClaimOffline", {
		rate = OFFLINE.Rate,
		burst = OFFLINE.Burst,
		validate = function(payload: unknown): boolean
			return typeof(payload) == "table"
		end,
	}, function(player: Player)
		collect(player, 1)
	end)
end

return OfflineService
