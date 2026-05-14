//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Rush Royale/Sprite/Distort" {
Properties {

_MainTex ("Main Texture", 2D) = "white" { }

_MainTex_TilingScroll ("Tiling Scroll ", Vector) = (1,1,0,0)

[Header(Distort)] _DistortTex ("Distort Texture", 2D) = "white" { }

_DistortTex_TilingScroll ("Tiling Scroll", Vector) = (1,1,0,0)

_DistortPower ("Power UV", Vector) = (0,0,0,0)

}
SubShader {
 Tags { "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 Pass {
  Tags { "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 ZWrite Off
 Cull Off
  GpuProgramID 13711
}
}
}