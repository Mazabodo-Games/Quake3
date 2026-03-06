textures/rural_backdrop/hill
{
	surfaceparm trans
	surfaceparm nomarks
	surfaceparm nolightmap

	{
		map textures/rural_backdrop/hill.png
		alphaFunc GE128
		rgbGen vertex
	}
}

textures/rural_misc/fence1
{
	{
		map textures/rural_misc/fence1.png
		alphaFunc GE128
	}

	{
		map $lightmap
		blendFunc filter
		depthFunc equal
	}
}
