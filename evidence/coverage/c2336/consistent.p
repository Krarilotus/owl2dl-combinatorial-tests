% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1] : (p_s(i_a, X1) => (![Y2, Y3] : ((p_r(Y2, X1) & $false & p_r(Y3, X1) & $false) => ((Y2 = Y3))))))).
fof(ax_2, axiom, (![X4, Y5] : (p_r(X4, Y5) <=> p_s(X4, Y5)))).
fof(ax_3, axiom, (![X6, Y7] : ~(p_s(X6, Y7) & p_r(Y7, X6)))).
fof(ax_4, axiom, (![X8, Y9] : ($true => (![Y10] : ~(p_s(Y10, X8) & (~($false))))))).
fof(ax_5, axiom, $false).
