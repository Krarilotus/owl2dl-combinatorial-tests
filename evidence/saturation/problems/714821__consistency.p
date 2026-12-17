% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => (?[Y3, Y4] : (p_r(Y2, Y3) & p_s(Y3, i_a) & p_r(Y2, Y4) & p_s(Y4, i_a) & (Y3 != Y4)))))).
fof(ax_2, axiom, (![X5, X6, Y7] : ((p_r(X5, Y7) & p_r(X6, Y7)) => (X5 = X6)))).
