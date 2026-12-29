--!strict
-- The fight HUD: both health bars, the clock, your energy and ultimate gauge,
-- the bench, and your abilities as a fanned hand of trading cards. Only your own
-- side is ever sent, so a foe's cards can't be shown.
--
--   ArenaHud.build(actions); ArenaHud.set(payload); ArenaHud.step(now)

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local Arena = require(ReplicatedStorage.Shared.Math.Arena)
local Config = require(ReplicatedStorage.Shared.Config)
local Duel = require(ReplicatedStorage.Shared.Math.Duel)
local Types = require(ReplicatedStorage.Shared.Types)
local ArenaArt = require(script.Parent.ArenaArt)
local ButtonFx = require(script.Parent.ButtonFx)
local HudScale = require(script.Parent.HudScale)
local Icon = require(script.Parent.Icon)
local Kit = require(script.Parent.Kit)
local PowerText = require(script.Parent.PowerText)
local Skin = require(script.Parent.Skin)

local UI = Config.ArenaUi
local LOOK = UI.Hud
local HAND = UI.Hand
local PHONE = LOOK.Phone
local COLORS = UI.Colors
local ARENA = Config.Arena
local ENERGY = ARENA.Energy
local CORNER = UDim.new(0, 12)
local ROUND = UDim.new(0.5, 0)
local CENTRE = Enum.TextXAlignment.Center

export type Actions = {
	ability: (index: number) -> (),
	ultimate: () -> (),
	swap: (bench: number) -> (), -- 1 or 2, left to right
	dodge: (side: number) -> (),
	dash: (dir: number) -> (),
	counter: () -> (),
	charge: (on: boolean) -> (),
	tap: () -> (), -- anywhere else on the screen
	forfeit: () -> (),
}

type Bar = { fill: Frame, text: TextLabel, name: TextLabel, status: TextLabel, pips: { Frame } }
type Card = {
	root: TextButton,
	name: TextLabel,
	art: Frame,
	element: TextLabel,
	damage: TextLabel,
	unit: TextLabel,
	effect: TextLabel,
	cost: TextLabel,
	rest: TextLabel,
	shade: Frame,
	wait: TextLabel,
	ring: UIStroke,
	home: UDim2,
}
type Bench = {
	root: TextButton,
	picture: ArenaArt.ArenaArt,
	hp: Frame,
	wait: TextLabel,
}

local ArenaHud = {}

local gui: ScreenGui
local mine: Bar
local foes: Bar
local clockText: TextLabel
local weather: TextLabel
local cards: { Card } = {}
local bench: { Bench } = {}
local energyFill: Frame
local energyText: TextLabel
local gaugeFill: Frame
local ultimate: TextButton
local ultimateText: TextLabel
local touch: Frame

local state: Types.DuelStatePayload? = nil
local receivedAt = 0

local function bar(right: boolean): Bar
	local x = if right then 1 else 0
	local root = Kit.frame(gui, UDim2.fromOffset(LOOK.Bar.X, 92))
	HudScale.place(root, Vector2.new(x, 0), Vector2.new(LOOK.Side, LOOK.Top), PHONE.Bar)
	local align = if right then Enum.TextXAlignment.Right else Enum.TextXAlignment.Left
	local name = Kit.label(root, UDim2.new(), UDim2.new(1, 0, 0, 24), 20)
	name.TextXAlignment = align
	local back = Kit.frame(root, UDim2.new(1, 0, 0, LOOK.Bar.Y), COLORS.Dark, UDim.new(0, 9))
	back.Position = UDim2.fromOffset(0, 27)
	Skin.border(back, if right then COLORS.Red else COLORS.Blue, 3)
	local fill = Kit.frame(back, UDim2.fromScale(1, 1), COLORS.Hp, UDim.new(0, 9))
	fill.AnchorPoint = Vector2.new(x, 0)
	fill.Position = UDim2.fromScale(x, 0)
	local text = Kit.label(back, UDim2.fromOffset(8, 3), UDim2.new(1, -16, 1, -6), 20)
	text.TextXAlignment = CENTRE
	text.ZIndex = 3
	local status =
		Kit.label(root, UDim2.fromOffset(0, 62), UDim2.new(1, -90, 0, 22), 17, COLORS.Gold)
	status.TextXAlignment = align
	status.Position = UDim2.fromOffset(if right then 90 else 0, 62)
	local pips = {}
	for i = 1, ARENA.Match.TeamSize do
		local pip = Kit.frame(root, UDim2.fromOffset(20, 20), COLORS.Hp)
		pip.AnchorPoint = Vector2.new(1 - x, 0)
		pip.Position = UDim2.new(1 - x, (i - 1) * 26 * (if right then 1 else -1), 0, 64)
		Skin.border(pip, COLORS.Dark, 2)
		pips[i] = pip
	end
	return { fill = fill, text = text, name = name, status = status, pips = pips }
