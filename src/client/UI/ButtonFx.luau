--!strict
-- Tap, hover, press, idle-pulse, pop-in, shake and panel open/close animations
-- for GuiButtons and Frames. Client-only juice: it never sends anything.
--
--   local fx = ButtonFx.bind(button, { Idle = true })   -- returns a cleanup fn
--   ButtonFx.pop(frame)         -- bouncy appear (level-up banner, toasts)
--   ButtonFx.shake(button)      -- "no" squeeze (cannot afford, base locked)
--   ButtonFx.raise(button)      -- a 3D lip; the button sinks onto it when pressed
--   ButtonFx.openPanel(frame) / ButtonFx.closePanel(frame)
--
-- Optional image states: set Attributes ImageDefault / ImageHover / ImagePressed
-- (rbxassetid strings of the *_default / _hover / _pressed PNGs) and they swap.

local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Burst = require(script.Parent.Burst)
local Motion = require(script.Parent.Motion)

local FX = Config.UiFx

-- All of the holder. Not exactly 1, so a full size set on the button is told apart.
local FULL = UDim2.fromScale(0.9999, 1)

local ButtonFx = {}

export type BindOptions = {
	Idle: boolean?,
	OnTap: (() -> ())?,
}

local function getScale(gui: GuiObject): UIScale
	local existing = gui:FindFirstChild("FxScale")
	if existing and existing:IsA("UIScale") then
		return existing
	end
	local s = Instance.new("UIScale")
	s.Name = "FxScale"
	s.Parent = gui
	return s
end

local function tween(
	inst: Instance,
	time: number,
	style: Enum.EasingStyle,
	dir: Enum.EasingDirection,
	props: { [string]: any }
): Tween
	local info = TweenInfo.new(time, style, dir)
	local t = TweenService:Create(inst, info, props)
	t:Play()
	return t
end

local function setImage(button: GuiButton, attr: string)
	local id = button:GetAttribute(attr)
	if typeof(id) == "string" and id ~= "" and button:IsA("ImageButton") then
		button.Image = id
	end
end

function ButtonFx.bind(button: GuiButton, options: BindOptions?): () -> ()
	local opts: BindOptions = options or {}
	local scale = getScale(button)
	local conns: { RBXScriptConnection } = {}
	local active: Tween? = nil
	local hovering = false
	local idleOn = opts.Idle == true
	local idleT = 0
	local lastTap = 0

	local function play(t: Tween)
		if active then
			active:Cancel()
		end
		active = t
	end

	local function toRest()
		local target = if hovering then FX.Hover.Scale else 1
		play(
			tween(
				scale,
				FX.Release.Time,
				Enum.EasingStyle.Back,
				Enum.EasingDirection.Out,
				{ Scale = target }
			)
		)
		setImage(button, if hovering then "ImageHover" else "ImageDefault")
	end

	table.insert(
		conns,
		button.MouseEnter:Connect(function()
			hovering = true
			idleOn = false
			play(
				tween(
					scale,
					FX.Hover.Time,
					Enum.EasingStyle.Quad,
					Enum.EasingDirection.Out,
					{ Scale = FX.Hover.Scale }
				)
			)
			setImage(button, "ImageHover")
		end)
	)
	table.insert(
		conns,
		button.MouseLeave:Connect(function()
			hovering = false
			idleOn = opts.Idle == true
			toRest()
		end)
	)
	table.insert(
		conns,
		button.MouseButton1Down:Connect(function()
			idleOn = false
			play(
				tween(
					scale,
					FX.Press.Time,
					Enum.EasingStyle.Quad,
					Enum.EasingDirection.Out,
					{ Scale = FX.Press.Scale }
				)
			)
			setImage(button, "ImagePressed")
		end)
	)
	table.insert(
		conns,
		button.MouseButton1Up:Connect(function()
			idleOn = opts.Idle == true and not hovering
			-- Release springs past 1 then settles (the "tap" bounce).
			scale.Scale = FX.Press.Scale
			play(
				tween(
					scale,
					FX.Release.Time,
					Enum.EasingStyle.Elastic,
					Enum.EasingDirection.Out,
					{ Scale = if hovering then FX.Hover.Scale else 1 }
				)
			)
			setImage(button, if hovering then "ImageHover" else "ImageDefault")
		end)
	)
	table.insert(
		conns,
		button.Activated:Connect(function()
			local now = os.clock()
			if now - lastTap < FX.Cooldown.Debounce then
				return
			end
			lastTap = now
			if opts.OnTap then
				opts.OnTap()
			end
		end)
	)

	if opts.Idle then
		table.insert(
			conns,
			RunService.RenderStepped:Connect(function(dt: number)
				if not idleOn then
					return
				end
				idleT += dt
				scale.Scale = 1 + math.sin(idleT / FX.Idle.Period * math.pi * 2) * FX.Idle.Scale
			end)
		)
	end

	setImage(button, "ImageDefault")

	return function()
		for _, c in conns do
			c:Disconnect()
		end
		table.clear(conns)
		if active then
			active:Cancel()
		end
		scale:Destroy()
	end
