--!strict
-- The Settings panel (step 4.7): four switches and the code box. The server
-- saves a switch and sends it back; only then does it change here.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local SettingsEffects = require(script.Parent.Parent.Effects.SettingsEffects)
local ButtonFx = require(script.Parent.Parent.UI.ButtonFx)
local Button = require(script.Parent.Parent.UI.Components.Button)
local Panel = require(script.Parent.Parent.UI.Components.Panel)
local Style = require(script.Parent.Parent.UI.Components.Style)
local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)

local LOOK = Config.Settings.Panel
local THEME = Config.UiTheme

local SettingsController = {}

local settings: Types.Settings? = nil
local panel: Panel.Panel
local switches: { [string]: Button.Button } = {}
local codeBox: TextBox
local result: TextLabel

-- True if this player asked not to see other players' announcements.
function SettingsController.hidesAnnouncements(): boolean
	return settings ~= nil and settings.hideAnnouncements
end

local function limitText(parent: Instance)
	-- Shrinks on small screens, never grows past the set size.
	local limit = Instance.new("UITextSizeConstraint")
	limit.MaxTextSize = LOOK.TextSize
	limit.Parent = parent
end

local function text(position: UDim2, size: UDim2): TextLabel
	local made = Instance.new("TextLabel")
	made.BackgroundTransparency = 1
	made.Position = position
	made.Size = size
	made.Font = THEME.Fonts.Title
	made.Text = ""
	made.TextColor3 = THEME.Colors.TextDark
	made.TextScaled = true
	made.TextWrapped = true
	made.TextXAlignment = Enum.TextXAlignment.Left
	made.Parent = panel.Content
	limitText(made)
	return made
end

local function refresh()
	if settings == nil then
		return
	end
	for key, switch in switches do
		local on = (settings :: any)[key] == true
		switch:SetText(if on then LOOK.OnText else LOOK.OffText)
		switch:SetColor(if on then LOOK.OnColor else LOOK.OffColor)
	end
end

local function redeem()
	if string.find(codeBox.Text, "%S") == nil then
		return
	end
	result.Text = ""
	Net.send("RedeemCode", { code = codeBox.Text })
end

local function onResult(payload: Types.CodeResultPayload)
	result.Text = payload.text
	result.TextColor3 = if payload.ok then LOOK.GoodColor else LOOK.BadColor
	if payload.ok then
		codeBox.Text = ""
	end
	ButtonFx.pop(result)
end

local function buildCodeBox(top: number)
	text(UDim2.fromScale(0.02, top), UDim2.fromScale(0.96, 0.09)).Text = LOOK.CodeTitle

	codeBox = Instance.new("TextBox")
	codeBox.Name = "CodeBox"
	codeBox.Position = UDim2.fromScale(0.02, top + 0.1)
	codeBox.Size = UDim2.fromScale(0.58, LOOK.RowHeight)
	codeBox.BackgroundColor3 = LOOK.CodeBoxColor
	codeBox.Font = THEME.Fonts.Title
	codeBox.Text = ""
	codeBox.PlaceholderText = LOOK.CodeHint
	codeBox.TextColor3 = THEME.Colors.TextDark
	codeBox.TextScaled = true
	codeBox.ClearTextOnFocus = false
	Style.corner(codeBox, THEME.SmallCorner)
	Style.outline(codeBox)
	Style.padding(codeBox)
	limitText(codeBox)
	codeBox.Parent = panel.Content
	codeBox:GetPropertyChangedSignal("Text"):Connect(function()
		if #codeBox.Text > Config.Codes.MaxLength then
			codeBox.Text = string.sub(codeBox.Text, 1, Config.Codes.MaxLength)
		end
	end)
	codeBox.FocusLost:Connect(function(enterPressed: boolean)
		if enterPressed then
			redeem()
		end
	end)

	Button.new({
		Text = LOOK.CodeButton,
		Color = LOOK.CodeButtonColor,
		-- Centred, because a button grows when hovered.
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.81, top + 0.1 + LOOK.RowHeight / 2),
		Size = UDim2.fromScale(0.32, LOOK.RowHeight),
		OnClick = redeem,
		Parent = panel.Content,
	})
	result = text(
		UDim2.fromScale(0.02, top + 0.12 + LOOK.RowHeight),
		UDim2.fromScale(0.96, 0.98 - (top + 0.12 + LOOK.RowHeight))
	)
	result.Name = "CodeResult"
end

local function build()
	panel = Panel.new({ Name = "Settings", Title = LOOK.Title, Size = LOOK.Size })
	local step = LOOK.RowHeight + LOOK.RowGap
	for index, row in Config.Settings.Rows do
		local top = (index - 1) * step
		text(UDim2.fromScale(0.02, top), UDim2.fromScale(0.7, LOOK.RowHeight)).Text = row.text
		switches[row.key] = Button.new({
			Color = LOOK.OffColor,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.86, top + LOOK.RowHeight / 2),
			Size = UDim2.fromScale(0.22, LOOK.RowHeight),
			OnClick = function()
				if settings then
					Net.send(
						"SetSetting",
						{ key = row.key, value = not (settings :: any)[row.key] }
					)
				end
			end,
			Parent = panel.Content,
		})
	end
	buildCodeBox(#Config.Settings.Rows * step)

	local hud = Instance.new("ScreenGui")
	hud.Name = "SettingsHud"
	hud.ResetOnSpawn = false
	hud.DisplayOrder = LOOK.HudOrder
	Button.new({
		Text = LOOK.ButtonText,
		Color = LOOK.ButtonColor,
		Size = LOOK.ButtonSize,
		AnchorPoint = Vector2.new(0, 0.5),
		Position = LOOK.ButtonPosition,
		OnClick = function()
			panel:Toggle()
		end,
		Parent = hud,
	})
	hud.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

function SettingsController.start()
	SettingsEffects.init()
	build()
	panel.Closed:Connect(function()
		result.Text = ""
	end)
	Net.listen("CodeResult", onResult)
	Net.listen("StateDelta", function(delta: Types.StateDelta)
		if delta.settings then
			local received = delta.settings :: Types.Settings
			settings = received
			refresh()
			SettingsEffects.apply(received)
		end
	end)
end

return SettingsController
