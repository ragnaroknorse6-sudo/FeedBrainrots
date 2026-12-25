--!strict
-- The rebirth panel (step 2.13b): the jobs of the open chapter, what you gain
-- and lose, the prices, and a button for each way to pay (cash or trophies) that
-- needs a second tap. It only sends the
-- intent; the server counts the jobs, checks the payment and does the rebirth.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Accent = require(script.Parent.Parent.UI.Accent)
local Button = require(script.Parent.Parent.UI.Components.Button)
local JobMarkers = require(script.Parent.Parent.Rebirth.JobMarkers)
local Panel = require(script.Parent.Parent.UI.Components.Panel)
local Menu = require(script.Parent.Parent.UI.Menu)
local Config = require(ReplicatedStorage.Shared.Config)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local Net = require(ReplicatedStorage.Shared.Net)
local Rebirth = require(ReplicatedStorage.Shared.Math.Rebirth)
local RebirthJobs = require(ReplicatedStorage.Shared.Math.RebirthJobs)
local Style = require(script.Parent.Parent.UI.Components.Style)
local Types = require(ReplicatedStorage.Shared.Types)

local LOOK = Config.RebirthFx.Panel
local ROWS = LOOK.Rows
local THEME = Config.UiTheme

type JobRow = { frame: Frame, fill: Frame, title: TextLabel, count: TextLabel }

local MasteryController = require(script.Parent.MasteryController)

local RebirthController = {}

local panel: Panel.Panel
local payButtons: { [Types.RebirthPay]: Button.Button } = {}
local hudButton: Menu.Entry
local header: TextLabel
local jobsTitle: TextLabel
local jobRows: { JobRow } = {}
local progress: { [string]: number } = {}
local loseList: TextLabel
local gainList: TextLabel
local creatureCount = 0
local sureUntil = 0
local surePay: Types.RebirthPay? = nil -- the button tapped once

local function attribute(name: string): number
	local value = Players.LocalPlayer:GetAttribute(name)
	return if typeof(value) == "number" then value else 0
end

local function canPay(row: Types.RebirthDef, pay: Types.RebirthPay): boolean
	return Rebirth.canPay(row, pay, attribute("Cash"), attribute(Config.Trophies.Attribute))
end

local function multAt(rebirths: number): number
	local row = Config.Rebirths[rebirths]
	return if row then row.incomeMult else 1
end

local function loseLines(): string
	local tier = attribute(Config.Speed.TierAttribute)
	local kept = Rebirth.keptTier(tier, Config.Speed.Ladder.RebirthKeep, 0)
	local lines = {
		`All your cash (${Format.abbreviate(attribute("Cash"))})`,
		`Every creature: base ({creatureCount}), stash and trips`,
		"Slot, base lock and carry speed upgrades",
	}
	if kept < tier then
		-- Tiers bought with Robux are never lost, so this is the worst case.
		table.insert(lines, `Speed tier {tier} drops to {kept} (bought tiers stay)`)
	end
	return table.concat(lines, "\n")
end

local function gainLines(row: Types.RebirthDef, rebirths: number): string
	local lines = { `{row.incomeMult}x income for good (now {multAt(rebirths)}x)` }
	if row.slots > 0 then
		table.insert(lines, `+{row.slots} starting slots`)
	end
	if row.baseSkin then
		table.insert(lines, `{row.baseSkin} base skin`)
	end
	local creature = if row.creatureId then Config.Creatures[row.creatureId] else nil
	if creature then
		table.insert(lines, `Exclusive creature: {creature.displayName}`)
	elseif row.creatureRarity then
		table.insert(lines, `A random {row.creatureRarity} creature`)
	end
	if row.title then
		table.insert(lines, `Title: {row.title}`)
	end
	return table.concat(lines, "\n")
end

