--!strict
-- Gives the main and floating islands' pools and falls the waterpark's water: streaks that speed up as they
-- drop, a current over each pool, rings and mist. Run in Studio (Edit); safe to run again.
-- To undo: destroy Scenery.IslandWater and enable each fall's Spray again.
local TEX_FLOW = "rbxassetid://138598687635285"
local WHITE, PALE = Color3.new(1, 1, 1), Color3.fromRGB(205, 245, 255)
local SHEET = Color3.fromRGB(40, 158, 196)
local DEEP = Color3.fromRGB(12, 92, 122)
local BEAT, PULL = 0.5, 35 -- as in BuildFlowRibbons
local STRIP = 18 -- widest one streak picture is stretched
local LEVEL = 4 -- beams of level water before the lip
local FLAT = Vector3.new(1, 0, 1)

local scenery = (workspace :: any).Scenery
local fx = (workspace :: any).Waterpark.WATERPARK_EFFECTS
local ringsFrom, mistFrom = fx:FindFirstChild("POOL_1", true), nil
for _, item in fx:GetDescendants() do
	if not mistFrom and item.Name:find("^EDGE_FALL_.*_MIST$") then
		mistFrom = item
	end
	if not ringsFrom and item.Name:find("^POOL_%d") then
		ringsFrom = item
	end
end

type Knot = { at: Vector3, go: Vector3 }
type Look = {
	tex: string,
	width: number,
	speed: number,
	color: Color3,
	glow: number,
	lift: number,
	front: number,
}

local function ribbon(
	parent: BasePart,
	side: Vector3,
	shift: number,
	knots: { Knot },
	beat: number,
	look: Look,
	clear: { number }
)
	local last: Attachment? = nil
	for i, knot in knots do
		local along = knot.go.Unit
		local up = side:Cross(along).Unit
		if up.Y < 0 or (up.Y < 0.01 and up:Dot(knots[1].go) < 0) then
			up = -up
		end
		local pin = Instance.new("Attachment")
		pin.Parent = parent
		pin.WorldCFrame = CFrame.fromMatrix(knot.at + side * shift + up * look.lift, along, up)
			* CFrame.Angles(math.pi / 2, 0, 0)
		if last then
			local b = Instance.new("Beam")
			b.Attachment0, b.Attachment1 = last, pin
			b.CurveSize0, b.CurveSize1 =
				knots[i - 1].go.Magnitude * beat / 3, knot.go.Magnitude * beat / 3
			b.Width0, b.Width1, b.FaceCamera, b.Segments = look.width, look.width, false, 8
			b.Texture, b.TextureMode, b.TextureLength = look.tex, Enum.TextureMode.Stretch, 1
			b.TextureSpeed, b.Color = look.speed / beat, ColorSequence.new(look.color)
			b.LightInfluence, b.LightEmission, b.ZOffset = 1, look.glow, look.front
			b.Transparency = NumberSequence.new(clear[i - 1], clear[i])
			b.Parent = parent
		end
		last = pin
	end
end

local function anchor(name: string, at: Vector3, parent: Instance): BasePart
	local part = Instance.new("Part")
	part.Name, part.Anchored, part.Transparency, part.Size = name, true, 1, Vector3.one
	part.CanCollide, part.CanTouch, part.CanQuery, part.CastShadow = false, false, false, false
	part.Position, part.Parent = at, parent
	return part
end

local old = scenery:FindFirstChild("IslandWater")
if old then
	old:Destroy()
end
local all = Instance.new("Model")
all.Name, all.ModelStreamingMode = "IslandWater", Enum.ModelStreamingMode.Persistent

local real = {}
for _, entry in (game.ReplicatedStorage :: any).PondData:GetChildren() do
	table.insert(real, entry)
