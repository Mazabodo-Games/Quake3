sprites/default
{
	cull none
	sort additive

	{
		map sprites/default_d.png
		blendFunc add
		rgbGen entity
		alphaGen entity
	}
}

sprites/explo1
{
	cull none
	sort additive

	{
		animMap 30 sprites/explo1/1.png sprites/explo1/2.png sprites/explo1/3.png sprites/explo1/4.png sprites/explo1/5.png sprites/explo1/6.png

		blendFunc add
	}	
}

sprites/explo2
{
	cull none
	sort additive

	{
		animMap 25 sprites/explo2/1.png sprites/explo2/2.png sprites/explo2/3.png sprites/explo2/4.png sprites/explo2/5.png sprites/explo2/6.png sprites/explo2/7.png sprites/explo2/8.png

		blendFunc add
	}	
}

sprites/explo3
{
	cull none
	sort additive

	{
		animMap 20 sprites/explo3/1.png sprites/explo3/2.png sprites/explo3/3.png sprites/explo3/4.png sprites/explo3/5.png sprites/explo3/6.png sprites/explo3/7.png sprites/explo3/8.png sprites/explo3/9.png sprites/explo3/10.png sprites/explo3/11.png sprites/explo3/12.png sprites/explo3/13.png

		blendFunc add
	}	
}

sprites/constexplo
{
	cull none
	sort additive

	{
		animMap 10 sprites/constexplo/1.png sprites/constexplo/2.png sprites/constexplo/3.png sprites/constexplo/4.png sprites/constexplo/5.png sprites/constexplo/6.png sprites/constexplo/7.png sprites/constexplo/8.png sprites/constexplo/9.png sprites/constexplo/10.png sprites/constexplo/11.png sprites/constexplo/12.png sprites/constexplo/13.png sprites/constexplo/14.png sprites/constexplo/15.png

		blendFunc add
	}	
}

sprites/smoke1
{
	cull none
	sort additive

	{
		animMap 10 sprites/smoke1/1.png sprites/smoke1/2.png sprites/smoke1/3.png sprites/smoke1/4.png sprites/smoke1/5.png sprites/smoke1/6.png sprites/smoke1/7.png sprites/smoke1/8.png sprites/smoke1/9.png sprites/smoke1/10.png sprites/smoke1/11.png sprites/smoke1/12.png sprites/smoke1/13.png sprites/smoke1/14.png sprites/smoke1/15.png sprites/smoke1/16.png sprites/smoke1/17.png sprites/smoke1/18.png sprites/smoke1/19.png sprites/smoke1/20.png sprites/smoke1/21.png sprites/smoke1/22.png sprites/smoke1/23.png sprites/smoke1/24.png sprites/smoke1/25.png

		blendFunc blend

		rgbGen entity
	}
}

sprites/muzzleflash1
{
	cull none
	sort additive

	{
		map sprites/muzzleflash1.png
		blendFunc blend
		rgbGen entity
		alphaGen entity
	}
}

sprites/staticsmoke1
{
	{
		map sprites/staticsmoke1.png
		blendFunc blend
		rgbGen entity
		alphaGen entity
	}
}

sprites/staticsmoke1a
{
	{
		map sprites/staticsmoke1a.png
		blendFunc blend
		rgbGen entity
		alphaGen entity
	}
}

sprites/staticsmoke1b
{
	{
		map sprites/staticsmoke1b.png
		blendFunc blend
		rgbGen entity
		alphaGen entity
	}
}

sprites/laserdot
{
	cull disable

	{
		map sprites/laserdot.png
		blendFunc add
		rgbGen identity
	}
}

sprites/blood_puff
{
	{
		map sprites/blood_puff.png
		blendFunc blend
		rgbGen entity
		alphaGen entity
	}
}

sprites/blood_puddle
{
	cull twoSided

	{
		map sprites/blood_puddle.png
		blendFunc blend
		rgbGen lightingDiffuse
		alphaGen entity
	}
}
