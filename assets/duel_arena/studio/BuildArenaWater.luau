--!strict
-- Real water for workspace.DuelArena: a terrain pool deep enough to swim in, falls and fountains
-- that move, and the invisible zones that push players (ArenaWaterController). It removes the
-- modelled water. Run in Studio (Edit) after SpreadArena; safe to run again.
-- To undo: destroy DuelArena.LiveWater and ReplicatedStorage.PondData.DuelArena, empty the terrain, run PlaceArena.
local TEX_FLOW = "rbxassetid://138598687635285"
local DROP, MIST, RING =
	"rbxassetid://132738044193152", "rbxassetid://108063257133734", "rbxassetid://118734025539669"
local FALL_SOUND = "rbxassetid://9120550276"
local WHITE, PALE = Color3.new(1, 1, 1), Color3.fromRGB(205, 245, 255)
local SHEET, STONE = Color3.fromRGB(40, 158, 196), Color3.fromRGB(214, 205, 190)
local PULL = 35 -- studs per second each second, as on the waterpark's falls
local BEAT = 0.4
local SURFACE, BED, STEP = -3, -12, -4.5 -- from the arena's floor; steps to climb out by
local MIDDLE = Vector3.new(0, 0, 2.4)
local OUTER = 105.5

local arena = (workspace :: any).DuelArena
local O: CFrame = arena:GetPivot()

for _, name in { "LiveWater" } do
	local old = arena:FindFirstChild(name)
	if old then
		old:Destroy()
	end
end
local all = Instance.new("Model")
all.Name, all.ModelStreamingMode = "LiveWater", Enum.ModelStreamingMode.Persistent

local function world(at: Vector3): Vector3
	return O * at
end
local function part(name: string, size: Vector3, cf: CFrame, solid: boolean): Part
	local p = Instance.new("Part")
	p.Name, p.Anchored, p.Size, p.CFrame = name, true, size, cf
	p.CanCollide, p.CanQuery, p.CanTouch, p.CastShadow = solid, solid, false, false
	p.Transparency = if solid then 0 else 1
	p.Material, p.Color = Enum.Material.SmoothPlastic, STONE
	p.TopSurface, p.BottomSurface = Enum.SurfaceType.Smooth, Enum.SurfaceType.Smooth
	p.Parent = all
	return p
end

-- 1. The pool: the old wading floor goes down to a new bed, with a step round both edges.
for _, c in arena.Collision:GetChildren() do
	local at = O:ToObjectSpace(c.CFrame).Position
	if c.Size.X > 170 and c.Size.X < 220 and math.abs(at.Z - 2) < 1 then
		c.CFrame = O * CFrame.new(at.X, BED - c.Size.Y / 2, at.Z)
	end
end
local bed = arena.Parts.DUEL_BATTLE_FLOOR:FindFirstChild("PoolBed")
if bed then
	bed.CFrame = O
		* CFrame.new(MIDDLE + Vector3.yAxis * (BED + 0.05))
		* (O.Rotation:Inverse() * bed.CFrame.Rotation)
end
local tall = STEP - BED
local inner = part(
	"InnerStep",
	Vector3.new(tall, 163, 163),
	O * CFrame.new(0, BED + tall / 2, 0) * CFrame.Angles(0, 0, math.pi / 2),
	true
)
inner.Shape = Enum.PartType.Cylinder
for i = 1, 48 do
	part(
		"OuterStep",
		Vector3.new(14.6, tall, 6),
		O
			* CFrame.new(MIDDLE)
			* CFrame.Angles(0, (2 * math.pi) * i / 48, 0)
			* CFrame.new(0, BED + tall / 2, -(OUTER + 1)),
		true
	)
end
-- Written cell by cell: a cell's water stands at its share of the cell, but FillCylinder's comes out 2 studs off.
local terrain = workspace.Terrain
local function flood(at: Vector3, radius: number, low: number, surface: number)
	local corner = Vector3.new(at.X - radius - 4, low, at.Z - radius - 4)
	local far = Vector3.new(at.X + radius + 4, surface, at.Z + radius + 4)
	local region = Region3.new(corner, far):ExpandToGrid(4)
	local base = region.CFrame.Position - region.Size / 2
	local materials, shares = terrain:ReadVoxels(region, 4)
	for x = 1, #materials do
		for y = 1, #materials[1] do
			for z = 1, #materials[1][1] do
				local dx, dz = base.X + x * 4 - 2 - at.X, base.Z + z * 4 - 2 - at.Z
				if dx * dx + dz * dz < radius * radius then
					materials[x][y][z] = Enum.Material.Water
					shares[x][y][z] = math.clamp((surface - base.Y) / 4 - (y - 1), 0, 1)
				end
			end
		end
	end
	terrain:WriteVoxels(region, 4, materials, shares)
