--!strict
-- The Update Log panel (step 6.7a). The server opens it once per version.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Panel = require(script.Parent.Parent.UI.Components.Panel)
local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)

local LOG = Config.UpdateLog
local THEME = Config.UiTheme

local UpdateLogController = {}

local panel: Panel.Panel? = nil

local function build(): Panel.Panel
	local made = Panel.new({ Name = "UpdateLog", Title = LOG.Title, Size = LOG.Panel.Size })
	local scroll = Instance.new("ScrollingFrame")
	scroll.BackgroundTransparency = 1
	scroll.BorderSizePixel = 0
	scroll.Size = UDim2.fromScale(1, 1)
	scroll.CanvasSize = UDim2.new()
	scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	scroll.ScrollBarThickness = 6
	local layout = Instance.new("UIListLayout")
	layout.Padding = THEME.Padding
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Parent = scroll
	for index, entry in LOG.Entries do
		local text = Instance.new("TextLabel")
		text.LayoutOrder = index
		text.BackgroundTransparency = 1
		text.Size = UDim2.new(1, -10, 0, 0)
		text.AutomaticSize = Enum.AutomaticSize.Y
		text.Font = THEME.Fonts.Title
		text.TextColor3 = THEME.Colors.TextDark
		text.TextSize = LOG.Panel.TextSize
		text.TextWrapped = true
		text.TextXAlignment = Enum.TextXAlignment.Left
		text.Text =
			`Version {entry.version} ({entry.date})\n• {table.concat(entry.lines, "\n• ")}`
		text.Parent = scroll
	end
	scroll.Parent = made.Content
	return made
end

function UpdateLogController.open()
	local shown = panel or build()
	panel = shown
	shown:Open()
end

function UpdateLogController.start()
	Net.listen("OpenPanel", function(payload: any)
		if payload.panel == "UpdateLog" then
			task.delay(LOG.Panel.OpenDelaySeconds, UpdateLogController.open)
		end
	end)
end

return UpdateLogController
