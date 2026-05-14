//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Rush Royale/UI/Gradient" {
Properties {

_MainTex ("Texture", 2D) = "white" { }

_StartColor ("Start Color", Color) = (1,1,1,1)

_EndColor ("End Color", Color) = (0,0,0,1)

_GradientStart ("Gradient Start", Range(0, 1)) = 0.0

_GradientEnd ("Gradient End", Range(0, 1)) = 1.0

}
SubShader {
 Tags { "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 Pass {
  Tags { "QUEUE" = "Transparent" "RenderType" = "Transparent" }
  GpuProgramID 64279
}
}
Fall back "UI/Default"
}