--!strict
-- Jetpack fuel and ownership (step J1). The client moves the character (Server
-- Authority is off) but cannot fly without a jetpack it owns: the server
-- decides the player's tier, simulates the fuel, and switches thrust off when
-- the tank is empty. Only owners can start a burn.
--
-- Replicated state: player attributes JetpackTier and JetpackFuel, and the
-- character attribute JetpackOn while thrusting. The client reads them.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local Inventory = require(ReplicatedStorage.Shared.Math.Inventory)
local Net = require(ReplicatedStorage.Shared.Net)
local DataService = require(ServerScriptService.Server.Services.DataService)

local JETPACK = Config.Jetpack
local FLYING = Config.Drop.FlyingAttribute
local FUEL_EPSILON = 0.02 -- fuel changes smaller than this aren't sent

type State = { on: boolean, fuel: number, sent: number, tier: number }

local JetpackService = {}

local states: { [Player]: State } = {}

-- The jetpack the player flies: its index in Config.Jetpack.Items, or 0. The
-- one they equipped, or the best they own if they never chose.
function JetpackService.tierOf(player: Player): number
	local data = DataService.getData(player)
	if data == nil then
		return 0
	end
	return Inventory.jetpackTier(JETPACK.Items, function(id: string): boolean
		return DataService.owns(player, id)
	end, data.cosmetics.jetpack)
end

local function humanoidOf(player: Player): Humanoid?
	local character = player.Character
	local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
	if humanoid and humanoid.Health > 0 then
		return humanoid
	end
	return nil
end

local function setOn(player: Player, state: State, on: boolean)
	state.on = on
	local character = player.Character
	if character then
		character:SetAttribute(JETPACK.ActiveAttribute, if on then true else nil)
	end
end

local function publish(player: Player, state: State, force: boolean)
	if force or math.abs(state.fuel - state.sent) >= FUEL_EPSILON then
		state.sent = state.fuel
		player:SetAttribute(JETPACK.FuelAttribute, state.fuel)
	end
end

local function syncTier(player: Player)
	local state = states[player]
	if state == nil then
		return
	end
	local tier = JetpackService.tierOf(player)
	state.tier = tier
	player:SetAttribute(JETPACK.TierAttribute, tier)
	if tier == 0 and state.on then
		setOn(player, state, false)
	end
end

local function onToggle(player: Player, wantsOn: boolean)
	local state = states[player]
	if state == nil then
		return
	end
	if not wantsOn then
		setOn(player, state, false)
		return
	end
	local humanoid = humanoidOf(player)
	local character = player.Character
	if
		humanoid == nil
		or character == nil
		or character:GetAttribute(FLYING) ~= nil
		or JetpackService.tierOf(player) == 0
		or state.fuel < JETPACK.MinFuelToStart
	then
		return
	end
	setOn(player, state, true)
end

local function step(dt: number)
	for player, state in states do
		if state.on then
			local def = JETPACK.Items[state.tier]
			local humanoid = humanoidOf(player)
			if def == nil or humanoid == nil then
				setOn(player, state, false)
			else
				state.fuel = math.max(0, state.fuel - dt / def.fuelSeconds)
				if state.fuel <= 0 then
					setOn(player, state, false)
				end
			end
		else
			local humanoid = humanoidOf(player)
			if humanoid and humanoid.FloorMaterial ~= Enum.Material.Air and state.fuel < 1 then
				state.fuel = math.min(1, state.fuel + dt / JETPACK.RefuelSeconds)
			end
		end
		publish(player, state, state.fuel <= 0 or state.fuel >= 1)
	end
end

-- A meal (Config.Eat): `amount` of a full tank.
function JetpackService.addFuel(player: Player, amount: number)
	local state = states[player]
	if state then
		state.fuel = math.min(1, state.fuel + amount)
		publish(player, state, true)
	end
end

function JetpackService.init()
	DataService.ProfileLoaded:Connect(function(player: Player)
		local state: State = { on = false, fuel = 1, sent = 1, tier = 0 }
		states[player] = state
		syncTier(player)
		publish(player, state, true)
		player.CharacterAdded:Connect(function()
			state.on = false
		end)
	end)
	DataService.ItemGranted:Connect(function(player: Player, id: string)
		-- A new jetpack better than the one in use is put on, as before.
		for tier, item in JETPACK.Items do
			if item.id == id and tier > JetpackService.tierOf(player) then
				DataService.setCosmetic(player, JETPACK.EquipSlot, id)
			end
		end
		syncTier(player)
	end)
	DataService.ItemRemoved:Connect(syncTier)
	DataService.CosmeticChanged:Connect(function(player: Player, slot: string)
		if slot == JETPACK.EquipSlot then
			syncTier(player)
		end
	end)
	Players.PlayerRemoving:Connect(function(player: Player)
		states[player] = nil
	end)
	Net.on("Jetpack", {
		rate = JETPACK.Rate,
		burst = JETPACK.Burst,
		validate = function(payload: unknown): boolean
			return typeof(payload) == "boolean"
		end,
	}, onToggle)
end

function JetpackService.start()
	while true do
		task.wait(JETPACK.TickSeconds)
		step(JETPACK.TickSeconds)
	end
end

return JetpackService
