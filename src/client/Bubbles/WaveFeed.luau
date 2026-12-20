--!strict
-- The one place the client listens to WaveIncoming and BubbleSpawned.
-- Remote events that arrive before a listener exists are queued and handed
-- to the first listener only, so several controllers each listening would
-- lose the join snapshot. Instead every controller connects to these
-- signals during its init(), before anything is delivered.
--
-- get(id) is that generator's coming or firing wave (nil before its first).

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Net = require(ReplicatedStorage.Shared.Net)
local Signal = require(ReplicatedStorage.Shared.Util.Signal)
local Types = require(ReplicatedStorage.Shared.Types)

type WaveIncomingPayload = Types.WaveIncomingPayload
type BubbleSpawnedPayload = Types.BubbleSpawnedPayload
type BubblePoppedPayload = Types.BubblePoppedPayload

local WaveFeed = {}

WaveFeed.WaveIncoming = Signal.new() :: Signal.Signal<WaveIncomingPayload>
WaveFeed.BubbleSpawned = Signal.new() :: Signal.Signal<BubbleSpawnedPayload>
WaveFeed.BubblePopped = Signal.new() :: Signal.Signal<BubblePoppedPayload>

local waves: { [number]: WaveIncomingPayload } = {}

function WaveFeed.get(generatorId: number): WaveIncomingPayload?
	return waves[generatorId]
end

local function isNumber(value: unknown): boolean
	return typeof(value) == "number" and value == value
end

Net.listen("WaveIncoming", function(payload: any)
	if
		typeof(payload) ~= "table"
		or not isNumber(payload.generatorId)
		or not isNumber(payload.fireAt)
		or not isNumber(payload.count)
		or not isNumber(payload.spacing)
	then
		return
	end
	waves[payload.generatorId] = payload :: WaveIncomingPayload
	WaveFeed.WaveIncoming:Fire(payload)
end)

Net.listen("BubbleSpawned", function(payload: any)
	if
		typeof(payload) ~= "table"
		or not isNumber(payload.id)
		or not isNumber(payload.generatorId)
		or typeof(payload.skinId) ~= "string"
		or (payload.aura ~= nil and typeof(payload.aura) ~= "string")
		or not isNumber(payload.seed)
		or not isNumber(payload.spawnTime)
		or typeof(payload.origin) ~= "CFrame"
	then
		return
	end
	WaveFeed.BubbleSpawned:Fire(payload)
end)

Net.listen("BubblePopped", function(payload: any)
	if typeof(payload) ~= "table" or not isNumber(payload.id) then
		return
	end
	WaveFeed.BubblePopped:Fire(payload)
end)

return WaveFeed
