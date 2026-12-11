% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, X2, X3] : (($true & $true) => p_s(X1, X3)))).
fof(ax_2, axiom, (![X4, Y5] : (p_r(X4, Y5) <=> p_s(Y5, X4)))).
fof(ax_3, axiom, (![X6, Y7] : (p_r(X6, Y7) <=> $false))).
