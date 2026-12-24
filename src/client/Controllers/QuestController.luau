--!strict
-- The quest panel (step 6.5c): daily quests on the left, weekly on the right,
-- each with a progress bar and a Claim button, and the time to the next roll.
-- The server counts and pays (QuestService).

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Accent = require(script.Parent.Parent.UI.Accent)
local Button = require(script.Parent.Parent.UI.Components.Button)
local GuideController = require(script.Parent.GuideController)
local Panel = require(script.Parent.Parent.UI.Components.Panel)
local Goal = require(script.Parent.Parent.UI.Goal)
local Menu = require(script.Parent.Parent.UI.Menu)
local Style = require(script.Parent.Parent.UI.Components.Style)
local Config = require(ReplicatedStorage.Shared.Config)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local Net = require(ReplicatedStorage.Shared.Net)
local Quests = require(ReplicatedStorage.Shared.Math.Quests)
local Types = require(ReplicatedStorage.Shared.Types)

local QUESTS = Config.Quests
local LOOK = QUESTS.Panel
local GOAL = Config.Hud.Goal
local PLACES = Config.Hud.QuestPlaces
local THEME = Config.UiTheme

type Row = {
	frame: Frame,
	title: TextLabel,
	reward: TextLabel,
	fill: Frame,
	count: TextLabel,
	button: Button.Button,
	id: string,
}

type Column = {
	pool: { Types.QuestDef },
	list: { Types.QuestProgress },
	header: TextLabel,
	headerText: string,
	untilNext: (unixSeconds: number) -> number,
	rows: { Row },
}

local QuestController = {}

local panel: Panel.Panel
local hudButton: Menu.Entry
local daily: Column
local weekly: Column

local function text(parent: Instance, position: UDim2, size: UDim2, color: Color3): TextLabel
	local made = Instance.new("TextLabel")
	made.BackgroundTransparency = 1
	made.Position = position
	made.Size = size
	made.Font = THEME.Fonts.Title
	made.TextColor3 = color
	made.TextScaled = true
	made.TextWrapped = true
	made.Parent = parent
	-- Shrinks on small screens, never grows past the set size.
	local limit = Instance.new("UITextSizeConstraint")
	limit.MaxTextSize = LOOK.TextSize
	limit.Parent = made
	return made
end

local function duration(seconds: number): string
	local minutes = math.ceil(seconds / 60)
	local hours = minutes // 60
	if hours >= 24 then
		return `{hours // 24}d {hours % 24}h`
	end
	return `{hours}h {minutes % 60}m`
end

local function refreshColumn(column: Column)
	for index, row in column.rows do
		local entry = column.list[index]
		local def = if entry then Quests.find(column.pool, entry.id) else nil
		row.frame.Visible = def ~= nil
		if entry == nil or def == nil then
			continue
		end
		local ready = Quests.canClaim(column.pool, entry)
		row.id = entry.id
		row.title.Text = def.text
		row.reward.Text = string.format(LOOK.RewardText, def.reward.text)
		row.fill.Size = UDim2.fromScale(math.clamp(entry.progress / def.target, 0, 1), 1)
		-- Speed Points come in fractions.
		row.count.Text =
			`{Format.abbreviate(math.floor(entry.progress))} / {Format.abbreviate(def.target)}`
		row.frame.BackgroundColor3 = if entry.claimed
			then LOOK.CardClaimedColor
			elseif ready then LOOK.CardReadyColor
			else Accent.card(index + (if column.pool == QUESTS.Weekly then 3 else 0))
		row.button:SetEnabled(ready)
		row.button:SetText(if entry.claimed then LOOK.ClaimedText else LOOK.ClaimText)
		row.button.Instance.Visible = ready or entry.claimed
	end
end

local function readyCount(column: Column): number
	local count = 0
	for _, entry in column.list do
		if Quests.canClaim(column.pool, entry) then
			count += 1
		end
	end
	return count
end

-- The goal pill: a finished quest to collect, else the one nearest its end.
local function refreshGoal()
	local best: Types.QuestDef? = nil
	local bestShare, bestProgress = -1, 0
	local ready: Types.QuestDef? = nil
	for _, column in { daily, weekly } do
		for _, entry in column.list do
			local def = Quests.find(column.pool, entry.id)
			if def == nil or entry.claimed then
				continue
			end
			if Quests.canClaim(column.pool, entry) then
				ready = ready or def
			elseif entry.progress / def.target > bestShare then
				best, bestShare, bestProgress = def, entry.progress / def.target, entry.progress
			end
		end
	end
	local done, open = ready, best
	Goal.set(
		"QuestReady",
		if done
			then {
				icon = "quest",
				text = string.format(GOAL.QuestReadyText, done.reward.text),
				done = true,
				onClick = function()
					panel:Toggle()
				end,
			}
			else nil
	)
	Goal.set(
		"Quest",
		if open
			then {
				icon = "quest",
				text = string.format(
					GOAL.QuestText,
					open.text,
					Format.abbreviate(math.floor(bestProgress)),
					Format.abbreviate(open.target)
				),
				progress = bestShare,
				onClick = function()
					local place = PLACES[open.type]
					if place then
						GuideController.go(place)
					else
						panel:Toggle()
					end
				end,
			}
			else nil
	)
