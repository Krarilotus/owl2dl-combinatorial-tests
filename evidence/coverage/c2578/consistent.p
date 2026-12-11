% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true <=> $false))).
fof(ax_2, axiom, (![X3] : ~(p_s(X3, X3)))).
fof(ax_3, axiom, (![X4, Y5] : (p_s(X4, Y5) => ~(p_s(Y5, X4))))).
fof(ax_4, axiom, ((?[Y6, Y7] : (p_r(i_a, Y6) & ($true & (![Y8] : ~(p_s(Y6, Y8) & c_A(Y8)))) & p_r(i_a, Y7) & ($true & (![Y9] : ~(p_s(Y7, Y9) & c_A(Y9)))) & (Y6 != Y7))) & (![Y10, Y11, Y12] : ((p_r(i_a, Y10) & ($true & (![Y13] : ~(p_s(Y10, Y13) & c_A(Y13)))) & p_r(i_a, Y11) & ($true & (![Y14] : ~(p_s(Y11, Y14) & c_A(Y14)))) & p_r(i_a, Y12) & ($true & (![Y15] : ~(p_s(Y12, Y15) & c_A(Y15))))) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12)))))).
