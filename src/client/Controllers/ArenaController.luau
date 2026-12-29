--!strict
-- The arena for the player: the lobby window (rank, casual and ranked 1v1), the
-- queue pill, and during a match the right screen for each stage, the keys and
-- the intents they send. What the creatures do in the world is
-- ArenaSceneController's.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Rank = require(ReplicatedStorage.Shared.Math.Rank)
local Types = require(ReplicatedStorage.Shared.Types)
local UI = script.Parent.Parent.UI
local ArenaBars = require(UI.ArenaBars)
local ArenaHud = require(UI.ArenaHud)
local ArenaPick = require(UI.ArenaPick)
local Button = require(UI.Components.Button)
local HudScale = require(UI.HudScale)
local Kit = require(UI.Kit)
local Menu = require(UI.Menu)
local Panel = require(UI.Components.Panel)
local Skin = require(UI.Skin)
local TouchControls = require(UI.TouchControls)
local UiSound = require(UI.UiSound)

local LOOK = Config.ArenaUi
local COLORS = LOOK.Colors
local TEXT = LOOK.Text
local KEYS = LOOK.Keys
local TIERS = Config.Arena.Tiers
local SLOTS = Config.Arena.Slots
local BINDING = "ArenaScreens"
local OWNER = "Arena"
local CENTRE = Enum.TextXAlignment.Center

local ArenaController = {}

local player = Players.LocalPlayer
local panel: Panel.Panel
local rankName: TextLabel
local rankNote: TextLabel
local rankFill: Frame
local message: TextLabel
local casual: Button.Button
local ranked: Button.Button
local pill: Frame
local pillText: TextLabel
local big: ScreenGui -- the countdown and the result
local bigText: TextLabel
local bigNote: TextLabel
local keys: InputContext

local queue: Types.DuelQueuePayload? = nil
local state: Types.DuelStatePayload? = nil
local hidden: { ScreenGui } = {}
local bound = false
local goUntil = 0
local lastCount = 0

local function clock(): number
	return Workspace:GetServerTimeNow()
end

-- Intents ---------------------------------------------------------------------------

local function lobby(payload: Types.DuelLobbyPayload)
	Net.send("DuelLobby", payload)
end

local function command(kind: string, more: { [string]: any }?)
	if state and state.stage == "Fight" then
		local payload: { [string]: any } = more or {}
		payload.kind = kind
		payload.at = clock()
		Net.send("DuelCommand", payload)
	end
end

local function stopBar(): boolean
	if not ArenaBars.isOpen() then
		return false
	end
	if ArenaBars.tap(clock()) then
		UiSound.play("UiClick")
		command("Tap")
	end
	return true
end

local actions: ArenaHud.Actions = {
	ability = function(index: number)
		if not stopBar() then
			command("Ability", { index = index })
		end
	end,
	ultimate = function()
		if not stopBar() then
			command("Ultimate")
		end
	end,
	swap = function(button: number)
		local index = ArenaHud.benchIndex(button)
		if index then
			command("Swap", { index = index })
		end
	end,
	dodge = function(side: number)
		command("Dodge", { side = side })
	end,
	dash = function(dir: number)
		command("Dash", { side = dir })
	end,
	counter = function()
		command("Counter")
	end,
	charge = function(on: boolean)
		command("Charge", { on = on })
	end,
	tap = function()
		if not stopBar() then
			command("Ability", { index = SLOTS.Basic })
		end
	end,
	forfeit = function()
		lobby({ action = "Forfeit" })
	end,
}

