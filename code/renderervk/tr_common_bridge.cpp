/*
===========================================================================
Copyright (C) 1999-2005 Id Software, Inc.

This file is part of Quake III Arena source code.

Quake III Arena source code is free software; you can redistribute it
and/or modify it under the terms of the GNU General Public License as
published by the Free Software Foundation; either version 2 of the License,
or (at your option) any later version.

Quake III Arena source code is distributed in the hope that it will be
useful, but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU General Public License for more details.

You should have received a copy of the GNU General Public License
along with Quake III Arena source code; if not, write to the Free Software
Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA  02110-1301  USA
===========================================================================
*/
// tr_common_bridge.cpp
//
// code/renderercommon (font rasteriser, image loaders, noise) is shared by
// every renderer module and is written against tr_common.h, whose image_t is
// the OpenGL one. The Vulkan renderer keeps its own image type (vk_image_s in
// tr_image.h), so this file is the only place where both worlds meet: it
// provides the tr_common.h entry points the shared sources call and forwards
// them to the Vulkan implementations. Images cross the boundary as opaque
// pointers and are never dereferenced through the OpenGL layout.

#include "../renderercommon/tr_common.h"

// Vulkan side, declared by hand because the Vulkan headers define another
// image_t typedef and cannot be included together with tr_common.h.
struct vk_image_s;

vk_image_s* R_CreateImage( const char *name, unsigned char* pic, uint32_t width, uint32_t height,
		uint32_t mipmap, uint32_t allowPicmip, int glWrapClampMode );
qhandle_t R_RegisterShaderFromImage( const char *name, int lightmapIndex, vk_image_s *image, qboolean mipRawImage );
void R_IssueRenderCommands( qboolean runPerformanceCounters );

// same values the Vulkan sampler code keys on (vk_image.h)
#define VK_BRIDGE_WRAP_REPEAT	0x2901
#define VK_BRIDGE_WRAP_CLAMP	0x2900


image_t *R_CreateImage( const char *name, byte *pic, int width, int height,
		imgType_t type, int flags, int internalFormat )
{
	const uint32_t mipmap = ( flags & IMGFLAG_MIPMAP ) ? 1u : 0u;
	const uint32_t allowPicmip = ( flags & IMGFLAG_PICMIP ) ? 1u : 0u;
	const int wrap = ( flags & IMGFLAG_CLAMPTOEDGE ) ? VK_BRIDGE_WRAP_CLAMP : VK_BRIDGE_WRAP_REPEAT;

	return reinterpret_cast<image_t *>(
		R_CreateImage( name, pic, (uint32_t)width, (uint32_t)height, mipmap, allowPicmip, wrap ) );
}


qhandle_t RE_RegisterShaderFromImage( const char *name, int lightmapIndex, image_t *image, qboolean mipRawImage )
{
	return R_RegisterShaderFromImage( name, lightmapIndex, reinterpret_cast<vk_image_s *>( image ), mipRawImage );
}


void R_IssuePendingRenderCommands( void )
{
	R_IssueRenderCommands( qfalse );
}
