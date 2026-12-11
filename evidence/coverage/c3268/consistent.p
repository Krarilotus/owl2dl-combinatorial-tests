% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1] : (c_B(X1) <=> (c_B(X1) | $true)))).
fof(ax_2, axiom, (![X2] : ~(c_B(X2) & $true))).
fof(ax_3, axiom, (![X3, Y4] : (p_s(X3, Y4) => p_r(Y4, X3)))).
fof(ax_4, axiom, (![X5, Y6] : ~(p_r(Y6, X5) & p_s(Y6, X5)))).
fof(ax_5, axiom, (![X7, Y8] : (p_r(X7, Y8) <=> p_r(Y8, X7)))).
fof(ax_6, axiom, (![X9, Y10] : ($true => ((?[Y11] : (p_r(Y11, X9) & (![Y12] : ~(p_r(Y11, Y12) & p_s(Y12, i_a))))) & (![Y13, Y14] : ((p_r(Y13, X9) & (![Y15] : ~(p_r(Y13, Y15) & p_s(Y15, i_a))) & p_r(Y14, X9) & (![Y16] : ~(p_r(Y14, Y16) & p_s(Y16, i_a)))) => ((Y13 = Y14)))))))).
