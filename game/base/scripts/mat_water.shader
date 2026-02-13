textures/water/mainwater
{
	surfaceparm trans
	surfaceparm water
	surfaceparm detail
	cull disable

	qer_trans 0.5

	tessSize 96
	deformVertexes wave 21 sin 1.5 1.5 0 .25

	{
		map textures/water/water1a.png
		blendFunc blend
		alphaGen const 0.4
		tcMod scroll 0.005 0.01
	}
	{
		map textures/water/water1a.png
		blendFunc blend
		alphaGen wave sin 0.35 0.15 0 0.0523
		tcMod scroll 0.01456 -0.00523
	}
	{
		map $lightmap
		blendFunc filter
		//rgbGen const ( 0.2 0.5 0.7 )
		//alphaGen const 0.25
	}
}

textures/water/mainwater_fog
{
	surfaceparm trans
	surfaceparm nolightmap
	surfaceparm nonsolid
	surfaceparm nodrop
	cull disable
	qer_trans 0.5

	surfaceparm fog
	fogparms ( 0.08 0.26 0.37 ) 800

	{
		map $lightmap
		blendFunc add
		rgbGen const ( 0.0 0.0 0.0 )
	}
}

textures/water/scrollwater1
{
	surfaceparm trans
	surfaceparm nonsolid
	surfaceparm nolightmaps
	q3map_nonPlanar
	q3map_shadeAngle 91
	cull disable

	{
		map textures/water/scrollwater1.png
		rgbGen vertex
		blendFunc blend
		tcMod scroll 0 2
	}
	//{
	//	map $lightmap
	//	blendFunc filter
	//	alphaGen const 1
	//}
}

textures/water/scrollwater2a
{
	surfaceparm trans
	surfaceparm nonsolid
	surfaceparm nolightmaps
	q3map_nonPlanar
	q3map_shadeAngle 91
	cull disable

	{
		map textures/water/scrollwater2a.png
		rgbGen vertex
		blendFunc blend
		tcMod scroll 0 2
	}
}
