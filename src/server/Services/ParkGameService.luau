--!strict
-- Runs the waterpark games (Config.ParkGames): follows each player near the
-- island, times races and measures dives itself, and gives the medal prizes.
-- The client only shows what ParkGame messages say. Prizes and records last as
-- long as the server.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local ParkGames = require(ReplicatedStorage.Shared.Math.ParkGames)
local Types = require(ReplicatedStorage.Shared.Types)
local RewardService = require(ServerScriptService.Server.Services.RewardService)

local PARK = Config.ParkGames
local TEXTS = PARK.Texts
local ORIGIN = Config.Waterpark.Origin
local SECONDS_PER_MINUTE = 60

type Run = {
	game: Types.ParkGame,
	since: number?, -- server time the clock started; nil while still in the start
	step: number, -- the spot to touch next
	target: Vector3, -- a dive's spot
}

local ParkGameService = {}

local rng = Random.new()
local runs: { [Player]: Run } = {}
local prizeAt: { [Player]: { [string]: number } } = {}
local best: { [string]: number } = {}

local function tell(player: Player, run: Run?)
	local payload: Types.ParkGamePayload = if run
		then { id = run.game.id, step = run.step, since = run.since, target = run.target }
		else {}
	Net.fire(player, "ParkGame", payload)
end

local function stop(player: Player, text: string?)
	runs[player] = nil
	tell(player, nil)
	if text then
		Net.fire(player, "Toast", { text = text })
	end
end

local function pickTarget(game: Types.ParkGame): Vector3
	local middle = game.spots[1].spots[1]
	local wander = game.wander
	return if wander
		then middle + Vector3.new(
			rng:NextNumber(-wander.X, wander.X),
			0,
			rng:NextNumber(-wander.Y, wander.Y)
		)
		else middle
end

local function finish(player: Player, run: Run, value: number)
	local game = run.game
	local result = string.format(if game.kind == "Race" then TEXTS.Seconds else TEXTS.Studs, value)
	local place = ParkGames.medal(game.kind, value, game.limits)
	if place == nil then
		stop(player, string.format(TEXTS.Missed, result))
		return
	end
	if value < (best[game.id] or math.huge) then
		best[game.id] = value
		ReplicatedStorage:SetAttribute(
			PARK.BestAttribute .. game.id,
			`{player.DisplayName}|{result}`
		)
	end
	local medal = PARK.Medals[place]
	local waits = prizeAt[player] or {}
	prizeAt[player] = waits
	local left = (waits[game.id] or 0) - os.clock()
	if left > 0 then
		local minutes = math.ceil(left / SECONDS_PER_MINUTE)
		stop(player, string.format(TEXTS.WonNoPrize, medal.name, result, minutes))
		return
	end
	waits[game.id] = os.clock() + PARK.PrizeSeconds
	local text = RewardService.grant(player, medal.reward)
	stop(player, string.format(TEXTS.Won, medal.name, result, text))
end

local function flying(player: Player): boolean
	local character = player.Character
	return character ~= nil and character:GetAttribute(Config.Jetpack.ActiveAttribute) == true
end

local function follow(player: Player, run: Run, at: Vector3, now: number)
	local game = run.game
	if flying(player) then
		stop(player, TEXTS.Fly)
		return
	end
	local since = run.since
	if since == nil then
		-- The clock starts as they leave the start.
		if not ParkGames.on(at, game.start, PARK) then
			run.since = now
			tell(player, run)
		end
		return
	end
	if game.kind == "Dive" then
		if ParkGames.on(at, game.start, PARK) then
			run.since = nil -- back on the board
			tell(player, run)
		elseif at.Y < PARK.DryHeight then
			finish(player, run, ParkGames.flat(at, run.target))
		elseif now - since > PARK.DiveSeconds then
			stop(player)
		end
		return
	end
	if now - since > PARK.RunSeconds then
		stop(player, string.format(TEXTS.GaveUp, game.name))
	elseif ParkGames.on(at, game.spots[run.step], PARK) then
		if run.step == #game.spots then
			finish(player, run, now - since)
		else
			run.step += 1
			tell(player, run)
		end
	end
end

-- Standing in a start begins that game, also in the middle of another run.
local function begin(player: Player, at: Vector3)
	if flying(player) then
		return
	end
	local current = runs[player]
	for _, game in PARK.Games do
		if ParkGames.on(at, game.start, PARK) then
			if
				current == nil
				or (current.since ~= nil and (game.kind == "Race" or current.game ~= game))
			then
				local run: Run = { game = game, since = nil, step = 1, target = pickTarget(game) }
				runs[player] = run
				tell(player, run)
			end
			return
		end
	end
end

local function step()
	local now = Workspace:GetServerTimeNow()
	for _, player in Players:GetPlayers() do
		local character = player.Character
		local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
		local human = if character then character:FindFirstChildOfClass("Humanoid") else nil
		local at = if root
				and root:IsA("BasePart")
				and human
				and human.Health > 0
			then root.Position - ORIGIN
			else nil
		if at == nil or at.Magnitude > PARK.Near then
			if runs[player] then
				stop(player)
			end
			continue
		end
		begin(player, at)
		local run = runs[player]
		if run then
			follow(player, run, at, now)
		end
	end
end

function ParkGameService.init()
	Players.PlayerRemoving:Connect(function(player: Player)
		runs[player] = nil
		prizeAt[player] = nil
	end)
end

function ParkGameService.start()
	if Workspace:FindFirstChild(Config.Waterpark.Folder) == nil then
		return
	end
	while true do
		task.wait(PARK.CheckSeconds)
		step()
	end
end

return ParkGameService
