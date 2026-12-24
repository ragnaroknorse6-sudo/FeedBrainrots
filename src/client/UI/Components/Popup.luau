--!strict
-- Modal message over a dimmed backdrop, with one or two buttons. Pops in with
-- ButtonFx.pop and removes itself when a button is pressed.
--
--   Popup.show({ Title = "Sell?", Body = "Sell Gill for 500?", Confirm = "SELL",
--       Cancel = "NO", OnConfirm = sell })

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local Config = require(ReplicatedStorage.Shared.Config)
local ButtonFx = require(script.Parent.Parent.ButtonFx)
local UiSound = require(script.Parent.Parent.UiSound)
local Button = require(script.Parent.Button)
local Skin = require(script.Parent.Parent.Skin)
local Style = require(script.Parent.Style)

local THEME = Config.UiTheme

export type Props = {
	Title: string,
	Body: string?,
	Confirm: string?, -- default "OK"
	Cancel: string?, -- nil = no cancel button
	ConfirmColor: string?,
	OnConfirm: (() -> ())?,
	OnCancel: (() -> ())?,
}

local Popup = {}

-- Returns a function that dismisses the popup (as a cancel) if still shown.
function Popup.show(props: Props): () -> ()
	local gui = Instance.new("ScreenGui")
	gui.Name = "Popup"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = THEME.Popup.DisplayOrder
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

	-- Backdrop swallows clicks behind the popup.
	local backdrop = Instance.new("TextButton")
	backdrop.Name = "Backdrop"
	backdrop.Text = ""
	backdrop.AutoButtonColor = false
	backdrop.Size = UDim2.fromScale(1, 1)
	backdrop.BackgroundColor3 = THEME.Colors.Backdrop
	backdrop.BackgroundTransparency = 1
	backdrop.Parent = gui
	TweenService:Create(
		backdrop,
		TweenInfo.new(THEME.Backdrop.FadeTime),
		{ BackgroundTransparency = THEME.Backdrop.Transparency }
	):Play()

	local box = Instance.new("Frame")
	box.Name = "Box"
	box.AnchorPoint = Vector2.new(0.5, 0.5)
	box.Position = UDim2.fromScale(0.5, 0.5)
	box.Size = THEME.Sizes.Popup
	box.BackgroundColor3 = THEME.Colors.Panel
	Style.corner(box)
	Skin.border(box, nil, THEME.Skin.WindowThickness)
	Skin.depth(box, THEME.Skin.WindowDepth)
	Style.padding(box)
	box.Parent = gui

	local title = Instance.new("TextLabel")
	title.Name = "Title"
	title.BackgroundTransparency = 1
	title.Text = props.Title
	title.Size = UDim2.fromScale(1, 0.25)
	Style.text(title, THEME.Fonts.Title, THEME.Colors.Text)
	Style.maxText(title, THEME.TextSizes.Title)
	title.Parent = box

	local body = Instance.new("TextLabel")
	body.Name = "Body"
	body.BackgroundTransparency = 1
	body.Text = props.Body or ""
	body.TextWrapped = true
	body.Position = UDim2.fromScale(0, 0.28)
	body.Size = UDim2.fromScale(1, 0.37)
	body.Font = THEME.Fonts.Body
	body.TextColor3 = THEME.Colors.TextDark
	body.TextScaled = true
	Style.maxText(body, THEME.TextSizes.Body)
	body.Parent = box

	local row = Instance.new("Frame")
	row.Name = "Buttons"
	row.BackgroundTransparency = 1
	row.AnchorPoint = Vector2.new(0, 1)
	row.Position = UDim2.fromScale(0, 1)
	row.Size = UDim2.fromScale(1, 0.3)
	local layout = Instance.new("UIListLayout")
	layout.FillDirection = Enum.FillDirection.Horizontal
	layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = THEME.Padding
	layout.Parent = row
	row.Parent = box

	local buttons: { Button.Button } = {}
	local done = false
	local function finish(confirmed: boolean)
		if done then
			return
		end
		done = true
		for _, b in buttons do
			b:Destroy()
		end
		gui:Destroy()
		local cb = if confirmed then props.OnConfirm else props.OnCancel
		if cb then
			cb()
		end
	end

	local btnSize = UDim2.fromScale(0.45, 1)
	table.insert(
		buttons,
		Button.new({
			Text = props.Confirm or "OK",
			Color = props.ConfirmColor or "Green",
			Size = btnSize,
			LayoutOrder = 1,
			OnClick = function()
				finish(true)
			end,
			Parent = row,
		})
	)
	if props.Cancel then
		table.insert(
			buttons,
			Button.new({
				Text = props.Cancel,
				Color = "Red",
				Size = btnSize,
				LayoutOrder = 2,
				Sound = THEME.Sounds.Close,
				OnClick = function()
					finish(false)
				end,
				Parent = row,
			})
		)
	end

	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
	UiSound.play(THEME.Sounds.Open)
	ButtonFx.pop(box)

	return function()
		finish(false)
	end
end

return Popup
