//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Rush Royale/Sprite-Unlit-Fill" {
Properties {

_MainTex ("Diffuse", 2D) = "white" { }

_RendererColor ("RendererColor", Color) = (1,1,1,1)

_Flip ("Flip", Vector) = (1,1,1,1)

_AlphaTex ("External Alpha", 2D) = "white" { }

_EnableExternalAlpha ("Enable External Alpha", Float) = 0.0

_UVRect ("UV Rect", Vector) = (0,0,1,1)

_Fill ("Fill", Range(0, 1)) = 1.0

_Invert ("Invert", Range(0, 1)) = 0.0

_Vertical ("Vertical", Range(0, 1)) = 0.0

_GrayScale ("Gray Scale", Range(0, 1)) = 0.0

}
SubShader {
 LOD 100
 Tags { "IGNOREPROJECTOR" = "true" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
 Pass {
 Name "Unlit"
  LOD 100
  Tags { "IGNOREPROJECTOR" = "true" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
 ZWrite Off
 Cull Off
  GpuProgramID 21685
}
}
Fall back "Sprites/Default"
}