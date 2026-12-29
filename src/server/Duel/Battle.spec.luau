--!strict
-- Unit tests for Battle. Run with src/server/Tests/RunTests.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Arena = require(ReplicatedStorage.Shared.Math.Arena)
local Config = require(ReplicatedStorage.Shared.Config)
local Duel = require(ReplicatedStorage.Shared.Math.Duel)
local Battle = require(script.Parent.Battle)
local Dummy = require(script.Parent.Dummy)

local ARENA = Config.Arena
local LAG = ARENA.MaxLag
local START = 1000
local STEP = 0.05

-- Sneakero is Fire, Sharko Water, Bananito Nature.
local function team(...: string): { any }
	local list = {}
	for i, id in { ... } do
		list[i] =
			Duel.newFighter({ uid = id .. i, id = id, level = 7, xp = 0, slot = i } :: any) :: any
	end
	return list
end
local function fires(): { any }
	return team("SneakeroToastini", "SneakeroToastini", "SneakeroToastini")
end
local function new(options: any?, b: { any }?): Battle.Battle
	local given = options or {}
	given.rng = given.rng or Random.new(1)
	local battle = Battle.new(fires(), b or fires(), given, START)
	battle.far = false
	return battle
end
local function act(battle: Battle.Battle, side: Battle.SideId, now: number, command: any): boolean
	command.at = command.at or now
	return battle:act(side, command, now)
end
local function ability(index: number): any
	return { kind = "Ability", index = index }
end
-- Steps up to `to`, so nothing is skipped.
local function run(battle: Battle.Battle, from: number, to: number)
	for now = from, to, STEP do
		battle:step(now)
	end
	battle:step(to)
end
local BASIC, FIRST, SECOND, SNACK, SLAM = 1, 2, 3, 4, 5
local WINDUP = ARENA.Attack.Windup

