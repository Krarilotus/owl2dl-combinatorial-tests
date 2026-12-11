% Question: B_sub_A
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> (((?[Y2, Y3] : (p_r(Y2, X1) & $true & p_r(Y3, X1) & $true & (Y2 != Y3))) & (![Y4, Y5, Y6] : ((p_r(Y4, X1) & $true & p_r(Y5, X1) & $true & p_r(Y6, X1) & $true) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6))))) | ((X1 = i_a) | (X1 = i_b)))))).
fof(ax_2, axiom, (![X7] : ~(((?[Y8, Y9] : (p_r(Y8, X7) & $true & p_r(Y9, X7) & $true & (Y8 != Y9))) & (![Y10, Y11, Y12] : ((p_r(Y10, X7) & $true & p_r(Y11, X7) & $true & p_r(Y12, X7) & $true) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12))))) & ((X7 = i_a) | (X7 = i_b))))).
fof(ax_3, axiom, (![X13, Y14] : (p_r(X13, Y14) <=> p_r(X13, Y14)))).
fof(ax_4, axiom, (![X15, Y16] : (p_s(X15, Y16) => (![Y17] : (p_s(X15, Y17) => (~(p_s(Y17, i_b)))))))).
fof(ax_5, axiom, (![X18, X19, Y20] : ((p_r(Y20, X18) & p_r(Y20, X19)) => (X18 = X19)))).
fof(ax_6, axiom, (![X21] : ~(p_r(X21, X21)))).
fof(query, axiom, (?[XQ] : (c_B(XQ) & ~c_A(XQ)))).
