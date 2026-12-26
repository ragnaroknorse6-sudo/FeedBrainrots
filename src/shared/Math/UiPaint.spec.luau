--!strict
-- Unit tests for UiPaint. Run with src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local UiPaint = require(script.Parent.UiPaint)

local THEME = Config.UiTheme
local STYLES = Config.UiStyles

return function(t: any)
	local expect = t.expect

	t.test("the Classic colours get the roles they were made for", function()
		expect.equal(UiPaint.role(THEME.Colors.Panel), "panel")
		expect.equal(UiPaint.role(Config.Hud.Colors.Soft), "soft")
		expect.equal(UiPaint.role(Config.Hud.Colors.Track), "deep")
		expect.equal(UiPaint.role(THEME.Colors.Grey), "muted")
		expect.equal(UiPaint.role(Color3.new(1, 1, 1)), "keep")
		for name, color in THEME.Accents do
			expect.equal(UiPaint.role(color), name)
		end
	end)

	t.test("text differs clearly from every surface and accent of every style", function()
		for _, style in STYLES.List do
			local look = style.look
			if look then
				local backs: { Color3 } = { look.deep, look.panel, look.soft, look.muted }
				for _, color in look.accents :: any do
					table.insert(backs, color)
				end
				for _, back in backs do
					local text = UiPaint.text(THEME.Colors.Text, look, back)
					local gap = math.abs(UiPaint.luminance(text) - UiPaint.luminance(back))
					expect.truthy(gap > 0.3)
				end
			end
		end
	end)

	t.test("ids are unique and the default exists", function()
		local seen: { [string]: boolean } = {}
		for _, style in STYLES.List do
			expect.falsy(seen[style.id])
			seen[style.id] = true
		end
		expect.truthy(seen[STYLES.Default])
	end)
end
