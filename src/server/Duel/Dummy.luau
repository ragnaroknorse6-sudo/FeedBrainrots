--!strict
-- The practice opponent: uses a ready power, now and then only the basic
-- attack. It plays by the same rules as a player.

local Battle = require(script.Parent.Battle)
local Types = require(game:GetService("ReplicatedStorage").Shared.Types)

local Dummy = {}

-- Its next move, or nil if it can do nothing right now.
function Dummy.choose(
	battle: Battle.Battle,
	side: Battle.SideId,
	now: number,
	basicShare: number,
	rng: Random
): Types.DuelCommandPayload?
	local ready = {}
	for index = 2, #battle:fighter(side).powers do
		if battle:canUse(side, index, now) then
			table.insert(ready, index)
		end
	end
	if #ready > 0 and rng:NextNumber() >= basicShare then
		return { kind = "Power", index = ready[rng:NextInteger(1, #ready)] }
	end
	return if battle:canUse(side, 1, now) then { kind = "Power", index = 1 } else nil
end

return Dummy
