% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, X2, X3] : ((p_r(X1, X2) & p_r(X3, X2)) => p_s(X1, X3)))).
fof(ax_2, axiom, (![X4, Y5] : (p_r(X4, Y5) <=> $true))).
fof(ax_3, axiom, (![X6, Y7] : (p_s(X6, Y7) <=> $false))).
