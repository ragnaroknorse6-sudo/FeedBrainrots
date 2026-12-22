--!strict
-- The first minutes (steps 3.1, 8.4a). Gives a new player their free creature,
-- moves the tutorial on when the real thing happens (never on a client's word),
-- logs each step to the onboarding funnel, and later hints at a base to rob.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)
local LockService = require(ServerScriptService.Server.Services.LockService)
local PlotService = require(ServerScriptService.Server.Services.PlotService)
local QuestEvents = require(ServerScriptService.Server.Services.QuestEvents)
local StateService = require(ServerScriptService.Server.Services.StateService)
local TelemetryService = require(ServerScriptService.Server.Services.TelemetryService)

local TUTORIAL = Config.Tutorial
local STEPS = TUTORIAL.Steps
local HINT = TUTORIAL.StealHint
local STEAL = Config.Steal
local HINT_DONE = #STEPS + 1

local TutorialService = {}

local function setStep(player: Player, step: number)
	DataService.setTutorialStep(player, step)
	StateService.markDirty(player, "tutorialStep")
end

local function onEvent(player: Player, event: string)
	local data = DataService.getData(player)
	local step = if data then STEPS[data.flags.tutorialStep + 1] else nil
	if data == nil or step == nil or step.event ~= event then
		return
	end
	local done = data.flags.tutorialStep + 1
	setStep(player, done)
	TelemetryService.onboarding(player, done + 1, event)
	if done == #STEPS then
		Net.fire(player, "Toast", { text = TUTORIAL.DoneText })
	end
end

local function onLoaded(player: Player)
	local data = DataService.getData(player)
	if data == nil or data.flags.tutorialStep >= #STEPS then
		return
	end
	if data.playtime.totalSeconds > TUTORIAL.SkipPlaySeconds then
		setStep(player, HINT_DONE) -- they played before there was a tutorial
		return
	end
	if data.flags.tutorialStep == 0 then
		TelemetryService.onboarding(player, 1, "Joined")
	end
	-- Nothing ever found = brand new.
	if next(data.discovered) ~= nil then
		return
	end
	local deadline = os.clock() + TUTORIAL.PlotWaitSeconds
	while PlotService.getPlot(player) == nil do
		if os.clock() > deadline or player.Parent ~= Players then
			return
		end
		task.wait(0.5)
	end
	if next(data.discovered) == nil then
		PlotService.receiveCreature(player, TUTORIAL.StarterCreature)
	end
end

-- The richest other base that can be robbed now.
local function richest(player: Player): Player?
	local best: Player?, most = nil, 0
	for _, other in Players:GetPlayers() do
		local plot = PlotService.getPlot(other)
		local data = DataService.getData(other)
		if other == player or plot == nil or data == nil or #data.creatures == 0 then
			continue
		end
		local protectedUntil = plot:GetAttribute(STEAL.ProtectedAttribute)
		if
			plot:GetAttribute(STEAL.LockedAttribute) == true
			or (
				typeof(protectedUntil) == "number"
				and protectedUntil > Workspace:GetServerTimeNow()
			)
		then
			continue
		end
		local rate = other:GetAttribute("CashPerSec")
		if typeof(rate) == "number" and rate > most then
			best, most = other, rate
		end
	end
	return best
end

local function hint(player: Player)
	local data = DataService.getData(player)
	if
		data == nil
		or data.flags.tutorialStep ~= #STEPS
		or data.playtime.totalSeconds < HINT.AfterPlaySeconds
	then
		return
	end
	local target = richest(player)
	if target then
		setStep(player, HINT_DONE)
		Net.fire(player, "TutorialHint", { ownerId = target.UserId })
	end
end

function TutorialService.init()
	assert(
		Config.Creatures[TUTORIAL.StarterCreature],
		"[TutorialService] Config.Tutorial.StarterCreature is not a creature"
	)
	QuestEvents.Happened:Connect(function(player: Player, kind: Types.QuestType)
		onEvent(player, kind)
	end)
	LockService.Locked:Connect(function(player: Player)
		onEvent(player, "Lock")
	end)
	DataService.ProfileLoaded:Connect(function(player: Player)
		task.defer(onLoaded, player)
	end)
end

function TutorialService.start()
	while true do
		task.wait(HINT.CheckSeconds)
		for _, player in Players:GetPlayers() do
			hint(player)
		end
	end
end

return TutorialService