end

-- A layout decides where its children are, so a button in one cannot sink. It gets
-- a holder in its place, which follows what is set on the button.
local function hold(button: GuiButton)
	local holder = Instance.new("Frame")
	holder.Name = button.Name
	holder.BackgroundTransparency = 1
	holder.LayoutOrder = button.LayoutOrder
	holder.Visible = button.Visible
	holder.Size = button.Size
	holder.Parent = button.Parent
	button.AnchorPoint = Vector2.zero
	button.Position = UDim2.new()
	button.Size = FULL
	button.Parent = holder
	button:GetPropertyChangedSignal("Size"):Connect(function()
		if button.Size ~= FULL then
			holder.Size = button.Size
			button.Size = FULL
		end
	end)
	button:GetPropertyChangedSignal("Visible"):Connect(function()
		holder.Visible = button.Visible
	end)
	button:GetPropertyChangedSignal("LayoutOrder"):Connect(function()
		holder.LayoutOrder = button.LayoutOrder
	end)
end

-- Call it once the button has its parent, size and colour. inLayout: give a
-- button inside a layout a holder, so it sinks too.
function ButtonFx.raise(button: GuiButton, depth: number?, inLayout: boolean?)
	local look = FX.Raise
	local full = depth or look.Depth
	local parent = button.Parent
	local placed = parent == nil or parent:FindFirstChildWhichIsA("UIGridStyleLayout") == nil
	if not placed and inLayout then
		hold(button)
		placed = true
	end
	local border = button:FindFirstChildWhichIsA("UIStroke")
	local edge = if border then border.Thickness else 0
	local lip = Instance.new("UIShadow")
	lip.Name = "Lip"
	lip.BlurRadius = UDim.new()
	lip.Spread = UDim2.fromOffset(edge, edge)
	lip.Offset = UDim2.fromOffset(0, full)
	lip.Transparency = 0
	local function paint()
		lip.Color = button.BackgroundColor3:Lerp(Color3.new(), look.Shade)
	end
	paint()
	button:GetPropertyChangedSignal("BackgroundColor3"):Connect(paint)
	lip.Parent = button

	local down = false
	local rest: UDim2? = nil -- where the button belongs, while it is moved
	local turn = 0
	local pressedAt = 0
	local function move(sunk: number, time: number): Tween
		local info = TweenInfo.new(time, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		TweenService:Create(lip, info, { Offset = UDim2.fromOffset(0, full - sunk) }):Play()
		local home = rest or button.Position
		local target = if placed then home + UDim2.fromOffset(0, sunk) else home
		local moving = TweenService:Create(button, info, { Position = target })
		moving:Play()
		return moving
	end
	local function press()
		if down then
			return
		end
		down = true
		turn += 1
		pressedAt = os.clock()
		rest = rest or button.Position
		move(full - look.Pressed, look.DownTime)
	end
	local function release()
		if not down then
			return
		end
		down = false
		turn += 1
		local mine = turn
		task.delay(math.max(0, look.Hold - (os.clock() - pressedAt)), function()
			if turn ~= mine then
				return
			end
			move(0, look.UpTime).Completed:Once(function()
				if turn == mine then
					rest = nil
				end
			end)
		end)
	end
	button.Activated:Connect(function()
		Burst.over(button)
	end)
	button.MouseButton1Down:Connect(press)
	button.MouseButton1Up:Connect(release)
	button.MouseLeave:Connect(release)
	button.Activated:Connect(function(input: InputObject?)
		-- A gamepad has no mouse button: show the whole press.
		if input and string.find(input.UserInputType.Name, "Gamepad") then
			press()
			release()
		end
	end)
end

function ButtonFx.pop(gui: GuiObject)
	local scale = getScale(gui)
	scale.Scale = FX.Pop.From
	gui.Visible = true
	tween(scale, FX.Pop.Time, Enum.EasingStyle.Back, Enum.EasingDirection.Out, { Scale = 1 })
end

-- The other way round: shrinks away, then hides. A pop meanwhile wins.
function ButtonFx.unpop(gui: GuiObject)
	local shrink = tween(
		getScale(gui),
		FX.Pop.Time,
		Enum.EasingStyle.Quad,
		Enum.EasingDirection.In,
		{ Scale = 0 }
	)
	shrink.Completed:Once(function(state: Enum.PlaybackState)
		if state == Enum.PlaybackState.Completed then
			gui.Visible = false
		end
	end)
end

-- Pops centred pictures in one after the other.
function ButtonFx.cascade(pictures: { GuiObject })
	if not Motion.on() then
		return
	end
	local look = FX.Cascade
	for index, picture in pictures do
		local scale = getScale(picture)
		scale.Scale = look.From
		local info = TweenInfo.new(
			look.Time,
			Enum.EasingStyle.Back,
			Enum.EasingDirection.Out,
			0,
			false,
			(index - 1) * look.Step
		)
		TweenService:Create(scale, info, { Scale = 1 }):Play()
	end
end

-- The picture on a button grows a little under the mouse.
function ButtonFx.lively(button: GuiButton, picture: GuiObject)
	local scale = getScale(picture)
	local info = TweenInfo.new(FX.Hover.Time, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
	button.MouseEnter:Connect(function()
		TweenService:Create(scale, info, { Scale = FX.Cascade.Hover }):Play()
	end)
	button.MouseLeave:Connect(function()
		TweenService:Create(scale, info, { Scale = 1 }):Play()
	end)
end

-- A light that keeps running over a rounded button, until it is destroyed.
function ButtonFx.shine(button: GuiButton)
	if not Motion.on() then
		return
	end
	local look = FX.Shine
	local light = Instance.new("Frame")
	light.Name = "Shine"
	light.BackgroundColor3 = Color3.new(1, 1, 1)
	light.BorderSizePixel = 0
	light.Size = UDim2.fromScale(1, 1)
	local round = button:FindFirstChildOfClass("UICorner")
	if round then
		round:Clone().Parent = light
	end
	local band = Instance.new("UIGradient")
	band.Rotation = look.Tilt
	band.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.5 - look.Width, 1),
		NumberSequenceKeypoint.new(0.5, look.Transparency),
		NumberSequenceKeypoint.new(0.5 + look.Width, 1),
		NumberSequenceKeypoint.new(1, 1),
	})
	band.Offset = Vector2.new(-1, 0)
	band.Parent = light
	light.Parent = button
	local running = TweenService:Create(
		band,
		TweenInfo.new(
			look.Time,
			Enum.EasingStyle.Quad,
			Enum.EasingDirection.InOut,
			-1,
			false,
			look.Wait
		),
		{ Offset = Vector2.new(1, 0) }
	)
	running:Play()
	button.Destroying:Once(function()
		running:Cancel()
	end)
