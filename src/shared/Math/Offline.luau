--!strict
-- Offline cash (step 6.2a). Pure.

local Offline = {}

-- Cash for `away` seconds at `share` of `perSec`, and the seconds that paid
-- (never more than `cap`). A clock that went back pays nothing.
function Offline.earn(perSec: number, away: number, share: number, cap: number): (number, number)
	local seconds = math.clamp(away, 0, cap)
	return math.floor(perSec * share * seconds), seconds
end

-- "3h 12m", "12m".
function Offline.duration(seconds: number): string
	local minutes = math.max(seconds, 0) // 60
	local hours = minutes // 60
	return if hours > 0 then `{hours}h {minutes % 60}m` else `{minutes}m`
end

return Offline