-- The open chapter's rows, or none when every job is done.
local function refreshJobs(chapters: { Types.RebirthChapter }): boolean
	local open = RebirthJobs.current(chapters, progress)
	local chapter = if open then chapters[open] else nil
	jobsTitle.Text = if chapter
		then string.format(LOOK.ChapterTitle, open, #chapters, chapter.name, chapter.reward.text)
		else LOOK.JobsDoneTitle
	for index, row in jobRows do
		local job = if chapter then chapter.jobs[index] else nil
		row.frame.Visible = job ~= nil
		if job then
			local count = math.floor(progress[job.id] or 0) -- Speed Points come in fractions
			local done = RebirthJobs.isDone(job, progress)
			row.title.Text = job.text
			row.count.Text = if done then "Done" else `{count}/{job.target}`
			row.fill.Size = UDim2.fromScale(math.min(count / job.target, 1), 1)
			row.fill.BackgroundColor3 = if done then LOOK.JobDoneColor else LOOK.JobFillColor
		end
	end
	return chapter == nil
end

-- The HUD button's count and the signs over places to go to.
local function refreshHud()
	local rebirths = attribute("Rebirths")
	local row, chapters = Config.Rebirths[rebirths + 1], Config.RebirthJobs[rebirths + 1]
	local places: { string } = {}
	if row == nil or chapters == nil then
		hudButton:SetDot(false)
		hudButton:SetNote("")
		JobMarkers.show(places)
		return
	end
	local done, total = RebirthJobs.count(chapters, progress)
	hudButton:SetNote(`{done}/{total}`)
	hudButton:SetDot(done == total and (canPay(row, "Cash") or canPay(row, "Trophies")))
	local open = RebirthJobs.current(chapters, progress)
	for _, job in if open then chapters[open].jobs else {} do
		if job.type == "Visit" and job.tag and not RebirthJobs.isDone(job, progress) then
			table.insert(places, job.tag)
		end
	end
	JobMarkers.show(places)
end

local function refresh()
	if not panel:IsOpen() then
		return
	end
	local rebirths = attribute("Rebirths")
	local row = Config.Rebirths[rebirths + 1]
	if row == nil then
		header.Text = LOOK.MaxText
		loseList.Text, gainList.Text, jobsTitle.Text = "", "", ""
		for _, jobRow in jobRows do
			jobRow.frame.Visible = false
		end
		for _, button in payButtons do
			button.Instance.Visible = false
		end
		return
	end
	header.Text = string.format(
		LOOK.HeaderText,
		rebirths + 1,
		Format.abbreviate(attribute("Cash")),
		Format.abbreviate(row.cash),
		attribute(Config.Trophies.Attribute),
		row.trophies
	)
	loseList.Text = loseLines()
	gainList.Text = gainLines(row, rebirths)
	local jobsDone = refreshJobs(Config.RebirthJobs[rebirths + 1])
	for pay, button in payButtons do
		local enough = canPay(row, pay)
		local price = if pay == "Cash" then Format.abbreviate(row.cash) else tostring(row.trophies)
		button:SetEnabled(jobsDone and enough)
		button:SetText(
			if not jobsDone
				then LOOK.NeedJobsText
				elseif not enough then LOOK.NeedText[pay]
				elseif surePay == pay and os.clock() < sureUntil then LOOK.SureText
				else string.format(LOOK.PayText[pay], price)
		)
	end
end

local function onConfirm(pay: Types.RebirthPay)
	if surePay == pay and os.clock() < sureUntil then
		sureUntil = 0
		Net.send("Rebirth", { from = attribute("Rebirths"), pay = pay })
		panel:Close()
		return
	end
	surePay = pay
	sureUntil = os.clock() + LOOK.SureSeconds
	refresh()
	task.delay(LOOK.SureSeconds, refresh)
end

local function text(parent: Instance, position: UDim2, size: UDim2, color: Color3): TextLabel
	local made = Instance.new("TextLabel")
	made.BackgroundTransparency = 1
	made.Position = position
	made.Size = size
	made.Font = THEME.Fonts.Title
	made.TextColor3 = color
	made.TextScaled = true
	made.Parent = parent
	-- Shrinks on small screens, never grows past the set size.
	local limit = Instance.new("UITextSizeConstraint")
	limit.MaxTextSize = LOOK.LineTextSize
	limit.Parent = made
	return made
end

-- A titled list on the right side.
local function sideList(
	title: string,
	color: Color3,
	titleY: number,
	listY: number,
	listHeight: number
): TextLabel
	local x = 1 - ROWS.SideWidth
	local heading = text(
		panel.Content,
		UDim2.fromScale(x, titleY),
		UDim2.fromScale(ROWS.SideWidth, ROWS.HeadingHeight),
		color
	)
	heading.Text = title
	local list = text(
		panel.Content,
		UDim2.fromScale(x, listY),
		UDim2.fromScale(ROWS.SideWidth, listHeight),
		THEME.Colors.TextDark
	)
	list.TextWrapped = true
	list.TextYAlignment = Enum.TextYAlignment.Top
	return list
end

local function buildJobRow(index: number): JobRow
	local frame = Instance.new("Frame")
	frame.Name = "Job"
	frame.Position = UDim2.fromScale(0, ROWS.JobsY + ROWS.JobStep * (index - 1))
	frame.Size = UDim2.fromScale(ROWS.JobsWidth, ROWS.JobHeight)
	frame.BackgroundColor3 = Accent.card(index)
	Style.corner(frame, THEME.SmallCorner)
	Style.outline(frame)
	frame.Parent = panel.Content
	-- The row itself is the progress bar.
	local fill = Instance.new("Frame")
	fill.Name = "Fill"
	fill.BorderSizePixel = 0
	fill.Size = UDim2.fromScale(0, 1)
	Style.corner(fill, THEME.SmallCorner)
	fill.Parent = frame
	local title =
		text(frame, UDim2.fromScale(0.03, 0.12), UDim2.fromScale(0.72, 0.76), THEME.Colors.TextDark)
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.ZIndex = fill.ZIndex + 1
	local count =
		text(frame, UDim2.fromScale(0.77, 0.12), UDim2.fromScale(0.2, 0.76), THEME.Colors.TextDark)
	count.TextXAlignment = Enum.TextXAlignment.Right
	count.ZIndex = fill.ZIndex + 1
	return { frame = frame, fill = fill, title = title, count = count }
end

local function build()
	panel = Panel.new({ Name = "Rebirth", Title = LOOK.Title, Size = LOOK.Size })
	header = text(
		panel.Content,
		UDim2.new(),
		UDim2.fromScale(1, ROWS.HeaderHeight),
		THEME.Colors.TextDark
	)
	jobsTitle = text(
		panel.Content,
		UDim2.fromScale(0, ROWS.JobsTitleY),
		UDim2.fromScale(ROWS.JobsWidth, ROWS.HeadingHeight),
		THEME.Colors.TextDark
	)
	for index = 1, LOOK.MaxJobs do
		jobRows[index] = buildJobRow(index)
	end
	gainList =
		sideList(LOOK.GainTitle, LOOK.GainColor, ROWS.GainY, ROWS.GainListY, ROWS.GainListHeight)
	loseList =
		sideList(LOOK.LoseTitle, LOOK.LoseColor, ROWS.LoseY, ROWS.LoseListY, ROWS.LoseListHeight)

	local keep = text(
		panel.Content,
		UDim2.fromScale(0, ROWS.KeepY),
		UDim2.fromScale(1, ROWS.KeepHeight),
		THEME.Colors.TextDark
	)
	keep.TextWrapped = true
	keep.Text = `{LOOK.KeepText}\n{LOOK.EarnText}`

	for index, pay in { "Cash", "Trophies" } :: { Types.RebirthPay } do
		payButtons[pay] = Button.new({
			Text = "",
			Color = if pay == "Cash" then LOOK.ButtonColor else LOOK.TrophyColor,
			Size = UDim2.fromScale(ROWS.PayWidth, ROWS.ConfirmHeight),
			MaxHeight = LOOK.ConfirmSize.Y,
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.fromScale((index - 1) * (ROWS.PayWidth + ROWS.PayGap), 1),
			OnClick = function()
				onConfirm(pay)
			end,
			Parent = panel.Content,
		})
	end

	Button.new({
		Text = Config.Mastery.Panel.OpenText,
		Color = Config.Mastery.Panel.OpenColor,
		Size = UDim2.fromScale(ROWS.SkillsWidth, ROWS.ConfirmHeight),
		MaxHeight = LOOK.ConfirmSize.Y,
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.fromScale(1, 1),
		OnClick = MasteryController.open,
		Parent = panel.Content,
	})

	hudButton = Menu.button("Rebirth", function()
		panel:Toggle()
	end)
end

function RebirthController.start()
	build()
	panel.Opened:Connect(function()
		sureUntil = 0
		refresh()
	end)
	Net.listen("StateDelta", function(delta: Types.StateDelta)
		if delta.creatures then
			creatureCount = #delta.creatures
			refresh()
		end
		if delta.rebirthJobs then
			progress = delta.rebirthJobs
			refresh()
			refreshHud()
		end
	end)
	local player = Players.LocalPlayer
	for _, name in { "Cash", "Rebirths", Config.Speed.TierAttribute, Config.Trophies.Attribute } do
		player:GetAttributeChangedSignal(name):Connect(refresh)
	end
	for _, name in { "Cash", "Rebirths", Config.Trophies.Attribute } do
		player:GetAttributeChangedSignal(name):Connect(refreshHud)
	end
	task.spawn(JobMarkers.run)
end

return RebirthController
