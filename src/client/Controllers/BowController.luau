--!strict
-- Brings every held Sky Bow to life: your own and other players'. The motion
-- and the arms are in Weapons/BowRig; this finds the bows and passes on draws
-- and looses. Your own come from WeaponController at once; other players'
-- from the attributes the server sets on their Tool (Config.SkyBow).

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Trove = require(ReplicatedStorage.Shared.Util.Trove)
local BowRig = require(script.Parent.Parent.Weapons.BowRig)
local WeaponController = require(script.Parent.WeaponController)

local SKY = Config.SkyBow
local BOW = Config.Weapons.Bow
local BOW_ID = "SkyBow"
local ARMS = "BowArms"

type Held = {
	tool: Tool,
	rig: BowRig.Rig?,
	watch: Trove.Trove,
}

local BowController = {}

local held: { [number]: Held } = {} -- by UserId
local troves: { [Player]: Trove.Trove } = {}
local bodies: { [Player]: Trove.Trove } = {} -- the current character's

-- Is the local player looking out of their own head?
local function firstPerson(): boolean
	local character = Players.LocalPlayer.Character
	local head = if character then character:FindFirstChild("Head") else nil
	return head ~= nil and head:IsA("BasePart") and head.LocalTransparencyModifier >= 1
end

local function drop(userId: number)
	local entry = held[userId]
	held[userId] = nil
	if entry then
		entry.watch:Destroy()
		if entry.rig then
			if userId == Players.LocalPlayer.UserId and firstPerson() then
				entry.rig:showArm(false)
			end
			entry.rig:destroy()
		end
	end
end

-- Another player's draw and loose, from their Tool's attributes.
local function follow(entry: Held)
	local tool = entry.tool
	local function sync()
		local rig = entry.rig
		if rig == nil then
			return
		end
		local drawn = tool:GetAttribute(SKY.DrawnAttribute)
		if typeof(drawn) == "number" then
			if not rig:drawing() then
				rig:draw(drawn)
			end
		elseif rig:drawing() then
			local loosed = tool:GetAttribute(SKY.LoosedAttribute)
			rig:loose(
				if typeof(loosed) == "number" then loosed else Workspace:GetServerTimeNow(),
				true
			)
		end
	end
	entry.watch:Connect(tool:GetAttributeChangedSignal(SKY.DrawnAttribute), sync)
	entry.watch:Connect(tool:GetAttributeChangedSignal(SKY.LoosedAttribute), sync)
	sync()
end

local function take(player: Player, character: Model, tool: Tool)
	local userId = player.UserId
	drop(userId)
	local entry: Held = { tool = tool, rig = nil, watch = Trove.new() }
	held[userId] = entry
	-- Building waits for the Tool's parts to arrive.
	task.spawn(function()
		local rig = BowRig.new(tool, character)
		if held[userId] ~= entry then
			if rig then
				rig:destroy()
			end
			return
		end
		entry.rig = rig
		if rig and player ~= Players.LocalPlayer then
			follow(entry)
		end
	end)
end

local function onCharacter(player: Player, character: Model)
	local trove = bodies[player]
	if trove == nil then
		return
	end
	trove:Clean()
	drop(player.UserId)

	local function watch(child: Instance)
		if child:IsA("Tool") and child:GetAttribute("WeaponId") == BOW_ID then
			take(player, character, child)
		end
	end
	trove:Connect(character.ChildAdded, watch)
	trove:Connect(character.ChildRemoved, function(child: Instance)
		local entry = held[player.UserId]
		if entry and entry.tool == child then
			drop(player.UserId)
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

-- After Roblox's camera script, which hides the whole body up close.
local function showArm()
	local entry = held[Players.LocalPlayer.UserId]
	if entry and entry.rig and firstPerson() then
		entry.rig:showArm(true)
	end
end

local function step()
	local camera = Workspace.CurrentCamera
	if camera == nil then
		return
	end
	local now = Workspace:GetServerTimeNow()
	local eye = camera.CFrame.Position
	local localId = Players.LocalPlayer.UserId
	for userId, entry in held do
		local rig = entry.rig
		if rig == nil then
			continue
		end
		if userId ~= localId then
			-- A cancelled draw never reaches the server: let it go in time.
			local drawn = entry.tool:GetAttribute(SKY.DrawnAttribute)
			if
				rig:drawing()
				and typeof(drawn) == "number"
				and now - drawn > BOW.DrawTime + SKY.StaleDraw
			then
				rig:loose(now, false)
			end
			if (rig.handle.Position - eye).Magnitude > SKY.FarDistance then
				continue
			end
		end
		if userId == localId then
			local view = if firstPerson() then camera.CFrame else nil
			rig:aim(WeaponController.bowAim(), view)
		end
		rig:step(now)
	end
end

function BowController.start()
	WeaponController.BowDraw:Connect(function(drawing: boolean)
		local entry = held[Players.LocalPlayer.UserId]
		local rig = if entry then entry.rig else nil
		if rig == nil then
			return
		end
		local now = Workspace:GetServerTimeNow()
		if drawing then
			rig:draw(now)
		else
			rig:loose(now, true)
		end
	end)

	Players.PlayerAdded:Connect(onPlayer)
	Players.PlayerRemoving:Connect(onPlayerRemoving)
	for _, player in Players:GetPlayers() do
		onPlayer(player)
	end
	RunService:BindToRenderStep(ARMS, Enum.RenderPriority.Camera.Value + 1, showArm)
	-- After the Animator, which would otherwise wipe the bone poses.
	RunService.PreSimulation:Connect(step)
end

return BowController
