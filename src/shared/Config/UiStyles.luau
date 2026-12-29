--!strict
-- The looks a player can choose for the whole UI (UI/UiStyle, the "UI style"
-- window). Every piece is built in the Classic colours; a style says what each
-- role becomes (Math/UiPaint). Drafts: assets/ui/{bento,stall,brainphone,
-- obliterated,godmode}/drafts.

export type Accents = {
	Red: Color3,
	Orange: Color3,
	Gold: Color3,
	Green: Color3,
	Teal: Color3,
	Blue: Color3,
	Indigo: Color3,
	Purple: Color3,
	Pink: Color3,
}

export type Look = {
	-- Behind things, from darkest use to lightest: tracks and fields, windows,
	-- cards in windows, switched off things.
	deep: Color3,
	panel: Color3,
	soft: Color3,
	muted: Color3,
	accents: Accents,
	light: Color3, -- text on dark pieces
	ink: Color3, -- text on light pieces
	edge: Color3, -- round light text
	lightFrom: number?, -- instead of Roles.LightFrom, for styles with thin text edges
	edgeFactor: number, -- of the text edge's own thickness
	titleFont: Enum.Font,
	bodyFont: Enum.Font,
	titleGradient: ColorSequence?, -- big light text
	corner: number, -- factor on corners in px
	cornerMax: number, -- px
	pill: number?, -- px corner of the round-ended buttons; nil keeps them round
	-- Borders: "none", "solid" or "gradient".
	border: string,
	borderColor: Color3,
	borderGradient: ColorSequence?,
	borderFactor: number,
	bevel: boolean, -- the glint inside a border
	windowBorder: number, -- px
	windowSide: Color3, -- the solid side under a window
	glow: Color3?, -- round windows
	texture: Color3,
	textureTransparency: number,
	icons: number, -- factor on the size of icons
	hud: number?, -- factor on the size of the whole HUD; not on phones
	decor: string?, -- UI/StyleDecor
}

export type Style = {
	id: string,
	name: string,
	blurb: string,
	scene: Color3, -- shows until its picture has loaded
	-- Real screenshots of the main menu in this style (assets/ui/styles). Take
	-- new ones when the menu or the style changes.
	shots: { laptop: number, phone: number },
	look: Look?, -- nil: as built
}

