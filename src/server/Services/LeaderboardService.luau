--!strict
-- Hub leaderboard (step 6.6e, first board: cash per second). Each online
-- player's score is written to an OrderedDataStore every PublishSeconds; every
-- RefreshSeconds the top rows are read back and drawn on the board's row
-- surfaces (assets/world/leaderboard). When the store cannot be reached (Studio
-- without API access, an outage) the board ranks the players on this server
-- instead. The server owns everything: no remote, and clients only see the
-- replicated text.

local CollectionService = game:GetService("CollectionService")
local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local LeaderboardMath = require(ReplicatedStorage.Shared.Math.Leaderboard)

local BOARD = Config.Leaderboard

type Entry = LeaderboardMath.Entry
type Row = { rank: TextLabel, avatar: ImageLabel, name: TextLabel, score: TextLabel }

local LeaderboardService = {}

local store: OrderedDataStore? = nil
local boards: { [Model]: { [number]: Row } } = {}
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

local function localScores(): { Entry }
	local list: { Entry } = {}
	for _, player in Players:GetPlayers() do
		local value = player:GetAttribute(BOARD.StatAttribute)
		local score = if typeof(value) == "number"
			then LeaderboardMath.toScore(value, BOARD.MaxScore)
			else nil
		if score then
			table.insert(list, { userId = player.UserId, score = score })
		end
	end
	return list
end

local function publish(player: Player)
	local target = store
	if target == nil then
		return
	end
	local value = player:GetAttribute(BOARD.StatAttribute)
	local score = if typeof(value) == "number"
		then LeaderboardMath.toScore(value, BOARD.MaxScore)
		else nil
	if score == nil then
		return
	end
	attempt(function()
		target:SetAsync(tostring(player.UserId), score)
		return true
	end)
end

-- The ranked rows: the store's top rows (when it answers) merged with this
-- server's players, whose live scores are newer than their last write.
local function fetch(): { Entry }
	local list = localScores()
	local target = store
	if target then
		local ok, page = attempt(function()
			return target:GetSortedAsync(false, BOARD.Rows):GetCurrentPage()
		end)
		if ok and page then
			for _, item in page do
				local userId = tonumber(item.key)
				local score = if typeof(item.value) == "number"
					then LeaderboardMath.toScore(item.value, BOARD.MaxScore)
					else nil
				if userId and score then
					table.insert(list, { userId = userId, score = score })
				end
			end
		end
	end
	return LeaderboardMath.rank(list, BOARD.Rows)
end

local function draw(rows: { [number]: Row }, ranked: { Entry })
	for place, row in rows do
		local entry = ranked[place]
		if entry then
			row.rank.Text = tostring(place)
			row.name.Text = nameOf(entry.userId)
			row.score.Text = BOARD.ScorePrefix
				.. Format.abbreviate(entry.score)
				.. BOARD.ScoreSuffix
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
	draw(rows, fetch())
end

local function refresh()
	if next(boards) == nil then
		return
	end
	local ranked = fetch()
	for board, rows in boards do
		if board.Parent == nil then
			boards[board] = nil
		else
			draw(rows, ranked)
		end
	end
end

function LeaderboardService.init()
	local ok, result = pcall(function()
		return DataStoreService:GetOrderedDataStore(BOARD.StoreName)
	end)
	if ok then
		store = result
	else
		warnOnce(tostring(result))
	end

	CollectionService:GetInstanceAddedSignal(BOARD.BoardTag):Connect(addBoard)
	Players.PlayerRemoving:Connect(function(player: Player)
		task.spawn(publish, player)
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
				publish(player)
			end
		end
	end)

	while true do
		task.wait(BOARD.RefreshSeconds)
		refresh()
	end
end

return LeaderboardService