return function(t: any)
	local expect = t.expect

	t.test("a hit lands after its windup and costs energy", function()
		local battle = new()
		local foe = battle:fighter("B")
		expect.truthy(act(battle, "A", START, ability(FIRST)))
		expect.near(battle.sides.A.energy, 75)
		run(battle, START, START + WINDUP.Ranged)
		expect.equal(foe.hp, foe.maxHp) -- a late dodge could still come
		run(battle, START, START + WINDUP.Ranged + LAG)
		expect.near(foe.hp, foe.maxHp - Config.Powers.FlameBurst.power)
	end)

	t.test("standing far apart gives more time", function()
		local battle = new()
		act(battle, "A", START, { kind = "Dash", side = -1 })
		act(battle, "A", START, ability(FIRST))
		expect.near(battle.hits[1].at, START + WINDUP.Ranged + ARENA.Attack.FarSeconds)
		expect.falsy(act(battle, "A", START + 0.5, { kind = "Dash", side = 1 }))
		expect.truthy(act(battle, "A", START + 1, { kind = "Dash", side = 1 }))
		expect.falsy(battle.far)
	end)

	t.test("spamming beats neither the move time, the cooldown nor the energy", function()
		local battle = new()
		local used = 0
		for i = 0, 999 do -- 100 tries a second for 10 seconds
			local now = START + i / 100
			for index = 1, 5 do
				used += if act(battle, "A", now, ability(index)) then 1 else 0
			end
			expect.truthy(battle.sides.A.energy >= -1e-6)
		end
		expect.truthy(used <= math.ceil(10 / ARENA.Attack.MoveSeconds))
	end)

	t.test("cooldowns: mixing shortens, repeating lengthens, hits cut", function()
		local battle = new()
		local own = battle.sides.A
		act(battle, "A", START, ability(FIRST)) -- 8 s, nothing before it
		expect.near(own.readyAt[1][FIRST], START + 8)
		run(battle, START, START + 1)
		expect.near(own.readyAt[1][FIRST], START + 8 - ARENA.Cooldown.HitCut)
		act(battle, "A", START + 1, ability(SNACK)) -- 8 s
		expect.near(own.readyAt[1][SNACK], START + 1 + 8 * 0.75)
		own.readyAt[1][SNACK] = START
		own.lockUntil = START
		act(battle, "A", START + 1.1, ability(BASIC)) -- not a different ability
		own.lockUntil = START
		expect.truthy(act(battle, "A", START + 1.2, ability(SNACK)))
		expect.near(own.readyAt[1][SNACK], START + 1.2 + 8 * 1.25)
	end)

	t.test("a dodge in the window avoids the hit and pays; outside it only costs", function()
		for _, case in { { early = 0.2, dodged = true }, { early = 0.6, dodged = false } } do
			local battle = new()
			local foe = battle:fighter("B")
			battle.sides.B.energy = 50
			act(battle, "A", START, ability(FIRST))
			local hitAt = START + WINDUP.Ranged
			run(battle, START, hitAt - case.early)
			local before = battle.sides.B.energy
			expect.truthy(act(battle, "B", hitAt - case.early, { kind = "Dodge", side = 1 }))
			expect.near(battle.sides.B.energy, before - ARENA.Dodge.Energy, 0.5)
			expect.falsy(act(battle, "B", hitAt - case.early + 0.1, { kind = "Dodge", side = 1 }))
			run(battle, hitAt - case.early, hitAt + LAG)
			expect.equal(foe.hp == foe.maxHp, case.dodged)
			local gain = if case.dodged then ARENA.Dodge.Refund else 0
			expect.near(battle.sides.B.energy, before - ARENA.Dodge.Energy + gain, 4)
		end
	end)

	t.test("no energy, no dodge", function()
		local battle = new()
		battle.sides.B.energy = 5
		expect.falsy(act(battle, "B", START, { kind = "Dodge", side = 1 }))
	end)

	t.test("a press that arrives late counts, but only a little late", function()
		for _, case in { { late = 0.1, dodged = true }, { late = 0.14, dodged = true } } do
			local battle = new()
			local foe = battle:fighter("B")
			act(battle, "A", START, ability(FIRST))
			local hitAt = START + WINDUP.Ranged
			run(battle, START, hitAt)
			act(battle, "B", hitAt + case.late, { kind = "Dodge", side = 1, at = hitAt - 0.01 })
			run(battle, hitAt + case.late, hitAt + 1)
			expect.equal(foe.hp == foe.maxHp, case.dodged)
		end
		-- A claim far in the past is moved up to MaxLag ago.
		local battle = new()
		battle:step(START + 5)
		act(battle, "B", START + 5, { kind = "Counter", at = START })
		expect.near((battle.sides.B.press :: any).at, START + 5 - LAG)
	end)

	t.test("a counter stops the hit, gives half back, stuns and fills the gauge", function()
		local battle = new()
		local user, foe = battle:fighter("A"), battle:fighter("B")
		act(battle, "A", START, ability(FIRST))
		local hitAt = START + WINDUP.Ranged
		run(battle, START, hitAt - 0.1)
		battle.sides.B.readyAt[1][FIRST] = START + 20
		local energy = battle.sides.B.energy
		expect.truthy(act(battle, "B", hitAt - 0.1, { kind = "Counter" }))
		run(battle, hitAt - 0.1, hitAt + LAG)
		expect.equal(foe.hp, foe.maxHp)
		expect.near(user.hp, user.maxHp - Config.Powers.FlameBurst.power / 2)
		expect.truthy(Duel.isStunned(user, hitAt + 0.5))
		expect.falsy(act(battle, "A", hitAt + 0.5, ability(BASIC)))
		expect.falsy(Duel.isStunned(user, hitAt + ARENA.Counter.StunSeconds))
		expect.near(battle.sides.B.gauge, ARENA.Gauge.Counter)
		expect.near(battle.sides.B.readyAt[1][FIRST], START + 20 - ARENA.Cooldown.CounterCut)
		expect.truthy(battle.sides.B.energy >= energy) -- it is free
	end)

	t.test("a missed counter takes just the normal hit", function()
		local battle = new()
		local foe = battle:fighter("B")
		act(battle, "A", START, ability(FIRST))
		local hitAt = START + WINDUP.Ranged
		run(battle, START, hitAt - 0.5)
		act(battle, "B", hitAt - 0.5, { kind = "Counter" })
		run(battle, hitAt - 0.5, hitAt + LAG)
		expect.near(foe.hp, foe.maxHp - Config.Powers.FlameBurst.power)
	end)

	t.test("a hit soon after a perfect dodge is stronger", function()
		local battle = new()
		local foe = battle:fighter("A")
		battle.sides.B.dodgedAt = START
		act(battle, "B", START, ability(FIRST))
		run(battle, START, START + 1)
		expect.near(foe.hp, foe.maxHp - Config.Powers.FlameBurst.power * ARENA.Bonus.DodgeMult)
	end)

	t.test("charging doubles the energy until a hit", function()
		local battle = new()
		local own = battle.sides.A
		own.energy = 10
		act(battle, "A", START, { kind = "Charge", on = true })
		run(battle, START, START + 2)
		expect.near(own.energy, 30, 0.01)
		act(battle, "B", START + 2, ability(BASIC))
		run(battle, START + 2, START + 3)
		expect.falsy(own.charging)
		act(battle, "A", START + 3, { kind = "Charge", on = true })
		act(battle, "A", START + 3, ability(BASIC))
		expect.falsy(own.charging)
	end)

	t.test("a swap rests the one that left and covers against its element", function()
		-- Fire hits; Sharko (Water) beats it.
		local battle = new(nil, team("SneakeroToastini", "SharkoPizzeria", "SneakeroToastini"))
		act(battle, "A", START, ability(FIRST))
		run(battle, START, START + 0.5)
		expect.truthy(act(battle, "B", START + 0.5, { kind = "Swap", index = 2 }))
		run(battle, START + 0.5, START + 1)
		local first, second = battle.sides.B.fighters[1], battle.sides.B.fighters[2]
		expect.equal(first.hp, first.maxHp)
		local power, user = Config.Powers.FlameBurst, battle:fighter("A")
		local full = 2 * power.power * user.atk / (user.atk + second.def)
		expect.near(second.hp, second.maxHp - full * ARENA.Swap.CoverMult)
		expect.falsy(act(battle, "B", START + 5, { kind = "Swap", index = 1 }))
		expect.truthy(act(battle, "B", START + 0.5 + ARENA.Swap.Rest, { kind = "Swap", index = 1 }))
	end)

	t.test("powers without an effect and locked ones are refused", function()
		local battle = Battle.new(
			{ Duel.newFighter({ uid = "a", id = "SneakeroToastini", level = 1 } :: any) :: any },
			fires(),
			{},
			START
		)
		expect.falsy(act(battle, "A", START, ability(SECOND)))
		expect.truthy(act(battle, "A", START, ability(SLAM)))
	end)

	t.test("the ultimate: four presses decide the damage, clocks stand still", function()
		for _, case in { { at = 0.5, cut = 1 }, { at = 0.02, cut = 0 } } do
			local battle = new()
			local foe = battle:fighter("B")
			expect.falsy(act(battle, "A", START, { kind = "Ultimate" }))
			battle.sides.A.gauge = 1
			battle.sides.A.readyAt[1][FIRST] = START + 5
			expect.truthy(act(battle, "A", START, { kind = "Ultimate" }))
			local now = START
			local rounds = 0
			local seen = 0
			while now < START + 60 and (now < START + 1 or battle.phase ~= "Fight") do
				now += STEP
				battle:step(now)
				local bar = battle.bars.B
				if bar and bar.startedAt ~= seen then
					seen = bar.startedAt
					rounds += 1
					local pressAt = bar.startedAt + bar.sweep * case.at
					now = math.max(now, pressAt)
					expect.truthy(act(battle, "B", now, { kind = "Tap", at = pressAt }))
					expect.falsy(act(battle, "B", now, { kind = "Tap", at = pressAt }))
					act(battle, "A", now, { kind = "Tap" })
				end
			end
			expect.equal(rounds, ARENA.Ultimate.Rounds)
			expect.near(foe.maxHp - foe.hp, ARENA.Ultimate.Power * (1 - case.cut), 0.01)
			expect.equal(battle.sides.A.gauge, 0)
			expect.falsy(battle:canUltimate("A", now))
			-- The timer waited for the ultimate.
			expect.falsy(act(battle, "A", now + 1, ability(FIRST)))
			expect.truthy(act(battle, "A", now + 5, ability(FIRST)))
		end
	end)

	t.test("a good press of the attacker hurries the next tick", function()
		local battle = new()
		battle.sides.A.gauge = 1
		act(battle, "A", START, { kind = "Ultimate" })
		run(battle, START, START + 0.5)
		local bar = battle.bars.A
		local now = bar.startedAt + bar.sweep / 2
		run(battle, START + 0.5, now)
		act(battle, "A", now, { kind = "Tap" })
		act(battle, "B", now, { kind = "Tap" })
		battle:step(now + STEP)
		expect.equal(battle.bars.B.round, 2)
		expect.near(battle.bars.B.sweep, ARENA.Tiers[1].sweep / (1 + ARENA.Ultimate.AttackerHurry))
	end)

	t.test("two ultimates clash: the higher tick lands in full, the other is lost", function()
		local battle = new()
		battle.sides.A.gauge, battle.sides.B.gauge = 1, 1
		act(battle, "A", START, { kind = "Ultimate" })
		act(battle, "B", START + 0.2, { kind = "Ultimate" })
		run(battle, START + 0.2, START + 0.3)
		expect.equal(battle.phase, "Clash")
		local a, b = battle.bars.A, battle.bars.B
		run(battle, START + 0.3, a.startedAt + 1)
		act(battle, "B", a.startedAt + 1, { kind = "Tap" })
		expect.near(b.tapped :: number, Arena.clashAt(b.path :: any, 1), 1e-6)
		run(battle, a.startedAt + 1, a.startedAt + 1.7)
		act(battle, "A", a.startedAt + 1.7, { kind = "Tap" })
		run(battle, a.startedAt + 1.7, a.startedAt + 8)
		local fighterA, fighterB = battle:fighter("A"), battle:fighter("B")
		expect.equal(fighterA.hp, fighterA.maxHp)
		expect.near(fighterB.hp, fighterB.maxHp - ARENA.Ultimate.Power)
		expect.equal(battle.phase, "Fight")
		expect.equal(battle.sides.B.gauge < 1, true)
		expect.truthy(battle.sides.B.ultimateUsed[1])
	end)

	t.test("no tap in a clash: a rematch, then where it is less 20 percent", function()
		local battle = new()
		battle:fighter("A").hp *= 0.3 -- its tick runs differently
		battle.sides.A.gauge, battle.sides.B.gauge = 1, 1
		act(battle, "A", START, { kind = "Ultimate" })
		act(battle, "B", START, { kind = "Ultimate" })
		run(battle, START, START + 0.1)
		-- The tick is back at the start as time runs out, so both score nothing.
		local first = battle.bars.A
		local over = first.startedAt + first.seconds + LAG + STEP
		run(battle, START + 0.1, over)
		expect.truthy(battle.rematched)
		local bar = battle.bars.A
		expect.near(bar.seconds, ARENA.Clash.RematchSeconds)
		run(battle, over, bar.startedAt + bar.seconds + LAG + STEP)
		local last = Arena.clashAt(bar.path :: any, bar.seconds)
		expect.truthy(last > ARENA.Clash.LatePenalty)
		expect.near(bar.tapped :: number, last - ARENA.Clash.LatePenalty)
	end)

	t.test("a knockout: only ultimates and counters launch, then the next in order", function()
		for _, countered in { false, true } do
			local battle = new()
			local victim: Battle.SideId = if countered then "A" else "B"
			battle:fighter(victim).hp = 1
			act(battle, "A", START, ability(FIRST))
			local hitAt = START + WINDUP.Ranged
			run(battle, START, hitAt - 0.1)
			if countered then
				act(battle, "B", hitAt - 0.1, { kind = "Counter" })
			end
			run(battle, hitAt - 0.1, hitAt + LAG + STEP)
			expect.equal(battle.phase, "Drop")
			local launch: boolean? = nil
			for _, event in battle:takeEvents() do
				if event.kind == "Down" then
					launch = event.launch
				end
			end
			expect.equal(launch, countered)
			run(battle, hitAt + 0.3, hitAt + 0.5 + ARENA.Match.DropSeconds)
			expect.equal(battle.phase, "Fight")
			expect.equal(battle.sides[victim].active, 2)
		end
	end)

	t.test("three knockouts end it, and so does the clock by combined health", function()
		local battle = new()
		for _, fighter in battle.sides.B.fighters do
			fighter.hp = 0
		end
		expect.equal(battle:step(START + 1), "A")
		expect.falsy(act(battle, "A", START + 2, ability(BASIC)))

		battle = new({ seconds = 10 })
		battle.sides.A.fighters[3].hp -= 5
		expect.equal(battle:step(START + 9.9), nil)
		expect.equal(battle:step(START + 10), "B")
	end)

	t.test("late in the match energy comes twice as fast", function()
		local battle = new({ seconds = ARENA.Match.LateSeconds + 10 })
		local own = battle.sides.A
		battle:step(START + 11)
		own.energy = 0
		run(battle, START + 11, START + 13)
		expect.near(own.energy, 20, 0.01)
	end)

	t.test("a foe is not told about abilities, energy or the gauge", function()
		local view = new():view("A", "x", false)
		expect.equal(view.energy, nil)
		expect.equal(view.gauge, nil)
		for _, fighter in view.fighters do
			expect.equal(fighter.powers, nil)
			expect.equal(fighter.readyAt, nil)
		end
	end)

	t.test("bots of every rank always finish a match", function()
		for seed = 1, 10 do
			local rng = Random.new(seed)
			local tier = (seed - 1) % #ARENA.Tiers + 1
			local battle = new({ tier = tier, rng = rng })
			local a, b = Dummy.new("A", rng), Dummy.new("B", rng)
			local now = START
			while battle.outcome == nil and now < START + 900 do
				now += STEP
				a:step(battle, now)
				b:step(battle, now)
				battle:step(now)
				battle:takeEvents()
			end
			expect.truthy(battle.outcome)
		end
	end)
end
