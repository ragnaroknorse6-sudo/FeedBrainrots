--!strict
-- Moves the waterpark on each player's own screen: wind, floating things, the wheel, water layers, splashes and sound.
-- It also lets the currents and waves carry this player's own body. It sends nothing to the server and changes no scores or rules.
-- Everything sleeps while the camera is far from the island.
-- SoundService.DefaultListenerLocation must be Camera: BuildWaterEffects sets it, because a running script cannot.
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config).Waterpark
local Flow = require(ReplicatedStorage.Shared.Util.WaterparkFlow)

local WaterparkController = {}

local ORIGIN = Config.Origin
local MUTED = "SettingsVolume" -- on an AudioPlayer the sound setting has silenced (SettingsEffects)

local TAU = 2 * math.pi
local player = Players.LocalPlayer

-- one floating object: its spring, and who stands on it
type Float = {
	place: Vector3,
	rise: number,
	tip: number,
	sink: number,
	lean: number,
	load: number,
	sideX: number,
	sideZ: number,
	y: number,
	vy: number,
	rx: number,
	vx: number,
	rz: number,
	vz: number,
	frame: number,
	pose: CFrame,
}
type Mover = {
	part: BasePart,
	pivot: CFrame,
	offset: CFrame,
	kind: "sway" | "hang" | "cloud" | "float",
	amount: number,
	tilt: number,
	speed: number,
	phase: number,
	gust: number,
	mat: boolean,
	float: Float?,
}
local movers: { Mover } = {}
local floats: { [string]: Float } = {}
local decks: { [Instance]: Float } = {} -- collision shape -> the float it belongs to
local deckList: { Instance } = {}
local wheel: { { part: BasePart, offset: CFrame } } = {}
local layers: { { texture: Texture, speed: Vector2 } } = {}
local slides: { Instance } = {}
local mats: { BasePart } = {}
local known: { [Instance]: boolean } = {}
local wind = Config.WindDirection.Unit
local wheelCentre = CFrame.new(ORIGIN + Config.WheelCentre)

local function add(
	part: BasePart,
	kind: "sway" | "hang" | "cloud" | "float",
	amount: number,
	tilt: number,
	seconds: number,
	float: Float?
)
	local pivot = CFrame.new(part:GetPivot().Position)
	local place = pivot.Position
	table.insert(movers, {
		part = part,
		pivot = pivot,
		offset = pivot:ToObjectSpace(part.CFrame),
		kind = kind,
		amount = amount,
		tilt = math.rad(tilt),
		speed = TAU / seconds,
		-- pieces of one object share a pivot, so they share a phase and stay together
		phase = math.floor(place.X) * 0.37 + math.floor(place.Z) * 0.61,
		gust = place:Dot(wind) / Config.GustLength * TAU,
		mat = string.find(part.Name, "JUMP_MAT", 1, true) ~= nil,
		float = float,
	})
end

