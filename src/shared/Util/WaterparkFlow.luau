--!strict
-- Where the waterpark's water goes and how high its waves are. Shared by the server (tubes) and each player's own screen.
local Config = require(script.Parent.Parent.Config).Waterpark
local ORIGIN = Config.Origin
local Flow = {}

type Leg = {
	from: Vector2,
	along: Vector2,
	length: number,
	wide: number,
	speed: number,
	last: boolean,
}
local legs: { Leg } = {}
for _, current in Config.Currents do
	local points = current.points
	for i = 1, #points - 1 do
		local gap = points[i + 1] - points[i]
		table.insert(legs, {
			from = points[i],
			along = gap.Unit,
			length = gap.Magnitude,
			wide = current.wide,
			speed = current.speed,
			last = i == #points - 1 and current.brim,
		})
	end
end

-- The pool on the falls hill: a round basin and a straight outlet to the lip
local HILL = Config.Hill
local function inHill(x: number, z: number): boolean
	local px, pz = (x - HILL.Middle.X) / HILL.Radius.X, (z - HILL.Middle.Y) / HILL.Radius.Y
	return px * px + pz * pz < 1
		or math.abs(x - HILL.Middle.X) < HILL.OutletHalf and z > HILL.LipZ and z < HILL.Middle.Y
end
local function onHill(off: Vector3): boolean
	return off.Y > HILL.Level - Config.Depth and inHill(off.X, off.Z)
end

-- Height of the still water at a place: the hill pool's or the lake's
function Flow.level(place: Vector3): number
	return ORIGIN.Y + if onHill(place - ORIGIN) then HILL.Level else Config.WaterHeight
end

-- Is there water over this spot at all?
function Flow.over(place: Vector3): boolean
	local off, radius = place - ORIGIN, Config.IslandRadius
	return onHill(off) or (off.X / radius.X) ^ 2 + (off.Z / radius.Y) ^ 2 < 1
end

-- The hill pool gathers toward its outlet and quickens up to the lip.
local function hill(off: Vector3): Vector3
	local mouth = HILL.Middle.Y - HILL.Radius.Y
	local side = HILL.Middle.X - off.X
	if off.Z > mouth then
		local way = Vector3.new(side, 0, mouth - HILL.Aim - off.Z)
		return way.Unit * HILL.PoolSpeed
	end
	local share = math.clamp((mouth - off.Z) / (mouth - HILL.LipZ), 0, 1)
	return Vector3.new(
		side * HILL.Gather,
		0,
		-(HILL.PoolSpeed + (HILL.LipSpeed - HILL.PoolSpeed) * share)
	)
end

-- Falling water. Each sheet is as wide as its fall and reaches from the lip down to where it ends.
type Sheet = { lip: Vector3, out: Vector3, half: number, drop: number, reach: number, run: number }
local sheets: { Sheet } = {}
for _, fall in Config.Falls do
	local out, lip = fall.out, fall.lip
	if fall.angle then -- an edge fall: its place on the island's rim
		local radius = Config.IslandRadius
		lip = Vector3.new(-radius.X * math.cos(fall.angle), 0, radius.Y * math.sin(fall.angle))
		out = Vector3.new(-math.cos(fall.angle) / radius.X, 0, math.sin(fall.angle) / radius.Y).Unit
	end
	table.insert(sheets, {
		lip = lip,
		out = out,
		half = fall.wide / 2,
		drop = fall.drop,
		reach = fall.reach,
		run = fall.run,
	})
end

-- How fast the falling water moves at a place, or nil outside every fall. It gains speed on the way down.
function Flow.fall(place: Vector3): Vector3?
	local off = place - ORIGIN
	for _, sheet in sheets do
		local gap = off - sheet.lip
		local down = -gap.Y
		if down < -Config.FallHead or down > sheet.drop then
			continue
		end
		local ahead = gap:Dot(sheet.out)
		local across = math.abs(gap.X * sheet.out.Z - gap.Z * sheet.out.X)
		if across < sheet.half and ahead > 0 and ahead < sheet.reach then
			local speed = math.sqrt(2 * Config.FallPull * math.max(down, 0))
			return sheet.out * sheet.run - Vector3.new(0, speed, 0)
		end
	end
	return nil
