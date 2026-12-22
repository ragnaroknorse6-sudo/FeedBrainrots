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

-- Where the grip is with the joints as they are posed now.
function ArmSolver.gripAt(arm: Arm, torso: CFrame): Vector3
	local at = torso
	at *= arm.shoulder.c0 * arm.shoulder.get() * arm.shoulder.c1:Inverse()
	at *= arm.elbow.c0 * arm.elbow.get() * arm.elbow.c1:Inverse()
	at *= arm.wrist.c0 * arm.wrist.get() * arm.wrist.c1:Inverse()
	return (at * arm.grip).Position
end

return ArmSolver