end
local beams = 0
for i, pool in scenery.Pools:GetChildren() do
	local foam, centre = pool.Foam, pool.Ripples.Position
	local toLip = (foam.Position - centre) * FLAT
	local side = (foam.CFrame.RightVector * FLAT).Unit
	local out = side:Cross(Vector3.yAxis).Unit
	if out:Dot(toLip) < 0 then
		out, side = -out, -side
	end
	local wide = foam.Size.X
	local fall, near = nil, math.huge
	for _, item in scenery.Waterfalls:GetChildren() do
		local d = ((item.Position - foam.Position) * FLAT).Magnitude
		if d < near then
			fall, near = item, d
		end
	end
	local pond = nil
	for _, entry in real do
		if ((entry:GetAttribute("Centre") - centre) * FLAT).Magnitude < 8 then
			pond = entry
		end
	end
	-- the ponds with solid water have a curtain of it past the lip; the arc starts in front of that
	local lip = foam.Position
		+ out * (if pond and not pond:GetAttribute("Open") then near + foam.Size.X * 0.05 else 0.4)
		+ Vector3.yAxis * 0.25
	local drop = math.clamp(wide * 3, 50, 210)
	local run = math.clamp(wide * 0.16, 4, 10)
	local seconds = math.sqrt(2 * drop / PULL)
	local count = math.round(seconds / BEAT)
	local beat = seconds / count
	local level = math.min(LEVEL, math.ceil(toLip.Magnitude / (run * beat)))

	local knots: { Knot }, body: { number }, streak: { number }, second: { number } = {}, {}, {}, {}
	for n = level, 1, -1 do
		table.insert(knots, { at = lip - out * (run * beat * n), go = out * run })
		local share = 1 - n / level
		table.insert(body, 1)
		table.insert(streak, 1 - share * 0.6)
		table.insert(second, 1)
	end
	for n = 0, count do
		local t = n * beat
		table.insert(knots, {
			at = lip + out * (run * t) - Vector3.yAxis * (PULL * t * t / 2),
			go = out * run - Vector3.yAxis * (PULL * t),
		})
		local down = n / count
		local fade = math.clamp((down - 0.55) / 0.45, 0, 1) -- into the mist
		table.insert(body, math.max(if n == 0 then 0.5 else 0.12, fade))
		table.insert(streak, math.max(if n == 0 then 0.3 else 0.05, fade))
		table.insert(second, math.max(if n == 0 then 0.7 else 0.35, fade))
	end

	local hold = anchor("Fall" .. i, lip, all)
	ribbon(
		hold,
		side,
		0,
		knots,
		beat,
		{ tex = "", width = wide, speed = 0, color = SHEET, glow = 0, lift = 0, front = -0.5 },
		body
	)
	local strips = math.ceil(wide / STRIP)
	for n = 1, strips do
		local shift = (n - (strips + 1) / 2) * wide / strips
		local pace = 1 + ((n * 7) % 3 - 1) * 0.08 -- so neighbours do not beat together
		ribbon(hold, side, shift, knots, beat, {
			tex = TEX_FLOW,
			width = wide / strips,
			speed = pace,
			color = WHITE,
			glow = 0.2,
			lift = 0.12,
			front = 0,
		}, streak)
		ribbon(hold, side, shift, knots, beat, {
			tex = TEX_FLOW,
			width = wide / strips * 0.92,
			speed = 0.8 * pace,
			color = PALE,
			glow = 0.15,
			lift = 0.5,
			front = 0.4,
		}, second)
	end

	-- the current over the pool, from the far bank to the lip
	local reach = toLip.Magnitude
	local surface = Vector3.new(centre.X, centre.Y + 0.2, centre.Z)
	local top: { Knot } = {}
	for n = -2, 2 do
		table.insert(top, { at = surface + out * (reach * 0.42 * n), go = out * (reach * 0.42) })
	end
	ribbon(hold, side, 0, top, 1, {
		tex = TEX_FLOW,
		width = wide * 0.95,
		speed = math.clamp(run / (reach * 0.42), 0.15, 0.6),
		color = PALE,
		glow = 0.1,
		lift = 0.05,
		front = if pond then 0.1 else 1.4, -- over the pool's own painted strips
	}, if pond then { 1, 0.86, 0.8, 0.68, 0.5 } else { 0.9, 0.7, 0.62, 0.5, 0.35 })
	if not pond then
		-- these pools are painted, with ground right under them: a darker middle gives them depth
		ribbon(hold, side, 0, top, 1, {
			tex = "",
			width = wide * 0.8,
			speed = 0,
			color = DEEP,
			glow = 0,
			lift = 0.02,
			front = 1,
		}, { 1, 0.6, 0.45, 0.6, 1 })
	end

	if ringsFrom and wide >= 12 then
		local rings = ringsFrom:Clone()
		rings.Name, rings.Size = "Rings" .. i, Vector3.new(reach * 1.4, 0.1, reach * 1.4)
		rings.CFrame = CFrame.new(surface)
		rings.Parent = all
	end
	local mist = mistFrom:Clone()
	mist.Name, mist.Size = "Mist" .. i, Vector3.new(wide * 0.8, 2, 6)
	mist.CFrame = CFrame.fromMatrix(
		lip + out * (run * seconds * 0.9) - Vector3.yAxis * drop * 0.85,
		side,
		Vector3.yAxis
	)
	for _, puff in mist:GetDescendants() do
		if puff:IsA("ParticleEmitter") then
			local size = math.clamp(wide * 0.6, 5, 34)
			puff.Size = NumberSequence.new(size * 0.6, size * 1.3)
			puff.LightEmission, puff.LightInfluence = 0, 1
			puff.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(0.25, if wide < 12 then 0.88 else 0.72),
				NumberSequenceKeypoint.new(1, 1),
			})
			puff.Rate = math.clamp(wide / 8, 1.5, 8)
		end
	end
	mist.Parent = all
	if fall then
		local spray = fall:FindFirstChild("Spray")
		if spray then
			spray.Enabled = false
			spray:SetAttribute("HiddenByWater", true)
		end
	end
	if i % 6 == 0 then
		task.wait()
	end
end
all.Parent = scenery
for _, item in all:GetDescendants() do
	if item:IsA("Beam") then
		beams += 1
	end
end
return `{beams} beams on {#scenery.Pools:GetChildren()} pools`
