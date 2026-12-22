--!strict
-- Music and the sounds that belong to no other controller (step 8.1e). All go
-- through UiSound by their Config.Sounds name; ids still at 0 are silent.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local UiSound = require(script.Parent.Parent.UI.UiSound)
local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)

local FX_SOUNDS: { [string]: string } = {
	[Config.LevelUp.FxKind] = "LevelUp",
	[Config.MutationFx.Reveal.FxKind] = "Mutation",
	[Config.Feed.EatEffect] = "Chomp",
	Collect = "CashDing",
}

local SoundController = {}

local bossHere = false

local function watchLock(plot: Instance)
	if plot:GetAttribute("OwnerUserId") ~= Players.LocalPlayer.UserId then
		return
	end
	if plot:GetAttribute(Config.Steal.LockedAttribute) == true then
		UiSound.play("Lock")
	end
end

function SoundController.start()
	UiSound.loop("Music", Config.Settings.MusicTag)
	Net.listen("Fx", function(payload: any)
		UiSound.play(FX_SOUNDS[payload.kind])
	end)
	Net.listen("BossState", function(payload: any)
		if payload.active and not bossHere then
			UiSound.play("BossRoar")
		end
		bossHere = payload.active
	end)
	local plots = workspace:WaitForChild("Plots")
	local function watch(plot: Instance)
		plot:GetAttributeChangedSignal(Config.Steal.LockedAttribute):Connect(function()
			watchLock(plot)
		end)
	end
	plots.ChildAdded:Connect(watch)
	for _, plot in plots:GetChildren() do
		watch(plot)
	end
end

return SoundController
