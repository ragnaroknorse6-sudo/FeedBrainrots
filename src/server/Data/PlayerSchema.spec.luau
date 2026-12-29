--!strict
-- Unit tests for PlayerSchema. Run with src/server/Tests/RunTests.

local PlayerSchema = require(script.Parent.PlayerSchema)

return function(t: any)
	local expect = t.expect

	t.test("a v10 save (before meals) loads with its creatures", function()
		local old: any = PlayerSchema.newProfile()
		old.version = 10
		old.cash = 123
		old.creatures = { { uid = "u", id = "MuggloSippito", level = 4, xp = 60, slot = 1 } }
		local data = PlayerSchema.migrate(old)
		expect.equal(data.version, PlayerSchema.VERSION)
		expect.equal(data.cash, 123)
		expect.equal(data.creatures[1].level, 4)
		expect.equal(data.creatures[1].meal, nil)
	end)

	t.test("a v14 save (before orders) gets an empty order record", function()
		local old: any = PlayerSchema.newProfile()
		old.version = 14
		old.orders = nil
		old.mastery = { Hatch = 2 }
		local data = PlayerSchema.migrate(old)
		expect.equal(data.version, PlayerSchema.VERSION)
		expect.equal(data.orders.period, 0)
		expect.equal(next(data.orders.done), nil)
		expect.equal(data.mastery.Hatch, 2)
	end)

	t.test("a v15 save (before duels) gets an empty duel record", function()
		local old: any = PlayerSchema.newProfile()
		old.version = 15
		old.duel = nil
		old.creatures = { { uid = "u", id = "MuggloSippito", level = 4, xp = 60, slot = 1 } }
		local data = PlayerSchema.migrate(old)
		expect.equal(data.version, PlayerSchema.VERSION)
		expect.equal(data.duel.xpDay, 0)
		expect.equal(data.duel.xpMatches, 0)
		expect.equal(data.creatures[1].level, 4)
		expect.equal(data.creatures[1].restUntil, nil)
	end)

	t.test("a v16 save turns the old mutations into the new ones", function()
		local old: any = PlayerSchema.newProfile()
		old.version = 16
		old.creatures = {
			{ uid = "a", id = "MuggloSippito", level = 9, xp = 700, slot = 1, mutation = "Golden" },
			{ uid = "b", id = "MuggloSippito", level = 1, xp = 0, slot = 2, mutation = "Frozen" },
			{ uid = "c", id = "MuggloSippito", level = 1, xp = 0, slot = 3 },
		}
		old.stash = {
			{ uid = "d", id = "MuggloSippito", level = 1, xp = 0, slot = 0, mutation = "Blazing" },
		}
		old.capsules =
			{ { uid = "e", creatureId = "MuggloSippito", rarity = "Common", mutation = "Rainbow" } }
		old.incubators = {
			["1"] = {
				uid = "f",
				creatureId = "MuggloSippito",
				rarity = "Common",
				mutation = "Golden",
				hatchAt = 5,
			},
		}
		old.expeditions = {
			{
				creature = {
					uid = "g",
					id = "MuggloSippito",
					level = 2,
					xp = 10,
					slot = 0,
					mutation = "Rainbow",
				},
				trip = "x",
				endsAt = 1,
			},
		}
		old.discovered = { MuggloSippito = { None = true, Golden = true, Frozen = true } }
		local data = PlayerSchema.migrate(old)
		expect.equal(data.version, PlayerSchema.VERSION)
		expect.equal(data.creatures[1].mutation, "Gilded")
		expect.equal(data.creatures[1].level, 9)
		expect.equal(data.creatures[2].mutation, "Frozen")
		expect.equal(data.creatures[3].mutation, nil)
		expect.equal(data.stash[1].mutation, "Mecha")
		expect.equal(data.capsules[1].mutation, "Prismatic")
		expect.equal(data.incubators["1"].mutation, "Gilded")
		expect.equal(data.expeditions[1].creature.mutation, "Prismatic")
		local found = data.discovered.MuggloSippito
		expect.truthy(found.None and found.Gilded and found.Frozen)
		expect.equal(found.Golden, nil)
	end)

	t.test("a v17 save (before trophies) starts with none", function()
		local old: any = PlayerSchema.newProfile()
		old.version = 17
		old.trophies = nil
		old.rebirths = 2
		local data = PlayerSchema.migrate(old)
		expect.equal(data.version, PlayerSchema.VERSION)
		expect.equal(data.trophies, 0)
		expect.equal(data.rebirths, 2)
	end)

	t.test("v20 wipes food progress and keeps what luck won", function()
		local old: any = PlayerSchema.newProfile()
		old.version = 19
		old.cash = 500
		old.foods = { GoldenBurger = 9 }
		local function creature(uid: string, mutation: string?, rolled: any): any
			return {
				uid = uid,
				id = "MuggloSippito",
				level = 6,
				xp = 90,
				slot = 1,
				mutation = mutation,
				rolled = rolled,
				eaten = { Taco = true, Pizza = false },
				combos = { StreetFeast = true },
				equipped = { "ShellUp" },
				meal = { foodId = "Taco", secondsLeft = 5 },
				restUntil = 7,
			}
		end
		old.creatures = {
			creature("food", "Cosmic", nil),
			creature("lucky", "Celestial", { Celestial = true }),
			creature("both", "Gilded", { Gilded = true }),
		}
		old.stash = { creature("stash", "Cosmic", { Frozen = true, Toxic = true }) }
		old.expeditions = { { creature = creature("trip", "Gilded", nil), trip = "x", endsAt = 1 } }
		local data: any = PlayerSchema.migrate(old)
		expect.equal(data.creatures[1].mutation, nil)
		expect.equal(data.creatures[2].mutation, "Celestial")
		expect.equal(data.creatures[3].mutation, "Gilded")
		expect.equal(data.stash[1].mutation, "Frozen")
		expect.equal(data.expeditions[1].creature.mutation, nil)
		for _, record in { data.creatures[1], data.stash[1], data.expeditions[1].creature } do
			expect.equal(record.eaten, nil)
			expect.equal(record.combos, nil)
			expect.equal(record.equipped, nil)
			expect.equal(record.meal, nil)
			expect.equal(record.level, 6)
			expect.equal(record.xp, 90)
			expect.equal(record.restUntil, 7)
		end
		expect.equal(data.foods.GoldenBurger, PlayerSchema.newProfile().foods.GoldenBurger)
		expect.equal(data.cash, 500)
	end)
end
