--!strict
-- The rebirth skill tree (Config.Mastery). Buys a level for a token; the
-- services a skill helps read it themselves through shared/Math/Mastery.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local DataService = require(ServerScriptService.Server.Services.DataService)
local RebirthService = require(ServerScriptService.Server.Services.RebirthService)
local StateService = require(ServerScriptService.Server.Services.StateService)

local MASTERY = Config.Mastery

local MasteryService = {}

local known: { [string]: boolean } = {}
for _, skill in MASTERY.Skills do
	known[skill.id] = true
end

function MasteryService.init()
	RebirthService.Rebirthed:Connect(function(player: Player)
		Net.fire(player, "Toast", {
			text = string.format(MASTERY.RebirthText, MASTERY.TokensPerRebirth),
		})
	end)
	Net.on("BuyMastery", {
		rate = MASTERY.Rate,
		burst = MASTERY.Burst,
		validate = function(payload: unknown): boolean
			if typeof(payload) ~= "table" then
				return false
			end
			local id = (payload :: any).id
			return typeof(id) == "string" and known[id] == true
		end,
	}, function(player: Player, payload: { id: string })
		if DataService.buyMastery(player, payload.id) then
			StateService.markDirty(player, "mastery")
		end
	end)
end

return MasteryService
