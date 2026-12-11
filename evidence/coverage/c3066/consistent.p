% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1] : (((X1 = i_b)) <=> (?[Y2] : (p_r(Y2, X1) & $false))))).
fof(ax_2, axiom, (![X3, X4, X5] : ((p_r(X4, X3) & p_s(X4, X5)) => $true))).
fof(ax_3, axiom, (![X6, Y7] : ~(p_r(X6, Y7) & p_r(Y7, X6)))).
fof(ax_4, axiom, (![X8, Y9] : (p_r(X8, Y9) => ($true & (![Y10] : ~(p_s(Y10, Y9) & ($true & (![Y11] : ~(p_s(Y10, Y11) & ((Y11 = i_a))))))))))).
fof(ax_5, axiom, (![X12] : p_s(X12, X12))).
fof(ax_6, axiom, ((?[Y13, Y14] : (p_r(i_a, Y13) & (?[Y15] : ($true & ((Y15 = i_a) | (Y15 = i_b)))) & p_r(i_a, Y14) & (?[Y16] : ($true & ((Y16 = i_a) | (Y16 = i_b)))) & (Y13 != Y14))) & (![Y17, Y18, Y19] : ((p_r(i_a, Y17) & (?[Y20] : ($true & ((Y20 = i_a) | (Y20 = i_b)))) & p_r(i_a, Y18) & (?[Y21] : ($true & ((Y21 = i_a) | (Y21 = i_b)))) & p_r(i_a, Y19) & (?[Y22] : ($true & ((Y22 = i_a) | (Y22 = i_b))))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))))).
