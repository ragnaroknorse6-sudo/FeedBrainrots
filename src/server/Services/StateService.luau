--!strict
-- Sends each player the parts of their own data the client needs, and
-- nothing else (step 7.1c). The profile itself never leaves the server.
--
--   Player attributes: Cash, CashPerSec, Rebirths. They replicate on their
--   own and the HUD can watch them without any remote traffic.
--   StateDelta remote: everything in Types.ClientState. The full state is
--   sent once when the profile loads; after that only changed keys.
--
-- After a service changes saved data, it calls StateService.markDirty(player,
-- key). Keys marked in the same frame go out together in one StateDelta.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)

type PlayerData = Types.PlayerData
type ClientStateKey = Types.ClientStateKey
type StateDelta = Types.StateDelta

local ATTR_CASH = "Cash"
local ATTR_GEMS = "Gems"
local ATTR_TOKENS = Config.Defence.TokensAttribute
local ATTR_TROPHIES = Config.Trophies.Attribute
local ATTR_TRAIL = "Trail"
local ATTR_POINTS = Config.Speed.PointsAttribute
local ATTR_TIER = Config.Speed.TierAttribute
local ATTR_CASH_PER_SEC = "CashPerSec"
local ATTR_REBIRTHS = "Rebirths"

-- How each ClientState key is read from the profile. Only these fields
-- ever reach the client.
local BUILDERS: { [ClientStateKey]: (data: PlayerData) -> any } = {
	creatures = function(data)
		return data.creatures
	end,
	stash = function(data)
		return data.stash
	end,
	capsules = function(data)
		local views: { Types.CapsuleView } = {}
		for _, record in data.capsules do
			table.insert(views, {
				uid = record.uid,
				aura = (Config.Pop.AuraStyles :: { [string]: string })[record.rarity],
			})
		end
		return views
	end,
	foods = function(data)
		return data.foods
	end,
	quests = function(data)
		return { daily = data.quests.daily.list, weekly = data.quests.weekly.list }
	end,
	settings = function(data)
		return data.settings
	end,
	index = function(data)
		return { discovered = data.discovered, rewards = data.indexRewards }
	end,
	spins = function(data)
		return { count = data.playtime.spins, bankSeconds = data.playtime.spinBankSeconds }
	end,
	boosts = function(data)
		return data.boosts
	end,
	login = function(data)
		return data.login
	end,
	offline = function(data)
		return data.offline
	end,
	rebirthJobs = function(data)
		return data.rebirthJobs
	end,
	mastery = function(data)
		return data.mastery
	end,
	expeditions = function(data)
		return data.expeditions
	end,
	orders = function(data)
		return data.orders
	end,
	tutorialStep = function(data)
		return data.flags.tutorialStep
	end,
	passes = function(data)
		return data.passes
	end,
	owned = function(data)
		return data.owned
	end,
	cosmetics = function(data)
		return data.cosmetics
	end,
}

local StateService = {}

local dirty: { [Player]: { [ClientStateKey]: true } } = {}

local function flush(player: Player)
	local keys = dirty[player]
	dirty[player] = nil
	if keys == nil or player.Parent ~= Players then
		return
	end
	local data = DataService.getData(player)
	if data == nil then
		return
	end
	local delta: StateDelta = {}
	for key in keys do
		delta[key] = BUILDERS[key](data)
	end
	Net.fire(player, "StateDelta", delta)
end

-- Queues `key` to be sent to `player`. Several calls in one frame send one
-- message. Does nothing if the player's data isn't loaded.
function StateService.markDirty(player: Player, key: ClientStateKey)
	if BUILDERS[key] == nil then
		error(`[StateService] unknown ClientState key "{key}"`, 2)
	end
	if not DataService.isLoaded(player) then
		return
	end
	local keys = dirty[player]
	if keys == nil then
		keys = {}
		dirty[player] = keys
		task.defer(flush, player)
	end
	keys[key] = true
end

-- Sets the CashPerSec attribute. The income step computes the value.
function StateService.setCashPerSec(player: Player, cashPerSec: number)
	if cashPerSec >= 0 and cashPerSec < math.huge then
		player:SetAttribute(ATTR_CASH_PER_SEC, cashPerSec)
	end
end

-- Re-reads Rebirths from the profile into its attribute.
function StateService.syncRebirths(player: Player)
	local data = DataService.getData(player)
	if data then
		player:SetAttribute(ATTR_REBIRTHS, data.rebirths)
	end
end

local function onProfileLoaded(player: Player, data: PlayerData)
	player:SetAttribute(ATTR_CASH, data.cash)
	player:SetAttribute(ATTR_GEMS, data.gems)
	player:SetAttribute(ATTR_TOKENS, data.tearTokens)
	player:SetAttribute(ATTR_TROPHIES, data.trophies)
	player:SetAttribute(ATTR_POINTS, data.speedPoints)
	player:SetAttribute(ATTR_TIER, data.speedTier)
	player:SetAttribute(ATTR_TRAIL, data.cosmetics.trail) -- every client draws it
	player:SetAttribute(ATTR_CASH_PER_SEC, 0)
	player:SetAttribute(ATTR_REBIRTHS, data.rebirths)

	-- The full ClientState, built field by field: never the whole profile.
	local state: StateDelta = {}
	for key, build in BUILDERS do
		state[key] = build(data)
	end
	dirty[player] = nil
	Net.fire(player, "StateDelta", state)
end

local function onCashChanged(player: Player, cash: number)
	player:SetAttribute(ATTR_CASH, cash)
end

local function onGemsChanged(player: Player, gems: number)
	player:SetAttribute(ATTR_GEMS, gems)
end

function StateService.init()
	-- Connected in init so no profile load can be missed.
	DataService.ProfileLoaded:Connect(onProfileLoaded)
	DataService.CashChanged:Connect(onCashChanged)
	DataService.GemsChanged:Connect(onGemsChanged)
	DataService.TearTokensChanged:Connect(function(player: Player, tokens: number)
		player:SetAttribute(ATTR_TOKENS, tokens)
	end)
	DataService.TrophiesChanged:Connect(function(player: Player, trophies: number)
		player:SetAttribute(ATTR_TROPHIES, trophies)
	end)
	DataService.BoostsChanged:Connect(function(player: Player)
		StateService.markDirty(player, "boosts")
	end)
	DataService.SpeedChanged:Connect(function(player: Player)
		local data = DataService.getData(player)
		if data then
			player:SetAttribute(ATTR_POINTS, data.speedPoints)
			player:SetAttribute(ATTR_TIER, data.speedTier)
		end
	end)
	DataService.CosmeticChanged:Connect(function(player: Player, slot: string, id: string)
		if slot == Config.Cosmetics.TrailSlot then
			player:SetAttribute(ATTR_TRAIL, id)
		end
		StateService.markDirty(player, "cosmetics")
	end)
	DataService.ItemGranted:Connect(function(player: Player)
		StateService.markDirty(player, "owned")
	end)
	DataService.ItemRemoved:Connect(function(player: Player)
		StateService.markDirty(player, "owned")
	end)
end

function StateService.start()
	Players.PlayerRemoving:Connect(function(player)
		dirty[player] = nil
	end)
end

return StateService
