--!strict
-- What everyone sees on an arena: the creatures stepping, leaping, dodging and
-- falling, hits with damage numbers, ultimates, and for the two fighters the
-- camera behind their creature. The server only says what happened (DuelScene).
--
-- Painted creatures play their own clips and effects (CreatureFx); for the others
-- the effects are placeholders made of simple parts. Creatures are moved here only; the server's models stand still.

local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local CreatureAnimator = require(script.Parent.CreatureAnimator)
local CreatureFx = require(script.Parent.Parent.Creatures.CreatureFx)
local UiSound = require(script.Parent.Parent.UI.UiSound)

local FX = Config.CreatureFx
local UI = Config.ArenaUi
local LOOK = UI.Scene
local CAMERA = UI.Camera
local CUE = UI.Cue
local COLORS = UI.Colors
local BINDING = "ArenaScene"
local SIDES: { Types.DuelSide } = { "Blue", "Red" }
local OTHER: { [Types.DuelSide]: Types.DuelSide } = { Blue = "Red", Red = "Blue" }
local UP = Vector3.yAxis

type Actor = {
	model: Model?,
	base: CFrame, -- where the server put it
	height: number,
	shownAt: number, -- when this model appeared
	near: number, -- how far it stands in, 0 to 1
	leapFrom: number,
	leapAt: number,
	leapFull: boolean, -- all the way to the foe
	leapGap: number, -- studs left between them
	leapTravel: number?, -- with its own effect: share of the windup, from the start
	leapHold: number, -- seconds it stays there after the hit
	reached: number, -- studs ahead of its place right now
	carry: number, -- and when the last move began
	floor: number, -- height of the ground under it
	fxHitAt: number, -- when an effect of the foe's lands on it
	stepAt: number,
	stepDir: number,
	hitAt: number,
	downAt: number?,
	launch: boolean,
	at: Vector3, -- where it is now
}
type Scene = { island: Model, actors: { [Types.DuelSide]: Actor }, far: boolean }

local ArenaSceneController = {}

local scenes: { [Model]: Scene } = {}
local bound = false
local effects: Folder
local tint: ColorCorrectionEffect

-- The match the player is in.
local ownIsland: Model? = nil
local ownSide: Types.DuelSide = "Blue"
local ownTier = 1
local viewing = false
local ultimateUntil = 0
local shakeUntil = 0

local function clock(): number
	return Workspace:GetServerTimeNow()
end

local function newActor(): Actor
	return {
		model = nil,
		base = CFrame.identity,
		height = 5,
		shownAt = 0,
		near = 1,
		leapFrom = 0,
		leapAt = 0,
		leapFull = false,
		leapGap = LOOK.LungeGap,
		leapTravel = nil,
		leapHold = 0,
		reached = 0,
		carry = 0,
		floor = 0,
		fxHitAt = 0,
		stepAt = 0,
		stepDir = 1,
		hitAt = 0,
		downAt = nil,
		launch = false,
		at = Vector3.zero,
	}
end

-- Placeholder effects ----------------------------------------------------------------

local function shape(kind: Enum.PartType, size: Vector3, at: CFrame, color: Color3): Part
	local part = Instance.new("Part")
	part.Shape = kind
	part.Size = size
	part.CFrame = at
	part.Color = color
	part.Material = Enum.Material.Neon
	part.Anchored = true
	part.CanCollide, part.CanTouch, part.CanQuery = false, false, false
	part.CastShadow = false
	part.Parent = effects
	return part
end

local function fade(part: Instance, seconds: number, goal: { [string]: any })
	local tween = TweenService:Create(part, TweenInfo.new(seconds, Enum.EasingStyle.Quad), goal)
	tween.Completed:Once(function()
		part:Destroy()
	end)
	tween:Play()
end

local function burst(at: Vector3, color: Color3, size: number)
	local part = shape(Enum.PartType.Ball, Vector3.one, CFrame.new(at), color)
	part.Transparency = 0.2
	fade(part, LOOK.BurstSeconds, { Size = Vector3.one * size, Transparency = 1 })
end

local function wave(at: Vector3, color: Color3)
	local flat = CFrame.new(at) * CFrame.Angles(0, 0, math.rad(90))
	local part = shape(Enum.PartType.Cylinder, Vector3.new(0.6, 2, 2), flat, color)
	part.Transparency = 0.3
	fade(part, LOOK.BurstSeconds * 1.6, {
		Size = Vector3.new(0.6, LOOK.WaveSize, LOOK.WaveSize),
		Transparency = 1,
	})
