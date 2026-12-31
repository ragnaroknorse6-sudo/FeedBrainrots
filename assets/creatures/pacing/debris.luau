-- Thrown debris without the physics engine: gravity, bounces on the effect's floor, then a settle onto the flattest side.
-- 20-40 loose parts that start inside each other cost Roblox's solver 150-200 ms, so nothing is ever unanchored.
local function toss(h, name, vel, spin)
	local x = find(h, name)
	if not x then
		return
	end
	local o = h.origin or CFrame.new()
	local list = h.tossed
	if not list then
		list = {}
		h.tossed = list
		local parts, cfs = {}, {}
		local c
		c = RunService.Heartbeat:Connect(function(dt)
			if not h.folder.Parent then
				c:Disconnect()
				return
			end
			dt = math.min(dt, 0.05)
			table.clear(parts)
			table.clear(cfs)
			for i = #list, 1, -1 do
				local q = list[i]
				local p, cf = q.part, q.cf
				local pos, rot = cf.Position, cf.Rotation
				if q.lie then
					q.lie = math.min(q.lie + dt / 0.22, 1)
					rot = q.from:Lerp(q.to, 1 - (1 - q.lie) ^ 2)
				else
					q.v -= Vector3.new(0, 196.2 * dt, 0)
					pos += q.v * dt
					local w = q.w.Magnitude
					if w > 1e-3 then
						rot = CFrame.fromAxisAngle(q.w / w, w * dt) * rot
					end
				end
				local r, u, b, s = rot.RightVector, rot.UpVector, rot.LookVector, p.Size
				local floor = o.Y
					+ (math.abs(r.Y) * s.X + math.abs(u.Y) * s.Y + math.abs(b.Y) * s.Z) / 2
				if q.lie then
					pos = Vector3.new(pos.X, floor, pos.Z)
				elseif pos.Y < floor and q.v.Y < 0 then
					pos = Vector3.new(pos.X, floor, pos.Z)
					q.v = Vector3.new(q.v.X * 0.55, -q.v.Y * 0.3, q.v.Z * 0.55)
					q.w *= 0.5
					if q.v.Y < 6 then
						-- turn the thinnest axis to straight up or down, whichever is nearer
						local a = if s.Y <= s.X and s.Y <= s.Z then u elseif s.X <= s.Z then r else b
						local up = if a.Y >= 0 then Vector3.yAxis else -Vector3.yAxis
						local k = a:Cross(up)
						q.from = rot
						q.to = if k.Magnitude > 1e-3
							then CFrame.fromAxisAngle(
								k.Unit,
								math.acos(math.clamp(a:Dot(up), -1, 1))
							) * rot
							else rot
						q.lie = 0
					end
				end
				q.cf = CFrame.new(pos) * rot
				table.insert(parts, p)
				table.insert(cfs, q.cf)
				if q.lie == 1 then
					table.remove(list, i)
				end
			end
			if #parts > 0 then
				workspace:BulkMoveTo(parts, cfs, Enum.BulkMoveMode.FireCFrameChanged)
			end
		end)
	end
	table.insert(
		list,
		{ part = x, cf = x.CFrame, v = o:VectorToWorldSpace(vel), w = o:VectorToWorldSpace(spin) }
	)
end
