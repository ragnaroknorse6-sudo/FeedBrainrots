--!strict
-- Plays a creature effect: a template of parts, particles and beams, and a
-- timeline of what they do (made by assets/creatures/pacing/game_fx.py).
--
--   local playing = FxPlayer.play(effect, { origin = cf, scale = 2, hitIn = 0.8 })
--   FxPlayer.stop(playing)
--
-- Time before the blow is squeezed or stretched to `hitIn`, so it lands when the
-- server says; after it the effect runs at its own pace. One loop drives every
-- effect: it keeps each moving part's place relative to the origin, so an effect
-- can also follow a creature. Sizes and fades are ordinary tweens.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)

local FX = Config.CreatureFx
local BOUNCE = FX.Bounce
local UP = Vector3.yAxis

type Event = { any } -- { time, kind, part path, ... }
export type Timeline = {
	seconds: number,
	hit: number,
	reach: number,
	stand: number,
	leap: boolean,
	made: number,
	events: { Event },
}
export type Options = {
	origin: CFrame, -- the caster's ground point, facing the foe
	scale: number,
	stretch: number?, -- extra studs between caster and target
	hitIn: number?, -- seconds from the start to the blow
	delay: number?, -- seconds before it starts
	caster: Instance?, -- stops with it, unless the blow has landed
	follow: (() -> CFrame?)?, -- a new origin each frame; nil ends the effect
	loop: boolean?,
}
type Mover = {
	kind: "move" | "path",
	from: number, -- effect time, real seconds
	seconds: number,
	style: Enum.EasingStyle,
	direction: Enum.EasingDirection,
	-- move
	start: CFrame,
	goal: CFrame,
	-- path
	points: { Vector3 },
	lengths: { number },
	lag: number,
	roll: number,
	rollSpeed: number,
	before: CFrame,
	after: CFrame,
}
type Spin = { axis: string, from: number, seconds: number, rate: number }
type Toss = { velocity: Vector3, spin: Vector3, lie: number?, from: CFrame, to: CFrame }
type Moving = { base: CFrame, mover: Mover?, spins: { Spin }, toss: Toss? }
export type Playing = {
	model: Model,
	timeline: Timeline,
	options: Options,
	rate: number, -- effect seconds per real second, up to the blow
	hitAt: number, -- real seconds
	age: number,
	next: number,
	byPath: { [string]: Instance },
	parts: { [BasePart]: CFrame }, -- where each part is, from the origin
	moving: { [BasePart]: Moving },
	origin: CFrame,
	stopped: boolean,
}

local FxPlayer = {}

local playing: { Playing } = {}
local connection: RBXScriptConnection? = nil
local folder: Folder? = nil
local scaled: { [Instance]: { scale: number, model: Model } } = {}
local timelines: { [Instance]: Timeline } = {}
-- Reused every frame.
local movedParts: { BasePart } = {}
local movedPlaces: { CFrame } = {}

-- Template -------------------------------------------------------------------------

function FxPlayer.timeline(effect: Instance): Timeline?
	local known = timelines[effect]
	if known then
		return known
	end
	local module = effect:FindFirstChild(FX.Timeline)
	if module == nil or not module:IsA("ModuleScript") then
		return nil
	end
	local timeline = (require :: any)(module) :: Timeline
	timelines[effect] = timeline
	effect.Destroying:Once(function()
		timelines[effect] = nil
		local kept = scaled[effect]
		if kept then
			kept.model:Destroy()
			scaled[effect] = nil
		end
	end)
	return timeline
end

