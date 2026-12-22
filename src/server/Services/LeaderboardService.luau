--!strict
-- Hub leaderboards (steps 6.6e-f). Each online player's changed scores are
-- written to one OrderedDataStore per board every PublishSeconds; every
-- RefreshSeconds the next board's top rows are read back and drawn on the row
-- surfaces (assets/world/leaderboard). The weekly board uses a store per week,
-- pays the last week's top players when they join, and its leader wears the
-- Master Thief title. When the store cannot be reached (Studio
-- without API access, an outage) the board ranks the players on this server
-- instead. The server owns everything: no remote, and clients only see the
-- replicated text.

local CollectionService = game:GetService("CollectionService")
local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local LeaderboardMath = require(ReplicatedStorage.Shared.Math.Leaderboard)
local Login = require(ReplicatedStorage.Shared.Math.Login)
local Net = require(ReplicatedStorage.Shared.Net)
local Quests = require(ReplicatedStorage.Shared.Math.Quests)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)

local BOARD = Config.Leaderboard
local TITLES = Config.Social.Titles

type Entry = LeaderboardMath.Entry
type Board = typeof(BOARD.Boards[1])
type Row = { rank: TextLabel, avatar: ImageLabel, name: TextLabel, score: TextLabel }

local IS_MOCK = RunService:IsStudio() and Config.Gameplay.DataMockInStudio

local LeaderboardService = {}

local stores: { [string]: OrderedDataStore } = {}
local storesDown = false
local boards: { [Model]: { [number]: Row } } = {}
local turn = 0 -- which board the rotating models show
-- Last scores worked out per player, and those already written.
local scores: { [Player]: { [string]: number } } = {}
local written: { [Player]: { [string]: number } } = {}
local lastWeekTop: { week: number, places: { [number]: number } }? = nil
local names: { [number]: string } = {}
local thumbs: { [number]: string } = {}
local warned = false

local function warnOnce(message: string)
	if not warned then
		warned = true
		warn(`[LeaderboardService] {message}; ranking this server only`)
	end
end

-- Retries a store call a few times; returns ok and its result.
local function attempt<T>(call: () -> T): (boolean, T?)
	for try = 1, BOARD.RetryAttempts do
		local ok, result = pcall(call)
		if ok then
			return true, result
		end
		if try < BOARD.RetryAttempts then
			task.wait(BOARD.RetryDelay)
		else
			warnOnce(tostring(result))
		end
	end
	return false, nil
end

local function nameOf(userId: number): string
	local cached = names[userId]
	if cached then
		return cached
	end
	local player = Players:GetPlayerByUserId(userId)
	local resolved = if player
		then player.DisplayName
		else select(2, pcall(Players.GetNameFromUserIdAsync, Players, userId))
	local text = if typeof(resolved) == "string" and resolved ~= ""
		then resolved
		else BOARD.FallbackName
	names[userId] = text
	return text
end

local function thumbOf(userId: number): string
	local cached = thumbs[userId]
	if cached then
		return cached
	end
	local ok, image =
		pcall(Players.GetUserThumbnailAsync, Players, userId, BOARD.Thumbnail, BOARD.ThumbnailSize)
	local content = if ok and typeof(image) == "string" then image else ""
	thumbs[userId] = content
	return content
end

local function thisWeek(): number
	return Quests.weekOf(Login.dayOf(os.time()))
end

local function storeFor(board: Board, week: number): OrderedDataStore?
	if storesDown then
		return nil
	end
	local name = if board.weekly then `{board.store}_W{week}` else board.store
	local cached = stores[name]
	if cached then
		return cached
	end
	local ok, result = pcall(DataStoreService.GetOrderedDataStore, DataStoreService, name)
	if not ok then
		storesDown = true
		warnOnce(tostring(result))
		return nil
	end
	stores[name] = result
	return result
end

local function valueOf(board: Board, player: Player, data: Types.PlayerData): number
	if board.id == "WeeklySteals" then
		return DataService.weeklySteals(data, thisWeek())
	elseif board.id == "Rebirths" then
		return data.rebirths
	elseif board.id == "Pops" then
		return data.stats.pops
	elseif board.id == "Speed" then
		return data.speedTier
	end
	local cash = player:GetAttribute(BOARD.CashAttribute)
	return if typeof(cash) == "number" then cash else 0
