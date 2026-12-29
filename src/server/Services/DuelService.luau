--!strict
-- The duel arena (docs/COMBAT_DECISIONS.md): the 1v1 queue for casual and
-- ranked, one match per arena island (server/Duel/Match), keeping everyone else
-- off an island in use, and what a result is worth: XP, rest and rating.
--
-- Clients send only what they want (DuelLobby, DuelCommand). Players are matched
-- within this server.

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
local Rank = require(ReplicatedStorage.Shared.Math.Rank)
local Types = require(ReplicatedStorage.Shared.Types)
local Battle = require(ServerScriptService.Server.Duel.Battle)
local Match = require(ServerScriptService.Server.Duel.Match)
local DataService = require(ServerScriptService.Server.Services.DataService)
local EventService = require(ServerScriptService.Server.Services.EventService)
local GrowthService = require(ServerScriptService.Server.Services.GrowthService)
local PlotService = require(ServerScriptService.Server.Services.PlotService)
local StateService = require(ServerScriptService.Server.Services.StateService)

type SideId = Battle.SideId
type Waiting = { player: Player, mode: Types.DuelMode, since: number }

local ARENA = Config.Arena
local QUEUE = ARENA.Queue
local RANKED = ARENA.Ranked
local TEAM = ARENA.Match.TeamSize
local MAX_UID_LENGTH = 64
local SECONDS_PER_DAY = 86400

local islands: { DuelIsland.Island } = {}
local matches: { [Player]: Match.Match } = {} -- both players point at theirs
local running: { [Match.Match]: true } = {}
local waiting: { Waiting } = {} -- longest first
local met: { [string]: number } = {} -- ranked matches of a pair on a day

local DuelService = {}

local function now(): number
	return Workspace:GetServerTimeNow()
end

-- The arenas a match can be played on.
function DuelService.islands(): { DuelIsland.Island }
	return islands
end

local function freeIsland(): DuelIsland.Island?
	for _, island in islands do
		local busy = false
		for match in running do
			busy = busy or match.setup.island == island
		end
		if not busy then
			return island
		end
	end
	return nil
end

-- The queue ------------------------------------------------------------------------

local function rankedLock(player: Player): string?
	local data = DataService.getData(player)
	if data == nil then
		return "Loading"
	end
	local ban = data.ranked.banUntil - os.time()
	if ban > 0 then
		return `Closed for you for {math.ceil(ban / 60)} min`
	elseif RunService:IsStudio() then
		return nil -- so it can be tested without ten creatures
	end
	return Rank.locked(data.creatures)
end

local function ratingOf(player: Player): number
	local data = DataService.getData(player)
	return if data then data.ranked.rating else RANKED.Start
end

local function findWaiting(player: Player): number?
	for i, entry in waiting do
		if entry.player == player then
			return i
		end
	end
	return nil
end

local function sendQueue(player: Player, message: string?)
	local data = DataService.getData(player)
	if data == nil or player.Parent == nil then
		return
	end
	local index = findWaiting(player)
	local entry = if index then waiting[index] else nil
	local payload: Types.DuelQueuePayload = {
		mode = if entry then entry.mode else nil,
		since = if entry then entry.since else nil,
		busy = freeIsland() == nil,
		rating = data.ranked.rating,
		wins = data.ranked.wins,
		matches = data.ranked.matches,
		rankedLock = rankedLock(player),
		message = message,
	}
	Net.fire(player, "DuelQueue", payload)
end

local function leaveQueue(player: Player)
	local index = findWaiting(player)
	if index then
		table.remove(waiting, index)
	end
end

local function joinQueue(player: Player, mode: Types.DuelMode)
	local problem: string? = nil
	if matches[player] or DataService.getData(player) == nil then
		return
	elseif #islands == 0 then
		problem = "There is no arena here"
	elseif mode == "Ranked" then
		problem = rankedLock(player)
	end
	if problem == nil and not Match.hasTeam(player, mode) then
		problem = `Needs {ARENA.Match.TeamSize} rested creatures`
	end
	if problem == nil then
		leaveQueue(player)
		table.insert(waiting, { player = player, mode = mode, since = now() })
	end
	sendQueue(player, problem)
