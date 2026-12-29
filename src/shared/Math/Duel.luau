--!strict
-- Battle rules (build spec sections 5 to 7): stats, loadout, damage, effects,
-- rest time and who won. Pure apart from changing the fighter passed in; `now`
-- is the caller's clock in seconds. Cooldowns and turns belong to the battle.

local Config = require(script.Parent.Parent.Config)
local Stage = require(script.Parent.Stage)
local Types = require(script.Parent.Parent.Types)

type ElementId = Types.ElementId
type Fighter = Types.DuelFighter
type PowerDef = Types.PowerDef
type Record = Types.CreatureRecord
type Numbers = { share: number?, seconds: number? }

export type Result = "A" | "B" | "Draw"

local DUEL = Config.Duel
local EFFECTS = DUEL.Effects
local SECONDS_PER_MINUTE = 60
local EPSILON = 1e-6 -- HP shares closer than this are equal

local Duel = {}

-- Loadout ------------------------------------------------------------------------

-- How much stronger than a level-1 Common.
function Duel.scale(rarityOrder: number, level: number): number
	local stats = DUEL.Stats
	return (1 + stats.PerRarity * (rarityOrder - 1)) * (1 + stats.PerLevel * (level - 1))
end

local function strongestFirst(a: string, b: string): boolean
	local x, y = Config.Powers[a].power, Config.Powers[b].power
	return if x == y then a < b else x > y
end

local function combosOf(record: Record): { string }
	local list: { string } = {}
	for id in record.combos or {} do
		if Config.Powers[id] then
			table.insert(list, id)
		end
	end
	table.sort(list, strongestFirst)
	return list
end

-- The food combos a creature can pick from: its own, strongest first, then the
-- weak starters everyone has.
function Duel.available(record: Record): { string }
	local list = combosOf(record)
	for _, id in DUEL.StarterCombos do
		table.insert(list, id)
	end
	return list
end

-- The two combos it fights with: the player's picks, or else the first available.
function Duel.loadout(record: Record): { string }
	local available = Duel.available(record)
	local picked: { string } = {}
	local own = record.equipped or {}
	for _, list in { own, available } do
		for _, id in list do
			if
				#picked < DUEL.ComboSlots
				and (list == own or not Duel.isEmpty(Config.Powers[id]))
				and table.find(available, id)
				and not table.find(picked, id)
			then
				table.insert(picked, id)
			end
		end
	end
	return picked
end

-- The Config.Powers keys a creature fights with: the basic attack, its element's
-- two (the second is locked below SecondPowerLevel), then its two combos.
function Duel.powersFor(record: Record): { string }
	local own = DUEL.Elements[Config.Creatures[record.id].element].powers
	local combos = Duel.loadout(record)
	return { DUEL.BasicPower, own[1], own[2], combos[1], combos[2] }
end

-- A power whose effect is still to be decided.
function Duel.isEmpty(power: PowerDef): boolean
	return power.power <= 0 and power.effect == nil
end

-- The food powers first eaten in their weather, and the combos made only of
-- such foods.
function Duel.empowered(record: Record): { [string]: boolean }
	local found: { [string]: boolean } = {}
	for foodId, glow in record.eaten or {} do
		local food = Config.Foods[foodId :: Types.FoodId]
		if glow and food and food.power then
			found[food.power] = true
		end
	end
	for id, glow in record.combos or {} do
		if glow then
			found[id] = true
		end
	end
	return found
end

-- A fresh fighter at full HP; nil if the creature no longer exists. `maxOrder`
-- caps the rarity its stats count for (ranked).
function Duel.newFighter(record: Record, maxOrder: number?): Fighter?
	local creature = Config.Creatures[record.id]
	if creature == nil then
		return nil
	end
	local stats = DUEL.Stats
	local order = math.min(Config.Rarities[creature.rarity].order, maxOrder or math.huge)
	local scale = Duel.scale(order, record.level)
	return {
		uid = record.uid,
		creatureId = record.id,
		level = record.level,
		element = creature.element,
		maxHp = stats.Hp * scale,
		hp = stats.Hp * scale,
		atk = stats.Atk * scale,
		def = stats.Def * scale,
		powers = Duel.powersFor(record),
		empowered = Duel.empowered(record),
		burnFrom = 0,
		burnUntil = 0,
		stunUntil = 0,
		stunImmuneUntil = 0,
		shield = 0,
		shieldUntil = 0,
		healsUsed = 0,
	}
