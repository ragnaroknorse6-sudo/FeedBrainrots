--!strict
-- Server events (steps 3.4a, 3.4b, 3.4e). Every Config.Events.Interval seconds
-- one event is picked by weight and runs for Duration. The running event and
-- the times are ReplicatedStorage attributes (EventId, EventEndsAt,
-- NextEventAt) that every client reads. Effects are only multipliers, read
-- through Shared.Math.EventModifiers by Bubble and Speed code. The game owner (and Config admins) can force or
-- end an event live with AdminCommand; Studio's debug panel calls force().

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Signal = require(ReplicatedStorage.Shared.Util.Signal)

local EVENTS = Config.Events

local EventService = {}

-- Fire with the event id when an event starts and ends (BossService, 3.5).
EventService.Started = Signal.new() :: Signal.Signal<string>
EventService.Ended = Signal.new() :: Signal.Signal<string>

local rng = Random.new()
local currentId: string? = nil
local endsAt = 0 -- server time
local nextAt = 0 -- server time

local function now(): number
	return Workspace:GetServerTimeNow()
end

local function publish()
	ReplicatedStorage:SetAttribute(EVENTS.IdAttribute, currentId)
	ReplicatedStorage:SetAttribute(EVENTS.EndsAtAttribute, if currentId then endsAt else nil)
	ReplicatedStorage:SetAttribute(EVENTS.NextAtAttribute, nextAt)
end

local function pick(): string?
	local total = 0
	for _, def in EVENTS.Events do
		total += def.weight
	end
	if total <= 0 then
		return nil
	end
	local roll = rng:NextNumber() * total
	-- Sorted ids so the same roll always picks the same event.
	local ids = {}
	for id in EVENTS.Events do
		table.insert(ids, id)
	end
	table.sort(ids)
	for _, id in ids do
		roll -= EVENTS.Events[id].weight
		if roll <= 0 and EVENTS.Events[id].weight > 0 then
			return id
		end
	end
	return ids[#ids]
end

function EventService.stop()
	local id = currentId
	if id == nil then
		return
	end
	currentId = nil
	publish()
	EventService.Ended:Fire(id)
end

-- Starts `id` now (ending any running event). The next scheduled event is
-- counted from this start, unless this one is an extra.
function EventService.force(id: string): boolean
	local def = EVENTS.Events[id]
	if def == nil then
		return false
	end
	EventService.stop()
	local t = now()
	currentId = id
	endsAt = t + (def.duration or EVENTS.Duration)
	nextAt = if def.extra then math.max(nextAt, endsAt) else t + EVENTS.Interval
	publish()
	if not def.extra then -- whoever starts an extra says so
		Net.fireAll("Toast", { text = `{def.displayName} has started!` })
	end
	EventService.Started:Fire(id)
	return true
end

function EventService.current(): string?
	return currentId
end

-- Lifecycle ------------------------------------------------------------------------

function EventService.start()
	nextAt = now() + EVENTS.FirstDelay
	publish()
	while true do
		task.wait(EVENTS.CheckSeconds)
		local t = now()
		if currentId and t >= endsAt then
			EventService.stop()
		end
		if currentId == nil and t >= nextAt then
			local id = pick()
			if id then
				EventService.force(id)
			else
				nextAt = t + EVENTS.Interval
				publish()
			end
		end
	end
end

return EventService
