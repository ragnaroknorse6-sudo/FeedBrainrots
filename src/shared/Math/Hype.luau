--!strict
-- Pure math of the hype bar and God Mode (Config.Hype).

local Config = require(script.Parent.Parent.Config)

local HYPE = Config.Hype
local GOD = HYPE.God

local Hype = {}

-- Points for one event of `kind`; `since` = seconds since the last that counted.
function Hype.gain(kind: string, since: number): number
	local gain = HYPE.Gains[kind]
	return if gain and since >= gain.every then gain.points else 0
end

function Hype.add(hype: number, points: number): number
	return math.min(hype + points, HYPE.Max)
end

-- The bar `seconds` later; `idle` = seconds since the last gain.
function Hype.drain(hype: number, idle: number, seconds: number): number
	if idle < HYPE.HoldSeconds then
		return hype
	end
	return math.max(hype - HYPE.DrainPerSecond * seconds, 0)
end

-- The most one God Mode adds to what is collected; `perSec` = income before it.
function Hype.budget(perSec: number): number
	return math.max(perSec * GOD.BonusSeconds, GOD.MinBonus)
end

-- Extra cash for collecting `amount` with `left` of that budget.
function Hype.bonus(amount: number, left: number): number
	return math.clamp(amount * (GOD.CollectMult - 1), 0, math.max(left, 0))
end

return Hype
