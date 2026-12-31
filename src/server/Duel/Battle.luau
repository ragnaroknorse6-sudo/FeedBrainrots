--!strict
-- One running 1v1 fight (docs/COMBAT_DECISIONS.md): attacks and their windup,
-- energy, cooldowns, dodging, countering, swapping, the ultimate and its timing
-- bars, the clash, knockouts and who won. It knows no players, remotes or
-- models, and every call takes `now` (seconds), so tests can run a whole match.
--
-- The fight has its own clock, which stands still while an ultimate, a clash or
-- a knockout plays. Everything in here is on that clock, except `barAt` and
-- `phaseUntil`. Views and events are turned back into the caller's time.
--
-- A hit is settled MaxLag after it lands, so that a dodge or counter that was
-- pressed in time but arrived late still counts.
--
--   local battle = Battle.new(teamA, teamB, { event = weather, tier = 1 }, now)
--   battle:act("A", { kind = "Ability", index = 1, at = now }, now) -- true if it happened
--   battle:step(now) -- "A", "B" or "Draw" once it is over

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Arena = require(ReplicatedStorage.Shared.Math.Arena)
local Config = require(ReplicatedStorage.Shared.Config)
local Duel = require(ReplicatedStorage.Shared.Math.Duel)
local Types = require(ReplicatedStorage.Shared.Types)

type Fighter = Types.DuelFighter
type Command = Types.DuelCommandPayload
type SceneEvent = Types.DuelSceneEvent

export type SideId = "A" | "B"
export type Phase = "Fight" | "Ultimate" | "Clash" | "Drop"
export type Options = { event: string?, tier: number?, seconds: number?, rng: Random? }

local ARENA = Config.Arena
local ENERGY = ARENA.Energy
local ATTACK = ARENA.Attack
local COOLDOWN = ARENA.Cooldown
local DODGE = ARENA.Dodge
local COUNTER = ARENA.Counter
local BONUS = ARENA.Bonus
local SWAP = ARENA.Swap
local GAUGE = ARENA.Gauge
local MATCH = ARENA.Match
local ULTIMATE = ARENA.Ultimate
local CLASH = ARENA.Clash
local BASIC = ARENA.Slots.Basic
local HEAL = Config.Duel.Effects.Heal
local NEVER = -math.huge
local FULL = 1 - 1e-6 -- a gauge this full counts as full

local COLOURS: { [SideId]: Types.DuelSide } = { A = "Blue", B = "Red" }

-- A press of dodge or counter: the last one of each side matters.
type Press = { kind: "Dodge" | "Counter", at: number, used: boolean }
type Side = {
	fighters: { Fighter },
	active: number, -- index of the one fighting
	readyAt: { { number } }, -- per fighter, per ability
	restUntil: { number }, -- per fighter, after being swapped out
	ultimateUsed: { boolean },
	lastPower: string?,
	energy: number,
	energyAt: number, -- energy is counted up to here
	charging: boolean,
	gauge: number, -- 1 = full
	lockUntil: number, -- the last attack is still playing
	swappedAt: number,
	press: Press?,
	pressReady: { Dodge: number, Counter: number },
	dodgedAt: number, -- the last perfect dodge
	dashReady: number,
	ultimateAt: number?, -- pressed, and still open to a clash
}
export type Hit = {
	at: number,
	from: number, -- when it was started
	side: SideId,
	id: string,
	power: Types.PowerDef,
	mult: number,
}
-- One player's timing bar. Times are the caller's, not the fight's.
type Bar = {
	kind: "Defend" | "Attack" | "Clash",
	round: number,
	startedAt: number,
	seconds: number,
	sweep: number,
	seed: number,
	jitter: number,
	speed: number,
	path: { number }?,
	tapped: number?,
	results: { number },
	theirs: number?,
	won: boolean?,
}

local Battle = {}
Battle.__index = Battle

