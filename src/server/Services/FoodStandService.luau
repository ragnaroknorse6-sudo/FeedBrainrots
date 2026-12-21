--!strict
-- The free food stand in each base (step 2.6e). Built from code next to the
-- incubators when a player's base exists. The owner uses it (hold the prompt)
-- to take Config.FoodStand.Amount of a food through FeedService.giveFood; the
-- stand then restocks for IntervalSeconds. The server owns the timer, the
-- owner check and the distance check; the prompt is only a convenience.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Trove = require(ReplicatedStorage.Shared.Util.Trove)
local Types = require(ReplicatedStorage.Shared.Types)
local FeedService = require(ServerScriptService.Server.Services.FeedService)
local PlotService = require(ServerScriptService.Server.Services.PlotService)

local STAND = Config.FoodStand

type Stand = {
	folder: Folder,
	base: Part,
	prompt: ProximityPrompt,
	trove: Trove.Trove,
	readyAt: number, -- server time
}

local FoodStandService = {}

local stands: { [Player]: Stand } = {}

local function toast(player: Player, text: string)
	Net.fire(player, "Toast", { text = text })
end

local function setReady(stand: Stand, ready: boolean)
	stand.prompt.Enabled = ready
	stand.base:SetAttribute(STAND.ReadyAtAttribute, stand.readyAt)
end

local function onUse(player: Player, owner: Player, stand: Stand)
	local character = player.Character
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	if player ~= owner or root == nil or not root:IsA("BasePart") then
		return
	end
	local reach = STAND.UseRadius * Config.Plot.Scale
	if (root.Position - stand.base.Position).Magnitude > reach then
		return
	end
	local now = Workspace:GetServerTimeNow()
	if now < stand.readyAt then
		toast(player, STAND.WaitToast)
		return
	end
	local added = FeedService.giveFood(player, STAND.FoodId :: Types.FoodId, STAND.Amount)
	if added <= 0 then
		toast(player, STAND.FullToast) -- full hands do not start the wait
		return
	end
	stand.readyAt = now + STAND.IntervalSeconds
	setReady(stand, false)
	stand.trove:Add(task.delay(STAND.IntervalSeconds, function()
		if stands[owner] == stand then
			setReady(stand, true)
		end
	end))
end

local function build(player: Player, plot: Model): Stand
	local scale = Config.Plot.Scale
	local pivot = plot:GetPivot()
	local origin = CFrame.new(pivot.Position) * pivot.Rotation
	-- The base template marks the spot with an invisible FoodStandSpot part
	-- (already scaled with the plot): stand on it, facing its way.
	local spot = plot:FindFirstChild(STAND.SpotName, true)
	local size: Vector3
	local frame: CFrame
	if spot and spot:IsA("BasePart") then
		size = Vector3.new(
			spot.Size.X * STAND.SpotFit,
			STAND.Height * scale,
			spot.Size.Z * STAND.SpotFit
		)
		local topY = spot.Position.Y + spot.Size.Y / 2
		frame = CFrame.new(spot.Position.X, topY + size.Y / 2, spot.Position.Z)
			* spot.CFrame.Rotation
	else
		warn(`[FoodStandService] {plot.Name} has no {STAND.SpotName}: using the offset`)
		size = STAND.Size * scale
		local position = (origin * CFrame.new(STAND.Offset * scale)).Position
		frame = CFrame.new(position.X, pivot.Position.Y + size.Y / 2, position.Z) * origin.Rotation
	end

	local folder = Instance.new("Folder")
	folder.Name = STAND.Folder
	local base = Instance.new("Part")
	base.Name = "FoodStand"
	base.Size = size
	base.Color = STAND.Color
	base.Material = Enum.Material.WoodPlanks
	base.Anchored = true
	base.CFrame = frame
	base.Parent = folder

	local topSize =
		Vector3.new(size.X * STAND.TopFit.X, STAND.TopHeight * scale, size.Z * STAND.TopFit.Y)
	local top = Instance.new("Part")
	top.Name = "Crumbs"
	top.Size = topSize
	top.Color = STAND.TopColor
	top.Material = Enum.Material.SmoothPlastic
	top.Anchored = true
	top.CanCollide = false
	top.CanQuery = false
	top.CanTouch = false
	top.CFrame = base.CFrame * CFrame.new(0, size.Y / 2 + topSize.Y / 2, 0)
	top.Parent = folder

	local prompt = Instance.new("ProximityPrompt")
	prompt.ActionText = STAND.ActionText
	prompt.ObjectText = STAND.ObjectText
	prompt.HoldDuration = STAND.PromptHold
	prompt.MaxActivationDistance = STAND.PromptDistance * scale
	prompt.RequiresLineOfSight = false
	prompt.Parent = base

	local stand: Stand = {
		folder = folder,
		base = base,
		prompt = prompt,
		trove = Trove.new(),
		readyAt = 0,
	}
	stand.trove:Connect(prompt.Triggered, function(user: Player)
		onUse(user, player, stand)
	end)
	base:SetAttribute(STAND.ReadyAtAttribute, 0)
	folder.Parent = plot
	return stand
end

local function ensure(player: Player)
	if stands[player] then
		return
	end
	local plot = PlotService.getPlot(player)
	if plot then
		stands[player] = build(player, plot)
	end
end

local function teardown(player: Player)
	local stand = stands[player]
	if stand then
		stands[player] = nil
		stand.trove:Destroy()
		stand.folder:Destroy()
	end
end

function FoodStandService.init()
	PlotService.PlotAdded:Connect(ensure)
	Players.PlayerRemoving:Connect(teardown)
end

function FoodStandService.start()
	Players.PlayerAdded:Connect(ensure)
	for _, player in Players:GetPlayers() do
		ensure(player)
	end
end

return FoodStandService
