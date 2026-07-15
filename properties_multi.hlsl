SC_Foldout(Rim Light __N__)
SC_uint(_Enable__N__, 0, [SCToggle][SCConstValue(1,pixel)], "Enable", "")
SC_color(_Color__N__, (1,1,1,1), [SCHDR], "__Color", "")
SC_float(_Strength__N__, 1.0, [SCRange(0,10)], "Strength", "")
SC_float(_RimPower__N__, 3.0, [SCRange(0.1,10)], "Power", "")
SC_float(_RimRange__N__, 0.5, [SCRange(0,1)], "Range", "")
SC_float(_RimBlur__N__, 0.1, [SCRange(0,1)], "Blur", "")
SC_Box
SC_float(_BiasUp__N__, 0.0, [SCRange(0,1)], "Up Bias", "")
SC_float(_BiasDown__N__, 0.0, [SCRange(0,1)], "Down Bias", "")
SC_float(_BiasLeftRight__N__, 0.0, [SCRange(0,1)], "Left/Right Bias", "")
SC_BoxEnd
SC_float(_MainColorInfluence__N__, 0.0, [SCRange(0,1)], "Main Color Influence", "")
SC_float(_ShadowInfluence__N__, 1.0, [SCRange(0,1)], "Shadow Influence", "")
SC_uint(_MaskChannel__N__, 3, [SCMaskChannel], "__MaskChannel", "")
SC_FoldoutEnd