local function learn(item: Instance)
	if known[item] then
		return
	end
	if item:IsA("Texture") then
		local speed = (Config.Flow :: { [string]: Vector2 })[item.Name]
		if speed and item.Parent and string.find(item.Parent.Name, "^WATERPARK_") then
			known[item] = true
			table.insert(layers, { texture = item, speed = speed })
		end
		return
	end
	if not item:IsA("MeshPart") or not string.find(item.Name, "^WATERPARK_") then
		return
	end
	known[item] = true
	local name = item.Name
	local solid = string.find(name, "_COL", 1, true) ~= nil
	if
		string.find(name, "^WATERPARK_SLIDE_%u+[_%u]*_V01_COL$") and not string.find(name, "TOWER")
	then
		table.insert(slides, item)
	end
	if
		string.find(name, "WHEEL_AFRAME_V01_ROTOR__")
		or string.find(name, "WHEEL_AFRAME_V01_PADDLE")
		or string.find(name, "WHEEL_AFRAME_V01_AXLE")
	then
		table.insert(wheel, { part = item, offset = wheelCentre:ToObjectSpace(item.CFrame) })
		return
	end
	if string.find(name, "OBBY_JUMP_MAT", 1, true) then
		table.insert(mats, item)
	end
	if not solid then
		for _, rule in Config.Sway :: { { any } } do
			if string.find(name, rule[1]) then
				add(item, "sway", 0, rule[2], rule[3])
				return
			end
		end
		for _, rule in Config.Hang :: { { any } } do
			if string.find(name, rule[1], 1, true) then
				add(item, "hang", 0, rule[2], rule[3])
				return
			end
		end
	end
	if string.find(name, Config.CloudName, 1, true) then
		add(item, "cloud", Config.CloudRise, 0, Config.CloudSeconds)
		return
	end
	-- all pieces of one object, collision shape included, share one spring
	for _, rule in Config.Float do
		if string.find(name, rule.name, 1, true) then
			local place = item:GetPivot().Position
			local key = `{rule.name}{math.round(place.X)},{math.round(place.Z)}`
			local float = floats[key]
			if not float then
				float = {
					place = place,
					rise = rule.rise,
					tip = rule.tip,
					sink = rule.sink,
					lean = math.rad(rule.lean),
					load = 0,
					sideX = 0,
					sideZ = 0,
					y = 0,
					vy = 0,
					rx = 0,
					vx = 0,
					rz = 0,
					vz = 0,
					frame = 0,
					pose = CFrame.identity,
				}
				floats[key] = float
			end
			if solid then
				decks[item] = float
				table.insert(deckList, item)
			end
			add(item, "float", 0, 0, 1, float)
			return
		end
	end
end

local function forget(item: Instance)
	if not known[item] then
		return
	end
	known[item] = nil
	for _, list in { movers, wheel } :: { { any } } do
		for i = #list, 1, -1 do
			if list[i].part == item then
				table.remove(list, i)
			end
		end
	end
	for i = #layers, 1, -1 do
		if layers[i].texture == item then
			table.remove(layers, i)
		end
	end
	decks[item] = nil
	for _, list in { slides, mats, deckList } :: { { any } } do
		local at = table.find(list, item)
		if at then
			table.remove(list, at)
		end
	end
end

-- Splashes: a few reused spots in the water
local pool: { BasePart } = {}
local nextSpot = 0
local function burst(parent: Instance, name: string, texture: string, set: { [string]: any })
	local e = Instance.new("ParticleEmitter")
	e.Name, e.Texture, e.Enabled, e.LightInfluence, e.LightEmission = name, texture, false, 1, 0
	e.Color = ColorSequence.new(Color3.fromRGB(205, 232, 245))
	for key, value in set do
		(e :: any)[key] = value
	end
	e.Parent = parent