-- The template at a size. The last size is kept, since a creature keeps its own.
local function templateAt(effect: Instance, scale: number): Model
	local kept = scaled[effect]
	if kept and math.abs(kept.scale - scale) < 0.01 then
		return kept.model
	elseif kept then
		kept.model:Destroy()
	end
	local model = Instance.new("Model")
	model.Name = effect.Name
	for _, child in effect:GetChildren() do
		if not child:IsA("ModuleScript") then
			child:Clone().Parent = model
		end
	end
	model.WorldPivot = CFrame.identity
	model:ScaleTo(scale)
	for _, item in model:GetDescendants() do
		if item:IsA("PointLight") then -- ScaleTo leaves these alone
			item.Range *= scale
		end
	end
	scaled[effect] = { scale = scale, model = model }
	return model
end

-- Time and space ---------------------------------------------------------------------

-- Timeline time to real seconds since the start.
local function realTime(self: Playing, at: number): number
	local hit = self.timeline.hit
	return if at < hit then at / self.rate else self.hitAt + at - hit
end

local function span(self: Playing, at: number, seconds: number): number
	return math.max(realTime(self, at + seconds) - realTime(self, at), 0)
end

-- A point of the timeline, sized and moved out towards the foe.
local function place(self: Playing, x: number, y: number, z: number): Vector3
	local scale, stretch = self.options.scale, self.options.stretch or 0
	local out = z * scale
	if stretch ~= 0 then
		local timeline = self.timeline
		local along = (timeline.stand - z) / timeline.reach
		out -= stretch * math.clamp((along - FX.Near) / (FX.Far - FX.Near), 0, 1)
	end
	return Vector3.new(x * scale, y * scale, out)
end

local function placeFrame(self: Playing, c: { number }): CFrame
	local at = place(self, c[1], c[2], c[3])
	return CFrame.new(at.X, at.Y, at.Z, c[4], c[5], c[6], c[7], c[8], c[9], c[10], c[11], c[12])
end

local function sizedFrame(c: { number }?, scale: number): CFrame
	if c == nil then
		return CFrame.identity
	end
	return CFrame.new(
		c[1] * scale,
		c[2] * scale,
		c[3] * scale,
		c[4],
		c[5],
		c[6],
		c[7],
		c[8],
		c[9],
		c[10],
		c[11],
		c[12]
	)
end

local function easing(style: string, direction: string): (Enum.EasingStyle, Enum.EasingDirection)
	return (Enum.EasingStyle :: any)[style], (Enum.EasingDirection :: any)[direction]
end

-- Smooth curve through a path's points, with the length up to each step.
local function curve(self: Playing, flat: { number }): ({ Vector3 }, { number })
	local count = #flat // 3
	local knots = table.create(count)
	for i = 1, count do
		knots[i] = place(self, flat[i * 3 - 2], flat[i * 3 - 1], flat[i * 3])
	end
	local steps = if count > 12 then 4 else 16
	local points, lengths = table.create((count - 1) * steps + 1), { 0 }
	for i = 1, count - 1 do
		local a, b = knots[math.max(i - 1, 1)], knots[i]
		local c, d = knots[i + 1], knots[math.min(i + 2, count)]
		for s = 0, steps - 1 do
			local u = s / steps
			table.insert(
				points,
				0.5
					* (
						2 * b
						+ (c - a) * u
						+ (2 * a - 5 * b + 4 * c - d) * u * u
						+ (3 * b - a - 3 * c + d) * u * u * u
					)
			)
		end
	end
	table.insert(points, knots[count])
	for i = 2, #points do
		lengths[i] = lengths[i - 1] + (points[i] - points[i - 1]).Magnitude
	end
	return points, lengths
end