end
-- the water of an earlier run goes first
terrain:ReplaceMaterial(
	Region3.new(O.Position - Vector3.new(210, 17, 210), O.Position + Vector3.new(210, 3, 210))
		:ExpandToGrid(4),
	4,
	Enum.Material.Water,
	Enum.Material.Air
)
flood(world(MIDDLE), OUTER, O.Y + BED, O.Y + SURFACE)
for _, x in { 1, 9.5, 18 } do -- the small pool behind the mountain
	flood(world(Vector3.new(x, 0, 187)), 11, O.Y - 13, O.Y - 8.9)
end
-- Swimming, splashes and the under-water view come from the ponds' own code.
local data = (game:GetService("ReplicatedStorage") :: any).PondData
local entry = data:FindFirstChild("DuelArena") or Instance.new("Configuration")
entry.Name = "DuelArena"
entry:SetAttribute("Centre", world(MIDDLE + Vector3.yAxis * SURFACE))
entry:SetAttribute("Outward", Vector3.zero) -- still water, no lip
entry:SetAttribute("Radius", OUTER)
entry:SetAttribute("Lip", OUTER)
entry.Parent = data

-- 2. Moving water: beams along a path, each one beat long, so streaks stretch as the water speeds up.
type Knot = { at: Vector3, go: Vector3, side: Vector3 }
local function pin(hold: BasePart, knot: Knot, lift: number): Attachment
	local along = knot.go.Unit
	local up = knot.side:Cross(along).Unit
	if up.Y < 0 then
		up = -up
	end
	local a = Instance.new("Attachment")
	a.Parent = hold
	a.WorldCFrame = CFrame.fromMatrix(knot.at + up * lift, along, up)
		* CFrame.Angles(math.pi / 2, 0, 0)
	return a
end
type Look = {
	tex: string,
	width: number,
	pace: number,
	color: Color3,
	lift: number,
	front: number,
	face: boolean?,
}
local function ribbon(
	hold: BasePart,
	knots: { Knot },
	beat: number,
	look: Look,
	clear: (number) -> number
)
	local last: Attachment? = nil
	for i, knot in knots do
		local a = pin(hold, knot, look.lift)
		if last then
			local b = Instance.new("Beam")
			b.Attachment0, b.Attachment1 = last, a
			b.CurveSize0 = knots[i - 1].go.Magnitude * beat / 3
			b.CurveSize1 = knot.go.Magnitude * beat / 3
			b.Width0, b.Width1, b.FaceCamera, b.Segments =
				look.width, look.width, look.face == true, 14
			b.Texture, b.TextureMode, b.TextureLength = look.tex, Enum.TextureMode.Stretch, 1
			b.TextureSpeed, b.Color = look.pace / beat, ColorSequence.new(look.color)
			b.LightInfluence, b.LightEmission, b.ZOffset =
				1, if look.tex == "" then 0 else 0.2, look.front
			b.Transparency =
				NumberSequence.new(clear((i - 2) / (#knots - 1)), clear((i - 1) / (#knots - 1)))
			b.Parent = hold
		end
		last = a
	end
end
local function emitter(hold: Instance, texture: string, set: { [string]: any })
	local e = Instance.new("ParticleEmitter")
	e.Texture, e.LightInfluence, e.LightEmission = texture, 1, 0
	e.Color = ColorSequence.new(Color3.fromRGB(225, 243, 250))
	for key, value in set do
		(e :: any)[key] = value
	end
	e.Parent = hold
end
-- Where falling water lands: drops thrown up, rings running out and a little mist.
local function landing(at: Vector3, wide: number, deep: number, power: number, onWater: boolean)
	local p = part("Landing", Vector3.new(wide, 0.2, deep), CFrame.new(at) * O.Rotation, false)
	emitter(p, DROP, {
		Rate = 26 * power,
		Lifetime = NumberRange.new(0.4, 0.8),
		Speed = NumberRange.new(8 * power, 17 * power),
		SpreadAngle = Vector2.new(38, 38),
		Acceleration = Vector3.new(0, -45, 0),
		Size = NumberSequence.new(0.5, 0.15),
		Transparency = NumberSequence.new(0.15, 0.8),
	})
	emitter(p, MIST, {
		Rate = 5 * power,
		Lifetime = NumberRange.new(1, 1.8),
		Speed = NumberRange.new(1, 4),
		SpreadAngle = Vector2.new(60, 60),
		Size = NumberSequence.new(2.5 * power, 7 * power),
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.25, 0.75),
			NumberSequenceKeypoint.new(1, 1),
		}),
	})
	if onWater then
		emitter(p, RING, {
			Rate = 2,
			Lifetime = NumberRange.new(1.4, 2.2),
			Speed = NumberRange.new(0.02),
			Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
			Size = NumberSequence.new(wide * 0.4, wide * 1.5),
			Transparency = NumberSequence.new(0.35, 1),
		})
	end