end

-- Results ----------------------------------------------------------------------------

local function pairKey(a: Player, b: Player): string
	local low, high = math.min(a.UserId, b.UserId), math.max(a.UserId, b.UserId)
	return `{low}_{high}_{os.time() // SECONDS_PER_DAY}`
end

-- XP and rest for the creatures of one side. Returns the XP each one got.
local function payTeam(match: Match.Match, side: SideId, amount: number): number
	local seat = match.seats[side]
	local player = seat.player
	local data = if player then DataService.getData(player) else nil
	if player == nil or data == nil then
		return 0
	end
	local xp = if amount > 0 and DataService.claimDuelXp(player) then amount else 0
	for _, picked in seat.team or {} do
		local index = Collection.find(data.creatures, picked.uid)
		if index == nil then
			continue -- lent
		end
		local record = data.creatures[index]
		DataService.restCreature(
			player,
			record.uid,
			os.time() + Duel.restSeconds(record, match.setup.event)
		)
		if xp > 0 and DataService.addCreatureXp(player, record.uid, xp) then
			local model = PlotService.getCreatureModel(player, record.uid)
			if model then
				GrowthService.check(player, record, model)
			end
		end
	end
	StateService.markDirty(player, "creatures")
	return xp
end

local function rate(
	match: Match.Match,
	scoreA: number
): { [SideId]: { before: number, after: number } }
	local a, b = match.seats.A.player, match.seats.B.player
	local dataA = if a then DataService.getData(a) else nil
	local dataB = if b then DataService.getData(b) else nil
	if a == nil or b == nil or dataA == nil or dataB == nil then
		return {}
	end
	local key = pairKey(a, b)
	met[key] = (met[key] or 0) + 1
	if met[key] > RANKED.SameFoePerDay then
		return {}
	end
	local x, y = dataA.ranked.rating, dataB.ranked.rating
	local newX = Rank.elo(x, y, scoreA, dataA.ranked.matches)
	local newY = Rank.elo(y, x, 1 - scoreA, dataB.ranked.matches)
	DataService.recordRanked(a, newX, scoreA == 1)
	DataService.recordRanked(b, newY, scoreA == 0)
	return { A = { before = x, after = newX }, B = { before = y, after = newY } }
end

-- What a finished match is worth (Match calls it once).
local function over(match: Match.Match, finish: Match.Finish): { [SideId]: Types.DuelStatePayload }?
	-- Leaving before the fight only calls it off.
	local outcome = if match.battle then finish.outcome else nil
	local ranked = match.setup.mode == "Ranked"
	if ranked then
		local bans: { [SideId]: number } = {}
		for _, side in finish.noPick or {} do
			bans[side] = RANKED.NoPickBan
		end
		if finish.quitter then
			bans[finish.quitter] = if match.battle == nil
				then RANKED.NoPickBan
				elseif finish.idle then RANKED.IdleBan
				else RANKED.LeaveBan
		end
		for side, seconds in bans do
			local player = match.seats[side].player
			if player then
				DataService.banRanked(player, os.time() + seconds)
			end
		end
	end
	local results: { [SideId]: Types.DuelStatePayload } = {}
	-- A match against the bot, or one that never began, changes nothing.
	local real = outcome ~= nil and match.seats.B.player ~= nil
	local ratings: { [SideId]: { before: number, after: number } } = {}
	if ranked and outcome and match.seats.B.player then
		ratings = rate(match, if outcome == "A" then 1 elseif outcome == "B" then 0 else 0.5)
	end
	for _, side in { "A", "B" } :: { SideId } do
		local won = outcome == side
		local xp = 0
		if real then
			local amount = if won then ARENA.Xp.Win else ARENA.Xp.Loss
			xp = payTeam(match, side, if finish.quitter == side then 0 else amount)
		end
		results[side] = {
			stage = "Over",
			outcome = if outcome == nil
				then nil
				elseif won then "Win"
				elseif outcome == "Draw" then "Draw"
				else "Loss",
			rating = ratings[side],
			xp = xp,
		}
	end
	return results
