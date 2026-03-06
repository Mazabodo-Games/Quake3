textures/mega/sewers_terrain
{
	q3map_forcemeta

	{
		map $lightmap
		rgbGen identity
	}

	{
		map models/mega/sewers_terrain.png
		blendFunc filter
	}

	//{
	//	map models/mega/sewers_terrain_detail
	//	blendFunc filter
	//	tcMod scale 2 2
	//}
}

textures/mega/mostar1_ground1
{
	surfaceparm trans
	sort sky

	{
		map textures/mega/mostar1_ground1.jpg
		rgbGen identity
		alphaGen identity
		blendFunc blend
	}
}

textures/mega/mostar1_ground2
{
	surfaceparm trans
	sort sky

	{
		map textures/mega/mostar1_ground2.jpg
		rgbGen identity
		alphaGen identity
		blendFunc blend
	}
}

textures/mega/sewers_generic
{
	//q3map_nonPlanar

	{
		map $lightmap
	}

	{
		map textures/mega/sewers_generic.png
		blendFunc filter
	}

	{
		map textures/natural_floor/grass_quarter_detail.png
		blendFunc filter
		tcMod scale 32 32
	}
}