end

-- Damage -------------------------------------------------------------------------

-- The element a power hits with: its own, else the attacker's. Bonk has none.
function Duel.elementOf(power: PowerDef, attacker: ElementId?): ElementId?
	if power.neutral then
		return nil
	end
	return power.element or attacker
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

-- `help` or `hurt` if the weather (a Config.Events.Events key) favours the
-- element or weakens it, else 1.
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

function Duel.damage(power: PowerDef, attacker: Fighter, target: Fighter, event: string?): number
	local element = Duel.elementOf(power, attacker.element)
	return DUEL.DamageScale
		* power.power
		* attacker.atk
		/ (attacker.atk + target.def)
		* Duel.elementMult(element, target.element)
		* Duel.weatherMult(event, element)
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

-- Effects ------------------------------------------------------------------------

-- Pays the burn damage due since the last call and returns the HP lost. The
-- total is the same however often it is called. Call it before anything else
-- that touches the fighter at `now`.
function Duel.tick(fighter: Fighter, now: number): number
	local from, upTo = fighter.burnFrom, math.min(now, fighter.burnUntil)
	local seconds = upTo - from
	if seconds <= 0 or fighter.hp <= 0 then
		return 0
	end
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
-- burning, immune to stuns, or out of heals. `power` may override the numbers.
function Duel.applyEffect(
	fighter: Fighter,
	effect: Types.DuelEffect,
	now: number,
	power: Numbers?
): boolean
	if fighter.hp <= 0 then
		return false
	end
	local numbers: Numbers = power or {}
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
		fighter.stunUntil = now + (numbers.seconds or EFFECTS.Stun.Seconds)
		fighter.stunImmuneUntil = fighter.stunUntil + EFFECTS.Stun.ImmuneSeconds
	elseif effect == "Shield" then
		fighter.shield = fighter.maxHp * (numbers.share or EFFECTS.Shield.Share)
		fighter.shieldUntil = now + EFFECTS.Shield.Seconds
	elseif effect == "Heal" then
		if fighter.healsUsed >= EFFECTS.Heal.MaxUses or fighter.hp >= fighter.maxHp then
			return false
		end
		fighter.healsUsed += 1
		local heal = fighter.maxHp * (numbers.share or EFFECTS.Heal.Share)
		fighter.hp = math.min(fighter.hp + heal, fighter.maxHp)
	end
	return true
end

-- Uses a power: the hit, then its effects. `mult` strengthens an empowered one:
-- its damage, shield or heal. Stun time never grows. Returns the HP the target lost.
function Duel.usePower(
	power: PowerDef,
	attacker: Fighter,
	target: Fighter,
	event: string?,
	now: number,
	mult: number?
): number
	local strength = mult or 1
	local lost = 0
	if power.power > 0 then
		lost = Duel.hurt(target, Duel.damage(power, attacker, target, event) * strength, now)
	end
	if power.cleanse then
		attacker.burnUntil = now
	end
	local effect = power.effect
	if effect then
		local onTarget = effect == "Burn" or effect == "Stun"
		Duel.applyEffect(if onTarget then target else attacker, effect, now, {
			share = if power.share then power.share * strength else nil,
			seconds = power.seconds,
		})
	end
	return lost
end

-- After the battle ---------------------------------------------------------------

-- Seconds a creature rests after a fight.
function Duel.restSeconds(record: Record, event: string?): number
	local rest = Config.Arena.Rest
	local stage = 1
	for i, def in Config.Stages do
		if def.id == Stage.def(record.level).id then
			stage = i
		end
	end
	local powers = Config.Arena.Slots.Count - 1
	if record.level < DUEL.SecondPowerLevel then
		powers -= 1
	end
	local minutes = rest.Base
		+ rest.PerLevel * record.level
		+ rest.PerStage * stage
		+ rest.PerPower * powers
	local element = Config.Creatures[record.id].element
	minutes *= byWeather(event, element, rest.HelpMult, rest.HurtMult)
	return math.round(math.clamp(minutes, rest.Min, rest.Max) * SECONDS_PER_MINUTE)
end

-- Seconds until a creature may duel again; 0 = ready. `now` is unix time.
function Duel.restLeft(record: Record, now: number): number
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
