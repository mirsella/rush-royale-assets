//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Unlit/Trail" {
Properties {

Color_1 ("Color_1", Color) = (1,0,0.261661,0)

Color_2 ("Color_2", Color) = (0.427061,0,1,0)

_MainTex ("Texture", 2D) = "white" { }

Speed ("Speed", Vector) = (1,0,0,0)

DisolveScale ("DisolveScale", Float) = 35.0

DisolveSpeed ("DisolveSpeed", Vector) = (1,0,0,0)

}
SubShader {
 Tags { "CanUseSpriteAtlas" = "true" "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 Pass {
  Tags { "CanUseSpriteAtlas" = "true" "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 ZWrite Off
 Cull Off
  GpuProgramID 32033
}
}
}