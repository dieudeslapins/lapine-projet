#version 330
#extension GL_ARB_separate_shader_objects : require

// Lapine : vision nocturne (fullbright) native 26.3.
// Meme interface que le shader vanilla core/lightmap.fsh (bloc LightmapInfo et
// entrees) pour que le pipeline se lie sans erreur ; le calcul d'eclairage est
// remplace par une lumiere blanche constante : on voit la nuit et dans les grottes.
layout(std140) uniform LightmapInfo {
    float SkyFactor;
    float BlockFactor;
    float NightVisionFactor;
    float DarknessScale;
    float BossOverlayWorldDarkeningFactor;
    float BrightnessFactor;
    vec3 BlockLightTint;
    vec3 SkyLightColor;
    vec3 AmbientColor;
    vec3 NightVisionColor;
} lightmapInfo;

layout(location = 0) in vec2 texCoord;

layout(location = 0) out vec4 fragColor;

void main() {
    fragColor = vec4(1.0);
}
