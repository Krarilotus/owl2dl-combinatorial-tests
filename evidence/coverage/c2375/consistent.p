% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1] : (($true & (![Y2] : ~(p_r(Y2, X1) & p_r(Y2, Y2)))) <=> p_r(X1, i_b)))).
fof(ax_2, axiom, (![X3] : ~(($true & (![Y4] : ~(p_s(X3, Y4) & $false))) & $false))).
fof(ax_3, axiom, (![X5, Y6] : (p_r(Y6, X5) <=> p_s(Y6, X5)))).
fof(ax_4, axiom, (![X7, Y8] : (p_s(X7, Y8) => p_s(Y8, X7)))).
fof(ax_5, axiom, (![X9, Y10, Z11] : (($false & $false) => $false))).
fof(ax_6, axiom, (?[Y12, Y13] : (p_s(Y12, i_a) & (?[Y14] : (p_s(Y12, Y14) & p_r(Y14, Y14))) & p_s(Y13, i_a) & (?[Y15] : (p_s(Y13, Y15) & p_r(Y15, Y15))) & (Y12 != Y13)))).
