% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : ((?[Y2] : (p_s(Y2, X1) & p_s(Y2, i_a))) <=> ((X1 = i_a))))).
fof(ax_2, axiom, (![X3, Y4] : (p_s(Y4, X3) => $true))).
fof(ax_3, axiom, (![X5, Y6] : (p_s(X5, Y6) => ((?[Y7, Y8] : (p_s(Y7, Y6) & ((?[Y9] : (p_s(Y7, Y9) & p_r(i_a, Y9))) & (![Y10, Y11] : ((p_s(Y7, Y10) & p_r(i_a, Y10) & p_s(Y7, Y11) & p_r(i_a, Y11)) => ((Y10 = Y11))))) & p_s(Y8, Y6) & ((?[Y12] : (p_s(Y8, Y12) & p_r(i_a, Y12))) & (![Y13, Y14] : ((p_s(Y8, Y13) & p_r(i_a, Y13) & p_s(Y8, Y14) & p_r(i_a, Y14)) => ((Y13 = Y14))))) & (Y7 != Y8))) & (![Y15, Y16, Y17] : ((p_s(Y15, Y6) & ((?[Y18] : (p_s(Y15, Y18) & p_r(i_a, Y18))) & (![Y19, Y20] : ((p_s(Y15, Y19) & p_r(i_a, Y19) & p_s(Y15, Y20) & p_r(i_a, Y20)) => ((Y19 = Y20))))) & p_s(Y16, Y6) & ((?[Y21] : (p_s(Y16, Y21) & p_r(i_a, Y21))) & (![Y22, Y23] : ((p_s(Y16, Y22) & p_r(i_a, Y22) & p_s(Y16, Y23) & p_r(i_a, Y23)) => ((Y22 = Y23))))) & p_s(Y17, Y6) & ((?[Y24] : (p_s(Y17, Y24) & p_r(i_a, Y24))) & (![Y25, Y26] : ((p_s(Y17, Y25) & p_r(i_a, Y25) & p_s(Y17, Y26) & p_r(i_a, Y26)) => ((Y25 = Y26)))))) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17)))))))).
fof(ax_4, axiom, (![X27, Y28] : (p_s(X27, Y28) => ~(p_s(Y28, X27))))).
fof(ax_5, axiom, (![X29, Y30, Z31] : (($true & $true) => $true))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
