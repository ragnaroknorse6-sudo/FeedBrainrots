--!strict
-- One running 1v1 battle (docs/DUEL_PLAN.md, DU4): whose creature is in, power
-- timers, swaps, fainting, the time limit and who won. The rules are in
-- Shared.Math.Duel. It knows no players, remotes or models, and every call
-- takes `now` (seconds), so tests can run a whole match at once.
--
-- A power lands a moment after the button, when its animation strikes. It is
-- lost if its creature faints first, and hits whoever is in by then.
--
--   local battle = Battle.new(teamA, teamB, event, now, seconds)
--   battle:act("A", { kind = "Power", index = 1 }, now) -- true if it happened
--   battle:step(now) -- "A", "B" or "Draw" once it is over

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Duel = require(ReplicatedStorage.Shared.Math.Duel)
local Types = require(ReplicatedStorage.Shared.Types)

type Fighter = Types.DuelFighter
type Command = Types.DuelCommandPayload

export type SideId = "A" | "B"
type Side = {
	fighters: { Fighter },
	active: number, -- index of the one fighting
	readyAt: { { number } }, -- per fighter, per power
	lockUntil: number, -- the last move is still playing
	swapAt: number, -- next swap allowed
}

local DUEL = Config.Duel
local SOLO = DUEL.Solo
local HEAL = DUEL.Effects.Heal

local Battle = {}
Battle.__index = Battle

type Hit = { at: number, side: SideId, fighter: Fighter, power: Types.PowerDef }

type Data = {
	sides: { [SideId]: Side },
	hits: { Hit }, -- on their way, the next one first
	event: string?, -- the weather, fixed for the match
	endsAt: number,
	outcome: Duel.Result?,
	version: number, -- goes up with every change worth sending
}
export type Battle = typeof(setmetatable({} :: Data, Battle))

