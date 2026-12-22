--!strict
-- Sky raids (steps X1, 2.9a, 2.9d, client). Every creature on someone else's
-- plot gets a local "hold E" prompt (1.5 s); holding it sends the server a
-- begin and a complete, and the server checks the time, the distance and every
-- safeguard itself. When someone steals from you,
-- Effects/StealAlarm shows who and where.

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local StealAlarm = require(script.Parent.Parent.Effects.StealAlarm)
local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)

local STEAL = Config.Steal
local PROMPT = STEAL.Prompt
local ROAM = Config.Plot.Roam
local CARRY = Config.Carry
local REVENGE = Config.Defence.Revenge
local DECOY_TAG = Config.Defence.Decoy.Tag
local REFRESH_SECONDS = 1

type Tracked = { prompt: ProximityPrompt, model: Model }

local StealController = {}

local tracked: { [Model]: Tracked } = {}

-- Prompts -----------------------------------------------------------------------

local function plotOf(model: Model): Instance?
	local folder = model.Parent
	return if folder then folder.Parent else nil
end

-- Can the local player try to steal this creature right now? Only a hint to
-- hide the prompt: the server decides.
local function stealable(model: Model): boolean
	local me = Players.LocalPlayer
	local owner = model:GetAttribute("OwnerUserId")
	if owner == nil or owner == me.UserId then
		return false
	end
	local character = me.Character
	if character and character:GetAttribute(CARRY.Attribute) ~= nil then
		return false
	end
	local plot = plotOf(model)
	if plot == nil then
		return false
	end
	-- Revenge Mark (X2): a free steal-back ignores lock and protection.
	local revengeUntil = me:GetAttribute(`{REVENGE.RightPrefix}{owner}`)
	if typeof(revengeUntil) == "number" and Workspace:GetServerTimeNow() < revengeUntil then
		return true
	end
	local protectedUntil = plot:GetAttribute(STEAL.ProtectedAttribute)
	if typeof(protectedUntil) == "number" and Workspace:GetServerTimeNow() < protectedUntil then
		return false
	end
	return plot:GetAttribute(STEAL.LockedAttribute) ~= true
end

local function untrack(model: Instance)
	if not model:IsA("Model") then
		return
	end
	local entry = tracked[model]
	tracked[model] = nil
	if entry then
		entry.prompt:Destroy()
	end
end

-- Shorter with the Fast Steal pass (5.3c); the server checks it.
local function holdSeconds(): number
	local hold = Players.LocalPlayer:GetAttribute(Config.Passes.StealHoldAttribute)
	return if typeof(hold) == "number" then hold else STEAL.HoldSeconds
end

local function track(instance: Instance)
	if not instance:IsA("Model") or tracked[instance] then
		return
	end
	local model = instance
	local uid = model:GetAttribute("Uid")
	local owner = model:GetAttribute("OwnerUserId")
	local part = model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart", true)
	if typeof(uid) ~= "string" or typeof(owner) ~= "number" or part == nil then
		return
	end
	if owner == Players.LocalPlayer.UserId then
		return
	end

	local prompt = Instance.new("ProximityPrompt")
	prompt.Name = PROMPT.RootName
	prompt.ActionText = PROMPT.ActionText
	prompt.ObjectText = model.Name
	prompt.HoldDuration = holdSeconds()
	prompt.MaxActivationDistance = STEAL.Range
	prompt.KeyboardKeyCode = PROMPT.KeyboardKeyCode
	prompt.GamepadKeyCode = PROMPT.GamepadKeyCode
	prompt.RequiresLineOfSight = false
	prompt.Enabled = stealable(model)
	prompt.Parent = part
	tracked[model] = { prompt = prompt, model = model }

	prompt.PromptButtonHoldBegan:Connect(function()
		Net.send("StealIntent", { action = "begin", uid = uid, victimId = owner })
	end)
	prompt.Triggered:Connect(function()
		Net.send("StealIntent", { action = "complete", uid = uid, victimId = owner })
	end)
end

function StealController.start()
	StealAlarm.build()
	Net.listen("StealAlert", StealAlarm.start)

	CollectionService:GetInstanceAddedSignal(ROAM.Tag):Connect(track)
	CollectionService:GetInstanceRemovedSignal(ROAM.Tag):Connect(untrack)
	for _, instance in CollectionService:GetTagged(ROAM.Tag) do
		track(instance)
	end
	-- Decoy Creatures (X2) get the same prompt; the server knows they are fake.
	CollectionService:GetInstanceAddedSignal(DECOY_TAG):Connect(track)
	CollectionService:GetInstanceRemovedSignal(DECOY_TAG):Connect(untrack)
	for _, instance in CollectionService:GetTagged(DECOY_TAG) do
		track(instance)
	end

	-- Hide prompts that cannot work (protected, locked, or you are carrying).
	task.spawn(function()
		while true do
			task.wait(REFRESH_SECONDS)
			for model, entry in tracked do
				if model.Parent == nil then
					untrack(model)
				else
					entry.prompt.Enabled = stealable(model)
					entry.prompt.HoldDuration = holdSeconds()
				end
			end
		end
	end)
end

return StealController
