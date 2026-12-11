% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, X2, X3] : ((p_s(X2, X1) & p_s(X2, X3)) => $true))).
fof(ax_2, axiom, (![X4] : $false)).
fof(ax_3, axiom, (![X5] : ~(p_r(X5, X5)))).
