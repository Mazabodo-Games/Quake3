models/characters/ragib/shirt
{
	{
		map models/characters/human/shirt1.png
		rgbGen lightingDiffuse
	}
}

models/characters/player/shirt
{
	{
		map models/characters/human/shirt2.png
		rgbGen lightingDiffuse
	}
}

models/characters/ragib/pants
{
	{
		map models/characters/human/pants1.png
		rgbGen lightingDiffuse
	}
}

models/characters/player/pants
{
	{
		map models/characters/human/pants2.png
		rgbGen lightingDiffuse
	}
}

models/characters/ragib/shoes
{
	{
		map models/characters/human/shoes1.png
		rgbGen lightingDiffuse
	}
}

models/characters/ragib/hands
{
	{
		map models/hands/hands_left.png
		rgbGen lightingDiffuse
	}
}

models/heads/head1
{
	{
		map models/characters/human/head1.png
		rgbGen lightingDiffuse
	}
}

models/heads/head2
{
	{
		map models/characters/human/head1.png
		rgbGen lightingDiffuse
	}
}

models/heads/head3
{
	{
		map models/characters/human/head1.png
		rgbGen lightingDiffuse
	}
}

models/heads/head1_dead
{
	{
		map models/characters/human/head1_dead.png
		rgbGen lightingDiffuse
	}
}

models/heads/head2_dead
{
	{
		map models/characters/human/head1_dead.png
		rgbGen lightingDiffuse
	}
}

models/heads/head3_dead
{
	{
		map models/characters/human/head1_dead.png
		rgbGen lightingDiffuse
	}
}

models/heads/eyes_green
{
	{
		map models/characters/human/eye_ball.png
		rgbGen lightingDiffuse
		//tcGen entityModulate
	}

	{
		map models/characters/human/eye_frame.png
		blendFunc blend
		rgbGen lightingDiffuse
	}
}

models/heads/hair1
{
	cull disabled

	{
		map models/characters/human/hair1.png
		blendFunc blend
		rgbGen lightingDiffuse
	}
}

models/characters/hat
{
	{
		map models/characters/human/hat.png
		rgbGen lightingDiffuse
	}
}

models/characters/cap
{
	{
		map models/characters/human/cap.png
		alphaFunc GE128
		rgbGen lightingDiffuse
	}
}

models/characters/sunglasses_frame
{
	{
		map textures/env/glowshell.png
		rgbGen const ( 0 0 0 )
	}
}

models/characters/sunglasses_glass
{
	{
		map textures/env/glowshell.png
		rgbGen const ( 0.24 0.23 0.2 )
		tcGen environment
		tcMod scale 0.4 0.4
	}
}
