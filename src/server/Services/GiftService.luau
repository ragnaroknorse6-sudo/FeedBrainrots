--!strict
-- Playtime gifts (step 6.4a). Play time runs from the moment the save loads and
-- restarts on a rejoin. The server keeps the time and what was claimed; the
-- player attributes are only for the client's gift bar.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Gifts = require(ReplicatedStorage.Shared.Math.Gifts)
local Net = require(ReplicatedStorage.Shared.Net)
local DataService = require(ServerScriptService.Server.Services.DataService)
local RewardService = require(ServerScriptService.Server.Services.RewardService)

local GIFTS = Config.Gifts
local LIST = GIFTS.Gifts

type Session = { startedAt: number, claimed: number }

local GiftService = {}

local sessions: { [Player]: Session } = {}

local function publish(player: Player, session: Session)
	player:SetAttribute(GIFTS.StartAttribute, session.startedAt)
	player:SetAttribute(GIFTS.ClaimedAttribute, session.claimed)
end

function GiftService.claim(player: Player, index: number): boolean
	local session = sessions[player]
	if session == nil or not DataService.isLoaded(player) then
		return false
	end
	local played = Workspace:GetServerTimeNow() - session.startedAt
	if not Gifts.canClaim(LIST, session.claimed, index, played) then
		return false
	end
	local reward = LIST[index].reward
	local reason = RewardService.blocked(player, reward)
	if reason then
		Net.fire(player, "Toast", { text = reason })
		return false
	end
	-- Marked before the grant, so nothing can claim it twice.
	session.claimed = Gifts.withClaimed(session.claimed, index)
	publish(player, session)
	local text = RewardService.grant(player, reward)
	Net.fire(player, "Toast", { text = `Gift: {text}!` })
	return true
end

-- Studio only (DebugService): as if the player had played until the next gift.
function GiftService.debugSkip(player: Player)
	local session = sessions[player]
	if session == nil then
		return
	end
	local played = Workspace:GetServerTimeNow() - session.startedAt
	local index = Gifts.nextLocked(LIST, played)
	if index then
		session.startedAt -= Gifts.secondsLeft(LIST, index, played)
		publish(player, session)
	end
end

function GiftService.init()
	-- Connected in init so no profile load can be missed.
	DataService.ProfileLoaded:Connect(function(player: Player)
		local session = { startedAt = Workspace:GetServerTimeNow(), claimed = 0 }
		sessions[player] = session
		publish(player, session)
	end)
	Players.PlayerRemoving:Connect(function(player: Player)
		sessions[player] = nil
	end)
	Net.on("ClaimGift", {
		rate = GIFTS.Rate,
		burst = GIFTS.Burst,
		validate = function(payload: unknown): boolean
			if typeof(payload) ~= "table" then
				return false
			end
			local index = (payload :: any).index
			return typeof(index) == "number" and index % 1 == 0 and LIST[index] ~= nil
		end,
	}, function(player: Player, payload: { index: number })
		GiftService.claim(player, payload.index)
	end)
end

return GiftService
