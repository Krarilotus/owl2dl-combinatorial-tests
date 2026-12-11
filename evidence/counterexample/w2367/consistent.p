% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, X2, X3] : ((p_r(X2, X1) & p_s(X2, X3)) => p_r(X3, X1)))).
fof(ax_2, axiom, (![X4, Y5] : (p_r(X4, Y5) <=> $true))).
fof(ax_3, axiom, ~(p_r(i_a, i_a))).
