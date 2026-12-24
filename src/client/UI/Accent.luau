--!strict
-- The bright colours that tell things apart (Config.UiTheme.Accents).

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local THEME = require(ReplicatedStorage.Shared.Config).UiTheme

local Accent = {}

function Accent.of(name: string?): Color3
	return THEME.Accents[name or THEME.DefaultAccent] or THEME.Accents[THEME.DefaultAccent]
end

-- Goes round the colours: neighbours always differ.
function Accent.at(index: number): Color3
	return Accent.of(THEME.AccentOrder[(index - 1) % #THEME.AccentOrder + 1])
end

-- Softer, for big cards with text on them.
function Accent.card(index: number): Color3
	return Accent.at(index):Lerp(THEME.Colors.Panel, THEME.AccentCardFade)
end

return Accent
