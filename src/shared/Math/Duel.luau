--!strict
-- Duel rules (docs/DUEL_PLAN.md, step DU1): stats, damage, effects, rest time
-- and who won. Pure apart from changing the fighter passed in; `now` is the
-- caller's clock in seconds. Cooldowns and turns belong to the battle (DU4).

local Config = require(script.Parent.Parent.Config)
local Types = require(script.Parent.Parent.Types)

type ElementId = Types.ElementId
type Fighter = Types.DuelFighter
type PowerDef = Types.PowerDef

export type Result = "A" | "B" | "Draw"

local DUEL = Config.Duel
local EFFECTS = DUEL.Effects
local SECONDS_PER_MINUTE = 60
local EPSILON = 1e-6 -- HP shares closer than this are equal

local Duel = {}

-- How much stronger than a level-1 Common.
function Duel.scale(rarityOrder: number, level: number): number
	local stats = DUEL.Stats
	return (1 + stats.PerRarity * (rarityOrder - 1)) * (1 + stats.PerLevel * (level - 1))
end

-- The Config.Powers keys a creature fights with, the basic attack first.
-- `mealFood` is the food whose meal is running, if any.
function Duel.powersFor(element: ElementId, level: number, mealFood: string?): { string }
	local own = DUEL.Elements[element].powers
	local powers = { DUEL.BasicPower, own[1] }
	if level >= DUEL.SecondPowerLevel then
		table.insert(powers, own[2])
	end
	local mealPower = if mealFood then DUEL.MealPowers[mealFood :: Types.FoodId] else nil
	if mealPower then
		table.insert(powers, mealPower)
	end
	return powers
end

-- A fresh fighter at full HP; nil if the creature no longer exists.
function Duel.newFighter(record: Types.CreatureRecord): Fighter?
	local creature = Config.Creatures[record.id]
	if creature == nil then
		return nil
	end
	local stats = DUEL.Stats
	local scale = Duel.scale(Config.Rarities[creature.rarity].order, record.level)
	return {
		uid = record.uid,
		creatureId = record.id,
		element = creature.element,
		maxHp = stats.Hp * scale,
		hp = stats.Hp * scale,
		atk = stats.Atk * scale,
		def = stats.Def * scale,
		powers = Duel.powersFor(
			creature.element,
			record.level,
			if record.meal then record.meal.foodId else nil
		),
		burnFrom = 0,
		burnUntil = 0,
		stunUntil = 0,
		stunImmuneUntil = 0,
		shield = 0,
		shieldUntil = 0,
		boostUntil = { atk = 0, def = 0 },
		healsUsed = 0,
	}
end

function Duel.elementMult(attack: ElementId?, target: ElementId): number
	if attack == nil then
		return 1
	elseif table.find(DUEL.Elements[attack].beats, target) then
		return DUEL.StrongMult
	elseif table.find(DUEL.Elements[target].beats, attack) then
		return DUEL.WeakMult
	end
	return 1
end

-- `help` or `hurt` if the weather (a Config.Events.Events key) favours the element or
-- weakens it, else 1.
local function byWeather(event: string?, element: ElementId?, help: number, hurt: number): number
	local weather = if event then DUEL.Weather[event] else nil
	if weather == nil or element == nil then
		return 1
	elseif table.find(weather.helps, element) then
		return help
	elseif table.find(weather.hurts, element) then
		return hurt
	end
	return 1
end

function Duel.weatherMult(event: string?, element: ElementId?): number
	return byWeather(event, element, DUEL.WeatherHelpMult, DUEL.WeatherHurtMult)
end

-- A fighter's attack or defence right now, with any boost.
function Duel.stat(fighter: Fighter, stat: Types.DuelStat, now: number): number
	return fighter[stat] * if now < fighter.boostUntil[stat] then EFFECTS.Boost.Mult else 1
end

function Duel.damage(
	power: PowerDef,
	attacker: Fighter,
	target: Fighter,
	event: string?,
	now: number
): number
	local atk = Duel.stat(attacker, "atk", now)
	local def = Duel.stat(target, "def", now)
	return power.power
		* atk
		/ (atk + def)
		* Duel.elementMult(power.element, target.element)
		* Duel.weatherMult(event, power.element)
end

-- Takes `amount` off the shield first, then the HP. Returns the HP lost.
function Duel.hurt(fighter: Fighter, amount: number, now: number): number
	if now < fighter.shieldUntil then
		local absorbed = math.min(fighter.shield, amount)
		fighter.shield -= absorbed
		amount -= absorbed
	end
	local lost = math.min(amount, fighter.hp)
	fighter.hp -= lost
	return lost
end

