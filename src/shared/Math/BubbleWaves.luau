--!strict
-- Wave timing for Bubble Catch. Pure: the caller passes the Random, the
-- tuning (Config.Bubbles) and the current event id.
--
--   roll(rng, tuning, eventId) -> (interval, count)
--
-- interval: seconds to wait before the wave fires. count: bubbles in it.
-- An event only scales these through tuning.EventMultipliers[eventId];
-- an unknown or nil event changes nothing.
--
--   hasRoom(live, maxLive) -> whether another bubble may be out. The server
--   passes the count of every generator's bubbles together.

export type Multipliers = { interval: number, burst: number }

export type Tuning = {
	WaveIntervalMin: number,
	WaveIntervalMax: number,
	BurstMin: number,
	BurstMax: number,
	EventMultipliers: { [string]: Multipliers },
}

local NONE: Multipliers = table.freeze({ interval = 1, burst = 1 })

local BubbleWaves = {}

function BubbleWaves.multipliers(tuning: Tuning, eventId: string?): Multipliers
	if eventId == nil then
		return NONE
	end
	return tuning.EventMultipliers[eventId] or NONE
end

function BubbleWaves.roll(rng: Random, tuning: Tuning, eventId: string?): (number, number)
	local m = BubbleWaves.multipliers(tuning, eventId)
	local interval = rng:NextNumber(tuning.WaveIntervalMin, tuning.WaveIntervalMax) * m.interval
	local count =
		math.max(1, math.round(rng:NextInteger(tuning.BurstMin, tuning.BurstMax) * m.burst))
	return interval, count
end

function BubbleWaves.hasRoom(live: number, maxLive: number): boolean
	return live < maxLive
end

return BubbleWaves
