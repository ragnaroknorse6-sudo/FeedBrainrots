--!strict
-- Discord messages through a proxy (step 8.5c). The address is a secret: it is
-- in src/server/Data/WebhookUrl, never here. No names or user ids are sent.

return {
	MinRobux = 199, -- purchases from this price are reported
	QueueMax = 20, -- waiting messages; more are dropped
	SendSeconds = 3, -- between messages
	BotName = "Feed a Brainrot",
	BugText = "Bug report (v%s): %s",
	PurchaseText = "Someone bought %s for R$ %d",
}
