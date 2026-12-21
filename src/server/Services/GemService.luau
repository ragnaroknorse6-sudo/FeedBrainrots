--!strict
-- Free Gems (step E1). Other services call GemService.grant with a base from
-- Config.Gems; the pay follows the player's total play time (generous at
-- first, then a trickle) and may include a surprise bonus while hooked.
-- A source can be capped: only Config.Gems.SellCapPerWindow (scaled by the
-- same curve) may be paid in a rolling window, so selling can't be farmed.
-- Also keeps the player's total play time.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local GemRewards = require(ReplicatedStorage.Shared.Math.GemRewards)
local Net = require(ReplicatedStorage.Shared.Net)
local DataService = require(ServerScriptService.Server.Services.DataService)

local GEMS = Config.Gems
local SECONDS_PER_HOUR = 3600

type Entry = { at: number, gems: number }

local GemService = {}

local random = Random.new()
local capped: { [Player]: { Entry } } = {} -- Gems paid by capped sources, in the window
local warnedAt: { [Player]: number } = {} -- last "limit reached" Toast

-- Gems still payable by capped sources in the current window.
local function remaining(player: Player, hours: number): number
	local list = capped[player]
	local now = os.clock()
	local spent = 0
	if list then
		local kept: { Entry } = {}
		for _, entry in list do
			if now - entry.at < GEMS.SellCapWindowSeconds then
				table.insert(kept, entry)
				spent += entry.gems
			end
		end
		capped[player] = kept
	end
	return GemRewards.capFor(GEMS.SellCapPerWindow, hours, GEMS) - spent
end

-- Pays `base` Gems, scaled by play time. `reason` words the Toast ("selling"
-- gives "+3 Gems from selling"). `isCapped` counts the pay against the
-- rolling cap. Returns the Gems paid, 0 if none.
function GemService.grant(player: Player, base: number, reason: string, isCapped: boolean?): number
	if not DataService.isLoaded(player) then
		return 0
	end
	local hours = DataService.getPlaytime(player) / SECONDS_PER_HOUR
	local gems, surprise =
		GemRewards.amount(base, hours, random:NextNumber(), random:NextNumber(), GEMS)
	if isCapped then
		local room = remaining(player, hours)
		if room <= 0 then
			local now = os.clock()
			if now - (warnedAt[player] or -math.huge) >= GEMS.SellCapWindowSeconds then
				warnedAt[player] = now
				Net.fire(player, "Toast", { text = `Gem limit from {reason} reached for now.` })
			end
			return 0
		end
		gems = math.min(gems, room)
	end
	if gems <= 0 or not DataService.addGems(player, gems) then
		return 0
	end
	if isCapped then
		local list = capped[player] or {}
		capped[player] = list
		table.insert(list, { at = os.clock(), gems = gems })
	end
	local text = `+{gems} Gems from {reason}`
	if surprise > 1 then
		text ..= ` (bonus x{string.format("%.1f", surprise)}!)`
	end
	Net.fire(player, "Toast", { text = text })
	return gems
end

function GemService.init()
	Players.PlayerRemoving:Connect(function(player: Player)
		capped[player] = nil
		warnedAt[player] = nil
	end)
end

function GemService.start()
	while true do
		task.wait(GEMS.PlaytimeTickSeconds)
		for _, player in Players:GetPlayers() do
			DataService.addPlaytime(player, GEMS.PlaytimeTickSeconds)
		end
	end
end

return GemService
