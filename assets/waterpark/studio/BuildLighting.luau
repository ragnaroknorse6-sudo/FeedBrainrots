--!strict
-- The waterpark's light set-up. Run once in Studio's command bar, in Edit. Grass is in BuildExpansionTerrain.
local Lighting = game:GetService("Lighting")
Lighting.LightingStyle = Enum.LightingStyle.Realistic
Lighting.PrioritizeLightingQuality = true
Lighting.GlobalShadows = true
Lighting.ShadowSoftness = 0.18
Lighting.Brightness = 2.9
Lighting.ClockTime = 15.1
Lighting.GeographicLatitude = 28
Lighting.ExposureCompensation = 0
Lighting.Ambient = Color3.fromRGB(44, 54, 74)
Lighting.OutdoorAmbient = Color3.fromRGB(92, 110, 138)
Lighting.EnvironmentDiffuseScale = 0.8
Lighting.EnvironmentSpecularScale = 1

local function effect(class: string, set: { [string]: any })
	local item: any = Lighting:FindFirstChildOfClass(class) or Instance.new(class)
	for key, value in set do
		item[key] = value
	end
	item.Parent = Lighting
end
effect("Atmosphere", {
	Density = 0.24,
	Offset = 0.15,
	Haze = 0.3,
	Glare = 0.25,
	Color = Color3.fromRGB(178, 214, 245),
	Decay = Color3.fromRGB(100, 160, 225),
})
effect("BloomEffect", { Intensity = 0.4, Size = 24, Threshold = 1.8 })
effect("SunRaysEffect", { Intensity = 0.07, Spread = 0.6 })
effect(
	"ColorCorrectionEffect",
	{ Contrast = 0.12, Saturation = 0.14, TintColor = Color3.fromRGB(255, 250, 240) }
)
effect("ColorGradingEffect", { TonemapperPreset = Enum.TonemapperPreset.Default })