end

-- Matches ---------------------------------------------------------------------------

local function start(setup: Match.Setup)
	local match = Match.new(setup)
	running[match] = true
	for _, player in { setup.a, setup.b } :: { Player } do
		leaveQueue(player)
		matches[player] = match
	end
	for _, player in { setup.a, setup.b } :: { Player } do
		sendQueue(player)
	end
	task.spawn(function()
		local ok, problem = pcall(match.run, match)
		if not ok then
			warn(`[DuelService] match stopped: {problem}`)
		end
		match:Destroy()
		running[match] = nil
		for player, own in matches do
			if own == match then
				matches[player] = nil
				sendQueue(player)
			end
		end
	end)
end

local function startPair(a: Waiting, b: Waiting?, island: DuelIsland.Island)
	local ranked = a.mode == "Ranked"
	local limits: { [SideId]: number }? = nil
	local tier = 1
	if ranked then
		local x = ratingOf(a.player)
		local y = if b then ratingOf(b.player) else x
		tier = Rank.tier((x + y) / 2)
		limits = { A = ARENA.Tiers[Rank.tier(x)].order, B = ARENA.Tiers[Rank.tier(y)].order }
	end
	start({
		mode = a.mode,
		island = island,
		a = a.player,
		b = if b then b.player else nil,
		tier = tier,
		maxOrder = limits,
		event = EventService.current(),
		practice = nil,
		seconds = nil,
		over = over,
	})
end

-- Who the longest waiting of a mode can meet.
local function pairUp()
	local island = freeIsland()
	if island == nil then
		return
	end
	local at = now()
	for i, a in waiting do
		for j = i + 1, #waiting do
			local b = waiting[j]
			if
				a.mode == b.mode
				and (
					a.mode == "Casual"
					or Rank.canMeet(
						ratingOf(a.player),
						at - a.since,
						ratingOf(b.player),
						at - b.since
					)
				)
			then
				startPair(a, b, island)
				return
			end
		end
		if RunService:IsStudio() and at - a.since >= QUEUE.StudioBotAfter then
			startPair(a, nil, island)
			return
		end
	end
end

-- Moves everyone but the fighters off an arena in use, however they got there.
local function clearIslands()
	for match in running do
		local island = match.setup.island
		if island == nil then
			continue
		end
		local half = island.lockZone.Size / 2
		for _, player in Players:GetPlayers() do
			local character = player.Character
			local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
			if matches[player] == match or root == nil or not root:IsA("BasePart") then
				continue
			end
			local at = island.lockZone.CFrame:PointToObjectSpace(root.Position)
			if math.abs(at.X) < half.X and math.abs(at.Z) < half.Z and at.Y > -half.Y then
				Match.move(player, island.entrance.CFrame + Vector3.yAxis * ARENA.Flow.SeatHeight)
				Net.fire(player, "Toast", { text = "A duel is running on the arena" })
			end
		end
	end
end

-- Debug (Studio): a match against the bot at once. `fights` false: it only
-- stands there. False if it can't start.
function DuelService.startPractice(player: Player, fights: boolean, seconds: number?): boolean
	local island = freeIsland()
	if matches[player] or DataService.getData(player) == nil or island == nil then
		return false
	end
	start({
		mode = "Casual",
		island = island,
		a = player,
		b = nil,
		tier = 1,
		maxOrder = nil,
		event = EventService.current(),
		practice = if fights then "fight" else "idle",
		seconds = seconds,
		over = over,
	})
	return true