end
local ringLook = {
	Lifetime = NumberRange.new(0.9, 1.3),
	Speed = NumberRange.new(0.02),
	Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
	Size = NumberSequence.new(1.5, 8),
	Transparency = NumberSequence.new(0.25, 1),
}
local dropLook = {
	Lifetime = NumberRange.new(0.6, 1.3),
	Speed = NumberRange.new(12, 32),
	SpreadAngle = Vector2.new(34, 34),
	Acceleration = Vector3.new(0, -55, 0),
	Size = NumberSequence.new(0.34, 0.1),
	Transparency = NumberSequence.new(0.2, 0.8),
	Orientation = Enum.ParticleOrientation.VelocityParallel,
}
local jetLook = {
	Lifetime = NumberRange.new(0.7, 1.1),
	Speed = NumberRange.new(24, 40),
	SpreadAngle = Vector2.new(7, 7),
	Acceleration = Vector3.new(0, -70, 0),
	Size = NumberSequence.new(0.8, 0.25),
	Transparency = NumberSequence.new(0.35, 0.95),
	Orientation = Enum.ParticleOrientation.VelocityParallel,
}
local wakeLook = {
	Lifetime = NumberRange.new(0.8, 1.5),
	Speed = NumberRange.new(0.5, 1.6),
	SpreadAngle = Vector2.new(80, 80),
	Size = NumberSequence.new(0.8, 2.6),
	Transparency = NumberSequence.new(0.65, 1),
}
local dripLook = {
	Lifetime = NumberRange.new(0.4, 0.8),
	Speed = NumberRange.new(0.5, 2),
	SpreadAngle = Vector2.new(180, 180),
	Acceleration = Vector3.new(0, -40, 0),
	Size = NumberSequence.new(0.22, 0.08),
	Transparency = NumberSequence.new(0.1, 0.6),
	Rate = 40,
}
local breathLook = {
	Lifetime = NumberRange.new(0.8, 1.5),
	Speed = NumberRange.new(0.4, 1.4),
	SpreadAngle = Vector2.new(60, 60),
	Acceleration = Vector3.new(0, 5, 0),
	Size = NumberSequence.new(0.15, 0.4),
	Transparency = NumberSequence.new(0.2, 0.8),
	Rate = 14,
}
local sprayLook = {
	Lifetime = NumberRange.new(0.7, 1.2),
	Speed = NumberRange.new(3, 7),
	SpreadAngle = Vector2.new(50, 50),
	Size = NumberSequence.new(1.4, 4.5),
	Transparency = NumberSequence.new(0.8, 1),
}

local function wire(from: Instance, to: Instance)
	local w = Instance.new("Wire")
	w.SourceInstance, w.TargetInstance = from, to
	w.Parent = to
end
local function sound(
	id: string,
	volume: number,
	speed: number,
	looped: boolean,
	parent: Instance
): AudioPlayer
	local p = Instance.new("AudioPlayer")
	p.Asset, p.Volume, p.PlaybackSpeed, p.Looping = id, volume, speed, looped
	p.Parent = parent
	return p
end
local function speaker(parent: Instance, range: number): AudioEmitter
	local e = Instance.new("AudioEmitter")
	e:SetDistanceAttenuation({ [0] = 1, [range * 0.15] = 0.8, [range * 0.5] = 0.25, [range] = 0 })
	e.Parent = parent
	return e
end

local holder = Instance.new("Folder")
holder.Name = "WaterparkVfxLocal"
local function spot(name: string, position: Vector3): BasePart
	local p = Instance.new("Part")
	p.Name, p.Size, p.Position, p.Transparency = name, Vector3.new(1.5, 0.1, 1.5), position, 1
	p.Anchored, p.CanCollide, p.CanQuery, p.CanTouch, p.CastShadow =
		true, false, false, false, false
	p.Parent = holder
	return p
end
local shakeUntil, shakePower = 0, 0
local kicks: { { float: Float, at: number, power: number } } = {}
local function splash(position: Vector3, speed: number, foam: boolean?)
	nextSpot = nextSpot % #pool + 1
	local p = pool[nextSpot]
	p.Position = Vector3.new(position.X, Flow.level(position) + 0.15, position.Z)
	local power = math.clamp(
		(speed - Config.SplashSpeed) / (Config.BigSplashSpeed - Config.SplashSpeed),
		0,
		1
	)
	local ring = p:FindFirstChild("Ring") :: ParticleEmitter
	ring:Emit(1)
	if foam then
		(p:FindFirstChild("Wake") :: ParticleEmitter):Emit(4)
	end
	if speed < Config.SplashSpeed then
		return
	end
	local drops, spray =
		p:FindFirstChild("Drops") :: ParticleEmitter, p:FindFirstChild("Spray") :: ParticleEmitter
	drops:Emit(math.floor(24 + 76 * power))
	spray:Emit(math.floor(3 + 6 * power));
	(p:FindFirstChild("Wake") :: ParticleEmitter):Emit(math.floor(6 + 10 * power))
	if power > 0.3 then
		(p:FindFirstChild("Jet") :: ParticleEmitter):Emit(math.floor(14 * power))
	end
	ring:Emit(2)
	-- the ring travels out and rocks whatever floats nearby
	for _, float in floats do
		local gap = (float.place - p.Position).Magnitude
		if gap < Config.KickRadius then
			table.insert(kicks, {
				float = float,
				at = os.clock() + gap / Config.KickSpeed,
				power = Config.KickPower * (0.35 + 0.65 * power) * (1 - gap / Config.KickRadius),
			})
		end
	end
	local s = p:FindFirstChildOfClass("AudioPlayer")
	if s and s:GetAttribute(MUTED) == nil then
		s.Volume, s.PlaybackSpeed, s.TimePosition = 0.25 + 0.5 * power, 1.15 - 0.35 * power, 0
		s:Play()
	end
