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

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local ArmSolver = require(script.Parent.ArmSolver)

local SKY = Config.SkyBow
local BOW = Config.Weapons.Bow
local PIVOTS, DRAW, LOAD, RELEASE, RECOIL, HANDS =
	SKY.Pivots, SKY.Draw, SKY.Load, SKY.Release, SKY.Recoil, SKY.Hands

type Piece = {
	part: BasePart,
	weld: Weld,
	rest: CFrame, -- the weld's C0 when still
}

type Joint = {
	bone: Bone,
	rest: CFrame, -- the bone's resting frame in Handle space
	inverse: CFrame,
}

export type Rig = {
	handle: BasePart,
	step: (self: Rig, now: number) -> (),
	draw: (self: Rig, at: number) -> (),
	loose: (self: Rig, at: number, recoil: boolean) -> (),
	drawing: (self: Rig) -> boolean,
	destroy: (self: Rig) -> (),
}

local BowRig = {}

local TAU = 2 * math.pi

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

-- How far the string is drawn `age` seconds into a draw.
local function pullAt(age: number): number
	return DRAW.Pull * ease(math.clamp(age / BOW.DrawTime, 0, 1))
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

	local joints: { [string]: Joint } = {}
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
		local rest = model * offset
		joints[key] = { bone = bone, rest = rest, inverse = rest:Inverse() }
	end

	local limbUpper, limbLower = at(PIVOTS.LimbUpper), at(PIVOTS.LimbLower)
	local pulleyUpper, pulleyLower = at(PIVOTS.PulleyUpper), at(PIVOTS.PulleyLower)
	local stabilizer = at(PIVOTS.Stabilizer)

	-- Arms.
	-- A fresh character may still be arriving when the bow is equipped.
	local function part(parent: Instance?, name: string): Instance?
		return if parent then parent:WaitForChild(name, HANDS.WaitTime) else nil
	end
	local function joint(parent: string, name: string): ArmSolver.Joint?
		return ArmSolver.joint(part(part(character, parent), name))
	end
	local function arm(names: { [string]: string }): ArmSolver.Arm?
		local shoulder = joint(names.Upper, names.Shoulder)
		local elbow = joint(names.Lower, names.Elbow)
		local wrist = joint(names.Hand, names.Wrist)
		local grip = part(part(character, names.Hand), names.Grip)
		if shoulder and elbow and wrist and grip and grip:IsA("Attachment") then
			return { shoulder = shoulder, elbow = elbow, wrist = wrist, grip = grip.CFrame }
		end
		return nil
	end
	local waist = joint("UpperTorso", HANDS.WaistJoint)
	local neck = joint("Head", HANDS.NeckJoint)
	local bowArm = arm(HANDS.BowArm)
	local stringArm = arm(HANDS.StringArm)
	local humanoid = part(character, "Humanoid")
	local animator = part(humanoid, "Animator")
	-- The resting UpperTorso, seen from the LowerTorso.
	local chest = if waist then waist.c0 * waist.c1:Inverse() else CFrame.identity
	if waist == nil or bowArm == nil or stringArm == nil then
		warn(`[BowRig] {character.Name} is not an R15 character; the arms will not hold the bow`)
	end
	-- Where the hands are now, seen from the LowerTorso.
	local bowAt = chest * HANDS.Carry
	local handAt = Vector3.zero -- the string hand, once busy
	local handIn = Vector3.zero -- the same, from the UpperTorso, kept as it turns back
	local onString = 0 -- 0 at handAt, 1 on the string
	local busy = 0 -- the string arm: 0 the Animator's, 1 the bow's

	-- The default tool pose holds the string arm out; this bow is in the other.
	local toolPose: RBXScriptConnection? = nil
	if animator and animator:IsA("Animator") then
		local function quiet(track: AnimationTrack)
			if track.Name == HANDS.ToolPose then
				track:Stop()
			end
		end
		toolPose = animator.AnimationPlayed:Connect(quiet)
		for _, track in animator:GetPlayingAnimationTracks() do
			quiet(track)
		end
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
	end

	function rig.loose(_self: Rig, now: number, recoil: boolean)
		local began = drawAt
		if began == nil then
			return
		end
		drawAt = nil
		looseAt = now
		loosePull = pullAt(now - began)
		recoiling = recoil
		-- A let-down (cancelled draw) has no follow-through.
		if recoil then
			shotAt = now
		end
	end

	function rig.drawing(_self: Rig): boolean
		return drawAt ~= nil
	end

	function rig.step(_self: Rig, now: number)
		local pull, bend, cam, stab = 0, 0, 0, 0
		local arrow: Vector3? = nil
		local kick = CFrame.identity

		local began = drawAt
		if began then
			local age = now - began
			pull = pullAt(age)
			if age >= BOW.DrawTime then
				pull += DRAW.Tremble * math.sin(DRAW.TrembleRate * now)
			end
			bend = pull / DRAW.Pull
			cam = pullAt(age - DRAW.CamLag) / DRAW.Pull
			local load = backOut(math.clamp(age / LOAD.Time, 0, 1))
			arrow = model:VectorToWorldSpace(LOAD.From * (1 - load))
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
		for group, pieces in groups do
			local move = kick * moves[group]
			for _, piece in pieces do
				piece.weld.C0 = move * piece.rest
			end
		end
		local shown = if arrow then 0 else 1
		for _, piece in groups.Arrow do
			piece.part.LocalTransparencyModifier = shown
		end

		-- The bones ride on RootPart, which already has the kick.
		local nock = joints.Nock
		nock.bone.Transform = nock.inverse * CFrame.new(back * pull) * nock.rest
		local top, bottom = joints.LimbUpper, joints.LimbLower
		top.bone.Transform = top.inverse * upper * top.rest
		bottom.bone.Transform = bottom.inverse * lower * bottom.rest

		local dt = if stepped then math.clamp(now - stepped, 0, HANDS.TwistTime) else 0
		stepped = now
		local since = now - shotAt
		local wantAim = began ~= nil or since < HANDS.HoldUp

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
				waist.set(waist.get() * CFrame.Angles(0, math.rad(HANDS.Twist * share), 0))
			end
			if neck then
				neck.set(
					neck.get()
						* CFrame.Angles(0, math.rad(HANDS.HeadTurn * share), 0)
						* CFrame.Angles(math.rad(HANDS.HeadTilt * share), 0, 0)
				)
			end
		end

		-- The arms, as in the reference shot: carry the bow flat at the waist;
		-- drawing, raise it upright with the hand on the string; loosed, fling
		-- the hand back past the ear and keep the bow up a moment, then lower.
		if waist == nil or bowArm == nil or stringArm == nil then
			return
		end
		local torso = waist.c0 * waist.get() * waist.c1:Inverse()
		local bowSmooth = if wantAim then HANDS.AimSmooth else HANDS.LowerSmooth
		bowAt = bowAt:Lerp(
			chest * (if wantAim then HANDS.Aim else HANDS.Carry),
			1 - math.exp(-dt / bowSmooth)
		)
		ArmSolver.hold(bowArm, torso, bowAt, HANDS.BowElbow)

		-- The grip weld puts the Handle on bowAt, so the string is here.
		local nockAt = bowAt * (nock.rest.Position + back * pull)
		local follow = since < HANDS.FollowTime
		if began and onString == 0 then -- reach from wherever the hand is
			handAt = ArmSolver.gripAt(stringArm, torso):Lerp(handAt, busy)
		end
		if began then
			onString += (1 - onString) * (1 - math.exp(-dt / HANDS.AimSmooth))
		else
			if onString > 0 then -- let go from wherever the hand had got to
				handAt = handAt:Lerp(bowAt * (nock.rest.Position + back * loosePull), onString)
				onString = 0
				handIn = torso:PointToObjectSpace(handAt)
			end
			if follow then
				handAt = handAt:Lerp(
					(chest * HANDS.FollowThrough).Position,
					1 - math.exp(-dt / HANDS.FollowSmooth)
				)
				handIn = torso:PointToObjectSpace(handAt)
			else
				handAt = torso * handIn
			end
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
				torso:VectorToWorldSpace(HANDS.StringElbow)
			)
			shoulder.set(shoulderWas:Lerp(shoulder.get(), busy))
			elbow.set(elbowWas:Lerp(elbow.get(), busy))
			wrist.set(wristWas:Lerp(wrist.get(), busy))
		end
	end

	function rig.destroy(_self: Rig)
		if toolPose then
			toolPose:Disconnect()
		end
		for _, pieces in groups do
			for _, piece in pieces do
				if piece.weld.Parent then
					piece.weld.C0 = piece.rest
				end
				piece.part.LocalTransparencyModifier = 0
			end
		end
		for _, held in joints do
			held.bone.Transform = CFrame.identity
		end
	end

	rig:step(0)
	return rig
end

return BowRig
