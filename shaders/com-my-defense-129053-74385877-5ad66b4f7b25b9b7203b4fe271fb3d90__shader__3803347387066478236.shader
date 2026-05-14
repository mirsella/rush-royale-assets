//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Universal Render Pipeline/Simple Lit" {
Properties {

_BaseMap ("Base Map (RGB) Smoothness / Alpha (A)", 2D) = "white" { }

_BaseColor ("Base Color", Color) = (1,1,1,1)

_Cutoff ("Alpha Clipping", Range(0, 1)) = 0.5

_Smoothness ("Smoothness", Range(0, 1)) = 0.5

_SpecColor ("Specular Color", Color) = (0.5,0.5,0.5,0.5)

_SpecGlossMap ("Specular Map", 2D) = "white" { }

_SmoothnessSource ("Smoothness Source", Float) = 0.0

_SpecularHighlights ("Specular Highlights", Float) = 1.0

_BumpScale ("Scale", Float) = 1.0

_BumpMap ("Normal Map", 2D) = "bump" { }

_EmissionColor ("Emission Color", Color) = (0,0,0,1)

_EmissionMap ("Emission Map", 2D) = "white" { }

_Surface ("__surface", Float) = 0.0

_Blend ("__blend", Float) = 0.0

_Cull ("__cull", Float) = 2.0

[ToggleUI] _AlphaClip ("__clip", Float) = 0.0

_SrcBlend ("__src", Float) = 1.0

_DstBlend ("__dst", Float) = 0.0

_SrcBlendAlpha ("__srcA", Float) = 1.0

_DstBlendAlpha ("__dstA", Float) = 0.0

_ZWrite ("__zw", Float) = 1.0

_BlendModePreserveSpecular ("_BlendModePreserveSpecular", Float) = 1.0

_AlphaToMask ("__alphaToMask", Float) = 0.0

[ToggleUI] _ReceiveShadows ("Receive Shadows", Float) = 1.0

_QueueOffset ("Queue offset", Float) = 0.0

_MainTex ("BaseMap", 2D) = "white" { }

_Color ("Base Color", Color) = (1,1,1,1)

_Shininess ("Smoothness", Float) = 0.0

_GlossinessSource ("GlossinessSource", Float) = 0.0

_SpecSource ("SpecularHighlights", Float) = 0.0

unity_Lightmaps ("unity_Lightmaps", 2DArray) = "" { }

unity_LightmapsInd ("unity_LightmapsInd", 2DArray) = "" { }

unity_ShadowMasks ("unity_ShadowMasks", 2DArray) = "" { }

}
SubShader {
 LOD 300
 Tags { "IGNOREPROJECTOR" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" "UniversalMaterialType" = "SimpleLit" }
 Pass {
 Name "ForwardLit"
  LOD 300
  Tags { "IGNOREPROJECTOR" = "true" "LIGHTMODE" = "UniversalForward" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" "UniversalMaterialType" = "SimpleLit" }
 ZWrite Off
 Cull Off
  GpuProgramID 5997
}
 Pass {
 Name "DepthOnly"
  LOD 300
  Tags { "IGNOREPROJECTOR" = "true" "LIGHTMODE" = "DepthOnly" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" "UniversalMaterialType" = "SimpleLit" }
 Cull Off
  GpuProgramID 201885
}
 Pass {
 Name "DepthNormals"
  LOD 300
  Tags { "IGNOREPROJECTOR" = "true" "LIGHTMODE" = "DepthNormals" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" "UniversalMaterialType" = "SimpleLit" }
 Cull Off
  GpuProgramID 321621
}
}
Fall back "Hidden/Universal Render Pipeline/FallbackError"
CustomEditor "UnityEditor.Rendering.Universal.ShaderGUI.SimpleLitShader"
}