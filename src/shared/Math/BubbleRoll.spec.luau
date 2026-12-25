--!strict
-- Unit tests for BubbleRoll: a bubble shows nothing about its contents except
-- the aura. Run with src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local BubbleRoll = require(script.Parent.BubbleRoll)

local SEEDS = 200
local ROLLS = 200_000
local SKINS = { "A", "B", "C" }

local TUNING: BubbleRoll.Tuning = table.freeze({
	AuraStyles = table.freeze({ Legendary = "Gold", Mythic = "Rainbow" }),
	MaxAuraBubbles = 2,
	PityPops = 30,
	PityRarity = "Rare",
})

local ENTRIES: { BubbleRoll.Entry } = {
	{ id = "Common", order = 1, weight = 55, creatures = { "c1", "c2" } },
	{ id = "Uncommon", order = 2, weight = 25, creatures = { "u1" } },
	{ id = "Rare", order = 3, weight = 12, creatures = { "r1" } },
	{ id = "Epic", order = 4, weight = 6, creatures = { "e1" } },
	{ id = "Legendary", order = 5, weight = 1.8, creatures = { "l1" } },
	{ id = "Mythic", order = 6, weight = 0.2, creatures = { "m1" } },
}

local ORIGIN = CFrame.new(1, 2, 3)

local function spawn(seed: number, aurasAlive: number, forced: string?): BubbleRoll.Spawn
	return BubbleRoll.spawn(Random.new(seed), ENTRIES, TUNING, SKINS, aurasAlive, forced)
end

return function(t: any)
	local expect = t.expect

	-- Whatever is inside, the same random stream gives the same look.
	t.test("no visible value except the aura differs by rarity", function()
		for seed = 1, SEEDS do
			local reference = BubbleRoll.payload(spawn(seed, 0, "Common"), 1, 1, 0, ORIGIN) :: any
			for _, entry in ENTRIES do
				local payload = BubbleRoll.payload(spawn(seed, 0, entry.id), 1, 1, 0, ORIGIN) :: any
				for _, field in { "id", "generatorId", "skinId", "seed", "spawnTime", "origin" } do
					if payload[field] ~= reference[field] then
						error(`{field} differs for {entry.id} at seed {seed}`)
					end
				end
				expect.equal(payload.aura, TUNING.AuraStyles[entry.id])
			end
		end
	end)

	-- Nothing else may ride along to the client.
	t.test("the payload carries only the look and the aura", function()
		local allowed: { [string]: boolean } = {
			id = true,
			generatorId = true,
			skinId = true,
			aura = true,
			seed = true,
			spawnTime = true,
			origin = true,
		}
		for _, entry in ENTRIES do
			local payload = BubbleRoll.payload(spawn(1, 0, entry.id), 1, 1, 0, ORIGIN)
			for key in payload :: any do
				if not allowed[key] then
					error(`payload has {key}`)
				end
			end
		end
	end)

	t.test("no aura past MaxAuraBubbles", function()
		local full = spawn(1, TUNING.MaxAuraBubbles, "Mythic")
		expect.equal(full.aura, nil)
		expect.equal(full.rarity, nil)
	end)

	t.test("an ordinary spawn decides nothing but the aura rarities", function()
		local rng = Random.new(5)
		for _ = 1, ROLLS / 20 do
			local result = BubbleRoll.spawn(rng, ENTRIES, TUNING, SKINS, 0, nil)
			local decided = result.rarity
			if decided then
				expect.truthy(result.aura)
				expect.equal(result.aura, TUNING.AuraStyles[decided])
			end
		end
	end)

	t.test("a bubble without an aura never gives an aura rarity", function()
		local rng = Random.new(6)
		for i = 1, ROLLS / 20 do
			local pop = BubbleRoll.pop(rng, ENTRIES, TUNING, {}, nil, i % TUNING.PityPops)
			expect.equal(TUNING.AuraStyles[pop.rarity], nil)
		end
	end)

	t.test("an aura bubble gives its rarity and a creature of it", function()
		local pop = BubbleRoll.pop(Random.new(7), ENTRIES, TUNING, {}, "Mythic", 12)
		expect.equal(pop.rarity, "Mythic")
		expect.equal(pop.creatureId, "m1")
		expect.equal(pop.pity, 0)
	end)

	t.test("pity forces Rare or better on the 30th pop", function()
		local rng = Random.new(8)
		for _ = 1, SEEDS do
			local pop = BubbleRoll.pop(rng, ENTRIES, TUNING, {}, nil, TUNING.PityPops - 1)
			expect.truthy(pop.rarity == "Rare" or pop.rarity == "Epic")
			expect.equal(pop.pity, 0)
		end
	end)

	t.test("the pity count grows on a miss and resets on a hit", function()
		expect.equal(BubbleRoll.pop(Random.new(9), ENTRIES, TUNING, {}, "Common", 4).pity, 5)
		expect.equal(BubbleRoll.pop(Random.new(9), ENTRIES, TUNING, {}, "Rare", 4).pity, 0)
	end)

	t.test("Config mutation rates (2% in all)", function()
		local rng = Random.new(10)
		local counts: { [string]: number } = {}
		for _ = 1, ROLLS do
			local id = BubbleRoll.mutation(rng, Config.Mutations)
			if id then
				counts[id] = (counts[id] or 0) + 1
			end
		end
		local total = 0
		for id, def in Config.Mutations do
			-- Within 4 standard deviations of the expected share.
			expect.near((counts[id] or 0) / ROLLS, def.chance, 4 * math.sqrt(def.chance / ROLLS))
			total += def.chance
		end
		expect.near(total, 0.02)
	end)

	t.test("Config.Pop matches the rarities and aura looks", function()
		for rarity, style in Config.Pop.AuraStyles :: { [string]: string } do
			expect.truthy((Config.Rarities :: any)[rarity])
			expect.truthy((Config.Bubbles.Auras :: any)[style])
		end
		expect.truthy((Config.Rarities :: any)[Config.Pop.PityRarity])
		expect.equal(Config.Pop.MaxAuraBubbles, 2)
		expect.equal(Config.Pop.PityPops, 30)
	end)
end
