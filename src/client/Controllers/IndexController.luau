--!strict
-- The creature Index panel (steps 4.4b, 4.4c): a grid of every creature by
-- rarity, black silhouettes for the ones not found, a dot for each mutation
-- found, a spinning 3D preview of the one tapped, and a reward for each
-- finished row. The server keeps the list and pays (IndexService).

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local Button = require(script.Parent.Parent.UI.Components.Button)
local CreaturePicture = require(script.Parent.Parent.UI.CreaturePicture)
local Panel = require(script.Parent.Parent.UI.Components.Panel)
local Menu = require(script.Parent.Parent.UI.Menu)
local Style = require(script.Parent.Parent.UI.Components.Style)
local Config = require(ReplicatedStorage.Shared.Config)
local CreatureVisuals = require(ReplicatedStorage.Shared.CreatureVisuals)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local Index = require(ReplicatedStorage.Shared.Math.Index)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)

local INDEX = Config.Index
local LOOK = INDEX.Panel
local THEME = Config.UiTheme

-- A ViewportFrame with one creature in it.
type View = {
	frame: ViewportFrame,
	camera: Camera,
	missing: TextLabel, -- shown for a creature with no model yet
	model: Model?,
	centre: Vector3,
	back: number, -- camera distance
}

type Card = {
	button: TextButton,
	picture: CreaturePicture.CreaturePicture,
	name: TextLabel,
	income: TextLabel,
	dots: { Frame },
}
type Row = { title: TextLabel, reward: TextLabel, claim: Button.Button }

local IndexController = {}

local panel: Panel.Panel
local hudButton: Menu.Entry
local preview: View
local previewName: TextLabel
local previewNote: TextLabel
local previewMutations: TextLabel
local previewDots: { Frame } = {}
local cards: { [string]: Card } = {}
local rows: { [string]: Row } = {}
local selected: string? = nil
local stageButtons: { Button.Button } = {} -- in the order of Config.Stages
local modelsLoaded = false
local discovered: { [string]: { [string]: boolean } } = {}
local rewards: { [string]: boolean } = {}
local owned: { [string]: number } = {} -- on the base and in the stash
local creatures: { Types.CreatureRecord } = {}
local stash: { Types.CreatureRecord } = {}

-- Pieces -------------------------------------------------------------------------

local function text(parent: Instance, position: UDim2, size: UDim2, color: Color3): TextLabel
	local made = Instance.new("TextLabel")
	made.BackgroundTransparency = 1
	made.Position = position
	made.Size = size
	made.Font = THEME.Fonts.Title
	made.TextColor3 = color
	made.TextScaled = true
	made.TextWrapped = true
	made.Parent = parent
	-- Shrinks on small screens, never grows past the set size.
	local limit = Instance.new("UITextSizeConstraint")
	limit.MaxTextSize = LOOK.TextSize
	limit.Parent = made
	return made
end

local function makeDots(parent: Instance, position: UDim2): { Frame }
	local holder = Instance.new("Frame")
	holder.Name = "Mutations"
	holder.BackgroundTransparency = 1
	holder.AnchorPoint = Vector2.new(0.5, 1)
	holder.Position = position
	holder.Size = UDim2.new(1, 0, 0, LOOK.DotSize)
	local layout = Instance.new("UIListLayout")
	layout.FillDirection = Enum.FillDirection.Horizontal
	layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = UDim.new(0, LOOK.DotGap)
	layout.Parent = holder
	local dots: { Frame } = {}
	for order, id in INDEX.MutationOrder do
		local dot = Instance.new("Frame")
		dot.Name = id
		dot.LayoutOrder = order
		dot.Size = UDim2.fromOffset(LOOK.DotSize, LOOK.DotSize)
		Style.corner(dot, UDim.new(0.5, 0))
		dot.Parent = holder
		dots[order] = dot
	end
	holder.Parent = parent
	return dots
end

local function paintDots(dots: { Frame }, found: { [string]: boolean }?)
	for order, id in INDEX.MutationOrder do
		dots[order].BackgroundColor3 = if found and found[id]
			then (Config.Collection.MutationColors :: any)[id]
			else LOOK.DotEmptyColor
	end
end

-- 3D views -------------------------------------------------------------------------