end

function ButtonFx.shake(gui: GuiObject)
	local scale = getScale(gui)
	local per = FX.Shake.Time / (FX.Shake.Cycles * 2)
	task.spawn(function()
		for _ = 1, FX.Shake.Cycles do
			for _, target in { 1 - FX.Shake.Scale, 1 } do
				tween(
					scale,
					per,
					Enum.EasingStyle.Sine,
					Enum.EasingDirection.InOut,
					{ Scale = target }
				).Completed:Wait()
			end
		end
	end)
end

function ButtonFx.openPanel(frame: GuiObject)
	local scale = getScale(frame)
	scale.Scale = FX.Panel.OpenFrom
	frame.Visible = true
	tween(scale, FX.Panel.OpenTime, Enum.EasingStyle.Back, Enum.EasingDirection.Out, { Scale = 1 })
end

function ButtonFx.closePanel(frame: GuiObject)
	local scale = getScale(frame)
	local t = tween(
		scale,
		FX.Panel.CloseTime,
		Enum.EasingStyle.Quad,
		Enum.EasingDirection.In,
		{ Scale = FX.Panel.OpenFrom }
	)
	t.Completed:Once(function(state: Enum.PlaybackState)
		if state ~= Enum.PlaybackState.Completed then
			return -- opened again meanwhile
		end
		frame.Visible = false
		scale.Scale = 1
	end)
end

return ButtonFx
