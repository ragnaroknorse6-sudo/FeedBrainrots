--!strict
-- Poses a dropping character, R6 or R15, by writing joint Transforms in
-- PreSimulation (after the animator, so these win). The hands are put on a
-- chosen point with two-bone IK (one bone on R6). Joints are only read for
-- where they sit, so it works for Motor6D and AnimationConstraint rigs.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)

local POSE = Config.Drop.Pose

type Joint = { instance: Instance, c0: CFrame, c1: CFrame }

type Arm = {
	side: number,
	shoulder: Joint,
	elbow: Joint?,
	upper: Vector3, -- rest shoulder to elbow (or to the grip on R6)
	lower: Vector3, -- rest elbow to grip
	holder: BasePart, -- the part that holds: the hand, or the R6 arm
	grip: CFrame,
}

export type Pose = {
	arms: { Arm },
	-- `left` and `right` are where the hands go, from the torso's centre.
	apply: (
		self: Pose,
		left: Vector3,
		right: Vector3,
		hang: number,
		time: number,
		kickDegrees: number -- extra swing of both legs, forwards
	) -> (),
	grip: (self: Pose, side: number) -> CFrame,
}

local DropPose = {}

local function read(item: Instance): Joint?
	if item:IsA("Motor6D") then
		return { instance = item, c0 = item.C0, c1 = item.C1 }
	elseif item:IsA("AnimationConstraint") then
		local a, b = item.Attachment0, item.Attachment1
		if a and b then
			return { instance = item, c0 = a.CFrame, c1 = b.CFrame }
		end
	end
	return nil
end

local function setTransform(joint: Joint, transform: CFrame)
	(joint.instance :: any).Transform = transform
end

-- Turns the child part to `rotation`, seen from its parent part.
local function turn(joint: Joint, rotation: CFrame)
	setTransform(joint, joint.c0.Rotation:Inverse() * rotation * joint.c1.Rotation)
end

-- A frame whose X is `along` and whose XY plane holds `towards`.
local function frame(along: Vector3, towards: Vector3): CFrame
	local x = along.Unit
	local y = (towards - x * towards:Dot(x)).Unit
	return CFrame.fromMatrix(Vector3.zero, x, y, x:Cross(y))
end

local function aim(rest: Vector3, direction: Vector3, pole: Vector3): CFrame
	return frame(direction, pole) * frame(rest, Vector3.zAxis):Inverse()
end

local function solve(arm: Arm, target: Vector3)
	local reach = target - arm.shoulder.c0.Position
	local pole = Vector3.new(arm.side * POSE.ElbowOut, -POSE.ElbowDown, 1)
	local elbow = arm.elbow
	if elbow == nil then
		turn(arm.shoulder, aim(arm.upper, reach.Unit, pole))
		return
	end
	local a, b = arm.upper.Magnitude, arm.lower.Magnitude
	local distance = math.clamp(reach.Magnitude, math.abs(a - b) + 0.02, a + b - 0.02)
	local towards = reach.Unit
	local side = (pole - towards * pole:Dot(towards)).Unit
	local cos = math.clamp((a * a + distance * distance - b * b) / (2 * a * distance), -1, 1)
	local upper = towards * cos + side * math.sqrt(1 - cos * cos)
	local upperRotation = aim(arm.upper, upper, side)
	turn(arm.shoulder, upperRotation)
	local lower = towards * distance - upper * a
	turn(
		elbow,
		aim(
			arm.lower,
			upperRotation:VectorToObjectSpace(lower),
			upperRotation:VectorToObjectSpace(side)
		)
	)
end

local function part(character: Model, name: string): BasePart?
	local found = character:FindFirstChild(name)
	return if found and found:IsA("BasePart") then found else nil
end

function DropPose.new(character: Model): Pose?
	local joints: { [string]: Joint } = {}
	for _, item in character:GetDescendants() do
		local joint = read(item)
		if joint then
			-- "Left Shoulder" (R6) and "LeftShoulder" (R15) share a key.
			joints[(item.Name:gsub(" ", ""))] = joint
		end
	end
	local torso = part(character, "UpperTorso") or part(character, "Torso")
	if torso == nil then
		return nil
	end
	-- The hand targets are given from the middle of the whole torso.
	local centre = CFrame.new()
	local lowerTorso = part(character, "LowerTorso")
	if lowerTorso then
		local top = torso.Size.Y / 2
		local bottom = torso.CFrame:PointToObjectSpace(lowerTorso.Position).Y
			- lowerTorso.Size.Y / 2
		centre = CFrame.new(0, (top + bottom) / 2, 0)
	end

	local arms: { Arm } = {}
	for _, side in { -1, 1 } do
		local prefix = if side < 0 then "Left" else "Right"
		local shoulder = joints[prefix .. "Shoulder"]
		local elbow, wrist = joints[prefix .. "Elbow"], joints[prefix .. "Wrist"]
		local hand = part(character, prefix .. "Hand")
		local r6Arm = part(character, prefix .. " Arm")
		if shoulder == nil then
			return nil
		end
		if elbow and wrist and hand then
			table.insert(arms, {
				side = side,
				shoulder = shoulder,
				elbow = elbow,
				upper = elbow.c0.Position - shoulder.c1.Position,
				lower = wrist.c0.Position - wrist.c1.Position - elbow.c1.Position,
				holder = hand,
				grip = CFrame.new(),
			})
		elseif r6Arm then
			local grip = Vector3.new(0, POSE.R6GripY, 0)
			table.insert(arms, {
				side = side,
				shoulder = shoulder,
				elbow = nil,
				upper = grip - shoulder.c1.Position,
				lower = Vector3.zero,
				holder = r6Arm,
				grip = CFrame.new(grip),
			})
		else
			return nil
		end
	end

	-- Everything the arms and legs do not set is held still.
	local still: { Joint } = {}
	for name, joint in joints do
		if
			not (
				name:find("Shoulder")
				or name:find("Elbow")
				or name:find("Hip")
				or name:find("Knee")
			)
		then
			table.insert(still, joint)
		end
	end
	local hips = { joints.LeftHip, joints.RightHip }
	local knees = { joints.LeftKnee, joints.RightKnee }

	return {
		arms = arms,
		-- `hang` is 0 in free fall and 1 hanging under the canopy.
		apply = function(
			_self: Pose,
			left: Vector3,
			right: Vector3,
			hang: number,
			time: number,
			kickDegrees: number
		)
			for _, joint in still do
				setTransform(joint, CFrame.identity)
			end
			for _, arm in arms do
				solve(arm, centre * (if arm.side < 0 then left else right))
			end
			for index, side in { -1, 1 } do
				local swing = math.sin(time * POSE.SwingSpeed + index) * POSE.SwingDegrees * hang
				local kick = math.sin(time * POSE.FreeFlailSpeed * 0.5 + index * math.pi)
					* POSE.FreeKickDegrees
					* (1 - hang)
				local forward = POSE.HipForward * hang
					- POSE.HipBack * (1 - hang)
					+ swing
					+ kick
					+ kickDegrees
				local hip, knee = hips[index], knees[index]
				if hip then
					local out = math.rad(POSE.LegSpread) * side
					turn(hip, CFrame.Angles(math.rad(forward), 0, out))
				end
				if knee then
					local bend = POSE.FreeKnee + (POSE.Knee - POSE.FreeKnee) * hang
					turn(knee, CFrame.Angles(math.rad(-bend), 0, 0))
				end
			end
		end,
		grip = function(_self: Pose, side: number): CFrame
			local arm = arms[if side < 0 then 1 else 2]
			return arm.holder.CFrame * arm.grip
		end,
	}
end

return DropPose
