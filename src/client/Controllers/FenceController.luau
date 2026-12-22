--!strict
-- Only a base's owner can cross its fence with a jetpack (client only). Every
-- base gets tall invisible walls on top of its fence, solid on everyone else's
-- base and open on our own. Our own character's physics is ours, so the walls
-- exist only here. A launch pad flight passes through them all.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)

local FENCE = Config.Jetpack.Fence
local FLYING = Config.Drop.FlyingAttribute
local OWNER = "OwnerUserId"

type Wall = { part: Part, plot: Instance }

local FenceController = {}

local walls: { [BasePart]: Wall } = {} -- a base's fence part -> the wall on it
local plotWatches: { [Instance]: RBXScriptConnection } = {}
local folder: Folder
local plots: Instance
local flying = false -- on a launch pad flight

local function refreshWall(wall: Wall)
	local mine = wall.plot:GetAttribute(OWNER) == Players.LocalPlayer.UserId
	wall.part.CanCollide = not flying and not mine
end

local function refreshAll()
	for _, wall in walls do
		refreshWall(wall)
	end
end

local function watchPlot(plot: Instance)
	if plotWatches[plot] == nil then
		-- Bases change hands as players join and leave.
		plotWatches[plot] = plot:GetAttributeChangedSignal(OWNER):Connect(refreshAll)
	end
end

local function unwatchPlot(plot: Instance)
	local watch = plotWatches[plot]
	if watch then
		plotWatches[plot] = nil
		watch:Disconnect()
	end
end

local function add(item: Instance)
	if not item:IsA("BasePart") or walls[item] or table.find(FENCE.Parts, item.Name) == nil then
		return
	end
	local plot: Instance = item
	while plot.Parent and plot.Parent ~= plots do
		plot = plot.Parent
	end
	local size = item.Size
	local part = Instance.new("Part")
	part.Name = "FenceWall"
	part.Size = Vector3.new(
		math.max(size.X, FENCE.Thickness),
		FENCE.Height,
		math.max(size.Z, FENCE.Thickness)
	)
	part.CFrame = item.CFrame * CFrame.new(0, (size.Y + FENCE.Height) / 2, 0)
	part.Anchored = true
	part.Transparency = 1
	part.CanQuery, part.CanTouch, part.CastShadow = false, false, false
	local wall: Wall = { part = part, plot = plot }
	refreshWall(wall)
	part.Parent = folder
	walls[item] = wall
end

local function remove(item: Instance)
	local wall = walls[item :: BasePart]
	if wall then
		walls[item :: BasePart] = nil
		wall.part:Destroy()
	end
end

local function watchCharacter(character: Model)
	local function refresh()
		flying = character:GetAttribute(FLYING) ~= nil
		refreshAll()
	end
	-- The connection goes with the character when it is destroyed.
	character:GetAttributeChangedSignal(FLYING):Connect(refresh)
	refresh()
end

function FenceController.start()
	folder = Instance.new("Folder")
	folder.Name = "FenceWalls"
	folder.Parent = Workspace

	plots = Workspace:WaitForChild("Plots")
	plots.ChildAdded:Connect(watchPlot)
	plots.ChildRemoved:Connect(unwatchPlot)
	for _, plot in plots:GetChildren() do
		watchPlot(plot)
	end
	plots.DescendantAdded:Connect(add)
	plots.DescendantRemoving:Connect(remove)
	for _, item in plots:GetDescendants() do
		add(item)
	end

	local player = Players.LocalPlayer
	player.CharacterAdded:Connect(watchCharacter)
	if player.Character then
		watchCharacter(player.Character)
	end
end

return FenceController
