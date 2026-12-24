--!strict
-- Duels, the creature battles (docs/DUEL_PLAN.md). So far (DU3) it finds the
-- arenas and checks that their markers are all there. An arena with a missing
-- marker is left out, with a warning naming it. Matches come in DU4 to DU6.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local DuelIsland = require(ReplicatedStorage.Shared.Util.DuelIsland)

local islands: { DuelIsland.Island } = {}

local DuelService = {}

-- The arenas a match can be played on.
function DuelService.islands(): { DuelIsland.Island }
	return islands
end

function DuelService.start()
	for _, model in DuelIsland.models() do
		local island, missing = DuelIsland.read(model)
		if island then
			table.insert(islands, island)
		else
			warn(`[DuelService] {model:GetFullName()} lacks {table.concat(missing, ", ")}`)
		end
	end
	if #islands == 0 then
		warn("[DuelService] no usable duel arena in this place: duels are off")
	end
end

return DuelService
