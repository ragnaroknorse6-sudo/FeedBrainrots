--!strict
-- The single list of every remote in the game (docs/PLAN.md section 3).
-- Adding a remote means adding one name here, nowhere else.
--
-- All remotes are RemoteEvents; there are no RemoteFunctions, so the server
-- never waits on a client. Each name belongs to exactly one direction, and
-- Net refuses to use a remote the wrong way.
--
-- The server entry point calls Remotes.create() once, before any service
-- loads. The client entry point calls Remotes.getFolder() once, which waits
-- for the folder; after that every lookup is instant.
--
-- Payload types and validators are added by the step that implements each
-- remote's handler.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

export type ClientToServer =
	"ThrowFood"
	| "EquipFood"
	| "EatFood"
	| "Dash"
	| "Sprint"
	| "BuyShopItem"
	| "BuyGemPack"
	| "EquipCosmetic"
	| "Jetpack"
	| "BuySpeedTier"
	| "StealIntent"
	| "CreatureAction"
	| "BuyMastery"
	| "Expedition"
	| "BuyMerchant"
	| "FillOrder"
	| "Rebirth"
	| "ClaimLogin"
	| "ClaimOffline"
	| "ClaimGift"
	| "SendGift"
	| "ClaimQuest"
	| "ClaimIndexReward"
	| "Spin"
	| "RedeemCode"
	| "SetSetting"
	| "ClaimGroupReward"
	| "AdminCommand"
	| "DebugCommand"
	| "ReportBug"
	| "Flight"
	| "FireShot"
	| "DrawBow"
	| "ItemAction"
	| "DefenceAction"
	| "BuyBoost"
	| "BuyFood"
	| "BuyPass"
	| "DuelCommand"
	| "DuelLobby"

export type ServerToClient =
	"StateDelta"
	| "TutorialHint"
	| "Announcement"
	| "Toast"
	| "Fx"
	| "StealAlert"
	| "BossState"
	| "OpenPanel"
	| "SpinResult"
	| "CodeResult"
	| "AdminAccess"
	| "WaveIncoming"
	| "BubbleSpawned"
	| "BubblePopped"
	| "ShotResult"
	| "ArrowShot"
	| "PopReveal"
	| "LuckState"
	| "ParkGame"
	| "CapsuleSpawned"
	| "CapsuleRemoved"
	| "Knockback"
	| "Offer"
	| "DuelState"
	| "DuelQueue"
	| "DuelScene"

export type RemoteName = ClientToServer | ServerToClient
export type Direction = "ClientToServer" | "ServerToClient"

-- Client -> server intents. The server validates and rate-limits each one.
local CLIENT_TO_SERVER: { ClientToServer } = {
	"ThrowFood",
	"EquipFood",
	"EatFood",
	"Dash",
	"Sprint",
	"BuyShopItem",
	"BuyGemPack",
	"EquipCosmetic",
	"Jetpack",
	"BuySpeedTier",
	"StealIntent",
	"CreatureAction",
	"BuyMastery",
	"Expedition",
	"BuyMerchant",
	"FillOrder",
	"Rebirth",
	"ClaimLogin",
	"ClaimOffline",
	"ClaimGift",
	"SendGift",
	"ClaimQuest",
	"ClaimIndexReward",
	"Spin",
	"RedeemCode",
	"SetSetting",
	"ClaimGroupReward",
	"AdminCommand",
	"DebugCommand",
	"ReportBug",
	"Flight",
	"FireShot",
	"DrawBow",
	"ItemAction",
	"DefenceAction",
	"BuyBoost",
	"BuyFood",
	"BuyPass",
	"DuelCommand",
	"DuelLobby",
}

-- Server -> client messages.
local SERVER_TO_CLIENT: { ServerToClient } = {
	"StateDelta",
	"TutorialHint",
	"Announcement",
	"Toast",
	"Fx",
	"StealAlert",
	"BossState",
	"OpenPanel",
	"SpinResult",
	"CodeResult",
	"AdminAccess",
	"WaveIncoming",
	"BubbleSpawned",
	"BubblePopped",
	"ShotResult",
	"ArrowShot",
	"PopReveal",
	"LuckState",
	"ParkGame",
	"CapsuleSpawned",
	"CapsuleRemoved",
	"Knockback",
	"Offer",
	"DuelState",
	"DuelQueue",
	"DuelScene",
}

local directions: { [string]: Direction } = {}
for _, name in CLIENT_TO_SERVER do
	directions[name] = "ClientToServer"
end
for _, name in SERVER_TO_CLIENT do
	if directions[name] then
		error(`[Remotes] "{name}" is listed in both directions`)
	end
	directions[name] = "ServerToClient"
end

local Remotes = {}

-- Name of the folder in ReplicatedStorage that holds every remote.
Remotes.FOLDER_NAME = "Remotes"

Remotes.ClientToServer = table.freeze(CLIENT_TO_SERVER)
Remotes.ServerToClient = table.freeze(SERVER_TO_CLIENT)

local folder: Folder? = nil

-- Which way `name` goes, or nil if it is not a registered remote.
function Remotes.direction(name: string): Direction?
	return directions[name]
end

-- Server only, called once by the server entry point before any service
-- loads. Creates every remote, then parents the folder last so clients
-- receive all the remotes at the same moment.
function Remotes.create(): Folder
	assert(RunService:IsServer(), "[Remotes] create is server-only")
	assert(folder == nil, "[Remotes] create was already called")
	assert(
		ReplicatedStorage:FindFirstChild(Remotes.FOLDER_NAME) == nil,
		`[Remotes] ReplicatedStorage already has a "{Remotes.FOLDER_NAME}"; remove it from the place`
	)

	local newFolder = Instance.new("Folder")
	newFolder.Name = Remotes.FOLDER_NAME
	for _, list in { CLIENT_TO_SERVER :: { RemoteName }, SERVER_TO_CLIENT :: { RemoteName } } do
		for _, name in list do
			local remote = Instance.new("RemoteEvent")
			remote.Name = name
			remote.Parent = newFolder
		end
	end
	newFolder.Parent = ReplicatedStorage

	folder = newFolder
	return newFolder
end

-- The remotes folder. On the server it must already be created; on the
-- client the first call waits for it to replicate and later calls are instant.
function Remotes.getFolder(): Folder
	if folder then
		return folder
	end
	if RunService:IsServer() then
		error(
			"[Remotes] not created yet: the server entry point must call Remotes.create() first",
			2
		)
	end
	local found = ReplicatedStorage:WaitForChild(Remotes.FOLDER_NAME)
	if not found:IsA("Folder") then
		error(`[Remotes] ReplicatedStorage.{Remotes.FOLDER_NAME} is not a Folder`, 2)
	end
	folder = found :: Folder
	return found :: Folder
end

return Remotes
