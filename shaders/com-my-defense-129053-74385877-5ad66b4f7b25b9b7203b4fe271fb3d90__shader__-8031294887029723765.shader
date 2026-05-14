//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Universal Render Pipeline/2D/Sprite-Lit-Grayscale" {
Properties {

_MainTex ("Diffuse", 2D) = "white" { }

_MaskTex ("Mask", 2D) = "white" { }

_NormalMap ("Normal Map", 2D) = "bump" { }

_GrayScale ("Gray Scale", Color) = (1,1,1,0.5)

_Color ("Tint", Color) = (1,1,1,1)

_RendererColor ("RendererColor", Color) = (1,1,1,1)

_Flip ("Flip", Vector) = (1,1,1,1)

_AlphaTex ("External Alpha", 2D) = "white" { }

_EnableExternalAlpha ("Enable External Alpha", Float) = 0.0

}
SubShader {
 Tags { "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
 Pass {
  Tags { "LIGHTMODE" = "Universal2D" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
 ZWrite Off
 Cull Off
  GpuProgramID 48439
}
 Pass {
  Tags { "LIGHTMODE" = "NormalsRendering" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
 ZWrite Off
 Cull Off
  GpuProgramID 85226
}
 Pass {
  Tags { "LIGHTMODE" = "UniversalForward" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
 ZWrite Off
 Cull Off
  GpuProgramID 147866
}
}
Fall back "Sprites/Default"
}