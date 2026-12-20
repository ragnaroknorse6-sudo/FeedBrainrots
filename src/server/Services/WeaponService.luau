--!strict
-- Weapon base (step C1). Gives every owned weapon as a Tool on each spawn,
-- re-equips the one last held (saved in the profile) and takes FireShot
-- intents.
--
-- A shot is accepted when the player owns and holds the weapon, the time is
-- recent and the player is outside the hub's safe zone. The server builds the
-- shot from the character's own position; ShotAccepted hands it to the
-- weapons (C2, C3), which test what it hits.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local ServerScriptService = game:GetService("ServerScriptService")
local ServerStorage = game:GetService("ServerStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local ShotCheck = require(ReplicatedStorage.Shared.Math.ShotCheck)
local Signal = require(ReplicatedStorage.Shared.Util.Signal)
local Trove = require(ReplicatedStorage.Shared.Util.Trove)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)

type PlayerData = Types.PlayerData

export type Shot = {
	weapon: string,
	origin: Vector3,
	direction: Vector3,
	time: number,
}

local WEAPONS = Config.Weapons
local ID_ATTRIBUTE = "WeaponId"
local TEMPLATE_FOLDER = "Weapons"

local WeaponService = {}

-- Fires for every accepted shot.
WeaponService.ShotAccepted = Signal.new() :: Signal.Signal<Player, Shot>

local troves: { [Player]: Trove.Trove } = {}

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
		-- The new Backpack is there by the next resume.
		task.defer(onCharacter, player, character)
	end)
	local character = player.Character
	if character then
		task.spawn(onCharacter, player, character)
	end
end

local function onFireShot(player: Player, payload: ShotCheck.Payload)
	local character = player.Character
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
	if character == nil or root == nil or not root:IsA("BasePart") then
		return
	end
	if humanoid == nil or humanoid.Health <= 0 then
		return
	end
	local held = character:FindFirstChildOfClass("Tool")
	if held == nil or weaponIdOf(held) ~= payload.weapon then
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
	WeaponService.ShotAccepted:Fire(player, {
		weapon = payload.weapon,
		origin = origin,
		direction = payload.direction.Unit,
		time = payload.time,
	})
end

function WeaponService.init()
	DataService.ProfileLoaded:Connect(onProfileLoaded)
	DataService.ItemGranted:Connect(function(player: Player)
		giveOwned(player, nil)
	end)
	Players.PlayerRemoving:Connect(function(player: Player)
		local trove = troves[player]
		troves[player] = nil
		if trove then
			trove:Destroy()
		end
	end)
	Net.on("FireShot", {
		rate = WEAPONS.ShotRate,
		burst = WEAPONS.ShotBurst,
		validate = ShotCheck.isPayload,
	}, onFireShot)
end

return WeaponService
