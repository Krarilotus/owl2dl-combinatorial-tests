% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1] : ((![Y2] : (p_s(Y2, X1) => p_s(Y2, Y2))) => $false))).
fof(ax_2, axiom, (![X3, Y4] : (p_s(X3, Y4) => ($true & (![Y5] : ~(p_r(Y5, X3) & (![Y6] : ~(p_r(Y5, Y6) & $true)))))))).
fof(ax_3, axiom, (![X7, Y8] : (p_r(Y8, X7) => (![Y9, Y10, Y11] : ((p_r(X7, Y9) & (![Y12, Y13] : ((p_r(Y9, Y12) & $false & p_r(Y9, Y13) & $false) => ((Y12 = Y13)))) & p_r(X7, Y10) & (![Y14, Y15] : ((p_r(Y10, Y14) & $false & p_r(Y10, Y15) & $false) => ((Y14 = Y15)))) & p_r(X7, Y11) & (![Y16, Y17] : ((p_r(Y11, Y16) & $false & p_r(Y11, Y17) & $false) => ((Y16 = Y17))))) => ((Y9 = Y10) | (Y9 = Y11) | (Y10 = Y11))))))).
fof(ax_4, axiom, (![X18] : p_r(X18, X18))).
fof(ax_5, axiom, p_s(i_b, i_b)).
fof(ax_6, axiom, ~(p_r(i_b, i_b))).
