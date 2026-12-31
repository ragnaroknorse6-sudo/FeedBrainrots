--!strict
-- Weapon base (step C1). Gives every owned weapon as a Tool on each spawn,
-- re-equips the one last held (saved in the profile) and takes FireShot
-- intents.
--
-- A shot is accepted when the player owns and holds the weapon, the time is
-- recent and the player is outside the hub's safe zone. The server builds the
-- shot from the character's own position and ShotAccepted announces it.
--
-- GILL-O-WATT (C2): the server holds the fire rate and tank, tests the
-- ray against the bubbles, pops the first one hit and sends ShotResult to the
-- shooter and players nearby.
--
-- Sky Bow (C3): DrawBow starts a draw; the server times it, so the arrow's
-- speed never comes from the client. Server/Weapons/Arrows flies it.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local ServerScriptService = game:GetService("ServerScriptService")
local ServerStorage = game:GetService("ServerStorage")
local Workspace = game:GetService("Workspace")

local Charge = require(ReplicatedStorage.Shared.Math.Charge)
local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local ShotCheck = require(ReplicatedStorage.Shared.Math.ShotCheck)
local RateLimiter = require(ReplicatedStorage.Shared.Util.RateLimiter)
local Signal = require(ReplicatedStorage.Shared.Util.Signal)
local Trove = require(ReplicatedStorage.Shared.Util.Trove)
local Types = require(ReplicatedStorage.Shared.Types)
local Arrows = require(ServerScriptService.Server.Weapons.Arrows)
local Blaster = require(ServerScriptService.Server.Weapons.Blaster)
local CosmeticService = require(ServerScriptService.Server.Services.CosmeticService)
local DataService = require(ServerScriptService.Server.Services.DataService)

type PlayerData = Types.PlayerData

export type Shot = {
	weapon: string,
	origin: Vector3,
	direction: Vector3,
	time: number,
}

local WEAPONS = Config.Weapons
local BLASTER = WEAPONS.Blaster
local BLASTER_ID = "BubbleBlaster"
local BOW = WEAPONS.Bow
local BOW_ID = "SkyBow"
local QUIVER = WEAPONS.Quiver
local SKY = Config.SkyBow
local EQUIP = Config.Equip
local ID_ATTRIBUTE = Config.Weapons.IdAttribute
local TEMPLATE_FOLDER = "Weapons"

local WeaponService = {}

-- Fires for every accepted shot.
WeaponService.ShotAccepted = Signal.new() :: Signal.Signal<Player, Shot>

local troves: { [Player]: Trove.Trove } = {}
local charges: { [Player]: Charge.State } = {}
local drawnAt: { [Player]: number } = {} -- server time each draw began
local securing: { [Tool]: boolean } = {} -- weapons being checked by secureGrip
local fireLimiter: RateLimiter.RateLimiter

-- Where a grip weld can be: made in the right hand, moved for the bow.
local GRIP_HANDS = { "RightHand", SKY.Hands.BowHand }

local function weaponIdOf(instance: Instance): string?
	if not instance:IsA("Tool") then
		return nil
	end
	local id = instance:GetAttribute(ID_ATTRIBUTE)
	return if typeof(id) == "string" then id else nil
end

local function buildTool(id: string, player: Player): Tool
	local folder = ServerStorage:FindFirstChild(TEMPLATE_FOLDER)
	local template = if folder then folder:FindFirstChild(WEAPONS.Templates[id] or id) else nil
	local tool: Tool
	if template and template:IsA("Tool") then
		tool = template:Clone()
	else
		local look = (WEAPONS.Looks :: any)[id]
		tool = Instance.new("Tool")
		local handle = Instance.new("Part")
		handle.Name = "Handle"
		handle.Size = look.size
		handle.Color = look.color
		handle.Material = Enum.Material.SmoothPlastic
		handle.CanCollide = false
		handle.Massless = true
		handle.Parent = tool
	end
	tool.Name = Config.Catalog[id].name
	tool.CanBeDropped = false
	tool:SetAttribute(ID_ATTRIBUTE, id)
	-- Skinning is cosmetic: it must never stop the weapon being given.
	local ok, err = pcall(CosmeticService.skinTool, player, tool, id)
	if not ok then
		warn(`[WeaponService] skin failed for {id}: {err}`)
	end
	return tool
end

