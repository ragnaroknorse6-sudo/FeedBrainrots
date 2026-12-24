--!strict
-- Element teams (Config.Teams). Pure.

local Config = require(script.Parent.Parent.Config)
local Types = require(script.Parent.Parent.Types)

local TEAMS = Config.Teams

local Teams = {}

local teamOf: { [string]: string } = {}
for _, team in TEAMS.Teams do
	for _, id in team.members do
		teamOf[id] = team.id
	end
end

-- The element of a creature, or nil.
function Teams.of(creatureId: string): string?
	return teamOf[creatureId]
end

-- How many different members of each team are in `creatures`.
function Teams.counts(creatures: { Types.CreatureRecord }): { [string]: number }
	local seen: { [string]: boolean } = {}
	local counts: { [string]: number } = {}
	for _, record in creatures do
		local team = teamOf[record.id]
		if team and not seen[record.id] then
			seen[record.id] = true
			counts[team] = (counts[team] or 0) + 1
		end
	end
	return counts
end

-- The income one team adds with `count` members: that of the highest step reached.
function Teams.bonus(count: number): number
	local best = 0
	for need, bonus in TEAMS.Bonus do
		if count >= need then
			best = math.max(best, bonus)
		end
	end
	return best
end

-- What the base's income is multiplied by.
function Teams.mult(creatures: { Types.CreatureRecord }): number
	local mult = 1
	for _, count in Teams.counts(creatures) do
		mult += Teams.bonus(count)
	end
	return mult
end

return Teams
