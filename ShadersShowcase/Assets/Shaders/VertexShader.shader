Shader "Unlit/VertexShader"
{
    Properties
    {
        _MainTex ("Texture", 2D) = "white" {}
        _WaveFrequency ("Wave Frequency", Range(0.01, 10.0)) = 1.0
        _WaveSpeed ("Wave Speed", Range(0.01, 30.0)) = 10.0
        _WaveLength ("Wave Length", Range(0.01, 5)) = 0.3
        [Toggle] _DistanceWaveFrequency ("Use Distance for Wave Frequence", Integer) = 1
        [Toggle] _DistanceWaveLength ("Use Distance for Wave Length", Integer) = 1
    }
    SubShader
    {
        Tags { "RenderType"="Opaque" }
        LOD 100

        Pass
        {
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
            };

            sampler2D _MainTex;
            float4 _MainTex_ST;
            float _WaveFrequency;
            float _WaveSpeed;
            float _WaveLength;
            bool _DistanceWaveFrequency;
            bool _DistanceWaveLength;

            v2f vert (appdata v)
            {
                v2f o;
                o.vertex = UnityObjectToClipPos(v.vertex);

                float dist = distance(_WorldSpaceCameraPos, mul(unity_ObjectToWorld, v.vertex));

                // Wave Frequency
                float waveFrequency = v.vertex.y * _WaveFrequency;

                [branch]
                if (_DistanceWaveFrequency)
                {
                    waveFrequency *= dist;
                }

                // Wave Speed
                float waveSpeed = _Time.y * (_WaveSpeed);

                // Wave Length
                float waveLength = _WaveLength;

                [branch]
                if (_DistanceWaveLength)
                {
                    waveLength *= dist;
                }

                o.vertex.x += sin((waveFrequency + waveSpeed)) * waveLength; 
                
                o.uv = TRANSFORM_TEX(v.uv, _MainTex);
                UNITY_TRANSFER_FOG(o,o.vertex);
                return o;
            }

            fixed4 frag (v2f i) : SV_Target
            {
                // sample the texture
                fixed4 col = tex2D(_MainTex, i.uv);
                // apply fog
                UNITY_APPLY_FOG(i.fogCoord, col);
                return col;
            }
            ENDCG
        }
    }
}
