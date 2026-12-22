--!strict
-- Moves one Sky Bow Tool, built by assets/weapons/FantasyBow/studio_setup, and
-- the arms holding it. Visual and local only: welds, bones and joints change on
-- this client; the Handle never does.
--
-- The bow arm is solved first, to hold the grip where the pose wants it. That
-- fixes the bow, so the string arm can then be solved to exactly where the
-- string is this frame.
--
-- Everything is worked out in the Handle's space. `model` is the import's
-- RootPart frame in that space (Config.SkyBow: arrow +X, up +Y, limbs turn
-- about +Z). Times are server time, so the server's attributes and this
-- client's own draws share a clock.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local ArmSolver = require(script.Parent.ArmSolver)
local Clench = require(script.Parent.Clench)
local EquipMove = require(script.Parent.EquipMove)

local SKY = Config.SkyBow
local CLENCH = Config.Clench
local BOW = Config.Weapons.Bow
local PIVOTS, DRAW, LOAD, RELEASE, RECOIL, HANDS =
	SKY.Pivots, SKY.Draw, SKY.Load, SKY.Release, SKY.Recoil, SKY.Hands
local FETCH = SKY.Fetch
local QUIVER = Config.Weapons.Quiver
local LIFT_AT = FETCH.Reach
local NOCK_AT = LIFT_AT + FETCH.Lift
local FETCH_TIME = NOCK_AT + FETCH.Nock

type Piece = {
	part: BasePart,
	weld: Weld,
	rest: CFrame, -- the weld's C0 when still
}

export type Rig = {
	handle: BasePart,
	step: (self: Rig, now: number) -> (),
	draw: (self: Rig, at: number) -> (),
	loose: (self: Rig, at: number, recoil: boolean) -> (),
	drawing: (self: Rig) -> boolean,
	-- Where to point it: a world direction, nil for straight ahead. `eye` is
	-- the camera in first person, else nil.
	aim: (self: Rig, direction: Vector3?, eye: CFrame?) -> (),
	showArm: (self: Rig, shown: boolean) -> (),
	destroy: (self: Rig) -> (),
}

local BowRig = {}

local TAU = 2 * math.pi
local BOW_ID = "SkyBow"
local REST: CFrame = CFrame.identity
local STRING = SKY.String

type StringHalf = {
	span: (whole: CFrame, cam: Vector3, nock: Vector3) -> (),
	destroy: () -> (),
}

-- How the arrow lies in the quiver, from the UpperTorso: +X the way it points.
local BACKWARD: Vector3 = Vector3.zAxis
local QUIVER_TURN =
	CFrame.fromMatrix(Vector3.zero, FETCH.ArrowPoints.Unit, BACKWARD:Cross(FETCH.ArrowPoints.Unit))

local function smooth(p: number): number
	local q = math.clamp(p, 0, 1)
	return q * q * (3 - 2 * q)
end

-- Fast at first, then the let-off near full draw.
local function ease(p: number): number
	return 1 - (1 - p) ^ DRAW.Ease
end

-- 0 to 1 with a small overshoot as the arrow clicks onto the string.
local function backOut(p: number): number
	local c1 = LOAD.Overshoot
	local c3 = c1 + 1
	local q = p - 1
	return 1 + c3 * q * q * q + c1 * q * q
end

-- The string's swing after release: 1 at first, ringing down to 0.
local function ring(t: number): number
	if t <= 0 then
		return 1
	end
	return math.exp(-t / RELEASE.Decay) * math.cos(TAU * RELEASE.Rate * t)
end

-- How far the string is drawn `age` seconds into a draw whose first `wait`
-- seconds go on fetching the arrow.
local function pullAt(age: number, wait: number): number
	return DRAW.Pull * ease(math.clamp((age - wait) / (BOW.DrawTime - wait), 0, 1))
end

