--!strict
-- The admin panel (steps 7.2d, 8.5e), built only when the server says this
-- player is an admin. It only sends AdminCommand; the server checks everything.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Components = script.Parent.Parent.UI.Components
local Button = require(Components.Button)
local Panel = require(Components.Panel)
local Popup = require(Components.Popup)
local Style = require(Components.Style)
local Config = require(ReplicatedStorage.Shared.Config)
local CreatureVisuals = require(ReplicatedStorage.Shared.CreatureVisuals)
local Net = require(ReplicatedStorage.Shared.Net)

local LOOK = Config.Admin.Panel
local THEME = Config.UiTheme

local AdminController = {}

-- Every creature, by rarity and then income.
local function creatureIds(): { string }
	local ids: { string } = {}
	for id in Config.Creatures do
		table.insert(ids, id)
	end
	table.sort(ids, function(a, b)
		local defA, defB = Config.Creatures[a], Config.Creatures[b]
		local orderA = Config.Rarities[defA.rarity].order
		local orderB = Config.Rarities[defB.rarity].order
		if orderA ~= orderB then
			return orderA < orderB
		elseif defA.baseIncome ~= defB.baseIncome then
			return defA.baseIncome < defB.baseIncome
		end
		return a < b
	end)
	return ids
end

local built = false
local eventIndex = 0
local rewardIndex = 1

