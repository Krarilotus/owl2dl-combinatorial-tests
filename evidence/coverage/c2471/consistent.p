% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : (p_s(X1, Y2) => $false))).
fof(ax_2, axiom, (![X3, Y4, Y5] : ((p_s(Y4, X3) & p_s(Y5, X3)) => (Y4 = Y5)))).
fof(ax_3, axiom, $false).