-- One straight half of the string. `span` runs it from the edge of the cam at
-- `cam` to `nock`, both in the Handle's space, moved by `whole`.
local function stringHalf(tool: Tool, handle: BasePart, back: Vector3): StringHalf
	local parts: { Part } = {}
	local function rod(length: number, radius: number, color: Color3): (Part, Weld)
		local part = Instance.new("Part")
		part.Name = "String"
		part.Shape = Enum.PartType.Cylinder -- along X
		part.Size = Vector3.new(length, radius * 2, radius * 2)
		part.Color = color
		part.Material = Enum.Material.SmoothPlastic
		part.CanCollide, part.CanTouch, part.CanQuery = false, false, false
		part.Massless = true
		local weld = Instance.new("Weld")
		weld.Part0 = handle
		weld.Part1 = part
		weld.Parent = part
		part.Parent = tool
		table.insert(parts, part)
		return part, weld
	end
	local line, lineWeld = rod(1, STRING.Radius, STRING.Color)
	local fittings: { { weld: Weld, at: number, fromNock: boolean } } = {}
	for _, item in STRING.Fittings :: { any } do
		local _, weld = rod(item.Length, item.Radius, item.Color)
		table.insert(fittings, { weld = weld, at = item.At, fromNock = item.FromNock == true })
	end

	local half = {}
	function half.span(whole: CFrame, cam: Vector3, nock: Vector3)
		-- It leaves the cam at a tangent, on the side away from the riser.
		local toNock = nock - cam
		local gap = toNock.Magnitude
		local ahead = toNock / gap
		local side = (back - ahead * back:Dot(ahead)).Unit
		local share = STRING.CamRadius / gap
		local start = cam + (ahead * share + side * math.sqrt(1 - share * share)) * STRING.CamRadius
		local length = (nock - start).Magnitude
		local along = (nock - start) / length
		local frame = whole * CFrame.fromMatrix(start, along, side:Cross(along).Unit:Cross(along))
		line.Size = Vector3.new(length, line.Size.Y, line.Size.Z)
		lineWeld.C0 = frame * CFrame.new(length / 2, 0, 0)
		for _, fitting in fittings do
			local at = if fitting.fromNock then length - fitting.at else fitting.at
			fitting.weld.C0 = frame * CFrame.new(at, 0, 0)
		end
	end
	function half.destroy()
		for _, part in parts do
			part:Destroy()
		end
	end
	return half
end