-- An online player by the start of their name, or a typed user id.
local function userIdOf(text: string): number?
	local typed = string.lower(text)
	if typed == "" then
		return nil
	end
	for _, player in Players:GetPlayers() do
		if
			string.sub(string.lower(player.Name), 1, #typed) == typed
			or string.sub(string.lower(player.DisplayName), 1, #typed) == typed
		then
			return player.UserId
		end
	end
	return tonumber(text)
end

local function build()
	local panel = Panel.new({ Name = "Admin", Title = LOOK.Title, Size = LOOK.Size })
	local scroll = Instance.new("ScrollingFrame")
	scroll.BackgroundTransparency = 1
	scroll.BorderSizePixel = 0
	scroll.Size = UDim2.fromScale(1, 1)
	scroll.CanvasSize = UDim2.new()
	scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	scroll.ScrollBarThickness = 6
	local layout = Instance.new("UIGridLayout")
	layout.CellSize = UDim2.new(0.5, -10, 0, 40)
	layout.CellPadding = UDim2.fromOffset(8, 10)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Parent = scroll
	Style.padding(scroll) -- or the outlines are cut off
	scroll.Parent = panel.Content

	local order = 0
	local function nextOrder(): number
		order += 1
		return order
	end
	local function field(hint: string): TextBox
		local box = Instance.new("TextBox")
		box.LayoutOrder = nextOrder()
		box.PlaceholderText = hint
		box.Text = ""
		box.TextSize = LOOK.TextSize
		box.Font = THEME.Fonts.Body
		box.TextColor3 = THEME.Colors.TextDark
		box.BackgroundColor3 = THEME.Colors.Field
		box.ClearTextOnFocus = false
		Style.corner(box, THEME.SmallCorner)
		Style.outline(box)
		box.Parent = scroll
		return box
	end
	local function button(text: string, color: string, click: () -> ()): Button.Button
		return Button.new({
			Text = text,
			Color = color,
			LayoutOrder = nextOrder(),
			OnClick = click,
			Parent = scroll,
		})
	end

	local who = field("Player name or user id")
	local reason = field("Reason")
	local amount = field("Cash amount")
	local hours = field("Ban hours (0 = forever)")

	local function withUser(act: (userId: number) -> ())
		local userId = userIdOf(who.Text)
		if userId then
			act(userId)
		else
			who:CaptureFocus()
		end
	end
	button("GIVE CASH", "Green", function()
		withUser(function(userId)
			Net.send("AdminCommand", {
				cmd = "GiveCash",
				userId = userId,
				amount = tonumber(amount.Text) or 0,
			})
		end)
	end)
	button("KICK", "Orange", function()
		withUser(function(userId)
			Net.send("AdminCommand", { cmd = "Kick", userId = userId, reason = reason.Text })
		end)
	end)
	button("BAN", "Red", function()
		local length = tonumber(hours.Text)
		if length == nil then
			hours:CaptureFocus() -- never ban forever by leaving the box empty
			return
		end
		withUser(function(userId)
			Popup.show({
				Title = "Ban this player?",
				Body = `{who.Text}: {if length == 0 then "forever" else `{length} hours`}`,
				Confirm = "BAN",
				ConfirmColor = "Red",
				Cancel = "NO",
				OnConfirm = function()
					Net.send("AdminCommand", {
						cmd = "Ban",
						userId = userId,
						hours = length,
						reason = reason.Text,
					})
				end,
			})
		end)
	end)
	button("UNBAN", "Blue", function()
		withUser(function(userId)
			Net.send("AdminCommand", { cmd = "Unban", userId = userId })
		end)
	end)

	local eventIds: { string } = {}
	for id in Config.Events.Events do
		table.insert(eventIds, id)
	end
	table.sort(eventIds)
	button("NEXT EVENT", "Yellow", function()
		eventIndex = eventIndex % #eventIds + 1
		Net.send("AdminCommand", { cmd = "ForceEvent", id = eventIds[eventIndex] })
	end)
	button("END EVENT", "Grey", function()
		Net.send("AdminCommand", { cmd = "EndEvent" })
	end)

	local code = field("Code")
	local count = field("Reward amount (Income: minutes)")
	local days = field("Days it lasts (0 = no end)")
	local rewards = Config.Admin.CodeRewards
	local reward: Button.Button
	reward = button(`Reward: {rewards[rewardIndex]}`, "Yellow", function()
		rewardIndex = rewardIndex % #rewards + 1
		reward:SetText(`Reward: {rewards[rewardIndex]}`)
	end)
	button("ADD CODE", "Green", function()
		Net.send("AdminCommand", {
			cmd = "AddCode",
			code = code.Text,
			reward = rewards[rewardIndex],
			amount = tonumber(count.Text) or 0,
			days = tonumber(days.Text) or 0,
		})
	end)
	button("REMOVE CODE", "Red", function()
		Net.send("AdminCommand", { cmd = "RemoveCode", code = code.Text })
	end)

	-- One button per creature, for the player named at the top; empty = yourself.
	local models = ReplicatedStorage:WaitForChild(Config.Bubbles.CreatureModelsFolder)
	for _, id in creatureIds() do
		local name = Config.Creatures[id].displayName
		local hasModel = CreatureVisuals.findModel(models, id, 1) ~= nil
		button(
			if hasModel then name else string.format(LOOK.NoModelText, name),
			if hasModel then LOOK.CreatureColor else LOOK.NoModelColor,
			function()
				local userId = if who.Text == ""
					then Players.LocalPlayer.UserId
					else userIdOf(who.Text)
				if userId then
					Net.send("AdminCommand", {
						cmd = "GiveCreature",
						userId = userId,
						creatureId = id,
					})
				else
					who:CaptureFocus()
				end
			end
		)
	end

	local hud = Instance.new("ScreenGui")
	hud.Name = "AdminHud"
	hud.ResetOnSpawn = false
	hud.DisplayOrder = LOOK.HudOrder
	Button.new({
		Text = LOOK.ButtonText,
		Color = "Red",
		AnchorPoint = Vector2.new(0, 1),
		Position = LOOK.ButtonPosition,
		Size = LOOK.ButtonSize,
		OnClick = function()
			panel:Toggle()
		end,
		Parent = hud,
	})
	hud.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

function AdminController.start()
	local player = Players.LocalPlayer
	local function check()
		if player:GetAttribute(Config.Admin.Attribute) == true and not built then
			built = true
			build()
		end
	end
	player:GetAttributeChangedSignal(Config.Admin.Attribute):Connect(check)
	check()
end

return AdminController
