--!strict
-- Typed wrapper around the game's RemoteEvents, used by both sides.
--
-- Server: Net.on(name, options, handler) is the only way to handle a client
-- message. Every call is rate-limited per player and its payload validated
-- before the handler runs (CLAUDE.md: the client sends intents only).
-- Net.fire / fireAll / fireExcept send server -> client.
-- Client: Net.send(name, payload) and Net.listen(name, handler).
--
-- Each message carries exactly one payload value (usually a table).
-- Net only looks remotes up by name. They are created on the server from the
-- single list in shared/Remotes (step 1.4).

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local RateLimiter = require(script.Parent.Util.RateLimiter)

export type Validator = (payload: unknown) -> boolean

export type ServerOptions = {
	rate: number, -- messages per second each player may send (refill rate)
	burst: number, -- messages a player may send at once (bucket size)
	validate: Validator, -- must return true for the handler to run
}

local Net = {}

-- Name of the folder in ReplicatedStorage that holds every remote.
Net.FOLDER_NAME = "Remotes"

local IS_SERVER = RunService:IsServer()
local cache: { [string]: RemoteEvent } = {}

local function getRemote(name: string): RemoteEvent
	local cached = cache[name]
	if cached then
		return cached
	end

	local found: Instance?
	if IS_SERVER then
		local folder = ReplicatedStorage:FindFirstChild(Net.FOLDER_NAME)
		found = if folder then folder:FindFirstChild(name) else nil
	else
		found = ReplicatedStorage:WaitForChild(Net.FOLDER_NAME):WaitForChild(name)
	end

	if found == nil or not found:IsA("RemoteEvent") then
		error(`[Net] "{name}" is not a registered RemoteEvent (add it to shared/Remotes)`, 0)
	end
	local remote = found :: RemoteEvent
	cache[name] = remote
	return remote
end

-- Server only. Handles `name` from clients. The handler runs only if the
-- player is within their rate limit, sent exactly one payload, and
-- options.validate(payload) returns true. Anything else is dropped silently.
-- Returns the connection so the caller can put it in a Trove.
function Net.on(
	name: string,
	options: ServerOptions,
	handler: (player: Player, payload: any) -> ()
): RBXScriptConnection
	assert(IS_SERVER, "[Net] Net.on is server-only")
	local limiter = RateLimiter.new(options.rate, options.burst)
	local validate = options.validate

	return getRemote(name).OnServerEvent:Connect(function(player: Player, ...: unknown)
		if select("#", ...) ~= 1 then
			return
		end
		if not limiter:allow(player) then
			return
		end
		local payload = ...
		if not validate(payload) then
			return
		end
		handler(player, payload)
	end)
end

-- Server only. Sends `payload` to one player.
function Net.fire(player: Player, name: string, payload: any)
	assert(IS_SERVER, "[Net] Net.fire is server-only")
	getRemote(name):FireClient(player, payload)
end

-- Server only. Sends `payload` to every player.
function Net.fireAll(name: string, payload: any)
	assert(IS_SERVER, "[Net] Net.fireAll is server-only")
	getRemote(name):FireAllClients(payload)
end

-- Server only. Sends `payload` to every player except `except`.
function Net.fireExcept(except: Player, name: string, payload: any)
	assert(IS_SERVER, "[Net] Net.fireExcept is server-only")
	local remote = getRemote(name)
	for _, player in Players:GetPlayers() do
		if player ~= except then
			remote:FireClient(player, payload)
		end
	end
end

-- Client only. Sends an intent to the server.
function Net.send(name: string, payload: any)
	assert(not IS_SERVER, "[Net] Net.send is client-only")
	getRemote(name):FireServer(payload)
end

-- Client only. Handles `name` from the server. Returns the connection.
function Net.listen(name: string, handler: (payload: any) -> ()): RBXScriptConnection
	assert(not IS_SERVER, "[Net] Net.listen is client-only")
	return getRemote(name).OnClientEvent:Connect(handler)
end

return Net
