--!strict
-- Per-player token bucket. Each player's bucket holds up to `burst` tokens
-- and refills at `rate` tokens per second; every allowed action spends one.
-- Net uses one limiter per remote, and services can make their own for
-- prompts and touches. Callers pass the numbers from Config.
--
--   local limiter = RateLimiter.new(Config.Gameplay.ThrowRate, Config.Gameplay.ThrowBurst)
--   if not limiter:allow(player) then return end
--
-- A player's bucket is dropped when they leave, for every limiter.

local Players = game:GetService("Players")

export type RateLimiter = {
	allow: (self: RateLimiter, player: Player) -> boolean,
	forget: (self: RateLimiter, player: Player) -> (),
}

local RateLimiter = {}

-- Every live limiter, weakly held, so one PlayerRemoving connection can clear
-- a leaving player from all of them without keeping unused limiters alive.
local registry: { [RateLimiter]: boolean } = setmetatable({}, { __mode = "k" }) :: any
local removingConnection: RBXScriptConnection? = nil

local function onPlayerRemoving(player: Player)
	for limiter in registry do
		limiter:forget(player)
	end
end

function RateLimiter.new(rate: number, burst: number): RateLimiter
	assert(rate > 0, "[RateLimiter] rate must be greater than 0")
	assert(burst >= 1, "[RateLimiter] burst must be at least 1")

	local tokens: { [Player]: number } = {}
	local lastRefill: { [Player]: number } = {}

	local limiter: RateLimiter = {
		allow = function(_self: RateLimiter, player: Player): boolean
			local now = os.clock()
			local current = tokens[player]
			if current == nil then
				current = burst
			else
				current = math.min(burst, current + (now - lastRefill[player]) * rate)
			end
			lastRefill[player] = now
			if current < 1 then
				tokens[player] = current
				return false
			end
			tokens[player] = current - 1
			return true
		end,

		forget = function(_self: RateLimiter, player: Player)
			tokens[player] = nil
			lastRefill[player] = nil
		end,
	}

	registry[limiter] = true
	if removingConnection == nil then
		removingConnection = Players.PlayerRemoving:Connect(onPlayerRemoving)
	end
	return limiter
end

return RateLimiter
