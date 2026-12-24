--!strict
-- A small burst of sparkles on the screen: button presses, XP, big cash gains.
--
--   Burst.over(button)          -- from the middle of a piece
--   Burst.at(Vector2.new(x, y)) -- from a point, in AbsolutePosition space

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local Icon = require(script.Parent.Icon)
local Motion = require(script.Parent.Motion)

local LOOK = require(ReplicatedStorage.Shared.Config).UiFx.Burst
local MOVE = TweenInfo.new(LOOK.Seconds, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

local Burst = {}

local gui: ScreenGui? = nil
local pool: { ImageLabel } = {}
local nextIndex = 0

local function build(): ScreenGui
	local made = Instance.new("ScreenGui")
	made.Name = "Burst"
	made.ResetOnSpawn = false
	made.ScreenInsets = Enum.ScreenInsets.None
	made.DisplayOrder = LOOK.Order
	for index = 1, LOOK.Pool do
		local spark = Icon.new("sparkle", UDim2.new(), made)
		spark.AnchorPoint = Vector2.new(0.5, 0.5)
		spark.Visible = false
		pool[index] = spark
	end
	made.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
	gui = made
	return made
end

function Burst.at(point: Vector2, reach: number?)
	if not Motion.on() then
		return
	end
	local from = point - (gui or build()).AbsolutePosition
	local far = reach or LOOK.Reach
	local turn = math.random() * math.pi * 2
	for index = 1, LOOK.Count do
		nextIndex = nextIndex % LOOK.Pool + 1
		local spark = pool[nextIndex]
		local angle = turn + index / LOOK.Count * math.pi * 2
		local size = LOOK.Size * (0.7 + math.random() * 0.6)
		spark.Position = UDim2.fromOffset(from.X, from.Y)
		spark.Size = UDim2.fromOffset(size, size)
		spark.ImageTransparency = 0
		spark.Rotation = 0
		spark.Visible = true
		TweenService:Create(spark, MOVE, {
			Position = UDim2.fromOffset(
				from.X + math.cos(angle) * far,
				from.Y + math.sin(angle) * far
			),
			Size = UDim2.new(),
			ImageTransparency = 0.3,
			Rotation = LOOK.Turn,
		}):Play()
	end
end

function Burst.over(piece: GuiObject)
	local size = piece.AbsoluteSize
	Burst.at(
		piece.AbsolutePosition + size / 2,
		math.clamp(math.max(size.X, size.Y) * 0.5 + LOOK.Beyond, LOOK.Reach, LOOK.MaxReach)
	)
end

return Burst