local function along(mover: Mover, distance: number): Vector3
	local points, lengths = mover.points, mover.lengths
	distance = math.clamp(distance, 0, lengths[#lengths])
	local low, high = 1, #lengths
	while high - low > 1 do
		local middle = (low + high) // 2
		if lengths[middle] <= distance then
			low = middle
		else
			high = middle
		end
	end
	if high == low then
		return points[low]
	end
	local share = (distance - lengths[low]) / math.max(lengths[high] - lengths[low], 1e-6)
	return points[low]:Lerp(points[high], share)
end

-- Events ---------------------------------------------------------------------------

local function movingOf(self: Playing, part: BasePart): Moving
	local moving = self.moving[part]
	if moving == nil then
		moving = { base = self.parts[part], mover = nil, spins = {}, toss = nil }
		self.moving[part] = moving
	end
	return moving
end

local function tween(item: Instance, property: string, seconds: number, event: Event, goal: any)
	local style, direction = easing(event[6], event[7])
	TweenService:Create(item, TweenInfo.new(seconds, style, direction), { [property] = goal })
		:Play()
end

local KINDS: { [string]: (Playing, Instance, Event) -> () } = {}

KINDS["="] = function(self, item, event)
	local value = event[5]
	if event[4] == "Rate" and event[1] < self.timeline.hit then
		value *= self.rate -- as many particles in the shorter time
	end
	(item :: any)[event[4]] = value
end

KINDS["on"] = function(self, item, event)
	local emitter = item :: any
	emitter.Enabled = true
	task.delay(span(self, event[1], event[4]), function()
		emitter.Enabled = false
	end)
end

KINDS["emit"] = function(_self, item, event)
	if item:IsA("ParticleEmitter") then
		item:Emit(event[4])
		return
	end
	for _, inner in item:GetDescendants() do
		if inner:IsA("ParticleEmitter") then
			local count = inner:GetAttribute("EmitCount")
			inner:Emit(if typeof(count) == "number" then count else 1)
		end
	end
end

KINDS["tw"] = function(self, item, event)
	local property, to, from = event[4], event[8], event[9]
	local scale = self.options.scale
	local target = item :: any
	if property == "Size" then
		to = Vector3.new(to[1], to[2], to[3]) * scale
		if from then
			target.Size = Vector3.new(from[1], from[2], from[3]) * scale
		end
	else
		local size = if property == "Width0" or property == "Width1" then scale else 1
		to *= size
		if from then
			target[property] = from * size
		end
	end
	tween(item, property, span(self, event[1], event[5]), event, to)
end

KINDS["at"] = function(self, item, event)
	local moving = movingOf(self, item :: BasePart)
	moving.mover = nil
	moving.base = placeFrame(self, event[4])
end

KINDS["move"] = function(self, item, event)
	local moving = movingOf(self, item :: BasePart)
	local style, direction = easing(event[5], event[6])
	moving.mover = {
		kind = "move",
		from = self.age,
		seconds = span(self, event[1], event[4]),
		style = style,
		direction = direction,
		start = moving.base,
		goal = placeFrame(self, event[7]),
	} :: any
end

KINDS["path"] = function(self, item, event)
	local moving = movingOf(self, item :: BasePart)
	local style, direction = easing(event[5], event[6])
	local points, lengths = curve(self, event[10])
	local scale = self.options.scale
	moving.mover = {
		kind = "path",
		from = self.age,
		seconds = span(self, event[1], event[4]),
		style = style,
		direction = direction,
		points = points,
		lengths = lengths,
		lag = event[7] * scale,
		roll = event[8],
		rollSpeed = event[9],
		before = sizedFrame(event[11], scale),
		after = sizedFrame(event[12], scale),
	} :: any
end

KINDS["spin"] = function(self, item, event)
	table.insert(movingOf(self, item :: BasePart).spins, {
		axis = event[4],
		from = self.age,
		seconds = span(self, event[1], event[5]),
		rate = math.rad(event[6]) * event[5],
	})
end

KINDS["toss"] = function(self, item, event)
	local moving = movingOf(self, item :: BasePart)
	local speed, spin = event[4], event[5]
	moving.mover = nil
	moving.toss = {
		velocity = Vector3.new(speed[1], speed[2], speed[3]) * self.options.scale,
		spin = Vector3.new(spin[1], spin[2], spin[3]),
		lie = nil,
		from = CFrame.identity,
		to = CFrame.identity,
	}
end

-- Moving parts ---------------------------------------------------------------------

local function moverAt(self: Playing, mover: Mover): (CFrame, boolean)
	local age = self.age - mover.from
	local share = if mover.seconds > 0 then math.clamp(age / mover.seconds, 0, 1) else 1
	local eased = TweenService:GetValue(share, mover.style, mover.direction)
	if mover.kind == "move" then
		return mover.start:Lerp(mover.goal, eased), share >= 1
	end
	local half = 0.5 * self.options.scale
	local distance = eased * mover.lengths[#mover.lengths] - mover.lag
	local at = along(mover, distance)
	local ahead = along(mover, distance + half) - along(mover, distance - half)
	local look = if ahead.Magnitude > 1e-3 then CFrame.lookAt(at, at + ahead) else CFrame.new(at)
	local roll = math.rad(mover.roll + mover.rollSpeed * age)
	return look * CFrame.Angles(0, 0, roll) * mover.before * mover.after, share >= 1
end

-- Thrown debris: falls, bounces, then lies down on its flattest side.
local function tossed(self: Playing, part: BasePart, moving: Moving, toss: Toss, dt: number)
	local position, turn = moving.base.Position, moving.base.Rotation
	local lie = toss.lie
	if lie then
		lie = math.min(lie + dt / BOUNCE.LieSeconds, 1)
		toss.lie = lie
		turn = toss.from:Lerp(toss.to, 1 - (1 - lie) ^ 2)
	else
		toss.velocity -= UP * FX.Gravity * self.options.scale * dt
		position += toss.velocity * dt
		local speed = toss.spin.Magnitude
		if speed > 1e-3 then
			turn = CFrame.fromAxisAngle(toss.spin / speed, speed * dt) * turn
		end
	end
	local right, up, back = turn.RightVector, turn.UpVector, turn.LookVector
	local size = part.Size
	local floor = (math.abs(right.Y) * size.X + math.abs(up.Y) * size.Y + math.abs(back.Y) * size.Z)
		/ 2
	if lie then
		position = Vector3.new(position.X, floor, position.Z)
	elseif position.Y < floor and toss.velocity.Y < 0 then
		position = Vector3.new(position.X, floor, position.Z)
		local velocity = toss.velocity
		toss.velocity = Vector3.new(
			velocity.X * BOUNCE.Slide,
			-velocity.Y * BOUNCE.Up,
			velocity.Z * BOUNCE.Slide
		)
		toss.spin *= BOUNCE.Spin
		if toss.velocity.Y < BOUNCE.LieBelow * self.options.scale then
			local flat = if size.Y <= size.X and size.Y <= size.Z
				then up
				elseif size.X <= size.Z then right
				else back
			local goal = if flat.Y >= 0 then UP else -UP
			local axis = flat:Cross(goal)
			toss.from = turn
			toss.to = if axis.Magnitude > 1e-3
				then CFrame.fromAxisAngle(axis.Unit, math.acos(math.clamp(flat:Dot(goal), -1, 1))) * turn
				else turn
			toss.lie = 0
		end
	end
	moving.base = CFrame.new(position) * turn
	if lie == 1 then
		moving.toss = nil
	end
end

local function turned(spin: Spin, age: number): CFrame
	local share = if spin.seconds > 0 then math.min((age - spin.from) / spin.seconds, 1) else 1
	local angle = spin.rate * share
	return if spin.axis == "z" then CFrame.Angles(0, 0, angle) else CFrame.Angles(0, angle, 0)
end

local function movePart(self: Playing, part: BasePart, moving: Moving, dt: number)
	local mover = moving.mover
	if mover then
		local at, done = moverAt(self, mover)
		moving.base = at
		if done then
			moving.mover = nil
		end
	end
	if moving.toss then
		tossed(self, part, moving, moving.toss, dt)
	end
	local at = moving.base
	for i = #moving.spins, 1, -1 do
		local spin = moving.spins[i]
		local turn = turned(spin, self.age)
		at *= turn
		if self.age - spin.from >= spin.seconds then
			moving.base *= turn
			table.remove(moving.spins, i)
		end
	end
	self.parts[part] = at
	if moving.mover == nil and moving.toss == nil and #moving.spins == 0 then
		self.moving[part] = nil
	end
	table.insert(movedParts, part)
	table.insert(movedPlaces, self.origin * at)
end

-- The loop -------------------------------------------------------------------------

local function begin(self: Playing)
	self.age = 0
	self.next = 1
end

local function advance(self: Playing, dt: number): boolean
	local options = self.options
	self.age += dt
	if self.age < 0 then
		return true
	end
	local caster = options.caster
	if caster and caster.Parent == nil and (options.loop or self.age < self.hitAt) then
		return false
	end
	local follow = options.follow
	if follow then
		local origin = follow()
		if origin == nil then
			return false
		end
		self.origin = origin
	end

	local events, now = self.timeline.events, self.age
	while self.next <= #events and realTime(self, events[self.next][1]) <= now do
		local event = events[self.next]
		self.next += 1
		local item = self.byPath[event[3]]
		if item then
			KINDS[event[2]](self, item, event)
		end
	end
	for part, moving in self.moving do
		movePart(self, part, moving, math.min(dt, FX.MaxStep))
	end
	if follow then
		for part, at in self.parts do
			if self.moving[part] == nil then
				table.insert(movedParts, part)
				table.insert(movedPlaces, self.origin * at)
			end
		end
	end

	local finish = realTime(self, self.timeline.seconds)
	if options.loop then
		if now >= finish then
			begin(self)
		end
		return true
	end
	return now < finish + FX.ClearSeconds
end

local function step(dt: number)
	for i = #playing, 1, -1 do
		local one = playing[i]
		if one.stopped or not advance(one, dt) then
			table.remove(playing, i)
			one.stopped = true
			one.model:Destroy()
		end
	end
	if #movedParts > 0 then
		Workspace:BulkMoveTo(movedParts, movedPlaces, Enum.BulkMoveMode.FireCFrameChanged)
		table.clear(movedParts)
		table.clear(movedPlaces)
	end
	if #playing == 0 and connection then
		connection:Disconnect()
		connection = nil
	end
end

function FxPlayer.play(effect: Instance, options: Options): Playing?
	local timeline = FxPlayer.timeline(effect)
	if timeline == nil then
		return nil
	end
	local model = templateAt(effect, options.scale):Clone()
	local hitIn = options.hitIn
	local hitAt = if hitIn and timeline.hit > 0 then math.max(hitIn, 0.05) else timeline.hit
	local self: Playing = {
		model = model,
		timeline = timeline,
		options = options,
		rate = if hitAt > 0 then timeline.hit / hitAt else 1,
		hitAt = hitAt,
		age = -(options.delay or 0),
		next = 1,
		byPath = {},
		parts = {},
		moving = {},
		origin = options.origin,
		stopped = false,
	}
	for _, item in model:GetDescendants() do
		local path = item:GetAttribute("SimPath")
		if typeof(path) == "string" then
			self.byPath[path] = item
		end
		if item:IsA("BasePart") then
			local at = item.CFrame
			if options.stretch then
				local z = at.Z / options.scale
				local moved = place(self, 0, 0, z)
				at += Vector3.new(0, 0, moved.Z - at.Z)
			end
			self.parts[item] = at
			item.CFrame = self.origin * at
		end
	end
	local home = folder
	if home == nil then
		home = Instance.new("Folder");
		(home :: Folder).Name = "CreatureEffects"
		(home :: Folder).Parent = Workspace
		folder = home
	end
	model.Parent = home
	table.insert(playing, self)
	if connection == nil then
		connection = RunService.PreRender:Connect(step)
	end
	return self
end

function FxPlayer.stop(one: Playing)
	one.stopped = true
end

return FxPlayer
