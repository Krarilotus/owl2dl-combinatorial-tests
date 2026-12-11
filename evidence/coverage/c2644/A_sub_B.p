% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(Y2, X1) <=> p_s(Y2, X1)))).
fof(ax_2, axiom, (![X3, Y4] : (p_s(X3, Y4) => $true))).
fof(ax_3, axiom, (![X5, Y6] : (p_r(X5, Y6) => (![Y7, Y8, Y9] : ((p_s(Y6, Y7) & (![Y10] : (p_s(Y7, Y10) => p_r(Y10, i_a))) & p_s(Y6, Y8) & (![Y11] : (p_s(Y8, Y11) => p_r(Y11, i_a))) & p_s(Y6, Y9) & (![Y12] : (p_s(Y9, Y12) => p_r(Y12, i_a)))) => ((Y7 = Y8) | (Y7 = Y9) | (Y8 = Y9))))))).
fof(ax_4, axiom, (![X13, Y14, Y15] : ((p_r(X13, Y14) & p_r(X13, Y15)) => (Y14 = Y15)))).
fof(ax_5, axiom, (![X16, Y17] : (p_r(X16, Y17) => ~(p_r(Y17, X16))))).
fof(ax_6, axiom, (?[Y18, Y19] : (p_s(Y18, i_b) & $true & p_s(Y19, i_b) & $true & (Y18 != Y19)))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
