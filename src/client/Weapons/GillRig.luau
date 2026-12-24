--!strict
-- Moves one GILL-O-WATT Tool, built by assets/weapons/GillOWatt/studio_setup.
-- Visual and local only: welds and bones change, the Handle never does.
--
-- Everything is worked out in the Handle's space (barrel -Z, up +Y). Rigid
-- pieces hang from the Handle by a Weld whose C0 is turned about a pivot; soft
-- pieces are bones in skinned meshes under RootPart.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local ArmSolver = require(script.Parent.ArmSolver)
local EquipMove = require(script.Parent.EquipMove)

-- Running dry also chokes, sags and dims the gun for its holder: that part is
-- Weapons/EmptyFx. Here only the creature reacts.
local GILL = Config.GillOWatt
local IDLE, FIRE, EMPTY = GILL.Idle, GILL.Fire, GILL.Empty
local AIM = Config.Weapons.Aim

type Piece = {
	part: BasePart,
	weld: Weld,
	rest: CFrame, -- the weld's C0 when still
	size: Vector3,
	color: Color3,
	transparency: number,
}

type Joint = {
	bone: Bone,
	rotation: CFrame, -- the bone's resting rotation in Handle space
	pivot: Vector3,
}

export type Rig = {
	handle: BasePart,
	step: (self: Rig, now: number, dt: number, shots: number?, idle: boolean) -> (),
	fire: (self: Rig, now: number) -> (),
	point: (self: Rig, direction: Vector3?, dt: number) -> (),
	equip: (self: Rig, now: number) -> (),
	popped: (self: Rig, now: number, rare: boolean) -> (),
	destroy: (self: Rig) -> (),
}

local PIECES = {
	"RootPart",
	"Barrel",
	"Collar",
	"Nozzle",
	"GlowCore",
	"EnergyRing1",
	"EnergyRing2",
	"Trigger",
	"Teeth",
	"TeethLower",
	"Eye_L",
	"Eye_R",
	"Pupil_L",
	"Pupil_R",
	"Glint_L",
	"Glint_R",
	"Lid_L",
	"Lid_R",
	"AntennaTip_L",
	"AntennaTip_R",
	"Appendages",
	"DorsalPlates",
	"SideOrgan",
	"OrganShell",
	"Drain1",
	"Drain2",
	"Drain3",
	"Drain4",
}
-- The back's scales, head to tail. Each turns about its front edge.
local SPINES = { "Spine1", "Spine2", "Spine3", "Spine4", "Spine5", "Spine6" }
local HINGE = "Hinge" -- attribute: where that edge is, in Handle space
local BONES = { "Jaw", "Fin_L", "Fin_R", "Stalk_L", "Stalk_R", "Tail1", "Tail2", "Tail3" }
local SIDES = { "L", "R" }

local rng = Random.new()

local GUN_ID = "BubbleBlaster"
local HANDS = Config.SkyBow.Hands -- the R15 joint names

local GillRig = {}

local function turn(pivot: Vector3, rotation: CFrame): CFrame
	return CFrame.new(pivot) * rotation * CFrame.new(-pivot)
end

local function pitch(degrees: number): CFrame
	return CFrame.Angles(math.rad(degrees), 0, 0)
end

-- 0 up to 1 and back over `duration`, quick out and slower home.
local function kick(age: number, duration: number): number
	if age < 0 or age >= duration then
		return 0
	end
	return math.sin(math.pi * math.sqrt(age / duration))
end

local function emitter(
	parent: Instance,
	color: Color3,
	size: number,
	life: number,
	speed: number
): ParticleEmitter
	local particles = Instance.new("ParticleEmitter")
	particles.Color = ColorSequence.new(color)
	particles.Size = NumberSequence.new(size, 0)
	particles.Lifetime = NumberRange.new(life * 0.6, life)
	particles.Speed = NumberRange.new(speed * 0.5, speed)
	particles.SpreadAngle = Vector2.new(60, 60)
	particles.LightEmission = 1
	particles.Rate = 0
	particles.Parent = parent
	return particles
end

