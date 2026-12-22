--!strict
-- Rebirth (step 2.13a). At a cash goal the player gives up cash, creatures and
-- upgrades for a permanent income multiplier, extra slots, a base skin or a
-- title (Config.Rebirths). The client sends only the intent; the server checks
-- the cash and does the reset in one step through DataService.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Signal = require(ReplicatedStorage.Shared.Util.Signal)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)
local PlotService = require(ServerScriptService.Server.Services.PlotService)
local SpeedService = require(ServerScriptService.Server.Services.SpeedService)
local StateService = require(ServerScriptService.Server.Services.StateService)

local FX = Config.RebirthFx

local RebirthService = {}

-- Fires (player, rebirths) after a rebirth.
RebirthService.Rebirthed = Signal.new() :: Signal.Signal<Player, number>

function RebirthService.tryRebirth(player: Player, from: number): boolean
	local data = DataService.getData(player)
	-- `from` no longer matching means this is a repeat of a message already done.
	if data == nil or data.rebirths ~= from or PlotService.getPlot(player) == nil then
		return false
	end
	local row = Config.Rebirths[data.rebirths + 1]
	if row == nil then
		Net.fire(player, "Toast", { text = FX.Panel.MaxText })
		return false
	end
	if data.cash < row.cash then
		Net.fire(player, "Toast", { text = "Not enough Cash to rebirth." })
		return false
	end
	-- A thief mid-carry holds a creature this would delete.
	if PlotService.hasLockedCreature(player) then
		Net.fire(player, "Toast", { text = "Get your stolen creature back first!" })
		return false
	end
	if not DataService.rebirth(player) then
		return false
	end
	PlotService.resetForRebirth(player)
	StateService.syncRebirths(player)
	StateService.markDirty(player, "owned") -- lock time tiers were reset
	SpeedService.refresh(player)
	if row.creatureId and row.creatureId ~= "" then
		PlotService.addCreature(player, row.creatureId)
	end
	Net.fire(player, "Toast", {
		text = `Rebirth {data.rebirths}! You now earn {row.incomeMult}x income.`,
	})
	RebirthService.Rebirthed:Fire(player, data.rebirths)
	task.spawn(DataService.saveNow, player) -- too big a change to wait for the autosave
	return true
end

local function isIntent(payload: unknown): boolean
	if typeof(payload) ~= "table" then
		return false
	end
	local from = (payload :: { [string]: unknown }).from
	return typeof(from) == "number" and from >= 0 and from % 1 == 0
end

function RebirthService.init()
	for index, row in Config.Rebirths do
		local id = row.creatureId
		assert(
			id == nil or id == "" or Config.Creatures[id],
			`[RebirthService] row {index} has an unknown creature "{id}"`
		)
	end
	Net.on("Rebirth", {
		rate = FX.Rate,
		burst = FX.Burst,
		validate = isIntent,
	}, function(player: Player, payload: Types.RebirthPayload)
		RebirthService.tryRebirth(player, payload.from)
	end)
end

return RebirthService
