% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1] : (c_A(X1) <=> (((?[Y2] : (p_s(X1, Y2) & c_A(Y2))) & (![Y3, Y4] : ((p_s(X1, Y3) & c_A(Y3) & p_s(X1, Y4) & c_A(Y4)) => ((Y3 = Y4))))) | $true)))).
fof(ax_2, axiom, (![X5] : ~(((?[Y6] : (p_s(X5, Y6) & c_A(Y6))) & (![Y7, Y8] : ((p_s(X5, Y7) & c_A(Y7) & p_s(X5, Y8) & c_A(Y8)) => ((Y7 = Y8))))) & $true))).
fof(ax_3, axiom, (![X9, Y10] : (p_r(Y10, X9) => ($true & (![Y11] : ~(p_r(Y10, Y11) & ((?[Y12, Y13] : (p_s(Y12, Y11) & $true & p_s(Y13, Y11) & $true & (Y12 != Y13))) & (![Y14, Y15, Y16] : ((p_s(Y14, Y11) & $true & p_s(Y15, Y11) & $true & p_s(Y16, Y11) & $true) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16))))))))))).
fof(ax_4, axiom, (![X17, Y18] : (p_s(Y18, X17) => (![Y19] : ~(p_s(Y19, Y18) & ($true & (![Y20] : ~(p_s(Y20, Y19) & p_r(Y20, Y20))))))))).
fof(ax_5, axiom, p_s(i_b, i_b)).
fof(ax_6, axiom, (i_a = i_b)).
fof(ax_7, axiom, (i_a != i_b)).
