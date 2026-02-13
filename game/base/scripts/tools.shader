// ------- RENDERING ------- //

// The same as NULL in GoldSRC or toolsnodraw in Source
textures/tools/nodraw
{
	qer_editorimage textures/tools/nodraw.png
	surfaceparm nodraw
	surfaceparm nomarks
	surfaceparm nolightmap
}

// Blocks light, but is non-solid in-game etc.
textures/tools/blocklight
{
	qer_editorimage textures/tools/blocklight.png
	qer_trans 0.40
	surfaceparm nodraw
	surfaceparm nonsolid
	surfaceparm nomarks
	surfaceparm nolightmap
	qer_nocarve
}

// Used to texture trigger_* entities
textures/tools/trigger
{
	qer_editorimage textures/tools/trigger.png
	qer_trans 0.40
	qer_nocarve
	surfaceparm nodraw
	surfaceparm nolightmap
	surfaceparm nomarks
}

// ------- MIRRORS/PORTALS/MONITORS/RTs ------- //

textures/tools/mirror1
{
	qer_editorimage textures/tools/mirror.png
	surfaceparm nolightmap
	portal
	{
		map textures/mirrors/mirror1.png
		blendfunc GL_ONE GL_ONE_MINUS_SRC_ALPHA
		depthWrite
	}
}

textures/tools/mirror2
{
	qer_editorimage textures/tools/mirror.png
	surfaceparm nolightmap
	portal
	{
		map textures/mirrors/mirror1.png
		blendfunc GL_ONE GL_ONE_MINUS_SRC_ALPHA
		depthWrite
	}
    {
        map textures/mirrors/mirror2.png
	    blendFunc GL_ZERO GL_ONE_MINUS_SRC_COLOR
    }
}

textures/tools/portal
{
	qer_editorimage textures/tools/portal.png
	surfaceparm nolightmap
	portal
	{
		map textures/mirrors/mirror1.png
		tcMod turb 0 0.25 0 0.05
		blendfunc GL_ONE GL_ONE_MINUS_SRC_ALPHA
		depthWrite
	}
}

// ------- VIS ------- //

// Hints the compiler where to generate visportals
textures/tools/hint
{
	qer_editorimage textures/tools/hint.png
	qer_nocarve
	qer_trans 0.40
	surfaceparm nodraw
	surfaceparm nonsolid
	surfaceparm nolightmap
	surfaceparm structural
	surfaceparm trans
	surfaceparm noimpact
}

// Is skipped entirely by the compiler
textures/tools/skip
{
	qer_editorimage textures/tools/skip.png
	qer_nocarve
	qer_trans 0.40
	surfaceparm nodraw
	surfaceparm nonsolid
	surfaceparm nolightmap
	surfaceparm structural
	surfaceparm trans
}

// Very delicate lil thing
textures/tools/areaportal
{
	qer_editorimage textures/tools/areaportal.png
	qer_trans 0.40
	surfaceparm nodraw
	surfaceparm nonsolid
	surfaceparm nolightmap
	surfaceparm structural
	surfaceparm trans
	surfaceparm	nomarks
	surfaceparm areaportal
}

// ------- CLIPPING ------- //

// Clips everything
textures/tools/clip
{
	qer_editorimage textures/tools/clip.png
	qer_trans 0.40
	surfaceparm nodraw
	surfaceparm playerclip
}

// Clips players
textures/tools/playerclip
{
	qer_editorimage textures/tools/playerclip.png
	qer_trans 0.40
	surfaceparm nolightmap
	surfaceparm nomarks
	surfaceparm nodraw
	surfaceparm nonsolid
    surfaceparm playerclip
	surfaceparm noimpact
}

// Clips projectiles et al
textures/tools/missileclip
{
	qer_editorimage textures/tools/missileclip.png
	qer_trans 0.40
	surfaceparm nodamage
	surfaceparm nomarks
	surfaceparm nodraw
	surfaceparm nolightmap
	surfaceparm playerclip
}

// Clips solid traces from weapons
textures/tools/weapclip
{
	qer_editorimage textures/tools/weapclip.png
	qer_trans 0.40
	surfaceparm trans
	surfaceparm nomarks
	surfaceparm nodraw
	surfaceparm nolightmap
}

// ------- MISC ------- //

// Defines a centre point for solid ents
textures/tools/origin
{
	qer_editorimage textures/tools/origin.png
	qer_trans 0.40
	qer_nocarve
	surfaceparm nodraw
	surfaceparm nonsolid
	surfaceparm nolightmap
	surfaceparm origin
}

// Prevents fall damage
textures/tools/cushion
{
	qer_editorimage textures/tools/cushion.png
	qer_nocarve
	qer_trans 0.40
	surfaceparm nodraw
	surfaceparm nomarks
	surfaceparm nodamage
	surfaceparm nolightmap
	surfaceparm trans
}

// Slippery slidy surface
textures/tools/slick
{
	qer_editorimage textures/tools/slick.png
	qer_trans 0.50
	surfaceparm nodraw
	surfaceparm nomarks
	surfaceparm nolightmap
	surfaceparm trans
	surfaceparm slick
}
