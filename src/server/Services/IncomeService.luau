--!strict
-- Income (steps 2.8a, 2.8b). Once a tick every base earns its creatures' cash
-- per second into pending cash, shown to all by the plot's PendingCash
-- attribute (the sign is drawn on the client). The owner touching the collect
-- pad moves it into their cash. No remote is sent per tick.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local Income = require(ReplicatedStorage.Shared.Math.Income)
local Net = require(ReplicatedStorage.Shared.Net)
local Trove = require(ReplicatedStorage.Shared.Util.Trove)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)
local PlotService = require(ServerScriptService.Server.Services.PlotService)
local QuestEvents = require(ServerScriptService.Server.Services.QuestEvents)
local StateService = require(ServerScriptService.Server.Services.StateService)

local INCOME = Config.Income

local TABLES: Income.Tables = {
	creatures = Config.Creatures :: any,
	growth = Config.Growth :: any,
	mutations = Config.Mutations :: any,
	rebirths = Config.Rebirths :: any,
	passMult = INCOME.PassMult,
}

local IncomeService = {}

local troves: { [Player]: Trove.Trove } = {}
local collectedAt: { [Player]: number } = {}

-- Cash per second from the player's creatures, without temporary boosts.
-- Login rewards and offline cash are priced from this.
function IncomeService.baseRate(data: Types.PlayerData): number
	return Income.total(data.creatures, data.rebirths, TABLES)
end

local function tick()
	for _, player in Players:GetPlayers() do
		local data = DataService.getData(player)
		local plot = PlotService.getPlot(player)
		if data == nil or plot == nil then
			continue
		end
		local perSec = IncomeService.baseRate(data)
		if (data.boosts[INCOME.BoostKey] or 0) > os.time() then
			perSec *= INCOME.BoostMult
		end
		StateService.setCashPerSec(player, perSec)
		local total = DataService.addPendingCash(player, perSec * INCOME.TickSeconds)
		plot:SetAttribute(INCOME.PendingAttribute, total)
	end
end

local function collect(player: Player, plot: Model, pad: BasePart)
	local now = os.clock()
	if now - (collectedAt[player] or -math.huge) < INCOME.CollectCooldown then
		return
	end
	local amount = DataService.collectPendingCash(player)
	if amount <= 0 then
		return
	end
	collectedAt[player] = now
	QuestEvents.report(player, "Collect", 1)
	plot:SetAttribute(INCOME.PendingAttribute, 0)
	Net.fire(player, "Fx", { kind = "Collect", amount = amount, position = pad.Position })
end

-- Only the owner's living character collects.
local function watchPad(player: Player, plot: Model)
	local found = plot:FindFirstChild(INCOME.PadName, true)
	if found == nil then
		warn(`[IncomeService] {plot.Name} has no {INCOME.PadName}`)
		return
	end
	local old = troves[player]
	if old then
		old:Destroy()
	end
	local trove = Trove.new()
	troves[player] = trove

	local parts = found:GetDescendants()
	table.insert(parts, found)
	for _, part in parts do
		if not part:IsA("BasePart") then
			continue
		end
		part.CanTouch = true
		trove:Connect(part.Touched, function(hit: BasePart)
			local character = player.Character
			if character == nil or not hit:IsDescendantOf(character) then
				return
			end
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			if humanoid and humanoid.Health > 0 then
				collect(player, plot, part)
			end
		end)
	end
end

function IncomeService.init()
	PlotService.PlotAdded:Connect(watchPad)
	Players.PlayerRemoving:Connect(function(player: Player)
		collectedAt[player] = nil
		local trove = troves[player]
		troves[player] = nil
		if trove then
			trove:Destroy()
		end
	end)
end

function IncomeService.start()
	while true do
		task.wait(INCOME.TickSeconds)
		tick()
	end
end

return IncomeService
