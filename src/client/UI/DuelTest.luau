--!strict
-- Plain test window for a duel (DU4), used by the debug panel only. The real
-- battle HUD is DU7. It shows the state the server sends and sends the moves.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)

type State = Types.DuelStatePayload
type SideView = Types.DuelSideView

local LOOK = Config.Duel.Practice.Window

local DuelTest = {}

local function text(parent: Instance, class: string, order: number, height: number): any
	local made = Instance.new(class) :: any
	made.LayoutOrder = order
	made.Size = UDim2.new(1, 0, 0, height)
	made.BackgroundColor3 = LOOK.Button
	made.BackgroundTransparency = if class == "TextLabel" then 1 else 0
	made.TextColor3 = Color3.new(1, 1, 1)
	made.Font = Enum.Font.GothamBold
	made.TextSize = LOOK.TextSize
	made.TextXAlignment = Enum.TextXAlignment.Left
	made.Parent = parent
	return made
end

local function describe(side: SideView, now: number): string
	local lines = {}
	for i, fighter in side.fighters do
		local marks = {}
		for name, untilTime in
			{
				Burn = fighter.burnUntil,
				Stun = fighter.stunUntil,
				Shield = fighter.shieldUntil,
				Boost = fighter.boostUntil,
			}
		do
			if untilTime > now then
				table.insert(marks, name)
			end
		end
		table.insert(
			lines,
			string.format(
				"%s %s  %d / %d  %s",
				if i == side.active then ">" else "  ",
				Config.Creatures[fighter.id].displayName,
				math.ceil(fighter.hp),
				fighter.maxHp,
				table.concat(marks, " ")
			)
		)
	end
	return table.concat(lines, "\n")
end

function DuelTest.build(gui: ScreenGui)
	local frame = Instance.new("Frame")
	frame.Name = "DuelTest"
	frame.AnchorPoint = Vector2.new(0.5, 1)
	frame.Position = LOOK.Position
	frame.Size = UDim2.fromOffset(LOOK.Width, 0)
	frame.AutomaticSize = Enum.AutomaticSize.Y
	frame.BackgroundColor3 = LOOK.Back
	frame.BackgroundTransparency = 0.15
	frame.Visible = false
	frame.Parent = gui
	local layout = Instance.new("UIListLayout")
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = UDim.new(0, 3)
	layout.Parent = frame

	local row = LOOK.TextSize + 8
	local team = Config.Duel.Solo.TeamSize
	local head: TextLabel = text(frame, "TextLabel", 1, row)
	local them: TextLabel = text(frame, "TextLabel", 2, row * team)
	local me: TextLabel = text(frame, "TextLabel", 3, row * team)
	local state: State? = nil

	local powers: { TextButton } = {}
	for i = 1, LOOK.PowerButtons do
		powers[i] = text(frame, "TextButton", 10 + i, row)
		powers[i].Activated:Connect(function()
			Net.send("DuelCommand", { kind = "Power", index = i })
		end)
	end
	local swaps: { TextButton } = {}
	for i = 1, team do
		swaps[i] = text(frame, "TextButton", 20 + i, row)
		swaps[i].Activated:Connect(function()
			Net.send("DuelCommand", { kind = "Swap", index = i })
		end)
	end

	local function draw()
		local now = Workspace:GetServerTimeNow()
		if state == nil or state.me == nil or state.them == nil then
			frame.Visible = false
			return
		end
		frame.Visible = true
		head.Text = if state.outcome
			then `Duel over: {state.outcome}`
			else `Duel: {math.max(math.ceil((state.endsAt or now) - now), 0)} s left`
		them.Text = describe(state.them, now)
		me.Text = describe(state.me, now)
		local active = state.me.fighters[state.me.active]
		for i, button in powers do
			local id = if active.powers then active.powers[i] else nil
			button.Visible = id ~= nil and state.on
			if id and active.readyAt then
				local wait = math.max(active.readyAt[i], state.me.lockUntil) - now
				button.Text = Config.Powers[id].name
					.. if wait > 0 then string.format("  %.1f", wait) else ""
			end
		end
		for i, button in swaps do
			local fighter = state.me.fighters[i]
			button.Visible = state.on and i ~= state.me.active and fighter.hp > 0
			local wait = state.me.swapAt - now
			button.Text = `Swap to {Config.Creatures[fighter.id].displayName}`
				.. if wait > 0 then string.format("  %.1f", wait) else ""
		end
	end

	local ticking: RBXScriptConnection? = nil
	Net.listen("DuelState", function(payload: State)
		state = payload
		draw()
		if payload.on and ticking == nil then
			local drawnAt = 0
			ticking = RunService.Heartbeat:Connect(function()
				if os.clock() - drawnAt >= LOOK.RefreshSeconds then
					drawnAt = os.clock()
					draw()
				end
			end)
		elseif not payload.on and ticking then
			ticking:Disconnect()
			ticking = nil
			if payload.outcome then
				task.delay(LOOK.ResultSeconds, function()
					if state == payload then
						frame.Visible = false
					end
				end)
			end
		end
	end)
end

return DuelTest
