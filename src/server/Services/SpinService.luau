--!strict
-- The spin wheel (step 6.3c). An hour of play earns a free spin; an Extra Spin
-- is a Robux product. The server rolls the slice, pays it at once and tells the
-- client only where to land, so leaving mid-spin loses nothing.
--
-- An Extra Spin is a paid random item: it is refused to players whose policy
-- restricts those, and to everyone whose policy can't be read. Free spins are
-- for all. The odds are on the panel (Config.Spin).

local Players = game:GetService("Players")
local PolicyService = game:GetService("PolicyService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Spin = require(ReplicatedStorage.Shared.Math.Spin)
local DataService = require(ServerScriptService.Server.Services.DataService)
local PurchaseService = require(ServerScriptService.Server.Services.PurchaseService)
local QuestEvents = require(ServerScriptService.Server.Services.QuestEvents)
local RewardService = require(ServerScriptService.Server.Services.RewardService)
local StateService = require(ServerScriptService.Server.Services.StateService)

local SPIN = Config.Spin

local SpinService = {}

local random = Random.new()
local spunAt: { [Player]: number } = {}

-- Yields.
local function readPolicy(player: Player)
	local ok, info = pcall(function()
		return PolicyService:GetPolicyInfoForPlayerAsync(player)
	end)
	local allowed = ok and info.ArePaidRandomItemsRestricted == false
	if player.Parent == Players then
		player:SetAttribute(SPIN.PaidAttribute, allowed)
	end
end

-- Any slice may come up, so every one must fit before the spin is used.
local function blocked(player: Player): string?
	for _, slice in SPIN.Slices do
		local reason = RewardService.blocked(player, slice.reward)
		if reason then
			return reason
		end
	end
	return nil
end

function SpinService.spin(player: Player): boolean
	local now = os.clock()
	if now - (spunAt[player] or -math.huge) < SPIN.SpinSeconds then
		return false
	end
	local data = DataService.getData(player)
	if data == nil or data.playtime.spins < 1 then
		return false
	end
	local reason = blocked(player)
	if reason then
		Net.fire(player, "Toast", { text = reason })
		return false
	end
	if not DataService.takeSpin(player) then
		return false
	end
	spunAt[player] = now
	local index = Spin.pick(SPIN.Slices, random:NextNumber())
	local text = RewardService.grant(player, SPIN.Slices[index].reward)
	Net.fire(player, "SpinResult", { index = index, text = text })
	StateService.markDirty(player, "spins")
	QuestEvents.report(player, "Spin", 1)
	return true
end

local function addTime(player: Player, seconds: number)
	if DataService.addSpinTime(player, seconds) > 0 then
		StateService.markDirty(player, "spins")
		Net.fire(player, "Toast", { text = "You earned a free spin!" })
	end
end

-- Studio only (DebugService): as if the player had played for one more spin.
function SpinService.debugEarn(player: Player)
	addTime(player, SPIN.SecondsPerFreeSpin)
end

function SpinService.init()
	PurchaseService.registerConsumable("ExtraSpin", {
		canUse = function(player)
			return player:GetAttribute(SPIN.PaidAttribute) == true
		end,
		apply = function(player)
			local ok = DataService.addSpins(player, 1)
			if ok then
				StateService.markDirty(player, "spins")
			end
			return ok
		end,
	})
	Net.on("Spin", {
		rate = SPIN.Rate,
		burst = SPIN.Burst,
		validate = function(payload: unknown): boolean
			return typeof(payload) == "table"
		end,
	}, function(player: Player)
		SpinService.spin(player)
	end)
	Players.PlayerRemoving:Connect(function(player: Player)
		spunAt[player] = nil
	end)
end

function SpinService.start()
	Players.PlayerAdded:Connect(readPolicy)
	for _, player in Players:GetPlayers() do
		task.spawn(readPolicy, player)
	end
	while true do
		task.wait(SPIN.TickSeconds)
		for _, player in Players:GetPlayers() do
			addTime(player, SPIN.TickSeconds)
		end
	end
end

return SpinService