end

local birds: AudioPlayer

-- Players in the water, on the slides and on the trampolines
type Swimmer = {
	wet: boolean,
	fall: number,
	ripple: number,
	dry: number,
	spray: ParticleEmitter?,
	drip: ParticleEmitter?,
	breath: ParticleEmitter?,
}
local swimmers: { [Player]: Swimmer } = {}
local slideRay = RaycastParams.new()
slideRay.FilterType = Enum.RaycastFilterType.Include
local deckRay = RaycastParams.new()
deckRay.FilterType = Enum.RaycastFilterType.Include
local DOWN, DECK = Vector3.new(0, -5, 0), Vector3.new(0, -7, 0)
local matSpring: { [BasePart]: { y: number, v: number } } = {}
local sliding = false

local function checkPlayers(step: number)
	slideRay.FilterDescendantsInstances = slides
	deckRay.FilterDescendantsInstances = deckList
	for _, float in floats do
		float.load, float.sideX, float.sideZ = 0, 0, 0
	end
	for _, who in Players:GetPlayers() do
		local body = who.Character
		local rootPart = body and body:FindFirstChild("HumanoidRootPart")
		local human = body and body:FindFirstChildOfClass("Humanoid")
		if not body or not human or not rootPart or not rootPart:IsA("BasePart") then
			continue
		end
		local state = swimmers[who]
		if not state then
			state = { wet = false, fall = 0, ripple = 0, dry = 0 }
			swimmers[who] = state
		end
		local place, velocity = rootPart.Position, rootPart.AssemblyLinearVelocity
		local feet = place.Y - rootPart.Size.Y / 2 - human.HipHeight
		local level = Flow.level(place)
		local wet = Flow.over(place) and feet < level - 0.3 and place.Y > level - Config.Depth
		if wet and not state.wet then
			local speed = math.max(-velocity.Y, state.fall)
			splash(place, speed)
			if who == player and speed > Config.BigSplashSpeed * 0.7 then
				shakeUntil, shakePower =
					os.clock() + Config.ShakeSeconds,
					math.clamp(speed / Config.BigSplashSpeed, 0.4, 1)
			end
		elseif wet then
			state.ripple += step
			if state.ripple > Config.RippleSeconds and velocity.Magnitude > 3 then
				state.ripple = 0
				splash(place, 0, velocity.Magnitude > Config.WakeSpeed)
			end
		end
		state.wet = wet

		-- water runs off someone who climbs out; someone under water breathes bubbles
		local drip, breath = state.drip, state.breath
		if not drip or not drip:IsDescendantOf(body) then
			burst(rootPart, "WaterparkDrip", Config.Textures.drop, dripLook)
			drip = rootPart:FindFirstChild("WaterparkDrip") :: ParticleEmitter
			local head = body:FindFirstChild("Head") or rootPart
			burst(head, "WaterparkBreath", Config.Textures.bubble, breathLook)
			breath = head:FindFirstChild("WaterparkBreath") :: ParticleEmitter
			state.drip, state.breath = drip, breath
		end
		state.dry = if wet then Config.DripSeconds else math.max(state.dry - step, 0)
		if drip then
			drip.Enabled = not wet and state.dry > 0
		end
		if breath and breath.Parent and breath.Parent:IsA("BasePart") then
			breath.Enabled = wet and breath.Parent.Position.Y < level - 0.8
		end

		-- standing on something that floats pushes it down and tips it
		local ground = Workspace:Raycast(place, DECK, deckRay)
		local float = ground and decks[ground.Instance]
		if float and ground and feet - ground.Position.Y < 1 then
			local reach = ground.Instance.Size.Magnitude / 2
			float.load += 1
			float.sideX += math.clamp((place.X - float.place.X) / reach * 2, -1, 1)
			float.sideZ += math.clamp((place.Z - float.place.Z) / reach * 2, -1, 1)
			if state.fall > 8 and velocity.Y > -4 then
				float.vy -= math.min(state.fall * 0.12, 5)
			end
		end

		local onSlide = #slides > 0
			and velocity.Magnitude > Config.SlideSpeed
			and Workspace:Raycast(place, DOWN, slideRay) ~= nil
		local spray = state.spray
		if onSlide and (not spray or not spray:IsDescendantOf(body)) then
			burst(rootPart, "WaterparkSlideSpray", Config.Textures.drop, dropLook)
			spray = rootPart:FindFirstChild("WaterparkSlideSpray") :: ParticleEmitter
			spray.Rate = 45
			state.spray = spray
		end
		if spray then
			spray.Enabled = onSlide
		end
		if who == player then
			sliding = onSlide
		end

		-- a landing pushes the mat down
		for _, mat in mats do
			local gap = (place - mat.Position) * Vector3.new(1, 0, 1)
			if
				state.fall > 8
				and velocity.Y > -4
				and gap.Magnitude < mat.Size.X / 2
				and math.abs(feet - mat.Position.Y) < 2.5
			then
				matSpring[mat] =
					{ y = matSpring[mat] and matSpring[mat].y or 0, v = -Config.MatDip * 12 }
			end
		end
		state.fall = math.max(-velocity.Y, 0)
	end
