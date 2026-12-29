# Vulkan renderer

`code/renderervk` is a Vulkan 1.0 renderer built as a renderer DLL
(`renderer_vulkan_x86_64.dll`). It is loaded through the same `GetRefAPI`
interface as `renderer_opengl2_x86_64.dll`, so both can sit next to the
executable and be switched with `cl_renderer`.

The sources come from vkQuake3 (GPL, licence headers kept) and were adapted to
this tree: C++17, this fork's `refexport_t`, IQM models with the same loader
as `renderergl2`, and the cvar defaults of `renderergl2`.

## Building

`misc/msvc2022/renderer_vulkan.vcxproj` builds the DLL on its own
(`renderer_vulkan.sln` in the same folder only wraps it).

    MSBuild misc\msvc2022\renderer_vulkan.sln /p:Configuration=Release /p:Platform=x64

Output: `build\renderer_vulkan\bin\x64.<Configuration>\renderer_vulkan_x86_64.dll`
(`build/` is git-ignored; pass `/p:VkBuildRoot=<dir>\` to build elsewhere).

Requirements: Visual Studio 2022 (toolset v143), Windows 10 SDK. No Vulkan SDK
is needed: the Vulkan headers are in `code/renderervk/vulkan`, the SPIR-V
shaders are compiled into `code/renderervk/shaders/Compiled/*.cpp`, and
`vulkan-1.dll` is loaded at run time.

### Adding the project to the game solution

1. Solution > Add > Existing Project > `misc/msvc2022/renderer_vulkan.vcxproj`.
2. Make the engine project depend on it (Project Dependencies) so it is built
   with the game. Nothing links against it.
3. Either copy the DLL next to the executable in a post-build step, or set
   `VkBuildRoot` / `OutDir` so it lands there. The engine looks for
   `renderer_vulkan_x86_64.dll` in the executable's folder, exactly as it does
   for `renderer_opengl2_x86_64.dll`.

Defines used by the project (already in the `.vcxproj`):
`_WIN32;WIN32;__WIN64__;_WINDOWS;_CRT_SECURE_NO_DEPRECATE;_CRT_SECURE_NO_WARNINGS;STANDALONE;USE_ICON;USE_INTERNAL_JPEG;USE_RENDERER_DLOPEN`
plus `_DEBUG` or `NDEBUG`. Language standard: C++17.
Include paths: `code/SDL2/include`, `code/jpeg-8c`, `code/bLib`, `code/renderervk`.

SDL2 is linked through an import library generated from
`misc/msvc2022/SDL2.def`, so the DLL uses the `SDL2.dll` that ships with the
game. A function used from SDL that is not yet listed in that file has to be
added to it.

When a source file is added to `code/renderervk` it has to be added to the
`.vcxproj` and `.vcxproj.filters` as well.

## Engine side

`code/client/cl_main.cpp` (`CL_InitRef`) was changed:

- `cl_renderer` defaults to `vulkan`.
- If the requested renderer DLL is missing, has no `GetRefAPI`, or its
  `GetRefAPI` returns NULL, the engine loads `opengl2` instead and goes on.
  The Vulkan DLL returns NULL when `vulkan-1.dll` cannot be loaded, an
  instance cannot be created, or there is no physical device
  (`code/renderervk/vk_probe.cpp`).
- `cl_renderer` is left as the user set it, so Vulkan is tried again on the
  next start. `cl_rendererActive` (read only) holds the renderer really in
  use.

**The executable has to be rebuilt for this to take effect.** An executable
built before this change keeps `opengl2` as the default, and stops with
"Couldn't initialize refresh" when the Vulkan DLL declines to start. With such
an executable use `+set cl_renderer vulkan`.

`cl_renderer` is archived: a `q3config.cfg` written earlier still contains
`seta cl_renderer "opengl2"` and wins over the new default. Type
`cl_renderer vulkan; vid_restart` once, or delete the line.

## Cvars

Shared with the OpenGL renderer (same names and defaults, so one
`q3config.cfg` works for both): `r_mode`, `r_fullscreen`, `r_customwidth`,
`r_customheight`, `r_picmip`, `r_gamma`, `r_intensity`, `r_mapOverBrightBits`,
`r_overBrightBits`, `r_textureMode`, `r_znear`, `r_ambientScale`,
`r_directedScale`, `r_fastsky`, `r_drawworld`, `r_lodbias`, ...

| cvar | default | meaning |
| --- | --- | --- |
| `cl_renderer` | `vulkan` | renderer DLL to load (latched, needs `vid_restart`) |
| `cl_rendererActive` | read only | renderer in use after a possible fallback |
| `r_textureMode` | `GL_NEAREST_MIPMAP_LINEAR` | texture filter, same values as OpenGL, applied immediately |
| `r_overBrightBits` | `1` | 0..2, latched; see "Brightness" |
| `r_mapOverBrightBits` | `2` | lightmap scale, latched |
| `r_vulkanValidation` | `0` | 1 = use `VK_LAYER_KHRONOS_validation` if installed (latched) |
| `r_vulkanSimulateMissing` | `0` | 1 = the DLL reports that Vulkan is unusable; for testing the fallback |

### Brightness

`renderergl2` brightens the frame in its shaders (`r_overBrightBits 1`). This
renderer draws the 3D view at half intensity and then multiplies the frame by
two with one fullscreen blend per overbright bit, which gives the same result
on an 8 bit target. The 2D interface is not affected. Cost: one extra
fullscreen quad per 3D view; `r_overBrightBits 0` removes it (and the scene
gets darker, as it does in OpenGL).

## Window and swapchain

When the swapchain is out of date (minimise/restore, focus change in
fullscreen, monitor change) only the swapchain, its image views and the
framebuffers are rebuilt. While the window is minimised, or while its size
does not match the size the renderer was started with, frames are recorded
and dropped.

A resized window (`r_allowResize 1`) is handled by the client: it stores the
new size in `r_customwidth`/`r_customheight` and runs `vid_restart` one
second after the last resize event, exactly as with OpenGL. The renderer
queues a `vid_restart` of its own only when the surface size still differs
1.5 seconds after it last changed, which covers size changes the client does
not see.

An error that interrupts a frame (`ERR_DROP` from the back end) leaves the
frame open; the next renderer shutdown ends and presents it and discards the
commands that were still queued, so the following map load starts clean.

The imported code reacted by executing `vid_restart` in the middle of the
frame. During map loading that ends in
`VM_Free(cgame) on running vm` or a crash, because the game modules and the
renderer are unloaded while they are still on the call stack.

## Known differences from opengl2

- No HDR, tone mapping, auto exposure, bloom, SSAO, sun shadows, cube map
  reflections, normal/specular/parallax mapping or any other GLSL feature of
  `renderergl2` (`r_hdr`, `r_toneMap`, `r_postProcess`, `r_normalMapping`,
  `r_pbr`, `r_sunShadows`, ... are ignored). Scenes that rely on tone mapping
  look brighter here: outdoor maps such as `test_terrain` and `test_mega` are
  visibly lighter than in OpenGL with default settings. They match OpenGL
  started with `r_hdr 0; r_toneMap 0; r_postProcess 0`.
- Models are lit per vertex from the light grid (classic Quake 3 lighting);
  `renderergl2` lights them per pixel. Foliage and view models can be a bit
  brighter or darker.
- Textures larger than 2048 are scaled down.
- MD3, MDR/MD4 and IQM models are supported; IQM skinning is done on the CPU.
- Per frame geometry is limited to about 1,000,000 vertexes and 4,000,000
  indexes (about 52 MB of host visible memory). When a frame needs more, the
  rest of that frame is not drawn and a warning is printed once.
- Not tested: `.roq` cinematics (none in the game data), portals and mirrors,
  fog volumes, dynamic lights, minimising in fullscreen. Resizing was tested
  once, by resizing the window from another process.
- Shader scripts in `base/scripts` use no keyword unknown to this parser.
- Windows x64 only has been built and run.

## Validation layers

Start the game with `+set r_vulkanValidation 1`. The layer is used when
`VK_LAYER_KHRONOS_validation` is installed (Vulkan SDK), or when the
environment variable `VK_LAYER_PATH` points at a folder holding
`VkLayer_khronos_validation.dll` and its `.json`. Messages are printed to the
console and `qconsole.log` with the prefix `VALIDATION:`. If the layer is not
found a warning is printed and the renderer starts without it. This works in
Debug and Release builds.

Remaining message (menu, three maps, `vid_restart`, `r_textureMode` change):

- `vkCreateGraphicsPipelines(): ... FRAGMENT has a declared Input at Location 3
  ... but the previous stage has no Output declared there`. The fragment
  shaders always declare the clip distance input (location 3), while the
  vertex shaders that use `gl_ClipDistance` do not write it. The input is only
  read when the clip plane constant is set, and `vk_pipelines.cpp` sets it
  only on devices without `shaderClipDistance`, so on the tested GPU it is
  never read. Removing the message means recompiling
  `code/renderervk/shaders/*.vert` with `glslangValidator`
  (`shaders/compile.bat`) so that every vertex shader writes location 3. That
  was not done: no GLSL compiler was available when this was written.
