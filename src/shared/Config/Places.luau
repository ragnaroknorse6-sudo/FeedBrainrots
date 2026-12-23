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
	Arena1 = place("the North Generator", Vector3.new(0, 35, -1200), 130),
	Arena2 = place("the West Generator", Vector3.new(-1039, -35, 600), 130),
	Arena3 = place("the East Generator", Vector3.new(1039, 15, 600), 130),
	Lair1 = place("the West Sky Lair", Vector3.new(-1039, 140, -600), 70),
	Lair2 = place("the South Sky Lair", Vector3.new(0, 97, 1200), 70),
	Lair3 = place("the East Sky Lair", Vector3.new(1039, 190, -600), 70),
	Waterpark = place("the Water Park", Vector3.new(8, 45, 1900), 220),
}

return Places
