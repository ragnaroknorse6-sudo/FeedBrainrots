--!strict
-- Daily and weekly quests (step 6.5b). Rolls 3 daily quests each UTC day and 3
-- weekly ones each Monday, counts QuestEvents towards them, and pays a finished
-- quest when the player claims it. Rules are in Math/Quests, pools in
-- Config.Quests.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local Login = require(ReplicatedStorage.Shared.Math.Login)
local Net = require(ReplicatedStorage.Shared.Net)
local Quests = require(ReplicatedStorage.Shared.Math.Quests)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)
local GemService = require(ServerScriptService.Server.Services.GemService)
local GrowthService = require(ServerScriptService.Server.Services.GrowthService)
local QuestEvents = require(ServerScriptService.Server.Services.QuestEvents)
local RewardService = require(ServerScriptService.Server.Services.RewardService)
local StateService = require(ServerScriptService.Server.Services.StateService)
local TrophyService = require(ServerScriptService.Server.Services.TrophyService)

local QUESTS = Config.Quests

local QuestService = {}

-- Rolls new quests if the day or week has changed.
local function refresh(player: Player)
	if DataService.rollQuests(player, Login.dayOf(os.time())) then
		StateService.markDirty(player, "quests")
	end
end

local function onEvent(player: Player, kind: Types.QuestType, amount: number, tag: string?)
	refresh(player) -- just after midnight it counts for the new quests
	local changed, finished = DataService.addQuestProgress(player, kind, amount, tag)
	if changed then
		StateService.markDirty(player, "quests")
	end
	for _, def in finished do
		Net.fire(player, "Toast", { text = `Quest done: {def.text}!` })
	end
end

function QuestService.claim(player: Player, id: string): boolean
	refresh(player)
	local data = DataService.getData(player)
	if data == nil then
		return false
	end
	local weekly = Quests.find(QUESTS.Weekly, id) ~= nil
	local pool = if weekly then QUESTS.Weekly else QUESTS.Daily
	local def = Quests.find(pool, id)
	if def == nil or not DataService.canClaimQuest(player, weekly, id) then
		return false
	end
	-- Checked before the quest is marked claimed.
	local reason = RewardService.blocked(player, def.reward)
	if reason then
		Net.fire(player, "Toast", { text = reason })
		return false
	end
	if not DataService.claimQuest(player, weekly, id) then
		return false
	end
	StateService.markDirty(player, "quests")
	Net.fire(player, "Toast", { text = `Quest reward: {RewardService.grant(player, def.reward)}!` })
	GemService.grant(
		player,
		if weekly then Config.Gems.QuestWeekly else Config.Gems.QuestDaily,
		"a quest"
	)
	TrophyService.award(player, if weekly then "QuestWeekly" else "QuestDaily")
	return true
end

-- Studio only (DebugService): finishes every quest.
function QuestService.debugFinish(player: Player)
	DataService.debugFinishQuests(player)
	StateService.markDirty(player, "quests")
end

-- Studio only (DebugService): as if the quests were rolled `days` earlier.
function QuestService.debugAge(player: Player, days: number)
	DataService.debugAgeQuests(player, days)
	refresh(player)
end

function QuestService.init()
	DataService.ProfileLoaded:Connect(refresh)
	QuestEvents.Happened:Connect(onEvent)
	GrowthService.LeveledUp:Connect(
		function(owner: Player, _: Types.CreatureRecord, from: number, to: number)
			onEvent(owner, "LevelUp", to - from)
			onEvent(owner, "Level", to)
		end
	)
	Net.on("ClaimQuest", {
		rate = QUESTS.Rate,
		burst = QUESTS.Burst,
		validate = function(payload: unknown): boolean
			return typeof(payload) == "table" and typeof((payload :: any).id) == "string"
		end,
	}, function(player: Player, payload: { id: string })
		QuestService.claim(player, payload.id)
	end)
end

function QuestService.start()
	while true do
		task.wait(QUESTS.TickSeconds)
		for _, player in Players:GetPlayers() do
			onEvent(player, "Play", QUESTS.TickSeconds / 60)
		end
	end
end

return QuestService
