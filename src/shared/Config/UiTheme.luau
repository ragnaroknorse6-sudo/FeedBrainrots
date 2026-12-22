--!strict
-- Shared look for every UI component (client/UI/Components): colours, fonts,
-- corner radius, outlines and default sizes. Brainrot Toon style: bright fills,
-- thick dark outlines.

return {
	Colors = {
		Green = Color3.fromRGB(88, 204, 72),
		Orange = Color3.fromRGB(255, 150, 40),
		Yellow = Color3.fromRGB(255, 205, 50),
		Red = Color3.fromRGB(235, 70, 70),
		Blue = Color3.fromRGB(60, 150, 245),
		Grey = Color3.fromRGB(150, 155, 165),
		Panel = Color3.fromRGB(255, 244, 222),
		PanelHeader = Color3.fromRGB(255, 170, 60),
		Backdrop = Color3.fromRGB(0, 0, 0),
		Text = Color3.fromRGB(255, 255, 255),
		TextDark = Color3.fromRGB(45, 35, 30),
		Outline = Color3.fromRGB(35, 25, 30),
		TabActive = Color3.fromRGB(255, 205, 50),
		TabInactive = Color3.fromRGB(190, 175, 160),
	},
	Fonts = {
		Title = Enum.Font.FredokaOne,
		Body = Enum.Font.GothamBold,
		Button = Enum.Font.FredokaOne,
	},
	Corner = UDim.new(0, 14),
	SmallCorner = UDim.new(0, 8),
	Outline = { Thickness = 3, TextThickness = 2 },
	Padding = UDim.new(0, 10),
	Sizes = {
		Button = UDim2.fromOffset(180, 56),
		Dot = UDim2.fromOffset(16, 16),
		Tab = UDim2.fromOffset(130, 44),
		Panel = UDim2.fromScale(0.55, 0.65),
		PanelMin = Vector2.new(360, 280),
		PanelMax = Vector2.new(900, 640),
		Popup = UDim2.fromOffset(380, 220),
		Header = 52, -- px
		CloseButton = 44, -- px
	},
	Backdrop = { Transparency = 0.45, FadeTime = 0.2 },
	Popup = { DisplayOrder = 50 },
	Panel = { DisplayOrder = 20 },
	-- Sound names in Config.Sounds.
	Sounds = { Click = "UiClick", Open = "UiOpen", Close = "UiClose" },
}
