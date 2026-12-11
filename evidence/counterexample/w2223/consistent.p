% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) => p_s(X1, Y2)))).
fof(ax_2, axiom, (![X3, Y4] : (p_s(X3, Y4) => $false))).
fof(ax_3, axiom, (![X5, X6, X7] : (($true & $true) => p_r(X5, X7)))).
