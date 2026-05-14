//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "ColorReplacement/Grayscale" {
Properties {

_MainTex ("Grayscale (R) Alpha (A)", 2D) = "white" { }

_ColorPalette ("Colour Palette", 2D) = "gray" { }

}
SubShader {
 Tags { "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 Pass {
 Name "ColorReplacement"
  Tags { "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 ZWrite Off
 Cull Off
  GpuProgramID 52284
}
}
}