end

-- This player's own body: the current carries it, the waves lift it, the waterfall pushes it down and away
local pull: VectorForce? = nil
local nextClimb = 0
local climbRay = RaycastParams.new()
climbRay.IgnoreWater, climbRay.RespectCanCollide = true, true
local function climb(body: Model, human: Humanoid, rootPart: BasePart)
	if
		os.clock() < nextClimb
		or rootPart.Position.Y < Flow.level(rootPart.Position) - Config.ClimbDepth
	then
		return
	end
	local ahead = human.MoveDirection * Vector3.new(1, 0, 1)
	if ahead.Magnitude < 0.1 then
		return
	end
	ahead = ahead.Unit
	climbRay.FilterDescendantsInstances = { body }
	if not Workspace:Spherecast(rootPart.Position, 0.8, ahead * Config.ClimbReach, climbRay) then
		return
	end
	nextClimb = os.clock() + Config.ClimbSeconds
	human:ChangeState(Enum.HumanoidStateType.Jumping)
	rootPart.AssemblyLinearVelocity = ahead * Config.ClimbForward
		+ Vector3.new(0, Config.ClimbUp, 0)
	splash(rootPart.Position, Config.SplashSpeed)
end
-- On a slide the player sits down and the water takes them. Jumping gets off.
local riding = false
local restUntil = 0
local function ride(human: Humanoid, on: boolean)
	if on and not riding and os.clock() > restUntil and not human.Sit then
		riding = true
		human.Sit = true
	elseif riding and not (on and human.Sit) then
		if on then
			restUntil = os.clock() + Config.SlideRest
		end
		riding = false
		if human.SeatPart == nil then
			human.Sit = false
		end
	end
