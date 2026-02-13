textures/urban_misc/glass1_dirty
{
	surfaceparm glass
	surfaceparm trans
	surfaceparm detail
	qer_trans 0.5

	q3map_nonplanar
	q3map_shadeAngle 46

	{
		map textures/urban_misc/glass1c_dark.png
		blendFunc blend
		alphaGen const 0.6
	}
}

textures/urban_misc/glass1_dirty_lm
{
	surfaceparm glass
	surfaceparm trans
	surfaceparm detail
	qer_trans 0.5

	q3map_nonplanar
	q3map_shadeAngle 46

	{
		map textures/urban_misc/glass1c_dark.png
		blendFunc blend
		rgbGen const ( 0.5 0.8 1.0 )
		alphaGen const 0.6
	}
}

textures/urban_misc/glass1_dirty_alt
{
	surfaceparm glass
	surfaceparm trans
	qer_trans 0.5

	{
		map textures/urban_misc/glass1_dirty.png
		blendFunc blend
	}

	//{
	//	map textures/urban_misc/glassdirt.png
	//	alphaFunc GE128
	//}

	{
		map $lightmap
		blendFunc blend
		alphaGen const 0.5
	}
}

textures/urban_misc/glass1
{
	surfaceparm glass
	surfaceparm trans
	surfaceparm nolightmap
	cull disable

	tessSize 64

	{
		map textures/urban_misc/glass1.png
		blendFunc blend
		rgbGen vertex
		alphaGen const 0.3
	}

}

textures/urban_misc/glass1_dirty_gib
{
	surfaceparm glass
	sort underwater

	{
		map textures/urban_misc/glass1_dirty.png
		blendFunc blend
		rgbGen lightingDiffuse
		alphaGen entity
	}
}
