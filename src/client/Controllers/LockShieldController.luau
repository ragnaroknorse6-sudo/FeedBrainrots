--!strict
-- Puts the Arcane Shield (Effects/ArcaneShield) over every locked base near the
-- camera. Display only: it reads the plot's Config.Steal LockedAttribute, which
-- the server sets.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local ArcaneShield = require(script.Parent.Parent.Effects.ArcaneShield)
local Config = require(ReplicatedStorage.Shared.Config)

local SHIELD = Config.LockShield
local LOCKED = Config.Steal.LockedAttribute

local LockShieldController = {}

local shields: { [Model]: ArcaneShield.ArcaneShield } = {}
local stepping: RBXScriptConnection? = nil
local folder: Folder

local function step(dt: number)
	for plot, shield in shields do
		if not shield:step(dt) then
			shield:destroy()
			shields[plot] = nil
		end
	end
	if next(shields) == nil and stepping then
		stepping:Disconnect()
		stepping = nil
	end
end

local function drop(plot: Model)
	local shield = shields[plot]
	if shield then
		shield:destroy()
		shields[plot] = nil
	end
end

local function refresh(plot: Model, eye: Vector3)
	local shield = shields[plot]
	local pivot = plot:GetPivot()
	local distance = (pivot.Position - eye).Magnitude
	local locked = plot:GetAttribute(LOCKED) == true
	if shield and (distance > SHIELD.HideDistance or (locked and shield.falling)) then
		drop(plot) -- out of sight, or locked again as it fell (a new one rises next check)
	elseif not locked then
		if shield then
			shield:fall()
		end
	elseif shield == nil and distance <= SHIELD.ShowDistance then
		shields[plot] = ArcaneShield.new(pivot, folder)
		if stepping == nil then
			stepping = RunService.PreRender:Connect(step)
		end
	end
end

function LockShieldController.start()
	folder = Instance.new("Folder")
	folder.Name = "LockShields"
	folder.Parent = Workspace

	task.spawn(ArcaneShield.prepare)
	local plots = Workspace:WaitForChild("Plots")
	plots.ChildRemoved:Connect(function(child: Instance)
		drop(child :: Model)
	end)
	while true do
		task.wait(SHIELD.CheckSeconds)
		local camera = Workspace.CurrentCamera
		if camera then
			local eye = camera.CFrame.Position
			for _, plot in plots:GetChildren() do
				if plot:IsA("Model") then
					refresh(plot, eye)
				end
			end
		end
	end
end

return LockShieldController
