--!strict
-- The tutorial arrow (step 3.1): the pointer (UI/Pointer) to what the current
-- step is about and one line of text. Which step it is comes
-- from the server. The "Steal this?" hint uses the same arrow.

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local CreatureInfo = require(script.Parent.Parent.Creatures.CreatureInfo)
local Config = require(ReplicatedStorage.Shared.Config)
local Goal = require(script.Parent.Parent.UI.Goal)
local Pointer = require(script.Parent.Parent.UI.Pointer)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)

local TUTORIAL = Config.Tutorial
local HUD = TUTORIAL.Hud
local STEPS = TUTORIAL.Steps

local TutorialController = {}

local player = Players.LocalPlayer
local step = #STEPS -- finished steps; no arrow until the server says otherwise
local hintOwner: number? = nil
local hintUntil = 0

local showing = false

local function plotOf(userId: number): Model?
	local plots = Workspace:FindFirstChild("Plots")
	for _, plot in if plots then plots:GetChildren() else {} do
		if plot:IsA("Model") and plot:GetAttribute("OwnerUserId") == userId then
			return plot
		end
	end
	return nil
end

local function positionOf(instance: Instance?): Vector3?
	if instance == nil then
		return nil
	elseif instance:IsA("BasePart") then
		return instance.Position
	elseif instance:IsA("Model") then
		return instance:GetPivot().Position
	end
	return nil
end

local function nearest(tag: string, eye: Vector3, accept: ((Instance) -> boolean)?): Vector3?
	local best: Vector3?, distance = nil, math.huge
	for _, instance in CollectionService:GetTagged(tag) do
		local position = if accept == nil or accept(instance) then positionOf(instance) else nil
		if position and (position - eye).Magnitude < distance then
			best, distance = position, (position - eye).Magnitude
		end
	end
	return best
end

local function holdsCapsule(): boolean
	local character = player.Character
	return character ~= nil and character:GetAttribute(Config.Carry.Attribute) == "Capsule"
end

local function targetPosition(kind: string, eye: Vector3): Vector3?
	if kind == "Generator" then
		return nearest(Config.Bubbles.Generator.Tag, eye)
	elseif kind == "Creature" then
		return nearest(Config.Plot.Roam.Tag, eye, CreatureInfo.isMine)
	end
	local plot = plotOf(player.UserId)
	if kind == "Home" and not holdsCapsule() then
		return nearest(Config.Bubbles.Generator.Tag, eye)
	elseif kind == "Incubator" then
		local folder = if plot then plot:FindFirstChild("Incubators") else nil
		return if folder then positionOf(folder:FindFirstChild("UseZone", true)) else nil
	end
	-- Capsules are handed in at the pad too.
	local name = if kind == "Pad" or kind == "Home"
		then Config.Income.PadName
		else Config.Lock.ButtonName
	return if plot then positionOf(plot:FindFirstChild(name, true)) else nil
end

local function refresh()
	local character = player.Character
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	local text: string? = nil
	local target: Vector3? = nil
	if root and root:IsA("BasePart") then
		local current = STEPS[step + 1]
		if hintOwner and os.clock() < hintUntil then
			text = TUTORIAL.StealHint.Text
			target = positionOf(plotOf(hintOwner))
		elseif current then
			local words = if current.event == "Deliver" and not holdsCapsule()
				then TUTORIAL.NoCapsuleText
				else current.text
			text = string.format(TUTORIAL.StepText, step + 1, #STEPS, words)
			target = targetPosition(current.target, root.Position)
		end
	end
	local hinting = hintOwner ~= nil and os.clock() < hintUntil
	Goal.set("StealHint", if text and hinting then { icon = "bell", text = text } else nil)
	Goal.set(
		"Tutorial",
		if text and not hinting
			then { icon = "star", text = text, progress = step / #STEPS }
			else nil
	)
	showing = text ~= nil
	Pointer.set("Tutorial", target)
end

function TutorialController.start()
	Net.listen("StateDelta", function(delta: Types.StateDelta)
		if delta.tutorialStep then
			step = delta.tutorialStep
		end
	end)
	Net.listen("TutorialHint", function(payload: any)
		hintOwner = payload.ownerId
		hintUntil = os.clock() + TUTORIAL.StealHint.ShowSeconds
	end)
	while true do
		task.wait(HUD.RefreshSeconds)
		if STEPS[step + 1] or hintOwner or showing then
			refresh()
			if hintOwner and os.clock() >= hintUntil then
				hintOwner = nil
				refresh()
			end
		end
	end
end

return TutorialController
