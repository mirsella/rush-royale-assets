//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Rush Royale/Sprite/Transmutate" {
Properties {

_MainTex ("Sprite Texture", 2D) = "white" { }

_Color ("Color", Color) = (1,1,1,1)

_Power ("Power", Range(1, 6)) = 1.0

_Brightness ("Brightness", Range(1, 6)) = 1.0

}
SubShader {
 Tags { "CanUseSpriteAtlas" = "true" "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 Pass {
  Tags { "CanUseSpriteAtlas" = "true" "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 ZWrite Off
 Cull Off
  GpuProgramID 37049
}
}
}