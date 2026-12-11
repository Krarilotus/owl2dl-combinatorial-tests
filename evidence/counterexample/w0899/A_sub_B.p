% Question: A_sub_B
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> (((?[Y2, Y3] : (p_r(X1, Y2) & p_r(Y2, i_a) & p_r(X1, Y3) & p_r(Y3, i_a) & (Y2 != Y3))) & (![Y4, Y5, Y6] : ((p_r(X1, Y4) & p_r(Y4, i_a) & p_r(X1, Y5) & p_r(Y5, i_a) & p_r(X1, Y6) & p_r(Y6, i_a)) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6))))) | $true)))).
fof(ax_2, axiom, (![X7] : ~(((?[Y8, Y9] : (p_r(X7, Y8) & p_r(Y8, i_a) & p_r(X7, Y9) & p_r(Y9, i_a) & (Y8 != Y9))) & (![Y10, Y11, Y12] : ((p_r(X7, Y10) & p_r(Y10, i_a) & p_r(X7, Y11) & p_r(Y11, i_a) & p_r(X7, Y12) & p_r(Y12, i_a)) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12))))) & $true))).
fof(query, axiom, (?[XQ] : (c_A(XQ) & ~c_B(XQ)))).
