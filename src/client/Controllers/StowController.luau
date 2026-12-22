--!strict
-- Plays the put-away (Weapons/StowMove) whenever a player, you or anyone
-- else, stops holding a weapon that is worn on the body.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Trove = require(ReplicatedStorage.Shared.Util.Trove)
local StowMove = require(script.Parent.Parent.Weapons.StowMove)
local WeaponController = require(script.Parent.WeaponController)

local EQUIP = Config.Equip
local SKY = Config.SkyBow
local BOW_ID = "SkyBow"

type Body = {
	character: Model,
	trove: Trove.Trove,
	takenAt: { [string]: number }, -- when each weapon was last taken out
	moves: { [string]: StowMove.StowMove }, -- by weapon id
}

local StowController = {}

local bodies: { [Player]: Body } = {}
local troves: { [Player]: Trove.Trove } = {}

local function weaponId(item: Instance): string?
	local id = if item:IsA("Tool") then item:GetAttribute("WeaponId") else nil
	return if typeof(id) == "string" and EQUIP.Moves[id] then id else nil
end

local function cancel(body: Body, id: string)
	local move = body.moves[id]
	body.moves[id] = nil
	if move then
		move:cancel()
	end
end

-- The string arm is needed elsewhere: by the bow being drawn, or by any
-- other tool, which is held in that hand.
local function freeStringArm(body: Body)
	for id, move in body.moves do
		if move.arm == "StringArm" then
			cancel(body, id)
		end
	end
end

local function clear(player: Player)
	local body = bodies[player]
	bodies[player] = nil
	if body then
		body.trove:Destroy()
		for id in body.moves do
			cancel(body, id)
		end
	end
end

local function put(body: Body, tool: Tool, id: string)
	local character = body.character
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local root = character:FindFirstChild("HumanoidRootPart")
	local camera = Workspace.CurrentCamera
	if
		humanoid == nil
		or humanoid.Health <= 0
		or root == nil
		or not root:IsA("BasePart")
		or camera == nil
		or (root.Position - camera.CFrame.Position).Magnitude > SKY.FarDistance
	then
		return
	end
	local plan = EQUIP.Moves[id]
	local other = character:FindFirstChildOfClass("Tool")
	if other and plan.Arm == "StringArm" and weaponId(other) ~= BOW_ID then
		return
	end
	local now = os.clock()
	local holding = now - (body.takenAt[id] or 0) >= plan.Reach + plan.Grab
	cancel(body, id)
	local move = StowMove.new(character, id, tool.Grip, holding, now)
	if move then
		body.moves[id] = move
	end
end

local function onCharacter(player: Player, character: Model)
	clear(player)
	local body: Body = { character = character, trove = Trove.new(), takenAt = {}, moves = {} }
	bodies[player] = body

	local function added(child: Instance)
		if not child:IsA("Tool") then
			return
		end
		local id = weaponId(child)
		if id then
			body.takenAt[id] = os.clock()
			cancel(body, id)
		end
		if id ~= BOW_ID then
			freeStringArm(body)
		end
	end
	body.trove:Connect(character.ChildAdded, added)
	body.trove:Connect(character.ChildRemoved, function(child: Instance)
		local id = weaponId(child)
		if id and bodies[player] == body then
			put(body, child :: Tool, id)
		end
	end)
	for _, child in character:GetChildren() do
		added(child)
	end
end

local function onPlayer(player: Player)
	local trove = Trove.new()
	troves[player] = trove
	trove:Connect(player.CharacterAdded, function(character: Model)
		onCharacter(player, character)
	end)
	trove:Connect(player.CharacterRemoving, function()
		clear(player)
	end)
	if player.Character then
		onCharacter(player, player.Character)
	end
end

local function step()
	local now = os.clock()
	for _, body in bodies do
		if next(body.moves) == nil then
			continue
		end
		local tool = body.character:FindFirstChildOfClass("Tool")
		if tool and tool:GetAttribute(SKY.DrawnAttribute) then
			freeStringArm(body)
		end
		for id, move in body.moves do
			if not move:step(now, tool == nil) then
				body.moves[id] = nil
			end
		end
	end
end

function StowController.start()
	-- Your own draw, at once; other players' come from the Tool's attribute.
	WeaponController.BowDraw:Connect(function(drawing: boolean)
		local body = bodies[Players.LocalPlayer]
		if drawing and body then
			freeStringArm(body)
		end
	end)
	Players.PlayerAdded:Connect(onPlayer)
	Players.PlayerRemoving:Connect(function(player: Player)
		clear(player)
		local trove = troves[player]
		troves[player] = nil
		if trove then
			trove:Destroy()
		end
	end)
	for _, player in Players:GetPlayers() do
		onPlayer(player)
	end
	-- After the Animator, which resets the joints.
	RunService.PreSimulation:Connect(step)
end

return StowController
