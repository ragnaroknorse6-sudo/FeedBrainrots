--!strict
-- The diving boards: they bend under anyone standing and spring on landings and
-- jumps. Bounce as long as you like, each jump a little higher; the dive starts
-- at the top of the first jump that can't come back down on the board. More
-- bounces earn a bigger trick (Config.Waterpark.Dive.Tricks). Every client
-- works this out for every player, so nothing is sent.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local PARK = require(ReplicatedStorage.Shared.Config).Waterpark
local DIVE = PARK.Dive
local WATER = PARK.Origin.Y + PARK.WaterHeight

type Board = {
	body: BasePart, -- the unseen collider, which stays still
	looks: { [BasePart]: CFrame }, -- visible parts and where they rest
	pivot: Vector3,
	along: Vector3, -- level, from the pivot to the tip
	length: number, -- pivot to tip
	top: number,
	angle: number, -- degrees the tip is down
	speed: number,
	load: number,
}

type Joint = { instance: any, c0: CFrame, c1: CFrame }

type Trick = typeof(DIVE.Tricks[1])

type Diver = {
	board: Board?, -- stood on last step
	stoodAt: number, -- when they last landed on it
	bounces: number, -- jumps in a row from a board
	airborne: boolean, -- left a board and not landed yet
	joints: { [string]: Joint }?, -- set while diving
	trick: Trick?,
	since: number, -- when the dive began
	length: number, -- seconds it has before the water
}

local DiveController = {}

local ground = RaycastParams.new()
ground.RespectCanCollide = true
ground.IgnoreWater = true

local boards: { Board } = {}
local divers: { [Model]: Diver } = setmetatable({}, { __mode = "k" }) :: any

local function build(island: Instance, name: string)
	local body = island:FindFirstChild(`{name}_BOARD_COL`, true)
	local mount = island:FindFirstChild(`{name}_BOARD_MOUNT__Palette`, true)
	if not body or not body:IsA("BasePart") or not mount or not mount:IsA("BasePart") then
		return
	end
	local back = (mount.Position - body.Position) * Vector3.new(1, 0, 1)
	local along = -back.Unit
	local pivot = body.Position - along * DIVE.PivotFromMiddle
	local looks: { [BasePart]: CFrame } = {}
	for _, item in (body.Parent :: Instance):GetChildren() do
		if item:IsA("BasePart") and item ~= body then
			looks[item] = item.CFrame
		end
	end
	table.insert(boards, {
		body = body,
		looks = looks,
		pivot = pivot,
		along = along,
		length = DIVE.PivotFromMiddle * 2,
		top = body.Position.Y + body.Size.Y / 2,
		angle = 0,
		speed = 0,
		load = 0,
	})
end

-- The board under `root`, and how far out along it (0 to 1).
local function boardUnder(root: BasePart, hip: number): (Board?, number)
	local feet = root.Position.Y - hip - root.Size.Y / 2
	for _, board in boards do
		local offset = (root.Position - board.pivot) * Vector3.new(1, 0, 1)
		local out = offset:Dot(board.along)
		local side = (offset - board.along * out).Magnitude
		if
			math.abs(feet - board.top) < 1
			and out > 0
			and out < board.length + 0.5
			and side < 2.2
		then
			return board, math.min(out / board.length, 1)
		end
	end
	return nil, 0
end

-- Solid ground just under the feet. The fall speed can't tell: it is zero at
-- the top of the jump too.
local function grounded(character: Model, root: BasePart, hip: number): boolean
	ground.FilterDescendantsInstances = { character }
	local down = Vector3.yAxis * -(hip + root.Size.Y / 2 + 0.6)
	return Workspace:Raycast(root.Position, down, ground) ~= nil
end

-- Still over a board: a hop on the spot, not a dive yet.
local function overBoard(position: Vector3): boolean
	for _, board in boards do
		local offset = (position - board.pivot) * Vector3.new(1, 0, 1)
		local out = offset:Dot(board.along)
		local side = (offset - board.along * out).Magnitude
		if position.Y > board.top and out > 0 and out < board.length and side < 2.2 then
			return true
		end
	end
	return false
end

local function jointsOf(character: Model): { [string]: Joint }
	local joints: { [string]: Joint } = {}
	for _, item in character:GetDescendants() do
		if item:IsA("Motor6D") then
			joints[item.Name] = { instance = item, c0 = item.C0, c1 = item.C1 }
		elseif item:IsA("AnimationConstraint") then
			local a, b = item.Attachment0, item.Attachment1
			if a and b then
				joints[item.Name] = { instance = item, c0 = a.CFrame, c1 = b.CFrame }
			end
		end
	end
	return joints
end

local function turn(joint: Joint?, rotation: CFrame)
	if joint then
		joint.instance.Transform = joint.c0.Rotation:Inverse() * rotation * joint.c1.Rotation
	end
end

local function ease(x: number): number
	x = math.clamp(x, 0, 1)
	return x * x * (3 - 2 * x)
end

local STRAIGHT = { "Waist", "Neck", "LeftElbow", "RightElbow", "LeftAnkle", "RightAnkle" }

