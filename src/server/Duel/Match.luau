--!strict
-- One arena match from the podiums to the result: the players stand on their
-- podiums and pick three creatures in order, a countdown, the fight
-- (server/Duel/Battle), then the result and the way back. Side B may be a bot.
--
-- It moves players and sends them what they may know. Who meets whom, and what a
-- result is worth, is DuelService's; it gets `hooks.over` exactly once.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local Collection = require(ReplicatedStorage.Shared.Math.Collection)
local Config = require(ReplicatedStorage.Shared.Config)
local Duel = require(ReplicatedStorage.Shared.Math.Duel)
local DuelIsland = require(ReplicatedStorage.Shared.Util.DuelIsland)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local Battle = require(script.Parent.Battle)
local Dummy = require(script.Parent.Dummy)
local Stage = require(script.Parent.Stage)
local DataService = require(ServerScriptService.Server.Services.DataService)
local PlotService = require(ServerScriptService.Server.Services.PlotService)
local SpeedService = require(ServerScriptService.Server.Services.SpeedService)

type CreatureRecord = Types.CreatureRecord
type SideId = Battle.SideId

local ARENA = Config.Arena
local FLOW = ARENA.Flow
local TEAM = ARENA.Match.TeamSize
local BOT = ARENA.Bot
local LOAN = "loan"

export type Seat = {
	player: Player?, -- nil: the bot
	name: string,
	options: { Types.DuelOption },
	records: { [string]: CreatureRecord }, -- every option, by uid
	team: { CreatureRecord }?, -- once picked
	home: CFrame?, -- where they were before
	lastInput: number,
}
export type Finish = {
	outcome: Duel.Result?, -- nil: called off
	quitter: SideId?, -- gave up, left or did nothing
	reason: string?,
	idle: boolean?,
	noPick: { SideId }?, -- called off because of these
}
export type Setup = {
	mode: Types.DuelMode,
	island: DuelIsland.Island?,
	a: Player,
	b: Player?,
	tier: number,
	maxOrder: { [SideId]: number }?, -- ranked: the rarity limit of each
	event: string?,
	practice: ("fight" | "idle")?, -- the bot's behaviour
	seconds: number?,
	over: (match: any, finish: Finish) -> { [SideId]: Types.DuelStatePayload }?,
}

local Match = {}
Match.__index = Match

type Data = {
	setup: Setup,
	seats: { [SideId]: Seat },
	stage: "Pick" | "Countdown" | "Fight" | "Over" | "Closed",
	endsAt: number,
	battle: Battle.Battle?,
	show: Stage.Stage,
	dummy: Dummy.Dummy?,
	locked: { string },
	sentAt: number,
	sentVersion: number,
	quit: Finish?,
}
export type Match = typeof(setmetatable({} :: Data, Match))

local SIDES: { SideId } = { "A", "B" }
local COLOURS: { [SideId]: Types.DuelSide } = { A = "Blue", B = "Red" }

local function clock(): number
	return Workspace:GetServerTimeNow()
end

-- Who can fight --------------------------------------------------------------------

local function orderOf(record: CreatureRecord): number
	return Config.Rarities[Config.Creatures[record.id].rarity].order
end

local function optionOf(record: CreatureRecord, maxOrder: number?): Types.DuelOption?
	local fighter = Duel.newFighter(record, maxOrder)
	if fighter == nil then
		return nil
	end
	return {
		uid = record.uid,
		id = record.id,
		level = record.level,
		maxHp = fighter.maxHp,
		atk = fighter.atk,
		def = fighter.def,
		powers = fighter.powers,
		blocked = nil,
	}
end

-- Studio lends in ranked too, so it can be tested without ten creatures.
local function lends(mode: Types.DuelMode): boolean
	return mode == "Casual" or RunService:IsStudio()
end

-- Whether a player has a whole team that is neither resting nor busy.
function Match.hasTeam(player: Player, mode: Types.DuelMode): boolean
	local data = DataService.getData(player)
	local ready = 0
	for _, record in if data then data.creatures else {} do
		if Duel.restLeft(record, os.time()) <= 0 and not PlotService.isLocked(record.uid) then
			ready += 1
		end
	end
	return ready >= TEAM or lends(mode)
end