-- The Tool's parts may still be arriving; nil if this is not the built model.
function GillRig.new(tool: Tool, character: Model): Rig?
	local handle = tool:WaitForChild("Handle", 5)
	if handle == nil or not handle:IsA("BasePart") or tool:WaitForChild("RootPart", 5) == nil then
		return nil
	end

	local pieces: { [string]: Piece } = {}
	local names = table.clone(PIECES)
	table.move(SPINES, 1, #SPINES, #names + 1, names)
	for _, name in names do
		local part = tool:WaitForChild(name, 5)
		local weld = if part then part:FindFirstChild("Joint") else nil
		if part == nil or not part:IsA("BasePart") or weld == nil or not weld:IsA("Weld") then
			warn(`[GillRig] {tool.Name} has no usable {name}; run studio_setup again`)
			return nil
		end
		pieces[name] = {
			part = part,
			weld = weld,
			rest = weld.C0,
			size = part.Size,
			color = part.Color,
			transparency = part.Transparency,
		}
	end

	local hinges: { Vector3 } = {}
	for index, name in SPINES do
		local hinge = pieces[name].part:GetAttribute(HINGE)
		hinges[index] = if typeof(hinge) == "Vector3" then hinge else pieces[name].rest.Position
	end

	local root = pieces.RootPart
	local joints: { [string]: Joint } = {}
	for _, name in BONES do
		local bone = root.part:FindFirstChild(name, true)
		if bone == nil or not bone:IsA("Bone") then
			warn(`[GillRig] {tool.Name} has no bone {name}`)
			return nil
		end
		local offset = bone.CFrame
		local above = bone.Parent
		while above and above:IsA("Bone") do
			offset = above.CFrame * offset
			above = above.Parent
		end
		local resting = root.rest * offset
		joints[name] = { bone = bone, rotation = resting.Rotation, pivot = resting.Position }
	end

	local made: { Instance } = {}
	local effects = GILL.Effects
	local muzzle = handle:FindFirstChild("Muzzle") or handle
	local flash = emitter(muzzle, effects.Flash, 0.35, 0.2, 6)
	local sparkle = emitter(handle, effects.Sparkle, 0.25, 0.8, 7)
	sparkle.SpreadAngle = Vector2.new(180, 180)
	local bubbles = emitter(pieces.SideOrgan.part, effects.Bubble, 0.12, 0.7, 1)
	table.insert(made, flash)
	table.insert(made, sparkle)
	table.insert(made, bubbles)

	local sounds: { [string]: Sound } = {}
	for _, name in { "GillChomp", "GillGurgle", "GillChirp", "GillCheer" } do
		local id = Config.Sounds[name]
		if id and id ~= "rbxassetid://0" then
			local sound = Instance.new("Sound")
			sound.SoundId = id
			sound.Volume = effects.SoundVolume
			sound.RollOffMaxDistance = effects.SoundMaxDistance
			sound.Parent = handle
			sounds[name] = sound
			table.insert(made, sound)
		end
	end

	local firedAt, equippedAt, poppedAt = -math.huge, -math.huge, -math.huge
	local rare = false
	local empty = false
	local tired = 0 -- 0 lively to 1 drooped, eased
	local blinkAt = rng:NextNumber(IDLE.BlinkMin, IDLE.BlinkMax)
	local blinkStart = -math.huge
	local lookAt = 0
	local lookX, lookY, wantX, wantY = 0, 0, 0, 0
	local clock = 0

	local function play(name: string)
		local sound = sounds[name]
		if sound then
			sound:Play()
		end
	end

	local function place(piece: Piece, whole: CFrame, move: CFrame?)
		piece.weld.C0 = if move then whole * move * piece.rest else whole * piece.rest
	end

	local function bend(name: string, rotation: CFrame)
		local joint = joints[name]
		joint.bone.Transform = joint.rotation:Inverse() * rotation * joint.rotation
	end

	local function show(piece: Piece, transparency: number)
		if piece.part.Transparency ~= transparency then
			piece.part.Transparency = transparency
		end
	end

	-- Taking the gun off the hip.
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local animator = if humanoid then humanoid:FindFirstChildOfClass("Animator") else nil
	local arm = ArmSolver.arm(character, HANDS.StringArm, HANDS.WaitTime)
	local waist = ArmSolver.find(character, "UpperTorso", HANDS.WaistJoint, HANDS.WaitTime)
	local neck = ArmSolver.find(character, "Head", HANDS.NeckJoint, HANDS.WaitTime)
	local equip = if arm and waist then EquipMove.new(character, tool, GUN_ID, arm) else nil

	local rig = {} :: any
	rig.handle = handle

	function rig.fire(_: Rig, now: number)
		firedAt = now
		if equip then
			equip:hurry()
		end
		flash:Emit(FIRE.FlashCount)
		play("GillChomp")
	end

	function rig.equip(_: Rig, now: number)
		if equip and not equip.done then
			return -- it wakes as the hand closes on it
		end
		equippedAt = now
		play("GillChirp")
	end

	function rig.popped(_: Rig, now: number, isRare: boolean)
		-- A normal pop doesn't cut a celebration short.
		if not isRare and rare and now - poppedAt < GILL.Celebrate.Time then
			return
		end
		poppedAt = now
		rare = isRare
		if isRare then
			sparkle:Emit(GILL.Celebrate.Sparkles)
			play("GillCheer")
		end
	end

	-- `shots` is the charge left, nil for another player's gun. `idle` is off
	-- for distant guns.
	function rig.step(_: Rig, now: number, dt: number, shots: number?, idle: boolean)
		if idle then
			clock += dt
		end
		local t = clock

		if equip and not equip.done and waist then
			local throttled = animator ~= nil and animator.EvaluationThrottled
			if not throttled then
				local held = equip.holding
				equip:lean(now, waist, neck)
				equip:step(now, waist.c0 * waist.get() * waist.c1:Inverse())
				if equip.holding and not held then
					equippedAt = now
					play("GillChirp")
				end
			end
		end

		if shots then
			if not empty and shots < EMPTY.Below then
				empty = true
				bubbles.Rate = EMPTY.BubbleRate
				play("GillGurgle")
			elseif empty and shots >= EMPTY.Perk then
				empty = false
				bubbles.Rate = 0
				flash:Emit(EMPTY.PuffCount)
				equippedAt = now -- the same stretch, as a perk-up
				play("GillChirp")
			end
		end
		tired += ((if empty then 1 else 0) - tired) * math.min(dt * EMPTY.Blend, 1)

		local shot = kick(now - firedAt, FIRE.Time)
		local wake = kick(now - equippedAt, GILL.Equip.Time)
		local pop = if rare then GILL.Celebrate else GILL.Wiggle
		local popAge = now - poppedAt
		local joy = kick(popAge, pop.Time)
		local wave = if joy > 0
			then math.sin(popAge / pop.Time * pop.Waves * 2 * math.pi) * joy
			else 0
		local breath = math.sin(t * IDLE.BreathRate)
		local lively = 1 - tired

		local whole = (if equip then equip.offset else CFrame.identity)
			* CFrame.new(0, 0, shot * FIRE.Back)
			* pitch(shot * FIRE.Pitch)
			* CFrame.Angles(0, 0, math.rad(wave * pop.Roll + wake * GILL.Equip.Roll))

		-- Jaw: negative pitch opens it.
		local gasp = tired * EMPTY.Gasp * (0.5 + 0.5 * math.sin(now * EMPTY.GaspRate))
		local open = (breath + 1) * 0.5 * IDLE.JawBreath
			+ shot * FIRE.JawChomp
			+ wake * GILL.Equip.Stretch
			+ gasp
			+ math.abs(wave) * IDLE.JawBreath * 3
		local jaw = pitch(-open)
		bend("Jaw", jaw)

		for index, name in { "Tail1", "Tail2", "Tail3" } do
			local lag = index * IDLE.TailLag
			local sway = math.sin(t * IDLE.TailRate - lag) * IDLE.TailSway * lively
				+ wave * pop.Tail
			local curl = math.sin(t * IDLE.TailRate * 0.5 - lag) * IDLE.TailCurl * lively
				+ tired * EMPTY.TailDroop
				- shot * FIRE.TailWhip
				- wake * GILL.Equip.TailUnfurl / index
			bend(name, CFrame.Angles(math.rad(curl), math.rad(sway), 0))
		end

		local flap = math.sin(t * IDLE.FinRate) * IDLE.FinFlap * lively + shot * FIRE.FinFlare
		bend("Fin_L", CFrame.Angles(0, math.rad(flap), 0))
		bend("Fin_R", CFrame.Angles(0, math.rad(-flap), 0))

		for index, side in SIDES do
			local name = "Stalk_" .. side
			local joint = joints[name]
			local swing = pitch(
				math.sin(t * IDLE.StalkRate + index) * IDLE.StalkSway * lively
					+ shot * FIRE.StalkWhip
					- tired * EMPTY.StalkDroop
					+ wave * pop.Tail
			)
			bend(name, swing)
			local tip = pieces["AntennaTip_" .. side]
			place(tip, whole, turn(joint.pivot, swing))
		end

		if idle and t >= lookAt then
			lookAt = t + rng:NextNumber(IDLE.LookMin, IDLE.LookMax)
			wantX = rng:NextNumber(-IDLE.LookAngle, IDLE.LookAngle)
			wantY = rng:NextNumber(-IDLE.LookAngle, IDLE.LookAngle)
		end
		local settle = math.min(dt * IDLE.LookSpeed, 1)
		lookX += (wantX * lively - lookX) * settle
		lookY += (wantY * lively - lookY) * settle

		if idle and t >= blinkAt then
			blinkStart = t
			blinkAt = t + rng:NextNumber(IDLE.BlinkMin, IDLE.BlinkMax)
		end
		local lid = math.max(kick(t - blinkStart, IDLE.BlinkTime), tired * EMPTY.LidClosed)
		local popEyes = if rare then joy * GILL.Celebrate.EyePop else 0
		local eyeScale = 1 + wake * GILL.Equip.EyePop + popEyes

		for _, side in SIDES do
			local eye = pieces["Eye_" .. side]
			local center = eye.rest.Position
			local look = turn(center, CFrame.Angles(math.rad(lookX), math.rad(lookY), 0))
			local grow = turn(center, CFrame.new())
			eye.part.Size = eye.size * eyeScale
			place(eye, whole, grow)
			for _, name in { "Pupil_" .. side, "Glint_" .. side } do
				local piece = pieces[name]
				local out = (piece.rest.Position - center) * (eyeScale - 1)
				place(piece, whole, CFrame.new(out) * look)
			end
			local cover = pieces["Lid_" .. side]
			show(cover, if lid > 0.05 then 0 else 1)
			place(cover, whole, turn(center, pitch((1 - lid) * 90)))
		end

		place(
			pieces.Trigger,
			whole,
			turn(pieces.Trigger.rest.Position, pitch(-shot * FIRE.Trigger))
		)
		place(pieces.TeethLower, whole, turn(joints.Jaw.pivot, jaw))

		for index, name in { "EnergyRing1", "EnergyRing2" } do
			local ring = pieces[name]
			local pulse = kick(now - firedAt - (2 - index) * FIRE.RingDelay, FIRE.Time * 0.7)
			ring.part.Size = ring.size * (1 + pulse * 0.35)
			show(ring, ring.transparency + tired * 0.6)
			place(ring, whole, CFrame.new(0, 0, -pulse * FIRE.RingSlide))
		end

		local bristle = wake * GILL.Equip.SpineLift + joy * pop.SpineLift
		for index, name in SPINES do
			local ripple = (math.sin(t * IDLE.SpineRate - index * IDLE.SpineLag) + 1) * 0.5
			local jolt = kick(now - firedAt - (index - 1) * FIRE.SpineDelay, FIRE.SpineTime)
			local lift = ripple * IDLE.SpineLift * lively + jolt * FIRE.SpineLift + bristle
			place(pieces[name], whole, turn(hinges[index], pitch(-math.min(lift, GILL.SpineMax))))
		end

		-- The tank darkens from the top as the charge is used.
		local used = if shots then 1 - shots / Config.Weapons.Blaster.MaxCharge else 0
		for index = 1, 4 do
			local band = pieces["Drain" .. index]
			-- EmptyFx shrinks the sacs of a dry gun, so no bands then.
			local dark = not empty and used > (index - 0.5) / 4
			show(band, if dark then EMPTY.DrainTransparency else 1)
			place(band, whole)
		end

		for _, name in
			{
				"RootPart",
				"Barrel",
				"Collar",
				"Nozzle",
				"GlowCore",
				"Teeth",
				"Appendages",
				"DorsalPlates",
				"SideOrgan",
				"OrganShell",
			}
		do
			place(pieces[name], whole)
		end
	end

	local raised = 0 -- 0 the animation's arm, 1 pointing at the target
	local lastAim: Vector3? = nil

	-- Swings the whole arm at the shoulder so the barrel lies along `direction`
	-- (world, unit); nil lets it back down. Call after step.
	function rig.point(_: Rig, direction: Vector3?, dt: number)
		local goal = if direction then 1 else 0
		raised += (goal - raised) * (1 - math.exp(-dt / AIM.GunSmooth))
		lastAim = direction or lastAim
		local aim = lastAim
		local torso = character:FindFirstChild("UpperTorso")
		if
			raised < 1e-2
			or aim == nil
			or arm == nil
			or torso == nil
			or not torso:IsA("BasePart")
			or (equip and not equip.done)
			or (animator and animator.EvaluationThrottled)
		then
			return
		end
		local barrel = (ArmSolver.gripFrame(arm, torso.CFrame) * tool.Grip:Inverse()).LookVector
		local axis = barrel:Cross(aim)
		if axis.Magnitude < 1e-4 then
			return
		end
		local angle = math.min(barrel:Angle(aim), math.rad(AIM.GunMaxTurn)) * raised
		local socket = (torso.CFrame * arm.shoulder.c0).Rotation
		local swing = CFrame.fromAxisAngle(socket:VectorToObjectSpace(axis.Unit), angle)
		arm.shoulder.set(swing * arm.shoulder.get())
	end

	function rig.destroy(_: Rig)
		if equip then
			equip:destroy()
		end
		for _, piece in pieces do
			piece.weld.C0 = piece.rest
			piece.part.Size = piece.size
			piece.part.Color = piece.color
			piece.part.Transparency = piece.transparency
		end
		for _, joint in joints do
			joint.bone.Transform = CFrame.identity
		end
		for _, instance in made do
			instance:Destroy()
		end
	end

	return rig :: Rig
end

return GillRig
