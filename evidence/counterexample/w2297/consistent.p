% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => p_r(X1, Y2)))).
fof(ax_2, axiom, (![X3, X4, X5] : ((p_r(X4, X3) & p_r(X5, X4)) => p_s(X3, X5)))).
fof(ax_3, axiom, ~(p_r(i_a, i_a))).
