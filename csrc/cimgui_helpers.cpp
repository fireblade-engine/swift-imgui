#include "imgui.h"
#include "imgui_internal.h"
#include "cimgui.h"

extern "C" {
void ImFontAtlas_GetTexDataAsRGBA32(ImFontAtlas* self, unsigned char** out_pixels, int* out_width, int* out_height, int* out_bytes_per_pixel) {
    if (self) {
        self->GetTexDataAsRGBA32(out_pixels, out_width, out_height, out_bytes_per_pixel);
    }
}

void ImFontAtlas_SetTexID(ImFontAtlas* self, ImTextureID id) {
    if (self) {
        self->SetTexID(id);
    }
}

void ImGui_LabelTextUnformatted(const char* label, const char* text) {
    if (!label) label = "";
    if (!text) text = "";
    ImGui::LabelText(label, "%s", text);
}

void ImGuiTextBuffer_appendf0(ImGuiTextBuffer* self, const char* str) {
    if (self && str) {
        self->appendf("%s", str);
    }
}
}
