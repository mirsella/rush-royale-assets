//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Rush Royale/UI/UI Blick" {
Properties {

_MainTex ("Sprite Texture", 2D) = "white" { }

[Header(Sprite Parameters)] _Color ("Tint", Color) = (1,1,1,1)

[Space(10)] [Header(Blick Parameters)] _BlickTex ("Blick Texture", 2D) = "white" { }

_BlickSpeed ("Blick Speed", Float) = 8.0

_BlickDirectionX ("Blick Direction X", Range(-1, 1)) = 1.0

_BlickDirectionY ("Blick Direction Y", Range(-1, 1)) = 0.0

_BlickPauseDuration ("Blick Pause Duration", Range(0, 10)) = 0.0

_BlickColor ("Blick Color", Color) = (1,1,1,1)

[Toggle] _ManualTime ("Manual Time Control", Float) = 0.0

_BlickMoment ("Blick Moment", Range(0, 1)) = 0.0

[Toggle] _UseMask ("Use Mask", Float) = 0.0

_MaskTex ("Mask Texture", 2D) = "white" { }

[Space(10)] [Header(Stencil Parameters)] _StencilComp ("Stencil Comparison", Float) = 8.0

_Stencil ("Stencil ID", Float) = 0.0

_StencilOp ("Stencil Operation", Float) = 0.0

_StencilWriteMask ("Stencil Write Mask", Float) = 255.0

_StencilReadMask ("Stencil Read Mask", Float) = 255.0

_ColorMask ("Color Mask", Float) = 15.0

[Space(10)] [Toggle(UNITY_UI_ALPHACLIP)] _UseUIAlphaClip ("Use Alpha Clip", Float) = 0.0

}
SubShader {
 Tags { "CanUseSpriteAtlas" = "true" "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 Pass {
  Tags { "CanUseSpriteAtlas" = "true" "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 ZTest Off
 ZWrite Off
 Cull Off
  GpuProgramID 10621
}
}
}