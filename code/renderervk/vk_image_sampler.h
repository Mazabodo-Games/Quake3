#ifndef IMAGE_SAMPLER_H_
#define IMAGE_SAMPLER_H_

void vk_free_sampler(void);
VkSampler vk_find_sampler( VkBool32 isMipmap, VkBool32 isRepeatTexture );

// Re-points every mipmapped image at the sampler matching the current r_textureMode.
void vk_update_texture_mode(void);

#endif
