--!strict
-- Duels, the creature battles (docs/DUEL_PLAN.md). It finds the arenas (DU3)
-- and runs matches (DU4): for now 1v1 against a practice dummy, started from
-- the debug panel. Clients only send which power or creature they pick
-- (DuelCommand); server/Duel/Battle decides if it happens. Matchmaking,
-- selection and locking creatures come in DU5 and DU6.
--
-- Every match ends in `finish`, whatever ended it.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Duel = require(ReplicatedStorage.Shared.Math.Duel)
local DuelIsland = require(ReplicatedStorage.Shared.Util.DuelIsland)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local Battle = require(ServerScriptService.Server.Duel.Battle)
local Dummy = require(ServerScriptService.Server.Duel.Dummy)
local Stage = require(ServerScriptService.Server.Duel.Stage)
local DataService = require(ServerScriptService.Server.Services.DataService)
local EventService = require(ServerScriptService.Server.Services.EventService)

type CreatureRecord = Types.CreatureRecord
type Fighter = Types.DuelFighter
type Match = {
	player: Player, -- side A, on the blue podium
	battle: Battle.Battle,
	records: { [Battle.SideId]: { CreatureRecord } }, -- same order as the fighters
	island: DuelIsland.Island?,
	stage: Stage.Stage,
	fights: boolean, -- the dummy hits back
	thinkAt: number,
	sentAt: number,
	sentVersion: number,
}

local DUEL = Config.Duel
local SOLO = DUEL.Solo
local PRACTICE = DUEL.Practice
local COLOURS: { [Battle.SideId]: DuelIsland.SideId } = { A = "Blue", B = "Red" }
local OUTCOMES: { [string]: Types.DuelOutcome } = { A = "Win", B = "Loss", Draw = "Draw" }

local islands: { DuelIsland.Island } = {}
local matches: { [Player]: Match } = {}
local rng = Random.new()

local DuelService = {}

-- The arenas a match can be played on.
function DuelService.islands(): { DuelIsland.Island }
	return islands
end

local function freeIsland(): DuelIsland.Island?
	for _, island in islands do
		local busy = false
		for _, match in matches do
			busy = busy or match.island == island
		end
		if not busy then
			return island
		end
	end
	return nil
end

local function send(match: Match, now: number)
	match.sentAt = now
	match.sentVersion = match.battle.version
	local payload: Types.DuelStatePayload = {
		on = match.battle.outcome == nil,
		endsAt = match.battle.endsAt,
		me = match.battle:view("A", true),
		them = match.battle:view("B", false),
		outcome = if match.battle.outcome then OUTCOMES[match.battle.outcome] else nil,
	}
	Net.fire(match.player, "DuelState", payload)
end

-- Shows what changed: the creatures standing on the floor, and the client's HUD.
local function refresh(match: Match, now: number)
	if match.sentVersion == match.battle.version and now - match.sentAt < DUEL.SyncSeconds then
		return
	end
	for side, records in match.records do
		match.stage:show(COLOURS[side], records[match.battle.sides[side].active])
	end
	send(match, now)
end

-- The one way a match ends: won, stopped, left or broken. Safe to call twice.
local function finish(match: Match)
	if matches[match.player] ~= match then
		return
	end
	matches[match.player] = nil
	match.stage:Destroy()
	if match.player.Parent == nil then
		return
	elseif match.battle.outcome then
		send(match, Workspace:GetServerTimeNow())
	else
		Net.fire(match.player, "DuelState", { on = false } :: Types.DuelStatePayload)
	end
end

local function run(match: Match)
	while matches[match.player] == match do
		local now = Workspace:GetServerTimeNow()
		if match.fights and now >= match.thinkAt then
			match.thinkAt = now + rng:NextNumber(PRACTICE.ThinkMin, PRACTICE.ThinkMax)
			local move = Dummy.choose(match.battle, "B", now, PRACTICE.BasicShare, rng)
			if move then
				match.battle:act("B", move, now)
			end
		end
		if match.battle:step(now) then
			finish(match)
			return
		end
		refresh(match, now)
		task.wait(DUEL.StepSeconds)
	end
