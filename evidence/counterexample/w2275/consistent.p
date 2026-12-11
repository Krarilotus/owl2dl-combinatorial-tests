% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) => p_s(X1, Y2)))).
fof(ax_2, axiom, (![X3, X4, X5] : (($true & $true) => p_r(X3, X5)))).
fof(ax_3, axiom, (![X6, Y7] : (p_s(X6, Y7) <=> $false))).
