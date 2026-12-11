% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => (?[Y3] : (p_s(Y3, Y2) & (?[Y4] : ($true & $false))))))).
fof(ax_2, axiom, (![X5, Y6, Y7] : ((p_s(X5, Y6) & p_s(X5, Y7)) => (Y6 = Y7)))).
fof(ax_3, axiom, (![X8] : ~(p_s(X8, X8)))).
fof(ax_4, axiom, (i_a = i_b)).
