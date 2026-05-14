//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Random/UnlitBackgroundQuadMasked" {
Properties {

_MainTex ("Texture", 2D) = "white" { }

_Tint ("Tint", Color) = (1,1,1,1)

_UVSpeed ("UV Speed (X,Y)", Vector) = (0,0,0,0)

_UVAngleRad ("Base UV Angle (rad)", Range(-6.28318, 6.28318)) = 0.0

_MainTexBlend ("MainTex Blend", Range(0, 1)) = 1.0

_MaskTex ("Combined Mask (R=Vignette, G=Overlay)", 2D) = "black" { }

_VignetteIntensity ("Vignette Intensity", Range(0, 5)) = 1.0

_OverlayColor ("Overlay Color", Color) = (1,1,1,1)

_OverlayIntensity ("Overlay Intensity", Range(0, 2)) = 1.0

}
SubShader {
 LOD 100
 Tags { "QUEUE" = "Background" "RenderType" = "Opaque" }
 Pass {
  LOD 100
  Tags { "QUEUE" = "Background" "RenderType" = "Opaque" }
 ZWrite Off
  GpuProgramID 25931
}
}
}