end
local clock = 0
local function carryPlayer()
	local body = player.Character
	local human = body and body:FindFirstChildOfClass("Humanoid")
	local rootPart = human and human.RootPart
	if not human or not rootPart then
		return
	end
	local force = pull
	if not force or not force:IsDescendantOf(rootPart) then
		local hold = Instance.new("Attachment")
		hold.Name = "WaterparkPull"
		hold.Parent = rootPart
		force = Instance.new("VectorForce")
		force.Name, force.Attachment0, force.ApplyAtCenterOfMass = "WaterparkPull", hold, true
		force.RelativeTo, force.Force = Enum.ActuatorRelativeTo.World, Vector3.zero
		force.Parent = rootPart
		pull = force
	end
	local place, velocity = rootPart.Position, rootPart.AssemblyLinearVelocity
	local level = Flow.level(place)
	local go = Vector3.zero -- studs per second each second
	if
		human:GetState() == Enum.HumanoidStateType.Swimming
		and place.Y < level + 1
		and place.Y > level - Config.Depth
	then
		ride(human, false)
		if human.Jump then
			climb(body :: Model, human, rootPart)
		end
		local push = Flow.at(place)
		local gap = place - ORIGIN - Config.FallMiddle
		local half = Config.FallHalf
		if math.abs(gap.X) < half.X and math.abs(gap.Y) < half.Y and math.abs(gap.Z) < half.Z then
			push += Config.FallPush
		end
		local wave = Flow.wave(place.X, place.Z, clock)
		local near = math.clamp((place.Y - level + Config.SwimLiftDepth) / 2, 0, 1)
		go = push * Config.SwimPush
			+ Vector3.new(0, (Config.SwimLift + wave * Config.SwimBob) * near, 0)
	else
		local falling = Flow.fall(place)
		local along, pace, aim = Flow.slide(place)
		-- sitting, a body keeps its speed; standing, its own air control would stop it
		ride(human, along ~= nil or (falling ~= nil and velocity.Y < -Config.FallCarry))
		if falling then
			-- the water only ever pushes a body on; it never holds one up
			local out = Vector3.new(falling.X, 0, falling.Z).Unit
			local speed = if riding
				then Config.FallThrow
				else (falling * Vector3.new(1, 0, 1)).Magnitude
			go = (
				out * math.max(speed - velocity:Dot(out), 0)
				+ Vector3.new(0, math.min(falling.Y - velocity.Y, 0), 0)
			) * Config.FallGrip
		elseif along and riding then
			local gain = pace - velocity:Dot(along)
			go = ((aim - place).Unit * pace - velocity) * Config.SlideGrip
			if gain < 0 then
				go += along * gain * (Config.SlideBrake - Config.SlideGrip)
			end
			if velocity.Magnitude < Config.SlideStuck then
				go += Vector3.new(0, Config.SlideLift * Config.SlideGrip, 0)
			end
		end
	end
	local pushing = go * rootPart.AssemblyMass
	if force.Force ~= pushing then
		force.Force = pushing
	end
end

-- Under water the view turns blue and soft
local tint = Instance.new("ColorCorrectionEffect")
tint.Name, tint.Enabled = "WaterparkUnderTint", false
tint.TintColor, tint.Saturation = Config.UnderTint, Config.UnderSaturation
local blur = Instance.new("BlurEffect")
blur.Name, blur.Enabled, blur.Size = "WaterparkUnderBlur", false, Config.UnderBlur
local function lookUnder(eye: Vector3)
	local level = Flow.level(eye)
	local under = eye.Y < level and eye.Y > level - Config.UnderDepth and Flow.over(eye)
	if tint.Enabled ~= under then
		tint.Enabled, blur.Enabled = under, under
	end
end

-- Every frame
local parts: { BasePart } = {}
local frames: { CFrame } = {}
local wait, windWait, viewKick, frame = 0, 0, 0, 0
local bridgeAxis, leanAxis = Config.BridgeDirection.Unit, Vector3.new(0, 1, 0):Cross(wind).Unit
local SWAYS = 0.55 -- share of the lean that swings; the rest is steady push from the gust

