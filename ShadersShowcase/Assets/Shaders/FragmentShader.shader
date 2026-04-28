Shader "Unlit/FragmentShader"
{
    Properties
    {
        _MainTex ("Texture", 2D) = "white" {}
        _LineWidth ("Line Width", range(0.01, 100)) = 15
        _LineSpace ("Line Space", range(0.01, 100)) = 2
        _VignetteSize ("Vinette Size", range(0.01, 100)) = 2
        [Toggle] _Horizontal ("Lines are horizontal", Integer) = 0
    }
    SubShader
    {
        Tags { "RenderType"="Opaque" }
        LOD 100

        Pass
        {
            Cull off
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag

            // make fog work
            #pragma multi_compile_fog

            #include "UnityCG.cginc"

            struct appdata
            {
                float4 vertex : POSITION;
                float2 uv : TEXCOORD0;
            };

            struct v2f
            {
                float2 uv : TEXCOORD0;
                UNITY_FOG_COORDS(1)
                float4 vertex : SV_POSITION;
                float4 worldPos : TEXCOORD1;
                float4 screenPos : TEXCOORD2;
            };

            sampler2D _MainTex;
            float4 _MainTex_ST;
            float _LineWidth;
            float _LineSpace;
            float _VignetteSize;
            bool _Horizontal;

            v2f vert (appdata v)
            {
                v2f o;
                o.vertex = UnityObjectToClipPos(v.vertex);
                o.uv = TRANSFORM_TEX(v.uv, _MainTex);

                o.worldPos = mul(unity_ObjectToWorld, o.vertex); // World position of vertex
                o.screenPos = ComputeScreenPos(o.vertex);
                UNITY_TRANSFER_FOG(o,o.vertex);
                return o;
            }

            fixed4 frag (v2f i) : SV_Target
            {
                float direction;
                float2 wCoord = (i.screenPos.xy / i.screenPos.w );
                fixed4 color;

                if (_Horizontal)
                {
                    direction = i.worldPos.y;
                }
                else
                {
                    direction = i.worldPos.x;
                }

                // Checks width for lines
                if ( fmod(_LineWidth * direction, _LineSpace ) < 1 && fmod(_LineWidth * direction, _LineSpace ) > -1 )
                {
                    // Adds vignette to lines
                    float vig = clamp( _VignetteSize * length(wCoord - 0.5), 0.0, 1.0);
                    color = lerp (fixed4 (wCoord, 0.0, 1.0), fixed4 (0.0, 0.0, 0.0, -1.0), vig);
                }
                else // Alpha clipping
                {
                    color = fixed4(0.0, 0.0, 0.0, -1.0);
                    clip(color);
                }

                // sample the texture
                fixed4 col = tex2D(_MainTex, i.uv);
                // apply fog
                UNITY_APPLY_FOG(i.fogCoord, col);
                return color;
            }
            ENDCG
        }
    }
}
