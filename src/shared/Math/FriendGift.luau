--!strict
-- What can be given to a friend, and what a SendGift message must look like.
-- Pure: used by FriendGiftService and the gift window.

local Config = require(script.Parent.Parent.Config)
local Pricing = require(script.Parent.Pricing)
local Types = require(script.Parent.Parent.Types)

local GIFTS = Config.FriendGifts
local MAX_ID_LENGTH = 64
local KINDS: { [string]: boolean } = {
	Creature = true,
	Capsule = true,
	Food = true,
	Item = true,
	Cash = true,
}

local FriendGift = {}

-- Whether a Config.Catalog item can be given. Free ones can't: everyone has them.
function FriendGift.canGiveItem(item: Types.CatalogItem?): boolean
	return item ~= nil and GIFTS.Categories[item.category] == true and not Pricing.isFree(item)
end

-- How many of a food to give: `amount`, or all of it if 0, within what they have
-- and Config.FriendGifts.MaxFood.
function FriendGift.foodCount(have: number, amount: number): number
	return math.min(have, GIFTS.MaxFood, if amount > 0 then amount else math.huge)
end

-- Notes on a creature that this player no longer has it.
function FriendGift.markLeft(record: Types.CreatureRecord, userId: number, rebirths: number)
	local past = record.pastOwners or {}
	past[tostring(userId)] = rebirths
	record.pastOwners = past
end

-- Whether a creature may go to this player. Not if they had it before their
-- latest rebirth: that would save it from the reset.
function FriendGift.mayOwn(record: Types.CreatureRecord, userId: number, rebirths: number): boolean
	local past = record.pastOwners
	local before = if past then past[tostring(userId)] else nil
	return before == nil or before >= rebirths
end

-- Whole Cash in `share` (0-1) of what they have, within Config.FriendGifts.MaxCash.
function FriendGift.cashCount(have: number, share: number): number
	return math.clamp(math.floor(have * share), 0, GIFTS.MaxCash)
end

-- Notes that a player gave Cash to `userId`. Returns the new record.
function FriendGift.markCash(given: Types.CashGiven?, userId: number): Types.CashGiven
	local record: Types.CashGiven = given or { now = {}, before = {} }
	record.now[tostring(userId)] = true
	return record
end

-- The record after that player rebirths.
function FriendGift.rebirthCash(given: Types.CashGiven?): Types.CashGiven?
	return if given then { now = {}, before = given.now } else nil
end

-- Whether a player may take Cash from `userId`. Not in the life after one in which
-- they gave that friend Cash: that would save it from the rebirth.
function FriendGift.mayTakeCash(given: Types.CashGiven?, userId: number): boolean
	return given == nil or given.before[tostring(userId)] ~= true
end

local function isCount(count: unknown, max: number): boolean
	return typeof(count) == "number"
		and count % 1 == 0 -- also refuses nan and inf
		and count >= 1
		and count <= max
end

function FriendGift.isPayload(value: unknown): boolean
	if typeof(value) ~= "table" then
		return false
	end
	local gift = value :: { [any]: any }
	if
		typeof(gift.to) ~= "number"
		or typeof(gift.kind) ~= "string"
		or not KINDS[gift.kind]
		or typeof(gift.id) ~= "string"
		or #gift.id > MAX_ID_LENGTH
	then
		return false
	end
	if gift.kind == "Food" then
		return Config.Foods[gift.id :: any] ~= nil and isCount(gift.count, GIFTS.MaxFood)
	elseif gift.kind == "Cash" then
		return gift.id == "Cash" and isCount(gift.count, GIFTS.MaxCash)
	elseif gift.kind == "Item" then
		return FriendGift.canGiveItem(Config.Catalog[gift.id])
	end
	return true
end

return FriendGift
