% Question: consistency
% Format: fof
fof(ax_1, axiom, (![X1, Y2] : ($true => (?[Y3, Y4] : (p_r(Y3, Y2) & p_s(Y3, i_a) & p_r(Y4, Y2) & p_s(Y4, i_a) & (Y3 != Y4)))))).
fof(ax_2, axiom, (![X5, Y6, Y7] : ((p_r(X5, Y6) & p_r(X5, Y7)) => (Y6 = Y7)))).
