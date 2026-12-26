--!strict
-- Pictures of the real models. Made by assets/ui/pictures (render.js, anime.js)
-- and assets/ui/calm/big_sheet.js.

return {
	-- By icon name or item id (UI/Icon). An icon with no picture uses the sheets.
	Items = {
		pin = 112131617591962,
		chute = 85004414838281,
		glide = 120385843243279,
		blaster = 93677738562040,
		bow = 132951912137271,
		jet = 80899673769736,
		incubator = 70931754952496,
		bread = 80883121187681,
		taco = 72360547164920,
		sauce = 119839436651610,
		burger = 74811547629528,
		ice = 102398187514985,
		SkinBubbleBlasterChalk = 125772439116617,
		SkinBubbleBlasterMint = 96584803157509,
		SkinBubbleBlasterOcean = 78723047253045,
		SkinBubbleBlasterAmethyst = 127573131326848,
		SkinBubbleBlasterGilded = 94090922785457,
		SkinBubbleBlasterNebula = 128193190505615,
		SkinSkyBowChalk = 74383296459747,
		SkinSkyBowMint = 127339576457824,
		SkinSkyBowOcean = 86402465701418,
		SkinSkyBowAmethyst = 109292206442360,
		SkinSkyBowGilded = 75051032799983,
		SkinSkyBowNebula = 103345498284893,
	} :: { [string]: number },

	-- By modelName (Config.Creatures). One with no picture shows its 3D model.
	Creatures = {
		SneakeroToastini = 114817224446853,
		PagodaPanda = 97048181983998,
		CanoeGondolier = 92226960319248,
		RhinoConductor = 86647346610712,
		QueenBee = 99061662272048,
		LighthouseSeahorse = 106948526147218,
		BuffaloLocomotive = 138385312377826,
		CarouselHorse = 125157124271675,
		StarButterfly = 117704197574469,
		SunMoonKing = 85342462710343,
	} :: { [string]: number },

	-- Icons with no model, sharp enough for the shops.
	BigSheet = {
		Image = 127013320090360,
		Cell = 256,
		Columns = 4,
		Names = {
			"cash",
			"gem",
			"speed",
			"trail",
			"skin",
			"lock",
			"boost",
			"star",
			"luckytaco",
			"hand",
			"shield",
			"gift",
			"spin",
			"paw",
			"heart",
			"tear",
		},
	},
}
