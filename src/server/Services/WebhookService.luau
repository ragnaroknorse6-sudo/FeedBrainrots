--!strict
-- Bug reports and big purchases to Discord, through a proxy (step 8.5c). Sent
-- one at a time from a short queue. Carries no player name or id; a report's
-- text goes through Roblox's filter first.

local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local TextService = game:GetService("TextService")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local URL: string = require(ServerScriptService.Server.Data.WebhookUrl)
local PurchaseService = require(ServerScriptService.Server.Services.PurchaseService)

local WEBHOOK = Config.Webhook
local BUGS = Config.Social.Bugs
local TEXT = Config.Social.Text

local WebhookService = {}

local queue: { string } = {}

local function send(text: string): boolean
	if URL == "" or #queue >= WEBHOOK.QueueMax then
		return false
	end
	table.insert(queue, text)
	return true
end

-- Yields. Nil if Roblox can't filter it now.
local function filtered(player: Player, text: string): string?
	local ok, result = pcall(function()
		return TextService:FilterStringAsync(text, player.UserId)
			:GetNonChatStringForBroadcastAsync()
	end)
	return if ok then result else nil
end

function WebhookService.init()
	PurchaseService.Bought:Connect(function(_: Player, id: string, robux: number)
		if robux >= WEBHOOK.MinRobux then
			send(string.format(WEBHOOK.PurchaseText, id, robux))
		end
	end)
	Net.on("ReportBug", {
		rate = BUGS.Rate,
		burst = BUGS.Burst,
		validate = function(payload: unknown): boolean
			if typeof(payload) ~= "table" then
				return false
			end
			local text = (payload :: any).text
			return typeof(text) == "string"
				and #text >= BUGS.MinLength
				and #text <= BUGS.MaxLength
				and utf8.len(text) ~= nil
		end,
	}, function(player: Player, payload: { text: string })
		local text = filtered(player, payload.text)
		local sent = text ~= nil
			and send(string.format(WEBHOOK.BugText, Config.UpdateLog.Version, text))
		Net.fire(player, "Toast", { text = if sent then TEXT.BugSent else TEXT.BugFailed })
	end)
end

function WebhookService.start()
	if URL == "" then
		return
	end
	while true do
		task.wait(WEBHOOK.SendSeconds)
		local text = table.remove(queue, 1)
		if text then
			local ok, message = pcall(function()
				HttpService:PostAsync(
					URL,
					HttpService:JSONEncode({
						username = WEBHOOK.BotName,
						content = text,
						allowed_mentions = { parse = {} }, -- no pings from player text
					}),
					Enum.HttpContentType.ApplicationJson
				)
			end)
			if not ok then
				warn(`[WebhookService] not sent: {message}`)
			end
		end
	end
end

return WebhookService
