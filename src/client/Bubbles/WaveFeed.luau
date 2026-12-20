--!strict
-- The one place the client listens to WaveIncoming and BubbleSpawned.
-- Remote events that arrive before a listener exists are queued and handed
-- to the first listener only, so several controllers each listening would
-- lose the join snapshot. Instead every controller connects to these
-- signals during its init(), before anything is delivered.
--
-- current() is the coming or firing wave (nil before the first one).

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Net = require(ReplicatedStorage.Shared.Net)
local Signal = require(ReplicatedStorage.Shared.Util.Signal)
local Types = require(ReplicatedStorage.Shared.Types)

type WaveIncomingPayload = Types.WaveIncomingPayload
type BubbleSpawnedPayload = Types.BubbleSpawnedPayload

local WaveFeed = {}

WaveFeed.WaveIncoming = Signal.new() :: Signal.Signal<WaveIncomingPayload>
WaveFeed.BubbleSpawned = Signal.new() :: Signal.Signal<BubbleSpawnedPayload>

local currentWave: WaveIncomingPayload? = nil

function WaveFeed.current(): WaveIncomingPayload?
	return currentWave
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
	currentWave = payload :: WaveIncomingPayload
	WaveFeed.WaveIncoming:Fire(payload)
end)

Net.listen("BubbleSpawned", function(payload: any)
	if
		typeof(payload) ~= "table"
		or not isNumber(payload.id)
		or not isNumber(payload.generatorId)
		or typeof(payload.creatureId) ~= "string"
		or not isNumber(payload.seed)
		or not isNumber(payload.spawnTime)
		or typeof(payload.origin) ~= "CFrame"
	then
		return
	end
	WaveFeed.BubbleSpawned:Fire(payload)
end)

return WaveFeed
