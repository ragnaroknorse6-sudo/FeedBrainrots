-- Keeps paws on the floor: the body lifts for the hind paws, then each front leg folds (two-bone solve).
local roblox = require("@lune/roblox")
local CF, V3 = roblox.CFrame, roblox.Vector3
local function wrap(a)
	return (a + math.pi) % (2 * math.pi) - math.pi
end
return function(s, cf)
	local rest = {}
	for n, t in s.rest do
		rest[n] = cf(t)
	end
	local function restWorld(n)
		return if s.parent[n] then restWorld(s.parent[n]) * rest[n] else rest[n]
	end
	local root0 = restWorld("RootBone")
	local up = (root0 * CF.new(0, 1, 0)).Position - root0.Position
	if
		up:Dot(restWorld("HeadBone").Position - root0.Position)
		< 0.5 * (restWorld("HeadBone").Position - root0.Position).Magnitude
	then
		up = V3.new(0, 1, 0)
	end
	local hands =
		{ Left = cf(s.atts.LeftHandAttachment.cf), Right = cf(s.atts.RightHandAttachment.cf) }
	return function(f, liftOnly)
		local function world(n)
			local own = rest[n] * f[n]
			return if s.parent[n] then world(s.parent[n]) * own else own
		end
		local function gap(bone, off)
			return (world(bone) * off).Position:Dot(up) - (restWorld(bone) * off).Position:Dot(up)
		end
		local function lowest()
			return math.min(
				0,
				gap("LeftBackFoot", CF.new()),
				gap("RightBackFoot", CF.new()),
				gap("LeftFrontFoot", hands.Left),
				gap("RightFrontFoot", hands.Right)
			)
		end
		local before = lowest()
		local hind = if liftOnly
			then before
			else math.min(gap("LeftBackFoot", CF.new()), gap("RightBackFoot", CF.new()))
		if hind < 0 then
			f.RootBone = CF.new(rest.RootBone:VectorToObjectSpace(up * -hind)) * f.RootBone
		end
		for side, off in hands do
			local d = gap(side .. "FrontFoot", off)
			if d < 0 then
				local L, F = side .. "FrontLeg", side .. "FrontFoot"
				local turned = world("RootBone") * root0:Inverse()
				local axis = turned:VectorToWorldSpace(V3.new(1, 0, 0))
				local side2 = axis:Cross(up).Unit
				axis = up:Cross(side2)
				local function flat(v)
					return v:Dot(up), v:Dot(side2)
				end
				local a, b, c = world(L).Position, world(F).Position, (world(F) * off).Position
				local y1, z1 = flat(b - a)
				local y2, z2 = flat(c - b)
				local ty, tz = flat(c - up * d - a)
				local l1, l2 = math.sqrt(y1 * y1 + z1 * z1), math.sqrt(y2 * y2 + z2 * z2)
				local dist = math.clamp(
					math.sqrt(ty * ty + tz * tz),
					math.abs(l1 - l2) + 1e-3,
					l1 + l2 - 1e-4
				)
				local p1, p2, pt = math.atan2(z1, y1), math.atan2(z2, y2), math.atan2(tz, ty)
				local sign = if wrap(p2 - p1) < 0 then -1 else 1
				local n1 = pt
					- sign
						* math.acos(
							math.clamp((l1 * l1 + dist * dist - l2 * l2) / (2 * l1 * dist), -1, 1)
						)
				local ky, kz = math.cos(n1) * l1, math.sin(n1) * l1
				local reach = math.sqrt(ty * ty + tz * tz)
				local n2 = math.atan2(tz / reach * dist - kz, ty / reach * dist - ky)
				local t1 = wrap(n1 - p1)
				f[L] = f[L] * CF.fromAxisAngle(world(L):VectorToObjectSpace(axis), t1)
				f[F] = f[F]
					* CF.fromAxisAngle(world(F):VectorToObjectSpace(axis), wrap(n2 - p2 - t1))
			end
		end
		return before, lowest()
	end
end
