--!strict
-- Expeditions (Config.Expeditions). The client names a stashed creature and a
-- trip; the server keeps the time. The loot is worked out when it is collected.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)
local FeedService = require(ServerScriptService.Server.Services.FeedService)
local GemService = require(ServerScriptService.Server.Services.GemService)
local IncomeService = require(ServerScriptService.Server.Services.IncomeService)
local PlotService = require(ServerScriptService.Server.Services.PlotService)
local StateService = require(ServerScriptService.Server.Services.StateService)

local EXPEDITIONS = Config.Expeditions
local MAX_UID_LENGTH = 64

type Trip = typeof(EXPEDITIONS.Trips[1])

local ExpeditionService = {}

local trips: { [string]: Trip } = {}
for _, trip in EXPEDITIONS.Trips do
	trips[trip.id] = trip
end

local function toast(player: Player, text: string)
	Net.fire(player, "Toast", { text = text })
end

local function send(player: Player, uid: string, trip: Trip)
	local data = DataService.getData(player)
	if data == nil then
		return
	end
	if #data.expeditions >= EXPEDITIONS.MaxOut then
		toast(player, EXPEDITIONS.FullText)
		return
	end
	local endsAt = Workspace:GetServerTimeNow() + trip.seconds
	local record = DataService.sendExpedition(player, uid, trip.id, endsAt)
	if record == nil then
		return
	end
	StateService.markDirty(player, "stash")
	StateService.markDirty(player, "expeditions")
	local name = Config.Creatures[record.id].displayName
	toast(player, string.format(EXPEDITIONS.SentText, name, trip.name))
end

local function claim(player: Player, uid: string)
	local data = DataService.getData(player)
	if data == nil then
		return
	end
	local now = Workspace:GetServerTimeNow()
	local ended = DataService.endExpedition(player, uid, now)
	if ended == nil then
		for _, expedition in data.expeditions do
			if expedition.creature.uid == uid and now >= expedition.endsAt then
				toast(player, EXPEDITIONS.StashFullText)
			end
		end
		return
	end
	StateService.markDirty(player, "expeditions")
	local record = ended.creature
	local trip = trips[ended.trip]
	local def = Config.Creatures[record.id]
	if trip and def then
		local cash = IncomeService.creatureRate(data, record)
			* trip.seconds
			* EXPEDITIONS.IncomeShare
		DataService.addCash(player, cash, "Expedition")
		local food = FeedService.giveFood(player, trip.foodId, trip.foodCount)
		if trip.gems > 0 then
			GemService.grant(player, trip.gems, EXPEDITIONS.GemReason)
		end
		toast(
			player,
			string.format(
				EXPEDITIONS.BackText,
				def.displayName,
				Format.abbreviate(cash),
				food,
				Config.Foods[trip.foodId].displayName
			)
		)
	end
	PlotService.stashChanged(player)
end

local function isIntent(payload: unknown): boolean
	if typeof(payload) ~= "table" then
		return false
	end
	local p = payload :: { [any]: any }
	if typeof(p.uid) ~= "string" or #p.uid > MAX_UID_LENGTH then
		return false
	end
	return p.action == "Claim"
		or (p.action == "Send" and typeof(p.trip) == "string" and trips[p.trip] ~= nil)
end

function ExpeditionService.init()
	Net.on("Expedition", {
		rate = EXPEDITIONS.Rate,
		burst = EXPEDITIONS.Burst,
		validate = isIntent,
	}, function(player: Player, payload: Types.ExpeditionPayload)
		local trip = if payload.trip then trips[payload.trip] else nil
		if payload.action == "Claim" then
			claim(player, payload.uid)
		elseif trip then
			send(player, payload.uid, trip)
		end
	end)
end

return ExpeditionService