end

-- Works out a player's scores while their data is loaded.
local function sample(player: Player)
	local data = DataService.getData(player)
	if data == nil then
		return
	end
	local mine: { [string]: number } = {}
	for _, board in BOARD.Boards do
		local score = LeaderboardMath.toScore(valueOf(board, player, data), BOARD.MaxScore)
		if score then
			mine[board.id] = score
		end
	end
	scores[player] = mine
end

local function localScores(board: Board): { Entry }
	local list: { Entry } = {}
	for _, player in Players:GetPlayers() do
		sample(player)
		local mine = scores[player]
		local score = if mine then mine[board.id] else nil
		if score then
			table.insert(list, { userId = player.UserId, score = score })
		end
	end
	return list
end

-- Writes the scores that changed. Yields.
local function publish(player: Player)
	local mine = scores[player]
	-- A throwaway save must not put its scores on the real boards.
	if mine == nil or IS_MOCK then
		return
	end
	local week = thisWeek()
	local done = written[player] or {}
	if player.Parent == Players then
		written[player] = done
	end
	for _, board in BOARD.Boards do
		local score = mine[board.id]
		local target = if score and done[board.id] ~= score then storeFor(board, week) else nil
		if score and target then
			local ok = attempt(function()
				target:SetAsync(tostring(player.UserId), score)
				return true
			end)
			if ok then
				done[board.id] = score
			end
		end
	end
end

local function readTop(target: OrderedDataStore, count: number): { Entry }?
	local ok, page = attempt(function()
		return target:GetSortedAsync(false, count):GetCurrentPage()
	end)
	if not ok or page == nil then
		return nil
	end
	local list: { Entry } = {}
	for _, item in page do
		local userId = tonumber(item.key)
		local score = if typeof(item.value) == "number"
			then LeaderboardMath.toScore(item.value, BOARD.MaxScore)
			else nil
		if userId and score then
			table.insert(list, { userId = userId, score = score })
		end
	end
	return list
end

