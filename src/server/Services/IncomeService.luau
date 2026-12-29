--!strict
-- Income (steps 2.8a, 2.8b). Once a tick every base earns its creatures' cash
-- per second into pending cash, shown to all by the plot's PendingCash
-- attribute (the sign is drawn on the client). The owner touching the collect
-- pad moves it into their cash. No remote is sent per tick.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Income = require(ReplicatedStorage.Shared.Math.Income)
local Meal = require(ReplicatedStorage.Shared.Math.Meal)
local Net = require(ReplicatedStorage.Shared.Net)
local Star = require(ReplicatedStorage.Shared.Math.Star)
local Teams = require(ReplicatedStorage.Shared.Math.Teams)
local Trove = require(ReplicatedStorage.Shared.Util.Trove)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)
local HypeService = require(ServerScriptService.Server.Services.HypeService)
local PlotService = require(ServerScriptService.Server.Services.PlotService)
local QuestEvents = require(ServerScriptService.Server.Services.QuestEvents)
local StateService = require(ServerScriptService.Server.Services.StateService)

local INCOME = Config.Income
local PASSES = Config.Passes
local TEAMS = Config.Teams

local TABLES: Income.Tables = {
	creatures = Config.Creatures :: any,
	growth = Config.Growth :: any,
	mutations = Config.Mutations :: any,
	foods = Config.Foods :: any,
	foodCap = Config.Feed.FoodMutationCap,
	rebirths = Config.Rebirths :: any,
	passMult = 1, -- passes are applied to the total, in baseRate
}

-- With meals and the Creature of the Hour: only for income earned while playing.
local LIVE_TABLES = table.clone(TABLES)
LIVE_TABLES.mealMult = function(record: Types.CreatureRecord): number
	return Meal.incomeMult(record) * Star.mult(record.id, Workspace:GetServerTimeNow())
end

local IncomeService = {}

local troves: { [Player]: Trove.Trove } = {}
local collectedAt: { [Player]: number } = {}
local autoCollectedAt: { [Player]: number } = {}
local teamCounts: { [Player]: { [string]: number } } = {}

local function passMult(data: Types.PlayerData): number
	local mult = 1
	for id, def in PASSES.Passes do
		if def.incomeMult and data.passes[id] then
			mult *= def.incomeMult
		end
	end
	return mult
end

-- Premium and friends in the server (5.5b, 6.6d): only while playing.
local function liveMult(player: Player): number
	local mult = if player.MembershipType == Enum.MembershipType.Premium
		then PASSES.Premium.IncomeMult
		else 1
	local friends = player:GetAttribute(Config.Social.Friends.BoostAttribute)
	return if typeof(friends) == "number" then mult * (1 + friends) else mult
end

-- Tells the player when a team on their base reaches a bigger bonus.
local function watchTeams(player: Player, counts: { [string]: number })
	local before = teamCounts[player]
	teamCounts[player] = counts
	if before == nil then
		return -- just joined
	end
	for _, team in TEAMS.Teams do
		local count = counts[team.id] or 0
		local bonus = Teams.bonus(count)
		if bonus > Teams.bonus(before[team.id] or 0) then
			local percent = math.round(bonus * 100)
			Net.fire(player, "Toast", {
				text = string.format(TEAMS.UpText, team.id, count, #team.members, percent),
			})
		end
	end
end

-- Cash per second from the player's creatures, teams and passes, without temporary
-- boosts or meals.
-- Login rewards and offline cash are priced from this.
function IncomeService.baseRate(data: Types.PlayerData): number
	return Income.total(data.creatures, data.rebirths, TABLES)
		* passMult(data)
		* Teams.mult(data.creatures)
end

-- The same for one creature, on the base or not.
function IncomeService.creatureRate(data: Types.PlayerData, record: Types.CreatureRecord): number
	return Income.creature(record, data.rebirths, TABLES) * passMult(data)
end

local function tick()
	for _, player in Players:GetPlayers() do
		local data = DataService.getData(player)
		local plot = PlotService.getPlot(player)
		if data == nil or plot == nil then
			continue
		end
		local live = liveMult(player)
		watchTeams(player, Teams.counts(data.creatures))
		local bonus = passMult(data) * live * Teams.mult(data.creatures)
		local perSec = Income.total(data.creatures, data.rebirths, LIVE_TABLES) * bonus
		player:SetAttribute(PASSES.BonusAttribute, bonus)
		if (data.boosts[INCOME.BoostKey] or 0) > os.time() then
			perSec *= INCOME.BoostMult
		end
		perSec *= HypeService.incomeMult(player)
		StateService.setCashPerSec(player, perSec)
		local total = DataService.addPendingCash(player, perSec * INCOME.TickSeconds)
		if data.passes.AutoCollect then
			local now = os.clock()
			if now - (autoCollectedAt[player] or 0) >= PASSES.AutoCollectSeconds then
				autoCollectedAt[player] = now
				local amount = DataService.collectPendingCash(player)
				if amount > 0 then
					HypeService.collected(player, amount, true)
					QuestEvents.report(player, "Collect", 1)
				end
				total = 0
			end
		end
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
	amount += HypeService.collected(player, amount)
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
		autoCollectedAt[player] = nil
		teamCounts[player] = nil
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