-- The Tool's parts may still be arriving; nil if this is not the built model.
function BowRig.new(tool: Tool, character: Model): Rig?
	local handle = tool:WaitForChild("Handle", 5)
	if handle == nil or not handle:IsA("BasePart") then
		return nil
	end

	local groups: { [string]: { Piece } } = {}
	for group, names in SKY.Groups do
		local list: { Piece } = {}
		for _, name in names do
			local part = tool:WaitForChild(name, 5)
			local weld = if part then part:FindFirstChild("Joint") else nil
			if part == nil or not part:IsA("BasePart") or weld == nil or not weld:IsA("Weld") then
				warn(`[BowRig] {tool.Name} has no usable {name}; run studio_setup again`)
				return nil
			end
			table.insert(list, { part = part, weld = weld, rest = weld.C0 })
		end
		groups[group] = list
	end

	local root = groups.Fixed[1] -- RootPart, which holds the bones
	local model = root.rest
	local axis = model.ZVector
	local back = -model.XVector -- the way the string is drawn

	local function at(point: Vector3): Vector3
		return model:PointToWorldSpace(point)
	end
	local function turn(pivot: Vector3, degrees: number): CFrame
		return CFrame.new(pivot)
			* CFrame.fromAxisAngle(axis, math.rad(degrees))
			* CFrame.new(-pivot)
	end

	local joints: { [string]: CFrame } = {} -- resting frames in Handle space
	for key, name in SKY.Bones do
		local bone = root.part:FindFirstChild(name, true)
		if bone == nil or not bone:IsA("Bone") then
			warn(`[BowRig] {tool.Name} has no bone {name}`)
			return nil
		end
		local offset = bone.CFrame
		local above = bone.Parent
		while above and above:IsA("Bone") do
			offset = above.CFrame * offset
			above = above.Parent
		end
		joints[key] = model * offset
	end

	local limbUpper, limbLower = at(PIVOTS.LimbUpper), at(PIVOTS.LimbLower)
	local pulleyUpper, pulleyLower = at(PIVOTS.PulleyUpper), at(PIVOTS.PulleyLower)
	local stabilizer = at(PIVOTS.Stabilizer)

	-- The string.
	local soft = tool:WaitForChild(STRING.Mesh, 5)
	if soft and soft:IsA("BasePart") then
		soft.Transparency = 1 -- not the local modifier, which EquipMove sets
	end
	local strings = { stringHalf(tool, handle, back), stringHalf(tool, handle, back) }

	-- Arms.
	-- A fresh character may still be arriving when the bow is equipped.
	local function part(parent: Instance?, name: string): Instance?
		return if parent then parent:WaitForChild(name, HANDS.WaitTime) else nil
	end
	local function joint(parent: string, name: string): ArmSolver.Joint?
		return ArmSolver.joint(part(part(character, parent), name))
	end
	local waist = joint("UpperTorso", HANDS.WaistJoint)
	local neck = joint("Head", HANDS.NeckJoint)
	local hips = joint("LowerTorso", HANDS.RootJoint)
	local body = part(character, "HumanoidRootPart")
	local bowArm = ArmSolver.arm(character, HANDS.BowArm, HANDS.WaitTime)
	local stringArm = ArmSolver.arm(character, HANDS.StringArm, HANDS.WaitTime)
	local humanoid = part(character, "Humanoid")
	local animator = part(humanoid, "Animator")
	-- The resting UpperTorso, seen from the LowerTorso.
	local chest = if waist then waist.c0 * waist.c1:Inverse() else CFrame.identity
	if waist == nil or bowArm == nil or stringArm == nil then
		warn(`[BowRig] {character.Name} is not an R15 character; the arms will not hold the bow`)
	end
	-- Equipping makes your own client weld the bow to the right hand too, while
	-- the server's weld holds it in the left: both on would pull the string hand
	-- off its arm and onto the grip. The right one is off only while the left
	-- one is there, and on again if it becomes the left one.
	local gripEvents: { RBXScriptConnection } = {}
	local bowHand = part(character, HANDS.BowArm.Hand)
	local stringHand = part(character, HANDS.StringArm.Hand)
	if bowHand and stringHand then
		local function isGrip(item: Instance): boolean
			return item:IsA("Weld") and item.Name == SKY.GripWeld and item.Part1 == handle
		end
		local function sortGrips()
			local inBowHand = false
			for _, item in bowHand:GetChildren() do
				if isGrip(item) then
					(item :: Weld).Enabled = true
					inBowHand = true
				end
			end
			for _, item in stringHand:GetChildren() do
				if isGrip(item) then
					(item :: Weld).Enabled = not inBowHand
				end
			end
		end
		local function onChild(item: Instance)
			if item:IsA("Weld") and item.Name == SKY.GripWeld then
				-- It can arrive before it knows what it holds.
				table.insert(gripEvents, item:GetPropertyChangedSignal("Part1"):Connect(sortGrips))
				sortGrips()
			end
		end
		for _, hand in { bowHand, stringHand } do
			table.insert(gripEvents, hand.ChildAdded:Connect(onChild))
			table.insert(gripEvents, hand.ChildRemoved:Connect(sortGrips))
			for _, item in hand:GetChildren() do
				onChild(item)
			end
		end
	end
	-- The bow hand stays closed; the string hand closes only to draw.
	local function fist(names: { [string]: string }, side: string, shape: string): Clench.Clench?
		return Clench.new(character, names.Hand, names.Grip, side, shape)
	end
	local bowFist = if bowArm then fist(HANDS.BowArm, CLENCH.Left, HANDS.BowFist) else nil
	local stringFist = if stringArm
		then fist(HANDS.StringArm, CLENCH.Right, HANDS.StringFist)
		else nil
	-- Where the hands are now, seen from the LowerTorso.
	local bowAt = chest * HANDS.Carry
	local raised = 0 -- 0 carried, 1 aimed
	local airborne = 0 -- 0 on the ground, 1 in the air
	local yaw, pitch = 0, 0 -- where it points, from the way the body faces
	local wantYaw, wantPitch = 0, 0
	local eyeAt: CFrame? = nil -- the first-person camera, from the HumanoidRootPart
	local shows = HANDS.BowArm
	local armParts = { shows.Upper, shows.Lower, shows.Hand, shows.Hand .. "Fist" }
	local armSwing = REST -- the bow arm's own swing, from its shoulder
	local handAt = Vector3.zero -- the string hand, once busy
	local handIn = Vector3.zero -- the same, from the UpperTorso, kept as it turns back
	local onString = 0 -- 0 at handAt, 1 on the string
	local busy = 0 -- the string arm: 0 the Animator's, 1 the bow's

	-- The default tool pose holds the string arm out; this bow is in the other.
	local toolPose: RBXScriptConnection? = nil
	local quieted: AnimationTrack? = nil
	if animator and animator:IsA("Animator") then
		local function quiet(track: AnimationTrack)
			if track.Name == HANDS.ToolPose then
				track:Stop()
				quieted = track
			end
		end
		toolPose = animator.AnimationPlayed:Connect(quiet)
		for _, track in animator:GetPlayingAnimationTracks() do
			quiet(track)
		end
	end

	-- Fetching an arrow from the quiver.
	local wait = 0 -- seconds this draw spends on it; 0 without a quiver
	local reachFrom: Vector3? = nil -- the hand as the reach began, from the UpperTorso
	local quiverArrow: { BasePart } = {}
	local arrowOut = false
	-- The arrow on the string: its nock, +X the way it points.
	local nockFrame = model.Rotation + joints.Nock.Position

	local function findQuiverArrow()
		table.clear(quiverArrow)
		local quiver = character:FindFirstChild(QUIVER.WornName)
		if quiver == nil then
			return
		end
		for _, item in quiver:GetChildren() do
			if item:IsA("BasePart") then
				for _, prefix in FETCH.QuiverParts do
					if item.Name:sub(1, #prefix) == prefix then
						table.insert(quiverArrow, item)
					end
				end
			end
		end
	end
	local function takeOut(out: boolean)
		if out == arrowOut then
			return
		end
		arrowOut = out
		for _, item in quiverArrow do
			item.LocalTransparencyModifier = if out then 1 else 0
		end
	end

	-- Taking the bow off the back.
	local equip = if waist
			and bowArm
			and stringArm
		then EquipMove.new(character, tool, BOW_ID, bowArm)
		else nil
	if bowFist and equip == nil then
		bowFist:set(true)
	end

	local drawAt: number? = nil
	local looseAt: number? = nil
	local loosePull = 0
	local recoiling = false
	local shotAt = -math.huge -- the last real shot, for the follow-through
	local turned = 0 -- 0 square on to 1 side-on
	local stepped: number? = nil

	local moves: { [string]: CFrame } = { Fixed = CFrame.identity }

	local rig = {} :: Rig
	rig.handle = handle

	function rig.draw(_self: Rig, now: number)
		drawAt = now
		looseAt = nil
		if equip then
			equip:hurry()
		end
		takeOut(false)
		findQuiverArrow()
		local canReach = waist ~= nil and bowArm ~= nil and stringArm ~= nil
		wait = if canReach and #quiverArrow > 0 then FETCH_TIME else 0
		reachFrom = nil
		onString = 0
	end

	function rig.loose(_self: Rig, now: number, recoil: boolean)
		local began = drawAt
		if began == nil then
			return
		end
		drawAt = nil
		looseAt = now
		loosePull = pullAt(now - began, wait)
		takeOut(false)
		recoiling = recoil
		-- A let-down (cancelled draw) has no follow-through.
		if recoil then
			shotAt = now
		end
	end

	function rig.drawing(_self: Rig): boolean
		return drawAt ~= nil
	end

	function rig.aim(_self: Rig, direction: Vector3?, eye: CFrame?)
		eyeAt = nil
		if body == nil or not body:IsA("BasePart") then
			return
		end
		if eye then
			eyeAt = body.CFrame:ToObjectSpace(eye)
		end
		if direction then
			local ahead = body.CFrame:VectorToObjectSpace(direction)
			local most, steep = math.rad(HANDS.MaxYaw), math.rad(HANDS.MaxPitch)
			wantYaw = math.clamp(math.atan2(-ahead.X, -ahead.Z), -most, most)
			wantPitch = math.clamp(math.asin(math.clamp(ahead.Y, -1, 1)), -steep, steep)
		end
	end

	-- First person hides the body; an archer still sees the bow arm. The string
	-- arm stays hidden: it is drawn back beside the camera.
	function rig.showArm(_self: Rig, shown: boolean)
		for _, name in armParts do -- by name: each equip makes a new fist
			local item = character:FindFirstChild(name)
			if item and item:IsA("BasePart") then
				item.LocalTransparencyModifier = if shown then 0 else 1
			end
		end
	end

	function rig.step(_self: Rig, now: number)
		local pull, bend, cam, stab = 0, 0, 0, 0
		local arrow: Vector3? = nil
		local kick = CFrame.identity

		local began = drawAt
		if began then
			local age = now - began
			pull = pullAt(age, wait)
			if age >= BOW.DrawTime then
				pull += DRAW.Tremble * math.sin(DRAW.TrembleRate * now)
			end
			bend = pull / DRAW.Pull
			cam = pullAt(age - DRAW.CamLag, wait) / DRAW.Pull
			if wait > 0 then
				-- In the quiver until the hand has it.
				arrow = if age >= LIFT_AT then Vector3.zero else nil
				takeOut(age >= LIFT_AT)
			else
				local load = backOut(math.clamp(age / LOAD.Time, 0, 1))
				arrow = model:VectorToWorldSpace(LOAD.From * (1 - load))
			end
		elseif looseAt then
			local t = now - looseAt
			if t >= RELEASE.Duration then
				looseAt = nil
			else
				local share = loosePull / DRAW.Pull
				pull = loosePull * ring(t)
				bend = share * ring(t - RELEASE.LimbLag)
				cam = bend
				if recoiling then
					local fade = math.exp(-t / RECOIL.Decay)
					local swing = math.sin(TAU * RECOIL.Rate * t) * fade
					-- About the grip, where the hand holds it.
					kick = CFrame.new(-back * RECOIL.Push * swing)
						* CFrame.fromAxisAngle(axis, math.rad(RECOIL.Tip * swing))
					stab = RECOIL.StabilizerWobble
						* math.sin(TAU * RECOIL.StabilizerRate * t)
						* fade
				end
			end
		end

		local upper = turn(limbUpper, DRAW.LimbBend * bend)
		local lower = turn(limbLower, -DRAW.LimbBend * bend)
		moves.LimbUpper = upper
		moves.LimbLower = lower
		moves.PulleyUpper = upper * turn(pulleyUpper, DRAW.CamTurn * cam)
		moves.PulleyLower = lower * turn(pulleyLower, -DRAW.CamTurn * cam)
		moves.Stabilizer = turn(stabilizer, stab)
		moves.Arrow = CFrame.new(back * pull + (arrow or Vector3.zero))
		local whole = if equip then equip.offset * kick else kick
		for group, pieces in groups do
			local move = whole * moves[group]
			for _, piece in pieces do
				piece.weld.C0 = move * piece.rest
			end
		end
		local shown = if arrow then 0 else 1
		for _, piece in groups.Arrow do
			piece.part.LocalTransparencyModifier = shown
		end

		local nock = joints.Nock.Position
		local nockNow = nock + back * pull
		strings[1].span(whole, upper * pulleyUpper, nockNow)
		strings[2].span(whole, lower * pulleyLower, nockNow)

		local dt = if stepped then math.clamp(now - stepped, 0, HANDS.TwistTime) else 0
		stepped = now
		local since = now - shotAt
		local wantAim = began ~= nil or since < HANDS.HoldUp

		-- The aim belongs to the target, not to the legs: whatever the run, jump
		-- or fall animation does to the hips is taken out again. As a real
		-- archer does, the whole upper body then turns and bends at the waist,
		-- so the arms keep their shape at every angle.
		local settle = 1 - math.exp(-dt / HANDS.LookSmooth)
		yaw += (wantYaw - yaw) * settle
		pitch += (wantPitch - pitch) * settle
		local level, steady = REST, REST -- from the LowerTorso
		local hipsAt = REST
		if hips and waist then
			local still = hips.c0 * hips.c1:Inverse()
			hipsAt = (hips.c0 * hips.get() * hips.c1:Inverse()):Inverse()
			level = hipsAt * still
			local waistAt = still * waist.c0.Position
			local look = CFrame.Angles(0, yaw, 0) * CFrame.Angles(pitch, 0, 0)
			steady = hipsAt * CFrame.new(waistAt) * look * CFrame.new(-waistAt) * still
		end

		-- Turn side-on to aim, and turn the head back to the target. The
		-- Animator sets these joints first each frame, so this adds to its
		-- pose rather than building up; a throttled one has not reset them.
		local goal = if wantAim then 1 else 0
		local rate = dt / (if wantAim then HANDS.TwistTime else HANDS.TurnBackTime)
		turned = if turned < goal
			then math.min(goal, turned + rate)
			else math.max(goal, turned - rate)
		local throttled = animator ~= nil
			and animator:IsA("Animator")
			and animator.EvaluationThrottled
		if turned > 0 and not throttled then
			local share = turned * turned * (3 - 2 * turned) -- ease in and out
			if waist then
				local aimed = waist.c0:Inverse()
					* steady
					* waist.c0
					* CFrame.Angles(0, math.rad(HANDS.Twist), 0)
				waist.set(waist.get():Lerp(aimed, share))
			end
			if neck then
				neck.set(
					neck.get():Lerp(REST, share)
						* CFrame.Angles(0, math.rad(HANDS.HeadTurn * share), 0)
						* CFrame.Angles(math.rad(HANDS.HeadTilt * share), 0, 0)
				)
			end
		end

		-- The arms, as in the reference shot: carry the bow low at the side,
		-- swinging with the arm as it walks;
		-- drawing, raise it upright with the hand on the string; loosed, fling
		-- the hand back past the ear and keep the bow up a moment, then lower.
		if waist == nil or bowArm == nil or stringArm == nil then
			return
		end
		if equip and not throttled and now > 0 then
			equip:lean(now, waist, neck)
		end
		local torso = waist.c0 * waist.get() * waist.c1:Inverse()
		local bowSmooth = if wantAim then HANDS.AimSmooth else HANDS.LowerSmooth
		raised += ((if wantAim then 1 else 0) - raised) * (1 - math.exp(-dt / bowSmooth))
		-- Read before the arm is solved. A throttled Animator has not reset the
		-- joint, so it still holds last frame's solve: keep the last swing.
		if not throttled then
			armSwing = REST:Lerp(bowArm.shoulder.get().Rotation, HANDS.CarrySwing)
		end
		local socket = torso * bowArm.shoulder.c0
		local swung = socket * armSwing * socket:Inverse()
		-- In the air the arms fly about; the bow stays level at the side.
		local state = if humanoid and humanoid:IsA("Humanoid") then humanoid:GetState() else nil
		local inAir = state == Enum.HumanoidStateType.Freefall
			or state == Enum.HumanoidStateType.Jumping
		airborne += ((if inAir then 1 else 0) - airborne) * (1 - math.exp(-dt / HANDS.AirSmooth))
		local carryAt = (swung * torso * HANDS.Carry):Lerp(level * chest * HANDS.Carry, airborne)
		local aimAt = steady * chest * HANDS.Aim
		local eye = eyeAt
		if eye then
			aimAt = hipsAt * eye * HANDS.FirstAim
		end
		bowAt = carryAt:Lerp(aimAt, raised)
		if eye then
			-- The body is out of sight: slide the chest until the arm is straight.
			local along = (hipsAt * eye):VectorToWorldSpace(HANDS.FirstArm.Unit)
			local from = ArmSolver.shoulderFor(bowArm, aimAt, along, HANDS.FirstStretch)
			torso += (from - (torso * bowArm.shoulder.c0).Position) * raised
			waist.set(waist.c0:Inverse() * torso * waist.c1)
		end
		ArmSolver.hold(
			bowArm,
			torso,
			bowAt,
			swung
				:VectorToWorldSpace(HANDS.BowElbow)
				:Lerp(steady:VectorToWorldSpace(HANDS.BowElbow), raised)
		)
		if equip and now > 0 then
			equip:step(now, torso)
			if bowFist then
				bowFist:set(equip.holding)
			end
		end

		-- The grip weld puts the Handle on bowAt, so the string is here.
		local nockAt = bowAt * (nock + back * pull)
		local follow = since < HANDS.FollowTime
		local elbowPole = HANDS.StringElbow
		local fetchAge = if began and wait > 0 then now - began else math.huge
		if fetchAge < FETCH_TIME then
			local from = reachFrom
			if from == nil then
				from =
					torso:PointToObjectSpace(ArmSolver.gripAt(stringArm, torso):Lerp(handAt, busy))
				reachFrom = from
			end
			local nocked = torso:ToObjectSpace(bowAt * nockFrame)
			local hold: CFrame -- the hand and the arrow in it, from the UpperTorso
			if fetchAge < LIFT_AT then
				local share = smooth(fetchAge / FETCH.Reach)
				hold = QUIVER_TURN + (from :: Vector3):Lerp(FETCH.Grab, share)
				busy = math.max(busy, share)
				elbowPole = FETCH.Elbow
			elseif fetchAge < NOCK_AT then
				local share = smooth((fetchAge - LIFT_AT) / FETCH.Lift)
				hold = QUIVER_TURN + FETCH.Grab:Lerp(FETCH.Out, share)
				busy = 1
				elbowPole = FETCH.Elbow
			else
				local share = smooth((fetchAge - NOCK_AT) / FETCH.Nock)
				local swing = FETCH.Out
					:Lerp(FETCH.Arc, share)
					:Lerp(FETCH.Arc:Lerp(nocked.Position, share), share)
				hold = QUIVER_TURN:Lerp(nocked.Rotation, share) + swing
				busy = 1
				elbowPole = FETCH.Elbow:Lerp(HANDS.StringElbow, share)
			end
			handAt = torso * hold.Position
			handIn = hold.Position
			if fetchAge >= LIFT_AT then
				local move = bowAt:Inverse() * torso * hold * nockFrame:Inverse()
				for _, piece in groups.Arrow do
					piece.weld.C0 = move * piece.rest
				end
			end
		elseif began and wait > 0 and onString == 0 then
			onString = 1 -- the swing ended on the string
		elseif began and onString == 0 then -- reach from wherever the hand is
			handAt = ArmSolver.gripAt(stringArm, torso):Lerp(handAt, busy)
		end
		if fetchAge < FETCH_TIME then
			onString = 0
		elseif began then
			onString += (1 - onString) * (1 - math.exp(-dt / HANDS.AimSmooth))
		else
			if onString > 0 then -- let go from wherever the hand had got to
				handAt = handAt:Lerp(bowAt * (nock + back * loosePull), onString)
				onString = 0
				handIn = torso:PointToObjectSpace(handAt)
			end
			if follow then
				handAt = handAt:Lerp(
					(steady * chest * HANDS.FollowThrough).Position,
					1 - math.exp(-dt / HANDS.FollowSmooth)
				)
				handIn = torso:PointToObjectSpace(handAt)
			else
				handAt = torso * handIn
			end
		end

		if stringFist then
			local carrying = fetchAge >= LIFT_AT and fetchAge < FETCH_TIME
			stringFist:set(carrying or onString > HANDS.CloseAt)
		end

		-- Take the arm from the Animator to shoot, and give it back after.
		local wantHand = began ~= nil or follow
		local handSmooth = if wantHand then HANDS.AimSmooth else HANDS.LowerSmooth
		busy += ((if wantHand then 1 else 0) - busy) * (1 - math.exp(-dt / handSmooth))
		if not wantHand and busy < HANDS.LetGo then
			busy = 0
		end
		if busy > 0 then
			local shoulder, elbow, wrist = stringArm.shoulder, stringArm.elbow, stringArm.wrist
			local shoulderWas, elbowWas, wristWas = shoulder.get(), elbow.get(), wrist.get()
			ArmSolver.touch(
				stringArm,
				torso,
				handAt:Lerp(nockAt, onString),
				torso:VectorToWorldSpace(elbowPole)
			)
			shoulder.set(shoulderWas:Lerp(shoulder.get(), busy))
			elbow.set(elbowWas:Lerp(elbow.get(), busy))
			wrist.set(wristWas:Lerp(wrist.get(), busy))
		end
	end

	function rig.destroy(_self: Rig)
		takeOut(false)
		if toolPose then
			toolPose:Disconnect()
		end
		for _, event in gripEvents do
			event:Disconnect()
		end
		-- Switching straight to another tool: Roblox's Animate script thinks its
		-- pose is still playing, so start it again. It runs for you only; other
		-- players' poses arrive from their own client.
		local pose = quieted
		if pose and character == Players.LocalPlayer.Character then
			task.defer(function()
				local held = character:FindFirstChildOfClass("Tool")
				if held and held:GetAttribute("WeaponId") ~= BOW_ID and not pose.IsPlaying then
					pose:Play()
				end
			end)
		end
		if equip then
			equip:destroy()
		end
		if bowFist then
			bowFist:destroy()
		end
		if stringFist then
			stringFist:destroy()
		end
		for _, pieces in groups do
			for _, piece in pieces do
				if piece.weld.Parent then
					piece.weld.C0 = piece.rest
				end
				piece.part.LocalTransparencyModifier = 0
			end
		end
		for _, half in strings do
			half.destroy()
		end
		if soft and soft:IsA("BasePart") then
			soft.Transparency = 0
		end
	end

	rig:step(0)
	return rig
end

return BowRig
