--!strict
-- Weapon base (step C1). Gives every owned weapon as a Tool on each spawn,
-- re-equips the one last held (saved in the profile) and takes FireShot
-- intents.
--
-- A shot is accepted when the player owns and holds the weapon, the time is
-- recent and the player is outside the hub's safe zone. The server builds the
-- shot from the character's own position and ShotAccepted announces it.
--
-- Bubble Blaster (C2): the server holds the fire rate and magazine, tests the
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

local Config = require(ReplicatedStorage.Shared.Config)
local Magazine = require(ReplicatedStorage.Shared.Math.Magazine)
local Net = require(ReplicatedStorage.Shared.Net)
local ShotCheck = require(ReplicatedStorage.Shared.Math.ShotCheck)
local RateLimiter = require(ReplicatedStorage.Shared.Util.RateLimiter)
local Signal = require(ReplicatedStorage.Shared.Util.Signal)
local Trove = require(ReplicatedStorage.Shared.Util.Trove)
local Types = require(ReplicatedStorage.Shared.Types)
local Arrows = require(ServerScriptService.Server.Weapons.Arrows)
local BubbleService = require(ServerScriptService.Server.Services.BubbleService)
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
local ID_ATTRIBUTE = "WeaponId"
local TEMPLATE_FOLDER = "Weapons"

local WeaponService = {}

-- Fires for every accepted shot.
WeaponService.ShotAccepted = Signal.new() :: Signal.Signal<Player, Shot>

local troves: { [Player]: Trove.Trove } = {}
local magazines: { [Player]: Magazine.State } = {}
local drawnAt: { [Player]: number } = {} -- server time each draw began
local fireLimiter: RateLimiter.RateLimiter

local function weaponIdOf(instance: Instance): string?
	if not instance:IsA("Tool") then
		return nil
	end
	local id = instance:GetAttribute(ID_ATTRIBUTE)
	return if typeof(id) == "string" then id else nil
end

local function buildTool(id: string): Tool
	local folder = ServerStorage:FindFirstChild(TEMPLATE_FOLDER)
	local template = if folder then folder:FindFirstChild(id) else nil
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
			local tool = buildTool(id)
			tool.Parent = backpack
			if id == wanted then
				result = tool
			end
		end
	end
	return result
end

local function magazineOf(player: Player): Magazine.State
	local state = magazines[player]
	if state == nil then
		state = Magazine.new(BLASTER.Magazine)
		magazines[player] = state
	end
	return state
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
	local held = giveOwned(player, data.weapon)
	if held then
		humanoid:EquipTool(held)
	end
	-- Remember whatever is held next.
	trove:Connect(character.ChildAdded, function(child: Instance)
		local id = weaponIdOf(child)
		if id then
			DataService.setWeapon(player, id)
		end
	end)
end

local function onProfileLoaded(player: Player)
	if troves[player] then
		return
	end
	local trove = Trove.new()
	troves[player] = trove
	trove:Connect(player.CharacterAdded, function(character: Model)
		magazines[player] = nil -- a new character starts loaded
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
	local state = magazineOf(player)
	local result: Types.ShotResultPayload = {
		shooterId = player.UserId,
		weapon = shot.weapon,
		time = shot.time,
		origin = shot.origin,
		hitPoint = hitPoint,
		bubbleId = bubbleId,
		ammo = state.ammo,
		reloadLeft = if state.reloadedAt then math.max(state.reloadedAt - now, 0) else nil,
	}
	Net.fire(player, "ShotResult", result)
	if hitPoint == nil then
		return
	end
	local seen = table.clone(result)
	seen.ammo = nil
	seen.reloadLeft = nil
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
		and Magazine.take(
			magazineOf(player),
			now,
			BLASTER.Magazine,
			BLASTER.ReloadTime,
			BLASTER.ReloadSlack
		)
	if not loaded then
		sendResult(player, shot, nil, nil, now)
		return
	end

	local bubbleId, distance = BubbleService.raycast(
		shot.origin,
		shot.direction,
		BLASTER.Range,
		math.min(shot.time, now),
		BLASTER.Forgiveness,
		BLASTER.HitPadding
	)
	local pop = if bubbleId then BubbleService.pop(player, bubbleId) else nil
	local reach = if pop then distance :: number else BLASTER.Range
	sendResult(
		player,
		shot,
		shot.origin + shot.direction * reach,
		if pop then bubbleId else nil,
		now
	)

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
	end
end

local function onReload(player: Player)
	if armedRoot(player, BLASTER_ID) then
		Magazine.reload(
			magazineOf(player),
			Workspace:GetServerTimeNow(),
			BLASTER.Magazine,
			BLASTER.ReloadTime
		)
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
	DataService.ItemGranted:Connect(function(player: Player)
		giveOwned(player, nil)
	end)
	Players.PlayerRemoving:Connect(function(player: Player)
		local trove = troves[player]
		troves[player] = nil
		magazines[player] = nil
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
	Net.on("Reload", {
		rate = WEAPONS.ShotRate,
		burst = WEAPONS.ShotBurst,
		validate = isEmpty,
	}, onReload)
	Net.on("DrawBow", {
		rate = WEAPONS.ShotRate,
		burst = WEAPONS.ShotBurst,
		validate = isEmpty,
	}, onDrawBow)
	RunService.Heartbeat:Connect(Arrows.step)
end

return WeaponService