end
-- An invisible zone that moves players: Push = studs per second; Hold = a jet that carries you to its top.
local function zone(size: Vector3, cf: CFrame, push: Vector3, hold: boolean?)
	local p = part("Push", size, cf, false)
	p:SetAttribute("Push", push)
	p:SetAttribute("Hold", hold == true)
	p:AddTag("ArenaWater") -- Config.Duel.Water.Tag
end
-- Free fall from `from` with speed `go` for `seconds`.
local function flight(
	from: Vector3,
	go: Vector3,
	seconds: number,
	side: Vector3
): ({ Knot }, number)
	local count = math.max(math.round(seconds / BEAT), 1)
	local knots = {}
	for n = 0, count do
		local t = seconds * n / count
		table.insert(knots, {
			at = from + go * t - Vector3.yAxis * (PULL * t * t / 2),
			go = go - Vector3.yAxis * (PULL * t),
			side = side,
		})
	end
	return knots, seconds / count
end

-- 3. The falls: lip, foot (arena space), width
for _, f in
	{
		{ Vector3.new(29.5, 28.8, 112.8), Vector3.new(29.5, SURFACE, 103), 16.2 },
		{ Vector3.new(-29.5, 28.8, 112.8), Vector3.new(-29.5, SURFACE, 103), 16.2 },
		{ Vector3.new(48, 50.2, 135.6), Vector3.new(48, 26.9, 129), 12 },
		{ Vector3.new(-48, 50.2, 135.6), Vector3.new(-48, 26.9, 129), 12 },
		{ Vector3.new(10.8, 36.7, 181.2), Vector3.new(10.8, -8.9, 190.8), 19 },
	} :: { { any } }
do
	local lip, foot, wide = f[1] :: Vector3, f[2] :: Vector3, f[3] :: number
	local seconds = math.sqrt(2 * (lip.Y - foot.Y) / PULL)
	local out = O:VectorToWorldSpace((foot - lip) * Vector3.new(1, 0, 1)) / seconds
	local side = out.Unit:Cross(Vector3.yAxis)
	local knots, beat = flight(world(lip), out, seconds, side)
	-- two beats of level water before the lip
	for n = 1, 2 do
		table.insert(knots, 1, { at = world(lip) - out * (beat * n), go = out, side = side })
	end
	local hold = part("Fall", Vector3.one, CFrame.new(world(lip)), false)
	local function solid(least: number): (number) -> number
		return function(share)
			return if share == 0 then 0.6 else least
		end
	end
	ribbon(
		hold,
		knots,
		beat,
		{ tex = "", width = wide, pace = 0, color = SHEET, lift = 0, front = -0.5 },
		solid(0.15)
	)
	ribbon(
		hold,
		knots,
		beat,
		{ tex = TEX_FLOW, width = wide, pace = 1, color = WHITE, lift = 0.15, front = 0 },
		solid(0.05)
	)
	ribbon(
		hold,
		knots,
		beat,
		{ tex = TEX_FLOW, width = wide * 0.9, pace = 0.8, color = PALE, lift = 0.6, front = 0.4 },
		solid(0.4)
	)
	landing(world(foot + Vector3.yAxis * 0.2), wide, 4, 1.3, true)
	local middle = (world(lip) + world(foot)) / 2 + out * 0.1
	zone(
		Vector3.new(wide, lip.Y - foot.Y, 6),
		CFrame.lookAlong(middle, out.Unit),
		out.Unit * 14 - Vector3.yAxis * 30
	)
	local sound = Instance.new("Sound")
	sound.SoundId, sound.Looped, sound.Playing, sound.Volume = FALL_SOUND, true, true, 0.25
	sound.RollOffMaxDistance, sound.RollOffMinDistance = 110, 12
	sound.RollOffMode = Enum.RollOffMode.InverseTapered
	sound.Parent = part("FallSound", Vector3.one, CFrame.new(world(foot)), false)
