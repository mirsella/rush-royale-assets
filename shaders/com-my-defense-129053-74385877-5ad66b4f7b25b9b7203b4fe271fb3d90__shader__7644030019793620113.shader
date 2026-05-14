//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Rush Royale/UI/UI CircularScroll Dissolve Distort" {
Properties {

_MainTex ("Sprite Texture", 2D) = "white" { }

[Header(Sprite Parameters)] _Tex_TilingScroll ("Tiling(XY) Scroll(ZW)", Vector) = (1,1,0,0)

_Tex_ColorWhiteTint ("Color White Tint", Color) = (1,1,1,1)

_Tex_ColorBlackTint ("Color Black Tint", Color) = (0,0,0,0)

_Bright ("Bright", Range(0, 10)) = 1.0

[Space(10)] [Header(Dissolve)] _DissolveStrength ("Strength", Range(0, 1)) = 0.0

_DissolveHardness ("Hardness", Range(0, 2)) = 0.0

[Space(10)] [Header(Distort)] _TexDistort ("Texture", 2D) = "white" { }

_TexDistort_TilingScroll ("Tiling(XY) Scroll(ZW)", Vector) = (1,1,0,0)

_DistortStrength ("Distort Strength(XY))", Vector) = (0,0,0,0)

[Toggle] _UseMask ("Use Mask", Float) = 0.0

_MaskTex ("Mask Texture", 2D) = "white" { }

[Space(10)] [Header(Polar Coords)] _PolarCoordsOffset ("Offset", Vector) = (-0.5,-0.5,0,0)

[Header(Blending)] [Enum(UnityEngine.Rendering.BlendOp)] _BlendOp ("Operation", Float) = 0.0

[Enum(UnityEngine.Rendering.BlendMode)] _SrcBlendFactor ("Source", Float) = 5.0

[Enum(UnityEngine.Rendering.BlendMode)] _DstBlendFactor ("Destination", Float) = 10.0

[Space(10)] [Header(Stencil Parameters)] _StencilComp ("Stencil Comparison", Float) = 8.0

_Stencil ("Stencil ID", Float) = 0.0

_StencilOp ("Stencil Operation", Float) = 0.0

_StencilWriteMask ("Stencil Write Mask", Float) = 255.0

_StencilReadMask ("Stencil Read Mask", Float) = 255.0

_ColorMask ("Color Mask", Float) = 15.0

[Space(10)] [Toggle(UNITY_UI_ALPHACLIP)] _UseUIAlphaClip ("Use Alpha Clip", Float) = 0.0

}
SubShader {
 Tags { "CanUseSpriteAtlas" = "true" "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 Pass {
  Tags { "CanUseSpriteAtlas" = "true" "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 ZTest Off
 ZWrite Off
 Cull Off
  GpuProgramID 43026
}
}
}