local function hasTool(player: Player, id: string): boolean
	local places: { Instance? } = { player:FindFirstChildOfClass("Backpack"), player.Character }
	for _, place in places do
		for _, child in place:GetChildren() do
			if weaponIdOf(child) == id then
				return true
			end
		end
	end
	return false
end

-- Puts every owned weapon the player lacks into the backpack. Returns the one
-- with id `wanted`, if it was just made.
local function giveOwned(player: Player, wanted: string?): Tool?
	local backpack = player:FindFirstChildOfClass("Backpack")
	if backpack == nil then
		return nil
	end
	local ids: { string } = {}
	for id, item in Config.Catalog do
		if item.category == "Weapon" and DataService.owns(player, id) then
			table.insert(ids, id)
		end
	end
	table.sort(ids) -- the same hotbar order every time

	local result: Tool? = nil
	for _, id in ids do
		if not hasTool(player, id) then
			local tool = buildTool(id, player)
			tool.Parent = backpack
			if id == wanted then
				result = tool
			end
		end
	end
	return result
end

-- Stretches the quiver's straps over this wearer's chest, shoulders and back,
-- and sets the pack against the back.
local function fitQuiver(model: Model, torso: BasePart)
	local fit = QUIVER.Straps
	local function depth(name: string, axis: Vector3, fallback: number): number
		local at = torso:FindFirstChild(name)
		return if at and at:IsA("Attachment") then at.Position:Dot(axis) else fallback
	end
	local half = torso.Size / 2
	local front = depth("BodyFrontAttachment", Vector3.zAxis, -half.Z)
	local back = depth("BodyBackAttachment", Vector3.zAxis, half.Z)
	local top = depth("NeckAttachment", Vector3.yAxis, half.Y)
	local scale = Vector3.new(
		torso.Size.X / fit.Width,
		top / fit.Top,
		(back - front) / (fit.Back - fit.Front)
	)
	for _, part in model:GetChildren() do
		if not part:IsA("BasePart") or part.Name == QUIVER.RootName then
			continue
		end
		local at = torso.CFrame:ToObjectSpace(part.CFrame)
		local place = at.Position
		if part.Name:sub(1, #fit.Prefix) == fit.Prefix then
			part.Size *= scale
			place = Vector3.new(place.X, place.Y, place.Z - fit.Back) * scale + Vector3.zAxis * back
		else
			place += Vector3.zAxis * (back - fit.Back)
		end
		part.CFrame = torso.CFrame * (at.Rotation + place)
	end
end

-- The quiver on the back of `character`, worn by anyone who owns the bow.
-- Only the server adds it, so every client sees it.
local function wearQuiver(character: Model)
	if character:FindFirstChild(QUIVER.WornName) then
		return
	end
	local template = ServerStorage:FindFirstChild(QUIVER.ModelName)
	local torso = character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso")
	if
		template == nil
		or not template:IsA("Model")
		or torso == nil
		or not torso:IsA("BasePart")
	then
		return
	end
	local model = template:Clone()
	model.Name = QUIVER.WornName
	local root = model:FindFirstChild(QUIVER.RootName)
	assert(root and root:IsA("BasePart"), "[WeaponService] quiver needs a root part")
	model:PivotTo(torso.CFrame)
	fitQuiver(model, torso)
	for _, part in model:GetDescendants() do
		if part:IsA("BasePart") then
			part.Anchored = false
		end
	end
	local weld = Instance.new("WeldConstraint")
	weld.Part0 = torso
	weld.Part1 = root
	weld.Parent = root
	model.Parent = character
end

-- The weld the Humanoid made between a hand and `tool`, or nil. The last
-- Tool's weld can still be there for a moment, so the name alone won't do.
local function gripOf(character: Model, tool: Tool): Weld?
	local handle = tool:FindFirstChild("Handle")
	for _, name in GRIP_HANDS do
		local hand = character:FindFirstChild(name)
		if hand and handle then
			for _, item in hand:GetChildren() do
				if item.Name == SKY.GripWeld and item:IsA("Weld") and item.Part1 == handle then
					return item
				end
			end
		end
	end
	return nil
end

-- The Sky Bow is held in the bow hand, not the right: move the grip weld the
-- Humanoid makes on equip. Done here so every client sees it.
local function gripInBowHand(character: Model, grip: Weld)
	local bowHand = character:FindFirstChild(SKY.Hands.BowHand)
	if bowHand == nil or not bowHand:IsA("BasePart") then
		return
	end
	local anchor = bowHand:FindFirstChild(SKY.Hands.BowGrip)
	grip.Part0 = bowHand
	grip.C0 = if anchor and anchor:IsA("Attachment") then anchor.CFrame else CFrame.new()
	grip.Parent = bowHand
end

-- A copy of the weapon worn on the body (Config.Equip). It stays on while the
-- weapon is held: each client hides it then, in step with the equip move.
local function wear(player: Player, character: Model, id: string)
	local move = EQUIP.Moves[id]
	local name = EQUIP.WornPrefix .. id
	local torso = character:FindFirstChild("UpperTorso")
	if move == nil or torso == nil or not torso:IsA("BasePart") then
		return
	end
	local old = character:FindFirstChild(name)
	if old then
		old:Destroy()
	end
	local tool = buildTool(id, player)
	local handle = tool:FindFirstChild("Handle")
	if handle == nil or not handle:IsA("BasePart") then
		tool:Destroy()
		return
	end
	local model = Instance.new("Model")
	model.Name = name
	for _, child in tool:GetChildren() do
		child.Parent = model
	end
	tool:Destroy()
	for _, item in model:GetDescendants() do
		if item:IsA("BasePart") then
			item.Anchored = false
			item.CanCollide, item.CanTouch, item.CanQuery = false, false, false
			item.Massless = true
			if table.find(move.HideParts, item.Name) then
				item.Transparency = 1
			end
		end
	end
	local weld = Instance.new("Weld")
	weld.Name = EQUIP.WornWeld
	weld.Part0 = torso
	weld.Part1 = handle
	weld.C0 = move.Worn
	weld.Parent = handle
	model.Parent = character
end

-- Everything owned that `character` is not wearing yet.
local function wearOwned(player: Player, character: Model)
	if DataService.owns(player, BOW_ID) then
		wearQuiver(character)
	end
	for id in EQUIP.Moves do
		if
			DataService.owns(player, id) and not character:FindFirstChild(EQUIP.WornPrefix .. id)
		then
			wear(player, character, id)
		end
	end
end

-- A weapon was given away: out of the hands, the backpack and off the back.
local function removeWeapon(player: Player, id: string)
	local item = Config.Catalog[id]
	if item == nil or item.category ~= "Weapon" then
		return
	end
	local places: { Instance? } = { player:FindFirstChildOfClass("Backpack"), player.Character }
	for _, place in places do
		if place == nil then
			continue
		end
		for _, child in place:GetChildren() do
			local worn = child.Name == EQUIP.WornPrefix .. id
				or (id == BOW_ID and child.Name == QUIVER.WornName)
			if worn or weaponIdOf(child) == id then
				child:Destroy()
			end
		end
	end
end

local function heldBow(player: Player): Tool?
	local character = player.Character
	local tool = if character then character:FindFirstChildOfClass("Tool") else nil
	return if tool and weaponIdOf(tool) == BOW_ID then tool else nil
end

local function chargeOf(player: Player): Charge.State
	local state = charges[player]
	if state == nil then
		state = Charge.new(BLASTER)
		charges[player] = state
	end
	return state
end

-- Makes sure the hand really has the weapon just equipped. Roblox can skip the
-- grip weld, mostly while spawning; the Tool then falls through the world and
-- is deleted. If so it goes back to the backpack and is equipped again.
local function secureGrip(player: Player, character: Model, humanoid: Humanoid, tool: Tool)
	if securing[tool] then
		return
	end
	securing[tool] = true
	local grip: Weld? = nil
	for _ = 1, WEAPONS.GripTries do
		local waited = 0
		grip = gripOf(character, tool)
		while grip == nil and tool.Parent == character and waited < WEAPONS.GripCheck do
			waited += task.wait()
			grip = gripOf(character, tool)
		end
		local backpack = player:FindFirstChildOfClass("Backpack")
		if grip or tool.Parent ~= character or backpack == nil then
			break -- held, or the player switched
		end
		tool.Parent = backpack
		task.wait()
		if tool.Parent ~= backpack or character:FindFirstChildOfClass("Tool") then
			break
		end
		humanoid:EquipTool(tool)
	end
	securing[tool] = nil
	if grip and tool.Parent == character and weaponIdOf(tool) == BOW_ID then
		gripInBowHand(character, grip)
	end
end

local function onCharacter(player: Player, character: Model)
	local data = DataService.getData(player)
	local humanoid = character:WaitForChild("Humanoid", 10)
	if data == nil or humanoid == nil or not humanoid:IsA("Humanoid") then
		return
	end
	local trove = troves[player]
	if trove == nil or character.Parent == nil then
		return
	end
	wearOwned(player, character)
	local held = giveOwned(player, data.weapon)
	if held then
		humanoid:EquipTool(held)
	end
	-- Remember whatever is held next.
	trove:Connect(character.ChildAdded, function(child: Instance)
		local id = weaponIdOf(child)
		if id then
			DataService.setWeapon(player, id)
			task.spawn(secureGrip, player, character, humanoid, child :: Tool)
		end
	end)
	-- A weapon that is destroyed while it should be carried (it fell out of the
	-- world, say) is made again.
	trove:Connect(character.ChildRemoved, function(child: Instance)
		local id = weaponIdOf(child)
		if id == nil then
			return
		end
		task.defer(function()
			if child.Parent or player.Character ~= character or humanoid.Health <= 0 then
				return
			end
			local again = giveOwned(player, id)
			if again and character:FindFirstChildOfClass("Tool") == nil then
				humanoid:EquipTool(again)
			end
		end)
	end)
	local current = character:FindFirstChildOfClass("Tool")
	if current and weaponIdOf(current) then
		task.spawn(secureGrip, player, character, humanoid, current)
	end
end

-- A new skin: rebuild that weapon's Tool so every client (and its rig) sees
-- the new colours from the start, and hold it again if it was in hand.
local function onCosmeticChanged(player: Player, slot: string)
	if slot == Config.Cosmetics.TrailSlot or slot == Config.Jetpack.EquipSlot then
		return
	end
	local held = false
	local places: { Instance? } = { player:FindFirstChildOfClass("Backpack"), player.Character }
	for _, place in places do
		if place == nil then
			continue
		end
		for _, child in place:GetChildren() do
			if weaponIdOf(child) == slot then
				held = held or child.Parent == player.Character
				child:Destroy()
			end
		end
	end
	if player.Character and DataService.owns(player, slot) then
		wear(player, player.Character, slot)
	end
	local tool = giveOwned(player, if held then slot else nil)
	local humanoid = if player.Character
		then player.Character:FindFirstChildOfClass("Humanoid")
		else nil
	if tool and humanoid then
		humanoid:EquipTool(tool)
	end
end

local function onProfileLoaded(player: Player)
	if troves[player] then
		return
	end
	local trove = Trove.new()
	troves[player] = trove
	trove:Connect(player.CharacterAdded, function(character: Model)
		charges[player] = nil -- a new character starts fully charged
		drawnAt[player] = nil
		-- The new Backpack is there by the next resume.
		task.defer(onCharacter, player, character)
	end)
	local character = player.Character
	if character then
		task.spawn(onCharacter, player, character)
	end
end

-- The root of a living character holding `weaponId`, or nil.
local function armedRoot(player: Player, weaponId: string): BasePart?
	local character = player.Character
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
	if character == nil or root == nil or not root:IsA("BasePart") then
		return nil
	end
	if humanoid == nil or humanoid.Health <= 0 then
		return nil
	end
	local held = character:FindFirstChildOfClass("Tool")
	if held == nil or weaponIdOf(held) ~= weaponId then
		return nil
	end
	return root
end

-- Tells the shooter how the shot went, and players nearby where it flew.
local function sendResult(
	player: Player,
	shot: Shot,
	hitPoint: Vector3?,
	bubbleId: number?,
	now: number
)
	local state = chargeOf(player)
	Charge.update(state, now, BLASTER)
	local result: Types.ShotResultPayload = {
		shooterId = player.UserId,
		weapon = shot.weapon,
		time = shot.time,
		origin = shot.origin,
		hitPoint = hitPoint,
		bubbleId = bubbleId,
		charge = state.charge,
		refillAt = state.refillAt,
	}
	Net.fire(player, "ShotResult", result)
	if hitPoint == nil then
		return
	end
	local seen = table.clone(result)
	seen.charge = nil
	seen.refillAt = nil
	for _, other in Players:GetPlayers() do
		local character = other.Character
		local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
		if other ~= player and root and root:IsA("BasePart") then
			if (root.Position - shot.origin).Magnitude <= BLASTER.ResultRadius then
				Net.fire(other, "ShotResult", seen)
			end
		end
	end
end

local function fireBlaster(player: Player, shot: Shot)
	local now = Workspace:GetServerTimeNow()
	local loaded = fireLimiter:allow(player)
		and Charge.take(chargeOf(player), now, BLASTER, BLASTER.ChargeSlack)
	if not loaded then
		sendResult(player, shot, nil, nil, now)
		return
	end

	local outcome = Blaster.resolve(player, shot, now)
	sendResult(player, shot, outcome.hitPoint, outcome.bubbleId, now)
	local pop = outcome.pop

	if pop and RunService:IsStudio() and WEAPONS.LogShotsInStudio then
		local mutation = pop.mutation or "none"
		print(
			`[WeaponService] {player.Name} popped: {pop.rarity} {pop.creatureId}, mutation {mutation}`
		)
	end
end

-- Looses the drawn arrow, or refuses it if the draw was too short.
local function fireBow(player: Player, shot: Shot)
	local now = Workspace:GetServerTimeNow()
	local began = drawnAt[player]
	drawnAt[player] = nil
	local bow = heldBow(player)
	if bow then
		bow:SetAttribute(SKY.DrawnAttribute, nil)
		bow:SetAttribute(SKY.LoosedAttribute, now)
	end
	local power = if began then math.min((now - began + BOW.DrawSlack) / BOW.DrawTime, 1) else 0
	if power < BOW.MinDraw then
		Net.fire(player, "ShotResult", {
			shooterId = player.UserId,
			weapon = shot.weapon,
			time = shot.time,
			origin = shot.origin,
			done = true,
		})
		return
	end
	Arrows.fire(player, shot.origin, shot.direction, shot.time, power)
end

local function onDrawBow(player: Player)
	if armedRoot(player, BOW_ID) then
		drawnAt[player] = Workspace:GetServerTimeNow()
		local bow = heldBow(player)
		if bow then
			bow:SetAttribute(SKY.DrawnAttribute, drawnAt[player])
		end
	end
end

local function isEmpty(value: unknown): boolean
	return typeof(value) == "table" and next(value :: { [any]: any }) == nil
end

local function onFireShot(player: Player, payload: ShotCheck.Payload)
	local root = armedRoot(player, payload.weapon)
	if root == nil then
		return
	end
	if not DataService.owns(player, payload.weapon) then
		return
	end
	local now = Workspace:GetServerTimeNow()
	if not ShotCheck.timeOk(now, payload.time, WEAPONS.MaxShotAge, WEAPONS.ClockSlack) then
		return
	end
	if ShotCheck.inSafeZone(root.Position, WEAPONS.SafeRadius) then
		return
	end
	local origin = root.Position + Vector3.yAxis * WEAPONS.OriginHeight
	if RunService:IsStudio() and WEAPONS.LogShotsInStudio then
		print(`[WeaponService] {player.Name} fired {payload.weapon}`)
	end
	local shot: Shot = {
		weapon = payload.weapon,
		origin = origin,
		direction = payload.direction.Unit,
		time = payload.time,
	}
	WeaponService.ShotAccepted:Fire(player, shot)
	if shot.weapon == BLASTER_ID then
		fireBlaster(player, shot)
	elseif shot.weapon == BOW_ID then
		fireBow(player, shot)
	end
end

function WeaponService.init()
	fireLimiter = RateLimiter.new(BLASTER.FireRate, BLASTER.Burst)
	DataService.ProfileLoaded:Connect(onProfileLoaded)
	DataService.CosmeticChanged:Connect(onCosmeticChanged)
	DataService.ItemGranted:Connect(function(player: Player)
		giveOwned(player, nil)
		if player.Character then
			wearOwned(player, player.Character)
		end
	end)
	DataService.ItemRemoved:Connect(removeWeapon)
	Players.PlayerRemoving:Connect(function(player: Player)
		local trove = troves[player]
		troves[player] = nil
		charges[player] = nil
		drawnAt[player] = nil
		if trove then
			trove:Destroy()
		end
	end)
	Net.on("FireShot", {
		rate = WEAPONS.ShotRate,
		burst = WEAPONS.ShotBurst,
		validate = ShotCheck.isPayload,
	}, onFireShot)
	Net.on("DrawBow", {
		rate = WEAPONS.ShotRate,
		burst = WEAPONS.ShotBurst,
		validate = isEmpty,
	}, onDrawBow)
	RunService.Heartbeat:Connect(Arrows.step)
end

return WeaponService
