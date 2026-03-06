textures/remda_dev/floor_256_normal
{
	//q3map_nonplanar
	//q3map_shadeAngle 79

	{
		map $lightmap
		rgbGen identity
	}

	{
		map textures/remda_dev/floor_dev_256.png
		blendFunc filter
	}
}

textures/remda_dev/ground_dev
{
	{
		map $lightmap
		rgbGen identity
	}

	{
		map textures/remda_dev/ground_dev_1024png.png
		blendFunc filter
		//tcMod scale 0.0625 0.0625
	}
}
