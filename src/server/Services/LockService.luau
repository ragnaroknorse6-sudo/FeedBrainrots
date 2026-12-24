--!strict
-- Base lock (step 2.10b). The owner holds the prompt on their base's
-- LockButton: the base locks for its Config.Upgrades.LockTime tier, then the button
-- recharges for CooldownSeconds. While locked the plot's Config.Steal
-- LockedAttribute is true, which StealService refuses steals on and clients
-- hide steal prompts for. The laser wall turns visible here; clients make it
-- solid for everyone but the owner (their characters' physics is their own),
-- so the attribute, not the wall, is the real guard.
--
-- Only the server starts or ends a lock; the prompt is a ProximityPrompt, so
-- no remote is added. The owner check, distance and cooldown are checked here.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Signal = require(ReplicatedStorage.Shared.Util.Signal)
local Trove = require(ReplicatedStorage.Shared.Util.Trove)
local DataService = require(ServerScriptService.Server.Services.DataService)
local PlotService = require(ServerScriptService.Server.Services.PlotService)

local LOCK = Config.Lock
local STEAL = Config.Steal

type Door = {
	plot: Model,
	wall: BasePart?,
	trove: Trove.Trove,
	token: number, -- bumps on every lock, so an old unlock timer does nothing
}

local LockService = {}

-- Fires when an owner locks their base with the button.
LockService.Locked = Signal.new() :: Signal.Signal<Player>

local doors: { [Player]: Door } = {}

local function toast(player: Player, text: string)
	Net.fire(player, "Toast", { text = text })
end

local function setLocked(door: Door, on: boolean)
	door.plot:SetAttribute(STEAL.LockedAttribute, on)
	if door.wall then
		door.wall.Transparency = if on
			then LOCK.WallLockedTransparency
			else LOCK.WallOpenTransparency
	end
end

-- How long this player's lock lasts: the highest lock tier they own (2.10c).
local function lockSeconds(player: Player): number
	local track = Config.Upgrades.LockTime
	for tier = #track.seconds, 2, -1 do
		if DataService.owns(player, `{track.itemPrefix}{tier}`) then
			return track.seconds[tier]
		end
	end
	return track.seconds[1]
end

-- Locks for `seconds` from now. An already longer lock is kept.
local function lockFor(player: Player, door: Door, seconds: number, cooldown: number)
	local now = Workspace:GetServerTimeNow()
	local running = door.plot:GetAttribute(LOCK.UntilAttribute)
	if typeof(running) == "number" then
		seconds = math.max(seconds, running - now)
	end
	door.token += 1
	local token = door.token
	door.plot:SetAttribute(LOCK.UntilAttribute, now + seconds)
	door.plot:SetAttribute(LOCK.ReadyAttribute, now + seconds + cooldown)
	setLocked(door, true)
	door.trove:Add(task.delay(seconds, function()
		if doors[player] == door and door.token == token then
			setLocked(door, false)
		end
	end))
end

-- A bought lock (5.2): works during the cooldown too.
function LockService.lockNow(player: Player, seconds: number): boolean
	local door = doors[player]
	if door == nil then
		return false
	end
	lockFor(player, door, seconds, LOCK.CooldownSeconds)
	return true
end

local function press(player: Player, owner: Player, door: Door, button: BasePart)
	local character = player.Character
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	if player ~= owner or root == nil or not root:IsA("BasePart") then
		return
	end
	if (root.Position - button.Position).Magnitude > LOCK.UseRadius * Config.Plot.Scale then
		return
	end
	local now = Workspace:GetServerTimeNow()
	local readyAt = door.plot:GetAttribute(LOCK.ReadyAttribute)
	if typeof(readyAt) == "number" and now < readyAt then
		toast(player, LOCK.CooldownToast)
		return
	end
	lockFor(player, door, lockSeconds(player), LOCK.CooldownSeconds)
	LockService.Locked:Fire(player)
	toast(player, LOCK.LockedToast)
end

local function clear(plot: Model, wall: BasePart?)
	plot:SetAttribute(STEAL.LockedAttribute, nil)
	plot:SetAttribute(LOCK.UntilAttribute, nil)
	plot:SetAttribute(LOCK.ReadyAttribute, nil)
	if wall then
		wall.Transparency = LOCK.WallOpenTransparency
	end
end

local function teardown(player: Player)
	local door = doors[player]
	if door then
		doors[player] = nil
		door.trove:Destroy()
		clear(door.plot, door.wall) -- plots are reused by the next player
	end
end

local function setup(player: Player, plot: Model)
	teardown(player)
	local button = plot:FindFirstChild(LOCK.ButtonName, true)
	local wall = plot:FindFirstChild(LOCK.WallName, true)
	if button == nil or not button:IsA("BasePart") then
		warn(`[LockService] {plot.Name} has no {LOCK.ButtonName}: no lock`)
		return
	end
	local wallPart = if wall and wall:IsA("BasePart") then wall else nil
	if wallPart == nil then
		warn(`[LockService] {plot.Name} has no {LOCK.WallName}`)
	else
		wallPart.CanCollide = false -- clients make it solid for non-owners
		wallPart.Color = LOCK.WallColor
	end
	clear(plot, wallPart)

	local door: Door = { plot = plot, wall = wallPart, trove = Trove.new(), token = 0 }
	doors[player] = door

	local prompt = Instance.new("ProximityPrompt")
	prompt.ActionText = LOCK.ActionText
	prompt.ObjectText = LOCK.ObjectText
	prompt.HoldDuration = LOCK.PromptHold
	prompt.MaxActivationDistance = LOCK.PromptDistance * Config.Plot.Scale
	prompt.RequiresLineOfSight = false
	prompt.Parent = button
	door.trove:Add(prompt)
	door.trove:Connect(prompt.Triggered, function(user: Player)
		press(user, player, door, button)
	end)
end

function LockService.init()
	PlotService.PlotAdded:Connect(setup)
	Players.PlayerRemoving:Connect(teardown)
end

function LockService.start()
	-- Plots claimed before init ran (Studio).
	for _, player in Players:GetPlayers() do
		local plot = PlotService.getPlot(player)
		if plot and doors[player] == nil then
			setup(player, plot)
		end
	end
end

return LockService
