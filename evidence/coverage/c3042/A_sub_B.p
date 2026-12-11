% Question: A_sub_B
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, Y2] : ($true <=> p_s(Y2, X1)))).
fof(ax_2, axiom, (![X3] : $true)).
fof(ax_3, axiom, (![X4, Y5] : (p_r(X4, Y5) => p_r(Y5, X4)))).
fof(ax_4, axiom, (![X6, Y7, Z26] : ((named(X6) & named(Y7) & ((?[Y8] : (p_r(Y8, X6) & (![Y9, Y10] : ((p_r(Y8, Y9) & p_r(Y9, Y9) & p_r(Y8, Y10) & p_r(Y10, Y10)) => ((Y9 = Y10)))))) & (![Y11, Y12] : ((p_r(Y11, X6) & (![Y13, Y14] : ((p_r(Y11, Y13) & p_r(Y13, Y13) & p_r(Y11, Y14) & p_r(Y14, Y14)) => ((Y13 = Y14)))) & p_r(Y12, X6) & (![Y15, Y16] : ((p_r(Y12, Y15) & p_r(Y15, Y15) & p_r(Y12, Y16) & p_r(Y16, Y16)) => ((Y15 = Y16))))) => ((Y11 = Y12))))) & ((?[Y17] : (p_r(Y17, Y7) & (![Y18, Y19] : ((p_r(Y17, Y18) & p_r(Y18, Y18) & p_r(Y17, Y19) & p_r(Y19, Y19)) => ((Y18 = Y19)))))) & (![Y20, Y21] : ((p_r(Y20, Y7) & (![Y22, Y23] : ((p_r(Y20, Y22) & p_r(Y22, Y22) & p_r(Y20, Y23) & p_r(Y23, Y23)) => ((Y22 = Y23)))) & p_r(Y21, Y7) & (![Y24, Y25] : ((p_r(Y21, Y24) & p_r(Y24, Y24) & p_r(Y21, Y25) & p_r(Y25, Y25)) => ((Y24 = Y25))))) => ((Y20 = Y21))))) & named(Z26) & p_s(Z26, X6) & p_s(Z26, Y7)) => (X6 = Y7)))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
