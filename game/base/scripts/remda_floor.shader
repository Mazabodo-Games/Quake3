//textures/remda_floor/etsgravel
//{
//	q3map_shadeangle 170
//
//	{
//		map $lightmap
//		rgbGen identity
//	}
//
//	{
//		map textures/remda_floor/etsgravel.jpg
//		tcMod scale 0.0625 0.0625
//		blendFunc filter
//	}
//}
//

textures/remda_floor/etsgravel_np
{
	q3map_nonplanar
	q3map_shadeAngle 179

	{
		map $lightmap
		rgbGen identity
	}

	{
		map textures/remda_floor/etsgravel_256.jpg
		blendFunc filter
	}
}

textures/asetest
{
	q3map_forcemeta

	{
		map $lightmap
		rgbGen identity
	}

	{
		map textures/remda_floor/etsgravel_256.jpg
		blendFunc filter
	}
}
