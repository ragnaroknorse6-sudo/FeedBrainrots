--!strict
-- Game passes and Premium (steps 5.3c-f, 5.5b). Ownership is asked from Roblox
-- on join and after a purchase, then cached in the profile. The effects live
-- where they belong (Income, Plot and Steal read DataService.hasPass); this
-- service owns buying, the Auto Feeder and the daily gifts.

local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local Login = require(ReplicatedStorage.Shared.Math.Login)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)
local FeedService = require(ServerScriptService.Server.Services.FeedService)
local PlotService = require(ServerScriptService.Server.Services.PlotService)
local PurchaseService = require(ServerScriptService.Server.Services.PurchaseService)
local RewardService = require(ServerScriptService.Server.Services.RewardService)
local StateService = require(ServerScriptService.Server.Services.StateService)

local PASSES = Config.Passes
local FEEDER = PASSES.AutoFeeder
local PLOT_WAIT_SECONDS = 30

local PassService = {}

local function publish(player: Player)
	player:SetAttribute(PASSES.VipAttribute, DataService.hasPass(player, PASSES.Vip.Pass))
	local hold = if DataService.hasPass(player, "FastSteal")
		then PASSES.Passes.FastSteal.stealHoldSeconds
		else nil
	player:SetAttribute(PASSES.StealHoldAttribute, hold)
end

function PassService.set(player: Player, id: string, owned: boolean)
	if DataService.setPass(player, id, owned) then
		publish(player)
		PlotService.refreshSlots(player)
		StateService.markDirty(player, "passes")
	end
end

-- Asks Roblox about every pass. When Roblox can't answer, the cache stands.
local function verify(player: Player)
	for id, def in PASSES.Passes do
		if def.passId <= 0 then
			PassService.set(player, id, false)
			continue
		end
		local ok, owned = pcall(
			MarketplaceService.UserOwnsGamePassAsync,
			MarketplaceService,
			player.UserId,
			def.passId
		)
		if player.Parent ~= Players then
			return
		end
		if ok then
			PassService.set(player, id, owned == true)
		end
	end
end

-- Daily gifts --------------------------------------------------------------------

local function gift(player: Player, key: "vipDay" | "premiumDay", reward: Types.Reward, who: string)
	local today = Login.dayOf(os.time())
	local data = DataService.getData(player)
	if data == nil or data.perks[key] >= today or RewardService.blocked(player, reward) then
		return
	end
	-- Marked before the grant, so nothing pays it twice.
	if DataService.setPerk(player, key, today) then
		Net.fire(
			player,
			"Toast",
			{ text = `{who} daily gift: {RewardService.grant(player, reward)}!` }
		)
	end
end

local function dailyGifts(player: Player)
	if DataService.hasPass(player, PASSES.Vip.Pass) then
		gift(player, "vipDay", PASSES.Vip.DailyGift, "VIP")
	end
	if player.MembershipType == Enum.MembershipType.Premium then
		gift(player, "premiumDay", PASSES.Premium.DailyGift, "Premium")
	end
end

-- Lifecycle ----------------------------------------------------------------------

local function onLoaded(player: Player, lastOnline: number)
	local away = if lastOnline > 0 then os.time() - lastOnline else 0
	verify(player)
	publish(player)
	dailyGifts(player)
	if away < Config.Offline.MinAwaySeconds or not DataService.hasPass(player, "AutoFeeder") then
		return
	end
	-- Creatures grow for the time away once their models stand.
	local deadline = os.clock() + PLOT_WAIT_SECONDS
	while PlotService.getPlot(player) == nil and os.clock() < deadline do
		task.wait(1)
	end
	local hours = if DataService.hasPass(player, PASSES.Vip.Pass)
		then Config.Offline.VipCapHours
		else Config.Offline.CapHours
	local feeds = math.floor(math.min(away, hours * 3600) / FEEDER.EverySeconds)
	FeedService.autoFeed(player, FEEDER.FoodId, feeds)
end

function PassService.init()
	DataService.ProfileLoaded:Connect(function(player: Player, data: Types.PlayerData)
		task.defer(onLoaded, player, data.lastOnline)
	end)
	MarketplaceService.PromptGamePassPurchaseFinished:Connect(
		function(player: Player, passId: number, purchased: boolean)
			if not purchased then
				return
			end
			for id, def in PASSES.Passes do
				if def.passId == passId and passId > 0 then
					PassService.set(player, id, true)
					PurchaseService.Bought:Fire(player, id, def.robux)
					Net.fire(player, "Toast", { text = `{def.name} unlocked. Thank you!` })
					dailyGifts(player)
				end
			end
		end
	)
	Net.on("BuyPass", {
		rate = PASSES.Rate,
		burst = PASSES.Burst,
		validate = function(payload: unknown): boolean
			if typeof(payload) ~= "table" then
				return false
			end
			local id = (payload :: any).id
			return typeof(id) == "string" and PASSES.Passes[id] ~= nil
		end,
	}, function(player: Player, payload: { id: string })
		local def = PASSES.Passes[payload.id]
		if DataService.hasPass(player, payload.id) then
			Net.fire(player, "Toast", { text = "You already own that." })
		elseif def.passId <= 0 then
			Net.fire(player, "Toast", { text = "That pass isn't available yet." })
		else
			MarketplaceService:PromptGamePassPurchase(player, def.passId)
		end
	end)
end

function PassService.start()
	task.spawn(function()
		while true do
			task.wait(PASSES.DailyCheckSeconds)
			for _, player in Players:GetPlayers() do
				dailyGifts(player)
			end
		end
	end)
	while true do
		task.wait(FEEDER.EverySeconds)
		for _, player in Players:GetPlayers() do
			if DataService.hasPass(player, "AutoFeeder") then
				FeedService.autoFeed(player, FEEDER.FoodId, 1)
			end
		end
	end
end

return PassService
