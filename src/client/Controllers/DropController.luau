--!strict
-- Launch pad flight (client). The local player who jumps on a pad is shot the
-- way they face and flown here (this client owns the character, so it
-- replicates). Every flying character is posed (Chute/DropPose): face down in
-- free fall, hanging with handles (Chute/Toggles) once its canopy
-- (Chute/CanopyAnimator) is open. Others' steering is read from how fast their
-- character turns. Server: DropService.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local LaunchPads = require(ReplicatedStorage.Shared.Util.LaunchPads)
local CanopyAnimator = require(script.Parent.Parent.Chute.CanopyAnimator)
local DropInput = require(script.Parent.Parent.Chute.DropInput)
local DropPose = require(script.Parent.Parent.Chute.DropPose)
local PadSpring = require(script.Parent.Parent.Chute.PadSpring)
local Toggles = require(script.Parent.Parent.Chute.Toggles)
local LockBarrierController = require(script.Parent.LockBarrierController)

local DROP = Config.Drop
local CARRY = Config.Carry
local CHUTE = DROP.Chute
local STEER = DROP.Steer
local POSE = DROP.Pose
local FLIGHT = DROP.Flight
local LAUNCH = DROP.Launch
local JERK = DROP.Jerk

local DropController = {}

local input: DropInput.DropInput? = nil
local flying: { [Model]: boolean } = {}
local landedAt = -math.huge -- when the local player last landed

-- Turns the camera with the parachute, about the point it looks at.
local function turnCamera(radians: number)
	local camera = Workspace.CurrentCamera
	if camera then
		local focus = camera.Focus.Position
		local spin = CFrame.new(focus) * CFrame.Angles(0, radians, 0) * CFrame.new(-focus)
		camera.CFrame = spin * camera.CFrame
	end
end

-- Pulls the local camera back far enough to see the canopy. Returns the
-- function that gives the player their own zoom back.
local function widenCamera(humanoid: Humanoid): () -> ()
	local player = Players.LocalPlayer
	local camera = Workspace.CurrentCamera
	if camera == nil then
		return function() end
	end
	local minZoom, maxZoom = player.CameraMinZoomDistance, player.CameraMaxZoomDistance
	local distance = (camera.CFrame.Position - camera.Focus.Position).Magnitude
	player.CameraMaxZoomDistance = math.max(maxZoom, DROP.CameraZoom)
	player.CameraMinZoomDistance = DROP.CameraZoom
	humanoid.CameraOffset = Vector3.yAxis * DROP.CameraLift
	return function()
		humanoid.CameraOffset = Vector3.zero
		-- Holding both limits at the old distance zooms the camera back to it.
		local back = math.clamp(distance, minZoom, maxZoom)
		player.CameraMinZoomDistance = minZoom
		player.CameraMaxZoomDistance = back
		task.delay(DROP.CameraRestoreSeconds, function()
			player.CameraMaxZoomDistance = maxZoom
		end)
	end
end

-- How far the canopy is open, `since` seconds after it was pulled. Snaps a
-- little past full and settles back.
local function inflation(since: number): number
	if since <= 0 then
		return 0
	end
	local k = math.min(since / CHUTE.InflateSeconds, 1) - 1
	local snap = CHUTE.InflateOvershoot
	return 1 + (snap + 1) * k * k * k + snap * k * k
end

-- Root height above the ground when standing.
local function standHeight(humanoid: Humanoid, root: BasePart): number
	if humanoid.RigType == Enum.HumanoidRigType.R6 then
		return root.Size.Y * 1.5
	end
	return humanoid.HipHeight + root.Size.Y / 2
end

-- The opening jolt, `since` seconds after the canopy was pulled: 0 at rest,
-- near 1 at the first and hardest swing.
local function jerk(since: number): number
	if since >= JERK.Seconds then
		return 0
	end
	local fade = 1 - since / JERK.Seconds
	return math.sin(since * JERK.Frequency) * math.exp(-since * JERK.Damping) * fade * 2
end

