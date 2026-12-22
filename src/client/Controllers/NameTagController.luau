--!strict
-- VIP and title tags (steps 5.3f, 6.6f): a line over the head of anyone the
-- server marked, and a gold [VIP] in chat. Read from player attributes, which
-- only the server can set for others.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TextChatService = game:GetService("TextChatService")

local Config = require(ReplicatedStorage.Shared.Config)
local Trove = require(ReplicatedStorage.Shared.Util.Trove)

local TAG = Config.Social.NameTag
local TITLES = Config.Social.Titles
local VIP = Config.Passes.Vip
local VIP_ATTRIBUTE = Config.Passes.VipAttribute

local NameTagController = {}

local troves: { [Player]: Trove.Trove } = {}

local function refresh(player: Player)
	local character = player.Character
	local head = if character then character:FindFirstChild("Head") else nil
	local old = if head then head:FindFirstChild("NameTag") else nil
	if old then
		old:Destroy()
	end
	local title = player:GetAttribute(TITLES.Attribute)
	local isVip = player:GetAttribute(VIP_ATTRIBUTE) == true
	if head == nil or (typeof(title) ~= "string" and not isVip) then
		return
	end
	local gui = Instance.new("BillboardGui")
	gui.Name = "NameTag"
	gui.Size = TAG.Size
	gui.StudsOffsetWorldSpace = Vector3.yAxis * TAG.Height
	gui.MaxDistance = TAG.MaxDistance
	gui.LightInfluence = 0
	local text = Instance.new("TextLabel")
	text.Size = UDim2.fromScale(1, 1)
	text.BackgroundTransparency = 1
	text.Font = Enum.Font.FredokaOne
	text.TextScaled = true
	text.TextStrokeTransparency = 0
	text.Text = if typeof(title) == "string" then title else `{VIP.ChatTag} {player.DisplayName}`
	text.TextColor3 = if typeof(title) == "string" then TITLES.Color else VIP.Color
	text.Parent = gui
	gui.Parent = head
end

local function add(player: Player)
	local trove = Trove.new()
	troves[player] = trove
	local function changed()
		refresh(player)
	end
	trove:Connect(player:GetAttributeChangedSignal(TITLES.Attribute), changed)
	trove:Connect(player:GetAttributeChangedSignal(VIP_ATTRIBUTE), changed)
	trove:Connect(player.CharacterAdded, function(character: Model)
		character:WaitForChild("Head", 10)
		refresh(player)
	end)
	refresh(player)
end

function NameTagController.start()
	Players.PlayerAdded:Connect(add)
	Players.PlayerRemoving:Connect(function(player: Player)
		local trove = troves[player]
		troves[player] = nil
		if trove then
			trove:Destroy()
		end
	end)
	for _, player in Players:GetPlayers() do
		add(player)
	end
	local hex = VIP.Color:ToHex()
	TextChatService.OnIncomingMessage = function(message: TextChatMessage)
		local source = message.TextSource
		local player = if source then Players:GetPlayerByUserId(source.UserId) else nil
		if player == nil or player:GetAttribute(VIP_ATTRIBUTE) ~= true then
			return nil
		end
		local properties = Instance.new("TextChatMessageProperties")
		properties.PrefixText = `<font color="#{hex}">{VIP.ChatTag} {message.PrefixText}</font>`
		return properties
	end
end

return NameTagController
