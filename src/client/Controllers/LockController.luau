--!strict
-- Base lock, client side (step 2.10b). For every plot it reads the lock
-- attributes the server sets and:
--   * makes the laser wall solid for this player while someone else's base is
--     locked (our own character's physics is ours to collide);
--   * hides the lock prompt on bases that are not ours;
--   * shows the countdown over the door.
-- All of this is display only: LockService and StealService decide.

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)

local LOCK = Config.Lock
local STEAL = Config.Steal
local player = Players.LocalPlayer

type Door = {
	wall: BasePart?,
	button: BasePart?,
	gui: BillboardGui?,
	text: TextLabel?,
}

local LockController = {}

local doors: { [Model]: Door } = {}
local sinceRefresh = 0

local function clockText(seconds: number): string
	local whole = math.max(math.ceil(seconds), 0)
	return string.format("%d:%02d", whole // 60, whole % 60)
end

local function buildLabel(door: Door, wall: BasePart)
	local gui = Instance.new("BillboardGui")
	gui.Name = "LockCountdown"
	gui.Size = LOCK.LabelSize
	gui.StudsOffsetWorldSpace = Vector3.yAxis * (wall.Size.Y / 2 + LOCK.LabelHeightStuds)
	gui.MaxDistance = LOCK.LabelMaxDistance
	gui.Adornee = wall
	gui.Enabled = false
	gui.Parent = wall
	local text = Instance.new("TextLabel")
	text.Size = UDim2.fromScale(1, 1)
	text.BackgroundTransparency = 1
	text.Font = Enum.Font.FredokaOne
	text.TextScaled = true
	text.TextStrokeColor3 = LOCK.StrokeColor
	text.TextStrokeTransparency = 0
	text.Parent = gui
	door.gui, door.text = gui, text
end

-- Parts may stream in after the plot, so look them up until found.
local function find(plot: Model, door: Door)
	if door.wall == nil then
		local wall = plot:FindFirstChild(LOCK.WallName, true)
		if wall and wall:IsA("BasePart") then
			door.wall = wall
			buildLabel(door, wall)
		end
	end
	if door.button == nil then
		local button = plot:FindFirstChild(LOCK.ButtonName, true)
		if button and button:IsA("BasePart") then
			door.button = button
		end
	end
end

local function refresh(plot: Model, door: Door, now: number)
	find(plot, door)
	local mine = plot:GetAttribute("OwnerUserId") == player.UserId
	local locked = plot:GetAttribute(STEAL.LockedAttribute) == true
	local lockUntil = plot:GetAttribute(LOCK.UntilAttribute)
	local readyAt = plot:GetAttribute(LOCK.ReadyAttribute)

	local wall = door.wall
	if wall then
		-- Revenge Mark (X2): the wall lets a victim with a free steal-back through.
		local owner = plot:GetAttribute("OwnerUserId")
		local revengeUntil = player:GetAttribute(`{Config.Defence.Revenge.RightPrefix}{owner}`)
		local revenge = typeof(revengeUntil) == "number"
			and Workspace:GetServerTimeNow() < revengeUntil
		local solid = locked and not mine and not revenge
		if wall.CanCollide ~= solid then
			wall.CanCollide = solid
		end
	end

	local button = door.button
	local prompt = if button then button:FindFirstChildOfClass("ProximityPrompt") else nil
	if prompt and prompt.Enabled ~= mine then
		prompt.Enabled = mine
	end

	local gui, text = door.gui, door.text
	if gui == nil or text == nil then
		return
	end
	local label = LOCK.ReadyText
	if locked and typeof(lockUntil) == "number" then
		label = string.format(LOCK.LockedText, clockText(lockUntil - now))
		text.TextColor3 = LOCK.LockedColor
	elseif mine and typeof(readyAt) == "number" and now < readyAt then
		label = string.format(LOCK.CooldownText, clockText(readyAt - now))
		text.TextColor3 = LOCK.CooldownColor
	end
	gui.Enabled = label ~= ""
	if text.Text ~= label then
		text.Text = label
	end
end

local function add(child: Instance)
	if child:IsA("Model") and doors[child] == nil then
		doors[child] = {}
	end
end

local function remove(child: Instance)
	local door = doors[child :: Model]
	if door then
		doors[child :: Model] = nil
		if door.gui then
			door.gui:Destroy()
		end
	end
end

function LockController.start()
	local plots = Workspace:WaitForChild("Plots")
	plots.ChildAdded:Connect(add)
	plots.ChildRemoved:Connect(remove)
	for _, child in plots:GetChildren() do
		add(child)
	end
	RunService.Heartbeat:Connect(function(dt: number)
		sinceRefresh += dt
		if sinceRefresh < LOCK.LabelRefreshSeconds then
			return
		end
		sinceRefresh = 0
		local now = Workspace:GetServerTimeNow()
		for plot, door in doors do
			refresh(plot, door, now)
		end
	end)
end

return LockController
