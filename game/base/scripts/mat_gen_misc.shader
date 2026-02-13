textures/gen_misc/metal1_grate
{
	surfaceparm trans
	surfaceparm metalsteps
	nopicmip

	{
		map textures/gen_misc/metal1_grate.png
		alphaFunc GE128
	}

	{
		map $lightmap
		blendFunc filter
	}
}

textures/gen_misc/metal1_grate2
{
	surfaceparm trans
	surfaceparm metalsteps
	nopicmip

	{
		map textures/gen_misc/metal1_grate2.png
		alphaFunc GE128
	}

	{
		map $lightmap
		blendFunc filter
	}
}

textures/gen_misc/metal1_grate2_64
{
	surfaceparm trans
	surfaceparm metalsteps
	nopicmip

	{
		map textures/gen_misc/metal1_grate2_64.png
		alphaFunc GE128
	}

	{
		map $lightmap
		blendFunc filter
	}
}

textures/gen_misc/metal1_grate2_shadow
{
	surfaceparm trans
	surfaceparm nolightmap
	surfaceparm nonsolid

	{
		map textures/gen_misc/metal1_grate2_shadow.png
		blendFunc blend
	}
}

textures/gen_misc/metal1_grate3
{
	surfaceparm trans
	surfaceparm metalsteps
	nopicmip

	{
		map textures/gen_misc/metal1_grate3.png
		alphaFunc GE128
	}

	{
		map $lightmap
		blendFunc filter
	}
}

textures/gen_misc/metal1_grate3_shadow
{
	surfaceparm trans
	surfaceparm nolightmap
	surfaceparm nonsolid

	{
		map textures/gen_misc/metal1_grate3_shadow.png
		blendFunc blend
	}
}

textures/gen_misc/mirror1
{
	qer_editorimage textures/urban_misc/glass1c.png
	
	surfaceparm trans
	surfaceparm nolightmap
	surfaceparm glass
	portal

	{
		map textures/urban_misc/glass1c.png
		blendFunc filter
		depthWrite
	}
}

models/props/bird_lasta
{
	surfaceparm nolightmap
	cull twoSided

	{
		map models/props/bird_lasta.png
		alphaFunc GE128
		rgbGen lightingDiffuse
	}
}

models/props/airplane
{
	surfaceparm nolightmap
	sort sky

	{
		map models/props/airplane.png
		rgbGen const ( 0.7 0.7 0.7 )
	}
}

models/gibs/metal
{
	surfaceparm nolightmap

	{
		map textures/gen_misc/rust1a_128.png
		rgbGen lightingDiffuse
	}
}

textures/gen_misc/light1
{
	q3map_surfacelight 800
	q3map_lightsubdivide 256

	{
		map textures/gen_misc/light1.png
		rgbGen const ( 0.75 0.75 0.75 )
	}
}

textures/end
{
	surfaceparm trans
	surfaceparm nolightmap

	{
		map textures/end.png
		rgbGen identity
		blendFunc blend
	}
}

// Was supposed to be called tutorialsheet, but I made this on the very last day lmao
textures/trailersheet
{
	surfaceparm trans
	surfaceparm nolightmap

	{
		map textures/trailersheet.png
		rgbGen identity
		blendFunc blend
	}
}