local function makeView(parent: Instance, position: UDim2, size: UDim2): View
	local frame = Instance.new("ViewportFrame")
	frame.BackgroundTransparency = 1
	frame.Position = position
	frame.Size = size
	local camera = Instance.new("Camera")
	camera.FieldOfView = LOOK.CameraFov
	camera.Parent = frame
	frame.CurrentCamera = camera
	local missing = text(frame, UDim2.new(), UDim2.fromScale(1, 1), THEME.Colors.TextDark)
	missing.Text = LOOK.NoModelText
	missing.Visible = false
	frame.Parent = parent
	return {
		frame = frame,
		camera = camera,
		missing = missing,
		model = nil,
		centre = Vector3.zero,
		back = 1,
	}
end

-- Points the camera at the model from the front, turned `radians` round it.
local function aim(view: View, radians: number)
	local direction = CFrame.Angles(0, radians, 0) * LOOK.CameraDirection.Unit
	view.camera.CFrame = CFrame.lookAt(view.centre + direction * view.back, view.centre)
end

local function showModel(view: View, creatureId: string, level: number)
	if view.model then
		view.model:Destroy()
		view.model = nil
	end
	local model = CreatureVisuals.clonePicture(creatureId, level)
	view.missing.Visible = model == nil
	if model == nil then
		return
	end
	model.Parent = view.frame
	local box, size = model:GetBoundingBox()
	view.model = model
	view.centre = box.Position
	view.back = size.Magnitude / 2 / math.tan(math.rad(LOOK.CameraFov / 2))
	aim(view, 0)
end

-- Black until the creature is found.
local function setSilhouette(view: View, unknown: boolean)
	view.frame.ImageColor3 = if unknown then Color3.new() else Color3.new(1, 1, 1)
end

-- Refresh ----------------------------------------------------------------------------

