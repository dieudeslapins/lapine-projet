#version 330
#extension GL_ARB_separate_shader_objects : require

#if !defined(IS_GUI) && !defined(IS_SEE_THROUGH)
#include <minecraft:fog.glsl>
#include <minecraft:sample_lightmap.glsl>
#endif

#include <minecraft:dynamictransforms.glsl>
#include <minecraft:projection.glsl>

layout(location = 0) in vec3 Position;
layout(location = 1) in vec4 Color;
layout(location = 2) in vec2 UV0;
#if !defined(IS_GUI) && !defined(IS_SEE_THROUGH)
layout(location = 3) in ivec2 UV2;
#endif

#if !defined(IS_GUI) && !defined(IS_SEE_THROUGH)
uniform sampler2D Sampler2;
layout(location = 0) out float sphericalVertexDistance;
layout(location = 1) out float cylindricalVertexDistance;
#endif

layout(location = 2) out vec4 vertexColor;
layout(location = 3) out vec2 texCoord0;

void main() {
    gl_Position = ProjMat * ModelViewMat * vec4(Position, 1.0);

    // XP level number: vanilla hardcodes #80FF20 -> recolor to #EAB5F8 (pink XP bar).
    // The lang override (gui.experience.level) also tints it #FF55FF as a fallback.
    vec4 textColor = Color;
    if (distance(textColor.rgb, vec3(128.0, 255.0, 32.0) / 255.0) < 0.01) {
        textColor.rgb = vec3(234.0, 181.0, 248.0) / 255.0;
    }
#ifdef IS_GUI
    else if (distance(textColor.rgb, vec3(255.0, 85.0, 255.0) / 255.0) < 0.01) {
        textColor.rgb = vec3(234.0, 181.0, 248.0) / 255.0;
    }
#endif

#if !defined(IS_GUI) && !defined(IS_SEE_THROUGH)
    sphericalVertexDistance = fog_spherical_distance(Position);
    cylindricalVertexDistance = fog_cylindrical_distance(Position);
    vertexColor = textColor * sample_lightmap(Sampler2, UV2);
#else
    vertexColor = textColor;
#endif
    texCoord0 = UV0;
}