-- Pays the burn damage due since the last call and returns the HP lost. The
-- total is the same however often it is called. Call it before anything else
-- that touches the fighter at `now`.
function Duel.tick(fighter: Fighter, now: number): number
	local upTo = math.min(now, fighter.burnUntil)
	local seconds = upTo - fighter.burnFrom
	if seconds <= 0 or fighter.hp <= 0 then
		return 0
	end
	local from = fighter.burnFrom
	fighter.burnFrom = upTo
	local perSecond = fighter.maxHp * EFFECTS.Burn.PerSecond
	-- A shield that ran out since then only covers the part before it ended.
	local shielded = math.clamp(fighter.shieldUntil - from, 0, seconds)
	local lost = 0
	if shielded > 0 then
		lost += Duel.hurt(fighter, perSecond * shielded, from)
	end
	if shielded < seconds then
		lost += Duel.hurt(fighter, perSecond * (seconds - shielded), upTo)
	end
	return lost
end

function Duel.isStunned(fighter: Fighter, now: number): boolean
	return now < fighter.stunUntil
end

-- Puts an effect on a fighter. False if it did nothing: fainted, already
-- burning, immune to stuns, or out of heals.
function Duel.applyEffect(
	fighter: Fighter,
	effect: Types.DuelEffect,
	stat: Types.DuelStat?,
	now: number
): boolean
	if fighter.hp <= 0 then
		return false
	end
	if effect == "Burn" then
		if now < fighter.burnUntil then
			return false
		end
		fighter.burnFrom = now
		fighter.burnUntil = now + EFFECTS.Burn.Seconds
	elseif effect == "Stun" then
		if now < fighter.stunImmuneUntil then
			return false
		end
		fighter.stunUntil = now + EFFECTS.Stun.Seconds
		fighter.stunImmuneUntil = fighter.stunUntil + EFFECTS.Stun.ImmuneSeconds
	elseif effect == "Shield" then
		fighter.shield = fighter.maxHp * EFFECTS.Shield.Share
		fighter.shieldUntil = now + EFFECTS.Shield.Seconds
	elseif effect == "Boost" then
		if stat == nil then
			return false
		end
		fighter.boostUntil[stat] = now + EFFECTS.Boost.Seconds
	elseif effect == "Heal" then
		if fighter.healsUsed >= EFFECTS.Heal.MaxUses or fighter.hp >= fighter.maxHp then
			return false
		end
		fighter.healsUsed += 1
		fighter.hp = math.min(fighter.hp + fighter.maxHp * EFFECTS.Heal.Share, fighter.maxHp)
	end
	return true
end

-- Seconds from the button to the moment the power lands.
function Duel.hitSeconds(power: PowerDef): number
	return DUEL.Clips.HitFrame[power.clip] / DUEL.Clips.FramesPerSecond
end

-- Uses a power: the hit, then its effect. Returns the HP the target lost.
function Duel.usePower(
	power: PowerDef,
	attacker: Fighter,
	target: Fighter,
	event: string?,
	now: number
): number
	local lost = 0
	if power.power > 0 then
		lost = Duel.hurt(target, Duel.damage(power, attacker, target, event, now), now)
	end
	if power.effect then
		local onTarget = power.effect == "Burn" or power.effect == "Stun"
		Duel.applyEffect(if onTarget then target else attacker, power.effect, power.stat, now)
	end
	return lost
end

-- Seconds a creature rests after a fight.
function Duel.restSeconds(
	rarityOrder: number,
	level: number,
	powers: { string },
	element: ElementId,
	event: string?
): number
	local rest = DUEL.Rest
	local timed = 0
	for _, id in powers do
		if Config.Powers[id].cooldown > 0 then
			timed += 1
		end
	end
	local minutes = rest.Base
		+ rest.PerLevel * level
		+ rest.PerRarity * rarityOrder
		+ rest.PerTimedPower * timed
	minutes *= byWeather(event, element, rest.HelpMult, rest.HurtMult)
	return math.round(math.clamp(minutes, rest.Min, rest.Max) * SECONDS_PER_MINUTE)
end

-- Seconds until a creature may duel again; 0 = ready. `now` is unix time.
function Duel.restLeft(record: Types.CreatureRecord, now: number): number
	return math.max((record.restUntil or 0) - now, 0)
end

-- Counts a match against the day's XP limit. True if it gives XP. A clock that
-- goes back a day does not reset the count.
function Duel.claimXpMatch(state: Types.DuelState, today: number): boolean
	if today > state.xpDay then
		state.xpDay = today
		state.xpMatches = 0
	end
	if state.xpMatches >= DUEL.XpMatchesPerDay then
		return false
	end
	state.xpMatches += 1
	return true
end

-- A side's HP left as a share of its full HP, 0 to 1.
function Duel.hpShare(side: { Fighter }): number
	local hp, maxHp = 0, 0
	for _, fighter in side do
		hp += fighter.hp
		maxHp += fighter.maxHp
	end
	return if maxHp > 0 then hp / maxHp else 0
end

-- Who won, or nil while the battle goes on.
function Duel.result(a: { Fighter }, b: { Fighter }, timeUp: boolean): Result?
	local shareA, shareB = Duel.hpShare(a), Duel.hpShare(b)
	if not timeUp and shareA > 0 and shareB > 0 then
		return nil
	elseif math.abs(shareA - shareB) < EPSILON then
		return "Draw"
	end
	return if shareA > shareB then "A" else "B"
end

return Duel
