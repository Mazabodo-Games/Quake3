#ifndef VK_SWAPCHAIN_H_
#define VK_SWAPCHAIN_H_

#include "VKimpl.h"

// qfalse when there is nothing to present to right now (minimised window, pending restart)
qboolean vk_recreateSwapChain(void);
void vk_createSwapChain(VkDevice device, VkSurfaceKHR surface, VkSurfaceFormatKHR surface_format);


#endif