end

-- 4. Fountains, in the ring of water between the floor and the stands: a column and a crown of arcs, thrown up and pulled down again.
for _, f in
	{
		{ Vector3.new(50, SURFACE, 81), 18, 5 },
		{ Vector3.new(-50, SURFACE, 81), 18, 5 },
		{ Vector3.new(87, SURFACE, 35), 14, 4.5 },
		{ Vector3.new(-87, SURFACE, 35), 14, 4.5 },
		{ Vector3.new(87, SURFACE, -31), 14, 4.5 },
		{ Vector3.new(-87, SURFACE, -31), 14, 4.5 },
		{ Vector3.new(30, SURFACE, -86), 14, 4.5 },
		{ Vector3.new(-30, SURFACE, -86), 14, 4.5 },
	} :: { { any } }
do
	local at = world(f[1])
	local height, reach = f[2] :: number, f[3] :: number
	local rise = math.sqrt(2 * PULL * height)
	local hold = part("Fountain", Vector3.new(1.4, 0.2, 1.4), CFrame.new(at), false)

	for k = 1, 8 do
		local a = (2 * math.pi) * k / 8
		local out = Vector3.new(math.cos(a), 0, math.sin(a))
		local size = if k % 2 == 0 then 1 else 0.72
		local up = rise * math.sqrt(size)
		local seconds = 2 * up / PULL
		local go = out * (reach * (if k % 2 == 0 then 0.75 else 1.05) / seconds)
			+ Vector3.yAxis * up
		local knots = flight(at, go, seconds, out:Cross(Vector3.yAxis))
		local ends = { knots[1], knots[#knots] } -- one beam is an exact arc
		for _, look in
			{
				{
					tex = TEX_FLOW,
					width = 1.5,
					pace = 1,
					color = WHITE,
					lift = 0,
					front = 0.2,
					face = true,
				},
				{
					tex = "",
					width = 0.45,
					pace = 0,
					color = PALE,
					lift = 0,
					front = 0,
					face = true,
				},
			} :: { Look }
		do
			ribbon(hold, ends, seconds, look, function(share)
				return if look.tex == "" then 0.35 + share * 0.4 else 0.05 + share * 0.3
			end)
		end
	end
	local climb = rise / PULL
	emitter(hold, DROP, {
		Rate = 70,
		Lifetime = NumberRange.new(climb * 1.5, climb * 1.9),
		Speed = NumberRange.new(rise * 0.85, rise),
		SpreadAngle = Vector2.new(8, 8),
		Acceleration = Vector3.new(0, -PULL, 0),
		Size = NumberSequence.new(0.5, 0.2),
		Transparency = NumberSequence.new(0.1, 0.6),
	})
	landing(at + Vector3.yAxis * 0.2, reach * 2, reach * 2, 0.9, true)
	zone(
		Vector3.new(5, height + 4, 5),
		CFrame.new(at + Vector3.yAxis * (height / 2)),
		Vector3.yAxis * 34,
		true
	)
end

-- 5. The modelled water goes.
local gone = 0
for _, item in arena.Parts:GetChildren() do
	if item.Name:find("^DUEL_WATER_") or item.Name:find("^DUEL_JET_") then
		item:Destroy()
		gone += 1
	end
end
local foam = arena:FindFirstChild("Water")
if foam then
	foam:Destroy()
end
all.Parent = arena
return `{gone} modelled pieces removed, {#all:GetDescendants()} new objects`
