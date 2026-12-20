--!strict
-- Tests for bubble looks. BubbleRoll.spec proves the contents don't change
-- what is sent; this covers what a client builds from it.
-- Run with src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local BubbleSpec = require(script.Parent.BubbleSpec)

local SEEDS = 100

return function(t: any)
	local expect = t.expect

	-- Every skin's sparkle and wobble style exists in Config.Bubbles.
	t.test("every skin's sparkle and wobble exist", function()
		for skinId, skin in Config.BubbleSkins do
			expect.truthy(Config.Bubbles.Sparkles[skin.sparkle] ~= nil or error(`{skinId} sparkle`))
			expect.truthy(Config.Bubbles.Wobbles[skin.wobble] ~= nil or error(`{skinId} wobble`))
		end
	end)

	-- The pool is shared by every bubble.
	t.test("the skin pool has about a dozen looks", function()
		local n = 0
		for _ in Config.BubbleSkins do
			n += 1
		end
		expect.truthy(n >= 10)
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

	-- Same skin and seed, same look.
	t.test("same skin and seed give the same spec", function()
		local a = BubbleSpec.forBubble("Sunset", 77)
		local b = BubbleSpec.forBubble("Sunset", 77)
		expect.equal(a.skin, b.skin)
		expect.equal(a.flight.diameter, b.flight.diameter)
		expect.equal(a.flight.wobblePhase, b.flight.wobblePhase)
	end)

	-- An unknown skin is an error, not a silent default.
	t.test("unknown skin id errors", function()
		expect.throws(function()
			BubbleSpec.forBubble("NotASkin", 1)
		end)
	end)
end