local function rgb(hex: number): Color3
	return Color3.fromRGB(hex // 65536, hex // 256 % 256, hex % 256)
end

local GOLD = ColorSequence.new({
	ColorSequenceKeypoint.new(0, rgb(0xFFFBD0)),
	ColorSequenceKeypoint.new(0.4, rgb(0xFFD83A)),
	ColorSequenceKeypoint.new(0.62, rgb(0xFF9D00)),
	ColorSequenceKeypoint.new(1, rgb(0xFFE25A)),
})
local GOLD_TEXT = ColorSequence.new({
	ColorSequenceKeypoint.new(0, rgb(0xFFFFFF)),
	ColorSequenceKeypoint.new(0.45, rgb(0xFFE670)),
	ColorSequenceKeypoint.new(1, rgb(0xFFB21A)),
})
local RAINBOW = ColorSequence.new({
	ColorSequenceKeypoint.new(0, rgb(0xFFD23A)),
	ColorSequenceKeypoint.new(0.25, rgb(0xFF6FC8)),
	ColorSequenceKeypoint.new(0.5, rgb(0x6FD8FF)),
	ColorSequenceKeypoint.new(0.75, rgb(0x7DFF8C)),
	ColorSequenceKeypoint.new(1, rgb(0xFFD23A)),
})

local LOUD: Accents = {
	Red = rgb(0xEB3527),
	Orange = rgb(0xFF7A14),
	Gold = rgb(0xE09400),
	Green = rgb(0x22B53F),
	Teal = rgb(0x0FB3B0),
	Blue = rgb(0x2383F2),
	Indigo = rgb(0x6A4DF5),
	Purple = rgb(0xA03CFF),
	Pink = rgb(0xF03CA8),
}

local OBLITERATED: Look = {
	deep = rgb(0x1C0531),
	panel = rgb(0x2C0B49),
	soft = rgb(0x4F1C78),
	muted = rgb(0x6F5488),
	accents = LOUD,
	light = rgb(0xFFF7DF),
	ink = rgb(0x3B1400),
	edge = rgb(0x3B1400),
	edgeFactor = 1.25,
	titleFont = Enum.Font.LuckiestGuy,
	bodyFont = Enum.Font.LuckiestGuy,
	titleGradient = GOLD_TEXT,
	corner = 1,
	cornerMax = 26,
	border = "gradient",
	borderColor = rgb(0xFFC21A),
	borderGradient = GOLD,
	borderFactor = 1.3,
	bevel = false,
	windowBorder = 6,
	windowSide = rgb(0xA85A00),
	glow = rgb(0xFFB800),
	texture = rgb(0xFFC21A),
	textureTransparency = 0.93,
	icons = 1.25,
	hud = 1.12,
	decor = "Gold",
}

local GOD = table.clone(OBLITERATED)
GOD.panel = rgb(0x35105C)
GOD.soft = rgb(0x5E2390)
GOD.borderFactor = 1.4
GOD.windowBorder = 7
GOD.glow = rgb(0xFF9DE0)
GOD.icons = 1.32
GOD.hud = 1.2
GOD.decor = "God"

local STYLES: { Style } = {
	{
		id = "GodMode",
		name = "God Mode",
		blurb = "Rainbow gold. Everything huge.",
		scene = rgb(0x8A2BE0),
		shots = { laptop = 139495890628536, phone = 127207185141676 },
		look = GOD,
	},
	{
		id = "Obliterated",
		name = "Obliterated",
		blurb = "Solid gold, glow and giant icons.",
		scene = rgb(0x4A1378),
		shots = { laptop = 116340006374342, phone = 102287097042935 },
		look = OBLITERATED,
	},
	{
		id = "BrainrotPhone",
		name = "Brainrot Phone",
		blurb = "Every window is an app on a toy phone.",
		scene = rgb(0xFFD34D),
		shots = { laptop = 125495811874594, phone = 79408875919083 },
		look = {
			deep = rgb(0xD9DFE9),
			panel = rgb(0xFFFFFF),
			soft = rgb(0xEEF1F6),
			muted = rgb(0x667085),
			accents = {
				Red = rgb(0xD9342B),
				Orange = rgb(0xD9660F),
				Gold = rgb(0xFFC933),
				Green = rgb(0x1F8A45),
				Teal = rgb(0x0F8A7F),
				Blue = rgb(0x1F6FD6),
				Indigo = rgb(0x5552D8),
				Purple = rgb(0x8446CF),
				Pink = rgb(0xC2397A),
			},
			light = rgb(0xFFFFFF),
			ink = rgb(0x1D2433),
			edge = rgb(0x1D2433),
			lightFrom = 0.55,
			edgeFactor = 0.7,
			titleFont = Enum.Font.BuilderSansExtraBold,
			bodyFont = Enum.Font.BuilderSansBold,
			corner = 1.15,
			cornerMax = 32,
			pill = 14,
			border = "none",
			borderColor = rgb(0x13A89A),
			borderFactor = 1,
			bevel = false,
			windowBorder = 11,
			windowSide = rgb(0x0B6F66),
			texture = rgb(0x1D2433),
			textureTransparency = 1,
			icons = 1,
			decor = "Phone",
		},
	},
	{
		id = "MarketStall",
		name = "Market Stall",
		blurb = "Striped awnings over a studded board.",
		scene = rgb(0x6EC2E8),
		shots = { laptop = 121960324413107, phone = 119491882448533 },
		look = {
			deep = rgb(0x10202F),
			panel = rgb(0x20466B),
			soft = rgb(0x2D5C8A),
			muted = rgb(0x4B6379),
			accents = {
				Red = rgb(0xE0382C),
				Orange = rgb(0xE67A12),
				Gold = rgb(0xE8A300),
				Green = rgb(0x2FA43A),
				Teal = rgb(0x16959A),
				Blue = rgb(0x2187D8),
				Indigo = rgb(0x4A5FD9),
				Purple = rgb(0x8A4FD0),
				Pink = rgb(0xC93A78),
			},
			light = rgb(0xFFFFFF),
			ink = rgb(0x10202F),
			edge = rgb(0x10202F),
			edgeFactor = 1.3,
			titleFont = Enum.Font.FredokaOne,
			bodyFont = Enum.Font.FredokaOne,
			corner = 0.55,
			cornerMax = 14,
			pill = 10,
			border = "solid",
			borderColor = rgb(0x10202F),
			borderFactor = 1.35,
			bevel = false,
			windowBorder = 4,
			windowSide = rgb(0x0B1824),
			texture = rgb(0x6FA6D6),
			textureTransparency = 0.8,
			icons = 1.08,
			decor = "Stall",
		},
	},
	{
		id = "LunchTray",
		name = "Lunch Tray",
		blurb = "Calm cream trays and food colours.",
		scene = rgb(0x9BC4B0),
		shots = { laptop = 105488061377467, phone = 73722070131052 },
		look = {
			deep = rgb(0xDDD1BB),
			panel = rgb(0xFBF6EC),
			soft = rgb(0xECE3D2),
			muted = rgb(0x7A6C5C),
			accents = {
				Red = rgb(0xCB3A24),
				Orange = rgb(0xCF6414),
				Gold = rgb(0xFFC233),
				Green = rgb(0x2F7F41),
				Teal = rgb(0x1D7F7C),
				Blue = rgb(0x1F73B0),
				Indigo = rgb(0x4F5BB5),
				Purple = rgb(0x7D4AA8),
				Pink = rgb(0xB83468),
			},
			light = rgb(0xFFFFFF),
			ink = rgb(0x2B2320),
			edge = rgb(0x2B2320),
			lightFrom = 0.55,
			edgeFactor = 0.6,
			titleFont = Enum.Font.BuilderSansExtraBold,
			bodyFont = Enum.Font.BuilderSansBold,
			corner = 0.62,
			cornerMax = 16,
			pill = 10,
			border = "none",
			borderColor = rgb(0xCFC3AD),
			borderFactor = 1,
			bevel = false,
			windowBorder = 0,
			windowSide = rgb(0xCFC3AD),
			texture = rgb(0xCFC3AD),
			textureTransparency = 1,
			icons = 1,
		},
	},
	{
		id = "Classic",
		name = "Classic",
		blurb = "The violet look you know.",
		scene = rgb(0x5C5CE2),
		shots = { laptop = 109902566014311, phone = 102247016979732 },
	},
}

return {
	Default = "GodMode", -- what new players, and players who never chose, see
	Key = "uiStyle", -- the saved setting
	Menu = "UiStyle", -- opens the window (UI/Menu)
	List = STYLES,
	Rainbow = RAINBOW,

	-- ScreenGuis left as they are: tools, aiming, effects and pictures.
	Skip = {
		"DebugPanel",
		"Freecam",
		"Burst",
		"Pointer",
		"Crosshair",
		"DrawHud",
		"ChargeHud",
		"HypeGlow",
		"HypeSplash",
		"PopReveal",
		"MutationReveal",
		"PhotoCardHud",
	},
	FixedAttribute = "StyleFixed", -- a piece, with all in it, that no style touches
	FrameSeconds = 0.006, -- a frame's time for restyling, so a switch never freezes
	TitleFrom = 22, -- px: text that grows to this or more uses the title font
	SideShade = 0.35, -- how much darker than a piece its solid side is
	NoGrowIn = "Tabs", -- icons in here keep their size: the row clips them
	Shades = { "Backdrop", "Shade" }, -- these darken the game in every style
	Ringed = "Badge", -- keeps a ring, to stand out on any colour
	PillShape = 1.3, -- wider than this times its height is a pill, not a circle
	WindowStroke = 3, -- px: borders this thick, on a piece with a side, are windows

	-- A border this yellow marks the chosen thing: it stays, in every style.
	Chosen = {
		Hue = Vector2.new(38, 58), -- degrees
		Saturation = 0.35,
		Value = 0.9,
	},

	-- Which role a Classic colour has (Math/UiPaint).
	Roles = {
		SurfaceHue = Vector2.new(225, 285), -- degrees
		SurfaceSaturation = Vector2.new(0.5, 0.64),
		SurfaceValue = 0.72,
		DeepValue = 0.4, -- below: a track or a field
		SoftValue = 0.54, -- from here: a card in a window
		MutedSaturation = 0.5,
		MutedValue = 0.85,
		GreySaturation = 0.2, -- less colour than this is left alone
		PastelValue = 0.8, -- light and pale is left alone too
		PastelSaturation = 0.5,
		FullValue = 0.88, -- of an accent as built; darker ones stay darker
		Shade = Vector2.new(0.78, 1.08), -- the most an accent gets darker or lighter
		LightFrom = 0.66, -- luminance from which a piece needs dark text
		PaleText = 0.35, -- text with less colour than this is plain text
		TextOnLight = 0.5, -- the most value of coloured text on a light piece
	},

	Decor = {
		AwningPieces = 18,
		AwningHeight = 14, -- px under the header
		AwningWhite = rgb(0xFFFFFF),
		MenuHeader = 44, -- px: the main menu has no header of its own; the stripes end above its tiles
		EarSize = UDim2.fromOffset(62, 44),
		EarTurn = 14, -- degrees
		HomeBar = UDim2.fromOffset(120, 5),
		RaySize = 3.2, -- of the window's height: past the screen's corners
		RayTransparency = 0.8,
		RayColor = rgb(0xFFD23A),
		RaySeconds = 48, -- a turn; slow on purpose, nothing here may flash
		BorderSeconds = 9,
		StarSize = 54,
		StarSeconds = 2.4,
		StarSwell = 1.14,
		GlowBlur = 44,
		GlowTransparency = 0.35,
	},

	Window = {
		Title = "UI STYLE",
		Size = UDim2.fromScale(0.76, 0.8),
		MaxSize = Vector2.new(1100, 740), -- px
		LaptopShape = 1920 / 1075, -- width / height of the screenshots
		PhoneShape = 1845 / 853,
		Gap = 10, -- px, round the picture
		Arrow = 40, -- px
		PhoneArrow = 36,
		Footer = 76, -- px
		PhoneFooter = 50,
		Corner = UDim.new(0, 12),
		Ring = 3, -- px round the picture; green for the style in use
		RingColor = Color3.fromRGB(24, 18, 40),
		Dot = 10, -- px
		DotGap = 7,
		DotFade = 0.65, -- transparency of the other pages' dots
		SlideSeconds = 0.28,
		PanDistance = 40, -- px of two-finger trackpad swipe that turns a page
		PanRest = 0.2, -- seconds without movement before the next swipe counts
		UseText = "USE THIS",
		OnText = "IN USE",
		MenuText = "UI STYLE",
		MenuIcon = "skin",
		MenuColor = "Pink",
		PickSeconds = 0.35, -- between choices
	},
}
