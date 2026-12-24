--!strict
-- The shield of a locked base as a one-way wall (Config.LockShield.Barrier).
-- Whoever is already inside may leave. Only those `mayPass` lets through get
-- in, on foot or from the air. The client
-- (LockBarrierController) stops its own character at the surface; the server
-- (LockBarrierService) puts back other players who ignore that.
--
--   local barrier = LockBarrier.new(plot, slack)
--   local out = barrier:check(position, mayPass) -- where to go, or nil if fine

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Dome = require(ReplicatedStorage.Shared.Math.Dome)

local SHIELD = Config.LockShield
local BARRIER = SHIELD.Barrier
local LOCKED = Config.Steal.LockedAttribute
local RADIUS = SHIELD.Radius + BARRIER.Margin
local HEIGHT = SHIELD.Height + BARRIER.Margin

type Data = {
	plot: Model,
	slack: number, -- studs someone may be inside before it counts
	inside: boolean, -- came in while they were allowed to
}

local LockBarrier = {}
LockBarrier.__index = LockBarrier

export type LockBarrier = typeof(setmetatable({} :: Data, LockBarrier))

function LockBarrier.new(plot: Model, slack: number): LockBarrier
	return setmetatable({ plot = plot, slack = slack, inside = false }, LockBarrier)
end

local function floorOf(plot: Model): Vector3
	return plot:GetPivot().Position - Vector3.yAxis * SHIELD.Sink
end

function LockBarrier.check(
	self: LockBarrier,
	position: Vector3,
	mayPass: (plot: Model, height: number) -> boolean -- height over the floor
): Vector3?
	local floor = floorOf(self.plot)
	local offset = position - floor
	if not Dome.contains(offset, RADIUS - self.slack, HEIGHT - self.slack, BARRIER.Depth) then
		self.inside = false
		return nil
	end
	if self.inside or self.plot:GetAttribute(LOCKED) ~= true or mayPass(self.plot, offset.Y) then
		self.inside = true
		return nil
	end
	return floor + Dome.push(offset, RADIUS, HEIGHT, BARRIER.SideShare)
end

-- Which way the shield faces at a place `check` returned.
function LockBarrier.normal(self: LockBarrier, position: Vector3): Vector3
	return Dome.normal(position - floorOf(self.plot), RADIUS, HEIGHT)
end

return LockBarrier
