--!strict
-- The target card, over the crosshair: which of your creatures you are looking
-- at, its level, and whether it wants food. Not on phones.

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local CreatureInfo = require(script.Parent.Parent.Creatures.CreatureInfo)
local CreaturePicture = require(script.Parent.Parent.UI.CreaturePicture)
local HudScale = require(script.Parent.Parent.UI.HudScale)
local Kit = require(script.Parent.Parent.UI.Kit)
local Skin = require(script.Parent.Parent.UI.Skin)

local LOOK = Config.HudPanels.Target
local COLORS = Config.Hud.Colors

local TargetController = {}

local player = Players.LocalPlayer
local card: Frame
local back: Frame
local picture: CreaturePicture.CreaturePicture
local nameLabel: TextLabel
local stateLabel: TextLabel

-- The creature nearest the middle of the view.
local function find(): Model?
	local camera = Workspace.CurrentCamera
	local character = player.Character
	if camera == nil or character == nil then
		return nil
	end
	local from = character:GetPivot().Position
	local best: Model? = nil
	local bestDot = math.cos(math.rad(LOOK.Angle))
	for _, model in CollectionService:GetTagged(Config.Plot.Roam.Tag) do
		if not CreatureInfo.isMine(model) then
			continue
		end
		local at = (model :: Model):GetPivot().Position
		if (at - from).Magnitude > LOOK.Range then
			continue
		end
		local dot = (at - camera.CFrame.Position).Unit:Dot(camera.CFrame.LookVector)
		if dot > bestDot then
			best, bestDot = model :: Model, dot
		end
	end
	return best
end

local function refresh()
	local model = find()
	local record = if model then CreatureInfo.recordOf(model) else nil
	card.Visible = record ~= nil
	if record == nil then
		return
	end
	local def = Config.Creatures[record.id]
	picture:Set(record.id, record.level)
	back.BackgroundColor3 =
		Config.Rarities[def.rarity].color:Lerp(Color3.new(1, 1, 1), LOOK.BackBlend)
	nameLabel.Text = string.format(LOOK.Text, string.upper(def.displayName), record.level)
	local meal = record.meal
	if meal then
		local left = math.ceil(meal.secondsLeft)
		stateLabel.Text =
			string.format(LOOK.FullText, string.format("%d:%02d", left // 60, left % 60))
		stateLabel.TextColor3 = LOOK.FullColor
	else
		stateLabel.Text = LOOK.HungryText
		stateLabel.TextColor3 = LOOK.HungryColor
	end
end

function TargetController.start()
	local gui = Kit.gui("TargetHud", Config.HudPanels.Order)
	card = Kit.frame(
		gui,
		UDim2.fromOffset(LOOK.Size.X, LOOK.Size.Y),
		COLORS.Card,
		Config.Hud.Goal.Corner
	)
	card.Name = "Target"
	card.Visible = false
	Skin.border(card)
	HudScale.place(card, Vector2.new(0.5, 0), Vector2.new(0, LOOK.Top))
	local side = LOOK.Size.Y - 14
	back = Kit.frame(card, UDim2.fromOffset(side, side), COLORS.Soft, Config.Hud.Hotbar.Corner)
	back.Position = UDim2.fromOffset(7, 7)
	Skin.border(back, nil, Config.UiTheme.Skin.ButtonThickness)
	picture = CreaturePicture.new(back)
	local x = side + 18
	nameLabel = Kit.label(card, UDim2.fromOffset(x, 9), UDim2.new(1, -x - 10, 0, 20), 16)
	stateLabel = Kit.label(card, UDim2.fromOffset(x, 31), UDim2.new(1, -x - 10, 0, 18), 15)
	HudScale.notOnPhones(gui)
	gui.Parent = player:WaitForChild("PlayerGui")
	while true do
		task.wait(LOOK.RefreshSeconds)
		if gui.Enabled then
			refresh()
		end
	end
end

return TargetController
