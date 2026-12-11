% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) <=> p_s(Y2, X1)))).
fof(ax_2, axiom, (![X3, Y4] : (p_r(Y4, X3) => $true))).
fof(ax_3, axiom, (![X5, Y6] : ($true => (![Y7, Y8] : ((p_r(Y6, Y7) & ((?[Y9, Y10] : (p_s(Y9, Y7) & p_s(Y9, Y9) & p_s(Y10, Y7) & p_s(Y10, Y10) & (Y9 != Y10))) & (![Y11, Y12, Y13] : ((p_s(Y11, Y7) & p_s(Y11, Y11) & p_s(Y12, Y7) & p_s(Y12, Y12) & p_s(Y13, Y7) & p_s(Y13, Y13)) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13))))) & p_r(Y6, Y8) & ((?[Y14, Y15] : (p_s(Y14, Y8) & p_s(Y14, Y14) & p_s(Y15, Y8) & p_s(Y15, Y15) & (Y14 != Y15))) & (![Y16, Y17, Y18] : ((p_s(Y16, Y8) & p_s(Y16, Y16) & p_s(Y17, Y8) & p_s(Y17, Y17) & p_s(Y18, Y8) & p_s(Y18, Y18)) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18)))))) => ((Y7 = Y8))))))).
fof(ax_4, axiom, (![X19, Y20] : (p_r(Y20, X19) => (c_B(Y20) | p_s(Y20, i_b))))).
fof(ax_5, axiom, (i_a = i_b)).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
