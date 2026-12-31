--!strict
-- The Friends panel (steps 6.6b, 6.6d, 6.7a, 8.5c): friend boost, invites, the
-- group and its gift, the Update Log and the bug report box.

local GroupService = game:GetService("GroupService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SocialService = game:GetService("SocialService")

local Components = script.Parent.Parent.UI.Components
local Button = require(Components.Button)
local Panel = require(Components.Panel)
local Menu = require(script.Parent.Parent.UI.Menu)
local Style = require(Components.Style)
local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local FriendGiftController = require(script.Parent.FriendGiftController)
local UpdateLogController = require(script.Parent.UpdateLogController)

local SOCIAL = Config.Social
local LOOK = SOCIAL.Panel
local THEME = Config.UiTheme

local SocialController = {}

local player = Players.LocalPlayer
local panel: Panel.Panel
local boostLabel: TextLabel
local bugBox: TextBox

local function invite()
	task.spawn(function()
		local ok, can = pcall(SocialService.CanSendGameInviteAsync, SocialService, player)
		if ok and can then
			pcall(SocialService.PromptGameInvite, SocialService, player)
		else
			boostLabel.Text = SOCIAL.Text.CantInvite
		end
	end)
end

local function join()
	task.spawn(function()
		pcall(GroupService.PromptJoinAsync, GroupService, SOCIAL.Group.Id)
	end)
end

local function sendBug()
	if #bugBox.Text < SOCIAL.Bugs.MinLength then
		boostLabel.Text = SOCIAL.Text.BugShort
		return
	end
	Net.send("ReportBug", { text = bugBox.Text })
	bugBox.Text = ""
end

local function refreshBoost()
	local boost = player:GetAttribute(SOCIAL.Friends.BoostAttribute)
	local percent = math.round((if typeof(boost) == "number" then boost else 0) * 100)
	boostLabel.Text = string.format(LOOK.BoostText, percent)
end

local function limitText(parent: Instance)
	local limit = Instance.new("UITextSizeConstraint")
	limit.MaxTextSize = LOOK.TextSize
	limit.Parent = parent
end

local function build()
	panel = Panel.new({ Name = "Social", Title = LOOK.Title, Size = LOOK.Size })
	boostLabel = Instance.new("TextLabel")
	boostLabel.Name = "Boost"
	boostLabel.BackgroundTransparency = 1
	boostLabel.Size = UDim2.fromScale(1, 0.14)
	boostLabel.Font = THEME.Fonts.Title
	boostLabel.TextColor3 = THEME.Colors.TextDark
	boostLabel.TextScaled = true
	boostLabel.TextWrapped = true
	limitText(boostLabel)
	boostLabel.Parent = panel.Content

	local rows: { { text: string, color: string, click: () -> () } } = {
		{ text = LOOK.InviteText, color = "Green", click = invite },
		{
			text = Config.FriendGifts.Panel.OpenText,
			color = "Purple",
			click = function()
				panel:Close()
				FriendGiftController.open()
			end,
		},
		{
			text = LOOK.NewsText,
			color = "Yellow",
			click = function()
				panel:Close()
				UpdateLogController.open()
			end,
		},
	}
	if SOCIAL.Group.Id > 0 then
		table.insert(rows, 3, { text = LOOK.JoinText, color = "Blue", click = join })
		table.insert(rows, 4, {
			text = LOOK.ClaimText,
			color = "Orange",
			click = function()
				Net.send("ClaimGroupReward", {})
			end,
		})
	end
	local step = math.min(LOOK.RowMax, LOOK.RowsHeight / #rows)
	for index, row in rows do
		Button.new({
			Text = row.text,
			Color = row.color,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, LOOK.RowsTop + (index - 0.5) * step),
			Size = UDim2.fromScale(0.7, step - LOOK.RowGap),
			MaxHeight = THEME.Sizes.RowButtonMax,
			OnClick = row.click,
			Parent = panel.Content,
		})
	end

	bugBox = Instance.new("TextBox")
	bugBox.Name = "BugBox"
	bugBox.AnchorPoint = Vector2.new(0, 1)
	bugBox.Position = UDim2.fromScale(0.02, 0.98)
	bugBox.Size = UDim2.fromScale(0.68, 0.18)
	bugBox.BackgroundColor3 = THEME.Colors.Field
	bugBox.PlaceholderText = LOOK.BugHint
	bugBox.Text = ""
	bugBox.TextColor3 = THEME.Colors.TextDark
	bugBox.Font = THEME.Fonts.Body
	bugBox.TextScaled = true
	bugBox.TextWrapped = true
	bugBox.ClearTextOnFocus = false
	Style.corner(bugBox, THEME.SmallCorner)
	Style.outline(bugBox)
	limitText(bugBox)
	bugBox.Parent = panel.Content
	bugBox:GetPropertyChangedSignal("Text"):Connect(function()
		if #bugBox.Text > SOCIAL.Bugs.MaxLength then
			bugBox.Text = string.sub(bugBox.Text, 1, SOCIAL.Bugs.MaxLength)
		end
	end)
	Button.new({
		Text = LOOK.BugButton,
		Color = "Green",
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.fromScale(0.86, 0.97),
		Size = UDim2.fromScale(0.22, 0.16),
		MaxHeight = THEME.Sizes.RowButtonMax,
		OnClick = sendBug,
		Parent = panel.Content,
	})

	Menu.button("Friends", function()
		refreshBoost()
		panel:Toggle()
	end)
end

function SocialController.start()
	build()
	refreshBoost()
	player:GetAttributeChangedSignal(SOCIAL.Friends.BoostAttribute):Connect(refreshBoost)
end

return SocialController