-- Turns the body over by the trick's degrees in the time the fall takes,
-- tucked up while it spins and stretched out to enter the water.
local function pose(diver: Diver)
	local joints = diver.joints :: { [string]: Joint }
	local trick = diver.trick :: Trick
	local progress = math.clamp((os.clock() - diver.since) / diver.length, 0, 1)
	local tuck = 0
	if trick.tuck then
		tuck = ease(progress / DIVE.TuckIn) * ease((DIVE.OpenBy - progress) / DIVE.TuckIn)
	end
	-- Positive degrees are forwards, head first.
	turn(joints.Root, CFrame.Angles(-math.rad(trick.degrees) * ease(progress), 0, 0))
	local arm = DIVE.ArmDegrees + (DIVE.TuckArm - DIVE.ArmDegrees) * tuck
	local reach = CFrame.Angles(math.rad(arm), 0, 0)
	turn(joints.LeftShoulder, reach)
	turn(joints.RightShoulder, reach)
	local hip = CFrame.Angles(math.rad(DIVE.TuckHip * tuck), 0, 0)
	local knee = CFrame.Angles(-math.rad(DIVE.TuckKnee * tuck), 0, 0)
	turn(joints.LeftHip, hip)
	turn(joints.RightHip, hip)
	turn(joints.LeftKnee, knee)
	turn(joints.RightKnee, knee)
	for _, name in STRAIGHT do
		turn(joints[name], CFrame.identity)
	end
end

-- Seconds from here to the water.
local function fallTime(root: BasePart): number
	local speed = root.AssemblyLinearVelocity.Y
	local height = math.max(root.Position.Y - WATER - 1, 1)
	local gravity = Workspace.Gravity
	return (speed + math.sqrt(speed * speed + 2 * gravity * height)) / gravity
end

local function startDive(diver: Diver, character: Model, root: BasePart)
	local trick = DIVE.Tricks[math.clamp(diver.bounces, 1, #DIVE.Tricks)]
	diver.joints = jointsOf(character)
	diver.trick = trick
	diver.since = os.clock()
	diver.length = math.max(fallTime(root), DIVE.MinSeconds)
	diver.airborne = false
end

local function reset(diver: Diver)
	diver.airborne = false
	diver.joints = nil
	diver.bounces = 0
end

local function step(dt: number)
	for _, board in boards do
		board.load = 0
	end
	for _, player in Players:GetPlayers() do
		local character = player.Character
		local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
		local root = if humanoid then humanoid.RootPart else nil
		if not character or not humanoid or not root then
			continue
		end
		local diver = divers[character]
		if diver == nil then
			diver = {
				board = nil,
				stoodAt = 0,
				bounces = 0,
				airborne = false,
				joints = nil,
				trick = nil,
				since = 0,
				length = 1,
			}
			divers[character] = diver
		end
		local board, out = boardUnder(root, humanoid.HipHeight)
		local rising = root.AssemblyLinearVelocity.Y
		if board then
			board.load = math.max(board.load, out)
			if diver.board == nil then
				board.speed += DIVE.LandKick * out
				diver.stoodAt = os.clock()
			elseif os.clock() - diver.stoodAt > DIVE.RestSeconds then
				diver.bounces = 0
			end
			diver.airborne = false
			diver.joints = nil
		elseif diver.board then
			-- Jumped or stepped off.
			diver.airborne = true
			if rising > 10 then
				diver.bounces += 1
				diver.board.speed -= DIVE.LandKick
				if player == Players.LocalPlayer then
					local boost = DIVE.BounceBoost * math.min(diver.bounces, DIVE.MaxBoosts)
					root.AssemblyLinearVelocity += Vector3.yAxis * boost
				end
			end
		end
		diver.board = board
		if diver.joints then
			if root.Position.Y < WATER + 1 or grounded(character, root, humanoid.HipHeight) then
				reset(diver)
			elseif humanoid.Health > 0 then
				pose(diver)
			end
		elseif diver.airborne then
			if root.Position.Y < WATER + 1 then
				reset(diver)
			elseif not overBoard(root.Position) and rising <= 0 then
				-- At the top, with nothing left to land on.
				if grounded(character, root, humanoid.HipHeight + DIVE.MinDrop) then
					reset(diver)
				else
					startDive(diver, character, root)
				end
			end
		elseif board == nil and grounded(character, root, humanoid.HipHeight) then
			diver.bounces = 0
		end
	end
	for _, board in boards do
		local goal = DIVE.StandDip * board.load
		board.speed += ((goal - board.angle) * DIVE.Stiffness - board.speed * DIVE.Damping) * dt
		board.angle += board.speed * dt
		if math.abs(board.angle) > 0.01 or math.abs(board.speed) > 0.1 then
			local axis = board.along:Cross(Vector3.yAxis)
			local bend = CFrame.new(board.pivot)
				* CFrame.fromAxisAngle(axis, -math.rad(board.angle))
				* CFrame.new(-board.pivot)
			for part, rest in board.looks do
				part.CFrame = bend * rest
			end
		end
	end
end

function DiveController.start()
	local island = Workspace:WaitForChild(PARK.Folder, PARK.WaitSeconds)
	if island == nil then
		return
	end
	for _, name in DIVE.BoardNames do
		island:WaitForChild(`WATERPARK_ISLAND_WATER_ACTIVITIES`, PARK.WaitSeconds)
		build(island, name)
	end
	-- After the animator, so the dive pose wins.
	RunService.PreSimulation:Connect(step)
end

return DiveController
