--!strict
-- The crosshair in the middle of the screen and the "hold to aim" hint under
-- it. AimController decides when each one shows.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)

local Signal = require(ReplicatedStorage.Shared.Util.Signal)
local HudScale = require(script.Parent.Parent.UI.HudScale)
local Meters = require(script.Parent.Parent.UI.Meters)

local LOOK = Config.Weapons.Crosshair
local CENTRE = UDim2.fromScale(0.5, 0.5)
local MIDDLE = Vector2.new(0.5, 0.5)

export type Crosshair = {
	show: (self: Crosshair, visible: boolean, onTarget: boolean) -> (),
	hint: (self: Crosshair, text: string) -> (),
}

local Crosshair = {}

-- The crosshair came up (true) or went away (false).
Crosshair.Shown = Signal.new() :: Signal.Signal<boolean>
-- A weapon draws its own frame round the middle (true), so the scope ring goes.
Crosshair.Replaced = Signal.new() :: Signal.Signal<boolean>

function Crosshair.new(): Crosshair
	local gui = Instance.new("ScreenGui")
	gui.Name = "Crosshair"
	gui.ResetOnSpawn = false
	gui.ScreenInsets = Enum.ScreenInsets.None -- the true middle of the view

	local holder = Instance.new("Frame")
	holder.Name = "Holder"
	holder.AnchorPoint = MIDDLE
	holder.Position = CENTRE
	holder.Size = UDim2.fromOffset(0, 0)
	holder.BackgroundTransparency = 1
	holder.Visible = false
	holder.Parent = gui

	local marks: { Frame } = {}
	local function mark(x: number, y: number, width: number, height: number)
		local frame = Instance.new("Frame")
		frame.AnchorPoint = MIDDLE
		frame.Position = UDim2.fromOffset(x, y)
		frame.Size = UDim2.fromOffset(width, height)
		frame.BackgroundColor3 = LOOK.Color
		frame.BorderSizePixel = 0
		local stroke = Instance.new("UIStroke")
		stroke.Color = LOOK.OutlineColor
		stroke.Thickness = LOOK.Outline
		stroke.Parent = frame
		frame.Parent = holder
		table.insert(marks, frame)
	end
	mark(0, 0, LOOK.Thickness, LOOK.Thickness)
	local scope = Meters.new("Scope", UDim2.fromOffset(LOOK.ScopeSize, LOOK.ScopeSize), holder)
	scope.ImageColor3 = LOOK.ScopeColor
	HudScale.attach(scope, Config.Weapons.ChargeHud.PhoneScale)
	Crosshair.Replaced:Connect(function(replaced: boolean)
		scope.Visible = not replaced
	end)

	local label = Instance.new("TextLabel")
	label.Name = "Hint"
	label.AnchorPoint = MIDDLE
	label.Position = LOOK.HintPosition
	label.Size = LOOK.HintSize
	label.BackgroundTransparency = 1
	label.Font = Enum.Font.FredokaOne
	label.TextSize = LOOK.HintTextSize
	label.TextColor3 = LOOK.Color
	label.TextStrokeColor3 = LOOK.OutlineColor
	label.TextStrokeTransparency = 0
	label.Visible = false
	label.Parent = gui

	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")

	local wasOnTarget = false
	local hintTimer: thread? = nil

	return {
		show = function(_self: Crosshair, visible: boolean, onTarget: boolean)
			if holder.Visible ~= visible then
				holder.Visible = visible
				Crosshair.Shown:Fire(visible)
			end
			if visible then
				label.Visible = false
			end
			if onTarget ~= wasOnTarget then
				wasOnTarget = onTarget
				scope.ImageColor3 = if onTarget then LOOK.TargetColor else LOOK.ScopeColor
				for _, frame in marks do
					frame.BackgroundColor3 = if onTarget then LOOK.TargetColor else LOOK.Color
				end
			end
		end,
		hint = function(_self: Crosshair, text: string)
			if hintTimer then
				task.cancel(hintTimer)
			end
			label.Text = text
			label.Visible = true
			hintTimer = task.delay(LOOK.HintSeconds, function()
				hintTimer = nil
				label.Visible = false
			end)
		end,
	}
end

return Crosshair
