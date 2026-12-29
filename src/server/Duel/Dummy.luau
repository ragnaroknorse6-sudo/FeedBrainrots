--!strict
-- The practice opponent. It plays by the same rules as a player: attacks when it
-- can, now and then dodges or counters, and taps its timing bars at random.
--
--   local dummy = Dummy.new("B", rng)
--   dummy:step(battle, now)

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Types = require(ReplicatedStorage.Shared.Types)
local Battle = require(script.Parent.Battle)

local BOT = Config.Arena.Bot
local BASIC = Config.Arena.Slots.Basic

local Dummy = {}
Dummy.__index = Dummy

type Data = {
	side: Battle.SideId,
	rng: Random,
	thinkAt: number,
	judged: Battle.Hit?, -- the attack it has already decided about
	defence: ("Dodge" | "Counter")?,
	bar: number?, -- startedAt of the bar `tapAt` is for
	tapAt: number,
}
export type Dummy = typeof(setmetatable({} :: Data, Dummy))

function Dummy.new(side: Battle.SideId, rng: Random): Dummy
	return setmetatable(
		{
			side = side,
			rng = rng,
			thinkAt = 0,
			judged = nil,
			defence = nil,
			bar = nil,
			tapAt = 0,
		} :: Data,
		Dummy
	)
end

local function send(battle: Battle.Battle, self: Dummy, command: any, now: number): boolean
	command.at = now
	return battle:act(self.side, command :: Types.DuelCommandPayload, now)
end

local function attack(self: Dummy, battle: Battle.Battle, now: number)
	if battle:canUltimate(self.side, now) then
		send(battle, self, { kind = "Ultimate" }, now)
		return
	end
	local ready = {}
	for index = BASIC + 1, #battle:fighter(self.side).powers do
		if battle:canUse(self.side, index, now) then
			table.insert(ready, index)
		end
	end
	local index = BASIC
	if #ready > 0 and self.rng:NextNumber() >= BOT.BasicShare then
		index = ready[self.rng:NextInteger(1, #ready)]
	end
	send(battle, self, { kind = "Ability", index = index }, now)
end

function Dummy.step(self: Dummy, battle: Battle.Battle, now: number)
	local bar = battle.bars[self.side]
	if bar then
		if self.bar ~= bar.startedAt then
			self.bar = bar.startedAt
			self.tapAt = bar.startedAt + bar.seconds * self.rng:NextNumber(0.2, 0.9)
		end
		if now >= self.tapAt and bar.tapped == nil then
			send(battle, self, { kind = "Tap" }, now)
		end
		return
	elseif battle.phase ~= "Fight" then
		return
	end

	local coming: Battle.Hit? = nil
	for _, hit in battle.hits do
		if hit.side ~= self.side and hit.power.power > 0 then
			coming = hit
			break
		end
	end
	if coming and coming ~= self.judged then
		self.judged = coming
		local roll = self.rng:NextNumber()
		self.defence = if roll < BOT.CounterChance
			then "Counter"
			elseif roll < BOT.CounterChance + BOT.DodgeChance then "Dodge"
			else nil
	end
	if coming and self.defence and battle:clock(now) >= coming.at - BOT.PressEarly then
		send(battle, self, { kind = self.defence, side = 1 }, now)
		self.defence = nil
	end

	if now >= self.thinkAt then
		self.thinkAt = now + self.rng:NextNumber(BOT.ThinkMin, BOT.ThinkMax)
		attack(self, battle, now)
	end
end

return Dummy
