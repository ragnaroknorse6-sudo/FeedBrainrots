--!strict
-- The extra pieces a UI style puts on a window: phone ears, an awning, gold
-- rays (Config.UiStyles.Decor). Everything is slow, and still with "Low graphics".

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local Art = require(script.Parent.Art)
local Config = require(ReplicatedStorage.Shared.Config)
local Icon = require(script.Parent.Icon)
local Kit = require(script.Parent.Kit)
local Motion = require(script.Parent.Motion)

local STYLES = Config.UiStyles
local LOOK = STYLES.Decor
local MIDDLE = Vector2.new(0.5, 0.5)

type Look = typeof(STYLES.List[1].look)
type Loop = { object: Instance, info: TweenInfo, goal: { [string]: any } }

local StyleDecor = {}

local function fixed<T>(made: T & Instance): T
	made.Name = "StyleDecor"
	made:SetAttribute(STYLES.FixedAttribute, true)
	return made
end

local function loop(seconds: number, back: boolean?): TweenInfo
	return TweenInfo.new(
		seconds,
		if back then Enum.EasingStyle.Sine else Enum.EasingStyle.Linear,
		Enum.EasingDirection.InOut,
		-1,
		back == true
	)
end

local function awning(under: GuiObject, color: Color3): { Instance }
	local strip = fixed(Kit.frame(nil, UDim2.new(1, 0, 0, LOOK.AwningHeight)))
	strip.Position = UDim2.new(0, 0, 1, -1)
	strip.ClipsDescendants = true
	local count = LOOK.AwningPieces
	for index = 0, count - 1 do
		local piece = Kit.frame(
			strip,
			UDim2.new(1 / count, 1, 0, LOOK.AwningHeight * 2),
			if index % 2 == 0 then color else LOOK.AwningWhite,
			UDim.new(0, LOOK.AwningHeight - 2)
		)
		piece.Position = UDim2.new(index / count, 0, 0, -LOOK.AwningHeight)
	end
	strip.Parent = under

	-- Squares the lower corners of `under`, so no gap shows above the stripes.
	local lower = fixed(Kit.frame(nil, UDim2.fromScale(1, 0.5)))
	lower.Position = UDim2.fromScale(0, 0.5)
	lower.ClipsDescendants = true
	lower.ZIndex = 0
	local fill = Kit.frame(lower, UDim2.fromScale(1, 2), color, UDim.new())
	fill.Position = UDim2.fromScale(0, -1)
	local shade = under:FindFirstChildOfClass("UIGradient")
	if shade then
		shade:Clone().Parent = fill
	end
	lower.Parent = under
	return { strip, lower }
end

local function stall(window: GuiObject, look: any, made: { Instance })
	local header = window:FindFirstChild("Header")
	if header and header:IsA("Frame") then
		for _, piece in awning(header, header.BackgroundColor3) do
			table.insert(made, piece)
		end
	elseif window:FindFirstChild("Tiles") then
		local corner = window:FindFirstChildOfClass("UICorner")
		local strip = fixed(
			Kit.frame(
				nil,
				UDim2.new(1, 0, 0, LOOK.MenuHeader),
				look.accents.Red,
				if corner then corner.CornerRadius else nil
			)
		)
		strip.ZIndex = 0
		awning(strip, look.accents.Red)
		strip.Parent = window
		table.insert(made, strip)
	end
end

local function phone(window: GuiObject, look: any, made: { Instance })
	local border = look.windowBorder
	for _, side in { 0, 1 } do
		local ear = fixed(Kit.frame(nil, LOOK.EarSize, look.borderColor, UDim.new(0.6, 0)))
		ear.AnchorPoint = Vector2.new(0.5, 1)
		ear.Position = UDim2.new(0.12 + side * 0.76, 0, 0, border / 2)
		ear.Rotation = if side == 0 then -LOOK.EarTurn else LOOK.EarTurn
		ear.ZIndex = -1
		ear.Parent = window
		table.insert(made, ear)
	end
	local bar = fixed(Kit.frame(nil, LOOK.HomeBar, look.ink))
	bar.AnchorPoint = MIDDLE
	bar.Position = UDim2.new(0.5, 0, 1, border / 2) -- on the phone's rim, off the content
	bar.Parent = window
	table.insert(made, bar)