end

local function refresh()
	local ready = readyCount(daily) + readyCount(weekly)
	hudButton:SetBadge(ready)
	refreshGoal()
	refreshColumn(daily)
	refreshColumn(weekly)
end

local function refreshTimes()
	local now = Workspace:GetServerTimeNow()
	for _, column in { daily, weekly } do
		column.header.Text = string.format(column.headerText, duration(column.untilNext(now)))
	end
end

local function buildRow(parent: Frame, position: UDim2, size: UDim2): Row
	local frame = Instance.new("Frame")
	frame.Name = "Quest"
	frame.Position = position
	frame.Size = size
	frame.Visible = false
	Style.corner(frame)
	Style.outline(frame)
	frame.Parent = parent

	local title =
		text(frame, UDim2.fromScale(0.04, 0.05), UDim2.fromScale(0.92, 0.24), THEME.Colors.TextDark)
	title.TextXAlignment = Enum.TextXAlignment.Left

	local bar = Instance.new("Frame")
	bar.Name = "Bar"
	bar.Position = UDim2.fromScale(0.04, 0.31)
	bar.Size = UDim2.fromScale(0.92, 0.16)
	bar.BackgroundColor3 = LOOK.BarBackColor
	Style.corner(bar, THEME.SmallCorner)
	bar.Parent = frame
	local fill = Instance.new("Frame")
	fill.Name = "Fill"
	fill.BorderSizePixel = 0
	fill.BackgroundColor3 = LOOK.BarColor
	fill.Size = UDim2.fromScale(0, 1)
	Style.corner(fill, THEME.SmallCorner)
	fill.Parent = bar
	local count = text(bar, UDim2.new(), UDim2.fromScale(1, 1), THEME.Colors.Text)
	count.ZIndex = fill.ZIndex + 1

	local reward =
		text(frame, UDim2.fromScale(0.04, 0.55), UDim2.fromScale(0.5, 0.38), LOOK.RewardColor)
	reward.TextXAlignment = Enum.TextXAlignment.Left

	local row: Row
	local button = Button.new({
		Color = LOOK.ReadyColor,
		-- Centred, because a button grows when hovered.
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.77, 0.74),
		Size = UDim2.fromScale(0.38, 0.46),
		MaxHeight = THEME.Sizes.RowButtonMax,
		OnClick = function()
			Net.send("ClaimQuest", { id = row.id })
		end,
		Parent = frame,
	})
	row = {
		frame = frame,
		title = title,
		reward = reward,
		fill = fill,
		count = count,
		button = button,
		id = "",
	}
	return row
end

local function buildColumn(
	x: number,
	pool: { Types.QuestDef },
	count: number,
	headerText: string,
	untilNext: (unixSeconds: number) -> number
): Column
	local width = (1 - LOOK.ColumnGap) / 2
	local area = Instance.new("Frame")
	area.Name = "Column"
	area.BackgroundTransparency = 1
	area.Position = UDim2.fromScale(x * (width + LOOK.ColumnGap), 0)
	area.Size = UDim2.fromScale(width, 1)
	area.Parent = panel.Content

	local header =
		text(area, UDim2.new(), UDim2.fromScale(1, LOOK.HeaderHeight), THEME.Colors.TextDark)
	local height = (1 - LOOK.HeaderHeight - LOOK.RowGap * count) / count
	local rows: { Row } = {}
	for index = 1, count do
		local y = LOOK.HeaderHeight + LOOK.RowGap * index + height * (index - 1)
		rows[index] = buildRow(area, UDim2.fromScale(0, y), UDim2.fromScale(1, height))
	end
	return {
		pool = pool,
		list = {},
		header = header,
		headerText = headerText,
		untilNext = untilNext,
		rows = rows,
	}
end

local function build()
	panel = Panel.new({ Name = "Quests", Title = LOOK.Title, Size = LOOK.Size })
	daily = buildColumn(0, QUESTS.Daily, QUESTS.DailyCount, LOOK.DailyTitle, Quests.untilDay)
	weekly = buildColumn(1, QUESTS.Weekly, QUESTS.WeeklyCount, LOOK.WeeklyTitle, Quests.untilWeek)

	hudButton = Menu.button("Quests", function()
		panel:Toggle()
	end)
end

function QuestController.start()
	build()
	-- The countdown runs only while the panel is open.
	panel.Opened:Connect(function()
		while panel:IsOpen() do
			refreshTimes()
			task.wait(1)
		end
	end)
	Net.listen("StateDelta", function(delta: Types.StateDelta)
		if delta.quests then
			daily.list = delta.quests.daily
			weekly.list = delta.quests.weekly
			refresh()
		end
	end)
end

return QuestController
