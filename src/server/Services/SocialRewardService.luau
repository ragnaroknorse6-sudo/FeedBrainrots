--!strict
-- Social hooks (steps 6.6b, 6.6d, 6.7a): the group gift, the friend boost
-- (IncomeService reads its attribute) and the Update Log after an update.

local GroupService = game:GetService("GroupService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)
local RewardService = require(ServerScriptService.Server.Services.RewardService)

local SOCIAL = Config.Social
local GROUP = SOCIAL.Group
local FRIENDS = SOCIAL.Friends
local TEXT = SOCIAL.Text

local SocialRewardService = {}

local friendsOf: { [Player]: { [Player]: true } } = {}
local claiming: { [Player]: true } = {}

local function publish(player: Player)
	local count = 0
	for _ in friendsOf[player] or {} do
		count += 1
	end
	player:SetAttribute(FRIENDS.BoostAttribute, math.min(count * FRIENDS.PerFriend, FRIENDS.Max))
end

-- Whether two players here were friends when the later one joined.
function SocialRewardService.areFriends(a: Player, b: Player): boolean
	local list = friendsOf[a]
	return list ~= nil and list[b] == true
end

-- Yields. Compares a new player with everyone already here.
local function onJoined(player: Player)
	friendsOf[player] = friendsOf[player] or {}
	publish(player)
	for _, other in Players:GetPlayers() do
		if other == player then
			continue
		end
		local ok, friends = pcall(player.IsFriendsWithAsync, player, other.UserId)
		local mine, theirs = friendsOf[player], friendsOf[other]
		if mine == nil then
			return -- left while we asked
		end
		if ok and friends and theirs then
			mine[other] = true
			theirs[player] = true
			publish(player)
			publish(other)
		end
	end
end

local function onLeft(player: Player)
	friendsOf[player] = nil
	claiming[player] = nil
	for other, list in friendsOf do
		if list[player] then
			list[player] = nil
			publish(other)
		end
	end
end

-- Asked fresh: IsInGroupAsync would keep a "no" from before they joined.
local function isMember(player: Player): boolean
	local ok, groups = pcall(GroupService.GetGroupsAsync, GroupService, player.UserId)
	if ok then
		for _, group in groups do
			if group.Id == GROUP.Id then
				return true
			end
		end
	end
	return false
end

-- Yields. Returns what to tell the player.
local function claim(player: Player): string
	local data = DataService.getData(player)
	if GROUP.Id <= 0 or data == nil then
		return TEXT.NoGroup
	elseif data.flags.groupRewardClaimed then
		return TEXT.Claimed
	elseif not isMember(player) then
		return TEXT.NotMember
	end
	local reason = RewardService.blocked(player, GROUP.Reward)
	if reason then
		return reason
	end
	-- Marked before the grant, so nothing can claim it twice.
	if not DataService.markGroupReward(player) then
		return TEXT.Claimed
	end
	return string.format(TEXT.GroupGift, RewardService.grant(player, GROUP.Reward))
end

function SocialRewardService.init()
	Players.PlayerRemoving:Connect(onLeft)
	DataService.ProfileLoaded:Connect(function(player: Player, data: Types.PlayerData)
		local version = Config.UpdateLog.Version
		local seen = data.flags.lastSeenVersion
		if seen ~= version then
			DataService.setLastSeenVersion(player, version)
			-- A brand-new player has nothing to catch up on.
			if seen ~= "" or data.playtime.totalSeconds > 0 then
				Net.fire(player, "OpenPanel", { panel = "UpdateLog" })
			end
		end
	end)
	Net.on("ClaimGroupReward", {
		rate = GROUP.Rate,
		burst = GROUP.Burst,
		validate = function(payload: unknown): boolean
			return typeof(payload) == "table"
		end,
	}, function(player: Player)
		if claiming[player] then
			return
		end
		claiming[player] = true
		local text = claim(player)
		claiming[player] = nil
		Net.fire(player, "Toast", { text = text })
	end)
end

function SocialRewardService.start()
	Players.PlayerAdded:Connect(onJoined)
	for _, player in Players:GetPlayers() do
		friendsOf[player] = friendsOf[player] or {}
	end
	for _, player in Players:GetPlayers() do
		task.spawn(onJoined, player)
	end
end

return SocialRewardService
