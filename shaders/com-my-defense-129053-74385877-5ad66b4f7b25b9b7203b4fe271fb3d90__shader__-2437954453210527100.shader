//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Universal Render Pipeline/Lit" {
Properties {

_WorkflowMode ("WorkflowMode", Float) = 1.0

_BaseMap ("Albedo", 2D) = "white" { }

_BaseColor ("Color", Color) = (1,1,1,1)

_Cutoff ("Alpha Cutoff", Range(0, 1)) = 0.5

_Smoothness ("Smoothness", Range(0, 1)) = 0.5

_SmoothnessTextureChannel ("Smoothness texture channel", Float) = 0.0

_Metallic ("Metallic", Range(0, 1)) = 0.0

_MetallicGlossMap ("Metallic", 2D) = "white" { }

_SpecColor ("Specular", Color) = (0.2,0.2,0.2,1)

_SpecGlossMap ("Specular", 2D) = "white" { }

[ToggleOff] _SpecularHighlights ("Specular Highlights", Float) = 1.0

[ToggleOff] _EnvironmentReflections ("Environment Reflections", Float) = 1.0

_BumpScale ("Scale", Float) = 1.0

_BumpMap ("Normal Map", 2D) = "bump" { }

_Parallax ("Scale", Range(0.005, 0.08)) = 0.004999999888241291

_ParallaxMap ("Height Map", 2D) = "black" { }

_OcclusionStrength ("Strength", Range(0, 1)) = 1.0

_OcclusionMap ("Occlusion", 2D) = "white" { }

_EmissionColor ("Color", Color) = (0,0,0,1)

_EmissionMap ("Emission", 2D) = "white" { }

_DetailMask ("Detail Mask", 2D) = "white" { }

_DetailAlbedoMapScale ("Scale", Range(0, 2)) = 1.0

_DetailAlbedoMap ("Detail Albedo x2", 2D) = "linearGrey" { }

_DetailNormalMapScale ("Scale", Range(0, 2)) = 1.0

_DetailNormalMap ("Normal Map", 2D) = "bump" { }

_ClearCoatMask ("_ClearCoatMask", Float) = 0.0

_ClearCoatSmoothness ("_ClearCoatSmoothness", Float) = 0.0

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

_GlossMapScale ("Smoothness", Float) = 0.0

_Glossiness ("Smoothness", Float) = 0.0

_GlossyReflections ("EnvironmentReflections", Float) = 0.0

unity_Lightmaps ("unity_Lightmaps", 2DArray) = "" { }

unity_LightmapsInd ("unity_LightmapsInd", 2DArray) = "" { }

unity_ShadowMasks ("unity_ShadowMasks", 2DArray) = "" { }

}
SubShader {
 LOD 300
 Tags { "IGNOREPROJECTOR" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" "UniversalMaterialType" = "Lit" }
 Pass {
 Name "ForwardLit"
  LOD 300
  Tags { "IGNOREPROJECTOR" = "true" "LIGHTMODE" = "UniversalForward" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" "UniversalMaterialType" = "Lit" }
 ZWrite Off
 Cull Off
  GpuProgramID 50396
}
 Pass {
 Name "DepthOnly"
  LOD 300
  Tags { "IGNOREPROJECTOR" = "true" "LIGHTMODE" = "DepthOnly" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" "UniversalMaterialType" = "Lit" }
 Cull Off
  GpuProgramID 215147
}
 Pass {
 Name "DepthNormals"
  LOD 300
  Tags { "IGNOREPROJECTOR" = "true" "LIGHTMODE" = "DepthNormals" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" "UniversalMaterialType" = "Lit" }
 Cull Off
  GpuProgramID 310192
}
}
Fall back "Hidden/Universal Render Pipeline/FallbackError"
CustomEditor "UnityEditor.Rendering.Universal.ShaderGUI.LitShader"
}