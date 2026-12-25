--!strict
-- Rebirth (step 2.13a). At a cash goal, or for trophies (Config.Trophies), the
-- player gives up cash, creatures and upgrades for a permanent income multiplier, extra slots, a base skin or a
-- title (Config.Rebirths). Before that they do chapters of jobs all over the
-- map (Config.RebirthJobs), counted here from QuestEvents and from where the
-- player stands. The client sends only the intent; the server checks the
-- payment and the jobs and does the reset in one step through DataService.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Rebirth = require(ReplicatedStorage.Shared.Math.Rebirth)
local RebirthJobs = require(ReplicatedStorage.Shared.Math.RebirthJobs)
local Signal = require(ReplicatedStorage.Shared.Util.Signal)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)
local GrowthService = require(ServerScriptService.Server.Services.GrowthService)
local PlotService = require(ServerScriptService.Server.Services.PlotService)
local QuestEvents = require(ServerScriptService.Server.Services.QuestEvents)
local RewardService = require(ServerScriptService.Server.Services.RewardService)
local SpeedService = require(ServerScriptService.Server.Services.SpeedService)
local StateService = require(ServerScriptService.Server.Services.StateService)

local FX = Config.RebirthFx
local JOBS = Config.RebirthJobs

local RebirthService = {}

-- Fires (player, rebirths) after a rebirth.
RebirthService.Rebirthed = Signal.new() :: Signal.Signal<Player, number>

-- Jobs --------------------------------------------------------------------------

-- The open chapter's number and its jobs, or nil.
local function openChapter(player: Player): (number?, Types.RebirthChapter?)
	local data = DataService.getData(player)
	local chapters = if data then JOBS[data.rebirths + 1] else nil
	if data == nil or chapters == nil then
		return nil, nil
	end
	local index = RebirthJobs.current(chapters, data.rebirthJobs)
	return index, if index then chapters[index] else nil
end

local function onEvent(player: Player, kind: Types.QuestType, amount: number, tag: string?)
	local before, finishing = openChapter(player)
	local changed, finished = DataService.addRebirthJobProgress(player, kind, amount, tag)
	if not changed then
		return
	end
	StateService.markDirty(player, "rebirthJobs")
	for _, job in finished do
		Net.fire(player, "Toast", { text = string.format(FX.Jobs.DoneText, job.text) })
	end
	local index, chapter = openChapter(player)
	if index == before then
		return
	end
	if finishing then
		local given = RewardService.grant(player, finishing.reward)
		Net.fire(player, "Toast", { text = string.format(FX.Jobs.RewardText, given) })
	end
	Net.fire(player, "Toast", {
		text = if index and chapter
			then string.format(FX.Jobs.ChapterText, index, chapter.name)
			else FX.Jobs.AllDoneText,
	})
end

-- A creature grown before the chapter opened still counts for its Level job.
local function countLevels(player: Player)
	local _, chapter = openChapter(player)
	local data = DataService.getData(player)
	if chapter == nil or data == nil then
		return
	end
	for _, job in chapter.jobs do
		if job.type == "Level" and not RebirthJobs.isDone(job, data.rebirthJobs) then
			local best = 0
			for _, record in data.creatures do
				best = math.max(best, record.level)
			end
			if best > 0 then
				onEvent(player, "Level", best)
			end
		end
	end
end

local function isAt(position: Vector3, placeId: string): boolean
	local place = Config.Places[placeId]
	local offset = position - place.position
	return offset.Y >= -place.below
		and offset.Y <= place.above
		and Vector2.new(offset.X, offset.Z).Magnitude <= place.radius
end

local function countVisits(player: Player)
	local _, chapter = openChapter(player)
	local data = DataService.getData(player)
	local character = player.Character
	local root = if character then character.PrimaryPart else nil
	if chapter == nil or data == nil or root == nil then
		return
	end
	for _, job in chapter.jobs do
		local placeId = job.tag
		if
			job.type == "Visit"
			and placeId
			and not RebirthJobs.isDone(job, data.rebirthJobs)
			and isAt(root.Position, placeId)
		then
			onEvent(player, "Visit", 1, placeId)
		end
	end
