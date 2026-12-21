--!strict
-- The Bubble Blaster's hit-and-pop mechanism, kept in its own file so other
-- features (skins, steal, shop...) never have to touch it. Given an accepted
-- shot it finds the bubble on the ray and pops it. Nothing else lives here:
-- no charge, no rate limit, no cosmetics. WeaponService owns those.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.Config)
local BubbleService = require(ServerScriptService.Server.Services.BubbleService)

local BLASTER = Config.Weapons.Blaster

export type Shot = {
	origin: Vector3,
	direction: Vector3,
	time: number,
}

export type Outcome = {
	popped: boolean,
	bubbleId: number?,
	hitPoint: Vector3,
	pop: any?,
}

local Blaster = {}

-- Casts the shot against live bubbles at the shooter's (clamped) time and pops
-- the one hit. The hit point is where the bolt ended, hit or miss.
function Blaster.resolve(player: Player, shot: Shot, now: number): Outcome
	local bubbleId, distance = BubbleService.raycast(
		shot.origin,
		shot.direction,
		BLASTER.Range,
		math.min(shot.time, now),
		BLASTER.Forgiveness,
		BLASTER.HitPadding
	)
	local pop = if bubbleId then BubbleService.pop(player, bubbleId) else nil
	local reach = if pop and distance then distance else BLASTER.Range
	return {
		popped = pop ~= nil,
		bubbleId = if pop then bubbleId else nil,
		hitPoint = shot.origin + shot.direction * reach,
		pop = pop,
	}
end

return Blaster
