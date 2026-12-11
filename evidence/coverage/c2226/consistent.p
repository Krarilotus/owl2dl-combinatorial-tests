% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_s(Y2, X1) => (?[Y3, Y4] : (p_r(Y3, X1) & (![Y5] : (p_s(Y3, Y5) => p_s(i_a, Y5))) & p_r(Y4, X1) & (![Y6] : (p_s(Y4, Y6) => p_s(i_a, Y6))) & (Y3 != Y4)))))).
fof(ax_2, axiom, (![X7, Y8] : (p_s(X7, Y8) => $true))).
fof(ax_3, axiom, (![X9, Y10, Z11] : (($true & $true) => $true))).
fof(ax_4, axiom, (i_a = i_b)).
fof(ax_5, axiom, (i_a != i_b)).
