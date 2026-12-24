--!strict
-- Unit tests for Cart and its config. Run with src/server/Tests/RunTests.

local Cart = require(script.Parent.Cart)
local Config = require(script.Parent.Parent.Config)

return function(t: any)
	local expect = t.expect
	local track = Config.Upgrades.Cart

	t.test("a load survives being sent, auras and all", function()
		local load = Cart.decode(Cart.encode(3, { "", "Gold", "" })) :: Cart.Load
		expect.equal(load.tier, 3)
		expect.equal(#load.auras, 3)
		expect.equal(load.auras[1], "")
		expect.equal(load.auras[2], "Gold")
		expect.equal(#(Cart.decode(Cart.encode(2, { "" })) :: Cart.Load).auras, 1)
		expect.equal(Cart.decode("nonsense"), nil)
	end)

	t.test("carts hold 3 to 24 and a full one fits an empty bag", function()
		expect.equal(track.counts[1], 1)
		expect.equal(track.counts[2], 3)
		expect.equal(track.counts[#track.counts], 24)
		expect.equal(#Config.Cart.Rows, #track.counts)
		expect.truthy(Config.Hatch.MaxCapsules >= track.counts[#track.counts])
	end)

	t.test("no two capsules share a place", function()
		local function distinct(at: (index: number) -> Vector3, count: number)
			for a = 1, count do
				for b = a + 1, count do
					expect.truthy((at(a) - at(b)).Magnitude > 1)
				end
			end
		end
		local cart = Config.Cart
		for tier, count in track.counts do
			distinct(function(index)
				return Cart.slot(
					index,
					cart.Columns,
					cart.Rows[tier],
					cart.Spacing,
					cart.LayerHeight
				)
			end, count)
		end
		distinct(function(index)
			return Cart.spill(index, cart.SpillPerRing, cart.SpillFirst, cart.SpillStep)
		end, 24)
	end)

	t.test("a knock spills a share, at least one, never more than all", function()
		expect.equal(Cart.knocked(1, 0.34), 1)
		expect.equal(Cart.knocked(3, 0.34), 2)
		expect.equal(Cart.knocked(24, 0.25), 6)
		expect.equal(Cart.knocked(2, 5), 2)
	end)
end
