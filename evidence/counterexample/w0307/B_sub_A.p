% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> (((?[Y2, Y3] : (p_r(X1, Y2) & c_B(Y2) & p_r(X1, Y3) & c_B(Y3) & (Y2 != Y3))) & (![Y4, Y5, Y6] : ((p_r(X1, Y4) & c_B(Y4) & p_r(X1, Y5) & c_B(Y5) & p_r(X1, Y6) & c_B(Y6)) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6))))) | $true)))).
fof(ax_2, axiom, (![X7] : ~(((?[Y8, Y9] : (p_r(X7, Y8) & c_B(Y8) & p_r(X7, Y9) & c_B(Y9) & (Y8 != Y9))) & (![Y10, Y11, Y12] : ((p_r(X7, Y10) & c_B(Y10) & p_r(X7, Y11) & c_B(Y11) & p_r(X7, Y12) & c_B(Y12)) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12))))) & $true))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
