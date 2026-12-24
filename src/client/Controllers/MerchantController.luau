--!strict
-- The travelling merchant's window (Config.Merchant), opened by his prompt. It
-- sends the offer to buy; the server checks everything.

local Players = game:GetService("Players")
local ProximityPromptService = game:GetService("ProximityPromptService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local Merchant = require(ReplicatedStorage.Shared.Math.Merchant)
local Net = require(ReplicatedStorage.Shared.Net)
local Kit = require(script.Parent.Parent.UI.Kit)
local Panel = require(script.Parent.Parent.UI.Components.Panel)
local RowList = require(script.Parent.Parent.UI.RowList)

local MERCHANT = Config.Merchant
local LOOK = MERCHANT.Panel
local WINDOW = Config.Hud.Window

local MerchantController = {}

local panel: Panel.Panel
local header: TextLabel
local list: RowList.RowList

local function visitNow(): number?
	local visit = ReplicatedStorage:GetAttribute(MERCHANT.VisitAttribute)
	return if typeof(visit) == "number" then visit else nil
end

local function refresh()
	local visit = visitNow()
	if visit == nil then
		panel:Close()
		return
	end
	if not panel:IsOpen() then
		return
	end
	local rows: { RowList.Row } = {}
	for slot, offer in Merchant.offers(visit) do
		local sold = Players.LocalPlayer:GetAttribute(MERCHANT.BoughtPrefix .. slot) == visit
		local price = if offer.currency == "Gems"
			then string.format(LOOK.GemsText, offer.price)
			else string.format(LOOK.CashText, Format.abbreviate(offer.price))
		table.insert(rows, {
			name = offer.name,
			note = offer.note,
			icon = offer.icon,
			actions = {
				{
					text = if sold then LOOK.SoldText else price,
					color = if offer.currency == "Gems" then "Blue" else "Green",
					enabled = not sold,
					onClick = function()
						Net.send("BuyMerchant", { visit = visit, slot = slot })
					end,
				},
			},
		})
	end
	list:Set(rows)
end

local function countDown()
	local leavesAt = ReplicatedStorage:GetAttribute(MERCHANT.LeavesAttribute)
	if typeof(leavesAt) == "number" then
		local left = math.max(0, math.ceil(leavesAt - Workspace:GetServerTimeNow()))
		header.Text = string.format(LOOK.LeavesText, left // 60, left % 60)
	end
end

function MerchantController.start()
	panel = Panel.new({ Name = "Merchant", Title = LOOK.Title, Size = LOOK.Size })
	header = Kit.label(
		panel.Content,
		UDim2.new(),
		UDim2.new(1, 0, 0, LOOK.HeaderHeight),
		WINDOW.SmallTextSize,
		Config.Hud.Colors.Butter
	)
	header.TextXAlignment = Enum.TextXAlignment.Center
	list = RowList.new(
		panel.Content,
		UDim2.fromOffset(0, LOOK.HeaderHeight),
		UDim2.new(1, 0, 1, -LOOK.HeaderHeight)
	)
	panel.Opened:Connect(function()
		countDown()
		refresh()
	end)
	ProximityPromptService.PromptTriggered:Connect(function(prompt: ProximityPrompt)
		if prompt.Name == MERCHANT.PromptName and not panel:IsOpen() then
			panel:Toggle()
		end
	end)
	ReplicatedStorage:GetAttributeChangedSignal(MERCHANT.VisitAttribute):Connect(refresh)
	for slot = 1, MERCHANT.OfferCount do
		Players.LocalPlayer
			:GetAttributeChangedSignal(MERCHANT.BoughtPrefix .. slot)
			:Connect(refresh)
	end
	task.spawn(function()
		while true do
			task.wait(1)
			if panel:IsOpen() then
				countDown()
			end
		end
	end)
end

return MerchantController
