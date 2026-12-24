--!strict
-- Delivery Rush steps and pay (Config.Rush). Pure.

local Config = require(script.Parent.Parent.Config)

local RUSH = Config.Rush

local Rush = {}

-- Steps after one more trip, `elapsed` seconds after the last one.
function Rush.step(steps: number, elapsed: number): number
	if steps < 1 or Rush.over(elapsed) then
		return 1
	end
	return math.min(steps + 1, RUSH.MaxSteps)
end

-- A full bag can split one cart load into several deliveries.
function Rush.sameTrip(elapsed: number): boolean
	return elapsed < RUSH.SameTripSeconds
end

function Rush.over(elapsed: number): boolean
	return elapsed > RUSH.WindowSeconds
end

-- Cash for the trip that reached `steps`; the first only starts the rush.
function Rush.pay(steps: number, income: number): number
	if steps < 2 then
		return 0
	end
	return math.floor(steps * math.max(RUSH.MinCash, income * RUSH.PaySeconds))
end

return Rush
