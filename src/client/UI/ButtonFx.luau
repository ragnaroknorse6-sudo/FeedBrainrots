--!strict
-- Tap, hover, press, idle-pulse, pop-in, shake and panel open/close animations
-- for GuiButtons and Frames. Client-only juice: it never sends anything.
--
--   local fx = ButtonFx.bind(button, { Idle = true })   -- returns a cleanup fn
--   ButtonFx.pop(frame)         -- bouncy appear (level-up banner, toasts)
--   ButtonFx.shake(button)      -- "no" wobble (cannot afford, base locked)
--   ButtonFx.openPanel(frame) / ButtonFx.closePanel(frame)
--
-- Optional image states: set Attributes ImageDefault / ImageHover / ImagePressed
-- (rbxassetid strings of the *_default / _hover / _pressed PNGs) and they swap.

local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)

local FX = Config.UiFx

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
		tween(
			button,
			FX.Release.Time,
			Enum.EasingStyle.Back,
			Enum.EasingDirection.Out,
			{ Rotation = if hovering then FX.Hover.Tilt else 0 }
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
			tween(
				button,
				FX.Hover.Time,
				Enum.EasingStyle.Quad,
				Enum.EasingDirection.Out,
				{ Rotation = FX.Hover.Tilt }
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
			tween(
				button,
				FX.Press.Time,
				Enum.EasingStyle.Quad,
				Enum.EasingDirection.Out,
				{ Rotation = 0 }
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

function ButtonFx.pop(gui: GuiObject)
	local scale = getScale(gui)
	scale.Scale = FX.Pop.From
	gui.Visible = true
	tween(scale, FX.Pop.Time, Enum.EasingStyle.Back, Enum.EasingDirection.Out, { Scale = 1 })
end

function ButtonFx.shake(gui: GuiObject)
	local steps = FX.Shake.Cycles * 2
	local per = FX.Shake.Time / steps
	task.spawn(function()
		for i = 1, steps do
			local sign = if i % 2 == 0 then -1 else 1
			local amp = FX.Shake.Angle * (1 - (i - 1) / steps)
			local t = tween(
				gui,
				per,
				Enum.EasingStyle.Sine,
				Enum.EasingDirection.InOut,
				{ Rotation = sign * amp }
			)
			t.Completed:Wait()
		end
		tween(gui, per, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, { Rotation = 0 })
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
	t.Completed:Once(function()
		frame.Visible = false
		scale.Scale = 1
	end)
end

return ButtonFx
