//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "UI/RoundedCorners/IndependentRoundedCorners" {
Properties {

_MainTex ("Texture", 2D) = "white" { }

_StencilComp ("Stencil Comparison", Float) = 8.0

_Stencil ("Stencil ID", Float) = 0.0

_StencilOp ("Stencil Operation", Float) = 0.0

_StencilWriteMask ("Stencil Write Mask", Float) = 255.0

_StencilReadMask ("Stencil Read Mask", Float) = 255.0

_ColorMask ("Color Mask", Float) = 15.0

_UseUIAlphaClip ("Use Alpha Clip", Float) = 0.0

_r ("r", Vector) = (0,0,0,0)

_halfSize ("halfSize", Vector) = (0,0,0,0)

_rect2props ("rect2props", Vector) = (0,0,0,0)

_OuterUV ("image outer uv", Vector) = (0,0,1,1)

}
SubShader {
 Tags { "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 Pass {
  Tags { "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 ZTest Off
 ZWrite Off
 Cull Off
  GpuProgramID 9027
}
}
}