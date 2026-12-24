--!strict
-- Floating "+$" numbers over each of your creatures and your collect pad as
-- they earn (step 4.6a). Only a picture of IncomeService's ticks: the amounts
-- are worked out here and nothing is sent. The labels are pooled.

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

local CreatureInfo = require(script.Parent.Parent.Creatures.CreatureInfo)
local HudScale = require(script.Parent.Parent.UI.HudScale)
local Config = require(ReplicatedStorage.Shared.Config)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)

local INCOME = Config.Income
local POP = INCOME.Pop
local TAG = Config.Plot.Roam.Tag

type Label = { part: Part, gui: BillboardGui, text: TextLabel }

local IncomePopController = {}

local pool: { Label } = {}
local nextLabel = 0
local boostUntil = 0

local function buildPool()
	local folder = Instance.new("Folder")
	folder.Name = "IncomePops"
	for index = 1, POP.PoolSize do
		local part = Instance.new("Part")
		part.Anchored = true
		part.CanCollide, part.CanQuery, part.CanTouch = false, false, false
		part.Transparency = 1
		part.Size = Vector3.one
		local gui = Instance.new("BillboardGui")
		gui.MaxDistance = POP.Range
		gui.StudsOffset = Vector3.zAxis * POP.TowardCamera
		gui.Parent = part
		local text = Instance.new("TextLabel")
		text.Size = UDim2.fromScale(1, 1)
		text.BackgroundTransparency = 1
		text.Font = Enum.Font.FredokaOne
		text.TextScaled = true
		text.TextColor3 = INCOME.GainColor
		text.TextTransparency = 1
		text.TextStrokeTransparency = 1
		text.Parent = gui
		part.Parent = folder
		pool[index] = { part = part, gui = gui, text = text }
	end
	folder.Parent = Workspace
end

local rise = TweenInfo.new(POP.Seconds, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local fade = TweenInfo.new(POP.Seconds, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
local FADED = { TextTransparency = 1, TextStrokeTransparency = 1 }

local function pop(position: Vector3, amount: number)
	nextLabel = nextLabel % #pool + 1
	local label = pool[nextLabel]
	label.part.Position = position
	label.text.Text = `+${Format.abbreviate(amount)}`
	label.text.TextTransparency = 0
	label.text.TextStrokeTransparency = POP.StrokeTransparency
	TweenService:Create(label.part, rise, { Position = position + Vector3.yAxis * POP.Rise }):Play()
	TweenService:Create(label.text, fade, FADED):Play()
end

local function padOf(creature: Model): BasePart?
	local folder = creature.Parent
	local plot = if folder then folder.Parent else nil
	local found = if plot then plot:FindFirstChild(INCOME.PadName, true) else nil
	if found == nil or found:IsA("BasePart") then
		return found :: BasePart?
	end
	return found:FindFirstChildWhichIsA("BasePart", true)
end

local function show()
	local camera = Workspace.CurrentCamera
	if camera == nil then
		return
	end
	local eye = camera.CFrame.Position
	local seconds = POP.EverySeconds
	if boostUntil > Workspace:GetServerTimeNow() then
		seconds *= INCOME.BoostMult
	end
	local total = 0
	local pad: BasePart? = nil
	for _, instance in CollectionService:GetTagged(TAG) do
		if not CreatureInfo.isMine(instance) then
			continue
		end
		local model = instance :: Model
		local record = CreatureInfo.recordOf(model)
		if record == nil then
			continue
		end
		local amount = CreatureInfo.incomeOf(record) * seconds
		total += amount
		pad = pad or padOf(model)
		if (model:GetPivot().Position - eye).Magnitude <= POP.Range then
			local box, size = model:GetBoundingBox()
			pop(box.Position + Vector3.yAxis * (size.Y / 2 + POP.Height), amount)
		end
	end
	if pad and total > 0 and (pad.Position - eye).Magnitude <= POP.Range then
		pop(pad.Position + Vector3.yAxis * POP.PadHeight, total)
	end
end

function IncomePopController.start()
	buildPool()
	HudScale.observe(function(compact: boolean)
		for _, label in pool do
			label.gui.Size = if compact then POP.PhoneSize else POP.Size
		end
	end)
	Net.listen("StateDelta", function(delta: Types.StateDelta)
		if delta.boosts then
			boostUntil = delta.boosts[INCOME.BoostKey] or 0
		end
	end)
	task.spawn(function()
		while true do
			task.wait(POP.EverySeconds)
			show()
		end
	end)
end

return IncomePopController
