% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) => $false))).
fof(ax_2, axiom, (![X3, X4, X5] : ((p_s(X3, X4) & p_s(X5, X4)) => p_r(X3, X5)))).
fof(ax_3, axiom, p_s(i_a, i_b)).
