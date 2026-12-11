% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true <=> $false))).
fof(ax_2, axiom, (![X3, X4, Y5] : ((p_s(Y5, X3) & p_s(Y5, X4)) => (X3 = X4)))).
fof(ax_3, axiom, (![X6, Y7] : (p_s(X6, Y7) => ~(p_s(Y7, X6))))).
