{
    if ( _Enable__N__ )
    {
        half rRange = _RimRange__N__ ;
        half rBlur = _RimBlur__N__ ;
        half rPower = _RimPower__N__ ;
        half bUp = _BiasUp__N__ ;
        half bDown = _BiasDown__N__ ;
        half bLR = _BiasLeftRight__N__ ;
        half sInfluence = _ShadowInfluence__N__ ;
        half mInfluence = _MainColorInfluence__N__ ;
        half3 col = _Color__N__.rgb ;
        half strength = _Strength__N__ ;
        uint mChan = _MaskChannel__N__ ;

        // 1. dot(N, V)の計算
        half ndotv = saturate(dot(sd.N, vertex.V));
        half rim = saturate(1.0 - ndotv);

        // 2. 範囲とぼかしの適用
        half threshold = 1.0 - rRange;
        half rimVal = saturate((rim - threshold) / max(0.0001, rBlur));

        // 3. 細さ（Power）の適用
        rimVal = pow(rimVal, rPower);

        // 4. バイアス（上、下、左右）の適用（ワールド空間）
        half weightUp = lerp(1.0, saturate(sd.N.y), bUp);
        half weightDown = lerp(1.0, saturate(-sd.N.y), bDown);
        half weightLeftRight = lerp(1.0, saturate(abs(sd.N.x)), bLR);
        half biasWeight = weightUp * weightDown * weightLeftRight;

        // 5. 影部分で無効化
        half shadowFactor = lerp(1.0, sd.shadow, sInfluence);

        // 6. メインカラーの強度（乗算）
        half3 baseColor = lerp(half3(1.0, 1.0, 1.0), sd.albedoAlpha.rgb, mInfluence);

        // 7. 色と強度の計算
        half3 finalColor = col * strength * sd.mask[mChan] * biasWeight * shadowFactor * baseColor * rimVal;

        // 8. sd.addに加算
        sd.add += finalColor;
    }
}