local function rideWaves(float: Float, step: number)
	local dt = math.min(step, 0.04)
	local height, leanX, leanZ = Flow.wave(float.place.X, float.place.Z, clock)
	local share = math.min(float.load, Config.FloatMaxPlayers)
	local k, c = Config.FloatStiffness, Config.FloatDamping
	float.vy += (k * (height * float.rise - share * float.sink - float.y) - c * float.vy) * dt
	float.y += float.vy * dt
	float.vx += (k * (float.sideX * float.lean - leanX * float.tip - float.rx) - c * float.vx) * dt
	float.rx += float.vx * dt
	float.vz += (k * (float.sideZ * float.lean - leanZ * float.tip - float.rz) - c * float.vz) * dt
	float.rz += float.vz * dt
	-- the side with the weight goes down
	float.pose = CFrame.new(0, float.y, 0) * CFrame.Angles(float.rz, 0, -float.rx)
end

-- The wind, the birds and the lake's look belong to this island: they come and go with it.
local near = false
local before: { [string]: any } = {}
local function arrive(now: boolean)
	near = now
	local terrain = Workspace.Terrain :: any
	if now then
		before.wind = Workspace.GlobalWind
		for key, value in Config.WaterLook do
			before[key] = terrain[key]
			terrain[key] = value
		end
		birds:Play()
		return
	end
	birds:Stop()
	sliding = false
	lookUnder(ORIGIN + Vector3.yAxis * Config.Near)
	Workspace.GlobalWind = before.wind
	for key in Config.WaterLook do
		terrain[key] = before[key]
	end
end

local function draw(step: number)
	local view = Workspace.CurrentCamera
	local here = view ~= nil and (view.CFrame.Position - ORIGIN).Magnitude < Config.Near
	if here ~= near then
		arrive(here)
	end
	if not here then
		return
	end
	clock += step
	frame += 1
	local now = os.clock()
	for i = #kicks, 1, -1 do
		local kick = kicks[i]
		if kick.at <= now then
			kick.float.vy += kick.power
			table.remove(kicks, i)
		end
	end
	local camera = Workspace.CurrentCamera
	if not camera then
		return
	end
	for _, layer in layers do
		local tile = layer.texture.StudsPerTileU
		layer.texture.OffsetStudsU = clock * layer.speed.X % tile
		layer.texture.OffsetStudsV = clock * layer.speed.Y % tile
	end

	local count, eye = 0, camera.CFrame.Position
	lookUnder(eye)
	local gustClock = clock / Config.GustSeconds * TAU
	for _, m in movers do
		if (m.pivot.Position - eye).Magnitude > Config.MoveDistance then
			continue
		end
		local wave = math.sin(clock * m.speed + m.phase)
		local target: CFrame
		if m.kind == "cloud" then
			target = m.pivot * CFrame.new(0, wave * m.amount, 0)
		elseif m.float then
			local float = m.float
			if float.frame ~= frame then
				float.frame = frame
				rideWaves(float, step)
			end
			local y = 0
			local spring = m.mat and matSpring[m.part]
			if spring then
				spring.v += (-Config.MatStiffness * spring.y - Config.MatDamping * spring.v) * step
				spring.y =
					math.clamp(spring.y + spring.v * step, -Config.MatDip, Config.MatDip * 0.5)
				y = spring.y
			end
			target = m.pivot * float.pose * CFrame.new(0, y, 0)
		else
			local gust = 0.55 + 0.45 * math.sin(gustClock - m.gust)
			local lean = m.tilt * gust * ((1 - SWAYS) + SWAYS * wave)
			target = m.pivot
				* CFrame.fromAxisAngle(
					if m.kind == "hang" then bridgeAxis else leanAxis,
					if m.kind == "hang" then m.tilt * gust * wave else lean
				)
		end
		count += 1
		parts[count], frames[count] = m.part, target * m.offset
	end
	local turn = wheelCentre
		* CFrame.fromAxisAngle(Config.WheelAxis, clock / Config.WheelSeconds * TAU)
	for _, w in wheel do
		count += 1
		parts[count], frames[count] = w.part, turn * w.offset
	end
	for i = #parts, count + 1, -1 do
		parts[i], frames[i] = nil :: any, nil :: any
	end
	Workspace:BulkMoveTo(parts, frames, Enum.BulkMoveMode.FireCFrameChanged)

	-- the same gust moves the native grass
	windWait += step
	if windWait > 0.25 then
		windWait = 0
		local strength = 0.5 + 0.5 * math.sin(gustClock - eye:Dot(wind) / Config.GustLength * TAU)
		Workspace.GlobalWind = wind
			* (Config.WindMin + (Config.WindMax - Config.WindMin) * strength)
	end
	wait += step
	if wait > Config.CheckSeconds then
		checkPlayers(wait)
		wait = 0
	end
