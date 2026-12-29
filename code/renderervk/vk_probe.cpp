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
// vk_probe.cpp -- checks that Vulkan can be used at all, before the renderer is handed to the client

#include "VKimpl.h"
#include "ref_import.h"

#ifdef _WIN32
    #include "../SDL2/include/SDL.h"
#else
    #include <SDL2/SDL.h>
#endif

#if defined(_WIN32)
#define VK_PROBE_LIBRARY "vulkan-1.dll"
#elif defined(__APPLE__)
#define VK_PROBE_LIBRARY "libvulkan.1.dylib"
#else
#define VK_PROBE_LIBRARY "libvulkan.so.1"
#endif

/*
=================
vk_probe

Everything after GetRefAPI reports failure with a fatal error, which would leave a
player without Vulkan support in front of an error box. This check runs inside GetRefAPI
instead: when it fails GetRefAPI returns NULL and the client loads its fallback renderer.

It creates a bare instance (no window, no extensions) and counts the physical devices.
Missing swapchain support and similar problems are still found later, in vk_initialize.
=================
*/
qboolean vk_probe( void )
{
	void *lib;
	PFN_vkGetInstanceProcAddr getInstanceProcAddr;
	PFN_vkCreateInstance createInstance;
	PFN_vkDestroyInstance destroyInstance;
	PFN_vkEnumeratePhysicalDevices enumeratePhysicalDevices;
	VkApplicationInfo appInfo;
	VkInstanceCreateInfo instanceInfo;
	VkInstance instance = VK_NULL_HANDLE;
	uint32_t deviceCount = 0;
	qboolean usable = qfalse;

	// lets the fallback of the client be tried on a machine where Vulkan works
	if ( ri.Cvar_VariableIntegerValue( "r_vulkanSimulateMissing" ) )
	{
		ri.Printf( PRINT_ALL, "Vulkan probe: r_vulkanSimulateMissing is set\n" );
		return qfalse;
	}

	lib = SDL_LoadObject( VK_PROBE_LIBRARY );
	if ( lib == NULL )
	{
		ri.Printf( PRINT_ALL, "Vulkan probe: cannot load %s: %s\n", VK_PROBE_LIBRARY, SDL_GetError() );
		return qfalse;
	}

	getInstanceProcAddr = (PFN_vkGetInstanceProcAddr) SDL_LoadFunction( lib, "vkGetInstanceProcAddr" );
	if ( getInstanceProcAddr == NULL )
	{
		ri.Printf( PRINT_ALL, "Vulkan probe: %s has no vkGetInstanceProcAddr\n", VK_PROBE_LIBRARY );
		SDL_UnloadObject( lib );
		return qfalse;
	}

	createInstance = (PFN_vkCreateInstance) getInstanceProcAddr( VK_NULL_HANDLE, "vkCreateInstance" );

	memset( &appInfo, 0, sizeof( appInfo ) );
	appInfo.sType = VK_STRUCTURE_TYPE_APPLICATION_INFO;
	appInfo.pApplicationName = "renderer probe";
	appInfo.apiVersion = VK_MAKE_VERSION( 1, 0, 0 );

	memset( &instanceInfo, 0, sizeof( instanceInfo ) );
	instanceInfo.sType = VK_STRUCTURE_TYPE_INSTANCE_CREATE_INFO;
	instanceInfo.pApplicationInfo = &appInfo;

	if ( createInstance == NULL || createInstance( &instanceInfo, NULL, &instance ) != VK_SUCCESS )
	{
		ri.Printf( PRINT_ALL, "Vulkan probe: cannot create an instance (no Vulkan driver installed?)\n" );
		SDL_UnloadObject( lib );
		return qfalse;
	}

	destroyInstance = (PFN_vkDestroyInstance) getInstanceProcAddr( instance, "vkDestroyInstance" );
	enumeratePhysicalDevices = (PFN_vkEnumeratePhysicalDevices) getInstanceProcAddr( instance, "vkEnumeratePhysicalDevices" );

	if ( enumeratePhysicalDevices != NULL
		&& enumeratePhysicalDevices( instance, &deviceCount, NULL ) >= VK_SUCCESS
		&& deviceCount > 0 )
	{
		usable = qtrue;
	}
	else
	{
		ri.Printf( PRINT_ALL, "Vulkan probe: no physical device supports Vulkan\n" );
	}

	if ( destroyInstance != NULL )
	{
		destroyInstance( instance, NULL );
	}

	SDL_UnloadObject( lib );

	return usable;
}
