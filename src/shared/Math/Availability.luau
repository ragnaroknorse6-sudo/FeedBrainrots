--!strict
-- Limited-time creatures (step 6.7b). Pure. Dates are "2027-03-01" in UTC; the
-- creature is out from the start of `availableFrom` until `availableTo` starts.

local Availability = {}

type Dated = { availableFrom: string?, availableTo: string? }

local function timeOf(date: string): number
	local parsed = DateTime.fromIsoDate(`{date}T00:00:00Z`)
	assert(parsed, `[Availability] bad date "{date}": use 2027-03-01`)
	return (parsed :: DateTime).UnixTimestamp
end

function Availability.isLimited(def: Dated): boolean
	return def.availableFrom ~= nil or def.availableTo ~= nil
end

function Availability.isOpen(def: Dated, now: number): boolean
	local from, to = def.availableFrom, def.availableTo
	return (from == nil or now >= timeOf(from)) and (to == nil or now < timeOf(to))
end

return Availability