local function buildKeys()
	keys = Instance.new("InputContext")
	keys.Name = "Arena"
	keys.Priority = KEYS.Priority
	keys.Sink = true -- no other shortcut runs during a fight
	keys.Enabled = false
	local function bind(name: string, code: Enum.KeyCode, down: () -> (), up: (() -> ())?)
		local action = Instance.new("InputAction")
		action.Name = name
		action.Type = Enum.InputActionType.Bool
		local binding = Instance.new("InputBinding")
		binding.KeyCode = code
		binding.Parent = action
		action.Pressed:Connect(function()
			if UserInputService:GetFocusedTextBox() == nil then
				down()
			end
		end)
		if up then
			action.Released:Connect(up)
		end
		action.Parent = keys
	end
	for i, code in KEYS.Cards do
		bind(`Card{i}`, code, function()
			actions.ability(SLOTS.Basic + i)
		end)
	end
	bind("Forward", KEYS.Forward, function()
		actions.dash(1)
	end)
	bind("Back", KEYS.Back, function()
		actions.dash(-1)
	end)
	bind("Left", KEYS.Left, function()
		actions.dodge(-1)
	end)
	bind("Right", KEYS.Right, function()
		actions.dodge(1)
	end)
	bind("Counter", KEYS.Counter, actions.counter)
	bind("Ultimate", KEYS.Ultimate, actions.ultimate)
	bind("SwapOne", KEYS.SwapOne, function()
		actions.swap(1)
	end)
	bind("SwapTwo", KEYS.SwapTwo, function()
		actions.swap(2)
	end)
	bind("Charge", KEYS.Charge, function()
		if not stopBar() then
			actions.charge(true)
		end
	end, function()
		actions.charge(false)
	end)
	keys.Parent = ReplicatedStorage -- PlayerGui is cleared by a respawn
end

-- The lobby -------------------------------------------------------------------------

local function centred(label: TextLabel): TextLabel
	label.TextXAlignment = CENTRE
	return label
end

local function modeCard(
	parent: Instance,
	x: number,
	title: string,
	note: string,
	color: string,
	mode: Types.DuelMode
): Button.Button
	local root = Kit.frame(parent, UDim2.new(0.5, -8, 0.4, 0), COLORS.Dark, UDim.new(0, 16))
	root.Position = UDim2.new(x, if x > 0 then 8 else 0, 0.31, 0)
	Skin.border(root, nil, 2)
	centred(Kit.label(root, UDim2.fromScale(0.04, 0.08), UDim2.fromScale(0.92, 0.24), 28)).Text =
		title
	centred(
		Kit.label(root, UDim2.fromScale(0.04, 0.32), UDim2.fromScale(0.92, 0.18), 16, COLORS.Dim)
	).Text =
		note
	return Button.new({
		Text = "PLAY",
		Color = color,
		Size = UDim2.fromScale(0.8, 0.36),
		MaxHeight = 60,
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.fromScale(0.5, 0.94),
		OnClick = function()
			local waiting = queue and queue.mode
			lobby(
				if waiting == mode then { action = "Leave" } else { action = "Join", mode = mode }
			)
		end,
		Parent = root,
	})
end

local function buildLobby()
	panel = Panel.new({ Name = "Arena", Title = TEXT.Title, Size = LOOK.Lobby.Size })
	local content = panel.Content
	local rank = Kit.frame(content, UDim2.fromScale(1, 0.27), COLORS.Dark, UDim.new(0, 16))
	Skin.border(rank, nil, 2)
	rankName =
		Kit.label(rank, UDim2.fromScale(0.04, 0.1), UDim2.fromScale(0.6, 0.38), 32, COLORS.Gold)
	rankNote =
		Kit.label(rank, UDim2.fromScale(0.64, 0.14), UDim2.fromScale(0.32, 0.3), 18, COLORS.Dim)
	rankNote.TextXAlignment = Enum.TextXAlignment.Right
	local back = Kit.frame(rank, UDim2.fromScale(0.92, 0.2), COLORS.Bar, UDim.new(0.5, 0))
	back.Position = UDim2.fromScale(0.04, 0.62)
	rankFill = Kit.frame(back, UDim2.fromScale(0, 1), COLORS.Gold, UDim.new(0.5, 0))

	casual = modeCard(content, 0, TEXT.Casual, TEXT.CasualNote, "Green", "Casual")
	ranked = modeCard(content, 0.5, TEXT.Ranked, TEXT.RankedNote, "Orange", "Ranked")
	for i, title in { TEXT.Trios, TEXT.Pass } do
		local soon =
			Kit.frame(content, UDim2.new(0.5, -8, 0.15, 0), COLORS.CardOff, UDim.new(0, 14))
		soon.Position = UDim2.new((i - 1) / 2, if i > 1 then 8 else 0, 0.75, 0)
		centred(Kit.label(soon, UDim2.fromScale(0.04, 0.12), UDim2.fromScale(0.92, 0.42), 20)).Text =
			title
		centred(
			Kit.label(
				soon,
				UDim2.fromScale(0.04, 0.54),
				UDim2.fromScale(0.92, 0.34),
				15,
				COLORS.Dim
			)
		).Text =
			TEXT.Soon
	end
	message = centred(
		Kit.label(content, UDim2.fromScale(0, 0.92), UDim2.fromScale(1, 0.08), 16, COLORS.Weak)
	)
	panel.Opened:Connect(function()
		lobby({ action = "Open" })
	end)
	Menu.button("Arena", function()
		panel:Toggle()
	end)
