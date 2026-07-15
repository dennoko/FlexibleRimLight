{
    if ( _Enable )
    {
        half rRange = _RimRange ;
        half rBlur = _RimBlur ;
        half rPower = _RimPower ;
        half bUp = _BiasUp ;
        half bDown = _BiasDown ;
        half bLR = _BiasLeftRight ;
        half sInfluence = _ShadowInfluence ;
        half mInfluence = _MainColorInfluence ;
        half3 col = _Color.rgb ;
        half strength = _Strength ;
        uint mChan = _MaskChannel ;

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
