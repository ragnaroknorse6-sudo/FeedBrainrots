--!strict
-- Saves a player's settings (step 4.7a). The client applies them itself.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local DataService = require(ServerScriptService.Server.Services.DataService)
local StateService = require(ServerScriptService.Server.Services.StateService)

local SETTINGS = Config.Settings

local SettingsService = {}

local known: { [string]: boolean } = {}
for _, row in SETTINGS.Rows do
	known[row.key] = true
end
for _, key in Config.Collection.AutoSell do
	known[key] = true
end
for _, key in SETTINGS.Hud do
	known[key] = true
end

local styles: { [string]: boolean } = {}
for _, style in Config.UiStyles.List do
	styles[style.id] = true
end

function SettingsService.init()
	Net.on("SetSetting", {
		rate = SETTINGS.Rate,
		burst = SETTINGS.Burst,
		validate = function(payload: unknown): boolean
			if typeof(payload) ~= "table" then
				return false
			end
			local key, value = (payload :: any).key, (payload :: any).value
			if key == Config.UiStyles.Key then
				return typeof(value) == "string" and styles[value] == true
			end
			return typeof(key) == "string" and known[key] == true and typeof(value) == "boolean"
		end,
	}, function(player: Player, payload: { key: string, value: boolean | string })
		if DataService.setSetting(player, payload.key, payload.value) then
			StateService.markDirty(player, "settings")
		end
	end)
end

return SettingsService
