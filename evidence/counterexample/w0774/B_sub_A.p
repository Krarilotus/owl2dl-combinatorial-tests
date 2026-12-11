% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> (((?[Y2, Y3] : (p_r(X1, Y2) & ((Y2 = i_a) | (Y2 = i_b)) & p_r(X1, Y3) & ((Y3 = i_a) | (Y3 = i_b)) & (Y2 != Y3))) & (![Y4, Y5, Y6] : ((p_r(X1, Y4) & ((Y4 = i_a) | (Y4 = i_b)) & p_r(X1, Y5) & ((Y5 = i_a) | (Y5 = i_b)) & p_r(X1, Y6) & ((Y6 = i_a) | (Y6 = i_b))) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6))))) | $true)))).
fof(ax_2, axiom, (![X7] : ~(((?[Y8, Y9] : (p_r(X7, Y8) & ((Y8 = i_a) | (Y8 = i_b)) & p_r(X7, Y9) & ((Y9 = i_a) | (Y9 = i_b)) & (Y8 != Y9))) & (![Y10, Y11, Y12] : ((p_r(X7, Y10) & ((Y10 = i_a) | (Y10 = i_b)) & p_r(X7, Y11) & ((Y11 = i_a) | (Y11 = i_b)) & p_r(X7, Y12) & ((Y12 = i_a) | (Y12 = i_b))) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12))))) & $true))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
