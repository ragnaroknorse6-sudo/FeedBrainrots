--!strict
-- Dash (step 3.6b). The client sends a Dash intent and moves its own body; the
-- server only accepts it on cooldown, alive, not stuck in goo and (by Config)
-- not carrying, then lets the speed check ignore the burst. A refused dash is
-- pulled back by SpeedService's speed check like any other over-fast move.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local SpeedService = require(ServerScriptService.Server.Services.SpeedService)

local DASH = Config.Dash

local DashService = {}

local readyAt: { [Player]: number } = {} -- server time

local function canDash(player: Player): boolean
	local character = player.Character
	local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	if character == nil or humanoid == nil or humanoid.Health <= 0 or root == nil then
		return false
	end
	if root:IsA("BasePart") and root.Anchored then
		return false -- goo trap
	end
	if not DASH.AllowWhileCarrying and character:GetAttribute(Config.Carry.Attribute) ~= nil then
		return false
	end
	return true
end

local function onDash(player: Player)
	local now = Workspace:GetServerTimeNow()
	if now < (readyAt[player] or 0) - DASH.CooldownSlack or not canDash(player) then
		return
	end
	readyAt[player] = now + DASH.Cooldown
	player:SetAttribute(DASH.ReadyAttribute, readyAt[player])
	SpeedService.exempt(player, DASH.ExemptSeconds)
end

function DashService.init()
	if not DASH.Enabled then
		return
	end
	Net.on("Dash", {
		rate = DASH.Rate,
		burst = DASH.Burst,
		validate = function(payload: unknown): boolean
			return typeof(payload) == "table"
		end,
	}, onDash)
	Players.PlayerRemoving:Connect(function(player: Player)
		readyAt[player] = nil
	end)
end

return DashService
