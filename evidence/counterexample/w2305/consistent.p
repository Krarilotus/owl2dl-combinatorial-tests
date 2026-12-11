% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, X2, X3] : ((p_s(X1, X2) & p_s(X2, X3)) => p_r(X3, X1)))).
fof(ax_2, axiom, (![X4, Y5] : (p_r(X4, Y5) <=> $false))).
fof(ax_3, axiom, (![X6, Y7] : (p_s(X6, Y7) <=> $true))).