end

local function buildPill()
	local gui = Kit.gui("ArenaQueue", LOOK.Order - 1)
	pill = Kit.frame(gui, UDim2.fromOffset(LOOK.Queue.Size.X, LOOK.Queue.Size.Y), COLORS.Back)
	HudScale.place(pill, Vector2.new(0.5, 0), Vector2.new(0, LOOK.Queue.Top))
	Skin.border(pill, COLORS.Gold, 3)
	pillText = centred(Kit.label(pill, UDim2.fromOffset(20, 10), UDim2.new(1, -130, 1, -20), 20))
	Button.new({
		Text = "CANCEL",
		Color = "Red",
		Size = UDim2.fromOffset(96, 36),
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -8, 0.5, 0),
		OnClick = function()
			lobby({ action = "Leave" })
		end,
		Parent = pill,
	})
	pill.Visible = false
	gui.Parent = player:WaitForChild("PlayerGui")
end

local function buildBig()
	big = Kit.gui("ArenaBig", LOOK.Order + 3)
	big.Enabled = false
	local root = Kit.frame(big, UDim2.fromOffset(900, 320))
	root.AnchorPoint = Vector2.new(0.5, 0.5)
	root.Position = UDim2.fromScale(0.5, 0.42)
	HudScale.attach(root, LOOK.Hud.Phone.Count)
	local size = LOOK.Hud.CountSize
	bigText = centred(Kit.label(root, UDim2.new(), UDim2.new(1, 0, 0, size), size, COLORS.Gold))
	bigNote = centred(Kit.label(root, UDim2.fromOffset(0, size + 10), UDim2.new(1, 0, 0, 90), 30))
	big.Parent = player:WaitForChild("PlayerGui")
end

local function refreshLobby()
	local info = queue
	if info == nil then
		return
	end
	local tier = Rank.tier(info.rating)
	local from = TIERS[tier].from
	local following = TIERS[tier + 1]
	rankName.Text = `{TIERS[tier].name}  ·  {info.rating}`
	rankNote.Text = `{info.wins} wins in {info.matches} ranked`
	rankFill.Size = UDim2.fromScale(
		if following then math.clamp((info.rating - from) / (following.from - from), 0, 1) else 1,
		1
	)
	casual:SetText(if info.mode == "Casual" then "CANCEL" else "PLAY")
	ranked:SetText(if info.mode == "Ranked" then "CANCEL" else "PLAY")
	ranked:SetEnabled(info.rankedLock == nil)
	message.Text = info.message
		or info.rankedLock and `Ranked: {info.rankedLock}`
		or if info.busy then "A match is running. You are next in line when it ends." else ""
end

-- The match --------------------------------------------------------------------------

-- Everything else on the screen goes away while creatures fight.
local function hideOthers(on: boolean)
	if on and #hidden == 0 then
		for _, gui in player:WaitForChild("PlayerGui"):GetChildren() do
			if gui:IsA("ScreenGui") and gui.Enabled and not string.find(gui.Name, "^Arena") then
				gui.Enabled = false
				table.insert(hidden, gui)
			end
		end
	elseif not on then
		for _, gui in hidden do
			gui.Enabled = true
		end
		table.clear(hidden)
	end
	TouchControls.hide(OWNER, on)
end

