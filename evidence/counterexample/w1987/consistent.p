% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, X2, X3] : ((p_s(X1, X2) & p_s(X2, X3)) => p_r(X1, X3)))).
fof(ax_2, axiom, (![X4, Y5] : (p_r(X4, Y5) <=> $true))).
fof(ax_3, axiom, ~(p_r(i_a, i_a))).