end

local function gold(window: GuiObject, look: any, made: { Instance }, loops: { Loop }, god: boolean)
	local glow = fixed(Instance.new("UIShadow"))
	glow.Color = look.glow
	glow.BlurRadius = UDim.new(0, LOOK.GlowBlur)
	glow.Transparency = LOOK.GlowTransparency
	glow.Parent = window
	table.insert(made, glow)

	local height = window.Size.Y
	local rays = Art.new(
		"Rays",
		UDim2.new(
			height.Scale * LOOK.RaySize,
			height.Offset * LOOK.RaySize,
			height.Scale * LOOK.RaySize,
			height.Offset * LOOK.RaySize
		)
	)
	fixed(rays)
	rays.SizeConstraint = Enum.SizeConstraint.RelativeYY
	rays.AnchorPoint = MIDDLE
	rays.Position = window.Position
	rays.ImageColor3 = LOOK.RayColor
	rays.ImageTransparency = LOOK.RayTransparency
	rays.ZIndex = window.ZIndex - 1
	rays.Visible = window.Visible
	rays.Parent = window.Parent
	table.insert(made, rays)
	table.insert(loops, { object = rays, info = loop(LOOK.RaySeconds), goal = { Rotation = 360 } })

	if not god then
		return
	end
	local border = window:FindFirstChild("Border")
	local light = border and border:FindFirstChildOfClass("UIGradient")
	if light then
		light.Color = STYLES.Rainbow
		light.Rotation = 0
		table.insert(
			loops,
			{ object = light, info = loop(LOOK.BorderSeconds), goal = { Rotation = 360 } }
		)
	end
	for _, side in { 0, 1 } do
		local star = fixed(Icon.new("star", UDim2.fromOffset(LOOK.StarSize, LOOK.StarSize)))
		star.AnchorPoint = MIDDLE
		star.Position = UDim2.fromScale(side, 1)
		star.Rotation = if side == 0 then -LOOK.EarTurn else LOOK.EarTurn
		star.ZIndex = 8
		local size = Instance.new("UIScale")
		size.Parent = star
		star.Parent = window
		table.insert(made, star)
		table.insert(loops, {
			object = size,
			info = loop(LOOK.StarSeconds, true),
			goal = { Scale = LOOK.StarSwell },
		})
	end
end

-- Dresses a painted window. Call what it returns to take everything off.
function StyleDecor.add(window: GuiObject, look: any): () -> ()
	local made: { Instance } = {}
	local loops: { Loop } = {}
	if look.decor == "Stall" then
		stall(window, look, made)
	elseif look.decor == "Phone" then
		phone(window, look, made)
	elseif look.decor == "Gold" or look.decor == "God" then
		gold(window, look, made, loops, look.decor == "God")
	end

	-- Loops run only while the window is open.
	local running: { Tween } = {}
	local function stop()
		for _, tween in running do
			tween:Cancel()
		end
		table.clear(running)
	end
	local function update()
		stop()
		for _, object in made do
			if object.Parent == window.Parent and object:IsA("GuiObject") then
				object.Visible = window.Visible -- the rays, beside the window
			end
		end
		if window.Visible and Motion.on() then
			for _, entry in loops do
				local tween = TweenService:Create(entry.object, entry.info, entry.goal)
				table.insert(running, tween)
				tween:Play()
			end
		end
	end
	local shown = window:GetPropertyChangedSignal("Visible"):Connect(update)
	update()
	return function()
		shown:Disconnect()
		stop()
		for _, object in made do
			object:Destroy()
		end
	end
end

return StyleDecor