end

function DuelService.stopPractice(player: Player)
	local match = matches[player]
	local side = if match then match:sideOf(player) else nil
	if match and side then
		match:leave(side, "Gave up")
	end
end

-- Remotes ---------------------------------------------------------------------------

local COMMANDS: { [string]: boolean } = {
	Ability = true,
	Ultimate = true,
	Swap = true,
	Dodge = true,
	Counter = true,
	Dash = true,
	Charge = true,
	Tap = true,
}
local ACTIONS: { [string]: boolean } =
	{ Open = true, Join = true, Leave = true, Pick = true, Forfeit = true }

local function isCommand(payload: unknown): boolean
	if typeof(payload) ~= "table" then
		return false
	end
	local command = payload :: { [unknown]: unknown }
	local index, side, at = command.index, command.side, command.at
	return typeof(command.kind) == "string"
		and COMMANDS[command.kind] == true
		and typeof(at) == "number"
		and at == at -- not NaN
		and (index == nil or (typeof(index) == "number" and index % 1 == 0 and index >= 1 and index <= ARENA.Slots.Count))
		and (side == nil or side == 1 or side == -1)
		and (command.on == nil or typeof(command.on) == "boolean")
end

local function isUidList(value: unknown): boolean
	if typeof(value) ~= "table" then
		return false
	end
	local count = 0
	for key, uid in value :: { [unknown]: unknown } do
		count += 1
		if
			count > TEAM
			or typeof(key) ~= "number"
			or typeof(uid) ~= "string"
			or #uid > MAX_UID_LENGTH
		then
			return false
		end
	end
	return count == #(value :: { unknown }) and count == TEAM
end

local function isLobby(payload: unknown): boolean
	if typeof(payload) ~= "table" then
		return false
	end
	local ask = payload :: { [unknown]: unknown }
	return typeof(ask.action) == "string"
		and ACTIONS[ask.action] == true
		and (ask.action ~= "Join" or ask.mode == "Casual" or ask.mode == "Ranked")
		and (ask.action ~= "Pick" or isUidList(ask.uids))
end

function DuelService.init()
	Net.on("DuelCommand", {
		rate = ARENA.Command.Rate,
		burst = ARENA.Command.Burst,
		validate = isCommand,
	}, function(player: Player, command: Types.DuelCommandPayload)
		local match = matches[player]
		local side = if match then match:sideOf(player) else nil
		if match and side then
			match:command(side, command)
		end
	end)
	Net.on("DuelLobby", {
		rate = QUEUE.Rate,
		burst = QUEUE.Burst,
		validate = isLobby,
	}, function(player: Player, ask: Types.DuelLobbyPayload)
		local match = matches[player]
		local side = if match then match:sideOf(player) else nil
		if ask.action == "Join" then
			joinQueue(player, ask.mode :: Types.DuelMode)
		elseif ask.action == "Leave" then
			leaveQueue(player)
			sendQueue(player)
		elseif ask.action == "Open" then
			sendQueue(player)
		elseif match and side and ask.action == "Pick" then
			match:pick(side, ask.uids :: { string })
		elseif match and side and ask.action == "Forfeit" then
			match:leave(side, "Gave up")
		end
	end)
	Players.PlayerRemoving:Connect(function(player: Player)
		leaveQueue(player)
		local match = matches[player]
		local side = if match then match:sideOf(player) else nil
		if match and side then
			match:leave(side, "Left the game")
			if match.setup.mode == "Ranked" and match.stage ~= "Over" then
				DataService.banRanked(player, os.time() + RANKED.LeaveBan)
			end
		end
		matches[player] = nil
	end)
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
		warn("[DuelService] no usable duel arena in this place: no battles")
	end
	while true do
		task.wait(QUEUE.TickSeconds)
		pairUp()
		clearIslands()
	end
end

return DuelService