-- How far a flight can really move from `from` when it wants to move `step`,
-- sliding along whatever it meets. Every slide is swept again: a slide off one
-- rock face can lead straight into the next, and a sweep that starts inside a
-- surface no longer sees it, so the flight would sink into the island.
-- The second value is true if it met a ceiling, the third if it met a floor.
local function sweep(
	from: Vector3,
	step: Vector3,
	params: RaycastParams
): (Vector3, boolean, boolean)
	local moved = Vector3.zero
	local ceiling, floor = false, false
	for _ = 1, FLIGHT.SlideSteps do
		local length = step.Magnitude
		if length < 1e-4 then
			break
		end
		local hit = Workspace:Spherecast(from + moved, FLIGHT.WallRadius, step, params)
		if hit == nil then
			moved += step
			break
		end
		-- Up to just short of the surface, then what is left, along it.
		local travel = step.Unit * math.max(hit.Distance - FLIGHT.SkinStuds, 0)
		moved += travel
		step -= travel
		step -= hit.Normal * math.min(step:Dot(hit.Normal), 0)
		ceiling = ceiling or hit.Normal.Y < 0
		floor = floor or hit.Normal.Y >= FLIGHT.FloorNormalY
	end
	return moved, ceiling, floor
end

-- Casts cannot see a surface from behind, so a flight that ends up inside an
-- island (it streamed in around the player) would sink through it. If `at` is
-- inside something solid, returns the ground on top of it.
local probe: Part? = nil
local function groundAbove(at: Vector3, params: RaycastParams): RaycastResult?
	local part: Part = probe or Instance.new("Part")
	if probe == nil then
		part.Anchored, part.CanCollide, part.CanTouch, part.CanQuery = true, false, false, false
		part.Size = Vector3.one * FLIGHT.StuckProbe
		probe = part
	end
	part.CFrame = CFrame.new(at)
	local overlap = OverlapParams.new()
	overlap.FilterType = params.FilterType
	overlap.FilterDescendantsInstances = params.FilterDescendantsInstances
	overlap.RespectCanCollide = true
	local solid = Workspace:GetPartsInPart(part, overlap)[1]
	if solid == nil then
		return nil
	end
	-- The whole island, not only the rock: its grass lies on top.
	local whole = RaycastParams.new()
	whole.FilterType = Enum.RaycastFilterType.Include
	whole.FilterDescendantsInstances =
		{ if solid.Parent == Workspace then solid else solid.Parent :: Instance, Workspace.Terrain }
	whole.RespectCanCollide = true
	local lift = Vector3.yAxis * FLIGHT.StuckLift
	return Workspace:Raycast(at + lift, -lift, whole)
end

-- Moves `value` towards `target`, `response` per second.
local function ease(value: number, target: number, response: number, dt: number): number
	return value + (target - value) * math.min(dt * response, 1)
end

