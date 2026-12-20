--!strict
-- Fairness tests for bubble looks: nothing a player can see may tell them a
-- bubble's rarity before it is caught. Reads the real Config on purpose,
-- so a Config change that breaks the rule fails here.
-- Run with src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local BubbleSpec = require(script.Parent.BubbleSpec)

local SEEDS = 100

-- tier -> creature ids, and the set of rarity ids.
local function creaturesByTier(): { [string]: { string } }
	local byTier: { [string]: { string } } = {}
	for id, def in Config.Creatures do
		local list = byTier[def.rarity]
		if list == nil then
			list = {}
			byTier[def.rarity] = list
		end
		table.insert(list, id)
	end
	return byTier
end

local function countKeys(set: { [string]: boolean }): number
	local n = 0
	for _ in set do
		n += 1
	end
	return n
end

local function describe(value: any): string
	if typeof(value) == "Color3" then
		return value:ToHex()
	end
	return tostring(value)
end

return function(t: any)
	local expect = t.expect

	-- Every creature names a skin that exists in the pool.
	t.test("every creature has a valid bubbleSkin", function()
		for id, def in Config.Creatures do
			if Config.BubbleSkins[def.bubbleSkin] == nil then
				error(`{id} has unknown bubbleSkin {def.bubbleSkin}`)
			end
		end
	end)

	-- A used skin must be shared by two or more rarity tiers.
	t.test("no skin is used by only one rarity tier", function()
		local tiersBySkin: { [string]: { [string]: boolean } } = {}
		for _, def in Config.Creatures do
			local tiers = tiersBySkin[def.bubbleSkin] or {}
			tiers[def.rarity] = true
			tiersBySkin[def.bubbleSkin] = tiers
		end
		for skinId, tiers in tiersBySkin do
			if countKeys(tiers) < 2 then
				error(`skin {skinId} is used by only one rarity tier`)
			end
		end
	end)

	-- Each skin part (tint, accent, pattern, glow, sparkle, wobble) that is
	-- in use must appear in two or more tiers, so no single part gives a
	-- tier away either.
	t.test("no skin part is used by only one rarity tier", function()
		local tiersByValue: { [string]: { [string]: boolean } } = {}
		for _, def in Config.Creatures do
			local skin = Config.BubbleSkins[def.bubbleSkin]
			for field, value in skin :: any do
				local key = `{field}={describe(value)}`
				local tiers = tiersByValue[key] or {}
				tiers[def.rarity] = true
				tiersByValue[key] = tiers
			end
		end
		for key, tiers in tiersByValue do
			if countKeys(tiers) < 2 then
				error(`skin part {key} is used by only one rarity tier`)
			end
		end
	end)

	-- Every skin's sparkle and wobble style exists in Config.Bubbles.
	t.test("every skin's sparkle and wobble exist", function()
		for skinId, skin in Config.BubbleSkins do
			expect.truthy(Config.Bubbles.Sparkles[skin.sparkle] ~= nil or error(`{skinId} sparkle`))
			expect.truthy(Config.Bubbles.Wobbles[skin.wobble] ~= nil or error(`{skinId} wobble`))
		end
	end)

	-- Flight (size, timing, glow strength...) is identical for every creature
	-- of every tier given the same seed: it depends on the seed only.
	t.test("no flight parameter differs by rarity", function()
		local byTier = creaturesByTier()
		local reference: string? = nil
		for _, ids in byTier do
			for _, id in ids do
				for seed = 1, SEEDS do
					local flight = BubbleSpec.forBubble(id, seed).flight
					local other = BubbleSpec.forBubble(reference or id, seed).flight
					for field, value in flight :: any do
						if (other :: any)[field] ~= value then
							error(
								`flight.{field} differs between {id} and {reference} at seed {seed}`
							)
						end
					end
				end
				reference = reference or id
			end
		end
	end)

	-- Flight tuning never mentions a rarity: no rarity id appears as a key
	-- or a string anywhere in Config.Bubbles.
	t.test("Config.Bubbles never refers to a rarity", function()
		local function scan(value: any, path: string)
			if typeof(value) == "string" and Config.Rarities[value :: any] then
				error(`{path} is the rarity {value}`)
			elseif typeof(value) == "table" then
				for key, child in value do
					if typeof(key) == "string" and Config.Rarities[key :: any] then
						error(`{path}.{key} is keyed by rarity`)
					end
					scan(child, `{path}.{key}`)
				end
			end
		end
		scan(Config.Bubbles, "Config.Bubbles")
	end)

	-- The shell size varies with the seed, inside DiameterJitter.
	t.test("diameter varies by seed within its jitter", function()
		local look = Config.Bubbles.Look
		local low, high = math.huge, -math.huge
		for seed = 1, SEEDS do
			local d = BubbleSpec.flight(seed).diameter
			low, high = math.min(low, d), math.max(high, d)
		end
		expect.truthy(low >= look.Diameter * (1 - look.DiameterJitter) - 1e-9)
		expect.truthy(high <= look.Diameter * (1 + look.DiameterJitter) + 1e-9)
		expect.truthy(high - low > 0)
	end)

	-- Same seed, same look.
	t.test("same creature and seed give the same spec", function()
		local a = BubbleSpec.forBubble("SneakeroToastini", 77)
		local b = BubbleSpec.forBubble("SneakeroToastini", 77)
		expect.equal(a.skin, b.skin)
		expect.equal(a.flight.diameter, b.flight.diameter)
		expect.equal(a.flight.creatureYaw, b.flight.creatureYaw)
	end)

	-- An unknown creature is an error, not a silent default.
	t.test("unknown creature id errors", function()
		expect.throws(function()
			BubbleSpec.forBubble("NotACreature", 1)
		end)
	end)
end
