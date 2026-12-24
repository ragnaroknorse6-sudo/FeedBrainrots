--!strict
-- Main fall and slides: water that speeds up as it drops. Run in Studio after BuildWaterEffects; safe to run again.
-- Every beam covers the same time, not the same length, and carries one picture. So the streaks stretch
-- as the water gains speed and run on from beam to beam without a jump.
local ORIGIN = Vector3.new(0, 40, 1900) -- zero in the test place
local TEX_FLOW, TEX_FOAM = "rbxassetid://138598687635285", "rbxassetid://128989576739110"
local WHITE, PALE = Color3.new(1, 1, 1), Color3.fromRGB(205, 245, 255)
local SHEET = Color3.fromRGB(40, 158, 196)
local BEAT = 0.5 -- seconds of travel in one beam
local PULL = 35 -- studs per second each second; full gravity looks frantic at this size
local Config = require(game.ReplicatedStorage.Shared.Config).Waterpark -- the measured middle of each chute, and the water's speed

local island = workspace:FindFirstChild("Waterpark") or workspace
local effects = island:FindFirstChild("WATERPARK_EFFECTS", true) :: Instance
type Knot = { at: Vector3, go: Vector3, side: Vector3 }

local function pin(parent: Instance, knot: Knot, lift: number): Attachment
	local along = knot.go.Unit
	local up = knot.side:Cross(along).Unit
	if up.Y < 0 then
		up = -up
	end
	local a = Instance.new("Attachment")
	a.Parent = parent
	a.WorldCFrame = CFrame.fromMatrix(ORIGIN + knot.at + up * lift, along, up)
		* CFrame.Angles(math.pi / 2, 0, 0)
	return a
end
type Look = {
	tex: string,
	width: number,
	speed: number,
	color: Color3,
	glow: number,
	lift: number,
	front: number,
	clear: { number },
}
local function ribbon(parent: Instance, knots: { Knot }, look: Look)
	local pins = {}
	for i, knot in knots do
		pins[i] = pin(parent, knot, look.lift)
	end
	for i = 1, #knots - 1 do
		local b = Instance.new("Beam")
		b.Attachment0, b.Attachment1 = pins[i], pins[i + 1]
		b.CurveSize0, b.CurveSize1 =
			knots[i].go.Magnitude * BEAT / 3, knots[i + 1].go.Magnitude * BEAT / 3
		b.Width0, b.Width1, b.FaceCamera, b.Segments = look.width, look.width, false, 16
		b.Texture, b.TextureMode, b.TextureLength = look.tex, Enum.TextureMode.Stretch, 1
		b.TextureSpeed, b.Color = look.speed / BEAT, ColorSequence.new(look.color)
		b.LightInfluence, b.LightEmission, b.ZOffset = 1, look.glow, look.front
		b.Transparency = NumberSequence.new(
			look.clear[math.min(i, #look.clear)],
			look.clear[math.min(i + 1, #look.clear)]
		)
		b.Parent = parent
	end
end
local function clear(name: string): Instance
	local anchor = effects:FindFirstChild(name, true) :: Instance
	for _, child in anchor:GetChildren() do
		if child:IsA("Beam") or child:IsA("Attachment") then
			child:Destroy()
		end
	end
	return anchor
end

-- 1. The main fall: level in the outlet, then a free arc into the lake
local LIP, LEVEL, RUN = 104, 39.6, 6.5
local fall: { Knot } = {}
for i = 5, 1, -1 do
	table.insert(fall, {
		at = Vector3.new(60, LEVEL, LIP + i * BEAT * RUN),
		go = Vector3.new(0, 0, -RUN),
		side = Vector3.xAxis,
	})
end
local seconds = math.sqrt(2 * LEVEL / PULL)
for i = 0, 3 do
	local t = seconds * i / 3
	table.insert(fall, {
		at = Vector3.new(60, LEVEL - PULL * t * t / 2, LIP - RUN * t),
		go = Vector3.new(0, -PULL * t, -RUN),
		side = Vector3.xAxis,
	})
end
local anchor = clear("MAIN_FALL")
ribbon(anchor, fall, {
	tex = "",
	width = 18.4,
	speed = 0,
	color = SHEET,
	glow = 0,
	lift = 0,
	front = -0.5,
	clear = { 1, 1, 1, 0.9, 0.5, 0.12, 0.05, 0.12 },
})
ribbon(anchor, fall, {
	tex = TEX_FLOW,
	width = 18,
	speed = 1,
	color = WHITE,
	glow = 0.2,
	lift = 0.12,
	front = 0,
	clear = { 1, 0.85, 0.7, 0.5, 0.3, 0.1, 0, 0 },
})
ribbon(anchor, fall, {
	tex = TEX_FLOW,
	width = 16.6,
	speed = 0.8,
	color = PALE,
	glow = 0.15,
	lift = 0.5,
	front = 0.4,
	clear = { 1, 1, 0.9, 0.8, 0.65, 0.5, 0.35, 0.3 },
})
for _, part in island:GetDescendants() do
	if part:IsA("MeshPart") and part.Name == "WATERPARK_ENV_WATERFALL_MODULE_V01_WATER__Fall" then
		part.Transparency = 1 -- the old still sheet
	end
end

-- 2. The slides. A whole number of beats fits each one, so the water reaches the end of the chute.
for index, name in { "SLIDE_STRAIGHT", "SLIDE_SPIRAL" } do
	local line = Config.Slides[index]
	local when = { 0 } -- seconds to reach each point
	local pace = {}
	for i = 1, #line do
		pace[i] = math.min(
			math.sqrt(
				Config.SlideStart ^ 2 + 2 * Config.SlidePull * math.max(line[1].Y - line[i].Y, 0)
			),
			Config.SlideTop
		)
		if i > 1 then
			when[i] = when[i - 1] + (line[i] - line[i - 1]).Magnitude * 2 / (pace[i] + pace[i - 1])
		end
	end
	local beats = math.round(when[#line] / BEAT)
	local beat = when[#line] / beats
	local knots: { Knot } = {}
	local i = 1
	for n = 0, beats do
		while i < #line - 1 and when[i + 1] < n * beat do
			i += 1
		end
		local t = math.clamp((n * beat - when[i]) / (when[i + 1] - when[i]), 0, 1)
		local go = (line[math.min(i + 2, #line)] - line[math.max(i - 1, 1)]).Unit
		table.insert(knots, {
			at = line[i]:Lerp(line[i + 1], t),
			go = go * (pace[i] + (pace[i + 1] - pace[i]) * t),
			side = Vector3.new(-go.Z, 0, go.X).Unit,
		})
	end
	local extra = if index == 2 then 0.4 else 0 -- the spiral's water is hollow in the bends
	local slide = clear(name)
	ribbon(slide, knots, {
		tex = TEX_FLOW,
		width = 3.2,
		speed = 1,
		color = WHITE,
		glow = 0.2,
		lift = 0.6 + extra,
		front = 0.1,
		clear = { 0.45, 0.2, 0.1 },
	})
	ribbon(slide, knots, {
		tex = TEX_FOAM,
		width = 2.8,
		speed = 0.75,
		color = PALE,
		glow = 0.1,
		lift = 0.7 + extra,
		front = 0.2,
		clear = { 0.75, 0.7 },
	})
end

-- 3. The edge falls keep gaining speed below the rim
for _, part in effects:GetDescendants() do
	if string.find(part.Name, "^EDGE_FALL_%d+_%d+$") then
		for _, b in part:GetChildren() do
			if b:IsA("Beam") and b.TextureLength > 1.5 then
				b.TextureLength = 1
			end
		end
	end
end
return "flow built"
