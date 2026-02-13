models/weapons/glock
{
	{
		map models/weapons/glock.png
		rgbGen lightingDiffuse
	}
}

models/weapons/glockmag
{
	{
		map models/weapons/glockmag.png
		rgbGen lightingDiffuse
	}
}

models/weapons/glockattachment
{
	{
		map models/weapons/glockattachment.png
		rgbGen lightingDiffuse
	}
}

models/weapons/dotsight
{
	sort nearest

	{
		map models/weapons/dotsight.png
		blendFunc add
		rgbGen identity
	}
	//{
	//	map models/weapons/dotsight_env.png
	//	blendFunc add
	//	rgbGen identity
	//	tcGen environment
	//}
}

models/weapons/dotsight_beam
{
	sort nearest
	renderMask 1 // the game code will toggle the beam

	{
		map textures/sfx/horizontalsmoke.png
		blendFunc add
		rgbGen const ( 1 0 0 )

		tcMod scroll 0.1 0
	}
}
