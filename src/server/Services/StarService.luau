--!strict
-- Tells players which creature is the Creature of the Hour (Config.Star): when
-- they join and when it changes. IncomeService applies the bonus.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Star = require(ReplicatedStorage.Shared.Math.Star)

local STAR = Config.Star

local StarService = {}

local function message(): { text: string }
	local id = Star.current(Workspace:GetServerTimeNow())
	local name = Config.Creatures[id].displayName
	return { text = string.format(STAR.StartText, name, STAR.IncomeMult) }
end

function StarService.init()
	Players.PlayerAdded:Connect(function(player: Player)
		task.wait(STAR.JoinDelay)
		if player.Parent == Players then
			Net.fire(player, "Toast", message())
		end
	end)
end

function StarService.start()
	local current = Star.current(Workspace:GetServerTimeNow())
	while true do
		task.wait(STAR.CheckSeconds)
		local now = Star.current(Workspace:GetServerTimeNow())
		if now ~= current then
			current = now
			Net.fireAll("Toast", message())
		end
	end
end

return StarService
