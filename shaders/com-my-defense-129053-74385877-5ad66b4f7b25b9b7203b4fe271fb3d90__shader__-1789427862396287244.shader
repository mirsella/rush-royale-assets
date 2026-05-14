//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Rush Royale/UI/MultiStopLinearGradient" {
Properties {

_MainTex ("Texture", 2D) = "white" { }

_PositionArray ("Gradient Positions", Float) = 0.0

_StopCount ("Stop Count", Float) = 0.0

_Angle ("Angle", Float) = 0.0

_StartPoint ("Start Point", Vector) = (0,0,0,0)

_Length ("Length", Float) = 1.0

_StencilComp ("Stencil Comparison", Float) = 8.0

_Stencil ("Stencil ID", Float) = 0.0

_StencilOp ("Stencil Operation", Float) = 0.0

_StencilWriteMask ("Stencil Write Mask", Float) = 255.0

_StencilReadMask ("Stencil Read Mask", Float) = 255.0

_ColorMask ("Color Mask", Float) = 15.0

_Color0 ("Color 0", Vector) = (1,1,1,1)

_Color1 ("Color 1", Vector) = (1,1,1,1)

_Color2 ("Color 2", Vector) = (1,1,1,1)

_Color3 ("Color 3", Vector) = (1,1,1,1)

_Color4 ("Color 4", Vector) = (1,1,1,1)

_Position0 ("Position 0", Float) = 0.0

_Position1 ("Position 1", Float) = 0.0

_Position2 ("Position 2", Float) = 0.0

_Position3 ("Position 3", Float) = 0.0

_Position4 ("Position 4", Float) = 0.0

}
SubShader {
 Tags { "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 Pass {
  Tags { "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 ZWrite Off
  GpuProgramID 579
}
}
Fall back "UI/Default"
}