--!strict
-- Unit tests for Duel, and for the balance of Config.Duel. Run with
-- src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local Duel = require(script.Parent.Duel)

local DUEL = Config.Duel
local EFFECTS = DUEL.Effects
local POWERS = Config.Powers

-- Sneakero Toastini is a Common Fire; Bananito is Nature; Sharko is Water.
local function fighter(id: string?, level: number?, foodId: string?): any
	return Duel.newFighter({
		uid = "u",
		id = id or "SneakeroToastini",
		level = level or 1,
		xp = 0,
		slot = 1,
		meal = if foodId then { foodId = foodId, secondsLeft = 1 } else nil,
	})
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
		for food, power in DUEL.MealPowers do
			expect.truthy((Config.Foods[food] :: any).meal)
			expect.truthy(POWERS[power])
		end
		expect.equal(POWERS[DUEL.BasicPower].cooldown, 0)
		for _, power in POWERS do
			expect.truthy(power.power > 0 or power.effect ~= nil)
			expect.equal(power.effect == "Boost", power.stat ~= nil)
			-- It lands before the next move can start.
			local seconds = Duel.hitSeconds(power)
			expect.truthy(seconds > 0 and seconds < DUEL.Solo.MoveSeconds)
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

	t.test("powers come with level and meal", function()
		local level = DUEL.SecondPowerLevel
		expect.equal(table.concat(fighter(nil, level - 1).powers, " "), "Basic FlameBurst")
		expect.equal(table.concat(fighter(nil, level).powers, " "), "Basic FlameBurst Scorch")
		expect.equal(table.concat(fighter(nil, 1, "Taco").powers, " "), "Basic FlameBurst Hustle")
		expect.equal(#fighter(nil, 1, "BreadCrumb").powers, 2)
	end)

	t.test("damage uses stats, element and weather", function()
		local fire, nature, water =
			fighter(), fighter("BananitoBallerino"), fighter("SharkoPizzeria")
		local burst = POWERS.FlameBurst
		expect.near(Duel.damage(burst, fire, fighter(), nil, 0), burst.power / 2)
		expect.near(
			Duel.damage(POWERS.Basic, fire, fighter(), "Heatwave", 0),
			POWERS.Basic.power / 2
		)
		local base = burst.power * fire.atk / (fire.atk + nature.def)
		expect.near(Duel.damage(burst, fire, nature, nil, 0), base * DUEL.StrongMult)
		expect.near(
			Duel.damage(burst, fire, nature, "Heatwave", 0),
			base * DUEL.StrongMult * DUEL.WeatherHelpMult
		)
		base = burst.power * fire.atk / (fire.atk + water.def)
		expect.near(
			Duel.damage(burst, fire, water, "Snowstorm", 0),
			base * DUEL.WeakMult * DUEL.WeatherHurtMult
		)
		expect.equal(Duel.weatherMult("BubbleStorm", "Fire"), 1)
	end)

	t.test("a boost raises one stat, then ends", function()
		local f = fighter()
		expect.truthy(Duel.applyEffect(f, "Boost", "atk", 10))
		expect.near(Duel.stat(f, "atk", 10), f.atk * EFFECTS.Boost.Mult)
		expect.near(Duel.stat(f, "def", 10), f.def)
		expect.near(Duel.stat(f, "atk", 10 + EFFECTS.Boost.Seconds), f.atk)
	end)

	t.test("burn costs the same however often it is ticked, and does not stack", function()
		local slow, fast = fighter(), fighter()
		for _, f in { slow, fast } do
			expect.truthy(Duel.applyEffect(f, "Burn", nil, 5))
			expect.falsy(Duel.applyEffect(f, "Burn", nil, 6))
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
		Duel.applyEffect(f, "Shield", nil, 0)
		local shield = f.maxHp * EFFECTS.Shield.Share
		expect.near(Duel.hurt(f, shield - 1, 1), 0)
		expect.near(Duel.hurt(f, 11, 1), 10)
		f = fighter()
		Duel.applyEffect(f, "Shield", nil, 0)
		expect.near(Duel.hurt(f, 10, EFFECTS.Shield.Seconds), 10)
		-- The burn outlives the shield by two seconds, whatever the tick rate.
		local late = EFFECTS.Shield.Seconds - EFFECTS.Burn.Seconds + 2
		local once, often = fighter(), fighter()
		for _, g in { once, often } do
			Duel.applyEffect(g, "Shield", nil, 0)
			Duel.applyEffect(g, "Burn", nil, late)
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
		expect.truthy(Duel.applyEffect(f, "Stun", nil, 0))
		expect.truthy(Duel.isStunned(f, stun.Seconds - 0.1))
		expect.falsy(Duel.isStunned(f, stun.Seconds))
		expect.falsy(Duel.applyEffect(f, "Stun", nil, stun.Seconds + stun.ImmuneSeconds - 0.1))
		expect.truthy(Duel.applyEffect(f, "Stun", nil, stun.Seconds + stun.ImmuneSeconds))
	end)

	t.test("heals are limited and never wake a fainted creature", function()
		local f = fighter()
		expect.falsy(Duel.applyEffect(f, "Heal", nil, 0))
		expect.equal(f.healsUsed, 0)
		f.hp = 1
		for _ = 1, EFFECTS.Heal.MaxUses do
			expect.truthy(Duel.applyEffect(f, "Heal", nil, 0))
		end
		expect.near(f.hp, 1 + f.maxHp * EFFECTS.Heal.Share * EFFECTS.Heal.MaxUses)
		expect.falsy(Duel.applyEffect(f, "Heal", nil, 0))
		f = fighter()
		Duel.hurt(f, f.maxHp * 2, 0)
		expect.equal(f.hp, 0)
		expect.falsy(Duel.applyEffect(f, "Heal", nil, 0))
	end)

	t.test("a power hits the target and puts its effect on the right side", function()
		local a, b = fighter(), fighter()
		local lost = Duel.usePower(POWERS.Scorch, a, b, nil, 0)
		expect.near(lost, POWERS.Scorch.power / 2)
		expect.near(b.hp, b.maxHp - lost)
		expect.truthy(b.burnUntil > 0 and a.burnUntil == 0)
		expect.equal(Duel.usePower(POWERS.LuckyShell, a, b, nil, 0), 0)
		expect.truthy(a.shield > 0 and b.shield == 0)
	end)

	t.test("rest time grows, follows the weather and stays in range", function()
		local rest = DUEL.Rest
		local powers = { "Basic", "Zap", "Shock" }
		-- The plan's example: a level 10 Epic with 2 timed powers, 6.2 minutes.
		expect.equal(Duel.restSeconds(4, 10, powers, "Electric", nil), 372)
		expect.equal(
			Duel.restSeconds(4, 10, powers, "Electric", "GoldenHour"),
			math.round(372 * rest.HelpMult)
		)
		expect.equal(
			Duel.restSeconds(4, 10, powers, "Electric", "Snowstorm"),
			math.round(372 * rest.HurtMult)
		)
		expect.equal(Duel.restSeconds(1, 0, { "Basic" }, "Fire", "Heatwave"), rest.Min * 60)
		expect.equal(Duel.restSeconds(7, 100, powers, "Fire", nil), rest.Max * 60)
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
