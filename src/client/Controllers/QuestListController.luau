--!strict
-- The quest list under the menu button: today's quests with a tick or a bar, and
-- the time to the next ones. Off until switched on in the menu. A click opens the
-- Quests window.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local HudScale = require(script.Parent.Parent.UI.HudScale)
local HudSwitch = require(script.Parent.Parent.UI.HudSwitch)
local Icon = require(script.Parent.Parent.UI.Icon)
local Kit = require(script.Parent.Parent.UI.Kit)
local Menu = require(script.Parent.Parent.UI.Menu)
local Net = require(ReplicatedStorage.Shared.Net)
local Quests = require(ReplicatedStorage.Shared.Math.Quests)
local Skin = require(script.Parent.Parent.UI.Skin)
local Types = require(ReplicatedStorage.Shared.Types)
local UiSound = require(script.Parent.Parent.UI.UiSound)

local LOOK = Config.HudPanels.Quests
local COLORS = Config.Hud.Colors
local CORNER = Config.Hud.Hotbar.TrayCorner

type Row = {
	frame: Frame,
	box: Frame,
	tick: ImageLabel,
	text: TextLabel,
	track: Frame,
	fill: Frame,
	share: TextLabel,
}

local QuestListController = {}

local card: TextButton
local rows: { Row } = {}
local footer: TextLabel
local list: { Types.QuestProgress } = {}

local function makeRow(): Row
	local frame = Kit.frame(card, UDim2.new(1, -24, 0, LOOK.Row))
	local box = Kit.frame(frame, UDim2.fromOffset(20, 20), COLORS.Track, UDim.new(0, 5))
	box.Position = UDim2.fromOffset(2, 4)
	Skin.border(box, COLORS.MapRim, 1.5)
	local tick = Icon.new("check", UDim2.fromScale(1.4, 1.4), box)
	tick.AnchorPoint = Vector2.new(0.5, 0.5)
	tick.Position = UDim2.fromScale(0.55, 0.4)
	local text = Kit.label(frame, UDim2.fromOffset(32, 4), UDim2.new(1, -32, 0, 20), 16)
	local track = Kit.frame(frame, UDim2.new(1, -76, 0, 9), COLORS.Track)
	track.Position = UDim2.fromOffset(32, 29)
	local fill = Kit.frame(track, UDim2.fromScale(0, 1), LOOK.BarColor)
	local share =
		Kit.label(frame, UDim2.new(1, -38, 0, 25), UDim2.fromOffset(38, 16), 13, COLORS.Muted)
	share.TextXAlignment = Enum.TextXAlignment.Right
	return {
		frame = frame,
		box = box,
		tick = tick,
		text = text,
		track = track,
		fill = fill,
		share = share,
	}
end

local function refresh()
	local y = LOOK.Header + 6
	for index, row in rows do
		local entry = list[index]
		local def = if entry then Quests.find(Config.Quests.Daily, entry.id) else nil
		row.frame.Visible = def ~= nil
		if def == nil then
			continue
		end
		local ready = Quests.canClaim(Config.Quests.Daily, entry)
		local done = ready or entry.claimed
		row.text.Text = if ready
			then string.format(LOOK.ReadyText, def.text)
			else string.format(
				LOOK.CountText,
				def.text,
				Format.abbreviate(math.floor(entry.progress)),
				Format.abbreviate(def.target)
			)
		row.text.TextColor3 = if ready
			then COLORS.MintDeep
			elseif done then COLORS.Muted
			else COLORS.Ink
		row.tick.Visible = done
		row.track.Visible = not done
		row.share.Visible = not done
		local share = math.clamp(entry.progress / def.target, 0, 1)
		row.fill.Size = UDim2.fromScale(share, 1)
		row.share.Text = `{math.floor(share * 100)}%`
		row.frame.Position = UDim2.fromOffset(12, y)
		y += if done then LOOK.DoneRow else LOOK.Row
	end
	card.Visible = #list > 0
	card.Size = UDim2.fromOffset(LOOK.Width, y + LOOK.Footer + 6)
end

local function build(gui: ScreenGui)
	card = Kit.button(gui, UDim2.fromOffset(LOOK.Width, LOOK.Header), COLORS.Card, CORNER)
	card.Name = "Quests"
	card.Visible = false
	Skin.border(card)
	HudScale.place(card, Vector2.zero, LOOK.Offset, LOOK.PhoneScale, LOOK.PhoneOffset)
	card.Activated:Connect(function()
		UiSound.play(Config.UiTheme.Sounds.Click)
		Menu.open("Quests")
	end)

	local header = Kit.frame(card, UDim2.new(1, 0, 0, LOOK.Header))
	Icon.new("quest", UDim2.fromOffset(30, 30), header).Position = UDim2.fromOffset(9, 3)
	local title = Kit.label(
		header,
		UDim2.fromOffset(45, 8),
		UDim2.new(1, -54, 0, 21),
		18,
		nil,
		Config.Hud.TitleFont
	)
	title.Text = LOOK.Title

	for index = 1, Config.Quests.DailyCount do
		rows[index] = makeRow()
	end
	local bottom = Kit.frame(card, UDim2.new(1, -24, 0, LOOK.Footer))
	bottom.AnchorPoint = Vector2.new(0, 1)
	bottom.Position = UDim2.new(0, 12, 1, -2)
	local line = Kit.frame(bottom, UDim2.new(1, 0, 0, 1))
	line.BackgroundTransparency = 0
	line.BackgroundColor3 = COLORS.Track
	Icon.new("clock", UDim2.fromOffset(22, 22), bottom).Position = UDim2.fromOffset(1, 6)
	footer = Kit.label(bottom, UDim2.fromOffset(32, 7), UDim2.new(1, -32, 0, 19), 15)
end

function QuestListController.start()
	local gui = Kit.gui("QuestHud", Config.HudPanels.Order)
	build(gui)
	HudSwitch.observe("hudQuests", function(on: boolean)
		gui.Enabled = on
	end)
	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
	Net.listen("StateDelta", function(delta: Types.StateDelta)
		if delta.quests then
			list = delta.quests.daily
			refresh()
		end
	end)
	while true do
		local minutes = math.ceil(Quests.untilDay(Workspace:GetServerTimeNow()) / 60)
		footer.Text = string.format(LOOK.ResetText, `{minutes // 60}h {minutes % 60}m`)
		task.wait(LOOK.RefreshSeconds)
	end
end

return QuestListController
