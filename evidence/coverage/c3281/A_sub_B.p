% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, X2, X3] : ((p_r(X1, X2) & p_s(X2, X3)) => $true))).
fof(ax_2, axiom, (![X4, Y5] : ~(p_r(Y5, X4) & p_s(Y5, X4)))).
fof(ax_3, axiom, (![X6, Y7] : ($true => ((?[Y8, Y9] : (p_r(X6, Y8) & (![Y10] : ~(p_r(Y8, Y10) & ((Y10 = i_b)))) & p_r(X6, Y9) & (![Y11] : ~(p_r(Y9, Y11) & ((Y11 = i_b)))) & (Y8 != Y9))) & (![Y12, Y13, Y14] : ((p_r(X6, Y12) & (![Y15] : ~(p_r(Y12, Y15) & ((Y15 = i_b)))) & p_r(X6, Y13) & (![Y16] : ~(p_r(Y13, Y16) & ((Y16 = i_b)))) & p_r(X6, Y14) & (![Y17] : ~(p_r(Y14, Y17) & ((Y17 = i_b))))) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14)))))))).
fof(ax_4, axiom, (![X18, Y19] : (p_r(Y19, X18) => (![Y20, Y21, Y22] : ((p_r(Y19, Y20) & (![Y23, Y24, Y25] : ((p_r(Y20, Y23) & $true & p_r(Y20, Y24) & $true & p_r(Y20, Y25) & $true) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25)))) & p_r(Y19, Y21) & (![Y26, Y27, Y28] : ((p_r(Y21, Y26) & $true & p_r(Y21, Y27) & $true & p_r(Y21, Y28) & $true) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28)))) & p_r(Y19, Y22) & (![Y29, Y30, Y31] : ((p_r(Y22, Y29) & $true & p_r(Y22, Y30) & $true & p_r(Y22, Y31) & $true) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31))))) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22))))))).
fof(ax_5, axiom, (![X32, Y33, Z34] : (($false & $false) => $false))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
