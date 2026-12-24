--!strict
-- Map projection: studs (X, Z) to a share of the map picture and back.

local MapView = {}

-- 0,0 is the picture's top left and 1,1 its bottom right. North (-Z) is up.
function MapView.toPicture(point: Vector2, centre: Vector2, span: number): Vector2
	return (point - centre) / span + Vector2.new(0.5, 0.5)
end

function MapView.toWorld(share: Vector2, centre: Vector2, span: number): Vector2
	return (share - Vector2.new(0.5, 0.5)) * span + centre
end

-- Degrees clockwise from north that a flat look direction points.
function MapView.heading(look: Vector3): number
	return math.deg(math.atan2(look.X, -look.Z))
end

-- Degrees to turn right to face `offset`, for a view whose right is `right`.
function MapView.turnTo(right: Vector3, offset: Vector3): number
	local ahead = Vector3.new(0, 1, 0):Cross(right)
	return math.deg(math.atan2(offset:Dot(right), offset:Dot(ahead)))
end

-- `offset` from a round map's middle, pulled in to `radius` when beyond it.
function MapView.clampToCircle(offset: Vector2, radius: number): Vector2
	return if offset.Magnitude > radius then offset.Unit * radius else offset
end

-- Keeps the view's middle over the picture.
function MapView.clampCentre(point: Vector2, centre: Vector2, span: number): Vector2
	local half = span / 2
	return Vector2.new(
		math.clamp(point.X, centre.X - half, centre.X + half),
		math.clamp(point.Y, centre.Y - half, centre.Y + half)
	)
end

return MapView
