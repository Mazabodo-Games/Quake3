#ifndef IMAGE_LOADER_H_
#define IMAGE_LOADER_H_


/*
=============================================================

IMAGE LOADERS

Implemented once for every renderer in code/renderercommon
(tr_image_*.cpp); the Vulkan module links those sources instead of
carrying its own copies.

=============================================================
*/

void R_LoadBMP( const char *name, byte **pic, int *width, int *height );
void R_LoadJPG( const char *name, byte **pic, int *width, int *height );
void R_LoadPCX( const char *name, byte **pic, int *width, int *height );
void R_LoadPNG( const char *name, byte **pic, int *width, int *height );
void R_LoadTGA( const char *name, byte **pic, int *width, int *height );

void RE_SaveJPG( char * filename, int quality, int image_width, int image_height,
		byte *image_buffer, int padding );
size_t RE_SaveJPGToBuffer( byte *buffer, size_t bufSize, int quality,
		int image_width, int image_height, byte *image_buffer, int padding );

#endif
