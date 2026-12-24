--!strict
-- Unit tests for MapView. Run with src/server/Tests/RunTests.

local MapView = require(script.Parent.MapView)

local CENTRE = Vector2.new(0, 120)

return function(t: any)
	local expect = t.expect

	t.test("the centre is the middle of the picture, north is up", function()
		local middle = MapView.toPicture(CENTRE, CENTRE, 4400)
		expect.near(middle.X, 0.5)
		expect.near(middle.Y, 0.5)
		local north = MapView.toPicture(Vector2.new(0, -980), CENTRE, 4400)
		expect.near(north.Y, 0.25)
	end)

	t.test("toWorld undoes toPicture", function()
		local point = Vector2.new(-1039, 600)
		local back = MapView.toWorld(MapView.toPicture(point, CENTRE, 4400), CENTRE, 4400)
		expect.near(back.X, point.X, 0.01)
		expect.near(back.Y, point.Y, 0.01)
	end)

	t.test("headings run clockwise from north", function()
		expect.near(MapView.heading(Vector3.new(0, 0, -1)), 0)
		expect.near(MapView.heading(Vector3.new(1, 0, 0)), 90)
		expect.near(MapView.heading(Vector3.new(-1, 0, 0)), -90)
	end)

	t.test("turnTo is measured from where you look", function()
		local north, east = Vector3.new(0, 0, -5), Vector3.new(5, 0, 0)
		expect.near(MapView.turnTo(Vector3.xAxis, north), 0)
		expect.near(MapView.turnTo(Vector3.xAxis, east), 90)
		expect.near(MapView.turnTo(Vector3.zAxis, north), -90) -- looking east
	end)

	t.test("steepen exaggerates a climb or drop, up to its limit", function()
		local ahead = Vector3.new(0, 0, -1)
		local down = MapView.steepen(Vector3.new(10, -10, 0), ahead, 1.5, 80)
		expect.near(math.deg(math.asin(down.Y)), -67.5, 0.01)
		expect.near(down.Magnitude, 1)
		expect.near(MapView.steepen(Vector3.new(0, 0, 9), ahead, 3, 80).Z, 1)
		local under = MapView.steepen(Vector3.new(0, -50, 0), ahead, 3, 80)
		expect.near(math.deg(math.asin(under.Y)), -80, 0.01)
		expect.near(under.X, 0)
	end)

	t.test("far targets sit on the edge, near ones stay", function()
		expect.near(MapView.clampToCircle(Vector2.new(300, 0), 50).X, 50)
		expect.near(MapView.clampToCircle(Vector2.new(30, 0), 50).X, 30)
	end)

	t.test("the view cannot leave the picture", function()
		local kept = MapView.clampCentre(Vector2.new(9000, -9000), CENTRE, 4400)
		expect.near(kept.X, 2200)
		expect.near(kept.Y, -2080)
	end)
end
