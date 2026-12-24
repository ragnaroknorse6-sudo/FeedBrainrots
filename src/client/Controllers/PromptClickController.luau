--!strict
-- While any item is in hand, the mouse belongs to it: prompts (steal, lock,
-- hatch) take only their key, not a click. On touch a tap is the only way to
-- use a prompt, and Roblox's prompt UI ignores ClickablePrompt there.

local Players = game:GetService("Players")
local ProximityPromptService = game:GetService("ProximityPromptService")

local Shared = game:GetService("ReplicatedStorage").Shared
local Config = require(Shared.Config)
local Trove = require(Shared.Util.Trove)

local REDRAW_SECONDS = Config.UiFx.PromptRedrawSeconds

local PromptClickController = {}

local player = Players.LocalPlayer
local characterTrove = Trove.new()
local shown: { [ProximityPrompt]: true } = {}
local redrawing = false

local function clickable(): boolean
	local character = player.Character
	return character == nil or character:FindFirstChildOfClass("Tool") == nil
end

-- The prompt UI reads ClickablePrompt only when it appears, so show it again.
local function redraw()
	if redrawing then
		return
	end
	redrawing = true
	ProximityPromptService.Enabled = false
	-- Hiding takes a few frames; PromptHidden empties the list.
	local giveUp = os.clock() + REDRAW_SECONDS
	while next(shown) and os.clock() < giveUp do
		task.wait()
	end
	ProximityPromptService.Enabled = true
	redrawing = false
end

local function refresh()
	local wanted = clickable()
	local changed = false
	for prompt in shown do
		if prompt.ClickablePrompt ~= wanted then
			prompt.ClickablePrompt = wanted
			changed = true
		end
	end
	if changed then
		redraw()
	end
end

local function onCharacter(character: Model)
	characterTrove:Clean()
	characterTrove:Connect(character.ChildAdded, refresh)
	characterTrove:Connect(character.ChildRemoved, refresh)
	refresh()
end

function PromptClickController.start()
	ProximityPromptService.PromptShown:Connect(function(prompt: ProximityPrompt)
		shown[prompt] = true
		refresh()
	end)
	ProximityPromptService.PromptHidden:Connect(function(prompt: ProximityPrompt)
		shown[prompt] = nil
	end)
	player.CharacterAdded:Connect(onCharacter)
	if player.Character then
		onCharacter(player.Character)
	end
end

return PromptClickController