end

local function centred(
	parent: Instance,
	y: number,
	height: number,
	size: number,
	color: Color3?
): TextLabel
	local made =
		Kit.label(parent, UDim2.fromOffset(8, y), UDim2.new(1, -16, 0, height), size, color)
	made.TextXAlignment = CENTRE
	return made
end

local function newCard(hand: Frame, index: number, run: (number) -> ()): Card
	local count = ARENA.Slots.Count
	local away = index - (count + 1) / 2
	local root =
		Kit.button(hand, UDim2.fromOffset(HAND.Card.X, HAND.Card.Y), COLORS.Dark, HAND.Corner)
	root.AnchorPoint = Vector2.new(0.5, 1)
	root.Rotation = away * HAND.Tilt
	local home = UDim2.new(0.5, away * HAND.Spread, 1, away * away * HAND.Drop)
	root.Position = home
	root.ZIndex = index
	local ring = Skin.border(root, COLORS.Gold, 3)
	local name = centred(root, 7, 22, 16)
	local art = Kit.frame(root, UDim2.new(1, -16, 0, 84), COLORS.Card, UDim.new(0, 9))
	art.Position = UDim2.fromOffset(8, 32)
	Skin.shade(art)
	local damage = centred(art, 6, 44, 40)
	local unit = centred(art, 48, 16, 13)
	local element = centred(art, 64, 16, 13)
	local effect = centred(root, 120, 30, 13, COLORS.Ink)
	local cost =
		Kit.label(root, UDim2.new(0, 8, 1, -40), UDim2.new(0.5, -10, 0, 26), 15, COLORS.Energy)
	cost.TextXAlignment = CENTRE
	local rest =
		Kit.label(root, UDim2.new(0.5, 2, 1, -40), UDim2.new(0.5, -10, 0, 26), 15, COLORS.Dim)
	rest.TextXAlignment = CENTRE
	local shade = Kit.frame(root, UDim2.fromScale(1, 1), COLORS.Dark, HAND.Corner)
	shade.BackgroundTransparency = 0.18
	shade.ZIndex = 4
	local wait = Kit.label(shade, UDim2.fromScale(0.08, 0.3), UDim2.fromScale(0.84, 0.34), 44)
	wait.TextXAlignment = CENTRE
	Kit.key(root, if index == 1 then "CLICK" else tostring(index - 1)).Size =
		UDim2.fromOffset(if index == 1 then 52 else 26, 20)
	root.Activated:Connect(function()
		run(index)
	end)
	return {
		root = root,
		name = name,
		art = art,
		element = element,
		damage = damage,
		unit = unit,
		effect = effect,
		cost = cost,
		rest = rest,
		shade = shade,
		wait = wait,
		ring = ring,
		home = home,
	}
end

local function meter(parent: Frame, y: number, color: Color3): (Frame, TextLabel)
	local back = Kit.frame(parent, UDim2.new(1, 0, 0, LOOK.Meter.Y), COLORS.Dark)
	back.Position = UDim2.fromOffset(0, y)
	Skin.border(back, COLORS.Dark, 2)
	local fill = Kit.frame(back, UDim2.fromScale(0, 1), color, ROUND)
	local text = Kit.label(back, UDim2.fromScale(0.02, 0.05), UDim2.fromScale(0.96, 0.9), 14)
	text.TextXAlignment = CENTRE
	text.ZIndex = 3
	return fill, text
