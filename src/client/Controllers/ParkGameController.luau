--!strict
-- Shows the waterpark games (Config.ParkGames): a disc and a sign at every
-- start, the spot to touch next, and the clock in the goal pill. The server
-- times everything (ParkGameService).

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local Goal = require(script.Parent.Parent.UI.Goal)
local Kit = require(script.Parent.Parent.UI.Kit)
local Skin = require(script.Parent.Parent.UI.Skin)
local UiSound = require(script.Parent.Parent.UI.UiSound)

local PARK = Config.ParkGames
local WORLD = PARK.World
local HUD = PARK.Hud
local ORIGIN = Config.Waterpark.Origin
local FLAT = CFrame.Angles(0, 0, math.pi / 2) -- a cylinder's X is its height

local ParkGameController = {}

local folder: Folder
local marks: { BasePart } = {} -- of the running game
local state: Types.ParkGamePayload = {}

local function cylinder(at: Vector3, radius: number, height: number, color: Color3, clear: number)
	local made = Instance.new("Part")
	made.Shape = Enum.PartType.Cylinder
	made.Anchored = true
	made.CanCollide, made.CanQuery, made.CanTouch = false, false, false
	made.CastShadow = false
	made.Material = Enum.Material.Neon
	made.Color = color
	made.Transparency = clear
	made.Size = Vector3.new(height, radius * 2, radius * 2)
	made.CFrame = CFrame.new(ORIGIN + at + Vector3.yAxis * height / 2) * FLAT
	made.Parent = folder
	return made
end

local function sign(game: Types.ParkGame, disc: BasePart)
	local board = Instance.new("BillboardGui")
	board.Name = game.id
	board.Size =
		UDim2.fromOffset(WORLD.SignSize.X * WORLD.SignScale, WORLD.SignSize.Y * WORLD.SignScale)
	board.StudsOffsetWorldSpace = Vector3.yAxis * WORLD.SignRise
	board.AlwaysOnTop = true
	board.MaxDistance = WORLD.SignDistance
	board.Adornee = disc
	board.ResetOnSpawn = false
	local card = Kit.frame(
		board,
		UDim2.fromOffset(WORLD.SignSize.X - 8, WORLD.SignSize.Y - 8),
		Config.Hud.Colors.Card,
		UDim.new(0, 14)
	)
	card.Position = UDim2.fromOffset(4, 4)
	Skin.border(card, WORLD.StartColor)
	local scale = Instance.new("UIScale")
	scale.Scale = WORLD.SignScale
	scale.Parent = card
	local function line(y: number, height: number, color: Color3?, font: Enum.Font?): TextLabel
		local made = Kit.label(
			card,
			UDim2.fromOffset(8, y),
			UDim2.new(1, -16, 0, height),
			height,
			color,
			font
		)
		made.TextXAlignment = Enum.TextXAlignment.Center
		return made
	end
	line(5, 24, nil, Config.Hud.TitleFont).Text = game.name
	line(29, 14, Config.Hud.Colors.Muted).Text = game.help
	local record = line(45, 16, WORLD.NextColor)
	local attribute = PARK.BestAttribute .. game.id
	local function showBest()
		local value = ReplicatedStorage:GetAttribute(attribute)
		local parts = if typeof(value) == "string" then string.split(value, "|") else {}
		local count = #parts
		record.Text = if count >= 2
			then string.format(WORLD.BestText, table.concat(parts, "|", 1, count - 1), parts[count])
			else WORLD.NoBestText
	end
	ReplicatedStorage:GetAttributeChangedSignal(attribute):Connect(showBest)
	showBest()
	board.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

local function gameOf(id: string?): Types.ParkGame?
	for _, game in PARK.Games do
		if game.id == id then
			return game
		end
	end
	return nil
end

local function showMarks()
	for _, part in marks do
		part:Destroy()
	end
	table.clear(marks)
	local game = gameOf(state.id)
	local zone = if game then game.spots[state.step or 1] else nil
	if game == nil or zone == nil then
		return
	end
	local last = game.kind == "Dive" or state.step == #game.spots
	local color = if last then WORLD.EndColor else WORLD.NextColor
	if game.kind == "Dive" then
		-- One ring per medal, the smallest on top.
		local target = state.target or zone.spots[1]
		for place, limit in game.limits do
			local lift = Vector3.yAxis * (#game.limits - place) * WORLD.DiscHeight
			local ring = PARK.Medals[place].color
			table.insert(
				marks,
				cylinder(target + lift, limit, WORLD.DiscHeight, ring, WORLD.DiscTransparency)
			)
		end
		return
	end
	for _, spot in zone.spots do
		table.insert(
			marks,
			cylinder(spot, zone.radius, WORLD.ColumnHeight, color, WORLD.ColumnTransparency)
		)
		table.insert(
			marks,
			cylinder(spot, zone.radius, WORLD.DiscHeight, color, WORLD.DiscTransparency)
		)
	end
end

local function showGoal()
	local game = gameOf(state.id)
	if game == nil then
		Goal.set("Park", nil)
	elseif game.kind == "Dive" then
		Goal.set("Park", { icon = HUD.Icon, text = HUD.DiveText })
	elseif state.since == nil then
		Goal.set("Park", { icon = HUD.Icon, text = game.help })
	else
		local step = state.step or 1
		local seconds = math.max(Workspace:GetServerTimeNow() - state.since, 0)
		Goal.set("Park", {
			icon = HUD.Icon,
			text = string.format(HUD.RaceText, game.name, seconds, step, #game.spots),
			progress = (step - 1) / #game.spots,
		})
	end
end

function ParkGameController.start()
	if Workspace:WaitForChild(Config.Waterpark.Folder, Config.Waterpark.WaitSeconds) == nil then
		return
	end
	folder = Instance.new("Folder")
	folder.Name = "ParkGames"
	folder.Parent = Workspace
	for _, game in PARK.Games do
		local at = game.start.spots[1]
		-- A dive starts on a board: no disc there, only the sign.
		local clear = if game.kind == "Dive" then 1 else WORLD.DiscTransparency
		sign(game, cylinder(at, game.start.radius, WORLD.DiscHeight, WORLD.StartColor, clear))
	end
	Net.listen("ParkGame", function(payload: Types.ParkGamePayload)
		local before = state
		state = payload
		showMarks()
		showGoal()
		if payload.id and payload.id == before.id and payload.step ~= before.step then
			UiSound.play(Config.UiTheme.Sounds.Click)
		end
	end)
	while true do
		task.wait(Config.Hud.Goal.RefreshSeconds)
		if state.id then
			showGoal()
		end
	end
end

return ParkGameController