end

function WaterparkController.start()
	local island = Workspace:WaitForChild(Config.Folder, Config.WaitSeconds)
	if island == nil then
		return
	end
	for _, item in island:GetDescendants() do
		learn(item)
	end
	island.DescendantAdded:Connect(learn)
	island.DescendantRemoving:Connect(forget)
	holder.Parent = Workspace
	for i = 1, 8 do
		local p = spot("Splash" .. i, Vector3.new(0, -50, 0))
		burst(p, "Ring", Config.Textures.ring, ringLook)
		burst(p, "Drops", Config.Textures.drop, dropLook)
		burst(p, "Spray", Config.Textures.mist, sprayLook)
		burst(p, "Jet", Config.Textures.drop, jetLook)
		burst(p, "Wake", Config.Textures.mist, wakeLook)
		wire(sound(Config.Sounds.splash, 0.5, 1, false, p), speaker(p, 90))
		pool[i] = p
	end
	-- Water and bird sounds
	for i, item in Config.WaterSounds :: { { any } } do
		local p = spot("WaterSound" .. i, ORIGIN + item[1])
		local source = sound(Config.Sounds.waterfall, item[2], item[4], true, p)
		wire(source, speaker(p, item[3]))
		source.TimePosition = i * 6 -- so the copies never sound like an echo
		source:Play()
	end
	do
		-- the cave behind the fall rings like a real one
		local p = spot("CaveSound", ORIGIN + Config.CavePosition)
		local source = sound(Config.Sounds.waterfall, Config.CaveVolume, 0.8, true, p)
		local reverb = Instance.new("AudioReverb")
		reverb.Parent = p
		wire(source, reverb)
		wire(reverb, speaker(p, Config.CaveRange))
		source:Play()
		local out = Instance.new("AudioDeviceOutput")
		out.Parent = holder
		birds = sound(Config.Sounds.birds, Config.BirdVolume, 1, true, holder)
		wire(birds, out)
	end
	Players.PlayerRemoving:Connect(function(who)
		swimmers[who] = nil
	end)
	RunService.PreSimulation:Connect(carryPlayer)
	tint.Parent, blur.Parent = Lighting, Lighting
	RunService.PreRender:Connect(draw)
	-- Camera touches run after Roblox has placed the camera, so they never build up.
	RunService:BindToRenderStep(
		"WaterparkCamera",
		Enum.RenderPriority.Camera.Value + 1,
		function(step: number)
			local camera = Workspace.CurrentCamera
			if not camera then
				return
			end
			local goal = if sliding then Config.SlideViewAngle else 0
			local kickBefore = viewKick
			viewKick += (goal - viewKick) * math.min(1, step * 5)
			if math.abs(viewKick - kickBefore) > 0.001 then
				camera.FieldOfView += viewKick - kickBefore
			end
			local left = shakeUntil - os.clock()
			if left > 0 then
				local size = Config.ShakeStuds * shakePower * left / Config.ShakeSeconds
				camera.CFrame *= CFrame.new(
					math.noise(clock * 22, 0) * size,
					math.noise(0, clock * 22) * size,
					0
				)
			end
		end
	)
end

return WaterparkController
