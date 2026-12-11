% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => p_r(X1, Y2)))).
fof(ax_2, axiom, (![X3, X4, X5] : ((p_r(X4, X3) & p_r(X4, X5)) => p_s(X5, X3)))).
fof(ax_3, axiom, (![X6, Y7] : (p_s(X6, Y7) <=> $false))).
