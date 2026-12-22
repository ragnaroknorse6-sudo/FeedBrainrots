--!strict
-- Smart offers (steps 5.4a, 5.3g): at a fitting moment a small card offers one
-- thing, at most once per cooldown per player. The client's button uses the
-- normal purchase remotes, so an offer can sell nothing the shop couldn't.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Receipts = require(ReplicatedStorage.Shared.Math.Receipts)
local DataService = require(ServerScriptService.Server.Services.DataService)
local EventService = require(ServerScriptService.Server.Services.EventService)
local Moments = require(ServerScriptService.Server.Services.Moments)
local PurchaseService = require(ServerScriptService.Server.Services.PurchaseService)
local TelemetryService = require(ServerScriptService.Server.Services.TelemetryService)

local OFFERS = Config.Offers
local STARTER = OFFERS.Starter
local MONEY = Config.Monetization
local IS_STUDIO = RunService:IsStudio()

local OfferService = {}

local shownAt: { [Player]: number } = {}
local last: { [Player]: { moment: string, id: string, at: number } } = {}

-- Whether the player could buy it now. Studio shows offers with no product id
-- too, so the cards can be tested.
local function available(player: Player, moment: string): boolean
	local offer = OFFERS.Moments[moment]
	if offer.kind == "Pass" then
		return not DataService.hasPass(player, offer.id)
			and (IS_STUDIO or Config.Passes.Passes[offer.id].passId > 0)
	elseif offer.kind == "Item" then
		return not DataService.owns(player, offer.id)
	end
	local product = Receipts.productFor(MONEY.ItemTiers, MONEY.Consumables[offer.id].robux)
	return (IS_STUDIO or product ~= nil) and PurchaseService.canUse(player, offer.id)
end

function OfferService.show(player: Player, moment: string, force: boolean?): boolean
	local data = DataService.getData(player)
	if OFFERS.Moments[moment] == nil or data == nil then
		return false
	end
	local now = os.clock()
	if not force then
		if
			data.playtime.totalSeconds < OFFERS.MinPlaySeconds
			or now - (shownAt[player] or -math.huge) < OFFERS.CooldownSeconds
			or not available(player, moment)
		then
			return false
		end
	end
	shownAt[player] = now
	last[player] = { moment = moment, id = OFFERS.Moments[moment].id, at = now }
	TelemetryService.custom(player, `OfferShown_{moment}`)
	Net.fire(player, "Offer", { moment = moment })
	return true
end

-- The Starter Pack: first shown after a few minutes, then sold for 72 hours.
local function starter(player: Player)
	local data = DataService.getData(player)
	if data == nil or data.perks.starterBought then
		return
	end
	local shown = data.flags.starterPackShownAt
	if shown == 0 then
		if
			data.playtime.totalSeconds < STARTER.AfterPlaySeconds
			or os.time() > data.firstJoin + STARTER.WindowSeconds
		then
			return
		end
		shown = os.time()
		DataService.setStarterShown(player, shown)
		OfferService.show(player, "Starter")
	end
	local untilTime = shown + STARTER.WindowSeconds
	player:SetAttribute(STARTER.UntilAttribute, if os.time() < untilTime then untilTime else nil)
end

function OfferService.init()
	Moments.Happened:Connect(function(player: Player, moment: string)
		OfferService.show(player, moment)
	end)
	EventService.Started:Connect(function()
		for _, player in Players:GetPlayers() do
			OfferService.show(player, "EventStart")
		end
	end)
	PurchaseService.Bought:Connect(function(player: Player, id: string)
		local offer = last[player]
		if offer and offer.id == id and os.clock() - offer.at <= OFFERS.BoughtWindowSeconds then
			last[player] = nil
			TelemetryService.custom(player, `OfferBought_{offer.moment}`)
		end
	end)
	Players.PlayerRemoving:Connect(function(player: Player)
		shownAt[player] = nil
		last[player] = nil
	end)
end

function OfferService.start()
	local offeredSaver: { [Player]: boolean } = setmetatable({}, { __mode = "k" }) :: any
	while true do
		task.wait(STARTER.CheckSeconds)
		for _, player in Players:GetPlayers() do
			starter(player)
			local data = DataService.getData(player)
			if data and data.login.lostStreak > 0 and not offeredSaver[player] then
				offeredSaver[player] = OfferService.show(player, "MissedLogin")
			end
		end
	end
end

return OfferService
