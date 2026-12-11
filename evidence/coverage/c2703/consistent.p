% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1] : (((?[Y2] : (p_s(X1, Y2) & $true)) & (![Y3, Y4] : ((p_s(X1, Y3) & $true & p_s(X1, Y4) & $true) => ((Y3 = Y4))))) => p_r(i_b, X1)))).
fof(ax_2, axiom, (![X5, Y6] : (p_s(Y6, X5) => p_s(Y6, X5)))).
fof(ax_3, axiom, (![X7] : ~(p_r(X7, X7)))).
fof(ax_4, axiom, (?[Y8] : (p_r(Y8, i_b) & (~(p_s(Y8, Y8)))))).
fof(ax_5, axiom, $false).
