--!strict
-- Wanted stars and bounties (Config.Wanted). Deliveries come from the quest
-- event bus; StealService and DefenceService call `caught` when a thief is made
-- to drop a creature. This module requires neither of them.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local Wanted = require(ReplicatedStorage.Shared.Math.Wanted)
local DataService = require(ServerScriptService.Server.Services.DataService)
local QuestEvents = require(ServerScriptService.Server.Services.QuestEvents)

local WANTED = Config.Wanted
local SIGN = WANTED.Sign

type Record = { stars: number, since: number } -- since: the last star added or lost

local WantedService = {}

local records: { [Player]: Record } = {}
local paidAt: { [Player]: { [number]: number } } = {} -- hunter -> thief UserId -> when

local function incomeOf(player: Player): number
	local cash = player:GetAttribute(Config.Leaderboard.CashAttribute)
	return if typeof(cash) == "number" then cash else 0
end

local function toast(player: Player, text: string)
	Net.fire(player, "Toast", { text = text })
end

-- Shows the stars over the player's head, or takes the sign away.
local function showSign(player: Player)
	local character = player.Character
	local head = if character then character:FindFirstChild("Head") else nil
	if head == nil or not head:IsA("BasePart") then
		return
	end
	local old = head:FindFirstChild(SIGN.Name)
	if old then
		old:Destroy()
	end
	local record = records[player]
	if record == nil then
		return
	end
	local gui = Instance.new("BillboardGui")
	gui.Name = SIGN.Name
	gui.Size = SIGN.Size
	gui.StudsOffset = SIGN.Offset
	gui.MaxDistance = SIGN.MaxDistance
	gui.AlwaysOnTop = true
	gui.Adornee = head
	local label = Instance.new("TextLabel")
	label.Size = UDim2.fromScale(1, 1)
	label.BackgroundTransparency = 1
	label.Text = SIGN.Text .. string.rep(SIGN.Star, record.stars)
	label.TextColor3 = SIGN.Color
	label.TextStrokeTransparency = 0
	label.TextScaled = true
	label.Font = Config.Hud.TitleFont
	label.Parent = gui
	gui.Parent = head
end

local function setStars(player: Player, stars: number)
	records[player] = if stars > 0 then { stars = stars, since = os.clock() } else nil
	player:SetAttribute(WANTED.StarsAttribute, if stars > 0 then stars else nil)
	showSign(player)
end

local function onDelivered(thief: Player)
	local record = records[thief]
	local stars = Wanted.add(if record then record.stars else 0)
	setStars(thief, stars)
	local loot = Wanted.loot(stars, incomeOf(thief))
	DataService.addCash(thief, loot, "Wanted")
	toast(thief, string.format(WANTED.LootText, stars, Format.abbreviate(loot)))
	if stars >= WANTED.AnnounceStars then
		local text = string.format(WANTED.AnnounceText, thief.DisplayName)
		for _, player in Players:GetPlayers() do
			if player ~= thief then
				toast(player, text)
			end
		end
	end
end

-- `hunter` made `thief` drop a stolen creature.
function WantedService.caught(hunter: Player, thief: Player)
	local record = records[thief]
	if record == nil or hunter == thief then
		return
	end
	setStars(thief, 0)
	toast(thief, string.format(WANTED.CaughtText, hunter.DisplayName))
	local paid = paidAt[hunter] or {}
	paidAt[hunter] = paid
	local now = os.clock()
	if now - (paid[thief.UserId] or -math.huge) < WANTED.RepeatSeconds then
		return
	end
	paid[thief.UserId] = now
	local bounty = Wanted.bounty(record.stars, incomeOf(hunter))
	DataService.addCash(hunter, bounty, "Wanted")
	toast(hunter, string.format(WANTED.BountyText, thief.DisplayName, Format.abbreviate(bounty)))
end

local function onPlayer(player: Player)
	player.CharacterAdded:Connect(function(character: Model)
		character:WaitForChild("Head", WANTED.CheckSeconds)
		if player.Character == character then
			showSign(player)
		end
	end)
end

function WantedService.init()
	QuestEvents.Happened:Connect(function(player: Player, kind: Types.QuestType)
		if kind == "Steal" then
			onDelivered(player)
		end
	end)
	Players.PlayerAdded:Connect(onPlayer)
	for _, player in Players:GetPlayers() do
		onPlayer(player)
	end
	Players.PlayerRemoving:Connect(function(player: Player)
		records[player] = nil
		paidAt[player] = nil
	end)
end

function WantedService.start()
	while true do
		task.wait(WANTED.CheckSeconds)
		for player, record in records do
			local left = Wanted.decayed(record.stars, os.clock() - record.since)
			if left ~= record.stars then
				setStars(player, left)
			end
		end
	end
end

return WantedService
