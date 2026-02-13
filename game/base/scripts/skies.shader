textures/skies/remdaskytest
{
	surfaceparm noimpact
	surfaceparm nolightmap
	surfaceparm sky

	qer_editorimage textures/skies/remdasky_blue.tga
	
	q3map_lightsubdivide 256
	q3map_surfacelight 300

	// q3map2 extended sun
	// q3map_sunExt [r] [g] [b] [intensity] [yaw] [pitch] [deviation] [samples]
	q3map_sunExt 1 0.9 0.8 600 240 26 5 128

	// don't use a skybox, clouds are 1024 units above ground, don't use a foreskybox
	skyparms - 2048 -
	{	// blue background
		map textures/skies/remdasky_blue.tga
		depthWrite
	}
}

textures/skies/remdaskytest_dome
{
	surfaceparm noimpact
	surfaceparm nolightmap
	sort sky

	{ // atmosphere
		map textures/sky/atmosphere_noon.png
		rgbGen identity
		blendFunc blend
	}

	{ // clouds
		map textures/sky/atmosphere_noon_clouds.png
		rgbGen identity
		blendFunc blend
	}
}
