//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Rush Royale/Sprite/ScrollBW Dissolve DistortLocalSp Add" {
Properties {

_Tex_ColorWhiteTint ("Color white tint", Color) = (1,1,1,1)

_Tex_ColorBlackTint ("Color black tint", Color) = (0,0,0,0)

_Tex ("Texture BW", 2D) = "white" { }

_Tex_TilingScroll ("Tiling Scroll ", Vector) = (1,1,0,0)

_TexControl ("Brgh VertA Lin LinDist", Vector) = (1,1,1,1)

[Space(10)] [Header(Dissolve  (mask in vertex A))] _Dissolve ("A0 A1 Lin Smoth", Vector) = (0.1,0.1,1,0.1)

[Space(10)] [Header(Distort (mask in vertex A))] _TexDistort ("Distort Texture", 2D) = "white" { }

_TexDistort_TilingScroll ("Tiling Scroll", Vector) = (1,1,0,0)

_Distort ("Distort A=1  and A=0", Vector) = (0,0,0,0)

}
SubShader {
 Tags { "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 Pass {
  Tags { "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 ZWrite Off
 Cull Off
  GpuProgramID 34570
}
}
}