-- The ranked rows: the store's top rows (when it answers) merged with this
-- server's players, whose live scores are newer than their last write.
local function fetch(board: Board): { Entry }
	local list = localScores(board)
	local target = storeFor(board, thisWeek())
	local stored = if target then readTop(target, BOARD.Rows) else nil
	if stored then
		table.move(stored, 1, #stored, #list + 1, list)
	end
	return LeaderboardMath.rank(list, BOARD.Rows)
end

-- The week's best thief wears a title (6.6f).
local function crown(ranked: { Entry })
	local best = ranked[1]
	for _, player in Players:GetPlayers() do
		local title = if best and best.userId == player.UserId then TITLES.MasterThief else nil
		player:SetAttribute(TITLES.Attribute, title)
	end
end

-- Weekly rewards -------------------------------------------------------------------

-- Yields. Each user's final place last week, or nil if the store is down.
local function placesFor(week: number): { [number]: number }?
	local cached = lastWeekTop
	if cached and cached.week == week then
		return cached.places
	end
	for _, board in BOARD.Boards do
		if board.id == BOARD.WeeklyBoard then
			local target = storeFor(board, week)
			local top = if target then readTop(target, BOARD.WeeklyTop) else nil
			if top == nil then
				return nil
			end
			local places: { [number]: number } = {}
			for place, entry in top do
				places[entry.userId] = place
			end
			lastWeekTop = { week = week, places = places }
			return places
		end
	end
	return nil
end

local function payWeekly(player: Player)
	local week = thisWeek() - 1
	local data = DataService.getData(player)
	if data == nil or data.perks.weeklyPaid >= week then
		return
	end
	local places = placesFor(week)
	data = DataService.getData(player)
	if places == nil or data == nil or data.perks.weeklyPaid >= week then
		return
	end
	-- Marked before the grant, so nothing pays it twice.
	DataService.setPerk(player, "weeklyPaid", week)
	local place = places[player.UserId]
	if place == nil then
		return
	end
	for _, row in BOARD.WeeklyRewards do
		if place <= row.place then
			DataService.addGems(player, row.gems, "Leaderboard")
			Net.fire(player, "Toast", { text = string.format(BOARD.WeeklyText, place, row.gems) })
			return
		end
	end
end

local function isRowLabel(item: Instance, rows: { [number]: Row }): boolean
	for _, row in rows do
		if item.Parent == row.name.Parent then
			return true
		end
	end
	return false
end

local function draw(model: Model, rows: { [number]: Row }, board: Board, ranked: { Entry })
	for _, item in model:GetDescendants() do
		if
			item.Name == BOARD.TitleLabel
			and item:IsA("TextLabel")
			and not isRowLabel(item, rows)
		then
			item.Text = board.title
		end
	end
	for place, row in rows do
		local entry = ranked[place]
		if entry then
			row.rank.Text = tostring(place)
			row.name.Text = nameOf(entry.userId)
			row.score.Text = board.prefix .. Format.abbreviate(entry.score) .. board.suffix
			row.avatar.Image = thumbOf(entry.userId)
		else
			row.rank.Text = ""
			row.name.Text = ""
			row.score.Text = ""
			row.avatar.Image = ""
		end
	end
end

-- Finds the rows of a board by their Rank attribute; nil if the model is not
-- built the way studio_setup.luau makes it.
local function readRows(board: Model): { [number]: Row }?
	local rows: { [number]: Row } = {}
	for _, item in board:GetDescendants() do
		if not CollectionService:HasTag(item, BOARD.EntryTag) then
			continue
		end
		local place = item:GetAttribute("Rank")
		local surface = item:FindFirstChild(BOARD.RowSurface)
		local gui = if surface then surface:FindFirstChild("Gui") else nil
		if typeof(place) ~= "number" or gui == nil then
			continue
		end
		local rank = gui:FindFirstChild("Rank")
		local avatar = gui:FindFirstChild("Avatar")
		local name = gui:FindFirstChild("PlayerName")
		local score = gui:FindFirstChild("Score")
		if
			rank
			and avatar
			and name
			and score
			and rank:IsA("TextLabel")
			and avatar:IsA("ImageLabel")
			and name:IsA("TextLabel")
			and score:IsA("TextLabel")
		then
			rows[place] = { rank = rank, avatar = avatar, name = name, score = score }
		end
	end
	return if next(rows) then rows else nil
end

local function addBoard(instance: Instance)
	if not instance:IsA("Model") or boards[instance] then
		return
	end
	local rows = readRows(instance)
	if rows == nil then
		warn(`[LeaderboardService] {instance:GetFullName()} has no rows`)
		return
	end
	boards[instance] = rows
end

-- Reads and draws the next board. Boards fixed to a model take the same turn,
-- so one store is read each time.
local function refresh()
	turn = turn % #BOARD.Boards + 1
	local board = BOARD.Boards[turn]
	local ranked = fetch(board)
	if board.id == BOARD.WeeklyBoard then
		crown(ranked)
	end
	for model, rows in boards do
		local fixed = model:GetAttribute(BOARD.BoardAttribute)
		if model.Parent == nil then
			boards[model] = nil
		elseif fixed == nil or fixed == board.id then
			draw(model, rows, board, ranked)
		end
	end
end

function LeaderboardService.init()
	DataService.ProfileLoaded:Connect(function(player: Player)
		task.spawn(payWeekly, player)
	end)
	CollectionService:GetInstanceAddedSignal(BOARD.BoardTag):Connect(addBoard)
	Players.PlayerRemoving:Connect(function(player: Player)
		sample(player)
		publish(player) -- yields; PlayerRemoving handlers may
		scores[player] = nil
		written[player] = nil
	end)
end

function LeaderboardService.start()
	for _, board in CollectionService:GetTagged(BOARD.BoardTag) do
		addBoard(board)
	end

	task.spawn(function()
		while true do
			task.wait(BOARD.PublishSeconds)
			for _, player in Players:GetPlayers() do
				sample(player)
				publish(player)
			end
		end
	end)

	while true do
		refresh()
		task.wait(BOARD.RefreshSeconds)
	end
end

return LeaderboardService