local function fly(player: Player, character: Model, pad: Model?)
	local rootPart = character:FindFirstChild("HumanoidRootPart")
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if flying[character] or rootPart == nil or not rootPart:IsA("BasePart") or humanoid == nil then
		return
	end
	local root: BasePart = rootPart
	flying[character] = true

	local mine = player == Players.LocalPlayer
	local pose = DropPose.new(character)
	if pose == nil then
		warn(`[DropController] unknown rig on {character.Name}: no flight pose`)
	end

	local elapsed = 0
	local open = false
	local changed = 0 -- `elapsed` when the canopy was last opened or closed
	local amount, amountAtChange = 0, 0
	local hang = 0
	local jolt = 0 -- see jerk()
	local turnInput, throttle = 0, 0
	local dive = 0 -- 0 to 1, how far into a nose dive (forward held)
	local pullLeft, pullRight, bank = 0, 0, 0
	local lastYaw: number? = nil
	local stalled, sinceStuckCheck = 0, 0
	local confirmed = false -- the server has marked this flight

	-- The local flight: the way the player faced, up and forward.
	local look = root.CFrame.LookVector
	local heading = math.atan2(-look.X, -look.Z)
	local position = root.Position
	local speed, rise = LAUNCH.ForwardSpeed, LAUNCH.UpSpeed

	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = { character }
	params.RespectCanCollide = true

	-- The pad's spring squashes under the player, then throws them.
	local windup = 0
	if pad then
		PadSpring.play(pad)
		windup = DROP.Spring.SquashSeconds
	end

	local parachute: Instance? = nil
	local canopy: CanopyAnimator.Canopy? = nil
	local toggles: Toggles.Toggles? = nil

	local connections: { RBXScriptConnection } = {}
	local restoreCamera: (() -> ())? = nil

	local function setOpen(wanted: boolean)
		open, changed, amountAtChange = wanted, elapsed, amount
	end

	if mine then
		local controls = input or DropInput.new()
		input = controls
		controls:setEnabled(true)
		humanoid.PlatformStand = true
		-- No jumping in the air, and it hides Roblox's touch jump button.
		humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)
		restoreCamera = widenCamera(humanoid)
		table.insert(
			connections,
			controls.toggled:Connect(function()
				if elapsed >= FLIGHT.ToggleDelay then
					setOpen(not open)
					Net.send("Flight", if open then "open" else "close")
				end
			end)
		)
		Net.send("Flight", "launch")
	end

	-- The handles follow the hands, after the joints have moved.
	if pose then
		local function grip(side: number): CFrame
			return pose:grip(side)
		end
		table.insert(
			connections,
			RunService.PreRender:Connect(function()
				if toggles then
					toggles:update(open, grip, root.CFrame.Rotation)
				end
			end)
		)
	end

	-- Puts away the handles and hands back the camera and controls, once.
	local function finish()
		for _, connection in connections do
			connection:Disconnect()
		end
		table.clear(connections)
		flying[character] = nil
		if toggles then
			toggles:destroy()
			toggles = nil
		end
		if mine then
			landedAt = os.clock()
			if input then
				input:setEnabled(false)
			end
			if restoreCamera then
				restoreCamera()
			end
			humanoid.PlatformStand = false
			humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
			if character.Parent then
				Net.send("Flight", "land")
			end
		end
		-- The server destroys the backpack after the canopy has folded.
		local folding, from, left = canopy, amount, CHUTE.FoldSeconds
		if folding then
			local fold: RBXScriptConnection
			fold = RunService.PreSimulation:Connect(function(dt: number)
				left -= dt
				folding:update(from * math.max(left / CHUTE.FoldSeconds, 0), os.clock(), 0, 0)
				if left <= 0 then
					fold:Disconnect()
				end
			end)
		end
	end

	-- Moves the local character one step. Returns true once it has landed.
	local function move(dt: number): boolean
		if pad and elapsed < windup then
			local sunk = position + Vector3.yAxis * PadSpring.lift(pad, elapsed)
			root.CFrame = CFrame.new(sunk) * CFrame.Angles(0, heading, 0)
			root.AssemblyLinearVelocity = Vector3.zero
			return false
		end
		if input then
			turnInput, throttle = input:read()
		end
		local turning = if math.abs(turnInput) > STEER.Deadzone then turnInput else 0
		local turnRate = if open then FLIGHT.TurnDegrees else FLIGHT.FreeFallTurnDegrees
		local turned = -turning * math.rad(turnRate) * dt
		heading += turned
		turnCamera(turned)

		-- A carried item slows the flight and drags the canopy down.
		local carrying = character:GetAttribute(CARRY.Attribute) ~= nil
		local base = if open then FLIGHT.CruiseSpeed else FLIGHT.FreeFallSpeed
		if carrying then
			base *= CARRY.SpeedFactor
		end
		local sink = FLIGHT.SinkSpeed * (if carrying then CARRY.SinkFactor else 1)
		-- Forward held: nose dive, faster down with the canopy open or shut.
		local DIVE = FLIGHT.Dive
		-- Only once the climb is over: players run onto the pad holding forward,
		-- and that must not cut the launch short.
		local wantsDive = if throttle > 0 and rise <= DIVE.ActivateRise then throttle else 0
		dive = ease(
			dive,
			wantsDive,
			if wantsDive > dive then DIVE.Response else DIVE.ReleaseResponse,
			dt
		)
		-- Back held: a long glide, sinking less and going further. It waits for
		-- a dive to fade, so the two speeds never stack.
		local glide = math.max(-throttle, 0)
		local pace = if throttle > 0
			then 1 + throttle * (FLIGHT.Boost - 1)
			else 1 + glide * (FLIGHT.Glide - 1) * (1 - dive)
		speed = ease(speed, base * pace * (1 + DIVE.ForwardExtra * dive), FLIGHT.SpeedResponse, dt)
		local sinkScale = 1 - glide * (1 - DIVE.GlideSinkFactor)
		local fastest = if open
			then sink * sinkScale + DIVE.OpenExtra * dive
			else FLIGHT.FreeFallMaxFall * sinkScale + DIVE.FreeFallExtra * dive
		if dive > DIVE.MinToPlunge then
			-- A dive turns the climb into a plunge, whatever the speed now.
			rise = ease(rise, -fastest, DIVE.PlungeResponse * dive, dt)
		elseif rise < -fastest then
			-- Over the limit (opening the canopy, or easing out of a dive).
			rise = ease(rise, -fastest, if open then FLIGHT.OpenResponse else DIVE.Response, dt)
		else
			rise = math.max(rise - (FLIGHT.Gravity + DIVE.Pull * dive) * dt, -fastest)
		end

		local wanted = Vector3.new(-math.sin(heading) * speed, rise, -math.cos(heading) * speed)
			* dt
		local step, blocked, floored = sweep(position, wanted, params)
		if blocked then
			rise = math.min(rise, 0)
		end
		-- A locked base's shield: slide down its outside, still flying.
		local held, shield = LockBarrierController.hold(position + step, dt)
		step = held - position

		if rise <= 0 then
			local stand = standHeight(humanoid, root)
			sinceStuckCheck += dt
			if sinceStuckCheck >= FLIGHT.StuckCheckSeconds then
				sinceStuckCheck = 0
				local top = groundAbove(position, params)
				if top then
					position = top.Position + Vector3.yAxis * stand
					root.CFrame = CFrame.new(position) * CFrame.Angles(0, heading, 0)
					root.AssemblyLinearVelocity = Vector3.zero
					return true
				end
			end
			local reach = Vector3.yAxis * -(stand + math.max(-step.Y, 0))
			local ground =
				Workspace:Raycast(position + Vector3.new(step.X, 0, step.Z), reach, params)
			if ground and ground.Normal.Y >= FLIGHT.FloorNormalY then
				position = ground.Position + Vector3.yAxis * stand
				root.CFrame = CFrame.new(position) * CFrame.Angles(0, heading, 0)
				root.AssemblyLinearVelocity = Vector3.zero
				return true
			end
			-- Touched down beside the centre (a ledge, a rock), or wedged: let go
			-- here and stand up; walking physics settles the player.
			stalled = if shield == nil and step.Y > wanted.Y * FLIGHT.StallShare
				then stalled + dt
				else 0
			if floored or stalled >= FLIGHT.StallSeconds then
				position += step
				if floored then -- the sweep's ball is lower than standing height
					position += Vector3.yAxis * math.max(stand - FLIGHT.WallRadius, 0)
				end
				root.CFrame = CFrame.new(position) * CFrame.Angles(0, heading, 0)
				root.AssemblyLinearVelocity = Vector3.zero
				return true
			end
		end

		position += step
		local tumble = math.clamp((elapsed - windup) / FLIGHT.TumbleSeconds, 0, 1)
		local pitch = -math.rad(FLIGHT.BellyPitchDegrees) * tumble * (1 - hang)
			- math.rad(FLIGHT.Dive.PitchDegrees) * dive
		-- The tug is only drawn: landing still uses `position`.
		local tug = Vector3.yAxis * (math.max(jolt, 0) * JERK.BobStuds)
		root.CFrame = CFrame.new(position + tug)
			* CFrame.Angles(0, heading, 0)
			* CFrame.Angles(
				pitch + math.rad(JERK.BodyDegrees) * jolt,
				0,
				-bank * math.rad(STEER.BankDegrees)
			)
		root.AssemblyLinearVelocity = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero
		return false
	end

	-- Reads another player's parachute and steering from its character.
	local function follow(dt: number)
		local wanted = character:GetAttribute(DROP.OpenAttribute) == true
		if wanted ~= open then
			setOpen(wanted)
		end
		-- Level out the belly-down pitch to find which way it faces.
		local facing = root.CFrame.UpVector + root.CFrame.LookVector
		local yaw = math.atan2(-facing.X, -facing.Z)
		if open and lastYaw and dt > 0 then
			local turned = (yaw - lastYaw + math.pi) % (2 * math.pi) - math.pi
			turnInput = math.clamp(-turned / dt / math.rad(STEER.TurnDegrees), -1, 1)
		end
		lastYaw = yaw
	end

	-- The backpack arrives from the server a moment after the launch.
	local function findCanopy()
		local model = character:FindFirstChild("Parachute")
		if model ~= parachute then
			parachute, canopy = model, nil
			if toggles then
				toggles:destroy()
				toggles = nil
			end
		end
		if model and model:IsA("Model") and model:GetAttribute(CHUTE.SkinnedAttribute) then
			canopy = canopy or CanopyAnimator.new(model)
			if toggles == nil and pose then
				toggles = Toggles.new(model, character)
			end
		end
	end

	-- Poses the limbs: spread and flailing in free fall, on the handles hanging.
	local function animate(now: number, dt: number)
		local braking = math.max(-throttle, 0)
		local wantLeft = math.min(math.max(-turnInput, 0) + braking, 1)
		local wantRight = math.min(math.max(turnInput, 0) + braking, 1)
		pullLeft = ease(pullLeft, wantLeft, STEER.Response, dt)
		pullRight = ease(pullRight, wantRight, STEER.Response, dt)
		bank = ease(bank, turnInput, STEER.Response, dt)

		if canopy then
			canopy:update(amount, now, pullLeft, pullRight)
		end
		if pose then
			local free, hold = POSE.FreeHand, POSE.HoldHand
			local drag = Vector3.yAxis * (math.max(jolt, 0) * JERK.HandStuds)
			local flail = Vector3.yAxis * (math.sin(now * POSE.FreeFlailSpeed) * POSE.FreeFlail)
			local left = (free + flail):Lerp(
				hold - Vector3.yAxis * (pullLeft * POSE.PullStuds),
				hang
			) - drag
			local right = (free - flail):Lerp(
				hold - Vector3.yAxis * (pullRight * POSE.PullStuds),
				hang
			) - drag
			-- The places are for the right hand; the left one is mirrored.
			local mirrored = Vector3.new(-left.X, left.Y, left.Z)
			pose:apply(mirrored, right, hang, now, jolt * JERK.LegDegrees)
		end
	end

	-- PreSimulation runs after the animator, so these poses win.
	local steppedAt = os.clock()
	table.insert(
		connections,
		RunService.PreSimulation:Connect(function()
			-- Real time: the physics step is capped on a slow device.
			local clock = os.clock()
			local dt = math.min(clock - steppedAt, FLIGHT.MaxCatchUp)
			steppedAt = clock
			elapsed += dt
			-- The server can end a flight too; ours is marked a moment after launch.
			local marked = character:GetAttribute(DROP.FlyingAttribute) ~= nil
			confirmed = confirmed or marked
			if
				character.Parent == nil
				or humanoid.Health <= 0
				or ((confirmed or not mine) and not marked)
			then
				finish()
				return
			end
			findCanopy()
			if not mine then
				follow(dt)
			end

			local since = elapsed - changed
			amount = if open
				then inflation(since)
				else amountAtChange * math.max(1 - since / CHUTE.FoldSeconds, 0)
			local blend = dt / POSE.BlendSeconds
			hang = math.clamp(hang + (if open then blend else -blend), 0, 1)
			jolt = if open then jerk(since) else 0
			if mine then
				humanoid.CameraOffset = Vector3.yAxis * (DROP.CameraLift - jolt * JERK.CameraStuds)
			end
			animate(os.clock(), dt)

			local left = if mine then dt else 0
			while left > 0 do
				local part = math.min(left, FLIGHT.StepSeconds)
				left -= part
				if move(part) then
					finish()
					return
				end
			end
		end)
	)
