% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_r(X1, Y2) => $false))).
fof(ax_2, axiom, (![X3, Y4] : ($true => p_s(X3, Y4)))).
fof(ax_3, axiom, (![X5, X6, X7] : ((p_s(X6, X5) & p_s(X7, X6)) => p_r(X5, X7)))).
