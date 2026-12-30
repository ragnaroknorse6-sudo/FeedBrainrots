--!strict
-- The Creature of the Hour (Config.Star), worked out from the server clock.

local Config = require(script.Parent.Parent.Config)

local STAR = Config.Star

local Star = {}

local pool: { string } = {}
for id, def in Config.Creatures :: any do
	if STAR.Rarities[def.rarity] and not def.adminOnly then
		table.insert(pool, id)
	end
end
table.sort(pool) -- the same order on every server

local cachedHour = -1
local cachedId = pool[1]

-- The creature of an hour. Each round of the pool is shuffled its own way.
function Star.ofHour(hour: number): string
	local order = table.clone(pool)
	Random.new(hour // #pool):Shuffle(order)
	return order[hour % #pool + 1]
end

-- The creature at server time `now`.
function Star.current(now: number): string
	local hour = now // STAR.Seconds
	if hour ~= cachedHour then
		cachedHour = hour
		cachedId = Star.ofHour(hour)
	end
	return cachedId
end

-- What a creature's income is multiplied by at `now`.
function Star.mult(creatureId: string, now: number): number
	return if creatureId == Star.current(now) then STAR.IncomeMult else 1
end

return Star
