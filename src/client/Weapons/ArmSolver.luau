--!strict
-- Exact two-bone reach for one R15 arm. Call it after the Animator has posed
-- the character (PreSimulation): it replaces the arm's pose for that frame.
--
-- Everything is a CFrame in one shared space, the caller's choice.
-- Works with Motor6D joints and the AnimationConstraint joints that replace
-- them in the Avatar Joint Upgrade.

export type Joint = {
	c0: CFrame, -- on the parent part
	c1: CFrame, -- on the child part
	get: () -> CFrame,
	set: (transform: CFrame) -> (),
}

export type Arm = {
	shoulder: Joint,
	elbow: Joint,
	wrist: Joint,
	grip: CFrame, -- the grip attachment, on the hand
}

export type Pose = { shoulder: CFrame, elbow: CFrame, wrist: CFrame }

local ArmSolver = {}

local EPSILON = 1e-4

function ArmSolver.joint(item: Instance?): Joint?
	if item == nil then
		return nil
	end
	if item:IsA("Motor6D") then
		return {
			c0 = item.C0,
			c1 = item.C1,
			get = function()
				return item.Transform
			end,
			set = function(transform: CFrame)
				item.Transform = transform
			end,
		}
	elseif item:IsA("AnimationConstraint") then
		local a0, a1 = item.Attachment0, item.Attachment1
		if a0 and a1 then
			return {
				c0 = a0.CFrame,
				c1 = a1.CFrame,
				get = function()
					return item.Transform
				end,
				set = function(transform: CFrame)
					item.Transform = transform
				end,
			}
		end
	end
	return nil
end

-- The joint called `name` in a character's part, waiting up to `wait` seconds
-- for a fresh character's parts to arrive.
function ArmSolver.find(character: Model, part: string, name: string, wait: number): Joint?
	local parent = character:WaitForChild(part, wait)
	return ArmSolver.joint(if parent then parent:WaitForChild(name, wait) else nil)
end

-- `names`: Upper, Lower, Hand (parts), Shoulder, Elbow, Wrist (joints), Grip.
function ArmSolver.arm(character: Model, names: { [string]: string }, wait: number): Arm?
	local shoulder = ArmSolver.find(character, names.Upper, names.Shoulder, wait)
	local elbow = ArmSolver.find(character, names.Lower, names.Elbow, wait)
	local wrist = ArmSolver.find(character, names.Hand, names.Wrist, wait)
	local hand = character:FindFirstChild(names.Hand)
	local grip = if hand then hand:WaitForChild(names.Grip, wait) else nil
	if shoulder and elbow and wrist and grip and grip:IsA("Attachment") then
		return { shoulder = shoulder, elbow = elbow, wrist = wrist, grip = grip.CFrame }
	end
	return nil
end

-- A part's rotation that lays `bone` (in the part's space) along `along`, with
-- the part's X axis, the elbow's hinge, on `hinge`.
local function lay(bone: Vector3, along: Vector3, hinge: Vector3): CFrame
	local down = bone.Unit
	local side = (Vector3.xAxis - down * down.X).Unit
	local from = CFrame.fromMatrix(Vector3.zero, side, -down)
	return CFrame.fromMatrix(Vector3.zero, hinge, -along) * from:Inverse()
end