end

local function touchButton(
	icon: string?,
	text: string,
	x: number,
	y: number,
	color: Color3
): TextButton
	local size = LOOK.Touch
	local made = Kit.button(touch, UDim2.fromOffset(size, size), color, ROUND)
	made.Position = UDim2.fromOffset(x * (size + 8), y * (size + 8))
	made.BackgroundTransparency = 0.15
	Skin.border(made, nil, 3)
	if icon then
		local image = Icon.new(icon, UDim2.fromScale(0.5, 0.5), made)
		image.AnchorPoint = Vector2.new(0.5, 0)
		image.Position = UDim2.fromScale(0.5, 0.1)
	end
	local label = Kit.label(
		made,
		UDim2.fromScale(0.08, if icon then 0.6 else 0.3),
		UDim2.fromScale(0.84, if icon then 0.28 else 0.4),
		15
	)
	label.TextXAlignment = CENTRE
	label.Text = text
	return made
end

function ArenaHud.build(actions: Actions)
	gui = Kit.gui("ArenaHud", UI.Order)
	gui.Enabled = false

	-- Clicks beside the buttons: the basic attack, or stopping a timing bar.
	local screen = Kit.button(gui, UDim2.fromScale(1, 1))
	screen.ZIndex = 0
	screen.Modal = true -- frees the mouse in first person
	screen.InputBegan:Connect(function(input: InputObject)
		if
			input.UserInputType == Enum.UserInputType.MouseButton1
			or input.UserInputType == Enum.UserInputType.Touch
		then
			actions.tap()
		end
	end)

	mine, foes = bar(false), bar(true)
	local middle = Kit.frame(gui, UDim2.fromOffset(170, 84), COLORS.Back, CORNER)
	HudScale.place(middle, Vector2.new(0.5, 0), Vector2.new(0, LOOK.Top), PHONE.Bar)
	middle.BackgroundTransparency = 0.15
	Skin.border(middle, nil, 2)
	clockText = centred(middle, 2, 44, 40)
	weather = centred(middle, 46, 18, 15, COLORS.Dim)
	local quit = Kit.button(middle, UDim2.fromOffset(84, 20), COLORS.CardOff, UDim.new(0, 7))
	quit.AnchorPoint = Vector2.new(0.5, 0)
	quit.Position = UDim2.new(0.5, 0, 1, -16)
	centred(quit, 2, 16, 13).Text = "GIVE UP"
	local sure = false
	quit.Activated:Connect(function()
		local label = quit:FindFirstChildOfClass("TextLabel") :: TextLabel
		if sure then
			actions.forfeit()
		else
			sure = true
			label.Text = "SURE?"
			task.delay(2, function()
				sure = false
				label.Text = "GIVE UP"
			end)
		end
	end)

	local holder = Kit.frame(gui, UDim2.fromOffset(HAND.Spread * 5, HAND.Card.Y))
	HudScale.place(
		holder,
		Vector2.new(0.5, 1),
		Vector2.new(0, HAND.Bottom),
		HAND.PhoneScale,
		PHONE.Hand
	)
	local hand = Kit.frame(holder, UDim2.fromScale(1, 1))
	hand.AnchorPoint = Vector2.new(0.5, 1)
	hand.Position = UDim2.fromScale(0.5, 1)
	local shrink = Instance.new("UIScale")
	shrink.Scale = HAND.Scale
	shrink.Parent = hand
	for i = 1, ARENA.Slots.Count do
		cards[i] = newCard(hand, i, actions.ability)
	end

	local meters = Kit.frame(gui, UDim2.fromOffset(LOOK.Meter.X, LOOK.Meter.Y * 2 + 6))
	HudScale.place(
		meters,
		Vector2.new(0.5, 1),
		Vector2.new(0, LOOK.MeterBottom),
		PHONE.MeterScale,
		PHONE.Meters
	)
	energyFill, energyText = meter(meters, 0, COLORS.Energy)
	local gaugeText: TextLabel
	gaugeFill, gaugeText = meter(meters, LOOK.Meter.Y + 6, COLORS.Gauge)
	gaugeText.Text = "ULTIMATE"

	-- Left: the bench. Right: the ultimate and the moves.
	local left = Kit.frame(gui, UDim2.fromOffset(LOOK.Bench.X * 2 + 12, LOOK.Bench.Y + 18))
	HudScale.place(
		left,
		Vector2.new(0, 1),
		Vector2.new(LOOK.Side, LOOK.Side),
		PHONE.BenchScale,
		PHONE.Bench
	)
	for i = 1, ARENA.Match.TeamSize - 1 do
		local root =
			Kit.button(left, UDim2.fromOffset(LOOK.Bench.X, LOOK.Bench.Y), COLORS.Card, CORNER)
		root.Position = UDim2.fromOffset((i - 1) * (LOOK.Bench.X + 12), 0)
		Skin.border(root, COLORS.Blue, 3)
		local back = Kit.frame(root, UDim2.new(1, -8, 0, 8), COLORS.Dark)
		back.Position = UDim2.new(0, 4, 1, -14)
		back.ZIndex = 3
		local wait = Kit.label(root, UDim2.fromScale(0.05, 0.2), UDim2.fromScale(0.9, 0.45), 26)
		wait.TextXAlignment = CENTRE
		wait.ZIndex = 4
		Kit.key(root, if i == 1 then "Q" else "E")
		root.Activated:Connect(function()
			actions.swap(i)
		end)
		bench[i] = {
			root = root,
			picture = ArenaArt.new(root),
			hp = Kit.frame(back, UDim2.fromScale(1, 1), COLORS.Hp, ROUND),
			wait = wait,
		}
	end

	touch = Kit.frame(gui, UDim2.fromOffset((LOOK.Touch + 8) * 3, (LOOK.Touch + 8) * 3 + 24))
	HudScale.place(
		touch,
		Vector2.new(1, 1),
		Vector2.new(LOOK.Side, LOOK.Side),
		PHONE.TouchScale,
		PHONE.Touch
	)
	ultimate = touchButton("star", "ULTIMATE", 2, 0, COLORS.Gold)
	ultimateText = ultimate:FindFirstChildOfClass("TextLabel") :: TextLabel
	local dodgeLeft = touchButton(nil, "< DODGE", 0, 1, COLORS.Blue)
	local counter = touchButton("shield", "COUNTER", 1, 1, COLORS.Red)
	local dodgeRight = touchButton(nil, "DODGE >", 2, 1, COLORS.Blue)
	local back = touchButton(nil, "BACK", 0, 2, COLORS.Card)
	local charge = touchButton("boost", "CHARGE", 1, 2, COLORS.Energy)
	local forward = touchButton(nil, "CLOSER", 2, 2, COLORS.Card)
	for button, key in
		{
			[ultimate] = "R",
			[dodgeLeft] = "A",
			[counter] = "F",
			[dodgeRight] = "D",
			[back] = "S",
			[charge] = "SPACE",
			[forward] = "W",
		}
	do
		Kit.key(button, key).Size = UDim2.fromOffset(if #key > 1 then 48 else 22, 18)
	end
	ultimate.Activated:Connect(actions.ultimate)
	-- On the press, not the release: these are about timing.
	local function onPress(button: TextButton, run: () -> ())
		button.InputBegan:Connect(function(input: InputObject)
			if
				input.UserInputType == Enum.UserInputType.MouseButton1
				or input.UserInputType == Enum.UserInputType.Touch
			then
				run()
			end
		end)
	end
	onPress(dodgeLeft, function()
		actions.dodge(-1)
	end)
	onPress(dodgeRight, function()
		actions.dodge(1)
	end)
	onPress(counter, actions.counter)
	onPress(forward, function()
		actions.dash(1)
	end)
	onPress(back, function()
		actions.dash(-1)
	end)
	onPress(charge, function()
		actions.charge(true)
	end)
	charge.InputEnded:Connect(function(input: InputObject)
		if input.UserInputType ~= Enum.UserInputType.MouseMovement then
			actions.charge(false)
		end
	end)

	local function keys()
		local shown = UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
		for _, item in gui:GetDescendants() do
			if item.Name == "Key" and item:IsA("TextLabel") then
				item.Visible = shown
			end
		end
	end
	keys()
	UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(keys)
	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

function ArenaHud.show(shown: boolean)
	gui.Enabled = shown
end

-- Drawing ---------------------------------------------------------------------------

local function setBar(view: Bar, side: Types.DuelSideView)
	local fighter = side.fighters[side.active]
	local def = Config.Creatures[fighter.id]
	local share = math.clamp(fighter.hp / fighter.maxHp, 0, 1)
	view.name.Text = `{side.name}  ·  {def.displayName}  ·  {def.element}`
	view.fill.Size = UDim2.fromScale(share, 1)
	view.fill.BackgroundColor3 = if share <= UI.LowHp then COLORS.HpLow else COLORS.Hp
	view.text.Text = `{math.ceil(fighter.hp)} / {math.ceil(fighter.maxHp)}`
	for i, pip in view.pips do
		local other = side.fighters[i]
		pip.Visible = other ~= nil
		if other then
			pip.BackgroundColor3 = if other.hp <= 0
				then COLORS.CardOff
				elseif i == side.active then COLORS.Gold
				else COLORS.Hp
		end
	end
end

local function drawCard(
	card: Card,
	index: number,
	id: string,
	mine_: Types.DuelFighterView,
	foe: Types.DuelFighterView
)
	local power = Config.Powers[id]
	local own = Config.Creatures[mine_.id].element
	local element = Duel.elementOf(power, own)
	local tint = if element then Config.Duel.ElementColors[element] else COLORS.CardOff
	card.name.Text = power.name
	card.art.BackgroundColor3 = tint
	card.element.Text = element or "No element"
	card.damage.Text = if power.power > 0 then tostring(power.power) else "-"
	card.unit.Text = if power.power > 0 then "DAMAGE" else "NO HIT"
	local mult = if power.power > 0
		then Duel.elementMult(element, Config.Creatures[foe.id].element)
		else 1
	local note = if mult > 1 then "Strong now" elseif mult < 1 then "Weak now" else ""
	local effect = PowerText.effect(power)
	card.effect.Text = if note == ""
		then effect
		elseif effect == "" then note
		else `{effect}. {note}`
	card.effect.TextColor3 = if mult > 1
		then COLORS.Strong
		elseif mult < 1 then COLORS.Weak
		else COLORS.Ink
	local cost = Arena.cost(power)
	card.cost.Text = if cost > 0 then `{cost} energy` else "Free"
	local rest = Arena.cooldown(power)
	card.rest.Text = if rest > 0 then `{rest}s rest` else "No rest"
	card.root:SetAttribute("Locked", Arena.lockedAt(index, mine_.level, id))
	card.root:SetAttribute("Cost", cost)
end

function ArenaHud.set(payload: Types.DuelStatePayload, now: number)
	local me, them = payload.me, payload.them
	if me == nil or them == nil then
		return
	end
	state, receivedAt = payload, now
	setBar(mine, me)
	setBar(foes, them)
	local event = if payload.weather then Config.Events.Events[payload.weather] else nil
	weather.Text = if event then event.displayName else "Clear sky"
	local fighter = me.fighters[me.active]
	for i, card in cards do
		local id = (fighter.powers :: { string })[i]
		card.root.Visible = id ~= nil
		if id then
			drawCard(card, i, id, fighter, them.fighters[them.active])
		end
	end
	local place = 0
	for i, other in me.fighters do
		if i ~= me.active and bench[place + 1] then
			place += 1
			local item = bench[place]
			item.root:SetAttribute("Index", i)
			item.picture:Set(other.id, other.level)
			item.picture:SetHidden(other.hp <= 0)
			item.hp.Size = UDim2.fromScale(math.clamp(other.hp / other.maxHp, 0, 1), 1)
		end
	end
	local gauge = me.gauge or 0
	gaugeFill.Size = UDim2.fromScale(math.clamp(gauge, 0, 1), 1)
	local full = gauge >= 1 and not fighter.ultimateUsed
	ultimate.BackgroundColor3 = if full then COLORS.Gold else COLORS.CardOff
	ultimateText.Text = if fighter.ultimateUsed
		then "USED"
		elseif full then "ULTIMATE"
		else `{math.floor(gauge * 100)}%`
end

-- The team place of the creature on a bench button.
function ArenaHud.benchIndex(button: number): number?
	local item = bench[button]
	return if item then item.root:GetAttribute("Index") :: number? else nil
end

function ArenaHud.shake(index: number)
	if cards[index] then
		ButtonFx.shake(cards[index].root)
	end
end

local function statusOf(fighter: Types.DuelFighterView, now: number): string
	local words = {}
	if fighter.stunUntil > now then
		table.insert(words, "STUNNED")
	end
	if fighter.burnUntil > now then
		table.insert(words, "BURNING")
	end
	if fighter.shieldUntil > now then
		table.insert(words, "SHIELD")
	end
	return table.concat(words, "  ")
end

-- Every frame while fighting: the clocks run on between two messages.
function ArenaHud.step(realNow: number)
	local payload = state
	if payload == nil or not gui.Enabled then
		return
	end
	local me, them = payload.me :: Types.DuelSideView, payload.them :: Types.DuelSideView
	local paused = payload.pausedAt ~= nil
	local now = math.min(realNow, payload.pausedAt or realNow)
	local left = math.max((payload.endsAt or now) - now, 0)
	if payload.stage == "Countdown" then
		left = ARENA.Match.Seconds
	end
	local late = left <= ARENA.Match.LateSeconds
	clockText.Text = string.format("%d:%02d", left // 60, left % 60)
	clockText.TextColor3 = if late then COLORS.Gold else COLORS.Ink
	mine.status.Text = statusOf(me.fighters[me.active], now)
	foes.status.Text = statusOf(them.fighters[them.active], now)

	local energy = me.energy or 0
	if payload.stage == "Fight" and not paused then
		local rate = ENERGY.PerSecond
			* (if me.charging then ENERGY.ChargeMult else 1)
			* (if late then ARENA.Match.LateEnergyMult else 1)
		energy = math.min(energy + math.max(now - receivedAt, 0) * rate, ENERGY.Max)
	end
	energyFill.Size = UDim2.fromScale(energy / ENERGY.Max, 1)
	energyText.Text = `{if me.charging then "CHARGING  " else "ENERGY  "}{math.floor(energy)}`

	local fighter = me.fighters[me.active]
	for i, card in cards do
		local locked = card.root:GetAttribute("Locked") :: string?
		local ready = (fighter.readyAt or {})[i] or 0
		local cost = card.root:GetAttribute("Cost") :: number? or 0
		local rest = if payload.stage == "Fight" then ready - now else 0
		local usable = locked == nil and rest <= 0 and energy >= cost and payload.stage == "Fight"
		card.shade.Visible = locked ~= nil or rest > 0 or energy < cost
		card.wait.Text = if locked
			then string.upper(locked)
			elseif ready >= 1e9 * 4 then "USED"
			elseif rest > 0 then (if rest < 1
				then string.format("%.1f", rest)
				else tostring(math.ceil(rest)))
			else ""
		card.ring.Color = if usable then COLORS.Gold else COLORS.CardOff
		card.root.Position = card.home - UDim2.fromOffset(0, if usable then HAND.Lift else 0)
	end
	for _, item in bench do
		local index = item.root:GetAttribute("Index") :: number?
		local other = if index then me.fighters[index] else nil
		item.root.Visible = other ~= nil
		if other then
			local rest = other.restUntil - now
			item.wait.Text = if other.hp <= 0
				then "KO"
				elseif rest > 0 then tostring(math.ceil(rest))
				else ""
		end
	end
end

return ArenaHud
