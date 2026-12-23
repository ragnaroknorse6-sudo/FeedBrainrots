--!strict
-- The one carried-item system (step C4; stealing, X1, reuses it). A player
-- carries at most one Item. While carrying they are slowed, and their
-- character has the CarryKind attribute (clients draw it and change the
-- parachute). The server watches each carrier:
--   * on their own plot's collect pad: item.deliver
--   * in the cloud sea, or dead: item.drop at their last safe ground spot
--   * left the server: item.lost

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local Carry = require(ReplicatedStorage.Shared.Math.Carry)
local Config = require(ReplicatedStorage.Shared.Config)
local Trove = require(ReplicatedStorage.Shared.Util.Trove)
local PlotService = require(ServerScriptService.Server.Services.PlotService)
local SpeedService = require(ServerScriptService.Server.Services.SpeedService)

local CARRY = Config.Carry

export type Item = {
	kind: string,
	aura: string?, -- all that others may learn about it
	deliver: (player: Player) -> boolean, -- false: keep carrying
	drop: (player: Player, ground: Vector3) -> (),
	lost: () -> (),
}

type Carried = {
	item: Item,
	character: Model,
	humanoid: Humanoid,
	root: BasePart,
	walkSpeed: number, -- to give back
	safe: Vector3, -- the last ground stood on
	retryAt: number,
	trove: Trove.Trove,
}

local CarryService = {}

local carried: { [Player]: Carried } = {}
local elapsed = 0

local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Exclude
params.RespectCanCollide = true

-- The ground within `depth` studs below `position`, ignoring characters and
-- anything in the cloud sea. Also returns the part hit.
function CarryService.groundUnder(position: Vector3, depth: number): (Vector3?, BasePart?)
	local exclude: { Instance } = {}
	for _, player in Players:GetPlayers() do
		if player.Character then
			table.insert(exclude, player.Character)
		end
	end
	params.FilterDescendantsInstances = exclude
	local hit = Workspace:Raycast(position, Vector3.yAxis * -depth, params)
	if hit == nil or Carry.fallen(hit.Position, Config.World.CloudSeaHeight, CARRY.VoidMargin) then
		return nil, nil
	end
	return hit.Position, hit.Instance
end

-- The living character parts of a player, or nil.
local function body(player: Player): (Model?, Humanoid?, BasePart?)
	local character = player.Character
	local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	if humanoid == nil or humanoid.Health <= 0 or root == nil or not root:IsA("BasePart") then
		return nil, nil, nil
	end
	return character, humanoid, root
end

-- The root of a player who could take an item now, or nil.
function CarryService.freeRoot(player: Player): BasePart?
	if carried[player] then
		return nil
	end
	local _, _, root = body(player)
	return root
end

function CarryService.isCarrying(player: Player): boolean
	return carried[player] ~= nil
end

-- Ends the carry and gives the character its speed back.
local function release(player: Player): Carried?
	local state = carried[player]
	if state == nil then
		return nil
	end
	carried[player] = nil
	state.trove:Destroy()
	state.humanoid.WalkSpeed = state.walkSpeed
	state.character:SetAttribute(CARRY.Attribute, nil)
	state.character:SetAttribute(CARRY.AuraAttribute, nil)
	return state
end

local function drop(player: Player)
	local state = release(player)
	if state then
		state.item.drop(player, state.safe)
	end
end

-- Ends the carry as if the player had fallen: the item's drop runs.
function CarryService.forceDrop(player: Player)
	drop(player)
end

-- Puts `item` in the player's arms. `ground` is where it goes back to if they
-- fall before standing anywhere. False if they can't carry it.
function CarryService.give(player: Player, item: Item, ground: Vector3): boolean
	local character, humanoid, root = body(player)
	if carried[player] or character == nil or humanoid == nil or root == nil then
		return false
	end
	local trove = Trove.new()
	local state: Carried = {
		item = item,
		character = character,
		humanoid = humanoid,
		root = root,
		walkSpeed = humanoid.WalkSpeed,
		safe = ground,
		retryAt = 0,
		trove = trove,
	}
	carried[player] = state
	humanoid.WalkSpeed *= CARRY.SpeedFactor
	character:SetAttribute(CARRY.Attribute, item.kind)
	character:SetAttribute(CARRY.AuraAttribute, item.aura)

	trove:Connect(humanoid.Died, function()
		drop(player)
	end)
	trove:Connect(player.CharacterRemoving, function()
		-- Leaving also removes the character: PlayerRemoving handles that.
		task.defer(function()
			if carried[player] == state and player.Parent == Players then
				drop(player)
			end
		end)
	end)
	return true
end

-- Whether the position is over the collect pad of the player's own plot.
local function onOwnPad(player: Player, position: Vector3): boolean
	local plot = PlotService.getPlot(player)
	local pad = if plot then plot:FindFirstChild(Config.Income.PadName, true) else nil
	if pad == nil then
		return false
	end
	local function over(instance: Instance): boolean
		if not instance:IsA("BasePart") then
			return false
		end
		local cf, half = instance.CFrame, instance.Size / 2
		local reach = cf.RightVector:Abs() * half.X
			+ cf.UpVector:Abs() * half.Y
			+ cf.LookVector:Abs() * half.Z
		return Carry.onPad(position, cf.Position, reach, CARRY.PadMargin, CARRY.PadHeight)
	end
	if over(pad) then
		return true
	end
	for _, part in pad:GetDescendants() do
		if over(part) then
			return true
		end
	end
	return false
end

local function check(player: Player, state: Carried, now: number)
	-- Before anything trusts the position: someone who jumped is put back and
	-- drops the item (init), so a teleport onto the pad never delivers.
	if not SpeedService.verify(player) then
		return
	end
	local position = state.root.Position
	if Carry.fallen(position, Config.World.CloudSeaHeight, CARRY.VoidMargin) then
		drop(player)
		return
	end
	if state.character:GetAttribute(Config.Drop.FlyingAttribute) == nil then
		local ground = CarryService.groundUnder(position, CARRY.SafeProbeStuds)
		state.safe = ground or state.safe
	end
	if now >= state.retryAt and onOwnPad(player, position) then
		if state.item.deliver(player) then
			release(player)
		else
			state.retryAt = now + CARRY.RetrySeconds
		end
	end
end

local function step(dt: number)
	elapsed += dt
	if elapsed < CARRY.CheckSeconds then
		return
	end
	elapsed = 0
	local now = os.clock()
	for player, state in carried do
		check(player, state, now)
	end
end

function CarryService.init()
	Players.PlayerRemoving:Connect(function(player: Player)
		local state = release(player)
		if state then
			state.item.lost()
		end
	end)
	SpeedService.MovedTooFar:Connect(drop)
	RunService.Heartbeat:Connect(step)
end

return CarryService
