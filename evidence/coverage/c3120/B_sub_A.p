% Question: B_sub_A
% Format: fof
fof(named_def, axiom, ![X] : (named(X) <=> ((X = i_a) | (X = i_b)))).
fof(ax_1, axiom, (![X1, Y2] : (p_s(X1, Y2) => (![Y3] : (p_s(Y3, Y2) => ($true & (![Y4] : ~(p_s(Y4, Y3) & $false)))))))).
fof(ax_2, axiom, (![X5, Y6] : (p_s(Y6, X5) => ((?[Y7, Y8] : (p_r(Y7, Y6) & ((?[Y9] : (p_s(Y7, Y9) & p_r(Y9, Y9))) & (![Y10, Y11] : ((p_s(Y7, Y10) & p_r(Y10, Y10) & p_s(Y7, Y11) & p_r(Y11, Y11)) => ((Y10 = Y11))))) & p_r(Y8, Y6) & ((?[Y12] : (p_s(Y8, Y12) & p_r(Y12, Y12))) & (![Y13, Y14] : ((p_s(Y8, Y13) & p_r(Y13, Y13) & p_s(Y8, Y14) & p_r(Y14, Y14)) => ((Y13 = Y14))))) & (Y7 != Y8))) & (![Y15, Y16, Y17] : ((p_r(Y15, Y6) & ((?[Y18] : (p_s(Y15, Y18) & p_r(Y18, Y18))) & (![Y19, Y20] : ((p_s(Y15, Y19) & p_r(Y19, Y19) & p_s(Y15, Y20) & p_r(Y20, Y20)) => ((Y19 = Y20))))) & p_r(Y16, Y6) & ((?[Y21] : (p_s(Y16, Y21) & p_r(Y21, Y21))) & (![Y22, Y23] : ((p_s(Y16, Y22) & p_r(Y22, Y22) & p_s(Y16, Y23) & p_r(Y23, Y23)) => ((Y22 = Y23))))) & p_r(Y17, Y6) & ((?[Y24] : (p_s(Y17, Y24) & p_r(Y24, Y24))) & (![Y25, Y26] : ((p_s(Y17, Y25) & p_r(Y25, Y25) & p_s(Y17, Y26) & p_r(Y26, Y26)) => ((Y25 = Y26)))))) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17)))))))).
fof(ax_3, axiom, (![X27, Y28, Z29] : ((named(X27) & named(Y28) & (p_r(i_a, X27) & $false) & (p_r(i_a, Y28) & $false) & named(Z29) & $true & $true) => (X27 = Y28)))).
fof(ax_4, axiom, ~(p_r(i_a, i_b))).
fof(ax_5, axiom, (i_a != i_b)).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
