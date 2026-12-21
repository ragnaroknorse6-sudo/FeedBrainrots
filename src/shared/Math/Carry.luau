--!strict
-- Where a carrier is: on a delivery pad, or fallen. Pure.

local Carry = {}

-- Whether `position` is over a box (world axes: centre and half size), no more
-- than `margin` past its sides and `height` above its top.
function Carry.onPad(
	position: Vector3,
	centre: Vector3,
	half: Vector3,
	margin: number,
	height: number
): boolean
	local off = position - centre
	local above = off.Y - half.Y
	return math.abs(off.X) <= half.X + margin
		and math.abs(off.Z) <= half.Z + margin
		and above >= 0
		and above <= height
end

function Carry.fallen(position: Vector3, seaHeight: number, margin: number): boolean
	return position.Y <= seaHeight + margin
end

return Carry
