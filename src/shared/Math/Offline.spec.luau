--!strict
-- Unit tests for Offline. Run with src/server/Tests/RunTests.

local Offline = require(script.Parent.Offline)

return function(t: any)
	local expect = t.expect

	t.test("offline cash is a share of income, up to the cap", function()
		local cash, seconds = Offline.earn(100, 3600, 0.25, 28800)
		expect.equal(cash, 90_000)
		expect.equal(seconds, 3600)
		local capped, cappedSeconds = Offline.earn(100, 1e6, 0.25, 28800)
		expect.equal(capped, 720_000)
		expect.equal(cappedSeconds, 28800)
	end)

	t.test("a clock that went back pays nothing", function()
		expect.equal((Offline.earn(100, -50, 0.25, 28800)), 0)
	end)

	t.test("durations read as hours and minutes", function()
		expect.equal(Offline.duration(11_520), "3h 12m")
		expect.equal(Offline.duration(720), "12m")
	end)
end
