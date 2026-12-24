--!strict
-- Tells the goal pill when the nearest bubble machine is about to fire, and
-- while its bubbles are out.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Generators = require(script.Parent.Parent.Bubbles.Generators)
local WaveFeed = require(script.Parent.Parent.Bubbles.WaveFeed)
local Goal = require(script.Parent.Parent.UI.Goal)
local GuideController = require(script.Parent.GuideController)

local LOOK = Config.Hud.Goal

local WaveHudController = {}

local generators: { [Model]: number } = {} -- model -> GeneratorId

local function nearest(from: Vector3): number?
	local best: number? = nil
	local bestDistance: number = LOOK.WaveRange
	for model, id in generators do
		if model.Parent == nil then
			continue
		end
		local distance = (model:GetPivot().Position - from).Magnitude
		if distance < bestDistance then
			best, bestDistance = id, distance
		end
	end
	return best
end

local function guide()
	GuideController.go("Bubbles")
end

local function refresh()
	local character = Players.LocalPlayer.Character
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	local id = if root and root:IsA("BasePart") then nearest(root.Position) else nil
	local wave = if id then WaveFeed.get(id) else nil
	if wave == nil then
		Goal.set("Wave", nil)
		return
	end
	local left = wave.fireAt - Workspace:GetServerTimeNow()
	if left > 0 and left <= LOOK.WaveSeconds then
		Goal.set("Wave", {
			icon = "bub",
			text = string.format(LOOK.WaveText, math.ceil(left)),
			progress = 1 - left / LOOK.WaveSeconds,
			onClick = guide,
		})
	elseif left <= 0 and -left <= wave.count * wave.spacing then
		Goal.set("Wave", { icon = "bub", text = LOOK.WaveNowText, onClick = guide })
	else
		Goal.set("Wave", nil)
	end
end

function WaveHudController.start()
	Generators.observe(function(model, id)
		generators[model] = id
	end)
	while true do
		refresh()
		task.wait(LOOK.RefreshSeconds)
	end
end

return WaveHudController