-- A player's creatures for the pick screen. Ranked refuses rarities above the
-- rank, unless too few others are ready; then their stats are held down. Casual
-- lends creatures to those with too few.
local function fillSeat(seat: Seat, maxOrder: number?, loans: boolean)
	local data = if seat.player then DataService.getData(seat.player) else nil
	local ready, allowed = 0, 0
	local now = os.time()
	for _, record in if data then data.creatures else {} do
		local option = optionOf(record, maxOrder)
		if option == nil then
			continue
		end
		local rest = Duel.restLeft(record, now)
		if rest > 0 then
			option.blocked = `Resting {math.ceil(rest / 60)} min`
		elseif PlotService.isLocked(record.uid) then
			option.blocked = "Busy"
		else
			ready += 1
			allowed += if maxOrder == nil or orderOf(record) <= maxOrder then 1 else 0
		end
		seat.records[record.uid] = table.clone(record)
		table.insert(seat.options, option)
	end
	if maxOrder and allowed >= TEAM then
		for _, option in seat.options do
			if option.blocked == nil and orderOf(seat.records[option.uid]) > maxOrder then
				option.blocked = "Too rare for your rank"
			end
		end
	end
	if loans then
		local lent = 0
		for i, id in BOT.Loans do
			local has = false
			for _, record in seat.records do
				has = has or record.id == id
			end
			if has or lent >= TEAM - ready then
				continue
			end
			lent += 1
			local record: CreatureRecord = {
				uid = LOAN .. i,
				id = id,
				level = FLOW.LoanLevel,
				xp = 0,
				slot = 0,
			} :: any
			seat.records[record.uid] = record
			table.insert(seat.options, optionOf(record) :: Types.DuelOption)
		end
	end
	table.sort(seat.options, function(x: Types.DuelOption, y: Types.DuelOption): boolean
		if (x.blocked == nil) ~= (y.blocked == nil) then
			return x.blocked == nil
		end
		return x.maxHp > y.maxHp
	end)
end

local function defaultTeam(seat: Seat): { string }
	local uids = {}
	for _, option in seat.options do
		if option.blocked == nil and #uids < TEAM then
			table.insert(uids, option.uid)
		end
	end
	return uids
end

-- Players in the world --------------------------------------------------------------

local function rootOf(player: Player): BasePart?
	local character = player.Character
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	return if root and root:IsA("BasePart") then root else nil
end

local function move(player: Player, to: CFrame)
	local character = player.Character
	if character and rootOf(player) then
		character:PivotTo(to)
		SpeedService.teleported(player)
	end
end
Match.move = move

local function podium(self: Match, side: SideId): CFrame?
	local island = self.setup.island
	return if island
		then island.sides[COLOURS[side]].podium[2].CFrame + Vector3.yAxis * FLOW.SeatHeight
		else nil
end

local function seatPlayer(self: Match, side: SideId)
	local seat = self.seats[side]
	local player, at = seat.player, podium(self, side)
	local root = if player then rootOf(player) else nil
	if player == nil or at == nil or root == nil then
		return
	end
	seat.home = seat.home or root.CFrame
	task.spawn(pcall, player.RequestStreamAroundAsync, player, at.Position)
	move(player, at)
end

-- Holds the players still while they command their creatures.
local function hold(self: Match, on: boolean)
	for side, seat in self.seats do
		local player = seat.player
		local root = if player then rootOf(player) else nil
		if player and root then
			local at = podium(self, side)
			if on and at then
				local character = player.Character :: Model
				local humanoid = character:FindFirstChildOfClass("Humanoid")
				if humanoid then
					humanoid:UnequipTools()
				end
				move(player, at)
			end
			root.Anchored = on
		end
	end
end

local function sendHome(self: Match)
	hold(self, false)
	for _, seat in self.seats do
		if seat.player and seat.home then
			move(seat.player, seat.home)
		end
	end
end