type Data = {
	sides: { [SideId]: Side },
	hits: { Hit }, -- on their way, the next one first
	event: string?, -- the weather, fixed for the match
	tier: number, -- Config.Arena.Tiers row
	rng: Random,
	endsAt: number,
	offset: number, -- the caller's time minus the fight's
	pausedAt: number?, -- fight time it stands still at
	phase: Phase,
	phaseUntil: number, -- the caller's time
	attacker: SideId?, -- Ultimate, and the winner of a Clash
	bars: { [SideId]: Bar },
	striking: boolean, -- the bars are done, the ultimate comes down
	rematched: boolean,
	far: boolean,
	outcome: Duel.Result?,
	version: number, -- goes up with every change worth sending
	events: { SceneEvent }, -- since the last takeEvents
}
export type Battle = typeof(setmetatable({} :: Data, Battle))

local function newSide(fighters: { Fighter }, now: number): Side
	local readyAt, restUntil, used = {}, {}, {}
	for i, fighter in fighters do
		readyAt[i] = table.create(#fighter.powers, now)
		restUntil[i] = NEVER
		used[i] = false
	end
	return {
		fighters = fighters,
		active = 1,
		readyAt = readyAt,
		restUntil = restUntil,
		ultimateUsed = used,
		lastPower = nil,
		energy = ENERGY.Start,
		energyAt = now,
		charging = false,
		gauge = 0,
		lockUntil = now,
		swappedAt = NEVER,
		press = nil,
		pressReady = { Dodge = now, Counter = now },
		dodgedAt = NEVER,
		dashReady = now,
		ultimateAt = nil,
	}
end

function Battle.new(a: { Fighter }, b: { Fighter }, options: Options, now: number): Battle
	assert(#a > 0 and #b > 0, "[Battle] both sides need a creature")
	return setmetatable({
		sides = { A = newSide(a, now), B = newSide(b, now) } :: { [SideId]: Side },
		hits = {} :: { Hit },
		event = options.event,
		tier = options.tier or 1,
		rng = options.rng or Random.new(),
		endsAt = now + (options.seconds or MATCH.Seconds),
		offset = 0,
		pausedAt = nil :: number?,
		phase = "Fight" :: Phase,
		phaseUntil = 0,
		attacker = nil :: SideId?,
		bars = {} :: { [SideId]: Bar },
		striking = false,
		rematched = false,
		far = true,
		outcome = nil :: Duel.Result?,
		version = 1,
		events = {} :: { SceneEvent },
	}, Battle)
end

function Battle.enemy(side: SideId): SideId
	return if side == "A" then "B" else "A"
end

function Battle.fighter(self: Battle, side: SideId): Fighter
	local own = self.sides[side]
	return own.fighters[own.active]
end

-- The fight's clock.
function Battle.clock(self: Battle, now: number): number
	return self.pausedAt or now - self.offset
end

local function pause(self: Battle, now: number)
	if self.pausedAt == nil then
		self.pausedAt = now - self.offset
	end
end

local function resume(self: Battle, now: number)
	local at = self.pausedAt
	if at then
		self.offset = now - at
		self.pausedAt = nil
	end
	self.phase = "Fight"
	self.attacker = nil
	self.striking = false
	table.clear(self.bars)
	self.version += 1
	table.insert(self.events, { kind = "Resume" } :: SceneEvent)
end

local function tell(self: Battle, event: SceneEvent)
	table.insert(self.events, event)
	self.version += 1
end

-- What happened since the last call, for everyone who is watching.
function Battle.takeEvents(self: Battle): { SceneEvent }
	local list = self.events
	self.events = {}
	return list
end

function Battle.isLate(self: Battle, clock: number): boolean
	return clock >= self.endsAt - MATCH.LateSeconds
end

-- Small changes to a side -------------------------------------------------------

local function gainEnergy(self: Battle, side: Side, clock: number)
	local rate = ENERGY.PerSecond
		* (if side.charging then ENERGY.ChargeMult else 1)
		* (if self:isLate(clock) then MATCH.LateEnergyMult else 1)
	local seconds = math.max(clock - side.energyAt, 0)
	side.energy = math.min(side.energy + rate * seconds, ENERGY.Max)
	side.energyAt = math.max(side.energyAt, clock)
end

local function setCharging(self: Battle, side: Side, on: boolean, clock: number)
	if side.charging ~= on then
		gainEnergy(self, side, clock)
		side.charging = on
		self.version += 1
	end
end

local function fillGauge(side: Side, amount: number)
	side.gauge = math.min(side.gauge + amount, 1)
end

local function cutCooldowns(side: Side, seconds: number)
	for _, timers in side.readyAt do
		for i, at in timers do
			timers[i] = at - seconds -- a once-only one is math.huge and stays
		end
	end
end

local function dropHits(self: Battle, side: SideId?)
	for i = #self.hits, 1, -1 do
		if side == nil or self.hits[i].side == side then
			table.remove(self.hits, i)
		end
	end
end

-- Takes HP off the active creature, and fills its side's gauge for it.
local function hurt(side: Side, fighter: Fighter, before: number)
	local lost = before - fighter.hp
	fillGauge(side, GAUGE.PerHpLost * lost / fighter.maxHp)
	return lost
end

local function stun(self: Battle, sideId: SideId, seconds: number, clock: number)
	local side = self.sides[sideId]
	if Duel.applyEffect(self:fighter(sideId), "Stun", clock, { seconds = seconds }) then
		setCharging(self, side, false, clock)
		dropHits(self, sideId)
		tell(self, { kind = "Effect", side = COLOURS[sideId], effect = "Stun" })
	end
end

-- Knockouts ----------------------------------------------------------------------

-- The first creature still standing, in the order the player picked them.
local function nextUp(side: Side): number?
	for i, fighter in side.fighters do
		if fighter.hp > 0 then
			return i
		end
	end
	return nil
end

-- Looks for fainted creatures and for the end. `launch`: an ultimate or a
-- counter did it, so they fly off the island.
local function settle(self: Battle, now: number, launch: boolean, timeUp: boolean): Duel.Result?
	if self.phase == "Drop" and not timeUp then
		return nil
	end
	local down = false
	for id, side in self.sides do
		if side.fighters[side.active].hp <= 0 then
			down = true
			side.charging = false
			side.ultimateAt = nil
			tell(self, { kind = "Down", side = COLOURS[id], launch = launch })
		end
	end
	self.outcome = Duel.result(self.sides.A.fighters, self.sides.B.fighters, timeUp)
	if self.outcome then
		self.version += 1
	elseif down then
		dropHits(self)
		pause(self, now)
		self.phase = "Drop"
		self.phaseUntil = now + MATCH.DropSeconds
		table.clear(self.bars)
		self.version += 1
	end
	return self.outcome
end

local function finishDrop(self: Battle, now: number)
	local clock = self:clock(now)
	for id, side in self.sides do
		if side.fighters[side.active].hp <= 0 then
			side.active = nextUp(side) or side.active
			side.lockUntil = clock
			tell(self, { kind = "Drop", side = COLOURS[id] })
		end
	end
	resume(self, now)
end

local function burn(self: Battle, clock: number)
	for _, side in self.sides do
		for i, fighter in side.fighters do
			local before = fighter.hp
			if Duel.tick(fighter, clock) > 0 and i == side.active then
				hurt(side, fighter, before)
			end
		end
	end
end

-- Hits ---------------------------------------------------------------------------

-- The bonus of a hit that lands at the right moment.
local function bonusOf(self: Battle, hit: Hit): number
	local own, foe = self.sides[hit.side], self.sides[Battle.enemy(hit.side)]
	if hit.at - own.dodgedAt <= BONUS.DodgeSeconds then
		own.dodgedAt = NEVER
		return BONUS.DodgeMult
	end
	local press = foe.press
	if
		press
		and not press.used
		and press.at < hit.from
		and hit.at - press.at <= BONUS.MissSeconds
	then
		own.energy = math.min(own.energy + BONUS.MissEnergy, ENERGY.Max)
	else
		for _, other in self.hits do
			if other.side ~= hit.side and other.from <= hit.at then
				fillGauge(own, BONUS.WindupGauge)
				break
			end
		end
	end
	return 1
end

local function land(self: Battle, hit: Hit)
	local targetId = Battle.enemy(hit.side)
	local own, foe = self.sides[hit.side], self.sides[targetId]
	local user, target = self:fighter(hit.side), self:fighter(targetId)
	local power = hit.power

	if power.power <= 0 then -- a shield or a heal
		Duel.usePower(power, user, target, self.event, hit.at, hit.mult)
		tell(self, { kind = "Effect", side = COLOURS[hit.side], effect = power.effect })
		return
	end

	local press = foe.press
	local dodge, counter = Arena.windows(self.tier, self:isLate(hit.at))
	if press and not press.used and press.at <= hit.at and not Duel.isStunned(target, press.at) then
		local early = hit.at - press.at
		if press.kind == "Dodge" and early <= dodge then
			press.used = true
			foe.energy = math.min(foe.energy + DODGE.Refund, ENERGY.Max)
			foe.dodgedAt = hit.at
			tell(self, { kind = "Dodge", side = COLOURS[targetId] })
			return
		elseif press.kind == "Counter" and early <= counter then
			press.used = true
			local before = user.hp
			local stopped = Duel.damage(power, user, target, self.event) * hit.mult
			Duel.hurt(user, stopped * COUNTER.Share, hit.at)
			local lost = hurt(own, user, before)
			fillGauge(foe, GAUGE.Counter)
			cutCooldowns(foe, COOLDOWN.CounterCut)
			tell(self, { kind = "Counter", side = COLOURS[targetId], amount = lost })
			stun(self, hit.side, COUNTER.StunSeconds, hit.at)
			return
		end
	end

	local element = Duel.elementOf(power, user.element)
	local strength = Duel.elementMult(element, target.element)
	local mult = hit.mult * bonusOf(self, hit)
	-- Swapped in to take it: half damage if its element beats the attack's.
	if foe.swappedAt >= hit.from and strength < 1 then
		mult *= SWAP.CoverMult / strength
	end
	local before = target.hp
	Duel.usePower(power, user, target, self.event, hit.at, mult)
	setCharging(self, foe, false, hit.at)
	if Duel.isStunned(target, hit.at) then
		dropHits(self, targetId)
	end
	if strength > 1 then
		fillGauge(own, GAUGE.StrongHit)
	end
	cutCooldowns(own, COOLDOWN.HitCut)
	tell(self, {
		kind = "Hit",
		side = COLOURS[targetId],
		amount = hurt(foe, target, before),
		mult = strength,
		element = element,
		effect = power.effect,
	})
end

-- The ultimate -------------------------------------------------------------------

local function bar(kind: "Defend" | "Attack" | "Clash", round: number, startedAt: number): Bar
	local made: Bar = {
		kind = kind,
		round = round,
		startedAt = startedAt,
		seconds = CLASH.Seconds,
		sweep = 1,
		seed = 0,
		jitter = 0,
		speed = 1,
		path = nil,
		tapped = nil,
		results = {},
		theirs = nil,
		won = nil,
	}
	return made
end

local function startRound(self: Battle, round: number, startedAt: number)
	local attacker = self.attacker :: SideId
	local base = ARENA.Tiers[self.tier].sweep
	local last = self.bars[attacker]
	local hurry = if last and last.tapped
		then Arena.cut(last.tapped, last.round, self.tier) * ULTIMATE.AttackerHurry
		else 0
	for id in self.sides do
		local made = bar(if id == attacker then "Attack" else "Defend", round, startedAt)
		made.sweep = if id == attacker then base else base / (1 + hurry)
		made.seconds = made.sweep * 2 -- there and back once
		made.results = if self.bars[id] then self.bars[id].results else {}
		self.bars[id] = made
	end
	self.version += 1
end

local function startUltimate(self: Battle, attacker: SideId, now: number)
	pause(self, now)
	local side = self.sides[attacker]
	side.gauge = 0
	side.ultimateUsed[side.active] = true
	self.phase = "Ultimate"
	self.attacker = attacker
	tell(self, {
		kind = "Ultimate",
		side = COLOURS[attacker],
		element = self:fighter(attacker).element,
	})
	startRound(self, 1, now + ULTIMATE.IntroSeconds)
end

local function startClashBars(self: Battle, startedAt: number, seconds: number, speed: number)
	for id, side in self.sides do
		local fighter = side.fighters[side.active]
		local made = bar("Clash", 1, startedAt)
		made.seconds = seconds
		made.seed = self.rng:NextInteger(1, 1000)
		made.jitter = Arena.jitter(fighter.hp / fighter.maxHp)
		made.speed = speed
		made.path = Arena.clashPath(made.seed, made.jitter, speed, seconds)
		self.bars[id] = made
	end
	self.version += 1
end

local function startClash(self: Battle, now: number)
	pause(self, now)
	for _, side in self.sides do
		side.gauge = 0
		side.ultimateUsed[side.active] = true
	end
	self.phase = "Clash"
	self.rematched = false
	tell(self, { kind = "Clash" })
	startClashBars(self, now + CLASH.IntroSeconds, CLASH.Seconds, 1)
end

local function startStrike(self: Battle, now: number)
	self.striking = true
	-- A creature with its own ultimate effect takes as long as that effect.
	local fx = Config.CreatureFx.Creatures[self:fighter(self.attacker :: SideId).creatureId]
	self.phaseUntil = now + (if fx then fx.strikeSeconds else ULTIMATE.StrikeSeconds)
	tell(self, {
		kind = "Strike",
		side = COLOURS[self.attacker :: SideId],
		element = self:fighter(self.attacker :: SideId).element,
		at = self.phaseUntil,
	})
end

-- The ultimate comes down. `cut`: the share of it that was defended away.
local function strike(self: Battle, cut: number, now: number)
	local attacker = self.attacker :: SideId
	local targetId = Battle.enemy(attacker)
	local user, target = self:fighter(attacker), self:fighter(targetId)
	local clock = self:clock(now)
	local power: Types.PowerDef =
		{ name = "Ultimate", power = ULTIMATE.Power, cooldown = 0, clip = "AoE" }
	local before = target.hp
	if cut < 1 then
		Duel.usePower(power, user, target, self.event, clock, 1 - cut)
	end
	tell(self, {
		kind = "Hit",
		side = COLOURS[targetId],
		amount = hurt(self.sides[targetId], target, before),
		mult = Duel.elementMult(user.element, target.element),
		element = user.element,
	})
	if target.hp > 0 then
		resume(self, now)
	end
	settle(self, now, true, false)
end

-- Whether both ticks have stopped, or time has run out.
local function barsDone(self: Battle, now: number): boolean
	local done = true
	for _, one in self.bars do
		local over = now >= one.startedAt + one.seconds + ARENA.MaxLag
		done = done and (one.tapped ~= nil or over)
	end
	return done
end

local function stepUltimate(self: Battle, now: number)
	local defend = self.bars[Battle.enemy(self.attacker :: SideId)]
	if self.striking then
		if now >= self.phaseUntil then
			local total = 0
			for _, cut in defend.results do
				total += cut
			end
			strike(self, total / ULTIMATE.Rounds, now)
		end
	elseif barsDone(self, now) then
		local cut = if defend.tapped then Arena.cut(defend.tapped, defend.round, self.tier) else 0
		table.insert(defend.results, cut)
		if defend.round < ULTIMATE.Rounds then
			startRound(self, defend.round + 1, now + ULTIMATE.GapSeconds)
		else
			startStrike(self, now)
		end
	end
end

local function clashScore(one: Bar): number
	if one.tapped then
		return one.tapped
	end
	local last = Arena.clashAt(one.path :: { number }, one.seconds)
	return math.max(last - CLASH.LatePenalty, 0)
end

local function stepClash(self: Battle, now: number)
	local a, b = self.bars.A, self.bars.B
	if self.striking then
		if now >= self.phaseUntil then
			strike(self, 0, now)
		end
	elseif self.attacker then -- both results are showing
		if now >= self.phaseUntil then
			startStrike(self, now)
		end
	elseif barsDone(self, now) then
		local scoreA, scoreB = clashScore(a), clashScore(b)
		if math.abs(scoreA - scoreB) <= CLASH.TieShare and not self.rematched then
			self.rematched = true
			startClashBars(
				self,
				now + ULTIMATE.GapSeconds,
				CLASH.RematchSeconds,
				CLASH.RematchSpeed
			)
			return
		end
		local first = if scoreA == scoreB then self.rng:NextNumber() < 0.5 else scoreA > scoreB
		self.attacker = if first then "A" else "B"
		a.tapped, a.theirs, a.won = scoreA, scoreB, first
		b.tapped, b.theirs, b.won = scoreB, scoreA, not first
		self.phaseUntil = now + CLASH.ShowSeconds
		self.version += 1
	end
end

-- An ultimate starts once nobody can clash with it any more.
local function checkUltimates(self: Battle, clock: number, now: number): boolean
	local a, b = self.sides.A.ultimateAt, self.sides.B.ultimateAt
	if a and b then
		startClash(self, now)
	elseif a and clock >= a + ULTIMATE.ClashSeconds then
		startUltimate(self, "A", now)
	elseif b and clock >= b + ULTIMATE.ClashSeconds then
		startUltimate(self, "B", now)
	else
		return false
	end
	self.sides.A.ultimateAt, self.sides.B.ultimateAt = nil, nil
	return true
end

-- Time ---------------------------------------------------------------------------

local function stepFight(self: Battle, now: number)
	local clock = math.min(self:clock(now), self.endsAt)
	while self.hits[1] and self.hits[1].at + ARENA.MaxLag <= clock do
		local hit = table.remove(self.hits, 1) :: Hit
		burn(self, hit.at)
		if settle(self, now, false, false) or self.phase ~= "Fight" then
			return
		end
		-- A counter may launch its attacker off the island.
		local count = #self.events
		land(self, hit)
		local countered = false
		for i = count + 1, #self.events do
			countered = countered or self.events[i].kind == "Counter"
		end
		if settle(self, now, countered, false) or self.phase ~= "Fight" then
			return
		end
	end
	burn(self, clock)
	for _, side in self.sides do
		gainEnergy(self, side, clock)
	end
	if settle(self, now, false, clock >= self.endsAt) or self.phase ~= "Fight" then
		return
	end
	checkUltimates(self, clock, now)
end

-- Brings the fight up to `now`. Returns the result once there is one. Nothing
-- changes after that.
function Battle.step(self: Battle, now: number): Duel.Result?
	if self.outcome then
		return self.outcome
	end
	if self.phase == "Ultimate" then
		stepUltimate(self, now)
	elseif self.phase == "Clash" then
		stepClash(self, now)
	elseif self.phase == "Drop" and now >= self.phaseUntil then
		finishDrop(self, now)
	end
	if self.outcome == nil and self.phase == "Fight" then
		stepFight(self, now)
	end
	return self.outcome
end

-- A side gives up or left.
function Battle.forfeit(self: Battle, loser: SideId)
	if self.outcome == nil then
		self.outcome = Battle.enemy(loser)
		self.version += 1
	end
end

-- Commands -------------------------------------------------------------------------

-- Whether the active creature could use this ability now.
function Battle.canUse(self: Battle, sideId: SideId, index: number, now: number): boolean
	local side = self.sides[sideId]
	local fighter = side.fighters[side.active]
	local id = fighter.powers[index]
	local clock = self:clock(now)
	if
		self.outcome
		or self.phase ~= "Fight"
		or id == nil
		or side.ultimateAt
		or Arena.lockedAt(index, fighter.level, id)
		or clock < side.lockUntil
		or clock < side.readyAt[side.active][index]
		or Duel.isStunned(fighter, clock)
	then
		return false
	end
	local power = Config.Powers[id]
	gainEnergy(self, side, clock)
	if side.energy < Arena.cost(power) then
		return false
	end
	-- A heal that would do nothing is refused, not wasted.
	return power.effect ~= "Heal"
		or power.power > 0
		or (fighter.healsUsed < HEAL.MaxUses and fighter.hp < fighter.maxHp)
end

function Battle.canSwap(self: Battle, sideId: SideId, index: number, now: number): boolean
	local side = self.sides[sideId]
	local other = side.fighters[index]
	local clock = self:clock(now)
	return self.outcome == nil
		and self.phase == "Fight"
		and other ~= nil
		and index ~= side.active
		and other.hp > 0
		and side.ultimateAt == nil
		and clock >= side.restUntil[index]
		and not Duel.isStunned(side.fighters[side.active], clock)
end

function Battle.canUltimate(self: Battle, sideId: SideId, now: number): boolean
	local side = self.sides[sideId]
	return self.outcome == nil
		and self.phase == "Fight"
		and side.gauge >= FULL
		and side.ultimateAt == nil
		and not side.ultimateUsed[side.active]
		and not Duel.isStunned(side.fighters[side.active], self:clock(now))
end

local function useAbility(self: Battle, sideId: SideId, index: number, now: number): boolean
	if not self:canUse(sideId, index, now) then
		return false
	end
	local side = self.sides[sideId]
	local fighter = side.fighters[side.active]
	local clock = self:clock(now)
	local id = fighter.powers[index]
	local power = Config.Powers[id]
	setCharging(self, side, false, clock)
	side.energy -= Arena.cost(power)

	local trick: ("Delay" | "Feint")? = nil
	local windup = ATTACK.Windup[power.clip]
	if index ~= BASIC then
		local again = if side.lastPower then side.lastPower == id else nil
		side.lastPower = id
		side.readyAt[side.active][index] = if power.once
			then math.huge
			else clock + Arena.cooldown(power, again)
		if
			power.power > 0
			and self.tier >= ATTACK.TrickTier
			and self.rng:NextNumber() < ATTACK.TrickChance
		then
			trick = if self.rng:NextNumber() < 0.5 then "Delay" else "Feint"
			windup += if trick == "Delay" then ATTACK.DelaySeconds else ATTACK.FeintSeconds
		end
	end
	if power.power > 0 and self.far then
		windup += ATTACK.FarSeconds
	end
	local hit: Hit = {
		at = clock + windup,
		from = clock,
		side = sideId,
		id = id,
		power = power,
		mult = if fighter.empowered[id] then Config.Duel.EmpowerMult else 1,
	}
	local place = 1
	while self.hits[place] and self.hits[place].at <= hit.at do
		place += 1
	end
	table.insert(self.hits, place, hit)
	side.lockUntil = clock + math.max(ATTACK.MoveSeconds, windup + ATTACK.AfterHit)
	tell(self, {
		kind = "Attack",
		side = COLOURS[sideId],
		at = hit.at + self.offset,
		clip = power.clip,
		power = id,
		trick = trick,
		element = Duel.elementOf(power, fighter.element),
		amount = power.power,
		far = self.far,
	})
	return true
end

local function swap(self: Battle, sideId: SideId, index: number, now: number): boolean
	if not self:canSwap(sideId, index, now) then
		return false
	end
	local side = self.sides[sideId]
	local clock = self:clock(now)
	setCharging(self, side, false, clock)
	dropHits(self, sideId) -- its own attack leaves with it
	side.restUntil[side.active] = clock + SWAP.Rest
	side.active = index
	side.swappedAt = clock
	side.lockUntil = clock
	tell(self, { kind = "Swap", side = COLOURS[sideId] })
	return true
end

local function defend(
	self: Battle,
	sideId: SideId,
	kind: "Dodge" | "Counter",
	dir: number,
	at: number,
	now: number
): boolean
	local side = self.sides[sideId]
	local clock = self:clock(now)
	local pressed = math.clamp(at - self.offset, clock - ARENA.MaxLag, clock)
	gainEnergy(self, side, clock)
	if
		pressed < side.pressReady[kind]
		or Duel.isStunned(side.fighters[side.active], clock)
		or (kind == "Dodge" and side.energy < DODGE.Energy)
	then
		return false
	end
	setCharging(self, side, false, clock)
	side.press = { kind = kind, at = pressed, used = false }
	if kind == "Dodge" then
		side.energy -= DODGE.Energy
		side.pressReady.Dodge = pressed + DODGE.Every
		tell(self, { kind = "Step", side = COLOURS[sideId], dir = dir })
	else
		side.pressReady.Counter = pressed + COUNTER.Every
		self.version += 1
	end
	return true
end

-- Stops this side's tick on the ultimate or clash bar.
local function tap(self: Battle, sideId: SideId, at: number, now: number): boolean
	local one = self.bars[sideId]
	if one == nil or one.tapped or self.striking then
		return false
	end
	local pressed = math.clamp(at, now - ARENA.MaxLag, now) - one.startedAt
	if pressed < 0 or pressed > one.seconds then
		return false
	end
	one.tapped = if one.path
		then Arena.clashAt(one.path, pressed)
		else Arena.sweep(pressed, one.sweep)
	self.version += 1
	return true
end

-- One command of a side. False, with nothing changed, if the rules forbid it.
function Battle.act(self: Battle, sideId: SideId, command: Command, now: number): boolean
	if self:step(now) then
		return false
	elseif command.kind == "Tap" then
		return tap(self, sideId, command.at, now)
	elseif self.phase ~= "Fight" then
		return false
	end
	local side = self.sides[sideId]
	local clock = self:clock(now)
	local kind = command.kind
	if kind == "Ability" then
		return useAbility(self, sideId, command.index or BASIC, now)
	elseif kind == "Swap" then
		return swap(self, sideId, command.index or 0, now)
	elseif kind == "Dodge" or kind == "Counter" then
		return defend(self, sideId, kind, command.side or 1, command.at, now)
	elseif kind == "Charge" then
		local on = command.on == true and not Duel.isStunned(self:fighter(sideId), clock)
		setCharging(self, side, on, clock)
		return true
	elseif kind == "Dash" then
		if clock < side.dashReady or Duel.isStunned(self:fighter(sideId), clock) then
			return false
		end
		side.dashReady = clock + ARENA.DashEvery
		self.far = command.side == -1
		tell(self, {
			kind = "Dash",
			side = COLOURS[sideId],
			dir = if self.far then -1 else 1,
			far = self.far,
		})
		return true
	elseif kind == "Ultimate" then
		if not self:canUltimate(sideId, now) then
			return false
		end
		setCharging(self, side, false, clock)
		side.ultimateAt = clock
		self.version += 1
		return true
	end
	return false
end

-- Views ------------------------------------------------------------------------------

-- What a client is told about a side. A foe's abilities, energy and gauge are
-- left out (`own` false).
function Battle.view(self: Battle, sideId: SideId, name: string, own: boolean): Types.DuelSideView
	local side = self.sides[sideId]
	local offset = self.offset
	local fighters: { Types.DuelFighterView } = {}
	for i, fighter in side.fighters do
		local ready: { number }? = nil
		if own then
			ready = {}
			for slot, at in side.readyAt[i] do
				(ready :: { number })[slot] = at + offset
			end
		end
		fighters[i] = {
			id = fighter.creatureId,
			level = fighter.level,
			hp = fighter.hp,
			maxHp = fighter.maxHp,
			stunUntil = fighter.stunUntil + offset,
			burnUntil = fighter.burnUntil + offset,
			shieldUntil = if fighter.shield > 0 then fighter.shieldUntil + offset else 0,
			restUntil = side.restUntil[i] + offset,
			powers = if own then fighter.powers else nil,
			readyAt = ready,
			ultimateUsed = if own then side.ultimateUsed[i] else nil,
		}
	end
	return {
		name = name,
		active = side.active,
		fighters = fighters,
		energy = if own then side.energy else nil,
		gauge = if own then side.gauge else nil,
		charging = if own then side.charging else nil,
		lockUntil = if own then side.lockUntil + offset else nil,
	}
end

function Battle.barView(self: Battle, sideId: SideId): Types.DuelBarView?
	local one = self.bars[sideId]
	if one == nil or (self.striking and one.kind ~= "Clash") then
		return nil
	end
	return {
		kind = one.kind,
		round = one.round,
		startedAt = one.startedAt,
		seconds = one.seconds,
		sweep = one.sweep,
		seed = one.seed,
		jitter = one.jitter,
		speed = one.speed,
		tapped = one.tapped,
		results = one.results,
		theirs = one.theirs,
		won = one.won,
	}
end

return Battle