local function refreshPreview()
	local id = selected
	if id == nil then
		return
	end
	local def = Config.Creatures[id]
	local found = discovered[id]
	setSilhouette(preview, found == nil)
	previewName.Text = if found then def.displayName else LOOK.UnknownName
	previewNote.Text = if found
		then string.format(
			LOOK.IncomeText,
			Config.Rarities[def.rarity].displayName,
			Format.abbreviate(def.baseIncome)
		)
		else LOOK.UnknownNote
	local count = 0
	for _, mutation in INDEX.MutationOrder do
		if found and found[mutation] then
			count += 1
		end
	end
	previewMutations.Text = string.format(LOOK.MutationsText, count, #INDEX.MutationOrder)
	paintDots(previewDots, found)
end

local function refresh()
	local ready = 0
	for _, rarity in INDEX.Rows do
		local row = rows[rarity]
		local found, total = Index.progress(Config.Creatures, discovered, rarity)
		local canClaim = Index.canClaim(Config.Creatures, discovered, rewards, rarity)
		if canClaim then
			ready += 1
		end
		row.title.Text =
			string.format(LOOK.ProgressText, Config.Rarities[rarity].displayName, found, total)
		row.claim.Instance.Visible = canClaim or rewards[rarity] == true
		row.claim:SetEnabled(canClaim)
		row.claim:SetText(if canClaim then LOOK.ClaimText else LOOK.ClaimedText)
	end
	for id, card in cards do
		local found = discovered[id]
		card.name.Text = if found then Config.Creatures[id].displayName else LOOK.UnknownName
		card.button.BackgroundColor3 = if id == selected
			then LOOK.SelectedColor
			elseif found then LOOK.CardColor
			else LOOK.UnknownColor
		card.picture:SetHidden(found == nil)
		local income = Format.abbreviate(Config.Creatures[id].baseIncome)
		local count = owned[id]
		card.income.Text = if found == nil
			then ""
			elseif count then string.format(LOOK.CardOwnedText, income, count)
			else string.format(LOOK.CardIncomeText, income)
		paintDots(card.dots, found)
	end
	hudButton:SetBadge(ready)
	refreshPreview()
end

-- Shows one growth stage of the selected creature. The buttons are hidden while
-- a creature has one model for all its stages.
local function showStage(index: number)
	local id = selected
	if id == nil then
		return
	end
	showModel(preview, id, Config.Stages[index].fromLevel)
	local folder = ReplicatedStorage:FindFirstChild(Config.Bubbles.CreatureModelsFolder)
	local any = false
	for _, stage in Config.Stages do
		local _, staged = CreatureVisuals.findModel(folder, id, stage.fromLevel)
		any = any or staged
	end
	for order, button in stageButtons do
		button.Instance.Visible = any
		button:SetColor(if order == index then LOOK.StageSelectedColor else LOOK.StageButtonColor)
	end
end

local function pick(id: string)
	if selected ~= id then
		selected = id
		showStage(1)
	end
	refresh()
end

-- Building -----------------------------------------------------------------------------

local function buildCard(parent: Instance, id: string, order: number)
	local button = Instance.new("TextButton")
	button.Name = id
	button.Text = ""
	button.AutoButtonColor = true
	button.LayoutOrder = order
	Style.corner(button)
	Style.outline(button)
	local holder = Instance.new("Frame")
	holder.Name = "Picture"
	holder.BackgroundTransparency = 1
	holder.Position = UDim2.fromScale(0.05, 0.03)
	holder.Size = UDim2.fromScale(0.9, 0.52)
	holder.Parent = button
	local picture = CreaturePicture.new(holder)
	local name =
		text(button, UDim2.fromScale(0.05, 0.56), UDim2.fromScale(0.9, 0.2), THEME.Colors.TextDark)
	local income =
		text(button, UDim2.fromScale(0.05, 0.76), UDim2.fromScale(0.9, 0.12), LOOK.CardIncomeColor)
	local dots = makeDots(button, UDim2.new(0.5, 0, 1, -LOOK.DotGap))
	button.Activated:Connect(function()
		pick(id)
	end)
	button.Parent = parent
	cards[id] = { button = button, picture = picture, name = name, income = income, dots = dots }
end

local function buildRow(list: Instance, rarity: Types.RarityId, order: number)
	local section = Instance.new("Frame")
	section.Name = rarity
	section.BackgroundTransparency = 1
	section.LayoutOrder = order
	section.AutomaticSize = Enum.AutomaticSize.Y
	section.Size = UDim2.fromScale(1, 0)
	section.Parent = list

	local header = Instance.new("Frame")
	header.Name = "Header"
	header.BackgroundColor3 =
		Config.Rarities[rarity].color:Lerp(THEME.Colors.Panel, LOOK.HeaderFade)
	header.Size = UDim2.new(1, 0, 0, LOOK.HeaderHeight)
	Style.corner(header, THEME.SmallCorner)
	header.Parent = section
	local title =
		text(header, UDim2.fromScale(0.03, 0.05), UDim2.fromScale(0.6, 0.5), THEME.Colors.TextDark)
	title.TextXAlignment = Enum.TextXAlignment.Left
	local reward =
		text(header, UDim2.fromScale(0.03, 0.55), UDim2.fromScale(0.6, 0.4), THEME.Colors.TextDark)
	reward.TextXAlignment = Enum.TextXAlignment.Left
	reward.Text = string.format(LOOK.RewardText, INDEX.RowRewards[rarity].text)
	local claim = Button.new({
		Color = LOOK.ReadyColor,
		-- Centred, because a button grows when hovered.
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.82, 0.5),
		Size = UDim2.fromScale(0.3, 0.76),
		OnClick = function()
			Net.send("ClaimIndexReward", { rarity = rarity })
		end,
		Parent = header,
	})
	rows[rarity] = { title = title, reward = reward, claim = claim }

	local grid = Instance.new("Frame")
	grid.Name = "Grid"
	grid.BackgroundTransparency = 1
	grid.Position = UDim2.fromOffset(0, LOOK.HeaderHeight + LOOK.CardGap)
	grid.AutomaticSize = Enum.AutomaticSize.Y
	grid.Size = UDim2.fromScale(1, 0)
	local layout = Instance.new("UIGridLayout")
	layout.CellSize = LOOK.CardSize
	layout.CellPadding = UDim2.fromOffset(LOOK.CardGap, LOOK.CardGap)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout.Parent = grid
	grid.Parent = section
	for cardOrder, id in Index.idsOf(Config.Creatures, rarity) do
		buildCard(grid, id, cardOrder)
	end
end

