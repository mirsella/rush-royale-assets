//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Rush Royale/Sprite/Sprite Scroll_AB" {
Properties {

_MainTex ("Sprite Texture", 2D) = "white" { }

_MainTex_TilingScroll ("Tiling Scroll", Vector) = (1,1,0,0)

_Color ("Tint", Color) = (1,1,1,1)

[MaterialToggle] PixelSnap ("Pixel snap", Float) = 0.0

_Offset ("Z-Offset", Float) = 0.0

_Tiling ("Tiling XY", Vector) = (1,1,0,0)

_RendererColor ("RendererColor", Color) = (1,1,1,1)

_Flip ("Flip", Vector) = (1,1,1,1)

[Header(Blending)] [Enum(UnityEngine.Rendering.BlendOp)] _BlendOp ("Operation", Float) = 0.0

[Enum(UnityEngine.Rendering.BlendMode)] _SrcBlendFactor ("Source", Float) = 5.0

[Enum(UnityEngine.Rendering.BlendMode)] _DstBlendFactor ("Destination", Float) = 10.0

}
SubShader {
 Tags { "CanUseSpriteAtlas" = "true" "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 Pass {
  Tags { "CanUseSpriteAtlas" = "true" "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 ZWrite Off
 Cull Off
  GpuProgramID 20105
}
}
}