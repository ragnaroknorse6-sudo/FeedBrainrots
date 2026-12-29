--!strict
-- Unit tests for Duel, and for the balance of Config.Duel. Run with
-- src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local Duel = require(script.Parent.Duel)

local DUEL = Config.Duel
local EFFECTS = DUEL.Effects
local POWERS = Config.Powers

-- Sneakero Toastini is a Common Fire; Bananito is Nature; Sharko is Water.
local function fighter(id: string?, level: number?, extra: any?): any
	local record: any = {
		uid = "u",
		id = id or "SneakeroToastini",
		level = level or 1,
		xp = 0,
		slot = 1,
	}
	for key, value in extra or {} do
		record[key] = value
	end
	return Duel.newFighter(record)
end

return function(t: any)
	local expect = t.expect

	t.test("every element beats two and loses to two, never both ways", function()
		local losses: { [string]: number } = {}
		for id, element in DUEL.Elements do
			expect.equal(#element.beats, 2)
			expect.truthy(element.beats[1] ~= element.beats[2])
			for _, other in element.beats do
				losses[other] = (losses[other] or 0) + 1
				expect.truthy(other ~= id)
				expect.falsy(table.find(DUEL.Elements[other].beats, id))
			end
		end
		for id in DUEL.Elements do
			expect.equal(losses[id], 2)
		end
	end)

	t.test("weather helps and hurts every element once", function()
		local helps: { [string]: number } = {}
		local hurts: { [string]: number } = {}
		for event, weather in DUEL.Weather do
			expect.truthy(Config.Events.Events[event])
			for _, id in weather.helps do
				helps[id] = (helps[id] or 0) + 1
			end
			for _, id in weather.hurts do
				hurts[id] = (hurts[id] or 0) + 1
			end
		end
		for id in DUEL.Elements do
			expect.equal(helps[id], 1)
			expect.equal(hurts[id], 1)
		end
	end)

	t.test("every creature, element and meal points at real powers", function()
		for _, creature in Config.Creatures do
			expect.truthy(DUEL.Elements[creature.element])
		end
		for id, element in DUEL.Elements do
			expect.equal(#element.powers, 2)
			for _, power in element.powers do
				expect.equal(POWERS[power].element, id)
			end
		end
		for _, food in Config.Foods do
			if food.power then
				expect.truthy(POWERS[food.power])
				expect.truthy(Config.Mutations[food.mutation])
				expect.truthy(Config.Events.Events[food.weather])
			end
		end
		expect.equal(POWERS[DUEL.BasicPower].cooldown, 0)
		for _, power in POWERS do
			expect.truthy(Config.Arena.Attack.Windup[power.clip])
		end
	end)

	t.test("stats grow with rarity and level", function()
		local stats = DUEL.Stats
		expect.near(fighter().maxHp, stats.Hp)
		expect.near(fighter(nil, 10).atk, stats.Atk * (1 + stats.PerLevel * 9))
		local secret = fighter("CroissantinoReale")
		expect.near(secret.def, stats.Def * (1 + stats.PerRarity * 6))
		expect.equal(secret.hp, secret.maxHp)
		expect.equal(fighter("NoSuchCreature"), nil)
	end)

	t.test("a creature fights with its element's powers and two food combos", function()
		local function list(f: any): string
			return table.concat(f.powers, " ")
		end
		local start = "Basic FlameBurst Scorch "
		expect.equal(list(fighter(nil, 1)), start .. "SnackToss LunchSlam")
		-- Its own combos come before the starters, the strongest first; one
		-- without an effect only if picked.
		local combos = { StreetFeast = true, SnackBox = true, PartyNight = false }
		expect.equal(list(fighter(nil, 1, { combos = combos })), start .. "StreetFeast SnackBox")
		combos = { PartyNight = false } :: any
		expect.equal(list(fighter(nil, 1, { combos = combos })), start .. "SnackToss LunchSlam")
		local picked = { combos = combos, equipped = { "PartyNight", "Scorch", "BigBang" } }
		expect.equal(list(fighter(nil, 1, picked)), start .. "PartyNight SnackToss")
		expect.equal(#Duel.loadout({ equipped = { "SnackToss", "SnackToss" } } :: any), 2)
	end)

	t.test("food powers use their own numbers", function()
		local a, b = fighter(), fighter()
		Duel.usePower(POWERS.CheeseWall, a, b, nil, 0)
		expect.near(a.shield, a.maxHp * 0.14)
		Duel.usePower(POWERS.FrostJab, a, b, nil, 0, DUEL.EmpowerMult)
		expect.near(b.hp, b.maxHp - POWERS.FrostJab.power * DUEL.EmpowerMult)
		expect.falsy(Duel.isStunned(b, 0.5))
	end)

	t.test("food and combo powers use the attacker's element, Bonk none", function()
		local fire, nature = fighter(), fighter("BananitoBallerino")
		local plain = Duel.damage(POWERS.CrumbToss, fire, nature, nil)
		local base = DUEL.DamageScale * POWERS.CrumbToss.power * fire.atk / (fire.atk + nature.def)
		expect.near(plain, base * DUEL.StrongMult)
		expect.near(
			Duel.damage(POWERS.SpicyTaco, fire, nature, "Heatwave")
				/ Duel.damage(POWERS.SpicyTaco, fire, nature, nil),
			DUEL.WeatherHelpMult
		)
		local bonk = DUEL.DamageScale * POWERS.Basic.power * fire.atk / (fire.atk + nature.def)
		expect.near(Duel.damage(POWERS.Basic, fire, nature, "Heatwave"), bonk)
	end)

	t.test("an empowered combo counts, a plain one does not", function()
		local combos = { StreetFeast = true, SnackBox = false }
		local f = fighter(nil, 10, { combos = combos })
		expect.truthy(f.empowered.StreetFeast)
		expect.falsy(f.empowered.SnackBox)
		expect.near(fighter("CroissantinoReale", 1, nil).maxHp, DUEL.Stats.Hp * 1.48)
		local held = Duel.newFighter(
			{ uid = "u", id = "CroissantinoReale", level = 1, xp = 0, slot = 1 } :: any,
			3
		) :: any
		expect.near(held.maxHp, DUEL.Stats.Hp * (1 + DUEL.Stats.PerRarity * 2))
	end)

	t.test("damage uses stats, element and weather", function()
		local fire, nature, water =
			fighter(), fighter("BananitoBallerino"), fighter("SharkoPizzeria")
		local burst = POWERS.FlameBurst
		-- An equal-stat hit removes the listed number.
		expect.near(Duel.damage(burst, fire, fighter(), nil, 0), burst.power)
		expect.near(Duel.damage(POWERS.Basic, fire, fighter(), "Heatwave", 0), POWERS.Basic.power)
		local base = DUEL.DamageScale * burst.power * fire.atk / (fire.atk + nature.def)
		expect.near(Duel.damage(burst, fire, nature, nil), base * DUEL.StrongMult)
		expect.near(
			Duel.damage(burst, fire, nature, "Heatwave"),
			base * DUEL.StrongMult * DUEL.WeatherHelpMult
		)
		base = DUEL.DamageScale * burst.power * fire.atk / (fire.atk + water.def)
		expect.near(
			Duel.damage(burst, fire, water, "Snowstorm"),
			base * DUEL.WeakMult * DUEL.WeatherHurtMult
		)
		expect.equal(Duel.weatherMult("BubbleStorm", "Fire"), 1)
	end)

	t.test("burn costs the same however often it is ticked, and does not stack", function()
		local slow, fast = fighter(), fighter()
		for _, f in { slow, fast } do
			expect.truthy(Duel.applyEffect(f, "Burn", 5))
			expect.falsy(Duel.applyEffect(f, "Burn", 6))
		end
		Duel.tick(slow, 100)
		for step = 0, 100 do
			Duel.tick(fast, 5 + step * 0.1)
		end
		local lost = slow.maxHp * EFFECTS.Burn.PerSecond * EFFECTS.Burn.Seconds
		expect.near(slow.hp, slow.maxHp - lost)
		expect.near(fast.hp, slow.hp)
		expect.equal(Duel.tick(slow, 200), 0)
	end)

	t.test("a shield absorbs hits and burn until it ends", function()
		local f = fighter()
		Duel.applyEffect(f, "Shield", 0)
		local shield = f.maxHp * EFFECTS.Shield.Share
		expect.near(Duel.hurt(f, shield - 1, 1), 0)
		expect.near(Duel.hurt(f, 11, 1), 10)
		f = fighter()
		Duel.applyEffect(f, "Shield", 0)
		expect.near(Duel.hurt(f, 10, EFFECTS.Shield.Seconds), 10)
		-- The burn outlives the shield by two seconds, whatever the tick rate.
		local late = EFFECTS.Shield.Seconds - EFFECTS.Burn.Seconds + 2
		local once, often = fighter(), fighter()
		for _, g in { once, often } do
			Duel.applyEffect(g, "Shield", 0)
			Duel.applyEffect(g, "Burn", late)
		end
		Duel.tick(once, 100)
		for step = 0, 100 do
			Duel.tick(often, late + step * 0.1)
		end
		expect.near(once.hp, once.maxHp * (1 - EFFECTS.Burn.PerSecond * 2))
		expect.near(often.hp, once.hp)
	end)

	t.test("a stun gives immunity after it", function()
		local f = fighter()
		local stun = EFFECTS.Stun
		expect.truthy(Duel.applyEffect(f, "Stun", 0))
		expect.truthy(Duel.isStunned(f, stun.Seconds - 0.1))
		expect.falsy(Duel.isStunned(f, stun.Seconds))
		expect.falsy(Duel.applyEffect(f, "Stun", stun.Seconds + stun.ImmuneSeconds - 0.1))
		expect.truthy(Duel.applyEffect(f, "Stun", stun.Seconds + stun.ImmuneSeconds))
	end)

	t.test("heals are limited and never wake a fainted creature", function()
		local f = fighter()
		expect.falsy(Duel.applyEffect(f, "Heal", 0))
		expect.equal(f.healsUsed, 0)
		f.hp = 1
		for _ = 1, EFFECTS.Heal.MaxUses do
			expect.truthy(Duel.applyEffect(f, "Heal", 0))
		end
		expect.near(f.hp, 1 + f.maxHp * EFFECTS.Heal.Share * EFFECTS.Heal.MaxUses)
		expect.falsy(Duel.applyEffect(f, "Heal", 0))
		f = fighter()
		Duel.hurt(f, f.maxHp * 2, 0)
		expect.equal(f.hp, 0)
		expect.falsy(Duel.applyEffect(f, "Heal", 0))
	end)

	t.test("a power hits the target and puts its effect on the right side", function()
		local a, b = fighter(), fighter()
		local lost = Duel.usePower(POWERS.Scorch, a, b, nil, 0)
		expect.near(lost, POWERS.Scorch.power)
		expect.near(b.hp, b.maxHp - lost)
		expect.truthy(b.burnUntil > 0 and a.burnUntil == 0)
		expect.equal(Duel.usePower(POWERS.ShellUp, a, b, nil, 0), 0)
		expect.truthy(a.shield > 0 and b.shield == 0)
	end)

	t.test("rest time grows with level, follows the weather and stays in range", function()
		local rest = Config.Arena.Rest
		local function seconds(id: string, level: number, event: string?): number
			return Duel.restSeconds({ id = id, level = level } :: any, event)
		end
		-- Level 1: 2 + 0.1 + 0.5 + 3 powers x 0.5 minutes; level 10: 2 + 1 + 1.5 + 2.
		expect.equal(seconds("SneakeroToastini", 1), math.round(4.1 * 60))
		expect.equal(seconds("SneakeroToastini", 10), math.round(6.5 * 60))
		expect.equal(
			seconds("SneakeroToastini", 10, "Heatwave"),
			math.round(6.5 * rest.HelpMult * 60)
		)
		expect.equal(
			seconds("SneakeroToastini", 10, "Snowstorm"),
			math.round(6.5 * rest.HurtMult * 60)
		)
	end)

	t.test("a creature rests until its time", function()
		local record: any = { uid = "u", id = "MuggloSippito", level = 1, xp = 0, slot = 1 }
		expect.equal(Duel.restLeft(record, 1000), 0)
		record.restUntil = 1060
		expect.equal(Duel.restLeft(record, 1000), 60)
		expect.equal(Duel.restLeft(record, 1060), 0)
		expect.equal(Duel.restLeft(record, 5000), 0)
	end)

	t.test("only so many matches a day give XP", function()
		local state = { xpDay = 0, xpMatches = 0 }
		for _ = 1, DUEL.XpMatchesPerDay do
			expect.truthy(Duel.claimXpMatch(state, 100))
		end
		expect.falsy(Duel.claimXpMatch(state, 100))
		expect.falsy(Duel.claimXpMatch(state, 99))
		expect.truthy(Duel.claimXpMatch(state, 101))
		expect.equal(state.xpMatches, 1)
	end)

	t.test("the winner: knockout, time up and draws", function()
		local function side(...: number): { any }
			local list = {}
			for _, hp in { ... } do
				local f = fighter()
				f.hp = hp
				table.insert(list, f)
			end
			return list
		end
		expect.equal(Duel.result(side(1, 0, 0), side(600, 600, 600), false), nil)
		expect.equal(Duel.result(side(1, 0, 0), side(0, 0, 0), false), "A")
		expect.equal(Duel.result(side(0, 0, 0), side(1, 0, 0), false), "B")
		expect.equal(Duel.result(side(0, 0, 0), side(0, 0, 0), false), "Draw")
		expect.equal(Duel.result(side(600, 0, 0), side(300, 200, 0), true), "A")
		expect.equal(Duel.result(side(300, 0, 0), side(0, 200, 100), true), "Draw")
	end)
end