-- `tip` is the end of the forearm bone, in the forearm's space.
-- Returns the forearm's frame.
local function reach(arm: Arm, torso: CFrame, target: Vector3, pole: Vector3, tip: Vector3): CFrame
	local shoulder, elbow = arm.shoulder, arm.elbow
	local socket = torso * shoulder.c0
	local from = socket.Position
	local upperBone = elbow.c0.Position - shoulder.c1.Position
	local lowerBone = tip - elbow.c1.Position
	local a, b = upperBone.Magnitude, lowerBone.Magnitude

	local offset = target - from
	local forward = if offset.Magnitude > EPSILON then offset.Unit else -Vector3.yAxis
	-- Out of reach: point straight at it. Too close: fold as far as it goes.
	local length = math.clamp(offset.Magnitude, math.abs(a - b) + EPSILON, a + b - EPSILON)
	local bend = pole - forward * pole:Dot(forward)
	if bend.Magnitude < EPSILON then
		bend = forward:Cross(Vector3.xAxis)
	end
	bend = bend.Unit

	local cos = math.clamp((a * a + length * length - b * b) / (2 * a * length), -1, 1)
	local joint = from + forward * (a * cos) + bend * (a * math.sqrt(1 - cos * cos))
	local hand = from + forward * length
	local hinge = bend:Cross(forward)

	local upperTurn = lay(upperBone, (joint - from).Unit, hinge)
	local upper = CFrame.new(from) * upperTurn * CFrame.new(-shoulder.c1.Position)
	local lowerTurn = lay(lowerBone, (hand - joint).Unit, hinge)
	local lower = CFrame.new(joint) * lowerTurn * CFrame.new(-elbow.c1.Position)

	shoulder.set(socket:Inverse() * upper * shoulder.c1)
	elbow.set((upper * elbow.c0):Inverse() * lower * elbow.c1)
	return lower
end

-- Where the shoulder must be to hold the grip on `target` with the arm out
-- along `along` (a unit vector), `stretch` of its full length.
function ArmSolver.shoulderFor(arm: Arm, target: CFrame, along: Vector3, stretch: number): Vector3
	local shoulder, elbow, wrist = arm.shoulder, arm.elbow, arm.wrist
	local length = (elbow.c0.Position - shoulder.c1.Position).Magnitude
		+ (wrist.c0.Position - elbow.c1.Position).Magnitude
	return (target * arm.grip:Inverse() * wrist.c1).Position - along * length * stretch
end

-- Puts the grip on `target`, position and rotation; the wrist takes up the turn.
function ArmSolver.hold(arm: Arm, torso: CFrame, target: CFrame, pole: Vector3)
	local wrist = arm.wrist
	local hand = target * arm.grip:Inverse()
	local lower = reach(arm, torso, (hand * wrist.c1).Position, pole, wrist.c0.Position)
	-- Keep the hand on the end of the arm even when the target is out of reach.
	wrist.set((lower * wrist.c0):Inverse().Rotation * (hand * wrist.c1).Rotation)
end

-- Puts the grip at `target` with a straight wrist.
function ArmSolver.touch(arm: Arm, torso: CFrame, target: Vector3, pole: Vector3)
	local wrist = arm.wrist
	reach(arm, torso, target, pole, (wrist.c0 * wrist.c1:Inverse() * arm.grip).Position)
	wrist.set(CFrame.identity)
end

-- The arm's joints as they are now, and a mix of two such poses.
function ArmSolver.read(arm: Arm): Pose
	return { shoulder = arm.shoulder.get(), elbow = arm.elbow.get(), wrist = arm.wrist.get() }
end

function ArmSolver.blend(arm: Arm, from: Pose, to: Pose, share: number)
	arm.shoulder.set(from.shoulder:Lerp(to.shoulder, share))
	arm.elbow.set(from.elbow:Lerp(to.elbow, share))
	arm.wrist.set(from.wrist:Lerp(to.wrist, share))
end

-- The grip's frame with the joints as they are posed now.
function ArmSolver.gripFrame(arm: Arm, torso: CFrame): CFrame
	local at = torso
	at *= arm.shoulder.c0 * arm.shoulder.get() * arm.shoulder.c1:Inverse()
	at *= arm.elbow.c0 * arm.elbow.get() * arm.elbow.c1:Inverse()
	at *= arm.wrist.c0 * arm.wrist.get() * arm.wrist.c1:Inverse()
	return at * arm.grip
end

function ArmSolver.gripAt(arm: Arm, torso: CFrame): Vector3
	return ArmSolver.gripFrame(arm, torso).Position
end

return ArmSolver
