#ifndef CIMGUI_UMBRELLA_H
#define CIMGUI_UMBRELLA_H

#ifndef __cplusplus
#define CIMGUI_DEFINE_ENUMS_AND_STRUCTS
#endif

#ifndef CIMGUI_VARGS0
#define CIMGUI_VARGS0
#endif

#include "cimgui_vendor.h"

#ifdef __cplusplus
extern "C" {
#endif

CIMGUI_API void ImFontAtlas_GetTexDataAsRGBA32(ImFontAtlas* self, unsigned char** out_pixels, int* out_width, int* out_height, int* out_bytes_per_pixel);
CIMGUI_API void ImFontAtlas_SetTexID(ImFontAtlas* self, ImTextureID id);
CIMGUI_API void ImGui_LabelTextUnformatted(const char* label, const char* text);
CIMGUI_API void ImGuiTextBuffer_appendf0(ImGuiTextBuffer* self, const char* str);

#ifdef __cplusplus
}
#endif

#endif // CIMGUI_UMBRELLA_H
