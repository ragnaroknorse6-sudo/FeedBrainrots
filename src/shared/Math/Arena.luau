--!strict
-- The arena fight's small rules (Config.Arena): what an ability costs, how long
-- it rests, the timing windows and where the ticks of the timing bars are.
-- Server and client run the same code, so a tick stops where the player saw it.

local Config = require(script.Parent.Parent.Config)
local Duel = require(script.Parent.Duel)
local Types = require(script.Parent.Parent.Types)

type PowerDef = Types.PowerDef

local ARENA = Config.Arena
local CLASH = ARENA.Clash
local ULTIMATE = ARENA.Ultimate
local SLOTS = ARENA.Slots
local MIDDLE = 0.5

local Arena = {}

function Arena.cost(power: PowerDef): number
	if power.cooldown <= 0 and not power.once then
		return 0
	end
	for _, row in ARENA.Energy.Costs do
		if power.power <= row.power then
			return row.energy
		end
	end
	return 0
end

-- `again`: the same ability as the one used before; nil: nothing before it.
function Arena.cooldown(power: PowerDef, again: boolean?): number
	if again == nil then
		return power.cooldown
	end
	local rule = ARENA.Cooldown
	return power.cooldown * (if again then rule.RepeatMult else rule.DifferentMult)
end

-- Why an ability can never be used by this creature, or nil.
function Arena.lockedAt(index: number, level: number, id: string): string?
	if index == SLOTS.SecondElement and level < Config.Duel.SecondPowerLevel then
		return `Level {Config.Duel.SecondPowerLevel}`
	elseif Duel.isEmpty(Config.Powers[id]) then
		return "Soon"
	end
	return nil
end

-- How early a dodge and a counter may be pressed.
function Arena.windows(tier: number, late: boolean): (number, number)
	local row = ARENA.Tiers[tier]
	local mult = if late then ARENA.Match.LateWindowMult else 1
	return row.dodge * mult, row.counter * mult
end

-- The ultimate's bar -----------------------------------------------------------

-- Where a tick is, 0 to 1, that runs from end to end and back.
function Arena.sweep(elapsed: number, seconds: number): number
	local turns = math.max(elapsed, 0) / seconds
	local part = turns % 2
	return if part <= 1 then part else 2 - part
end

export type Zone = { id: string, reach: number, cut: number }

-- The zones of a round, from the middle out.
function Arena.zones(round: number, tier: number): { Zone }
	local list: { Zone } = {}
	for _, zone in ULTIMATE.Zones do
		if tier <= (zone.lastTier or math.huge) then
			table.insert(list, {
				id = zone.id,
				reach = zone.reach * ULTIMATE.RoundScale[round],
				cut = zone.cut,
			})
		end
	end
	return list
end

-- The share of the damage a tick stopped at `position` takes away.
function Arena.cut(position: number, round: number, tier: number): number
	for _, zone in Arena.zones(round, tier) do
		if math.abs(position - MIDDLE) <= zone.reach then
			return zone.cut
		end
	end
	return 0
end

-- The clash bar ------------------------------------------------------------------

-- How uneven the tick runs; worse for a hurt creature.
function Arena.jitter(hpShare: number): number
	return CLASH.JitterHurt + (CLASH.Jitter - CLASH.JitterHurt) * math.clamp(hpShare, 0, 1)
end

local function baseSpeed(position: number): number
	local share = (position - CLASH.SlowUntil) / (CLASH.FastFrom - CLASH.SlowUntil)
	return CLASH.SlowSpeed + (CLASH.FastSpeed - CLASH.SlowSpeed) * math.clamp(share, 0, 1)
end

-- The tick's whole run: its position every StepSeconds. It bounces at the ends.
function Arena.clashPath(
	seed: number,
	jitter: number,
	speedMult: number,
	seconds: number
): { number }
	local step = CLASH.StepSeconds
	local count = math.ceil(seconds / step) + 1
	local path = table.create(count, 0)
	local position, direction = 0, 1
	for i = 2, count do
		local time = i * step
		local noise = math.noise(time * CLASH.NoiseFrequency, seed) * 2 * CLASH.Noise
		local uneven = 1
			+ jitter * math.sin(time * CLASH.JitterFrequency + seed)
			+ math.clamp(noise, -CLASH.Noise, CLASH.Noise)
		position += direction * baseSpeed(position) * speedMult * uneven * step
		if position >= 1 then
			position, direction = 2 - position, -1
		elseif position <= 0 then
			position, direction = -position, 1
		end
		path[i] = math.clamp(position, 0, 1)
	end
	return path
end

function Arena.clashAt(path: { number }, elapsed: number): number
	local at = math.clamp(elapsed / CLASH.StepSeconds + 1, 1, #path)
	local low = math.floor(at)
	local high = math.min(low + 1, #path)
	return path[low] + (path[high] - path[low]) * (at - low)
end

return Arena
