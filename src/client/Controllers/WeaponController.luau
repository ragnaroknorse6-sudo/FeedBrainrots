--!strict
-- Firing the held weapon (C1, C2). Sends only weapon id, aim direction and
-- time; the server decides everything else.
--
-- The Blaster (GILL-O-WATT) holds a tank of shots: emptied, it chokes and
-- recharges (see Math/Charge). Its tank and tracer are predicted here so it
-- answers at once; ShotResult corrects the tank and shows other players'
-- tracers.
--
-- The Sky Bow is held to draw and released to shoot: mouse button or R2, or a
-- finger held still on the world (moving it is a camera drag and cancels).
-- Touch aim is raised a little to make up for the arrow's drop.
--
-- Mouse and gamepad use an InputContext that is on only while a weapon is
-- held (mouse aims where the cursor is, gamepad at the screen's centre).
-- Touch fires where the screen is tapped, with a little aim assist.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local Aim = require(ReplicatedStorage.Shared.Math.Aim)
local ArrowPath = require(ReplicatedStorage.Shared.Math.ArrowPath)
local Charge = require(ReplicatedStorage.Shared.Math.Charge)
local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Signal = require(ReplicatedStorage.Shared.Util.Signal)
local Trove = require(ReplicatedStorage.Shared.Util.Trove)
local Types = require(ReplicatedStorage.Shared.Types)
local TouchTap = require(script.Parent.Parent.UI.TouchTap)
local Arrows = require(script.Parent.Parent.Weapons.Arrows)
local ChargeHud = require(script.Parent.Parent.Weapons.ChargeHud)
local DrawHud = require(script.Parent.Parent.Weapons.DrawHud)
local EmptyFx = require(script.Parent.Parent.Weapons.EmptyFx)
local Tracers = require(script.Parent.Parent.Weapons.Tracers)
local BubbleController = require(script.Parent.BubbleController)

local WEAPONS = Config.Weapons
local BLASTER = WEAPONS.Blaster
local BLASTER_ID = "BubbleBlaster"
local BOW = WEAPONS.Bow
local BOW_ID = "SkyBow"
local ID_ATTRIBUTE = Config.Weapons.IdAttribute

local WeaponController = {}

-- A Blaster shot seen on this client, with the shooter's UserId: the local
-- player's as it is sent, others' as the server reports them.
WeaponController.BlasterFired = Signal.new() :: Signal.Signal<number>
-- Your own bow draw starting (true) or ending (false), before the server hears.
WeaponController.BowDraw = Signal.new() :: Signal.Signal<boolean>

local held: string? = nil -- id of the weapon in hand
local context: InputContext
local characterTrove = Trove.new()

local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude

-- Reused for every shot.
local centers: { Vector3 } = {}
local radii: { number } = {}

local charge = Charge.new(BLASTER)
local refillTimer: thread? = nil
local hud: ChargeHud.ChargeHud
local drawHud: DrawHud.DrawHud
local drawStart: number? = nil -- server time the bow draw began
local drawTouch: InputObject? = nil -- the finger drawing it
local drawTouchAt = Vector3.zero
local lastFired = -math.huge -- server time of the last Blaster shot

local function cancelRefill()
	if refillTimer and coroutine.status(refillTimer) == "suspended" then
		task.cancel(refillTimer)
	end
	refillTimer = nil
end

-- Draws the tank and comes back when it is due to refill.
local function refreshHud()
	cancelRefill()
	local now = Workspace:GetServerTimeNow()
	Charge.update(charge, now, BLASTER)
	local fraction = charge.charge / BLASTER.MaxCharge
	local wait = charge.refillAt - now
	if charge.charge < 1 then
		hud:refill(fraction, wait)
	else
		hud:set(fraction)
	end
	if charge.refillAt > 0 then
		refillTimer = task.delay(wait, refreshHud)
	end
end

-- Chokes the held Blaster, if its tank is empty.
local function playEmpty()
	local character = Players.LocalPlayer.Character
	local tool = if character then character:FindFirstChildOfClass("Tool") else nil
	if character == nil or tool == nil or held ~= BLASTER_ID or charge.charge >= 1 then
		return
	end
	local left = charge.refillAt - Workspace:GetServerTimeNow()
	if left > 0 then
		EmptyFx.play(tool, character:FindFirstChild("RightHand"), left)
	end
end

-- Shots left in the local Blaster's charge right now.
function WeaponController.blasterShots(): number
	Charge.update(charge, Workspace:GetServerTimeNow(), BLASTER)
	return charge.charge
end

-- Where a shot leaves the character, for its tracer.
local function muzzle(character: Model?, fallback: Vector3): Vector3
	local tool = if character then character:FindFirstChildOfClass("Tool") else nil
	local handle = if tool then tool:FindFirstChild("Handle") else nil
	if handle == nil or not handle:IsA("BasePart") then
		return fallback
	end
	local tip = handle:FindFirstChild("Muzzle")
	return if tip and tip:IsA("Attachment") then tip.WorldPosition else handle.Position
end

local function arrowKey(shooterId: number, time: number): string
	return `{shooterId}:{time}`
end

-- `power` is the bow's draw, 0 to 1; nil for the Blaster.
local function fire(ray: Ray, assistDegrees: number, power: number?)
	local weapon = held
	local character = Players.LocalPlayer.Character
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	if weapon == nil or character == nil or root == nil or not root:IsA("BasePart") then
		return
	end

	local direction = ray.Direction.Unit
	local wall = Workspace:Raycast(ray.Origin, direction * WEAPONS.AimRange, rayParams)
	local reach = if wall then wall.Distance else WEAPONS.AimRange

	table.clear(centers)
	table.clear(radii)
	BubbleController.collect(centers, radii)
	local target = Aim.pick(ray.Origin, direction, centers, radii, reach, math.rad(assistDegrees))
		or (ray.Origin + direction * reach)

	local origin = root.Position + Vector3.yAxis * WEAPONS.OriginHeight
	local aim = target - origin
	if aim.Magnitude < 1e-3 then
		return
	end
	local now = Workspace:GetServerTimeNow()
	if weapon == BOW_ID then
		if power == nil then
			return
		end
		local speed = ArrowPath.speed(power, BOW.MinDraw, BOW.MinSpeed, BOW.MaxSpeed)
		if assistDegrees > 0 then
			local flight = aim.Magnitude / speed
			aim += Vector3.yAxis * (0.5 * BOW.Gravity * flight * flight)
		end
		local key = arrowKey(Players.LocalPlayer.UserId, now)
		Arrows.fire(key, origin, aim.Unit * speed, now)
	elseif weapon == BLASTER_ID then
		-- Don't send what the server would refuse.
		if now - lastFired < 1 / BLASTER.FireRate then
			return
		end
		if not Charge.take(charge, now, BLASTER, 0) then
			return
		end
		lastFired = now
		refreshHud()
		if charge.charge < 1 then
			playEmpty()
		end
		local reached = math.min(aim.Magnitude, BLASTER.Range)
		Tracers.show(muzzle(character, origin), origin + aim.Unit * reached)
		WeaponController.BlasterFired:Fire(Players.LocalPlayer.UserId)
	end
	Net.send("FireShot", {
		weapon = weapon,
		direction = aim.Unit,
		time = now,
	})
end

local function cancelDraw()
	if drawStart then
		WeaponController.BowDraw:Fire(false)
	end
	drawStart = nil
	drawTouch = nil
	drawHud:stop()
end

local function startDraw()
	if held ~= BOW_ID or drawStart then
		return
	end
	drawStart = Workspace:GetServerTimeNow()
	WeaponController.BowDraw:Fire(true)
	drawHud:start()
	Net.send("DrawBow", {})
end

-- Shoots along `ray` if drawn far enough.
local function release(ray: Ray, assistDegrees: number)
	local began = drawStart
	cancelDraw()
	if began == nil then
		return
	end
	local power = math.min((Workspace:GetServerTimeNow() - began) / BOW.DrawTime, 1)
	if power >= BOW.MinDraw then
		fire(ray, assistDegrees, power)
	end
end

local function onShotResult(payload: Types.ShotResultPayload)
	if payload.weapon == BOW_ID then
		if payload.done then
			Arrows.stop(arrowKey(payload.shooterId, payload.time))
		end
		return
	end
	if payload.shooterId ~= Players.LocalPlayer.UserId then
		local shooter = Players:GetPlayerByUserId(payload.shooterId)
		local hitPoint = payload.hitPoint
		if hitPoint then
			local character = if shooter then shooter.Character else nil
			Tracers.show(muzzle(character, payload.origin), hitPoint)
			WeaponController.BlasterFired:Fire(payload.shooterId)
		end
		return
	end
	-- Only the reply to the newest shot is up to date.
	local left, refillAt = payload.charge, payload.refillAt
	if payload.time == lastFired and left and refillAt then
		local wasEmpty = charge.charge < 1
		charge.charge = left
		charge.refillAt = refillAt
		refreshHud()
		if not wasEmpty and charge.charge < 1 then
			playEmpty()
		end
	end
end

local function onArrowShot(payload: Types.ArrowShotPayload)
	local key = arrowKey(payload.shooterId, payload.time)
	Arrows.fire(key, payload.origin, payload.velocity, payload.time)
end

-- The ray under the mouse, or through the screen's centre on a gamepad.
local function pointerRay(): Ray?
	local camera = Workspace.CurrentCamera
	if camera == nil then
		return nil
	end
	local point = if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad
		then camera.ViewportSize / 2
		else UserInputService:GetMouseLocation()
	return camera:ViewportPointToRay(point.X, point.Y)
end

-- Which way the bow should point now: at whatever is under the pointer or the
-- drawing finger. Kept from the last draw while the bow is lowered.
function WeaponController.bowAim(): Vector3?
	local character = Players.LocalPlayer.Character
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	local camera = Workspace.CurrentCamera
	if drawStart == nil or camera == nil or root == nil or not root:IsA("BasePart") then
		return nil
	end
	local touch = drawTouch
	local ray = if touch
		then camera:ScreenPointToRay(touch.Position.X, touch.Position.Y)
		else pointerRay()
	if ray == nil then
		return nil
	end
	local reach = ray.Direction.Unit * WEAPONS.AimRange
	local wall = Workspace:Raycast(ray.Origin, reach, rayParams)
	local target = if wall then wall.Position else ray.Origin + reach
	local aim = target - (root.Position + Vector3.yAxis * WEAPONS.OriginHeight)
	return if aim.Magnitude > 1e-3 then aim.Unit else nil
end

-- Touch has its own handlers, below.
local function onFirePressed()
	if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
		return
	end
	if held == BOW_ID then
		startDraw()
		return
	end
	local ray = pointerRay()
	if ray then
		fire(ray, 0)
	end
end

local function onFireReleased()
	if drawStart == nil or drawTouch then
		return
	end
	local ray = pointerRay()
	if ray then
		release(ray, 0)
	end
end

local function onTouchStarted(input: InputObject, processed: boolean)
	if processed or held ~= BOW_ID or drawStart then
		return
	end
	drawTouch = input
	drawTouchAt = input.Position
	startDraw()
end

local function onTouchMoved(input: InputObject)
	if input == drawTouch and (input.Position - drawTouchAt).Magnitude > BOW.TouchCancelPixels then
		cancelDraw()
	end
end

local function onTouchEnded(input: InputObject)
	local camera = Workspace.CurrentCamera
	if input ~= drawTouch or camera == nil then
		return
	end
	local ray = camera:ScreenPointToRay(input.Position.X, input.Position.Y)
	release(ray, WEAPONS.TouchAssistDegrees)
end

local function onTap(position: Vector3)
	local camera = Workspace.CurrentCamera
	if camera == nil or held == BOW_ID then
		return
	end
	fire(camera:ScreenPointToRay(position.X, position.Y), WEAPONS.TouchAssistDegrees)
end

local function setHeld(id: string?)
	cancelDraw()
	EmptyFx.stop()
	held = id
	context.Enabled = id ~= nil
	hud:setVisible(id == BLASTER_ID)
	refreshHud()
	-- Put away empty and taken out again: still empty. The grip is new, so
	-- wait for it.
	task.defer(playEmpty)
end

local function onCharacter(character: Model)
	characterTrove:Clean()
	rayParams.FilterDescendantsInstances = { character }
	charge = Charge.new(BLASTER)
	setHeld(nil)
	local function watch(child: Instance)
		if child:IsA("Tool") then
			local id = child:GetAttribute(ID_ATTRIBUTE)
			if typeof(id) == "string" then
				setHeld(id)
			end
		end
	end
	characterTrove:Connect(character.ChildAdded, watch)
	characterTrove:Connect(character.ChildRemoved, function(child: Instance)
		if child:IsA("Tool") and child:GetAttribute(ID_ATTRIBUTE) == held then
			setHeld(nil)
		end
	end)
	for _, child in character:GetChildren() do
		watch(child)
	end
end

function WeaponController.init()
	hud = ChargeHud.new()
	drawHud = DrawHud.new()

	context = Instance.new("InputContext")
	context.Name = "Weapon"
	context.Enabled = false

	local action = Instance.new("InputAction")
	action.Name = "Fire"
	action.Type = Enum.InputActionType.Bool
	action.Parent = context
	for _, key in { Enum.KeyCode.MouseLeftButton, Enum.KeyCode.ButtonR2 } do
		local binding = Instance.new("InputBinding")
		binding.KeyCode = key
		binding.Parent = action
	end
	action.Pressed:Connect(onFirePressed)
	action.Released:Connect(onFireReleased)

	-- Not PlayerGui: a respawn clears it.
	context.Parent = ReplicatedStorage
end

function WeaponController.start()
	local player = Players.LocalPlayer
	TouchTap.connect(onTap)
	Net.listen("ShotResult", onShotResult)
	Net.listen("ArrowShot", onArrowShot)
	UserInputService.TouchStarted:Connect(onTouchStarted)
	UserInputService.TouchMoved:Connect(onTouchMoved)
	UserInputService.TouchEnded:Connect(onTouchEnded)
	player.CharacterAdded:Connect(onCharacter)
	if player.Character then
		onCharacter(player.Character)
	end
end

return WeaponController