local function onFrame()
	local now = clock()
	local info, match = queue, state
	if info and info.mode and info.since and match == nil then
		local waited = math.max(math.floor(now - info.since), 0)
		local time = string.format("%d:%02d", waited // 60, waited % 60)
		pillText.Text = if info.busy
			then string.format(TEXT.Busy, time)
			else string.format(TEXT.Searching, string.lower(info.mode), time)
	end
	if match == nil then
		return
	end
	if match.stage == "Pick" then
		ArenaPick.step(now)
	elseif match.stage == "Countdown" then
		local left = math.max(math.ceil((match.endsAt or now) - now), 1)
		bigText.Text = tostring(left)
		if left ~= lastCount then
			lastCount = left
			UiSound.play("UiClick")
		end
	elseif match.stage == "Fight" then
		big.Enabled = now < goUntil
	end
	ArenaHud.step(now)
	ArenaBars.step(now)
end

local function refreshFrame()
	local needed = state ~= nil or (queue ~= nil and queue.mode ~= nil)
	if needed and not bound then
		RunService:BindToRenderStep(BINDING, Enum.RenderPriority.Last.Value, onFrame)
	elseif not needed and bound then
		RunService:UnbindFromRenderStep(BINDING)
	end
	bound = needed
	pill.Visible = queue ~= nil and queue.mode ~= nil and state == nil
end

local function showResult(payload: Types.DuelStatePayload)
	local outcome = payload.outcome
	bigText.Text = if outcome == "Win"
		then TEXT.Win
		elseif outcome == "Loss" then TEXT.Loss
		elseif outcome == "Draw" then TEXT.Draw
		else TEXT.Off
	bigText.TextColor3 = if outcome == "Win"
		then COLORS.Gold
		elseif outcome == "Loss" then COLORS.Red
		else COLORS.Ink
	local lines = {}
	if payload.reason then
		table.insert(lines, payload.reason)
	end
	local rating = payload.rating
	if rating then
		local change = rating.after - rating.before
		table.insert(
			lines,
			`{TIERS[Rank.tier(rating.after)].name}  {rating.after}  ({if change >= 0
				then "+"
				else ""}{change})`
		)
	end
	if payload.xp and payload.xp > 0 then
		table.insert(lines, `+{payload.xp} XP for each creature`)
	end
	bigNote.Text = table.concat(lines, "\n")
	big.Enabled = true
	UiSound.play(if outcome == "Win" then "LevelUp" else "UiClose")
end

local function onState(payload: Types.DuelStatePayload)
	local before = if state then state.stage else nil
	local stage = payload.stage
	state = if stage == "Closed" then nil else payload
	local fighting = stage == "Countdown" or stage == "Fight"
	if before == nil and stage ~= "Closed" and panel:IsOpen() then
		panel:Close()
	end
	if stage == "Pick" then
		ArenaPick.show(payload)
	else
		ArenaPick.hide()
	end
	hideOthers(fighting or stage == "Over")
	keys.Enabled = stage == "Fight"
	ArenaHud.show(fighting)
	if fighting then
		ArenaHud.set(payload, clock())
	end
	ArenaBars.set(if stage == "Fight" then payload.bar else nil, payload.tier or 1)
	if stage == "Countdown" then
		bigText.TextColor3 = COLORS.Gold
		bigNote.Text = `Against {payload.foe or "?"}`
		big.Enabled = true
	elseif stage == "Fight" and before ~= "Fight" then
		goUntil = clock() + 1
		bigText.Text = TEXT.Go
		bigNote.Text = ""
	elseif stage == "Over" then
		showResult(payload)
	elseif stage == "Closed" then
		big.Enabled = false
		lastCount = 0
	end
	refreshFrame()
end

function ArenaController.start()
	buildLobby()
	buildPill()
	buildBig()
	buildKeys()
	ArenaPick.build(function(uids: { string })
		lobby({ action = "Pick", uids = uids })
	end)
	ArenaHud.build(actions)
	ArenaBars.build()
	Net.listen("DuelState", onState)
	Net.listen("DuelQueue", function(payload: Types.DuelQueuePayload)
		queue = payload
		refreshLobby()
		refreshFrame()
	end)
end

return ArenaController
