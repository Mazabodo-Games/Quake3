#ifndef VK_FRAME_H_
#define VK_FRAME_H_

void vk_begin_frame(void);
void vk_end_frame(void);
// Ends a frame that vk_begin_frame started and an error kept vk_end_frame from finishing.
void vk_abort_frame(void);

// the parts of vk_createFrameBuffers / vk_destroyFrameBuffers that depend on the swapchain
void vk_createSwapChainFrameBuffers(uint32_t w, uint32_t h);
void vk_destroySwapChainFrameBuffers(void);


void vk_createFrameBuffers(uint32_t w, uint32_t h);
void vk_destroyFrameBuffers(void);

void vk_createSwapChain(VkDevice device, VkSurfaceKHR surface, VkSurfaceFormatKHR surface_format);

void vk_create_sync_primitives(void);
void vk_destroy_sync_primitives(void);

#endif
