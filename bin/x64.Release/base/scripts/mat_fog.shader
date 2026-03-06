textures/fog/dark_thin
{
	surfaceparm trans
	surfaceparm nonsolid
	surfaceparm nodrop
	cull disable
	qer_trans 0.5

	surfaceparm fog
	fogparms ( 0 0 0 ) 1400

	{
		map $lightmap
		blendFunc add
		rgbGen const ( 0.0 0.0 0.0 )
	}

	//{
	//	map $lightmap
	//	blendFunc filter
	//	//rgbGen const ( 0.2 0.5 0.7 )
	//	//alphaGen const 0.25
	//}
}
