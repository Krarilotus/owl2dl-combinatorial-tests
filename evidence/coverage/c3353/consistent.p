% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1] : (((?[Y2, Y3] : (p_s(Y2, X1) & ((Y2 = i_b)) & p_s(Y3, X1) & ((Y3 = i_b)) & (Y2 != Y3))) & (![Y4, Y5, Y6] : ((p_s(Y4, X1) & ((Y4 = i_b)) & p_s(Y5, X1) & ((Y5 = i_b)) & p_s(Y6, X1) & ((Y6 = i_b))) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6))))) <=> ((X1 = i_a) | (X1 = i_b))))).
fof(ax_2, axiom, (![X7, X8, X9] : ((p_r(X8, X7) & p_r(X9, X8)) => $true))).
fof(ax_3, axiom, (![X10, Y11] : ~(p_s(X10, Y11) & p_r(Y11, X10)))).
fof(ax_4, axiom, (![X12, Y13] : (p_s(Y13, X12) <=> p_s(X12, Y13)))).