end

local function ball(from: Vector3, to: Vector3, color: Color3, startAt: number, landAt: number)
	local part = shape(Enum.PartType.Ball, Vector3.one * LOOK.BallSize, CFrame.new(from), color)
	part.Size = Vector3.one * 0.2
	local now = clock()
	local grow = math.max(startAt - now, 0.05)
	TweenService:Create(part, TweenInfo.new(grow), { Size = Vector3.one * LOOK.BallSize }):Play()
	task.delay(grow, function()
		local tween = TweenService:Create(
			part,
			TweenInfo.new(math.max(landAt - clock(), 0.05), Enum.EasingStyle.Linear),
			{ CFrame = CFrame.new(to) }
		)
		tween.Completed:Once(function()
			part:Destroy()
		end)
		tween:Play()
	end)
end

local function floatText(at: Vector3, text: string, color: Color3, size: number)
	local holder = Instance.new("Attachment")
	holder.Position = at -- terrain sits at the origin
	holder.Parent = Workspace.Terrain
	local board = Instance.new("BillboardGui")
	board.Size = UDim2.fromOffset(360, 80)
	board.AlwaysOnTop = true
	board.Adornee = holder
	board.Parent = holder
	local label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.Size = UDim2.fromScale(1, 1)
	label.Font = Config.Hud.TitleFont
	label.TextSize = size
	label.TextColor3 = color
	label.Text = text
	label.Parent = board
	local edge = Instance.new("UIStroke")
	edge.Color = COLORS.Dark
	edge.Thickness = 3
	edge.Parent = label
	local info = TweenInfo.new(LOOK.NumberSeconds, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	TweenService:Create(label, info, { TextTransparency = 1 }):Play()
	TweenService:Create(edge, info, { Transparency = 1 }):Play()
	fade(holder, LOOK.NumberSeconds, { Position = at + UP * LOOK.NumberRise })
end

local function flash(model: Model?, color: Color3)
	if model then
		local light = Instance.new("Highlight")
		light.FillColor = color
		light.FillTransparency = 0.2
		light.OutlineTransparency = 1
		light.DepthMode = Enum.HighlightDepthMode.Occluded
		light.Adornee = model
		light.Parent = effects
		fade(light, LOOK.HitSeconds, { FillTransparency = 1 })
	end
end

-- A ring that closes on your creature; when it meets the inner one, the hit lands.
local function cue(actor: Actor, landAt: number)
	local model = actor.model
	if model == nil then
		return
	end
	local board = Instance.new("BillboardGui")
	board.Size = UDim2.fromScale(CUE.Size * CUE.From, CUE.Size * CUE.From)
	board.AlwaysOnTop = true
	board.Adornee = model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart", true)
	board.Parent = effects
	local function ring(scale: number, color: Color3): Frame
		local made = Instance.new("Frame")
		made.BackgroundTransparency = 1
		made.AnchorPoint = Vector2.new(0.5, 0.5)
		made.Position = UDim2.fromScale(0.5, 0.5)
		made.Size = UDim2.fromScale(scale, scale)
		local round = Instance.new("UICorner")
		round.CornerRadius = UDim.new(0.5, 0)
		round.Parent = made
		local line = Instance.new("UIStroke")
		line.Color = color
		line.Thickness = CUE.Thickness
		line.Parent = made
		made.Parent = board
		return made
	end
	ring(1 / CUE.From, COLORS.Ink)
	local closing = ring(1, COLORS.Gold)
	local tween = TweenService:Create(
		closing,
		TweenInfo.new(math.max(landAt - clock(), 0.05), Enum.EasingStyle.Linear),
		{ Size = UDim2.fromScale(1 / CUE.From, 1 / CUE.From) }
	)
	tween.Completed:Once(function()
		board:Destroy()
	end)
	tween:Play()
end

-- The creatures -----------------------------------------------------------------------

local function facing(scene: Scene, side: Types.DuelSide): Vector3
	local flat = (scene.actors[OTHER[side]].base.Position - scene.actors[side].base.Position)
		* Vector3.new(1, 0, 1)
	return if flat.Magnitude > 0.1 then flat.Unit else Vector3.zAxis
end

-- Finds the server's current model for a side; a new one drops from the sky.
local function track(scene: Scene, side: Types.DuelSide, now: number)
	local actor = scene.actors[side]
	local model = actor.model
	if model and model.Parent == scene.island then
		return
	end
	local found = scene.island:FindFirstChild(`Duel{side}`)
	if found and found:IsA("Model") and found:FindFirstChildWhichIsA("BasePart", true) then
		actor.model = found
		actor.base = found:GetPivot()
		actor.height = found:GetExtentsSize().Y
		actor.at = actor.base.Position
		actor.shownAt = now
		actor.downAt = nil
		actor.leapAt = 0
		actor.carry, actor.reached = 0, 0
		actor.floor = actor.base.Position.Y - CreatureFx.footHeight(found)
		CreatureAnimator.prepareFight(found)
	else
		actor.model = nil
	end
end

local function middleOf(actor: Actor): Vector3
	return actor.at + UP * actor.height * 0.25
end

local function pose(scene: Scene, side: Types.DuelSide, now: number, dt: number)
	local actor = scene.actors[side]
	local model = actor.model
	if model == nil then
		return
	end
	local ahead = facing(scene, side)
	local across = ahead:Cross(UP)
	local goal = if scene.far then 0 else 1
	actor.near += (goal - actor.near) * (1 - math.exp(-LOOK.MoveSmooth * dt))
	local offset = ahead * LOOK.Near * actor.near
	local turn = CFrame.identity

	-- A small breath, so nothing stands frozen.
	offset += UP * math.abs(math.sin(now * LOOK.BobSpeed + (if side == "Blue" then 0 else 1))) * LOOK.Bob

	local dropped = (now - actor.shownAt) / LOOK.DropSeconds
	if dropped < 1 then
		offset += UP * LOOK.DropHeight * (1 - dropped * dropped)
	end

	local stepped = (now - actor.stepAt) / LOOK.StepSeconds
	if stepped < 1 then
		offset += across * actor.stepDir * LOOK.StepStuds * math.sin(math.pi * stepped)
	end

	-- Winding up, it leans back; then it leaps and lands as the hit does.
	local lean = 0
	if now < actor.leapAt + actor.leapHold + LOOK.LungeBack then
		local gap = (scene.actors[OTHER[side]].base.Position - actor.base.Position).Magnitude
			- LOOK.Near * 2 * actor.near
			- actor.leapGap
		local reach = if actor.leapFull then math.max(gap, 0) else LOOK.PullBack
		local leapStart = actor.leapAt - (actor.leapAt - actor.leapFrom) * LOOK.LungeShare
		local travel = actor.leapTravel
		if travel and now < actor.leapAt + actor.leapHold then
			-- There early, so its own move and effect play in front of the foe.
			local way = math.max((actor.leapAt - actor.leapFrom) * travel, 0.05)
			local share = math.clamp((now - actor.leapFrom) / way, 0, 1)
			lean = reach * share * share * (3 - 2 * share)
			offset += UP * LOOK.LungeHop * math.sin(math.pi * share)
		elseif now < leapStart then
			local share = math.clamp((now - actor.leapFrom) / (leapStart - actor.leapFrom), 0, 1)
			lean = -LOOK.PullBack * share
		elseif now < actor.leapAt then
			local share = (now - leapStart) / (actor.leapAt - leapStart)
			lean = reach * share - LOOK.PullBack * (1 - share)
			offset += UP * LOOK.LungeHop * math.sin(math.pi * share)
		else
			lean = reach * (1 - (now - actor.leapAt - actor.leapHold) / LOOK.LungeBack)
		end
	end
	-- A move that starts before the last one has gone back glides from there.
	lean += actor.carry * math.clamp(1 - (now - actor.leapFrom) / FX.Leap.CarrySeconds, 0, 1)
	actor.reached = lean
	offset += ahead * lean

	local hit = (now - actor.hitAt) / LOOK.HitSeconds
	if hit < 1 then
		offset -= ahead * LOOK.HitPush * math.sin(math.pi * hit)
	end

	local downAt = actor.downAt
	if downAt then
		local past = now - downAt
		if actor.launch then
			local speed = LOOK.LaunchSpeed
			offset += (UP * speed.Y - ahead * speed.Z) * past
			turn = CFrame.fromAxisAngle(across, LOOK.LaunchSpin * past)
		else
			local share = math.clamp(past / LOOK.FallSeconds, 0, 1)
			turn = CFrame.fromAxisAngle(across, math.rad(-85) * share * share)
			offset -= UP * actor.height * 0.2 * share
		end
	end

	local place = actor.base.Position + offset
	actor.at = place
	model:PivotTo(CFrame.new(place) * turn * actor.base.Rotation)
end

-- The camera -------------------------------------------------------------------------

local function moveCamera(scene: Scene, now: number, dt: number)
	local camera = Workspace.CurrentCamera
	if camera == nil then
		return
	end
	local own, foe = scene.actors[ownSide], scene.actors[OTHER[ownSide]]
	if own.model == nil and foe.model == nil then
		return
	end
	local ahead = facing(scene, ownSide)
	-- From its place on the floor, not from the leaping body.
	local stand = own.base.Position + ahead * LOOK.Near * own.near
	local eye = stand
		- ahead * CAMERA.Back
		+ UP * (CAMERA.Up + own.height * 0.3)
		+ ahead:Cross(UP) * CAMERA.Side
	local target = stand:Lerp(foe.base.Position, CAMERA.LookShare) + UP * CAMERA.LookUp
	if now < shakeUntil then
		local size = CAMERA.HitShake * (shakeUntil - now) / CAMERA.ShakeSeconds
		eye += Vector3.new(math.noise(now * 30, 1), math.noise(now * 30, 2), 0) * size * 2
	end
	local goal = CFrame.lookAt(eye, target)
	if camera.CameraType ~= Enum.CameraType.Scriptable then
		camera.CameraType = Enum.CameraType.Scriptable
	end
	local share = 1 - math.exp(-CAMERA.Smooth * dt)
	camera.CFrame = camera.CFrame:Lerp(goal, share)
	camera.Focus = CFrame.new(target)
	local fov = if now < ultimateUntil then CAMERA.UltimateFov else CAMERA.Fov
	camera.FieldOfView += (fov - camera.FieldOfView) * share
end

local oldFov = 70
local function setViewing(on: boolean)
	if viewing == on then
		return
	end
	viewing = on
	local camera = Workspace.CurrentCamera
	if camera == nil then
		return
	elseif on then
		oldFov = camera.FieldOfView
	else
		camera.CameraType = Enum.CameraType.Custom
		camera.FieldOfView = oldFov
	end
end

-- What happened ------------------------------------------------------------------------

local function dim(seconds: number)
	TweenService:Create(tint, TweenInfo.new(0.3), {
		TintColor = LOOK.UltimateTint,
		Brightness = LOOK.UltimateDim,
	}):Play()
	ultimateUntil = clock() + seconds
end

local function undim()
	ultimateUntil = 0
	TweenService
		:Create(tint, TweenInfo.new(0.4), { TintColor = Color3.new(1, 1, 1), Brightness = 0 })
		:Play()
end

-- Its spot on the floor, without the leaping and stepping.
local function standing(scene: Scene, side: Types.DuelSide): Vector3
	local actor = scene.actors[side]
	local at = actor.base.Position + facing(scene, side) * LOOK.Near * actor.near
	return Vector3.new(at.X, actor.floor, at.Z)
end

-- The creature's own clip and effect. False if it has none.
local function ownMove(
	scene: Scene,
	side: Types.DuelSide,
	power: string,
	clip: string,
	support: boolean,
	from: number,
	at: number,
	now: number
): boolean
	local actor, foe = scene.actors[side], scene.actors[OTHER[side]]
	local model = actor.model
	if model == nil then
		return false
	end
	local hitIn = math.max(at - from, 0.05)
	local delay = math.max(from - now, 0)
	local move = CreatureFx.attack(
		model,
		power,
		clip,
		support,
		standing(scene, side),
		standing(scene, OTHER[side]),
		hitIn,
		delay
	)
	local blow = CreatureFx.blow(model, power, clip)
	if delay > 0 then
		task.delay(delay, CreatureAnimator.strike, model, clip, blow, hitIn)
	else
		CreatureAnimator.strike(model, clip, blow, hitIn)
	end
	if move == nil then
		return false
	end
	actor.carry = actor.reached
	actor.leapFrom, actor.leapAt = from, at
	actor.leapFull = move.leap
	if move.leap then
		actor.leapGap = move.reach
		actor.leapTravel, actor.leapHold = FX.Leap.Travel, FX.Leap.Hold
	end
	if not support then
		foe.fxHitAt = at
	end
	return true
end

local function play(scene: Scene, event: Types.DuelSceneEvent, now: number)
	local side = event.side
	local own = scene.island == ownIsland
	if event.kind == "Resume" then
		return undim()
	elseif event.kind == "Clash" then
		return dim(Config.Arena.Clash.Seconds)
	elseif side == nil then
		return
	end
	local actor, foe = scene.actors[side], scene.actors[OTHER[side]]
	local color = if event.element then Config.Duel.ElementColors[event.element] else COLORS.Ink
	local above = actor.at + UP * LOOK.TextUp
	if event.kind == "Attack" then
		local at = event.at or now
		actor.carry = 0
		actor.leapFrom, actor.leapAt = now, at
		actor.leapFull = event.clip == "Melee" or event.clip == "Free"
		actor.leapGap, actor.leapTravel, actor.leapHold = LOOK.LungeGap, nil, 0
		if event.trick == "Feint" then
			actor.leapFrom = at - Config.Arena.Attack.Windup[event.clip or "Free"]
			actor.stepAt, actor.stepDir = now, 1
		end
		local clip = event.clip or "Free"
		local support = (event.amount or 0) <= 0
		local drawn =
			ownMove(scene, side, event.power or "", clip, support, actor.leapFrom, at, now)
		if event.clip == "Ranged" and not drawn then
			ball(
				middleOf(actor) + facing(scene, side) * 4,
				middleOf(foe),
				color,
				now + (at - now) * 0.4,
				at
			)
		elseif event.clip == "AoE" and not drawn then
			task.delay(math.max(at - now, 0), function()
				wave(foe.base.Position, color)
			end)
		end
		if own and side ~= ownSide and ownTier <= Config.Arena.CueLastTier then
			cue(foe, at)
		end
	elseif event.kind == "Hit" then
		actor.hitAt = now
		flash(actor.model, Color3.new(1, 1, 1))
		if math.abs(now - actor.fxHitAt) > FX.HitWindow then
			burst(middleOf(actor), color, LOOK.BurstSize)
		end
		local amount = math.round(event.amount or 0)
		local mult = event.mult or 1
		floatText(
			above,
			if amount <= 0 then "BLOCKED" else tostring(amount),
			if mult > 1 then COLORS.Gold elseif mult < 1 then COLORS.Dim else COLORS.Ink,
			if mult > 1 then LOOK.BigNumberSize else LOOK.NumberSize
		)
		UiSound.play("Splat")
		if own and side == ownSide then
			shakeUntil = now + CAMERA.ShakeSeconds
		end
	elseif event.kind == "Dodge" then
		floatText(above, "DODGED!", COLORS.Energy, LOOK.NumberSize)
	elseif event.kind == "Counter" then
		floatText(above, "COUNTER!", COLORS.Gold, LOOK.BigNumberSize)
		burst(middleOf(actor), COLORS.Gold, LOOK.BurstSize)
		foe.hitAt = now
		flash(foe.model, COLORS.Gold)
		if event.amount and event.amount > 0 then
			floatText(
				foe.at + UP * LOOK.TextUp,
				tostring(math.round(event.amount)),
				COLORS.Gold,
				LOOK.NumberSize
			)
		end
		UiSound.play("RarePop")
	elseif event.kind == "Effect" then
		local name = event.effect
		local good = name == "Shield" or name == "Heal"
		floatText(
			above - UP * 2,
			string.upper(name or ""),
			if good then COLORS.Strong else COLORS.Weak,
			LOOK.NumberSize * 0.8
		)
	elseif event.kind == "Dash" then
		scene.far = event.far == true
	elseif event.kind == "Step" then
		actor.stepAt, actor.stepDir = now, event.dir or 1
	elseif event.kind == "Down" then
		actor.downAt, actor.launch = now, event.launch == true
		actor.leapAt = 0 -- a fallen creature drops at its own place
		floatText(
			above,
			if event.launch then "KNOCKED OUT!" else "FAINTED",
			COLORS.Red,
			LOOK.BigNumberSize
		)
		if event.launch then
			task.delay(LOOK.LaunchSeconds, function()
				burst(actor.at, COLORS.Gold, LOOK.WaveSize)
			end)
		end
	elseif event.kind == "Ultimate" then
		dim(Config.Arena.Ultimate.IntroSeconds + 1)
		floatText(above, "ULTIMATE!", COLORS.Gold, LOOK.BigNumberSize)
		wave(actor.base.Position, color)
		UiSound.play("BossRoar")
	elseif
		event.kind == "Strike"
		and ownMove(scene, side, "Ultimate", "Ultimate", false, now, event.at or now, now)
	then
		dim((event.at or now) - now + 1)
	elseif event.kind == "Strike" then
		local at = CFrame.new(foe.base.Position + UP * LOOK.PillarSize.X / 2)
			* CFrame.Angles(0, 0, math.rad(90))
		local pillar =
			shape(Enum.PartType.Cylinder, LOOK.PillarSize * Vector3.new(1, 0.1, 0.1), at, color)
		pillar.Transparency = 0.15
		TweenService:Create(
			pillar,
			TweenInfo.new(LOOK.PillarSeconds, Enum.EasingStyle.Back, Enum.EasingDirection.In),
			{
				Size = LOOK.PillarSize,
			}
		):Play()
		task.delay(LOOK.PillarSeconds, function()
			fade(pillar, LOOK.BurstSeconds, { Transparency = 1 })
			wave(foe.base.Position, color)
			shakeUntil = clock() + CAMERA.ShakeSeconds
		end)
	end
end

local function step(dt: number)
	local now = clock()
	for island, scene in scenes do
		if island.Parent == nil then
			scenes[island] = nil
			continue
		end
		for _, side in SIDES do
			track(scene, side, now)
		end
		for _, side in SIDES do
			pose(scene, side, now, dt)
		end
	end
	local own = if ownIsland then scenes[ownIsland] else nil
	if viewing and own then
		moveCamera(own, now, dt)
	end
	if next(scenes) == nil then
		bound = false
		RunService:UnbindFromRenderStep(BINDING)
	end
end

local function sceneOf(island: Model): Scene
	local scene = scenes[island]
	if scene == nil then
		scene = {
			island = island,
			actors = { Blue = newActor(), Red = newActor() } :: { [Types.DuelSide]: Actor },
			far = false,
		}
		scenes[island] = scene
		if not bound then
			bound = true
			RunService:BindToRenderStep(BINDING, Enum.RenderPriority.Camera.Value + 2, step)
		end
	end
	return scene
end

local function near(island: Model): boolean
	local camera = Workspace.CurrentCamera
	return island == ownIsland
		or (
			camera ~= nil
			and (camera.CFrame.Position - island:GetPivot().Position).Magnitude < LOOK.Range
		)
end

function ArenaSceneController.start()
	effects = Instance.new("Folder")
	effects.Name = "ArenaEffects"
	effects.Parent = Workspace
	tint = Instance.new("ColorCorrectionEffect")
	tint.Name = "ArenaTint"
	tint.Parent = Lighting

	Net.listen("DuelState", function(payload: Types.DuelStatePayload)
		if payload.stage == "Closed" then
			setViewing(false)
			if ownIsland then
				scenes[ownIsland] = nil
			end
			ownIsland = nil
			undim()
			return
		end
		ownIsland = payload.island or ownIsland
		ownSide = payload.side or ownSide
		ownTier = payload.tier or ownTier
		if payload.stage == "Countdown" or payload.stage == "Fight" then
			if ownIsland then
				sceneOf(ownIsland)
			end
			setViewing(true)
		end
	end)
	Net.listen("DuelScene", function(payload: Types.DuelScenePayload)
		local island = payload.island
		if island == nil or not (scenes[island] or near(island)) then
			return
		end
		local now = clock()
		for _, event in payload.events do
			if event.kind == "End" then
				if island ~= ownIsland then
					scenes[island] = nil
				end
			else
				local scene = sceneOf(island)
				for _, side in SIDES do
					track(scene, side, now)
				end
				play(scene, event, now)
			end
		end
	end)
	-- A respawn hands the camera back to the character.
	Players.LocalPlayer.CharacterAdded:Connect(function()
		if ownIsland == nil then
			setViewing(false)
		end
	end)
end

return ArenaSceneController
