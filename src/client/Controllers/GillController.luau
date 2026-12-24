--!strict
-- Brings every held GILL-O-WATT to life: your own and other players'. The
-- motion is in Weapons/GillRig; this finds the guns and passes on equips,
-- shots, the charge and pops.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Trove = require(ReplicatedStorage.Shared.Util.Trove)
local Types = require(ReplicatedStorage.Shared.Types)
local GillRig = require(script.Parent.Parent.Weapons.GillRig)
local AimController = require(script.Parent.AimController)
local WeaponController = require(script.Parent.WeaponController)

local GILL = Config.GillOWatt
local GUN_ID = "BubbleBlaster"

type Held = {
	tool: Tool,
	rig: GillRig.Rig?,
}

local GillController = {}

local held: { [number]: Held } = {} -- by UserId
local troves: { [Player]: Trove.Trove } = {}
local bodies: { [Player]: Trove.Trove } = {} -- the current character's

local function drop(userId: number)
	local entry = held[userId]
	held[userId] = nil
	if entry and entry.rig then
		entry.rig:destroy()
	end
end

local function take(userId: number, character: Model, tool: Tool)
	drop(userId)
	local entry: Held = { tool = tool, rig = nil }
	held[userId] = entry
	-- Building waits for the Tool's parts to arrive.
	task.spawn(function()
		local rig = GillRig.new(tool, character)
		if held[userId] ~= entry then
			if rig then
				rig:destroy()
			end
			return
		end
		entry.rig = rig
		if rig then
			rig:equip(os.clock())
		end
	end)
end

local function onCharacter(player: Player, character: Model)
	local trove = bodies[player]
	if trove == nil then
		return
	end
	trove:Clean()
	local userId = player.UserId
	drop(userId)

	local function watch(child: Instance)
		if child:IsA("Tool") and child:GetAttribute("WeaponId") == GUN_ID then
			take(userId, character, child)
		end
	end
	trove:Connect(character.ChildAdded, watch)
	trove:Connect(character.ChildRemoved, function(child: Instance)
		local entry = held[userId]
		if entry and entry.tool == child then
			drop(userId)
		end
	end)
	for _, child in character:GetChildren() do
		watch(child)
	end
end

local function onPlayer(player: Player)
	local trove = Trove.new()
	troves[player] = trove
	bodies[player] = trove:Extend()
	trove:Connect(player.CharacterAdded, function(character: Model)
		onCharacter(player, character)
	end)
	trove:Connect(player.CharacterRemoving, function()
		drop(player.UserId)
	end)
	if player.Character then
		onCharacter(player, player.Character)
	end
end

local function onPlayerRemoving(player: Player)
	drop(player.UserId)
	local trove = troves[player]
	troves[player] = nil
	bodies[player] = nil
	if trove then
		trove:Destroy()
	end
end

local function rigOf(userId: number): GillRig.Rig?
	local entry = held[userId]
	return if entry then entry.rig else nil
end

local function step(dt: number)
	local camera = Workspace.CurrentCamera
	if camera == nil then
		return
	end
	local now = os.clock()
	local eye = camera.CFrame.Position
	local localId = Players.LocalPlayer.UserId
	for userId, entry in held do
		local rig = entry.rig
		if rig == nil then
			continue
		end
		if userId == localId then
			rig:step(now, dt, WeaponController.blasterShots(), true)
			rig:point(AimController.direction(), dt)
		else
			local distance = (rig.handle.Position - eye).Magnitude
			if distance <= GILL.FarDistance then
				rig:step(now, dt, nil, distance <= GILL.NearDistance)
			end
		end
	end
end

function GillController.start()
	WeaponController.BlasterFired:Connect(function(userId: number)
		local rig = rigOf(userId)
		if rig then
			rig:fire(os.clock())
		end
	end)
	-- Your own pops; Legendary and better celebrate.
	Net.listen("PopReveal", function(payload: Types.PopRevealPayload)
		local rig = rigOf(Players.LocalPlayer.UserId)
		if rig then
			rig:popped(os.clock(), Config.Collection.AnnounceRarities[payload.rarity] == true)
		end
	end)
	-- Other players' rare pops.
	Net.listen("Announcement", function(payload: Types.AnnouncementPayload)
		if payload.userId == Players.LocalPlayer.UserId then
			return
		end
		local rig = rigOf(payload.userId)
		if rig then
			rig:popped(os.clock(), true)
		end
	end)

	Players.PlayerAdded:Connect(onPlayer)
	Players.PlayerRemoving:Connect(onPlayerRemoving)
	for _, player in Players:GetPlayers() do
		onPlayer(player)
	end
	-- After the Animator, which would otherwise wipe the bone poses.
	RunService.PreSimulation:Connect(step)
end

return GillController