end

-- Studio only (DebugService): finishes the open chapter.
function RebirthService.debugFinishChapter(player: Player)
	local _, chapter = openChapter(player)
	for _, job in if chapter then chapter.jobs else {} do
		onEvent(player, job.type, job.target, job.tag)
	end
end

-- Rebirth -----------------------------------------------------------------------

function RebirthService.tryRebirth(player: Player, from: number, pay: Types.RebirthPay): boolean
	local data = DataService.getData(player)
	-- `from` no longer matching means this is a repeat of a message already done.
	if data == nil or data.rebirths ~= from or PlotService.getPlot(player) == nil then
		return false
	end
	local row = Config.Rebirths[data.rebirths + 1]
	if row == nil then
		Net.fire(player, "Toast", { text = FX.Panel.MaxText })
		return false
	end
	if not Rebirth.canPay(row, pay, data.cash, data.trophies) then
		Net.fire(player, "Toast", { text = FX.NotEnough[pay] })
		return false
	end
	if openChapter(player) ~= nil then
		Net.fire(player, "Toast", { text = FX.Jobs.LockedText })
		return false
	end
	-- A thief mid-carry holds a creature this would delete.
	if PlotService.hasLockedCreature(player) then
		Net.fire(player, "Toast", { text = "Get your stolen creature back first!" })
		return false
	end
	if not DataService.rebirth(player, pay) then
		return false
	end
	PlotService.resetForRebirth(player)
	StateService.syncRebirths(player)
	StateService.markDirty(player, "rebirthJobs")
	StateService.markDirty(player, "expeditions")
	StateService.markDirty(player, "owned") -- lock time tiers were reset
	SpeedService.refresh(player)
	if row.creatureId and row.creatureId ~= "" then
		PlotService.addCreature(player, row.creatureId)
	elseif row.creatureRarity then
		local name = RewardService.grant(player, {
			kind = "Creature",
			text = "",
			rarity = row.creatureRarity,
		})
		Net.fire(player, "Toast", { text = `You got {name}!` })
	end
	Net.fire(player, "Toast", {
		text = `Rebirth {data.rebirths}! You now earn {row.incomeMult}x income.`,
	})
	RebirthService.Rebirthed:Fire(player, data.rebirths)
	task.spawn(DataService.saveNow, player) -- too big a change to wait for the autosave
	return true
end

local function isIntent(payload: unknown): boolean
	if typeof(payload) ~= "table" then
		return false
	end
	local intent = payload :: { [string]: unknown }
	local from, pay = intent.from, intent.pay
	return typeof(from) == "number"
		and from >= 0
		and from % 1 == 0
		and (pay == "Cash" or pay == "Trophies")
end

function RebirthService.init()
	for index, row in Config.Rebirths do
		local id = row.creatureId
		assert(
			id == nil or id == "" or Config.Creatures[id],
			`[RebirthService] row {index} has an unknown creature "{id}"`
		)
	end
	QuestEvents.Happened:Connect(onEvent)
	GrowthService.LeveledUp:Connect(
		function(owner: Player, _: Types.CreatureRecord, from: number, to: number)
			onEvent(owner, "LevelUp", to - from)
			onEvent(owner, "Level", to)
		end
	)
	Net.on("Rebirth", {
		rate = FX.Rate,
		burst = FX.Burst,
		validate = isIntent,
	}, function(player: Player, payload: Types.RebirthPayload)
		RebirthService.tryRebirth(player, payload.from, payload.pay)
	end)
end

function RebirthService.start()
	while true do
		task.wait(FX.Jobs.CheckSeconds)
		for _, player in Players:GetPlayers() do
			countVisits(player)
			countLevels(player)
		end
	end
end

return RebirthService
