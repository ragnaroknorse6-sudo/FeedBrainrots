--!strict
-- The loading screen (step 8.2d). Lives in ReplicatedFirst so it shows before
-- anything else has arrived; its words and times come from Config.Loading once
-- that has. The only LocalScript besides the client entry point.

local ContentProvider = game:GetService("ContentProvider")
local Players = game:GetService("Players")
local ReplicatedFirst = game:GetService("ReplicatedFirst")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local startedAt = os.clock()
local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")

local gui = Instance.new("ScreenGui")
gui.Name = "Loading"
gui.IgnoreGuiInset = true
gui.DisplayOrder = 1000
gui.ResetOnSpawn = false

local cover = Instance.new("CanvasGroup")
cover.Size = UDim2.fromScale(1, 1)
cover.BackgroundColor3 = Color3.fromRGB(60, 40, 90)
cover.Parent = gui

local function text(position: UDim2, size: UDim2, color: Color3): TextLabel
	local made = Instance.new("TextLabel")
	made.AnchorPoint = Vector2.new(0.5, 0.5)
	made.Position = position
	made.Size = size
	made.BackgroundTransparency = 1
	made.Font = Enum.Font.FredokaOne
	made.TextColor3 = color
	made.TextScaled = true
	made.TextWrapped = true
	made.Text = ""
	made.Parent = cover
	return made
end

local title =
	text(UDim2.fromScale(0.5, 0.35), UDim2.fromScale(0.7, 0.2), Color3.fromRGB(255, 205, 60))
local code =
	text(UDim2.fromScale(0.5, 0.52), UDim2.fromScale(0.6, 0.06), Color3.fromRGB(110, 235, 130))
local tip =
	text(UDim2.fromScale(0.5, 0.78), UDim2.fromScale(0.7, 0.06), Color3.fromRGB(255, 255, 255))

local bar = Instance.new("Frame")
bar.AnchorPoint = Vector2.new(0.5, 0.5)
bar.Position = UDim2.fromScale(0.5, 0.66)
bar.Size = UDim2.fromScale(0.5, 0.035)
bar.BackgroundColor3 = Color3.fromRGB(35, 25, 50)
bar.Parent = cover
local barCorner = Instance.new("UICorner")
barCorner.CornerRadius = UDim.new(1, 0)
barCorner.Parent = bar
local fill = Instance.new("Frame")
fill.Size = UDim2.fromScale(0, 1)
fill.BackgroundColor3 = Color3.fromRGB(255, 170, 60)
fill.Parent = bar
barCorner:Clone().Parent = fill

gui.Parent = playerGui
ReplicatedFirst:RemoveDefaultLoadingScreen()

local Shared = ReplicatedStorage:WaitForChild("Shared")
if not game:IsLoaded() then
	game.Loaded:Wait() -- Config is complete from here on
end
local LOADING = require(Shared.Config).Loading

title.Text = LOADING.Title
if LOADING.LogoId > 0 then
	local logo = Instance.new("ImageLabel")
	logo.AnchorPoint = Vector2.new(0.5, 0.5)
	logo.Position = title.Position
	logo.Size = UDim2.fromScale(0.5, 0.35)
	logo.BackgroundTransparency = 1
	logo.ScaleType = Enum.ScaleType.Fit
	logo.Image = `rbxassetid://{LOADING.LogoId}`
	logo.Parent = cover
	title.Visible = false
end
code.Text = string.format(LOADING.LikeText, LOADING.LikeCode)
tip.Text = LOADING.Tips[math.random(#LOADING.Tips)]

-- One batch at a time, so the bar moves.
local assets = ReplicatedStorage:GetChildren()
local done = false
task.spawn(function()
	for index, asset in assets do
		pcall(ContentProvider.PreloadAsync, ContentProvider, { asset })
		fill.Size = UDim2.fromScale(index / #assets, 1)
	end
	done = true
end)
while true do
	local waited = os.clock() - startedAt
	if waited >= LOADING.MaxSeconds or (done and waited >= LOADING.MinSeconds) then
		break
	end
	task.wait(0.1)
end

local fade =
	TweenService:Create(cover, TweenInfo.new(LOADING.FadeSeconds), { GroupTransparency = 1 })
fade:Play()
fade.Completed:Wait()
gui:Destroy()

-- The pictures of the shops and creature windows, in the background, so they
-- are there the first time one opens.
local PICTURES = require(Shared.Config).Pictures
local contents: { string } = { `rbxassetid://{PICTURES.BigSheet.Image}` }
for _, group in { PICTURES.Items, PICTURES.Creatures } do
	for _, id in group do
		table.insert(contents, `rbxassetid://{id}`)
	end
end
pcall(ContentProvider.PreloadAsync, ContentProvider, contents)
