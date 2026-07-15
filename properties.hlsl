SC_uint(_Enable, 0, [SCInHeader][SCToggle][SCConstValue(1,pixel)], "", "")
SC_color(_Color, (1,1,1,1), [SCHDR], "__Color", "")
SC_float(_Strength, 1.0, [SCRange(0,10)], "Strength", "")
SC_float(_RimPower, 3.0, [SCRange(0.1,10)], "Power", "")
SC_float(_RimRange, 0.5, [SCRange(0,1)], "Range", "")
SC_float(_RimBlur, 0.1, [SCRange(0,1)], "Blur", "")
SC_Box
SC_float(_BiasUp, 0.0, [SCRange(0,1)], "Up Bias", "")
SC_float(_BiasDown, 0.0, [SCRange(0,1)], "Down Bias", "")
SC_float(_BiasLeftRight, 0.0, [SCRange(0,1)], "Left/Right Bias", "")
SC_BoxEnd
SC_float(_MainColorInfluence, 0.0, [SCRange(0,1)], "Main Color Influence", "")
SC_float(_ShadowInfluence, 1.0, [SCRange(0,1)], "Shadow Influence", "")
SC_uint(_MaskChannel, 3, [SCMaskChannel], "__MaskChannel", "")