local function lockTeams(self: Match)
	for _, seat in self.seats do
		for _, record in if seat.player then seat.team or {} else {} do
			if string.sub(record.uid, 1, #LOAN) ~= LOAN then
				PlotService.lockCreature(record.uid, true)
				table.insert(self.locked, record.uid)
			end
		end
	end
end

local function unlockTeams(self: Match)
	for _, uid in self.locked do
		PlotService.lockCreature(uid, false)
	end
	table.clear(self.locked)
end

-- Telling clients -------------------------------------------------------------------

function Match.send(self: Match, side: SideId)
	local seat = self.seats[side]
	local player = seat.player
	if player == nil or player.Parent == nil then
		return
	end
	local other = Battle.enemy(side)
	local payload: Types.DuelStatePayload = {
		stage = self.stage,
		mode = self.setup.mode,
		side = COLOURS[side],
		tier = self.setup.tier,
		weather = self.setup.event,
		foe = self.seats[other].name,
		island = if self.setup.island then self.setup.island.model else nil,
		endsAt = self.endsAt,
	}
	local battle = self.battle
	if self.stage == "Pick" then
		payload.options = seat.options
		payload.picked = seat.team ~= nil
	elseif battle then
		payload.me = battle:view(side, seat.name, true)
		payload.them = battle:view(other, self.seats[other].name, false)
		payload.pausedAt = if battle.pausedAt then battle.pausedAt + battle.offset else nil
		payload.bar = battle:barView(side)
		if self.stage == "Fight" then
			payload.endsAt = battle.endsAt + battle.offset
		end
	end
	Net.fire(player, "DuelState", payload)
end

local function sendBoth(self: Match)
	for _, side in SIDES do
		self:send(side)
	end
end

local function scene(self: Match, events: { Types.DuelSceneEvent })
	if #events > 0 then
		local island = self.setup.island
		local payload: Types.DuelScenePayload =
			{ island = if island then island.model else nil, events = events }
		Net.fireAll("DuelScene", payload)
	end
end

local function showActive(self: Match, battle: Battle.Battle)
	for side, seat in self.seats do
		local team = seat.team :: { CreatureRecord }
		self.show:show(COLOURS[side], team[battle.sides[side].active])
	end
end

-- Sends what changed since the last time.
local function refresh(self: Match, battle: Battle.Battle, now: number)
	if self.sentVersion == battle.version and now - self.sentAt < FLOW.SyncSeconds then
		return
	end
	self.sentAt, self.sentVersion = now, battle.version
	showActive(self, battle)
	scene(self, battle:takeEvents())
	sendBoth(self)
end

-- The match ------------------------------------------------------------------------

function Match.new(setup: Setup): Match
	local function newSeat(player: Player?): Seat
		return {
			player = player,
			name = if player then player.DisplayName else "Practice bot",
			options = {},
			records = {},
			team = nil,
			home = nil,
			lastInput = clock(),
		}
	end
	return setmetatable(
		{
			setup = setup,
			seats = { A = newSeat(setup.a), B = newSeat(setup.b) } :: { [SideId]: Seat },
			stage = "Pick",
			endsAt = 0,
			battle = nil,
			show = Stage.new(setup.island),
			dummy = nil,
			locked = {},
			sentAt = 0,
			sentVersion = 0,
			quit = nil,
		} :: Data,
		Match
	)
end

function Match.sideOf(self: Match, player: Player): SideId?
	for side, seat in self.seats do
		if seat.player == player then
			return side
		end
	end
	return nil
end

-- A player's three creatures, first to last. False if the pick is not allowed.
function Match.pick(self: Match, side: SideId, uids: { string }): boolean
	local seat = self.seats[side]
	if self.stage ~= "Pick" or seat.team or #uids ~= TEAM then
		return false
	end
	local team: { CreatureRecord } = {}
	for i, uid in uids do
		local allowed = false
		for _, option in seat.options do
			allowed = allowed or (option.uid == uid and option.blocked == nil)
		end
		local loan = string.sub(uid, 1, #LOAN) == LOAN
		local data = if seat.player then DataService.getData(seat.player) else nil
		local owned = data ~= nil and Collection.find(data.creatures, uid) ~= nil
		if
			not allowed
			or table.find(uids, uid) ~= i
			or (seat.player and not loan and (not owned or PlotService.isLocked(uid)))
		then
			return false
		end
		team[i] = seat.records[uid]
	end
	seat.team = team
	seat.lastInput = clock()
	self:send(side)
	return true
end

function Match.command(self: Match, side: SideId, command: Types.DuelCommandPayload)
	local battle = self.battle
	self.seats[side].lastInput = clock()
	if battle and self.stage == "Fight" then
		local now = clock()
		battle:act(side, command, now)
		if battle.outcome == nil then
			refresh(self, battle, now)
		end
	end
end

-- A side gives up, leaves or is thrown out; the match ends at its next step.
function Match.leave(self: Match, side: SideId, reason: string, idle: boolean?)
	if self.quit == nil and self.stage ~= "Over" then
		self.quit = {
			outcome = Battle.enemy(side),
			quitter = side,
			reason = reason,
			idle = idle,
		}
	end
end

-- Runs until both have picked. Returns why the match can't go on, if so.
local function pickStage(self: Match): Finish?
	self.endsAt = clock() + FLOW.PickSeconds
	for _, side in SIDES do
		local limits = self.setup.maxOrder
		local seat = self.seats[side]
		if seat.player then
			fillSeat(seat, if limits then limits[side] else nil, lends(self.setup.mode))
			seatPlayer(self, side)
		end
	end
	sendBoth(self)
	while clock() < self.endsAt do
		if self.quit then
			return self.quit
		end
		local a, b = self.seats.A, self.seats.B
		if a.team and b.player == nil then -- the bot brings the same team, last first
			local copy = {}
			for i, record in a.team do
				local twin = table.clone(record)
				twin.uid = `bot{i}`
				copy[#a.team + 1 - i] = twin
			end
			b.team = copy
		end
		if a.team and b.team then
			return nil
		end
		task.wait(FLOW.StepSeconds)
	end
	local missing: { SideId } = {}
	local unpicked = false
	for _, side in SIDES do
		local seat = self.seats[side]
		if seat.player and seat.team == nil then
			if self.setup.mode == "Casual" then
				self:pick(side, defaultTeam(seat))
			end
			if seat.team == nil then
				unpicked = true
				if #defaultTeam(seat) == TEAM then -- no ban for having too few ready
					table.insert(missing, side)
				end
			end
		end
	end
	if unpicked then
		return { reason = "Not everyone picked their creatures", noPick = missing }
	elseif self.seats.B.player == nil then
		self.seats.B.team = self.seats.A.team
	end
	return nil
end

local function startBattle(self: Match): Battle.Battle
	local limits = self.setup.maxOrder
	local function fighters(side: SideId): { Types.DuelFighter }
		local list = {}
		for i, record in self.seats[side].team :: { CreatureRecord } do
			list[i] = Duel.newFighter(record, if limits then limits[side] else nil) :: any
		end
		return list
	end
	return Battle.new(fighters("A"), fighters("B"), {
		event = self.setup.event,
		tier = self.setup.tier,
		seconds = self.setup.seconds,
	}, self.endsAt)
end

local function fightStage(self: Match, battle: Battle.Battle): Finish
	local ranked = self.setup.mode == "Ranked"
	for _, seat in self.seats do
		seat.lastInput = clock()
	end
	while true do
		local now = clock()
		if self.quit then
			battle:forfeit((self.quit :: Finish).quitter :: SideId)
		elseif self.dummy then
			self.dummy:step(battle, now)
		end
		local outcome = battle:step(now)
		refresh(self, battle, now)
		if outcome then
			return self.quit or { outcome = outcome }
		end
		for side, seat in self.seats do
			if ranked and seat.player and now - seat.lastInput > ARENA.Ranked.IdleSeconds then
				self:leave(side, "No input", true)
			end
		end
		task.wait(FLOW.StepSeconds)
	end
end

-- Plays the whole match. Never call it twice.
function Match.run(self: Match)
	local finish = pickStage(self)
	if finish == nil then
		hold(self, true)
		lockTeams(self)
		self.stage = "Countdown"
		self.endsAt = clock() + FLOW.CountdownSeconds
		local battle = startBattle(self)
		self.battle = battle
		showActive(self, battle)
		scene(self, { { kind = "Start" } })
		sendBoth(self)
		task.wait(FLOW.CountdownSeconds)
		if self.setup.b == nil and self.setup.practice ~= "idle" then
			self.dummy = Dummy.new("B", Random.new())
		end
		self.stage = "Fight"
		finish = fightStage(self, battle)
	end
	self.stage = "Over"
	self.endsAt = clock() + FLOW.ResultSeconds
	scene(self, { { kind = "End" } })
	unlockTeams(self)
	local extra = self.setup.over(self, finish :: Finish) or {}
	for _, side in SIDES do
		local player = self.seats[side].player
		if player and player.Parent then
			local payload: Types.DuelStatePayload = extra[side] or { stage = "Over" }
			payload.stage = "Over"
			payload.side = COLOURS[side]
			payload.mode = self.setup.mode
			payload.endsAt = self.endsAt
			payload.reason = (finish :: Finish).reason
			payload.foe = self.seats[Battle.enemy(side)].name
			Net.fire(player, "DuelState", payload)
		end
	end
	task.wait(FLOW.ResultSeconds)
end

-- Cleans up, whatever happened. Safe to call twice.
function Match.Destroy(self: Match)
	if self.stage == "Closed" then
		return
	end
	self.stage = "Closed"
	unlockTeams(self)
	sendHome(self)
	self.show:Destroy()
	scene(self, { { kind = "End" } })
	for _, seat in self.seats do
		if seat.player and seat.player.Parent == Players then
			Net.fire(seat.player, "DuelState", { stage = "Closed" } :: Types.DuelStatePayload)
		end
	end
end

return Match
