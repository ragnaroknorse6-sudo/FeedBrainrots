--!strict
-- Unit tests for Magazine. Run with src/server/Tests/RunTests.

local Magazine = require(script.Parent.Magazine)

return function(t: any)
	local expect = t.expect

	t.test("the last round starts a reload that refills", function()
		local state = Magazine.new(2)
		expect.truthy(Magazine.take(state, 10, 2, 1.2, 0))
		expect.truthy(Magazine.take(state, 10.25, 2, 1.2, 0))
		expect.falsy(Magazine.take(state, 11, 2, 1.2, 0))
		expect.truthy(Magazine.take(state, 11.45, 2, 1.2, 0))
		expect.equal(state.ammo, 1)
	end)

	t.test("slack lets a shot arrive just before the reload ends", function()
		local state = Magazine.new(1)
		Magazine.take(state, 0, 1, 1, 0)
		expect.falsy(Magazine.take(state, 0.8, 1, 1, 0.1))
		expect.truthy(Magazine.take(state, 0.95, 1, 1, 0.1))
	end)

	t.test("reload only when part empty and not already reloading", function()
		local state = Magazine.new(3)
		expect.falsy(Magazine.reload(state, 0, 3, 1))
		Magazine.take(state, 0, 3, 1, 0)
		expect.truthy(Magazine.reload(state, 0, 3, 1))
		expect.falsy(Magazine.reload(state, 0.5, 3, 1))
		expect.falsy(Magazine.take(state, 0.5, 3, 1, 0))
		Magazine.update(state, 1, 3)
		expect.equal(state.ammo, 3)
	end)
end