local function buildList()
	local list = Instance.new("ScrollingFrame")
	list.Name = "List"
	list.BackgroundTransparency = 1
	list.BorderSizePixel = 0
	list.Size = UDim2.fromScale(LOOK.ListShare, 1)
	list.CanvasSize = UDim2.new()
	list.AutomaticCanvasSize = Enum.AutomaticSize.Y
	list.ScrollingDirection = Enum.ScrollingDirection.Y
	list.ScrollBarThickness = LOOK.ScrollBar
	list.ScrollBarImageColor3 = THEME.Colors.Outline
	local layout = Instance.new("UIListLayout")
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = UDim.new(0, LOOK.RowGap)
	layout.Parent = list
	-- Keeps outlines and the scroll bar off the cards.
	local padding = Instance.new("UIPadding")
	padding.PaddingLeft = UDim.new(0, THEME.Outline.Thickness)
	padding.PaddingRight = UDim.new(0, LOOK.ScrollBar * 2)
	padding.PaddingBottom = UDim.new(0, THEME.Outline.Thickness)
	padding.Parent = list
	list.Parent = panel.Content
	for order, rarity in INDEX.Rows do
		buildRow(list, rarity, order)
	end
end

local function buildPreview()
	local side = Instance.new("Frame")
	side.Name = "Preview"
	side.BackgroundTransparency = 1
	side.AnchorPoint = Vector2.new(1, 0)
	side.Position = UDim2.fromScale(1, 0)
	side.Size = UDim2.fromScale(1 - LOOK.ListShare - 0.02, 1)
	side.Parent = panel.Content
	preview = makeView(side, UDim2.new(), UDim2.fromScale(1, 0.49))
	for index, stage in Config.Stages do
		stageButtons[index] = Button.new({
			Text = stage.name,
			Color = LOOK.StageButtonColor,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale((index - 0.5) / #Config.Stages, 0.54),
			Size = UDim2.fromScale(0.96 / #Config.Stages, 0.09),
			OnClick = function()
				showStage(index)
			end,
			Parent = side,
		})
	end
	previewName =
		text(side, UDim2.fromScale(0, 0.6), UDim2.fromScale(1, 0.1), THEME.Colors.TextDark)
	previewNote =
		text(side, UDim2.fromScale(0, 0.71), UDim2.fromScale(1, 0.13), THEME.Colors.TextDark)
	previewMutations =
		text(side, UDim2.fromScale(0, 0.86), UDim2.fromScale(1, 0.06), THEME.Colors.TextDark)
	previewDots = makeDots(side, UDim2.fromScale(0.5, 0.98))
end

local function buildHud()
	hudButton = Menu.button("Index", function()
		panel:Toggle()
	end)
end

-- The pictures load the first time the panel opens, one a frame.
local function loadModels()
	if modelsLoaded then
		return
	end
	modelsLoaded = true
	pick(Index.idsOf(Config.Creatures, INDEX.Rows[1])[1])
	for _, rarity in INDEX.Rows do
		for _, id in Index.idsOf(Config.Creatures, rarity) do
			cards[id].picture:Set(id)
			task.wait()
		end
	end
end

function IndexController.start()
	panel = Panel.new({ Name = "Index", Title = LOOK.Title, Size = LOOK.Size })
	buildList()
	buildPreview()
	buildHud()
	refresh()

	local spin: RBXScriptConnection? = nil
	panel.Opened:Connect(function()
		local angle = 0
		spin = RunService.RenderStepped:Connect(function(dt: number)
			angle += math.rad(LOOK.SpinDegreesPerSecond) * dt
			aim(preview, angle)
		end)
		loadModels()
	end)
	panel.Closed:Connect(function()
		if spin then
			spin:Disconnect()
			spin = nil
		end
	end)
	Net.listen("StateDelta", function(delta: Types.StateDelta)
		if delta.index then
			discovered = delta.index.discovered
			rewards = delta.index.rewards
		end
		if delta.creatures or delta.stash then
			creatures = delta.creatures or creatures
			stash = delta.stash or stash
			table.clear(owned)
			for _, records in { creatures, stash } do
				for _, record in records do
					owned[record.id] = (owned[record.id] or 0) + 1
				end
			end
		end
		if delta.index or delta.creatures or delta.stash then
			refresh()
		end
	end)
end

return IndexController