end

-- Launches the local player when they jump off a pad or land on one.
local function watchPads(player: Player, character: Model)
	local humanoid = character:WaitForChild("Humanoid") :: Humanoid
	local root = character:WaitForChild("HumanoidRootPart") :: BasePart
	-- The connection goes with the humanoid when the character is destroyed.
	humanoid.StateChanged:Connect(function(_, state)
		if
			(state == Enum.HumanoidStateType.Jumping or state == Enum.HumanoidStateType.Landed)
			and not flying[character]
			and os.clock() - landedAt >= LAUNCH.Cooldown
			and humanoid.Health > 0
		then
			local pad = LaunchPads.under(root.Position, 0)
			if pad and LaunchPads.canUse(pad, player) then
				fly(player, character, pad)
			end
		end
	end)
end

local function addCharacter(player: Player, character: Model)
	if player == Players.LocalPlayer then
		task.spawn(watchPads, player, character)
		return
	end
	-- The connection goes with the character when it is destroyed.
	character:GetAttributeChangedSignal(DROP.FlyingAttribute):Connect(function()
		if character:GetAttribute(DROP.FlyingAttribute) ~= nil then
			local root = character:FindFirstChild("HumanoidRootPart")
			local pad = if root and root:IsA("BasePart")
				then LaunchPads.under(root.Position, DROP.Spring.SearchMargin)
				else nil
			fly(player, character, pad)
		end
	end)
	-- Already in the air: no spring to play.
	if character:GetAttribute(DROP.FlyingAttribute) ~= nil then
		task.spawn(fly, player, character, nil)
	end
end

local function addPlayer(player: Player)
	player.CharacterAdded:Connect(function(character)
		addCharacter(player, character)
	end)
	if player.Character then
		addCharacter(player, player.Character)
	end
end

function DropController.start()
	Players.PlayerAdded:Connect(addPlayer)
	for _, player in Players:GetPlayers() do
		addPlayer(player)
	end
end

return DropController
