--!strict
-- Places a rebirth job can send a player to (Config.RebirthJobs, type Visit).
-- Positions are where the map has them (hub at 0, 0); move them with the map.
-- A player is there when within `radius` studs across and between `below` and
-- `above` studs of `position`. Server: RebirthService. Client: JobMarkers.

export type Place = {
	name: string,
	position: Vector3, -- on the floor
	radius: number,
	below: number,
	above: number,
}

local function place(name: string, position: Vector3, radius: number): Place
	return { name = name, position = position, radius = radius, below = 20, above = 60 }
end

local Places: { [string]: Place } = {
	SpinWheel = place("the Spin Wheel", Vector3.new(0, 0, 130), 32), -- not the hub itself: players load in there
	Arena1 = place("the North Generator", Vector3.new(0, 35, -1524), 130),
	Arena2 = place("the Southwest Generator", Vector3.new(-1603, -35, 1252), 130),
	Arena3 = place("the Southeast Generator", Vector3.new(1603, 15, 1252), 130),
	Arena4 = place("the Northwest Generator", Vector3.new(-1604, -21, -600), 130),
	Arena5 = place("the South Generator", Vector3.new(1, 25, 2176), 130),
	Arena6 = place("the Northeast Generator", Vector3.new(1603, 43, -600), 130),
	Lair1 = place("the West Sky Lair", Vector3.new(-531, 140, -300), 70),
	Lair2 = place("the South Sky Lair", Vector3.new(540, 97, 1000), 70),
	Lair3 = place("the East Sky Lair", Vector3.new(531, 190, -300), 70),
	Waterpark = place("the Water Park", Vector3.new(8, 45, 652), 220),
}

return Places
