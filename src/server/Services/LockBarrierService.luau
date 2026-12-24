--!strict
-- The server's side of the shield wall over a locked base (Util/LockBarrier).
-- Each client stops its own player at the shield; anyone found well inside
-- without the right to be there is put back outside.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local LockBarrier = require(ReplicatedStorage.Shared.Util.LockBarrier)
local DefenceService = require(ServerScriptService.Server.Services.DefenceService)
local PlotService = require(ServerScriptService.Server.Services.PlotService)
local SpeedService = require(ServerScriptService.Server.Services.SpeedService)

local BARRIER = Config.LockShield.Barrier

local LockBarrierService = {}

type Watch = { plot: Model, barrier: LockBarrier.LockBarrier }

-- Per visitor, then per base owner: who was already inside differs by visitor.
local watches: { [Player]: { [Player]: Watch } } = {}

local function check(visitor: Player, owner: Player, plot: Model)
	local character = visitor.Character
	local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	if humanoid == nil or humanoid.Health <= 0 or root == nil or not root:IsA("BasePart") then
		return
	end
	local mine = watches[visitor]
	if mine == nil then
		mine = {}
		watches[visitor] = mine
	end
	local watch = mine[owner]
	if watch == nil or watch.plot ~= plot then
		watch = { plot = plot, barrier = LockBarrier.new(plot, BARRIER.ServerSlack) }
		mine[owner] = watch
	end
	local out = watch.barrier:check(root.Position, function()
		return DefenceService.hasRevenge(visitor, owner)
	end)
	if out then
		root.CFrame = root.CFrame.Rotation + out
		root.AssemblyLinearVelocity = Vector3.zero
		SpeedService.teleported(visitor)
	end
end

function LockBarrierService.init()
	Players.PlayerRemoving:Connect(function(player: Player)
		watches[player] = nil
		for _, mine in watches do
			mine[player] = nil
		end
	end)
end

function LockBarrierService.start()
	while true do
		task.wait(BARRIER.ServerSeconds)
		local players = Players:GetPlayers()
		for _, owner in players do
			local plot = PlotService.getPlot(owner)
			if plot == nil then
				continue
			end
			for _, visitor in players do
				if visitor ~= owner then
					check(visitor, owner, plot)
				end
			end
		end
	end
end

return LockBarrierService
