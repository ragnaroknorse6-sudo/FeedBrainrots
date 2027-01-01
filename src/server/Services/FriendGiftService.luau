--!strict
-- Giving creatures, capsules, food, items and Cash to a friend in the same server
-- (Config.FriendGifts). The client names the friend and the thing; everything is
-- checked here. A gift is moved in one step that never yields, so nothing can be
-- copied or lost between the two players.
--
-- Things here can be bought with Robux, or with Gems that were, so a gift counts
-- as trading a paid item: both players' policies must allow that.

local Players = game:GetService("Players")
local PolicyService = game:GetService("PolicyService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local FriendGift = require(ReplicatedStorage.Shared.Math.FriendGift)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)
local FeedService = require(ServerScriptService.Server.Services.FeedService)
local HatchService = require(ServerScriptService.Server.Services.HatchService)
local PlotService = require(ServerScriptService.Server.Services.PlotService)
local SocialRewardService = require(ServerScriptService.Server.Services.SocialRewardService)

local GIFTS = Config.FriendGifts
local TEXT = GIFTS.Text
local ANYONE = GIFTS.AnyoneInStudio and RunService:IsStudio()

type Payload = Types.SendGiftPayload

local FriendGiftService = {}

local mayTrade: { [Player]: boolean } = {}
local saving: { [Player]: true } = {}

-- Yields. A policy that can't be read counts as "no".
local function readPolicy(player: Player)
	local ok, info = pcall(function()
		return PolicyService:GetPolicyInfoForPlayerAsync(player)
	end)
	if player.Parent == Players then
		mayTrade[player] = ok and info.IsPaidItemTradingAllowed == true
	end
end

-- Moves the gift. Returns its name, or nil and why not. Must not yield.
local MOVES: { [string]: (from: Player, to: Player, gift: Payload) -> (string?, string?) } = {
	Creature = function(from, to, gift)
		if PlotService.isLocked(gift.id) then
			return nil, TEXT.Busy
		elseif not PlotService.ownsCreature(from, gift.id) then
			return nil, TEXT.NotYours
		elseif not PlotService.mayReceive(from, to, gift.id) then
			return nil, TEXT.Rebirthed
		elseif not PlotService.hasRoom(to) then
			return nil, TEXT.CreaturesFull
		end
		local record = PlotService.giveCreature(from, to, gift.id)
		if record == nil then
			return nil, TEXT.NotYours
		end
		local name = Config.Creatures[record.id].displayName
		return if record.mutation then `{record.mutation} {name}` else name, nil
	end,
	Capsule = function(from, to, gift)
		if DataService.findCapsule(from, gift.id) == nil then
			return nil, TEXT.NotYours
		elseif not HatchService.giveCapsule(from, to, gift.id) then
			return nil, TEXT.CapsulesFull
		end
		return TEXT.Capsule, nil
	end,
	Food = function(from, to, gift)
		local foodId = gift.id :: Types.FoodId
		local count = gift.count or 1
		if FeedService.getHeld(from, foodId) < count then
			return nil, TEXT.NotYours
		end
		local moved = FeedService.moveFood(from, to, foodId, count)
		if moved == 0 then
			return nil, TEXT.FoodFull
		end
		return string.format(TEXT.Food, moved, Config.Foods[foodId].displayName), nil
	end,
	Cash = function(from, to, gift)
		local amount = gift.count or 0
		if DataService.getCash(from) < amount then
			return nil, TEXT.NotYours
		elseif not DataService.moveCash(from, to, amount) then
			return nil, TEXT.CashRebirthed
		end
		return string.format(TEXT.Cash, Format.abbreviate(amount)), nil
	end,
	Item = function(from, to, gift)
		if not DataService.owns(from, gift.id) then
			return nil, TEXT.NotYours
		elseif DataService.owns(to, gift.id) then
			return nil, TEXT.AlreadyOwned
		elseif not DataService.moveItem(from, to, gift.id) then
			return nil, TEXT.NotYours
		end
		return Config.Catalog[gift.id].name, nil
	end,
}

-- Saves soon, so a crashed server can't leave the gift with both players or with
-- neither. Several gifts in a row share one save.
local function saveSoon(player: Player)
	if saving[player] then
		return
	end
	saving[player] = true
	task.delay(GIFTS.SaveSeconds, function()
		saving[player] = nil
		DataService.saveNow(player)
	end)
end

-- Returns the gift's name, or nil and why it was refused.
function FriendGiftService.give(from: Player, gift: Payload): (string?, string?)
	local to = Players:GetPlayerByUserId(gift.to)
	if to == nil or to == from then
		return nil, TEXT.NotHere
	elseif not ANYONE and not SocialRewardService.areFriends(from, to) then
		return nil, TEXT.NotFriend
	elseif not DataService.isLoaded(from) or not DataService.isLoaded(to) then
		return nil, TEXT.Loading
	elseif not ANYONE and not (mayTrade[from] and mayTrade[to]) then
		return nil, TEXT.NotAllowed
	end
	local name, reason = MOVES[gift.kind](from, to, gift)
	if name == nil then
		return nil, reason
	end
	saveSoon(from)
	saveSoon(to)
	Net.fire(from, "Toast", { text = string.format(TEXT.Sent, name, to.DisplayName) })
	Net.fire(to, "Toast", { text = string.format(TEXT.Received, from.DisplayName, name) })
	return name, nil
end

function FriendGiftService.init()
	DataService.ProfileLoaded:Connect(function(player: Player)
		task.spawn(readPolicy, player)
	end)
	Players.PlayerRemoving:Connect(function(player: Player)
		mayTrade[player] = nil
	end)
	Net.on("SendGift", {
		rate = GIFTS.Rate,
		burst = GIFTS.Burst,
		validate = FriendGift.isPayload,
	}, function(player: Player, payload: Payload)
		local _, reason = FriendGiftService.give(player, payload)
		if reason then
			Net.fire(player, "Toast", { text = reason })
		end
	end)
end

return FriendGiftService