local function newSide(fighters: { Fighter }, now: number): Side
	local readyAt = {}
	for i, fighter in fighters do
		readyAt[i] = table.create(#fighter.powers, now)
	end
	return { fighters = fighters, active = 1, readyAt = readyAt, lockUntil = now, swapAt = now }
end

function Battle.new(
	a: { Fighter },
	b: { Fighter },
	event: string?,
	now: number,
	seconds: number?
): Battle
	assert(#a > 0 and #b > 0, "[Battle] both sides need a creature")
	return setmetatable({
		sides = { A = newSide(a, now), B = newSide(b, now) } :: { [SideId]: Side },
		hits = {} :: { Hit },
		event = event,
		endsAt = now + (seconds or SOLO.Seconds),
		outcome = nil :: Duel.Result?,
		version = 1,
	}, Battle)
end

function Battle.enemy(side: SideId): SideId
	return if side == "A" then "B" else "A"
end

function Battle.fighter(self: Battle, side: SideId): Fighter
	local own = self.sides[side]
	return own.fighters[own.active]
end

-- A fainted creature makes way for the next one still standing.
local function bringNext(self: Battle, side: Side)
	if side.fighters[side.active].hp > 0 then
		return
	end
	local count = #side.fighters
	for step = 1, count - 1 do
		local index = (side.active + step - 1) % count + 1
		if side.fighters[index].hp > 0 then
			side.active = index
			self.version += 1
			return
		end
	end
end

local function settle(self: Battle, timeUp: boolean): Duel.Result?
	local a, b = self.sides.A, self.sides.B
	bringNext(self, a)
	bringNext(self, b)
	self.outcome = Duel.result(a.fighters, b.fighters, timeUp)
	if self.outcome then
		self.version += 1
	end
	return self.outcome
end

local function burn(self: Battle, now: number)
	for _, side in self.sides do
		for _, fighter in side.fighters do
			if Duel.tick(fighter, now) > 0 and fighter.hp <= 0 then
				self.version += 1
			end
		end
	end
end

-- Brings the battle up to `now`: hits that land, burns, fainting, the time
-- limit. Returns the result once there is one. Nothing changes after that.
function Battle.step(self: Battle, now: number): Duel.Result?
	if self.outcome then
		return self.outcome
	end
	local timeUp = now >= self.endsAt
	local at = math.min(now, self.endsAt)
	while self.hits[1] and self.hits[1].at <= at do
		local hit = table.remove(self.hits, 1) :: Hit
		burn(self, hit.at)
		if settle(self, false) then
			return self.outcome
		end
		if hit.fighter.hp > 0 then
			local target = self:fighter(Battle.enemy(hit.side))
			Duel.usePower(hit.power, hit.fighter, target, self.event, hit.at)
			self.version += 1
			if settle(self, false) then
				return self.outcome
			end
		end
	end
	burn(self, at)
	return settle(self, timeUp)
end

-- Whether the active creature could use this power now.
function Battle.canUse(self: Battle, sideId: SideId, index: number, now: number): boolean
	local side = self.sides[sideId]
	local fighter = side.fighters[side.active]
	local id = fighter.powers[index]
	if
		self.outcome
		or id == nil
		or now < side.lockUntil
		or now < side.readyAt[side.active][index]
		or Duel.isStunned(fighter, now)
	then
		return false
	end
	-- A heal that would do nothing is refused, not wasted.
	local power = Config.Powers[id]
	return power.effect ~= "Heal"
		or power.power > 0
		or (fighter.healsUsed < HEAL.MaxUses and fighter.hp < fighter.maxHp)
end

-- Whether that creature could come in now. A stunned one can't leave.
function Battle.canSwap(self: Battle, sideId: SideId, index: number, now: number): boolean
	local side = self.sides[sideId]
	local other = side.fighters[index]
	return self.outcome == nil
		and other ~= nil
		and index ~= side.active
		and other.hp > 0
		and now >= side.swapAt
		and now >= side.lockUntil
		and not Duel.isStunned(side.fighters[side.active], now)
end

local function send(self: Battle, hit: Hit)
	local index = 1
	while self.hits[index] and self.hits[index].at <= hit.at do
		index += 1
	end
	table.insert(self.hits, index, hit)
end

-- One move of a side. False, with nothing changed, if the rules forbid it.
function Battle.act(self: Battle, sideId: SideId, command: Command, now: number): boolean
	if self:step(now) then
		return false
	end
	local side = self.sides[sideId]
	local index = command.index
	if command.kind == "Swap" then
		if not self:canSwap(sideId, index, now) then
			return false
		end
		side.active = index
		side.swapAt = now + SOLO.SwapCooldown
	else
		if not self:canUse(sideId, index, now) then
			return false
		end
		local fighter = side.fighters[side.active]
		local power = Config.Powers[fighter.powers[index]]
		side.readyAt[side.active][index] = now + power.cooldown
		send(self, {
			at = now + Duel.hitSeconds(power),
			side = sideId,
			fighter = fighter,
			power = power,
		})
	end
	side.lockUntil = now + SOLO.MoveSeconds
	self.version += 1
	return true
end

-- What a client is told about a side. The power timers are left out for the
-- enemy (`own` false).
function Battle.view(self: Battle, sideId: SideId, own: boolean): Types.DuelSideView
	local side = self.sides[sideId]
	local fighters: { Types.DuelFighterView } = {}
	for i, fighter in side.fighters do
		fighters[i] = {
			id = fighter.creatureId,
			hp = fighter.hp,
			maxHp = fighter.maxHp,
			stunUntil = fighter.stunUntil,
			burnUntil = fighter.burnUntil,
			shieldUntil = if fighter.shield > 0 then fighter.shieldUntil else 0,
			boostUntil = math.max(fighter.boostUntil.atk, fighter.boostUntil.def),
			powers = if own then fighter.powers else nil,
			readyAt = if own then side.readyAt[i] else nil,
		}
	end
	return {
		active = side.active,
		lockUntil = side.lockUntil,
		swapAt = side.swapAt,
		fighters = fighters,
	}
end

return Battle