end

-- Slides: the nearest piece of chute under a place. Gives the way the water runs, its speed, and the
-- place a rider heads for: past this piece, so they are steered through the bends.
type Piece = { from: Vector3, along: Vector3, length: number, speed: number, aim: Vector3 }
local pieces: { Piece } = {}
local slideLow, slideHigh = Vector3.one * math.huge, -Vector3.one * math.huge
for _, path in Config.Slides do
	for i = 1, #path - 1 do
		local gap = path[i + 1] - path[i]
		local drop = math.max(path[1].Y - path[i].Y, 0)
		table.insert(pieces, {
			from = path[i],
			along = gap.Unit,
			length = gap.Magnitude,
			speed = math.min(
				math.sqrt(Config.SlideStart ^ 2 + 2 * Config.SlidePull * drop),
				Config.SlideTop
			),
			aim = path[math.min(i + 2, #path)] + gap.Unit + Vector3.yAxis * Config.SlideSeat,
		})
		slideLow, slideHigh = slideLow:Min(path[i]), slideHigh:Max(path[i])
	end
end
slideLow -= Vector3.one * Config.SlideReach
slideHigh += Vector3.one * (Config.SlideReach + Config.SlideHead)
function Flow.slide(place: Vector3): (Vector3?, number, Vector3)
	local off = place - ORIGIN
	if off:Max(slideLow) ~= off or off:Min(slideHigh) ~= off then
		return nil, 0, Vector3.zero
	end
	local best, found = Config.SlideReach ^ 2, nil :: Piece?
	for _, piece in pieces do
		local gap = off - piece.from
		local t = math.clamp(gap:Dot(piece.along), 0, piece.length)
		local away = gap - piece.along * t
		if away.Y > -1 and away.Y < Config.SlideHead then
			local flat = away.X * away.X + away.Z * away.Z
			if flat < best then
				best, found = flat, piece
			end
		end
	end
	if not found then
		return nil, 0, Vector3.zero
	end
	return found.along, found.speed, ORIGIN + found.aim
end

-- Studs per second at a place. It dies out before the island's edge, so nobody drifts off by standing still.
function Flow.at(place: Vector3): Vector3
	place -= ORIGIN
	if onHill(place) then
		return hill(place)
	end
	local x, z, total = 0, 0, 0
	for _, leg in legs do
		local dx, dz = place.X - leg.from.X, place.Z - leg.from.Y
		local t = dx * leg.along.X + dz * leg.along.Y
		local near = math.clamp(t, 0, leg.length)
		local ox, oz = dx - leg.along.X * near, dz - leg.along.Y * near
		local share = 1 - math.sqrt(ox * ox + oz * oz) / leg.wide
		if share > 0 then
			local speed = leg.speed * share
			if leg.last then
				speed *= math.clamp((leg.length - t) / Config.BrimFade, 0, 1)
			end
			x += leg.along.X * speed * share
			z += leg.along.Y * speed * share
			total += share
		end
	end
	if total == 0 then
		return Vector3.zero
	end
	return Vector3.new(x / total, 0, z / total)
end

-- Height of the waves and how steeply they lean along X and Z
function Flow.wave(x: number, z: number, clock: number): (number, number, number)
	local height, leanX, leanZ = 0, 0, 0
	for _, w in Config.Waves do
		local turn = 2 * math.pi / w.length
		local angle = (x * w.x + z * w.z) * turn - clock * 2 * math.pi / w.seconds
		height += w.height * math.sin(angle)
		local slope = w.height * turn * math.cos(angle)
		leanX += slope * w.x
		leanZ += slope * w.z
	end
	return height, leanX, leanZ
end

return Flow