end

-- The player's first creatures, by slot. A small collection is filled up with
-- loaned ones, so practice always works.
local function practiceTeam(player: Player): { CreatureRecord }?
	local data = DataService.getData(player)
	if data == nil then
		return nil
	end
	local owned = table.clone(data.creatures)
	table.sort(owned, function(a, b)
		return a.slot < b.slot
	end)
	local team: { CreatureRecord } = {}
	for i = 1, SOLO.TeamSize do
		team[i] = owned[i]
			or { uid = `loan{i}`, id = PRACTICE.Loans[i], level = 1, xp = 0, slot = 0 }
	end
	return team
end

local function fightersOf(records: { CreatureRecord }): { Fighter }?
	local list: { Fighter } = {}
	for i, record in records do
		local fighter = Duel.newFighter(record)
		if fighter == nil then
			return nil
		end
		list[i] = fighter
	end
	return list
end

-- A 1v1 against a dummy with the same team in reverse order, so it is even.
-- Nothing is saved. `fights` false: it only stands there. False if it can't
-- start: already in a match, no data yet, or every arena busy.
function DuelService.startPractice(player: Player, fights: boolean, seconds: number?): boolean
	local own = practiceTeam(player)
	if own == nil or matches[player] then
		return false
	end
	local island = freeIsland()
	if island == nil and #islands > 0 then
		return false
	end
	local other: { CreatureRecord } = {}
	for i, record in own do
		local copy = table.clone(record)
		copy.uid = `dummy{i}`
		other[#own + 1 - i] = copy
	end
	local a, b = fightersOf(own), fightersOf(other)
	if a == nil or b == nil then
		return false
	end
	local now = Workspace:GetServerTimeNow()
	local match: Match = {
		player = player,
		battle = Battle.new(a, b, EventService.current(), now, seconds),
		records = { A = own, B = other },
		island = island,
		stage = Stage.new(island),
		fights = fights,
		thinkAt = now + PRACTICE.ThinkMax,
		sentAt = 0,
		sentVersion = 0,
	}
	matches[player] = match
	task.spawn(function()
		local ok, problem = pcall(run, match)
		if not ok then
			warn(`[DuelService] match stopped: {problem}`)
		end
		finish(match)
	end)
	return true
end

function DuelService.stopPractice(player: Player)
	local match = matches[player]
	if match then
		finish(match)
	end
end

local function isCommand(payload: unknown): boolean
	if typeof(payload) ~= "table" then
		return false
	end
	local command = payload :: { [unknown]: unknown }
	local index = command.index
	return (command.kind == "Power" or command.kind == "Swap")
		and typeof(index) == "number"
		and index % 1 == 0
		and index >= 1
		and index <= DUEL.Command.MaxIndex
end

function DuelService.init()
	Net.on("DuelCommand", {
		rate = DUEL.Command.Rate,
		burst = DUEL.Command.Burst,
		validate = isCommand,
	}, function(player: Player, command: Types.DuelCommandPayload)
		local match = matches[player]
		if match then
			local now = Workspace:GetServerTimeNow()
			if match.battle:act("A", command, now) then
				refresh(match, now)
			end
		end
	end)
	Players.PlayerRemoving:Connect(DuelService.stopPractice)
end

function DuelService.start()
	for _, model in DuelIsland.models() do
		local island, missing = DuelIsland.read(model)
		if island then
			table.insert(islands, island)
		else
			warn(`[DuelService] {model:GetFullName()} lacks {table.concat(missing, ", ")}`)
		end
	end
	if #islands == 0 then
		warn("[DuelService] no usable duel arena in this place: battles show no creatures")
	end
end

return DuelService
