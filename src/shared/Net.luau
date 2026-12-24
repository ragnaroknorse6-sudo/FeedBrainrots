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
-- Names come from the single list in shared/Remotes, which also fixes each
-- remote's direction: on/send take client -> server names, fire/listen take
-- server -> client names, and using one the wrong way errors.

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local Remotes = require(script.Parent.Remotes)
local RateLimiter = require(script.Parent.Util.RateLimiter)

type ClientToServer = Remotes.ClientToServer
type ServerToClient = Remotes.ServerToClient
type Direction = Remotes.Direction

export type Validator = (payload: unknown) -> boolean

export type ServerOptions = {
	rate: number, -- messages per second each player may send (refill rate)
	burst: number, -- messages a player may send at once (bucket size)
	validate: Validator, -- must return true for the handler to run
}

local Net = {}

local IS_SERVER = RunService:IsServer()
local cache: { [string]: RemoteEvent } = {}

-- Client only. Messages that carry parts of one state, with many listeners.
-- The full state is sent once, often before a slow phone has started its
-- controllers, and Roblox gives a waiting message only to the first listener.
-- So these are kept, put together, and given to every later listener too.
local KEPT: { [string]: boolean } = { StateDelta = true }

type Kept = { state: { [any]: any }, relay: BindableEvent }
local kept: { [string]: Kept } = {}

-- Looks up a remote and checks it goes the way the caller expects.
local function getRemote(name: string, expected: Direction): RemoteEvent
	local direction = Remotes.direction(name)
	if direction == nil then
		error(`[Net] "{name}" is not in shared/Remotes`, 0)
	end
	if direction ~= expected then
		error(`[Net] "{name}" is a {direction} remote, not {expected}`, 0)
	end

	local cached = cache[name]
	if cached then
		return cached
	end

	-- The server folder is complete once created. On the client the folder
	-- arrives with all its remotes; WaitForChild is only a safety net.
	local folder = Remotes.getFolder()
	local found = folder:FindFirstChild(name)
	if found == nil and not IS_SERVER then
		found = folder:WaitForChild(name)
	end
	if found == nil or not found:IsA("RemoteEvent") then
		error(`[Net] "{name}" is missing from the remotes folder`, 0)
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
	name: ClientToServer,
	options: ServerOptions,
	handler: (player: Player, payload: any) -> ()
): RBXScriptConnection
	assert(IS_SERVER, "[Net] Net.on is server-only")
	local remote = getRemote(name, "ClientToServer")
	local limiter = RateLimiter.new(options.rate, options.burst)
	local validate = options.validate

	return remote.OnServerEvent:Connect(function(player: Player, ...: unknown)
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
function Net.fire(player: Player, name: ServerToClient, payload: any)
	assert(IS_SERVER, "[Net] Net.fire is server-only")
	getRemote(name, "ServerToClient"):FireClient(player, payload)
end

-- Server only. Sends `payload` to every player.
function Net.fireAll(name: ServerToClient, payload: any)
	assert(IS_SERVER, "[Net] Net.fireAll is server-only")
	getRemote(name, "ServerToClient"):FireAllClients(payload)
end

-- Server only. Sends `payload` to every player except `except`.
function Net.fireExcept(except: Player, name: ServerToClient, payload: any)
	assert(IS_SERVER, "[Net] Net.fireExcept is server-only")
	local remote = getRemote(name, "ServerToClient")
	for _, player in Players:GetPlayers() do
		if player ~= except then
			remote:FireClient(player, payload)
		end
	end
end

-- Client only. Sends an intent to the server.
function Net.send(name: ClientToServer, payload: any)
	assert(not IS_SERVER, "[Net] Net.send is client-only")
	getRemote(name, "ClientToServer"):FireServer(payload)
end

local function keep(name: ServerToClient): Kept
	local existing = kept[name]
	if existing then
		return existing
	end
	local made: Kept = { state = {}, relay = Instance.new("BindableEvent") }
	kept[name] = made
	getRemote(name, "ServerToClient").OnClientEvent:Connect(function(delta: { [any]: any })
		for key, value in delta do
			made.state[key] = value
		end
		made.relay:Fire(delta)
	end)
	return made
end

-- Client only. Handles `name` from the server. Returns the connection.
-- A listener of a KEPT message that comes late first gets all of it so far.
function Net.listen(name: ServerToClient, handler: (payload: any) -> ()): RBXScriptConnection
	assert(not IS_SERVER, "[Net] Net.listen is client-only")
	if not KEPT[name] then
		return getRemote(name, "ServerToClient").OnClientEvent:Connect(handler)
	end
	local message = keep(name)
	local missed = if next(message.state) then table.clone(message.state) else nil
	local connection = message.relay.Event:Connect(handler)
	if missed then
		task.defer(handler, missed)
	end
	return connection
end

return Net
