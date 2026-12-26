--!strict
-- Unit tests for Battle. Run with src/server/Tests/RunTests.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Duel = require(ReplicatedStorage.Shared.Math.Duel)
local Battle = require(script.Parent.Battle)
local Dummy = require(script.Parent.Dummy)

local SOLO = Config.Duel.Solo
local START = 1000

-- Sneakero is Fire, Sharko Water; level 5 brings the second power.
local function team(...: string): { any }
	local list = {}
	for i, id in { ... } do
		list[i] = Duel.newFighter({ uid = id .. i, id = id, level = 5, xp = 0, slot = i })
	end
	return list
end
local function fires(): { any }
	return team("SneakeroToastini", "SneakeroToastini", "SneakeroToastini")
end
local function new(seconds: number?): Battle.Battle
	return Battle.new(fires(), fires(), nil, START, seconds)
end
local BASIC = { kind = "Power", index = 1 } :: any
local FIRST = { kind = "Power", index = 2 } :: any
local BURN = { kind = "Power", index = 3 } :: any
local function swap(index: number): any
	return { kind = "Swap", index = index }
end

return function(t: any)
	local expect = t.expect

	t.test("spamming beats neither the move time nor a cooldown", function()
		local battle = new()
		local basics, firsts = 0, 0
		for i = 0, 999 do -- 100 tries a second for 10 seconds
			local now = START + i / 100
			firsts += if battle:act("A", FIRST, now) then 1 else 0
			basics += if battle:act("A", BASIC, now) then 1 else 0
		end
		local cooldown = Config.Powers.FlameBurst.cooldown
		expect.equal(firsts, 1 + 9 // cooldown)
		expect.truthy(firsts + basics <= math.ceil(10 / SOLO.MoveSeconds))
	end)

	t.test("a swap changes the creature, keeps its timers and has its own", function()
		local battle = new()
		expect.truthy(battle:act("A", FIRST, START))
		expect.falsy(battle:act("A", swap(2), START + 0.1)) -- still in the move
		expect.truthy(battle:act("A", swap(2), START + 1))
		expect.equal(battle.sides.A.active, 2)
		expect.falsy(battle:act("A", swap(1), START + 2))
		expect.truthy(battle:act("A", swap(1), START + 1 + SOLO.SwapCooldown))
		expect.falsy(battle:act("A", FIRST, START + 7))
		expect.truthy(battle:act("A", FIRST, START + 8.1))
	end)

	t.test("bad moves are refused", function()
		local battle = new()
		expect.falsy(battle:act("A", { kind = "Power", index = 9 } :: any, START))
		expect.falsy(battle:act("A", swap(1), START)) -- already in
		expect.falsy(battle:act("A", swap(7), START))
		battle.sides.A.fighters[2].hp = 0
		expect.falsy(battle:act("A", swap(2), START))
		battle.sides.A.fighters[1].stunUntil = START + 1
		expect.falsy(battle:act("A", BASIC, START))
		expect.falsy(battle:act("A", swap(3), START))
	end)

	t.test("a heal at full HP is not wasted", function()
		local battle = Battle.new(team("SharkoPizzeria"), fires(), nil, START)
		expect.falsy(battle:act("A", BURN, START)) -- Tidal Rest, its second power
		battle.sides.A.fighters[1].hp -= 100
		expect.truthy(battle:act("A", BURN, START))
	end)

	t.test("a fainted creature makes way, and the last one loses", function()
		local battle = new()
		for i, fighter in battle.sides.B.fighters do
			fighter.hp = 1
			expect.equal(battle.sides.B.active, i)
			expect.truthy(battle:act("A", BASIC, START + i))
			battle:step(START + i + 0.5)
		end
		expect.equal(battle:step(START + 4), "A")
		expect.falsy(battle:act("A", BASIC, START + 5))
	end)

	t.test("a power lands when its animation strikes", function()
		local battle = new()
		local target = battle.sides.B.fighters[1]
		local lands = START + Duel.hitSeconds(Config.Powers.FlameBurst)
		expect.truthy(battle:act("A", FIRST, START))
		battle:step(lands - 0.01)
		expect.equal(target.hp, target.maxHp)
		battle:step(lands)
		expect.truthy(target.hp < target.maxHp)
	end)

	t.test("a creature that faints first loses its hit", function()
		local battle = new()
		local target = battle.sides.B.fighters[1]
		battle.sides.A.fighters[1].hp = 1
		expect.truthy(battle:act("B", BASIC, START))
		expect.truthy(battle:act("A", FIRST, START + 0.01))
		battle:step(START + 1)
		expect.equal(target.hp, target.maxHp)
		expect.equal(battle.sides.A.active, 2)
	end)

	t.test("a hit lands on whoever is in by then", function()
		local battle = new()
		local side = battle.sides.B
		expect.truthy(battle:act("A", FIRST, START))
		expect.truthy(battle:act("B", swap(2), START + 0.1))
		battle:step(START + 1)
		expect.equal(side.fighters[1].hp, side.fighters[1].maxHp)
		expect.truthy(side.fighters[2].hp < side.fighters[2].maxHp)
	end)

	t.test("time up: more HP wins, equal is a draw", function()
		local even = new(20)
		expect.equal(even:step(START + 19.9), nil)
		expect.equal(even:step(START + 20), "Draw")
		local ahead = new(20)
		expect.truthy(ahead:act("B", BASIC, START))
		expect.falsy(ahead:act("A", BASIC, START + 20)) -- too late
		expect.equal(ahead.outcome, "B")
	end)

	t.test("burn goes on for a benched creature and can end the match", function()
		local battle = new()
		expect.truthy(battle:act("A", BURN, START))
		local burning = battle.sides.B.fighters[1]
		local before = burning.hp
		expect.truthy(battle:act("B", swap(2), START + 1))
		battle:step(START + 10)
		expect.truthy(burning.hp < before)
		battle.sides.B.fighters[2].hp, battle.sides.B.fighters[3].hp = 0, 0
		burning.hp, burning.burnUntil = 1, 0
		battle:step(START + 14)
		expect.truthy(battle:act("A", BURN, START + 14) or burning.hp <= 0)
		expect.equal(battle:step(START + 20), "A")
	end)

	t.test("the enemy's timers are not sent", function()
		local battle = new()
		expect.equal(battle:view("B", false).fighters[1].readyAt, nil)
		expect.truthy(battle:view("A", true).fighters[1].readyAt)
	end)

	t.test("two dummies always finish a match", function()
		for seed = 1, 10 do
			local rng, battle, now = Random.new(seed), new(), START
			while battle:step(now) == nil do
				for _, side in { "A", "B" } :: { Battle.SideId } do
					local move = Dummy.choose(battle, side, now, 0.3, rng)
					if move then
						battle:act(side, move, now)
					end
				end
				now += 0.5
			end
			expect.truthy(now <= START + SOLO.Seconds + 1)
		end
	end)
end
